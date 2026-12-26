# FIX-RT-InterpolationAtRetainedPlaces~1: repair of red-team round 1

This round repairs the two red-team reviews of `packages/InterpolationAtRetainedPlaces` (passes a and b, both at head a8b687f):
- 1b/F01 is applied, with the same pattern repaired in 2.6(b).
- 1a/F01 is not actionable in this package.
- Every small correction and format note is applied.
- `Suggested.lean` now states two auxiliary bounds and says that no headline is statable.

## RT-InterpolationAtRetainedPlaces~1a/F01 (P1) — not actionable in this package: SimultaneousArithmeticRealization is a board design under review (three open [Design] heads), and no merge-order line places it before this roadmap; admitting it is the intake's decision, and moving 6.20(b)–(d) out would depart from the filed §20, a decision for a person

No edit of this package settles this. The cited sections exist at all three design heads, at the cited ids, and they state what 6.20(b)–(d) uses (table below). Restating them here would plan SimultaneousArithmeticRealization's sections again. FIX-DESIGN~2/F01 already settled the same objection as not actionable.

## RT-InterpolationAtRetainedPlaces~1b/F01 (P2) — applied

3.14(b), second sentence: "Under PrismAPI …" → "If Denom(A, d), then under PrismAPI …". (b′) names Denom(A, d) and K Galois. A negative-control Check compares d = 1 with d = 2 on the fork (1/2). Same pattern in 2.6(b): its second and third sentences now open "If Sink(x, M, u), then …".

## RT-InterpolationAtRetainedPlaces~1a/C01 (small correction) — applied

Needs lines and Dependencies gained:
- 2.8: PressureLawsAndTaggedPackets §§1.7 and 1.8.
- 3.12: PressureLawsAndTaggedPackets §2.3.
- 5.19: RestrictionSpacesOfStations §§1.4 and 1.6.

The same omission, found by a scan, was repaired in 1.4, 2.6, 2.10, 3.12, 3.13 and 3.14 (PrismAPI, Harvest, Packets, flows, kits, stamps, surcharge), with the contracts (table below).

## RT-InterpolationAtRetainedPlaces~1a/C02, RT-InterpolationAtRetainedPlaces~1b/C03 (small correction) — applied

`log_card_le_mul_add_two` and `finite_setOf_codeVolume_le` are deleted from `Suggested.lean`; 2.7(b) and 6.20(a) stay README targets. The docstring: "statements of the roadmap that are statable at the pins", two auxiliary bounds; no headline statable; 6.20(a) unstatable (grids, codes). The README's Formal statements paragraph and the Lean sentences of 2.7 and 6.20 follow.

## RT-InterpolationAtRetainedPlaces~1a/C03, RT-InterpolationAtRetainedPlaces~1b/C01 (small correction) — applied

- 5.22: the setup's field and embedding become F′ and v′ (statement, display, route step 3); a clause says only p is shared with the prism.
- 5.19: P is said to be a setup over K, the prisms the atlas's P_v = P_c; the route instantiates G = P, F′ = K, v′ = v.

## RT-InterpolationAtRetainedPlaces~1a/C04 (small correction) — applied

The homonyms list now includes the shards of SimultaneousArithmeticRealizationPartII. These are finite nonempty sets of repetitions, compared through lifts in its §2.3. The list adds that the shard of a load in 2.6(d) is a packet.

## RT-InterpolationAtRetainedPlaces~1a/N01 (format note) — applied

There is a new Conventions bullet, "Hyperfinite notation". It covers ℝˢ, ★, internal objects, legality and packing (HyperfiniteLengthCategories: Conventions, §§2.4, 2.5, 4.9–4.12). It also covers scales, ≼, moderate and tiny elements, R_G with val and res, and small types (HyperfiniteLengthCategoriesPartII: Conventions, §§1.2, 2.6, 2.7).

## RT-InterpolationAtRetainedPlaces~1a/N02 (format note) — applied

`Int.eq_zero_of_dvd_of_natAbs_lt_natAbs` is now attributed to Lean core in four places: the Formal statements paragraph, the route of 2.7, its *Needs:* line and the From Mathlib contract ("from Lean core, which Mathlib imports"). At the pin it is in `Init/Data/Int/Order.lean` of toolchain v4.37.0-rc1.

