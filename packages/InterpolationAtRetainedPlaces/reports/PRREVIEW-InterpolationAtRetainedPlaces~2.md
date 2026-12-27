# Review of InterpolationAtRetainedPlaces (pull request #9373 at 0befce8)
**Verdict:** accepted

**Summary.** Accepted. The head is the one the previous review read, and an independent second pass finds no false or unsupported statement: the fifteen sampled sections and the four headline theorems (the ceiling, the spin, the dial and the discount) agree with the formal library at their locators, every numerical Check recomputes, and `Suggested.lean` elaborates with `sorry` as its only warning. The two small corrections and the format note of the previous review still stand, none blocking: the description says every roadmap off main is a consumer although four suppliers are neither on main nor in its merge-order paragraph, and the Downstream consumers list omits clauses that Parts II and V use. The human reviewers are left the same questions: four suppliers have no pull request, and two definitions of the Lean file coincide with the source library.

## C01 — The description says every roadmap off main is a consumer, but four suppliers are neither on main nor in its merge-order paragraph

A reader of the description concludes that this pull request can merge once the listed pull requests have. Its prose says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." At this head 4.15 and 6.21 need HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII (the Dependencies of Layers 4 and 6, lines 554 and 776), and 6.20(b)–(d) need SimultaneousArithmeticRealization §§2.7, 2.8, 3.12, 3.13 and 3.15 (line 776). None of the four is on main or has a pull request, so the merge-order paragraph does not list them; the first three stand before this roadmap in the merge order, and the fourth has no line in it.

A sentence that would be right: "Four suppliers are not yet pull requests: HyperfiniteLengthCategories and its Parts II and III, which 4.15 and 6.21 use, and SimultaneousArithmeticRealization, which 6.20(b)–(d) use and which the merge order does not yet place. This pull request merges after them."

## C02 — The Downstream consumers list leaves out clauses that Parts II and V use at their heads

The list records who depends on which clause, so a later change to an unlisted clause would not show as touching a consumer. In the bullet for Part II (line 781), the cancellation of a nonzero multiplier in a tag, 1.3(a), is missing: the route at line 592 of the InterpolationAtRetainedPlacesPartII README uses it ("a tag of d·y cancels d"). The bullet for Part V (line 784) names only 5.16(d) of the hearing section, while the InterpolationAtRetainedPlacesPartV README also uses 5.16(a) (its lines 89, 210 and 286) and 5.16(b) (lines 278 and 611). Adding 1.3(a) to the first bullet and 5.16(a)–(b) to the second fixes it.

Part II also names 2.10(b)–(c), 3.13(b) and 3.14 (its lines 596, 536 and 377), each time to say that its many-input statement specialises to them; the bullet's closing clause on many-input forms covers 3.13, and would cover the other two if it named masked caps and twists as well.

## N01 — The opening overview runs to about 940 words, against the guide's 500 or so for a long roadmap

The four headline statements with all their hypotheses make most of the length. If a shorter opening is wanted, they could stand under a `## How to read the build` heading directly after the overview, or the overview could keep each in one clause.

## Verified sound

