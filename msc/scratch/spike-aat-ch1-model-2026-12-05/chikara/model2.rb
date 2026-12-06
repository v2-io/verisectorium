# frozen_string_literal: true
# Reads the second throwaway notation (*.model.kdl) grown in this spike from
# udon's msc/spikes/2026-12-02-chikara-tree/ (copied unchanged into orig/).
# What is new is listed in ../chikara/NOTATION.md. Containment (`holds`, `alone`,
# `exactly-when`) is not read here: chapter 1 has none, and orig/ still reads it.
require "kdl"

def val(x) = x.respond_to?(:value) ? x.value : x
def props(n) = n.properties.transform_values { |v| val(v) }
def args(n) = n.arguments.map { |a| val(a) }

Field = Struct.new(:name, :from, :to, :count, :stepped, :note)   # from: key columns, to: value columns
Kind  = Struct.new(:name, :sole, :as, :note, :fields, :starts, :nexts, :rules)
Rule  = Struct.new(:text, :forbids, :note)
Claim = Struct.new(:name, :form, :vars, :given, :assuming, :keeps, :holds, :scope, :step_scope, :expect, :note, :from)
Define = Struct.new(:name, :params, :body, :note)

class Model2
  attr_reader :name, :types, :steps, :kinds, :defines, :claims, :gaps, :path
  def initialize(path)
    @path = path
    @types, @kinds, @defines, @claims, @gaps = [], [], [], [], []
    KDL.parse(File.read(path)).nodes.each do |n|
      p = props(n); a = args(n)
      case n.name
      when "model" then @name = a[0]
      when "type"  then @types << [a[0], p["note"]]
      when "steps" then @steps = a[0]
      when "gap"   then @gaps << a[0]
      when "kind"  then @kinds << read_kind(n, a, p)
      when "define" then @defines << Define.new(a[0], p.fetch("of"), p.fetch("is"), p["note"])
      when "claim", "example"
        c = Claim.new(a[0], n.name == "example" ? "example" : p.fetch("form"), [], nil, nil, nil, nil,
                      p["scope"], p["step-scope"], p["expect"] || (n.name == "example" ? "found" : "none"), p["note"], p["from"])
        (n.children || []).each do |ch|
          ca = args(ch)
          case ch.name
          when "for"      then c.vars << [ca[0..-2], ca[-1]]
          when "given"    then c.given = [c.given, ca[0]].compact.join(" and ")
          when "assuming" then c.assuming = [c.assuming, ca[0]].compact.join(" and ")
          when "keeps"    then c.keeps = [c.keeps, "(#{ca[0]})"].compact.join(" and ")
          when "holds"    then c.holds = [c.holds, "(#{ca[0]})"].compact.join(" and ")
          else abort "unknown `#{ch.name}` in claim #{c.name}"
          end
        end
        abort "#{c.name}: an `always` claim needs `for` and `keeps`" if c.form == "always" && (c.vars.empty? || c.keeps.nil?)
        abort "#{c.name}: needs `holds`" if c.form != "always" && c.holds.nil?
        abort "#{c.name}: `given` belongs to always and step claims" if c.given && !%w[always step].include?(c.form)
        abort "#{c.name}: form must be always, step or holds" unless %w[always step holds example].include?(c.form)
        @pending_given_checks ||= []
        @pending_given_checks << c if c.form == "always" && c.given
        @claims << c
      else abort "unknown `#{n.name}` in #{path}"
      end
    end
  end

  def read_kind(n, a, p)
    k = Kind.new(a[0], p["sole"] == true, p["as"], p["note"], [], [], [], [])
    (n.children || []).each do |c|
      cp = props(c); ca = args(c)
      case c.name
      when "has"   then k.fields << Field.new(ca[0], [], ca[1].split, cp.fetch("count"), false, cp["note"])
      when "map"   then k.fields << Field.new(ca[0], cp.fetch("from").split, cp.fetch("to").split, cp.fetch("count"), false, cp["note"])
      when "at-each-step" then k.fields << Field.new(ca[0], [], ca[1].split, cp.fetch("count"), true, cp["note"])
      when "starts" then k.starts << Rule.new(ca[0], cp["forbids"], cp["note"])
      when "next"   then k.nexts  << Rule.new(ca[0], cp["forbids"], cp["note"])
      when "rule"   then k.rules  << Rule.new(ca[0], cp["forbids"], cp["note"])
      else abort "unknown `#{c.name}` in kind #{k.name}"
      end
    end
    k
  end

  # an always-claim's `given` must not change along a run: it may not mention a stepped field
  def check_givens
    (@pending_given_checks || []).each do |c|
      bad = stepped_fields.select { |f| c.given.match?(/\.#{f}\b/) }
      abort "#{c.name}: `given` mentions the stepped field(s) #{bad.join(', ')}; use `assuming`" unless bad.empty?
    end
  end

  def unfolding = @kinds.select { |k| k.fields.any?(&:stepped) }
  def stepped_fields = unfolding.flat_map { |k| k.fields.select(&:stepped).map(&:name) }
end

# A crude, syntactic test of whether a rule can make something exist. A rule that only
# forbids survives deleting atoms; one that says `some`, `one`, counts, or equates with a
# set built by `{ … | … }` may not. `forbids=#true` / `#false` on the rule overrides.
def makes_exist?(rule)
  return !rule.forbids unless rule.forbids.nil?
  rule.text.match?(/\b(some|one)\b|#|\{|\biff\b/)
end