## RT-InterpolationAtRetainedPlaces~1a/N03 (format note) — applied

2.9 has a new Check, "All three terms at work", for one stamp ((1, 2), t = 1) with n = 2, b = 1, w = 2 and o = 1:
- the maximum is 0.613706;
- the slush is 257.494936;
- the ceiling is ≈ 258.108642·C;
- without the factor n, the maximum would be 1.306853.

## RT-InterpolationAtRetainedPlaces~1b/C02 (small correction) — applied

Layer 6's opening now explains its borrowed notation:
- M_I is the M of the scale I of the stage's dial, which is the scale of palette(x).
- g(one), Pair(one), U_t, roll_t, request, award, win(j) and score(j) are SimultaneousArithmeticRealization's notation (§§2.7, 2.8, 3.12, 3.13).

SimultaneousArithmeticRealization §2.7 was added to the Dependencies, the contracts and the scope.

## RT-InterpolationAtRetainedPlaces~1b/N01 (format note) — applied

In the Check of 3.12, "(PressureLawsAndTaggedPackets §2.12, Checks)" → "(PressureLawsAndTaggedPackets §2.12)". At its head that section defines discFactor(m) as 1 at powers of 2 and 4 otherwise.

## RT-InterpolationAtRetainedPlaces~1b/N02 (format note) — applied

Two remarks were removed from *Needs:* lines, leaving "PressureLawsAndTaggedPacketsPartIV §3.7" alone:
- 5.16: "(the pane and probe data of its route)". The section's opening sentence already says it.
- 5.19: "(the coupon bound of its route)". The route already says it.

## Evidence for 1a/F01: the cited sections at the three heads

The three open board pull requests "[Design] SimultaneousArithmeticRealization: submission" are #45010 (head 82ffd1f), #45034 (d96a925) and #45053 (0a2018a). The design README was read at each head. None of them is in `merge-order/ORDER.txt`, and the board's own folder holds only the filed text, the triage and two design reviews. The sections below have the same headings and, apart from how they cite SimultaneousFeasibilityOfPrices (§1.x or its Part II §0.x), the same content at all three heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.20(b) | SimultaneousArithmeticRealization §2.7 | yes, at all three heads ("Dials") | yes | the scale I = (J, l, L, G, M_I, B), with the M of the scale written M_I, and dust = 1/H |
| 6.20(b) | SimultaneousArithmeticRealization §2.8 | yes, at all three heads ("Stages and the register") | yes | one = a singleton shard; g(r) has masses ω(c)·width/W, with every ω(c) and W positive; Pair(r) |
| 6.20(b)–(c) | SimultaneousArithmeticRealization §3.12 | yes, at all three heads ("Items, demands and scripts") | yes | (c) demands: src and dst(j) of g(one), noise keys in U ⊔ {none}, tests src × Π Pair(one) → dst(j), volumes and number of noise keys at most M_I; (d) scripts, marks mask(u), keys win(j), request(r, j, S) |
| 6.20(c)–(d) | SimultaneousArithmeticRealization §3.13 | yes, at all three heads ("Tones, casts, palettes and direct prices") | yes | (c) casts, award(j) = request(r, j, score j), Meets; (d) palette(x), whose scale is I; (e) Direct, with the winner inequality used in 6.20(d) |
| 6.20(d) | SimultaneousArithmeticRealization §3.15 | yes, at all three heads ("Voices, shows, houses and Audience") | yes | (c) extra(x) gives each menu the tables p with Direct(x, p) and Voice(p) |

The Boundaries' prose citations §§3.15(e), 4.16 and 4.17 are also present at all three heads ("Audience"; "Hosts and hospitality"; "Scores and uniform fees").

## Checks

