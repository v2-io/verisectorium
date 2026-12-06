#!/usr/bin/env ruby
# frozen_string_literal: true
# Lower a *.model.kdl of the second throwaway notation to Alloy 6, two ways.
#   ruby lower2_alloy.rb X.model.kdl OUTDIR
# writes OUTDIR/<model>.trace.als  (whole runs over an ordered step type; every count as declared)
#    and OUTDIR/<model>.step.als   (one step at a time; every count weakened so that the
#                                   declarations only forbid; only `always` claims go here)
# and prints a report: per claim, what was emitted and what the lowering can say about it.
require_relative "model2"

class Lower2
  MULT = { "{0,1}" => "lone", "{1,1}" => "one", "{0,N}" => "set", "{1,N}" => "some" }.freeze
  WEAK = { "lone" => "lone", "one" => "lone", "set" => "set", "some" => "set" }.freeze

  def initialize(m) = @m = m
  def c(note) = note ? "   -- #{note}" : ""
  def sf = @sf ||= @m.stepped_fields
  def tick = @m.steps

  # ---- field references -------------------------------------------------------------
  # In the notation a stepped field is written x.f (now), x.f' (next step) or x.f@k (at step k).
  SF = ->(names) { /\.(#{names.join('|')})(?:@(\w+)|('))?(?![\w'@])/ }
  def at_trace(s, now: "t", nxt: "tn")
    return s if sf.empty?
    s.gsub(SF.(sf)) { ".#{$1}[#{$2 || ($3 ? nxt : now)}]" }
  end
  def explicit_time(s)   # only x.f@k allowed; a bare stepped field is an error the author should see
    return s if sf.empty?
    s.gsub(SF.(sf)) { $2 ? ".#{$1}[#{$2}]" : abort("stepped field .#{$1} used without @step in: #{s}") }
  end
  def at_step(s, shift: false)   # moments: x.f stays, x.f' becomes x.nxt.f; shift moves everything one step on
    return s if sf.empty?
    s.gsub(/(\w+)\.(#{sf.join('|')})(?:@(\w+)|('))?(?![\w'@])/) do
      abort "x.f@k has no meaning one step at a time: #{s}" if $3
      abort "x.f' inside a formula that is being shifted: #{s}" if $4 && shift
      ($4 || shift) ? "#{$1}.nxt.#{$2}" : "#{$1}.#{$2}"
    end
  end

  # ---- declarations -----------------------------------------------------------------
  # Alloy 6.2.0 does not come back from a field declared with three or more arrows and a
  # count on the last (`T : A -> B -> C -> lone D`; measured here at scope 2, 2026-12-05).
  # So a keyed field is declared with plain arrows and its count is stated as a rule.
  def field_decl(f, weak:, stepped_as_tick:)
    mult = MULT.fetch(f.count); mult = WEAK.fetch(mult) if weak
    key = (stepped_as_tick && f.stepped ? [tick] : []) + f.from
    abort("#{f.name}: a many-column value can only be {0,N}") if f.to.size > 1 && mult != "set"
    return "#{f.name} : #{mult} #{f.to[0]}" if key.empty? && f.to.size == 1
    "#{f.name} : #{(key + f.to).join(' -> ')}"
  end

  def count_rule(k, f, weak:, stepped_as_tick:)
    mult = MULT.fetch(f.count); mult = WEAK.fetch(mult) if weak
    key = (stepped_as_tick && f.stepped ? [tick] : []) + f.from
    return nil if key.empty? || mult == "set" || f.to.size > 1
    vs = key.each_with_index.map { |t, i| "k#{i} : #{t}" }
    "all x_ : #{k.name}, #{vs.join(', ')} | #{mult} x_.#{f.name}#{key.each_index.map { |i| "[k#{i}]" }.join}"
  end

  def sigs(weak:)
    out = []
    @m.types.each { |name, note| out << "sig #{name} {}#{c(note)}" }
    @m.kinds.each do |k|
      next if weak && uses_tick?(k)
      fields = k.fields.map { |f| field_decl(f, weak: weak, stepped_as_tick: !weak) }
      fields << "nxt : lone #{k.name}" if weak && k.fields.any?(&:stepped)
      out << "#{k.sole ? 'one ' : ''}sig #{k.name} {#{c(k.note)}\n  #{fields.join(",\n  ")}\n}"
      out << "sig Start_#{k.name} in #{k.name} {}   -- the moments at which a run begins" if weak && k.fields.any?(&:stepped)
      if weak && k.fields.any?(&:stepped)
        ones = k.fields.select { |f| f.count == "{1,1}" && f.from.empty? }.map { |f| "one x_.#{f.name}" }
        out << "pred whole[x_ : #{k.name}] {   -- every field declared exactly-one has its value: assumed only of the moments a claim names\n  #{ones.join(' and ')}\n}"
      end
      counts = k.fields.filter_map { |f| count_rule(k, f, weak: weak, stepped_as_tick: !weak) }
      out << "fact Counts_#{k.name} {\n  #{counts.join("\n  ")}\n}" unless counts.empty?
    end
    out
  end

  def uses_tick_kind?(d) = @m.kinds.any? { |k| uses_tick?(k) && (d.body + d.params).match?(/\b#{k.name}\b/) }
  def uses_tick?(k) = !k.fields.any?(&:stepped) && (k.fields.any? { |f| (f.from + f.to).include?(tick) } || k.rules.any? { |r| r.text.include?(tick) || r.text.include?("@") })

  # ---- the rules a kind carries -----------------------------------------------------
  def trace_facts
    out = []
    @m.kinds.each do |k|
      x = k.as || k.name[0].downcase
      lines = []
      lines.concat(k.starts.map { |r| at_trace(r.text, now: "first") })
      unless k.nexts.empty?
        lines << "all t : #{tick}, tn : t.next {\n      #{k.nexts.map { |r| at_trace(r.text) }.join("\n      ")}\n    }"
      end
      lines.concat(k.rules.map { |r| explicit_time(r.text) })
      out << "fact Rules_#{k.name} {\n  all #{x} : #{k.name} {\n    #{lines.join("\n    ")}\n  }\n}" unless lines.empty?
    end
    out
  end

  def step_facts
    out = []
    @m.kinds.each do |k|
      next if uses_tick?(k)
      x = k.as || k.name[0].downcase
      if k.fields.any?(&:stepped)
        consts = k.fields.reject(&:stepped).map { |f| "#{x}_n.#{f.name} = #{x}.#{f.name}" }
        nexts = k.nexts.map { |r| at_step(r.text).gsub(/\b#{x}\.nxt\./, "#{x}_n.") }
        out << "fact Step_#{k.name} {\n  all #{x} : #{k.name}, #{x}_n : #{x}.nxt {\n    #{(consts + nexts).join("\n    ")}\n  }\n  no #{x} : #{k.name} | #{x} in #{x}.^nxt\n  no nxt.Start_#{k.name}\n}"
        out << "fact Start_#{k.name}_rules {\n  all #{x} : Start_#{k.name} {\n    #{k.starts.map { |r| at_step(r.text) }.join("\n    ")}\n  }\n}" unless k.starts.empty?
        dropped = k.rules
      else
        keep, dropped = k.rules.partition { |r| !makes_exist?(r) }
        out << "fact Rules_#{k.name} {\n  all #{x} : #{k.name} {\n    #{keep.map(&:text).join("\n    ")}\n  }\n}" unless keep.empty?
      end
      dropped.each { |r| out << "-- not assumed here (it can make something exist): #{k.name}: #{r.text}" }
    end
    out
  end

  # ---- definitions and claims -------------------------------------------------------
  def preds = @m.defines.map { |d| "pred #{d.name}[#{d.params}] {#{c(d.note)}\n  #{explicit_time(d.body)}\n}" }

  def decl(vars) = vars.map { |names, kind| "#{names.join(', ')} : #{kind}" }.join(", ")

  def trace_claims
    @m.claims.map do |cl|
      scope = cl.scope || "4"
      case cl.form
      when "always"
        hyp = [cl.given && "(#{cl.given})", cl.assuming && "(all k : t.prevs + t | #{at_trace(cl.assuming, now: 'k')})"].compact
        body = "all #{decl(cl.vars)}, t : #{tick} |\n    #{hyp.empty? ? '' : "(#{hyp.join(' and ')}) implies\n    "}(#{at_trace(cl.keeps)})"
        "assert #{cl.name} {#{c(cl.note)}\n  #{body}\n}\n#{cl.name}_whole : check #{cl.name} for #{scope}"
      when "holds"
        "assert #{cl.name} {#{c(cl.note)}\n  #{explicit_time(cl.holds)}\n}\n#{cl.name}_whole : check #{cl.name} for #{scope}"
      when "step"
        "assert #{cl.name} {#{c(cl.note)}\n  all #{decl(cl.vars)}, t : #{tick}, tn : t.next |\n    #{cl.given ? "(#{at_trace(cl.given)}) implies\n    " : ''}#{at_trace(cl.holds)}\n}\n#{cl.name}_whole : check #{cl.name} for #{scope}"
      when "example"
        "#{cl.name} : run {#{c(cl.note)}\n  #{explicit_time(cl.holds)}\n} for #{scope}"
      end
    end
  end

  # The size at which a step check is exact, when every rule only forbids. The failure of a
  # step check names `chains` things that unfold, each at `per` moments. Every other atom it
  # needs is the value of a field of one of those moments (a constant field has one value per
  # chain, a stepped field one per moment), plus at most one more per kind for whatever the
  # claim's own words reach beyond those (the argument is in notes/30).
  def computed_step_scope(kind_name, chains, per)
    k = @m.kinds.find { |x| x.name == kind_name }
    need = Hash.new(0)
    # one more per kind; two where a rule builds a set from a witness (the set's member and its witness)
    slack = @m.kinds.any? { |x| (x.starts + x.nexts).any? { |r| makes_exist?(r) } } ? 2 : 1
    k.fields.select { |f| f.from.empty? && f.to.size == 1 }.each { |f| need[f.to[0]] += chains * (f.stepped ? per : 1) }
    others = (@m.types.map(&:first) + @m.kinds.reject { |x| x.name == kind_name || x.sole || uses_tick?(x) }.map(&:name))
    "2 but #{chains * per} #{kind_name}, " + others.map { |t| "#{need[t] + slack} #{t}" }.join(", ")
  end

  # What the count above does NOT cover. It allows one atom per kind beyond the named moments'
  # field values. A claim's own words can reach further (the independent reader's specimen:
  # `no r.ch'.prev.prev.prev` passes at the computed size and is false). This is a crude test of
  # the claim's text for the ways that can happen; it returns the reasons, or none.
  def reaches_past(cl)
    text = [cl.given, cl.assuming, cl.keeps, cl.holds].compact.join(" ; ")
    why = []
    why << "follows a field any number of times (^ or *)" if text.match?(/[\^*]/)
    why << "follows two or more fields beyond a stepped field" if !sf.empty? && text.match?(/\.(#{sf.join('|')})'?(\.\w+){2,}/)
    why << "has its own quantifier" if text.match?(/\b(all|some|no|one|lone)\s+(disj\s+)?\w+(\s*,\s*\w+)*\s*:/)
    maps = @m.kinds.flat_map { |k| k.fields.reject { |f| f.from.empty? }.map(&:name) }.uniq
    applied = maps.select { |f| text.match?(/\.#{f}\[/) }
    why << "applies the map#{applied.size > 1 ? 's' : ''} #{applied.join(', ')}, whose values are not among the counted field values" unless applied.empty?
    used = @m.defines.map(&:name).select { |d| text.match?(/\b#{d}\[/) }
    why << "uses the definition#{used.size > 1 ? 's' : ''} #{used.join(', ')}, whose words are not counted" unless used.empty?
    why
  end

  def step_claims
    @m.claims.select { |cl| %w[always step].include?(cl.form) }.map do |cl|
      kinds = cl.vars.map(&:last).uniq
      abort "#{cl.name}: one kind of thing per always-claim" unless kinds.size == 1
      kind = kinds[0]
      names = cl.vars.flat_map(&:first)
      # two named things are either the same moment or moments of different chains: the whole-run
      # claim compares runs at one step, never a run with its own later self
      apart = names.combination(2).map { |a, b| "(#{a} = #{b} or (#{a} not in #{b}.*nxt and #{b} not in #{a}.*nxt))" }.join(" and ")
      apart = nil if apart.empty?
      scope1 = cl.step_scope || computed_step_scope(kind, names.size, 1)
      scope2 = cl.step_scope || computed_step_scope(kind, names.size, 2)
      if cl.form == "step"
        mv = ([apart].compact + names.map { |v| "some #{v}.nxt and whole[#{v}] and whole[#{v}.nxt]" }).join(" and ")
        mv = "#{mv} and (#{at_step(cl.given)})" if cl.given
        next "assert #{cl.name}_step {\n  all #{names.join(', ')} : #{kind} |\n    (#{mv}) implies\n    (#{at_step(cl.holds)})\n}\n#{cl.name}_step_c : check #{cl.name}_step for #{scope2}\n\n#{cl.name}_step_live : run {\n  some #{names.size > 1 ? 'disj ' : ''}#{names.join(', ')} : #{kind} | #{mv}\n} for #{scope2}"
      end
      given = cl.given && "(#{cl.given})"
      a0 = cl.assuming && "(#{at_step(cl.assuming)})"
      a1 = cl.assuming && "(#{at_step(cl.assuming, shift: true)})"
      k0 = "(#{at_step(cl.keeps)})"
      k1 = "(#{at_step(cl.keeps, shift: true)})"
      moving = ([apart].compact + names.map { |v| "some #{v}.nxt and whole[#{v}] and whole[#{v}.nxt]" }).join(" and ")
      here = ([apart].compact + names.map { |v| "whole[#{v}]" }).join(" and ")
      init = "assert #{cl.name}_start {\n  all #{names.join(', ')} : Start_#{kind} |\n    (#{[here, given, a0].compact.join(' and ')}) implies\n    #{k0}\n}\n#{cl.name}_start_c : check #{cl.name}_start for #{scope1}"
      step = "assert #{cl.name}_step {\n  all #{names.join(', ')} : #{kind} |\n    (#{[moving, given, a0, a1, k0].compact.join(' and ')}) implies\n    #{k1}\n}\n#{cl.name}_step_c : check #{cl.name}_step for #{scope2}"
      # is the step check non-empty? (a pair of moments satisfying its hypotheses exists)
      live = "#{cl.name}_step_live : run {\n  some #{names.size > 1 ? 'disj ' : ''}#{names.join(', ')} : #{kind} | #{[moving, given, a0, a1, k0].compact.join(' and ')}\n} for #{scope2}"
      [init, step, live].join("\n\n")
    end
  end

  def trace_text
    parts = ["-- generated from #{File.basename(@m.path)} by lower2_alloy.rb (whole runs); do not edit",
             "module #{@m.name}_trace", "open util/ordering[#{tick}]", "sig #{tick} {}"]
    parts.concat(sigs(weak: false))
    # the counts {1,1} and {1,N} on maps are already in the field declarations
    parts.concat(trace_facts).concat(preds).concat(trace_claims)
    @m.gaps.each { |g| parts << "-- GAP: #{g}" }
    parts.join("\n\n") + "\n"
  end

  def step_text
    parts = ["-- generated from #{File.basename(@m.path)} by lower2_alloy.rb (one step at a time); do not edit",
             "-- Every declaration here is weakened to one that only forbids (one -> lone, some -> set), there is",
             "-- no ordered step type, and a thing that unfolds is a chain of its moments joined by `nxt`.",
             "-- Fewer rules means more instances, so no counterexample here means none in the whole-run module.",
             "module #{@m.name}_step"]
    # definitions that name no step can be used one step at a time
    free = @m.defines.reject { |d| d.body.include?("@") || d.params.include?(tick) || @m.defines.any? { |e| (e.body.include?("@") || e.params.include?(tick) || uses_tick_kind?(e)) && d.body.match?(/\b#{e.name}\[/) } || uses_tick_kind?(d) }
    parts.concat(sigs(weak: true)).concat(step_facts)
    parts.concat(free.map { |d| "pred #{d.name}[#{d.params}] {#{c(d.note)}\n  #{d.body}\n}" })
    parts.concat(step_claims)
    parts.join("\n\n") + "\n"
  end

  # What the lowering can honestly say about a step check's size. It never says "proof".
  def verdict(cl, exist)
    past = reaches_past(cl)
    if !exist.empty?
      "SIZE BY HAND: a rule of the model can make things exist#{past.empty? ? '' : "; and the claim #{past.join('; ')}"}"
    elsif !past.empty?
      "SIZE NOT ESTABLISHED: the claim #{past.join('; ')}"
    else
      # A text test cannot give a favourable verdict. The independent reader showed a false claim
      # that this test passes (a map applied twice with different arguments: two atoms past the
      # field values, where the count allows one; de-novo-1/loop-adv2.model.kdl).
      "SIZE NEEDS THE CLAIM READ BY HAND: the rules only forbid, and this crude test of the claim's words found nothing reaching past the count, which it can miss"
    end
  end

  def report
    lines = []
    exist = @m.kinds.flat_map { |k| (k.starts + k.nexts).select { |r| makes_exist?(r) }.map { |r| "#{k.name}: #{r.text}" } }
    lines << "model #{@m.name}"
    lines << "rules kept in the step module that can make something exist (crude syntactic test):"
    lines.concat(exist.empty? ? ["  none"] : exist.map { |e| "  #{e}" })
    @m.claims.each do |cl|
      case cl.form
      when "always"
        n = cl.vars.flat_map(&:first).size
        lines << "claim #{cl.name} (always): whole-run check #{cl.name}_whole (bounded by the number of steps);"
        lines << "    step checks #{cl.name}_start_c at #{n} moment(s), #{cl.name}_step_c at #{2 * n} moments; #{verdict(cl, exist)}"
      when "step"
        lines << "claim #{cl.name} (each step): whole-run check #{cl.name}_whole; step check #{cl.name}_step_c at #{2 * cl.vars.flat_map(&:first).size} moments; #{verdict(cl, exist)}"
      when "holds"   then lines << "claim #{cl.name} (holds): whole-run check only; any path it speaks of is as long as the steps allow"
      when "example" then lines << "example #{cl.name}: an instance, if found, is an instance at every larger size"
      end
    end
    lines.join("\n")
  end
end

if $PROGRAM_NAME == __FILE__
  path, outdir = ARGV
  m = Model2.new(path); m.check_givens; l = Lower2.new(m)
  File.write(File.join(outdir, "#{m.name}.trace.als"), l.trace_text)
  File.write(File.join(outdir, "#{m.name}.step.als"), l.step_text)
  File.write(File.join(outdir, "#{m.name}.report.txt"), l.report + "\n")
  puts l.report
end