Earlier remarks at this head (the previous review had no finding): C01 not repaired, the description still has the quoted sentence; C02 not repaired, lines 781 and 784 are unchanged; N01 unchanged. The folder has no changed line since that review.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 marks | predicate holding nowhere; A = 0; "f = 0" | nowhere: zero law fails; A = 0: all maps 0; Fr/Mark.lean fields sub, carry, vanish, zero, and neg, add, of_sub, sum, pull, all, both, Stronger | true | none |
| 1.2 shades, dyes, clearing | (1/2, 1/3) over ℚ; d = 0 | 6 clears to (3, 2), 12 to (6, 4) = 2·(3, 2); Clears has d ≠ 0; exists_recast₂, pass_iff, shade_iff as stated | true | none |
| 1.3 hue | n = 0; t = 0.3, 0.2 at n = 5, 3; c = 0 | m(0) = 0; ⌈1.5⌉ = 2 ≥ ⌈1⌉ = 1, ⌈0.9⌉ = ⌈0.6⌉ = 1, ⌊1.5⌋ = 1 < 1.5; tag_mul_cancel has hc : c ≠ 0 | true | none |
| 1.4 dye mask | A = 1; A_12 = 1 only | maskMap = spray(v − u); act_palette asks A σ i j ≠ 0 → shades σ i = shades σ j, without PrismAPI; dyeMask_vanish as (c) | true | none |
| 2.6 sinks, loads | I empty; diagonal deck; #I = 1 | 0 ≤ 0; ent y ≤ 2·ent y, mean ent y/2; Sink #J ≤ M + 1, quote 2(u − floor) in Fr/Shard.lean | true | none |
| 2.7 boxes | x = 0, 1, 2, 2.5, −10; α = X(1)² | side 1, 3, 8, 13, 1; log 13 = 2.564949; 0 > −9; 2·log 3 = 2.197225 both sides; Tin.log_card, log_card_le | true | none |
| 2.8 small decks | w = z = 3; cube on ℤ, w = 1; I = ℕ | 40.171 ≤ 54.598; support {0, 1, 2}, log 3 = 1.098612 ≥ 1; Small(f, 2) for {2}; Capacity.lean both, expand, ent_le, ent_cube | true | none |
| 2.9(b) ceiling (headline) | ℚ(i), two stamps, n = 4; I empty; one stamp n = 2, w = 2, o = 1 | ℓ = 1.961659 = nΣtℓ, breadth 6 ≤ 10; 161.943791; 0.613706 + 257.494936; Fr/Ceiling.lean ceiling: sep, bound, hw, trim, tag, Harvest, Galois | true | none |
| 2.10 masked cap, coat | n = 2, u = v = o = 1; J empty | max(0, −0.386294) = 0, mcap = 252.490665; coat hypotheses 0 ≤ u + d, 0 ≤ v + d, M + 1 ≤ e^d in Fr/Coat.lean | true | none |
| 2.11 granules | m = 3, b = 2: (7, 1), (10, 1); w = g = 1/2; w = 3, g = 1 | side = 3; chunks 2 ≠ 0; 3 ≡ 0 at distance 9 > 7.389; 0.693147 ≤ 1.106531; 3.044522 ≤ 3.367879 | true | none |
| 3.12 swatches | ℚ(i), basis (1, i); m = 3; #I = 3, #L = 2 | 2 + 2D ≤ 10D, radius 3, r ≤ 4; discFactor(3) = 4 gives 3·2R_K; 12/3 = 4 = 2·2; mono_paint, all_paint, direct_load | true | none |
| 3.13(b) spin (headline) | D = 2, #L = 1, m = 1, ℓ = log 2, g = 1, w = 10; w = −1 | 2·(20 − 0.693147 − 0.735759) = 37.142188; side(−1) = 1, 0 ≥ −C; Fr/Spin.lean spin: hn, pack, hw : 10 ≤ w, hg | true | none |
| 3.14 twists | ℚ, A = (1/2), d = 1, 2 | flare = log 2 + 12 = 12.693147, e^8.693147 = 5961.9 ≥ 3; d = 1: twist = p₂, left side hue(x, u); twist_tag has Denomu | true | none |
| 4.15 dial (headline) | s = ((1, 2), 1), x = 1.5; reversed convention | 0.405465 + 0.287682 = 0.693147; id ∘ 0 = 0 ≠ id; Fr/Dial.lean dial, dial_on, notch_rank, dial_rank with c : s.Cell x y | true | none |
| 5.17 dispatch, solo, duo | m = 0; K = ℚ | β_X = 1, g_X = F (RestrictionSpacesOfStationsPartIV §4.16(b)); dispatch, solo, Letter.label, Letter.duo hypotheses as (b)–(d) | true | none |
| 5.18 value | m = 0 | Θ = F^L, weave = T^I, lengths 0; weave_in, weave_cost, weave_floor, warp, Letter.value (int, base, maps, pk, ud, tag) | true | none |
| 5.19 discount (headline) | D = 2, #L = 1, m = b = n = 1, p = 2 | 4·(1.896283 + 0.367879) = 9.056652 = 5.545177 + 3.511475; RM/Price.lean discount: hb, l, int, note, base, maps, pk, ud, le | true | none |
| 5.22 price | p = 2, N = 10, h = 1, μ = 0.01; p = 3, N = 5, h = 2, μ = 0.3 | 0.720167 ≤ 0.752897, N·err = 0.717735 ≤ 0.742897; depths (9, 11, 13, 17, 20), 2.562739 ≤ 3.037151; 0.024573; Mesh.price | true | none |
| 6.20 codes, broad scripts | masses 1/2, 1/3, x = 1; mass 0 | enumeration gives 8 codes, n ≤ 6; finite_code asks 0 < mass; rich asks Broad, Meets, RichAt at request(r, j, 0) | true | none |
| 6.21 pools, orePi | I empty; two factors | count 0, cap 0, dim 0; Pool has book, rich, Small Ω; Prediction: Mod a, ht ≤ res a ≤ (1 + δ)·ht | true | none |
| `log_card_le_mul_log_side` | I empty; α = X(1)² | #α ≤ side^0 = 1, 0 ≤ 0; 2.197225 both sides; residues mod side(x) injective since diff < e^x ≤ side | true | none |
| `eq_of_chunk_eq_of_modEq` | (7, 1), (10, 1) at m = 3, b = 2; m = 0 excluded | i − j = m·(i/m − j/m) for Euclidean division; quotient diff < e^b/m ≤ side(b − log m), so 0 | true | none |