- **Elaboration.** `lake env lean` on `packages/InterpolationAtRetainedPlaces/Suggested.lean`, run from the content checkout, gives two warnings and no error. The warnings are "declaration uses `sorry`", at lines 57 and 70. The file imports `Mathlib.Analysis.SpecialFunctions.Log.Basic` only. It has no `set_option` and no sorried definition.
- **Signatures.** I elaborated a scratch copy of the file with `#check @…` for `side`, `log_card_le_mul_log_side`, `chunk` and `eq_of_chunk_eq_of_modEq`. Each type is its README statement (2.7, 2.7(b) first bound, 2.11(a)). Every binder is explicit and no section variables are in scope, so nothing changed.
- **Dependency check.** It printed `depcheck: 159 roadmaps, 840 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The unedited README gives the same line, so the edits added no roadmap-level edge. The reviews' counts (834 and 830) were taken against an older content checkout.
- **Section check.** It read the citations against the open heads of PressureLawsAndTaggedPackets (#7656), SimultaneousArithmeticRealizationPartII (#8905), PressureLawsAndTaggedPacketsPartIII (#8415), PressureLawsAndTaggedPacketsPartXI (#8338), RestrictionSpacesOfStations (#9131), PressureLawsAndTaggedPacketsPartV (#8425), PressureLawsAndTaggedPacketsPartIV (#8422), RestrictionSpacesOfStationsPartII (#9230), RestrictionSpacesOfStationsPartIV (#9137), RestrictionSpacesOfStationsPartV (#9182), SimultaneousFeasibilityOfPrices (#8975) and GlobalAndLocalRegisters (#9167). It printed `sections: 0 finding(s) against 2da4c884b393 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Citation leads.** `roadmaps resolve` lists the same six board-only citations as before: HyperfiniteLengthCategories and its Parts II, III and V, SimultaneousArithmeticRealization (now first reported at §2.7), and GlobalAndLocalRegistersPartV in the Boundaries prose. It reports no Lean name found nowhere.

## Supplier citations added on *Needs:* lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.6, 2.8 | PressureLawsAndTaggedPackets §1.7 | yes, at the open head ("Flows, contexts, dominance and rebates") | yes | the flow F of the statement |
| 2.8 | PressureLawsAndTaggedPackets §1.8 | yes ("The flow laws") | yes | the entropy clause holds under the flow laws |
| 3.12 | PressureLawsAndTaggedPackets §2.3 | yes ("Grading") | yes | the second sentence of (c) and (d) assume Grading |
| 2.10 | PressureLawsAndTaggedPackets §2.6 | yes ("Harvest") | yes | (b) and (c) assume Harvest(P) |
| 3.13 | PressureLawsAndTaggedPackets §2.12 | yes ("Packet estimates") | yes | (b) assumes Packets(P, c); dutyB uses discFactor |
| 1.4, 2.10, 3.12, 3.13, 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes ("Witt prisms") | yes | the hypothesis PrismAPI |
| 2.10, 3.13, 3.14, 5.19 | RestrictionSpacesOfStations §1.4 | yes ("Kits") | yes | the kit k |
| 1.4, 2.10, 3.12, 3.13, 3.14, 5.19 | RestrictionSpacesOfStations §1.6 | yes ("Stamps, slots and cells") | yes | the stamp s, t_s, ℓ_s and m_s(n) |
| 2.10, 3.13 | RestrictionSpacesOfStationsPartII §1.3 | yes ("Coordinates at a station") | yes | coord_L and surcharge(k) ≥ 0 |

## The adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.14(b), second sentence | K = ℚ, one lane, A = (1/2), f = (u, 0); d = 1 and d = 2 | At d = 1 the twist is p₂, so the right side is the tag of 0, which is true; the left side is shade(hue)(x, −u/2) = hue(x, u), which can fail. At d = 2 both sides are hue(x, u). | false without Denom, true with it | hypothesis added; negative-control Check |
| 3.14(b′) | the same instance at d = 2, without PrismAPI | both sides are hue(x, u), the hue being a dye by 1.3(b′) | true | hypotheses named |
| 2.6(b), sentences 2 and 3 | u = −1, any deck x | Without Sink, ent x/#I ≤ −1 would follow, which is false since ent ≥ 0. Sink(x, M, −1) fails already at J = ∅, since ent 0 = 0 > −1. | false without Sink | "If Sink(x, M, u)" added |
| 2.6(b) with Sink | I a point, x the point deck, M = 0, u = 0 | Sink holds: J = ∅ and J a point both give 0 ≤ 0. Then ent(m·q) ≤ 0 for m ≤ 1, and ent x/1 = 0 ≤ 0. | true | none |
| 5.22 with renamed letters | p = 2, N = 10, h = 1, μ = 0.01; the use in 5.19 with G = P, F′ = K, v′ = v | 0.720167 ≤ 0.752897, as before; the prism is over K, the desk's place is (p, v′) of F′ | true; letters only | F → F′, v → v′ |
| 5.19 notation | an atlas at (K, p, n, b), where P_c = P_v (RestrictionSpacesOfStationsPartV §1.1) | 9.056652 = 5.545177 + 3.511475, as before | true | sentence added |
| Layer 6: M_I and G | the dial witness of SimultaneousArithmeticRealization §2.7: G = 2^30720, M_I = G^64 | G ≤ M_I, since 30720 ≤ 1966080, as 6.20(c)'s route needs | true | sentence added |
| 2.9, new Check | one stamp ((1, 2), t = 1), n = 2, b = 1, w = 2, o = 1 | max(0, 2 − 2·log 2) = 0.613706; slush = 1 + 100·log 13 = 257.494936; sum 258.108642; without n, 1.306853 | true | Check added |
| `log_card_le_mul_log_side` | I empty; α = X(1)² with x = 1 | 0 ≤ 0; log 9 = 2·log 3 ≈ 2.197225 | true | none |
| `eq_of_chunk_eq_of_modEq` | m = 3, b = 2, modulus side(2 − log 3) = 3; pairs (7, 1) and (10, 1) | (7, 1): chunks 2 ≠ 0. (10, 1): equal chunks and congruent mod 3, but at distance 9 > e² ≈ 7.389 | true; the distance hypothesis is needed | none |

