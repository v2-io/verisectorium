#!/usr/bin/env ruby
# frozen_string_literal: true
# What a lowering could say about sufficient scopes, computed from a *.model.kdl description alone.
#   ruby scope_report.rb fixtures/tree.model.kdl [K ...]     K = how many nodes a claim's failure names (default 1 2 3)
# It reports three things, each with the rule it comes from (see ../20-three-routes.md, ../10-the-pruning-lemma.md):
#   1. the rules that make something exist, and what the 2012 criterion (Nelson et al.) says of them;
#   2. whether the pruning lemma's one special step holds: can anything that can be above a thing hold it directly?
#      If not, the longest "shortest allowed chain" between a kind and a kind it can be above;
#   3. the scope, per number of named nodes.
# It is a demonstration, not a tool to rely on: it knows only the notation of udon's chikara spike of 2026-12-02,
# and the lemma it reports from is argued in this directory and tested, not proved by anyone else.
require_relative "fixtures/model"

m = Model.new(ARGV.fetch(0))
ks = ARGV[1..].map(&:to_i); ks = [1, 2, 3] if ks.empty?
leaves = m.kinds.reject(&:only_cases)                                     # the kinds a thing can actually be
an     = ->(w) { (w =~ /\A[AEIOU]/ ? "an " : "a ") + w }
line   = ->(k) { [k.name] + m.ancestors(k).map(&:name) }
alone  = ->(k) { ([k] + m.ancestors(k)).map(&:alone).compact.first }      # nearest declared, own first
holds  = ->(k) { ([k] + m.ancestors(k)).flat_map(&:holds) }               # the containment relations a kind has
can_hold = ->(y, x) { holds.(y).any? { |r| (r[:of] & line.(x)).any? } && alone.(x) != "always" }

puts "model #{m.name}: #{leaves.size} kinds a thing can be (#{leaves.map(&:name).join(', ')})"
puts
puts "1. Rules that make something exist"
forced = leaves.select { |k| alone.(k) == "never" }
# a forced holder that is itself always held forces another; that only ends if no chain of such returns to a kind already met
loops_back = lambda do |k|
  seen = []; frontier = [k]
  until frontier.empty?
    frontier = frontier.flat_map { |x| forced.select { |y| can_hold.(y, x) } }.uniq
    return true if (frontier & (seen + [k])).any?
    seen |= frontier
  end
  false
end
forced.each do |k|
  hs = leaves.select { |y| can_hold.(y, k) }
  puts "   #{k.name} is always held (by one of: #{hs.map(&:name).join(', ')})." \
       "#{loops_back.(k) ? ' A holder can itself be always held, and so on without end: the 2012 criterion finds a cycle.' : ''}"
end
m.kinds.each { |k| k.holds.select { |r| r[:in_order] }.each { |r| puts "   #{k.name}.#{r[:field]} is in order: lowered to `seq`, a thing at position i makes i earlier things exist (bounded by the sequence scope)." } }
m.kinds.each { |k| k.fields.each { |f, t, c| puts "   #{k.name}.#{f} : at least one #{t} (a value; adds one #{t} per #{k.name}, no cycle)." if c.start_with?("{1") } }
cyc = forced.any? { |k| loops_back.(k) }
puts "   => 2012 criterion (deleting atoms): #{cyc ? 'NO bound derivable for the node kinds, because of the cycle(s) above.' : 'no cycle among the holder rules; a bound exists by counting forced holders.'}"
puts
puts "2. Pruning (hanging a thing from the nearest kept thing above it)"
# above[y] = kinds that can be somewhere under y
under = Hash.new { |h, y| h[y] = [] }
leaves.each { |y| frontier = leaves.select { |x| can_hold.(y, x) }; seen = frontier.dup
  until frontier.empty?
    nxt = frontier.flat_map { |z| leaves.select { |x| can_hold.(z, x) } }.uniq - seen
    seen |= nxt; frontier = nxt
  end
  under[y.name] = seen }
dist = lambda do |y, x|     # fewest holdings from y down to x
  d = 1; frontier = leaves.select { |z| can_hold.(y, z) }; seen = frontier.dup
  until frontier.include?(x)
    frontier = frontier.flat_map { |z| leaves.select { |w| can_hold.(z, w) } }.uniq - seen
    return nil if frontier.empty?
    seen |= frontier; d += 1
  end
  d
end
worst = 1; bad = []
leaves.each { |y| under[y.name].each { |x| d = dist.(y, x); (bad << [y.name, x.name, d]; worst = [worst, d].max) if d > 1 } }
if bad.empty?
  puts "   Whatever can be above a thing can hold it directly. The lemma applies as stated."
else
  puts "   Not everything that can be above a thing can hold it directly:"
  bad.sort_by { |b| -b[2] }.first(6).each { |y, x, d| puts "     #{an.(x)} under #{an.(y)} needs a chain of #{d} holdings (#{d - 1} things between)" }
  puts "   The lemma's single step node becomes a shortest allowed chain: up to #{worst - 1} things between, per re-hung thing."
end
keyed = m.kinds.flat_map { |k| k.holds.select { |r| r[:by] }.map { |r| "#{k.name}.#{r[:field]} by #{r[:by]}" } }
puts "   Keyed holdings (#{keyed.join('; ')}): two things with one key can arrive under one holder; meeting points and step nodes are kept to prevent it." unless keyed.empty?
puts "   This notation has no word for a rule tying what a thing is to what holds it, beyond which kinds a holding lists."
m.gaps.each { |g| puts "   BUT an undecided question in the description may become such a rule; read it before relying on the numbers below: #{g}" if g =~ /may be|only|whether/ }
puts
puts "3. Sufficient scope for a claim whose failure names k things and says only what pruning keeps"
puts "   (signature, top or not, above/under, same key, same field value, equality; with holders: also 'directly inside' for a named thing)"
puts "     k   things, no holders   with holders   light (at most one named thing is held under a key)   sequence scope"
between_keyed = keyed.empty? ? 0 : 1                    # one step node, to keep two things with one key apart
between = [worst - 1, between_keyed].max + (worst > 1 && !keyed.empty? ? 1 : 0)
ks.each do |k|
  a = 2 * k + (2 * k - 1) * between        # tops, named things; one re-hung link per named thing and per meeting point
  b = 3 * k + (2 * k - 1) * between        # holders too; re-hung links are then the holders' and the meeting points'
  c = 2 * k + k * (worst - 1)              # named things and tops; one link per named thing, no key collisions possible
  puts format("   %3d   %-19s  %-13s  %-52s  %s", k, a, b, c, "things - 1, or any fixed length")
end
puts "   (things between two kept things, per re-hung link: #{between}; for the light column: #{worst - 1})"
puts "   Sequence scope: for the light column it must be things - 1; 'any fixed length' holds only for the other two columns."
puts "   If the claim names keys or type values of its own (not through a kept thing), add that many to those types' scopes."
puts "   Declared types with a constant (#{m.constants.map { |c, of, _| "#{of}: #{c}" }.join(', ')}): the constant takes one atom of that type's scope, so give the type one more than the things." unless m.constants.empty?
puts "   Names/keys: at most one per kept keyed thing. Value types (int, bool): held whole; a check proves nothing about other widths."