- Locators checked against the text: the 15 sampled sections and the four headlines against 26 files of OAI26lib at 25d68c0 (Mark, Shade, Crayon, W/Tag, Shard, Tin, Capacity, Ceiling, Coat, Granule, Swatch, Spin, Twist, Dial, Dispatch, Bundle, Braid, Salvo, Price, Sale, Probe/Value, Probe/Reel, Flux/Rich, Broad, Pool, OrePi); OAI26TSF Definitions 8.12, 8.14, 8.16, 8.20, 15.2, 15.16, Example 8.15, Theorems 8.19 and 15.1, §15.2 at printed pp. 172–176, 399, 405, 406; OAI26BSD Definitions 3.28, 3.32, 3.42, 3.44 and Proposition 3.43 at pp. 50, 52, 63, 68. All as cited.
- Library declarations opened at the pin: `IsLocalization.exist_integer_multiples_of_finite` (RingTheory/Localization/Integer.lean), `exists_integral_multiples` (RingTheory/DedekindDomain/IntegralClosure.lean), `Ideal.absNorm_mem` (RingTheory/Ideal/Norm/AbsNorm.lean), `IsGalois.card_aut_eq_finrank` (FieldTheory/Galois/Basic.lean), `NumberField.Embeddings.card`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` (with 0 ≤ a), `Real.log_le_sub_one_of_pos`, `Algebra.TensorProduct.basis` (RingTheory/TensorProduct/Free.lean), `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`: all exist with the hypotheses used. Neither library has the side, the box count or the chunk.
- Cross-roadmap citations: 185 in the Dependencies paragraphs (table below); 180 resolve to a heading (155 at 12 open heads, 25 in the board designs of HyperfiniteLengthCategories I–III), 5 to SimultaneousArithmeticRealization have no roadmap text; the cited clauses of 32 sections (93 citations) were read for the use, the other 87 matched by heading.
- Automatic checks: every check passed at this head. Dependency check, rerun: `depcheck: 166 roadmaps, 927 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Section check, rerun: `sections: 0 finding(s) against 83b55e7459fb`. Nothing changes outside the folder; `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Elaboration: `lake env lean` on `Suggested.lean` gives two warnings "declaration uses `sorry`" (lines 57, 70) and nothing else; one Mathlib import, no `set_option`, no sorry'd data. Elaborated types of the four declarations compared with 2.7(b) and 2.11(a): same hypotheses, no lost binder.
- One-tactic probe on a copy: `simp [side]`, `simp_all [chunk, side]`, `omega`, `positivity`, `exact?`, `rfl` and `aesop` fail on both theorems; no padding. Headlines: the ceiling 2.9(b), the spin 3.13(b), the dial 4.15(b)–(c) and the discount 5.19 are not statable at the pins (setups, kits, atlases, length categories are in neither library), and the module docstring names each.
- Filed text: 21 sections compared; departures: none. Renamings stated in the Conventions (palette → wire, cap → mcap, Fits → Reach, pal → coef, flare → spot, read → yield, rod → pen); the hypothesis Denom(A, d) of 3.14(b) and the Sink hypotheses of 2.6(b) are corrections of earlier findings; LinearFormsInLogarithms §3.3 is carried as the Mathlib lemmas it stands for. Beyond the filed text: 5.22, the primed clauses, the Checks, the Lean file.
- Ownership against open pull requests: searched by object (panes, scanners, floors, mesh coupons, Pays, dials, hearing, shades) in the heads of Parts II–V and RestrictionSpacesOfStationsPartV; 5.16 and 5.22 cite the panes and scanners of RestrictionSpacesOfStationsPartV §1.1, which states no coupon, and the other hits are homonyms or citations of this roadmap.

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes, open head | subject matches | heading "Worlds: hits, quietness, tags and carrying" |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | desks with finite nonempty alphabets, PowerTag, Vanish |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | yes | reveals, merges, (d)(i) vanishing of functions |
| 1.1 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | yes | budgets, packets (c), good flows (d) |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | desks with finite nonempty alphabets, PowerTag, Vanish |
| 1.3 | PressureLawsAndTaggedPackets §1.4 | yes, open head | subject matches | heading "Two-sided ghost sequences" |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes, open head | subject matches | heading "Worlds: hits, quietness, tags and carrying" |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | desks with finite nonempty alphabets, PowerTag, Vanish |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | yes, open head | subject matches | heading "The world rules" |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | yes, open head | yes | Harvest second clause wt·H ≤ #J(max(0, B − ℓ) + 100 log(4 + B + breadth + ℓ)); entries, separated |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI, map(u) Teichmüller with ghost_0 of size e^(−μ) |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, open head | yes | PrismAPI holds |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, open head | yes | (c) WAPI under PrismAPI, (d) WAPI |
| 1.3 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes, open head | subject matches | heading "The calculus of tags" |
| 1.3 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | b ≤ 2a, m(n) = ⌈nt⌉, order ≤, fine length tℓ |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI, map(u) Teichmüller with ghost_0 of size e^(−μ) |
| 1.4 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | yes | reveals, merges, (d)(i) vanishing of functions |
| 1.4 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | b ≤ 2a, m(n) = ⌈nt⌉, order ≤, fine length tℓ |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading: flow laws, desk with e = log #α and ht = 0, image clause |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | subject matches | heading "Decks" |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | ent ≤ log #support; ent of prod additive |
| 2.5 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | yes | reveals, merges, (d)(i) vanishing of functions |
| 2.5 | RestrictionSpacesOfStations §4.14 | yes, open head | subject matches | heading "Charges, kernels and gaps" |
| 2.5 | RestrictionSpacesOfStations §4.16 | yes, open head | subject matches | heading "Domination as a marginal" |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | yes | budgets, packets (c), good flows (d) |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.2 | yes, open head | subject matches | heading "Independent products and powers of decks" |
| 2.6 | PressureLawsAndTaggedPackets §1.7 | yes, open head | subject matches | heading "Flows, contexts, dominance and rebates" |
| 2.6 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | heading "The flow laws" |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading: flow laws, desk with e = log #α and ht = 0, image clause |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | order on tests, calculus of ent |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | subject matches | heading "Decks" |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | ent ≤ log #support; ent of prod additive |
| 2.6 | RestrictionSpacesOfStations §4.15 | yes, open head | yes | Quote_m by two rules |
| 2.6 | RestrictionSpacesOfStations §4.16 | yes, open head | subject matches | heading "Domination as a marginal" |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | yes | budgets, packets (c), good flows (d) |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.2 | yes, open head | subject matches | heading "Independent products and powers of decks" |
| 2.7 | PressureLawsAndTaggedPackets §1.7 | yes, open head | subject matches | heading "Flows, contexts, dominance and rebates" |
| 2.7 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | heading "The flow laws" |
| 2.7 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | subject matches | heading "Decks" |
| 2.7 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | ent ≤ log #support; ent of prod additive |
| 2.7 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | yes | budgets, packets (c), good flows (d) |
| 2.8 | PressureLawsAndTaggedPackets §1.7 | yes, open head | subject matches | heading "Flows, contexts, dominance and rebates" |
| 2.8 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | heading "The flow laws" |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | yes | (b) support(push(x, k)) = k(support x); (c) support(x + y) = support x + support y, map additive |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | ent ≤ log #support; ent of prod additive |
| 2.8 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | yes | (c) packet deck: ent = e(d_p), support the range of the signal, budget ht(d_p); (d) good flows |
| 2.9 | PressureLawsAndTaggedPackets §2.6 | yes, open head | yes | Harvest second clause wt·H ≤ #J(max(0, B − ℓ) + 100 log(4 + B + breadth + ℓ)); entries, separated |
| 2.9 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits with cost ≥ 0 |
| 2.9 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | b ≤ 2a, m(n) = ⌈nt⌉, order ≤, fine length tℓ |
| 2.9 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | surcharge = log[K:ℚ] + cost + 1 ≥ 0; act; size bounds |
| 2.10 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading: flow laws, desk with e = log #α and ht = 0, image clause |
| 2.10 | PressureLawsAndTaggedPackets §2.6 | yes, open head | yes | Harvest second clause wt·H ≤ #J(max(0, B − ℓ) + 100 log(4 + B + breadth + ℓ)); entries, separated |
| 2.10 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI, map(u) Teichmüller with ghost_0 of size e^(−μ) |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | order on tests, calculus of ent |
| 2.10 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | ent ≤ log #support; ent of prod additive |
| 2.10 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | yes | reveals, merges, (d)(i) vanishing of functions |
| 2.10 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits with cost ≥ 0 |
| 2.10 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | b ≤ 2a, m(n) = ⌈nt⌉, order ≤, fine length tℓ |
| 2.10 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | surcharge = log[K:ℚ] + cost + 1 ≥ 0; act; size bounds |
| 2.11 | PressureLawsAndTaggedPackets §1.6 | yes, open head | subject matches | heading "Reads, tests and recoverability" |
| 2.11 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | heading "The flow laws" |
| 2.11 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading: flow laws, desk with e = log #α and ht = 0, image clause |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | order on tests, calculus of ent |
| 3.12 | PressureLawsAndTaggedPackets §1.10 | yes, open head | subject matches | heading "Batches and excess" |
| 3.12 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading: flow laws, desk with e = log #α and ht = 0, image clause |
| 3.12 | PressureLawsAndTaggedPackets §2.12 | yes, open head | yes | discFactor 1 on powers of 2, else 4; branch and all-colours clauses as in 3.12 |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI, map(u) Teichmüller with ghost_0 of size e^(−μ) |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, open head | yes | (c) WAPI under PrismAPI, (d) WAPI |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes, open head | yes | tilings and their radius |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes, open head | subject matches | heading "The calculus of tags" |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.3 | yes, open head | yes | Out, Copy, spreads, tags of copies under WAPI |
| 3.12 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits with cost ≥ 0 |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | b ≤ 2a, m(n) = ⌈nt⌉, order ≤, fine length tℓ |
| 3.12 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | surcharge = log[K:ℚ] + cost + 1 ≥ 0; act; size bounds |
| 3.13 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading: flow laws, desk with e = log #α and ht = 0, image clause |
| 3.13 | PressureLawsAndTaggedPackets §2.12 | yes, open head | yes | discFactor 1 on powers of 2, else 4; branch and all-colours clauses as in 3.12 |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI, map(u) Teichmüller with ghost_0 of size e^(−μ) |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | yes | reveals, merges, (d)(i) vanishing of functions |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.3 | yes, open head | yes | Out, Copy, spreads, tags of copies under WAPI |
| 3.13 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits with cost ≥ 0 |
| 3.13 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | b ≤ 2a, m(n) = ⌈nt⌉, order ≤, fine length tℓ |
| 3.13 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | surcharge = log[K:ℚ] + cost + 1 ≥ 0; act; size bounds |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI, map(u) Teichmüller with ghost_0 of size e^(−μ) |
| 3.14 | RestrictionSpacesOfStations §1.1 | yes, open head | subject matches | heading "Sizes of numbers and matrices" |
| 3.14 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits with cost ≥ 0 |
| 3.14 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | b ≤ 2a, m(n) = ⌈nt⌉, order ≤, fine length tℓ |
| 3.14 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | surcharge = log[K:ℚ] + cost + 1 ≥ 0; act; size bounds |
| 4.15 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | b ≤ 2a, m(n) = ⌈nt⌉, order ≤, fine length tℓ |
| 4.15 | RestrictionSpacesOfStations §1.7 | yes, open head | subject matches | heading "Roofs and the parameters of a station" |
| 4.15 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | radial views on [a, b]; rank of a slice is the difference |
| 4.15 | RestrictionSpacesOfStations §3.12 | yes, open head | subject matches | heading "Approximate inclusion, split subobjects, sized views" |
| 4.15 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live slots and moderation |
| 4.15 | HyperfiniteLengthCategories §2.4 | yes, board design | subject matches | heading "Germs at bounded support; internal types" |
| 4.15 | HyperfiniteLengthCategories §4.9 | yes, board design | subject matches | heading "Spaces, laws, plots, legal elements" |
| 4.15 | HyperfiniteLengthCategories §4.10 | yes, board design | subject matches | heading "Legality on internal types" |
| 4.15 | HyperfiniteLengthCategories §4.11 | yes, board design | subject matches | heading "Closure rules of legality" |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | subject matches | heading "The horizon and the scales" |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.4 | yes, board design | subject matches | heading "Density of scales" |
| 4.15 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | subject matches | heading "The residue field and the residue map" |
| 4.15 | HyperfiniteLengthCategoriesPartIII §2.4 | yes, board design | subject matches | heading "Length categories at a scale" |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, board design | subject matches | heading "Wire maps that descend; binary products" |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | subject matches | heading "Maps, images and kernels" |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | subject matches | heading "Injective and surjective maps; isomorphisms" |
| 5.16 | PressureLawsAndTaggedPackets §1.4 | yes, open head | subject matches | heading "Two-sided ghost sequences" |
| 5.16 | PressureLawsAndTaggedPackets §1.5 | yes, open head | subject matches | heading "Worlds: hits, quietness, tags and carrying" |
| 5.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI, map(u) Teichmüller with ghost_0 of size e^(−μ) |
| 5.16 | PressureLawsAndTaggedPacketsPartIV §3.7 | yes, open head | yes | Rebates(G) under flow laws and Probing; route holds meshes, values, coupons |
| 5.16 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes, open head | subject matches | heading "The calculus of tags" |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | subject matches | heading "Relative indices, lengths and gaps" |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.4 | yes, open head | subject matches | heading "The localised ring and its lattices" |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.5 | yes, open head | subject matches | heading "Reduction modulo an element; clean elements" |
| 5.16 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | subject matches | heading "Crates" |
| 5.16 | RestrictionSpacesOfStationsPartV §1.1 | yes, open head | yes | ceiling depth, panes, scanners with fit; states no coupon |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI, map(u) Teichmüller with ghost_0 of size e^(−μ) |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, open head | yes | (c) WAPI under PrismAPI, (d) WAPI |
| 5.17 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | surcharge = log[K:ℚ] + cost + 1 ≥ 0; act; size bounds |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.4 | yes, open head | subject matches | heading "The localised ring and its lattices" |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.5 | yes, open head | subject matches | heading "Reduction modulo an element; clean elements" |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.6 | yes, open head | subject matches | heading "Canonical lattices and cuts" |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.7 | yes, open head | subject matches | heading "Forks: the Chinese remainder theorem in F" |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | subject matches | heading "Crates" |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.10 | yes, open head | subject matches | heading "Branch powers and stitching" |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.12 | yes, open head | subject matches | heading "The separated lattice and representatives" |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.15 | yes, open head | subject matches | heading "Lanes, matrix maps and masts" |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.16 | yes, open head | yes | cabins, c_X = X_j^m; (b) m = 0 gives g_X = F |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.17 | yes, open head | yes | r realises M at X |
| 5.18 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | surcharge = log[K:ℚ] + cost + 1 ≥ 0; act; size bounds |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | subject matches | heading "Relative indices, lengths and gaps" |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.4 | yes, open head | subject matches | heading "The localised ring and its lattices" |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.5 | yes, open head | subject matches | heading "Reduction modulo an element; clean elements" |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.10 | yes, open head | subject matches | heading "Branch powers and stitching" |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.12 | yes, open head | subject matches | heading "The separated lattice and representatives" |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.15 | yes, open head | subject matches | heading "Lanes, matrix maps and masts" |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.16 | yes, open head | yes | cabins, c_X = X_j^m; (b) m = 0 gives g_X = F |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.17 | yes, open head | yes | r realises M at X |
| 5.22 | PressureLawsAndTaggedPackets §1.4 | yes, open head | subject matches | heading "Two-sided ghost sequences" |
| 5.22 | PressureLawsAndTaggedPackets §1.5 | yes, open head | subject matches | heading "Worlds: hits, quietness, tags and carrying" |
| 5.22 | PressureLawsAndTaggedPackets §1.6 | yes, open head | subject matches | heading "Reads, tests and recoverability" |
| 5.22 | PressureLawsAndTaggedPackets §1.7 | yes, open head | subject matches | heading "Flows, contexts, dominance and rebates" |
| 5.22 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | heading "The flow laws" |
| 5.22 | PressureLawsAndTaggedPackets §2.2 | yes, open head | subject matches | heading "Probing" |
| 5.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI, map(u) Teichmüller with ghost_0 of size e^(−μ) |
| 5.22 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | order on tests, calculus of ent |
| 5.22 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | subject matches | heading "Relative indices, lengths and gaps" |
| 5.22 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | subject matches | heading "Crates" |
| 5.22 | RestrictionSpacesOfStationsPartV §1.1 | yes, open head | yes | ceiling depth, panes, scanners with fit; states no coupon |
| 5.19 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | desks with finite nonempty alphabets, PowerTag, Vanish |
| 5.19 | PressureLawsAndTaggedPackets §2.5 | yes, open head | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, open head | yes | (c) WAPI under PrismAPI, (d) WAPI |
| 5.19 | PressureLawsAndTaggedPacketsPartIV §3.7 | yes, open head | yes | Rebates(G) under flow laws and Probing; route holds meshes, values, coupons |
| 5.19 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits with cost ≥ 0 |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | b ≤ 2a, m(n) = ⌈nt⌉, order ≤, fine length tℓ |
| 5.19 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | surcharge = log[K:ℚ] + cost + 1 ≥ 0; act; size bounds |
| 5.19 | RestrictionSpacesOfStationsPartV §1.1 | yes, open head | yes | ceiling depth, panes, scanners with fit; states no coupon |
| 5.19 | RestrictionSpacesOfStationsPartV §1.2 | yes, open head | subject matches | heading "Lands" |
| 5.19 | RestrictionSpacesOfStationsPartV §1.6 | yes, open head | yes | req(X, Y)(v) = Σ_i (1/a_i − 1/b_i)·len |
| 5.19 | RestrictionSpacesOfStationsPartV §2.7 | yes, open head | yes | rods; a pen is a rod from L to L |
| 5.19 | RestrictionSpacesOfStationsPartV §2.8 | yes, open head | yes | winds, gusts, ballasts |
| 5.19 | RestrictionSpacesOfStationsPartV §3.10 | yes, open head | yes | rooms, lit chips (order 0 when unlit), berths |
| 5.19 | RestrictionSpacesOfStationsPartV §3.16 | yes, open head | yes | Note(s, r, M) for a pen r |
| 6.20 | SimultaneousFeasibilityOfPrices §1.1 | yes, open head | subject matches | heading "Grids, shapes, contexts, clocks, tables and catalogs" |
| 6.20 | SimultaneousFeasibilityOfPrices §1.4 | yes, open head | subject matches | heading "Blocks, bundles and their prices" |
| 6.20 | SimultaneousFeasibilityOfPrices §1.5 | yes, open head | yes | (b) G ≤ G³ ≤ M; dust = 1/H |
| 6.20 | SimultaneousFeasibilityOfPrices §1.6 | yes, open head | subject matches | heading "Rolls, coupons and palettes" |
| 6.20 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head | yes | menus, extras, rkey |
| 6.20 | SimultaneousArithmeticRealization §2.7 | no readable text | not checked | not on main, no pull request, no design on the board |
| 6.20 | SimultaneousArithmeticRealization §2.8 | no readable text | not checked | not on main, no pull request, no design on the board |
| 6.20 | SimultaneousArithmeticRealization §3.12 | no readable text | not checked | not on main, no pull request, no design on the board |
| 6.20 | SimultaneousArithmeticRealization §3.13 | no readable text | not checked | not on main, no pull request, no design on the board |
| 6.20 | SimultaneousArithmeticRealization §3.15 | no readable text | not checked | not on main, no pull request, no design on the board |
| 6.21 | GlobalAndLocalRegisters §2.5 | yes, open head | subject matches | heading "Inputs" |
| 6.21 | GlobalAndLocalRegisters §3.7 | yes, open head | subject matches | heading "Registers and arrows" |
| 6.21 | GlobalAndLocalRegisters §3.8 | yes, open head | subject matches | heading "The register signature" |
| 6.21 | GlobalAndLocalRegisters §3.9 | yes, open head | subject matches | heading "Bundles, capacity, cost and entropy readers" |
| 6.21 | GlobalAndLocalRegisters §5.13 | yes, open head | yes | mills; (v) zones of ores and projections |
| 6.21 | HyperfiniteLengthCategories §2.4 | yes, board design | subject matches | heading "Germs at bounded support; internal types" |
| 6.21 | HyperfiniteLengthCategories §2.5 | yes, board design | subject matches | heading "Transfer and the quotation" |
| 6.21 | HyperfiniteLengthCategories §4.9 | yes, board design | subject matches | heading "Spaces, laws, plots, legal elements" |
| 6.21 | HyperfiniteLengthCategories §4.10 | yes, board design | subject matches | heading "Legality on internal types" |
| 6.21 | HyperfiniteLengthCategories §4.11 | yes, board design | subject matches | heading "Closure rules of legality" |
| 6.21 | HyperfiniteLengthCategories §4.12 | yes, board design | subject matches | heading "Packing, quantifiers over testable types, sections, selection" |
| 6.21 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | subject matches | heading "The horizon and the scales" |
| 6.21 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | subject matches | heading "The residue field and the residue map" |
| 6.21 | HyperfiniteLengthCategoriesPartII §2.7 | yes, board design | subject matches | heading "Legal residue families; small types" |
| 6.21 | HyperfiniteLengthCategoriesPartII §4.12 | yes, board design | subject matches | heading "Residue sums and averages at a scale" |
| 6.21 | HyperfiniteLengthCategoriesPartIII §2.7 | yes, board design | subject matches | heading "Detection, length, rank–nullity and modularity for zones" |
| 6.21 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | subject matches | heading "Maps, images and kernels" |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, board design | subject matches | heading "Hyperfinite products and meets" |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, board design | subject matches | heading "Weights and the dimension of a hyperfinite product" |
| 6.21 | SimultaneousFeasibilityOfPrices §1.4 | yes, open head | subject matches | heading "Blocks, bundles and their prices" |

Downstream use: the entropy ceiling 2.9(b), as InterpolationAtRetainedPlacesPartII applies it (its Scope names "the entropy ceiling and slush"), 8 clauses: K Galois → Mathlib `IsGalois.card_aut_eq_finrank`; setup with Harvest → PressureLawsAndTaggedPackets §2.6; desk and H_x → PressureLawsAndTaggedPackets §1.9; kit, coord_L, surcharge → RestrictionSpacesOfStations §1.4, RestrictionSpacesOfStationsPartII §1.3; stamps, bands, t, ℓ, m → RestrictionSpacesOfStations §1.6; entries and Tagged → PressureLawsAndTaggedPackets §2.6 and 1.3; separated profiles, ℓ, breadth → 2.9(a); C = D·#L → `NumberField.Embeddings.card`.

Downstream use: the discount 5.19, as InterpolationAtRetainedPlacesPartII applies it, 10 clauses: atlas → RestrictionSpacesOfStationsPartV §1.1; Laws(P) → PressureLawsAndTaggedPackets §2.5; stamp → RestrictionSpacesOfStations §1.6; integral M → RestrictionSpacesOfStations §1.1; pen and Note → RestrictionSpacesOfStationsPartV §§2.7 and 3.16; land, berths, r^* → RestrictionSpacesOfStationsPartV §§1.2, 2.7 and 3.10; ballast, gust, dusk → RestrictionSpacesOfStationsPartV §§2.8 and 1.1; fee as req → RestrictionSpacesOfStationsPartV §1.6; Masked, read, Q, exact → PressureLawsAndTaggedPackets §§1.6 and 1.9, RestrictionSpacesOfStationsPartII §1.3; the coupon's price and the values → 5.22 and 5.18(b).

Downstream use: the dial 4.15(b)–(c), as InterpolationAtRetainedPlacesPartIV applies it, 7 clauses: station parameters → RestrictionSpacesOfStations §1.7; length category with a signature → HyperfiniteLengthCategoriesPartIII §2.4 (board design); legality → HyperfiniteLengthCategories §§4.9–4.11 (board design); slots, restrictions, cells, μ_s → RestrictionSpacesOfStations §1.6; live slots → RestrictionSpacesOfStationsPartII §1.1; binary products and bijective maps → HyperfiniteLengthCategoriesPartIII §§3.10 and 3.13 (board design); radial views, slice ranks, res → RestrictionSpacesOfStations §3.11, HyperfiniteLengthCategoriesPartII §2.6 (board design). In Lean none of the three is statable at the pins, as the module docstring says: the carriers are in neither library and no supplier is on main.

Overlap check: read InterpolationAtRetainedPlacesPartII, InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartIV, InterpolationAtRetainedPlacesPartV and RestrictionSpacesOfStationsPartV (the open list; the lists on main and by results are empty); nothing shared: Parts II–V leave marks, hues, loads, boxes, the ceiling, caps, chunks, paints, Masked, Discount and broad scripts to this roadmap, and RestrictionSpacesOfStationsPartV owns the meshes, panes and scanners that 5.16 and 5.22 cite.

Source independence: 25 passages compared with 3 sources (the 15 sampled sections and the four headline sections against the declarations and docstrings of OAI26lib; OAI26TSF Definition 8.12, the one-record estimate before Definition 8.14, Example 8.15, Definition 8.16 and Theorem 8.19 with the paragraph after it, against 2.7, 3.12, 1.4, 5.17 and 2.9; OAI26BSD for its locators), none shared beyond object names, formulas and the title of Example 8.15 used as a title. Largest share OAI26lib, 22 of 37 locator sites. Contents compared with the file tree of OAI26lib: each section takes one or two files in the order the Needs lines force (1.2 needs 1.1, 1.3 needs 1.2, 1.4 needs 1.3, 2.10 needs 2.6, 2.8 and 2.9, 3.12 needs 2.10, 3.13 needs 3.12, 5.17 needs 5.16, 5.18 needs 5.17, 5.19 needs 5.18 and 5.22, 6.21 needs 6.20), and Layers 2 and 5 cut across folders: independent.

Research link: the ceiling, spin, dial and discount are steps of the formal proof of Theorem 15.1, interpolation at all retained places, of OpenAI (2026), Finiteness of Tate–Shafarevich groups, with its Theorem 8.19; that collection's proofs on zeros of elliptic L-functions, ranks and Ш apply it. Rests on the README's Summary and OAI26TSF pp. 172–176 and 399, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the ceiling, spin, dial and discount are Frost/Ceiling, Frost/Spin, Frost/Dial and Rectangle/Mail/Price of the OpenAI collection at 25d68c0, which I opened. Field: number theory. No cited author matches CBirkbeck. The lowest rung (2.7, 2.11) is stated against Mathlib.

## Not verifiable

- SimultaneousArithmeticRealization §§2.7, 2.8, 3.12, 3.13 and 3.15 (6.20(b)–(d)) and §§3.15(e), 4.16 and 4.17 (Boundaries): that roadmap is not on main, has no pull request and no line in the merge order, and the board holds its target and two design reviews but no design. Its filed text (board issue 41546) has dials, stages, demands and scripts, casts with Meets and Direct, and extra(x) under its own numbers 7, 8, 12, 13 and 15; the ids cited here could not be checked.
- HyperfiniteLengthCategories and its Parts II and III: the 25 cited sections were found as headings of the accepted board designs, not at pull-request heads.
- RP/Blend.lean, RP/HueLink.lean, RP/Salvage.lean (5.16(a)–(c), (e)) and RP/Scan.lean, RP/Tune.lean, RP/Pays.lean (step 4 of the route of 5.22) were not opened; 5.16(d) was checked against RP/Reel.lean and 5.22 against Mesh.price in RP/Value.lean.
- The status "proved in the collection's Lean development": the library was read as text at 25d68c0 and not built.
- 87 supplier citations were matched by heading only (the table says which).

## Source issues

- none

## For the human reviewers

- Merge order: 6.20(b)–(d) and the Boundaries rest on SimultaneousArithmeticRealization §§2.7–4.17. That roadmap is not on main, has no pull request, no accepted board design and no line in the merge order. An earlier board round settled this as left to you.
- Merge order: 4.15 and 6.21 rest on HyperfiniteLengthCategories and its Parts II and III, accepted board designs with no pull request. Their Needs lines carry no section ids (Conventions, line 32), so no check or dependency label holds this merge back.
- Licence: `side`, `log_card_le_mul_log_side`, `chunk` and `eq_of_chunk_eq_of_modEq` agree in body and statement with openai/math lean/OAI/NumberTheory/RankCircuits/Rectangle/Tin.lean (side, log_card) and Frost/Granule.lean (chunk, chunk_sep). The filed text reports Apache-2.0 with the copyright line unfilled.