## For the maintainer

- `Suggested.lean` no longer declares `log_card_le_mul_add_two` or `finite_setOf_codeVolume_le`. No roadmap on main, no open roadmap pull request and no board package cites either name.
- Section 5.22 keeps its id and statement. Only the letters of the setup's field and embedding changed (F′, v′).
- SimultaneousArithmeticRealization is still not placed. 6.20 now cites its §2.7 as well, an id present at all three design heads. Whichever head is accepted, the intake has to order it before this roadmap. Its Parts II–V already stand at ORDER lines 624 and 633–635.

## Beyond the filed text

- In 3.14, the negative-control Check on Denom.
- In 2.9, the Check "All three terms at work".
- Two Conventions additions: the "Hyperfinite notation" bullet and the shard homonym.
- In Layer 6's opening, the sentence on M_I and SimultaneousArithmeticRealization's notation, with that roadmap's §2.7 added to the Dependencies, the contracts and the scope.
- The supplier citations added on the *Needs:* lines of 1.4, 2.6, 2.8, 2.10, 3.12, 3.13, 3.14 and 5.19, listed in the table above.

## Doubts about the filed text

None.

## Filed text

| filed section | here | disposition |
| --- | --- | --- |
| Notation paragraph | Conventions | same; two bullets added beside it (hyperfinite notation, the shard homonym) |
| §4 | 1.4 | same; *Needs:* line gains PressureLawsAndTaggedPacketsPartIII §3.7 and RestrictionSpacesOfStations §1.6 |
| §6 | 2.6 | reworded: in (b), Sink(x, M, u) is written as the hypothesis of the second and third sentences, as the filed "Then …; under the flow laws …" scopes it; *Needs:* line gains PressureLawsAndTaggedPackets §1.7 |
| §7 | 2.7 | same; the Lean-file sentence names the first bound only; Lean core attribution |
| §8 | 2.8 | same; *Needs:* line gains PressureLawsAndTaggedPackets §§1.7 and 1.8 |
| §9 | 2.9 | same; one Check added |
| §10 | 2.10 | same; *Needs:* line extended |
| §12 | 3.12 | same; *Needs:* line extended; one citation in a Check corrected |
| §13 | 3.13 | same; *Needs:* line extended |
| §14 | 3.14 | reworded: Denom(A, d) again governs the equivalence of (b), as it does in the filed sentence (1b/F01); (b′) names its hypotheses; one Check added; *Needs:* line extended |
| §16 | 5.16 | same; remark removed from the *Needs:* line |
| §19 | 5.19 | same; notation sentence added; *Needs:* line extended; remark removed |
| §20 | 6.20 | same; Layer 6 notation sentence added; Lean-file sentence removed; SimultaneousArithmeticRealization §2.7 added to the Dependencies (the filed SAR §§8, 12–13 and 15 are carried at the design ids 2.8, 3.12, 3.13 and 3.15) |

No row reads `corrected:`. This round departs from no filed statement: the 3.14(b) repair returns to the filed scope of the hypothesis.
