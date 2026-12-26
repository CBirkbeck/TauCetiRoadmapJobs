<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46553#issuecomment-8094768940 -->
Review (claude) of 6dbc420

Verdict: needs_changes

**Source independence:** 33 passages compared with 3 sources (25 library files against the sections that cite them, 8 manuscript passages against the Comparisons and the scope paragraph), none shared beyond the titles of Example 8.15, Theorem 15.1 and Proposition 3.43 used as titles; largest share OAI26lib, 22 of 22 section locator lines; contents compared with the file tree of OAI26lib: most sections have the scope of one file, the order is the dependency order of the *Needs:* lines and not the tree's, and Layers 2 and 5 cut across its folders: independent.

**Research link:** the layers are the tools of the formal proof of OAI26TSF Theorem 15.1 (interpolation at all retained places) with Theorem 8.19 (OpenAI, 2026, unrefereed), which the collection's proofs of its statements on zeros, ranks and Tate–Shafarevich groups apply; this rests on the README's Summary and on OAI26TSF pp. 172–176 and 399–406, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose files I opened for the ceiling, spin, dial and discount. Field: number theory. No cited author matches the pull request's author. The lowest rung is stated against Mathlib.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed text says where the goal of the mixing obstruction and Hospitality are proved, and the README lists both as bare hypotheses.

   A reader of the scope paragraph cannot tell that two of the six hypotheses of the family's headline are theorems of their suppliers, although the same sentence says so for the other four. The filed text (Scope paragraph, board issue 41808) reads, for hypothesis (1), "the goal of the mixing obstruction, ObstructionToMixingPartIII §21(d), proved by the theorem of its §21", and for (3), "Hospitality, SimultaneousArithmeticRealization §16(a), proved in its §16(b)". In Scope and ownership, Boundaries, second bullet (line 804), the README has "the goal of the mixing obstruction (ObstructionToMixingPartIII §6.21(d))" and "Hospitality (SimultaneousArithmeticRealization §4.16)", with no proof named and the clause letter (a) gone, while Audience, the uniform fees, the readiness of the oracle and the delivery keep theirs. The accepted design has the same sentence, so the package did not restore it; the package report's row for the Scope paragraph says only the verb of the production-theorem sentence changed, and no row records this.

   I opened both suppliers. ObstructionToMixingPartIII §6.21 (accepted board design) ends with a theorem that gives the goal of its clause (d) and says it is proved in the collection's development, so the filed status is borne out. SimultaneousArithmeticRealization §4.16(b), in each of the three candidate designs on the board, is a theorem with Hospitality as its conclusion. The smallest change: "the goal of the mixing obstruction (ObstructionToMixingPartIII §6.21(d), proved by the theorem of that section)" and "Hospitality (SimultaneousArithmeticRealization §4.16(a), proved in its §4.16(b))", with the two rows added to the Filed text table.

2. **F02** (P2) The filed text states that hears(h, w, x) is an R-submodule of R^N; 5.16 drops the assertion and then takes dual(hears(…)), having defined dual for R-submodules only.

   An implementer reading 5.16 meets coef(h, w) = dual(hears(h, w, (e_a)_a)) with dual defined two sentences earlier "for an R-submodule X of R^N", and nothing says the hearing is one; without Reach(h) clause (a) does not supply it either. The filed text (Layer 5 preamble, board issue 41808) defines the hearing as the set of r with the Hit condition and adds "an R-submodule". The README's definition, in the opening paragraph of 5.16 (line 559), stops at the set. The assertion is true at the source: OAI26lib RP/Ray.lean declares `hears` as a subspace of the prism (a submodule of R^ι), not as a set. The smallest change: after the displayed set in 5.16, add "an R-submodule of R^N", and add the row to the Filed text table.

**Summary.** The package is mathematically sound where it was tested: all sampled statements agree with the formal library at the recorded commit, every numerical Check recomputes, the Lean file elaborates with `sorry` as its only warning and none of its four theorems is padding. Changes are needed for two departures from the filed text only: the proofs the filed text names for two of the six hypotheses of the family's headline are not carried (R01), and the filed assertion that the hearing is an R-submodule is not carried although 5.16 takes its dual (R02). There are three small corrections and two format notes, none blocking.

## C01 — In the Summary, "a land containing the canonical berth of s and its preimage under r" reads as a different hypothesis from 5.19.

5.19 (hypothesis 2, line 650) asks B_s(canon) ≤ X and B_s(canon) ≤ r^*(X): the canonical berth lies in X and r carries it into X. The Summary's sentence (line 10) is most naturally read as "X contains the berth and the preimage of the berth under r". The two differ at r = 0: r^*(X) is everything, so 5.19's condition holds for every X containing the berth, while the preimage of the berth under 0 is everything and the Summary's reading would force X to be the whole space. Would "a land X such that X and its preimage under r contain the canonical berth of s" do?

## C02 — The comparison of the dye mask with the record tags of M2 Definition 8.14 is not carried into 1.4.

The filed §4 (board issue 41808) closes the definition of the dye mask with "(the record tags of M2 Definition 8.14)", and the manifest lists 1.4 among the sections citing OAI26TSF with Definition 8.14 (p. 173) in its locator; 1.4 itself cites only Example 8.15. I read Definition 8.14 at p. 173 (OAI26TSF line 8563): it imposes, for each record, its tag on every lane of the output minus a matrix combination of the inputs, which is what the dye mask asks of v − A(σ)u. Add the clause to the last sentence of the definition in 1.4 (line 149).

## C03 — The upper bound that 2.9 attributes to M2 Theorem 8.19 stands in the paragraph after the theorem, not in its statement.

The Comparison of 2.9 (line 313) says Theorem 8.19 "bounds the entropy of wide outputs by Σ_j w_j + w − µ + ϵ∗ per ωSndN, and by (w − µ)⁺ in its third case". At p. 175 the theorem's own display is the lower bound with −ϵ∗ and the height bound (OAI26TSF lines 8655–8662); the matching upper bound and the (w − µ)⁺ form for the third condition are in the paragraph "An entropy bound for wide outputs" that follows it on the same page (lines 8663–8683), with the proof deferred to §8.2.6. "The paragraph after M2 Theorem 8.19 (p. 175)" would be exact.

## N01 — R_K is used in 3.12(b), 3.13 and the Check of 3.12 without being introduced; it is the root discriminant logarithm of PressureLawsAndTaggedPackets, Conventions. One clause in "Fields and colours" would say so.

## N02 — The routes of 5.16 and 5.22 name RP/ScalarHit.lean and RP/Tune.lean, which the manifest's OAI26lib locator does not list among the Probe files; the 5.19 route's Chip.tag_div is in RM/Price.lean, which is listed.

## Questions for the author

- SimultaneousArithmeticRealization §4.16(b), in the three candidate designs I read, proves Hospitality under the hypothesis that the star scene has modular prices, while the filed text says "proved in its §16(b)" without a hypothesis. I did not open the collection's declaration behind it. Is the filed status the unconditional one, with the modular prices proved elsewhere in the collection?
- 6.20(a) is a statement about the grids and codes of SimultaneousFeasibilityOfPrices §1.1 alone. That roadmap's README does not state it (I searched it for finiteness of codes of bounded volume), and the Scope list of this roadmap does not name it under 6.20. Is it meant to be owned here?

## Adversarial table

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1 marks | A = 0; empty family in all; the predicate "f = 0" | every map is 0, zero law gives the mark everywhere; all(∅) is the trivial mark; on point-model desks every map vanishes (PressureLawsAndTaggedPacketsPartXI §1.2, Check), so "f = 0" fails the vanish law | agrees with Fr/Mark.lean (Mark, pull, all, both, Stronger) |
| 1.2 clearing | (1/2, 1/3) over ℚ; d = 0; α empty | 6 ↦ (3, 2), 12 ↦ (6, 4) = 2·(3, 2); with d = 0 Pass holds everywhere; α empty: d = 1 clears | agrees with Fr/Shade.lean; carry uses one d on both desks, as the route says |
| 1.3 hue | n = 0; thicknesses 0.3, 0.2 at n = 5 and 3; c = 0 | m_s(0) = 0; ⌈1.5⌉ = 2 ≥ ⌈1⌉ = 1, ⌈0.9⌉ = ⌈0.6⌉ = 1; at c = 0 the left side is the tag of the zero map | hue_mono uses t.t ≤ s.t and band inclusion, as stated; PrismAPI's fine clause is for Galois K, in scope |
| 1.4 dye mask | A = 1; A with single entry A_12 = 1 | maskMap(u, v) = spray(v − u); row 1 of act(A)F is F(σ)(2), so sh(σ, 2) must imply sh(σ, 1) | agrees with Fr/Crayon.lean (act_palette, dyeMask_vanish) |
| 2.6 columns, loads | I empty; diagonal deck; #I = 1; J empty in Sink | 0 ≤ 0; ent y ≤ 2·ent y and mean ent x/2 ≤ ent y; floor = H_x(f); Sink with J empty forces u ≥ 0 | agrees with Fr/Shard.lean; repeat_bound needs no flow laws, as stated |
| 2.7 boxes | x = 0, 1, 2, 2.5, −10, −1; X(1)²; worst box for the second bound on [0, 10) | side = 1, 3, 8, 13, 1, 1; log 13 = 2.564949; 9 = 3², both sides 2.197225; max of log(2⌊e^x⌋ + 1) − (x + 2) is −0.901388; at x = −10, 0 > −9 | true; x ≥ 0 needed; d = 0 in the last clause of (a) is vacuous |
| 2.8 small decks, cubes | w = z = 3; cube over ℤ at w = 1; I = ℕ | 2e³ = 40.171 ≤ e⁴ = 54.598; support {0, 1, 2}, log 3 = 1.098612, 2 < e; {1} + {1} = {2} | agrees with Re/Capacity.lean |
| 2.9 ceiling | ℚ(i), stamps ((1, 1.5), 1/2), ((1.5, 2), 1), n = 4; I empty; one stamp at n = 3 | m = (2, 4), ℓ = 1.961659 = n·Σt_iℓ_i, breadth 6 ≤ 10; slush(·, ·, 0, 0, 1) = 161.943791; slush(3, 1, 1, 0, 1) = 257.494936 | Harvest's second clause read in PressureLawsAndTaggedPackets §2.6 with the constant 100; route algebra holds since surcharge ≥ 0 |
| 2.10 masked cap, coat | n = 2, stamp ((1, 2), 1), b = u = v = o = 1; J empty | 1 − 2 log 2 = −0.386294; mcap = 252.490665; empty sum has entropy 0 ≤ bound | agrees with Fr/Coat.lean (cap, masked_cap, coat) |
| 2.11 granules | m = 3, b = 2, pairs (7, 1), (10, 1); brute force m ≤ 7, b ∈ [−2, 3.9], \|i\|, \|j\| ≤ 30; fine bound at (1/2, 1/2), (3, 1) | side(2 − log 3) = 3; chunks 2 ≠ 0; 3 ≡ 0 with distance 9 > e²; 25 620 pairs satisfy the hypotheses, 0 with i ≠ j; 0.693147 ≤ 1.106531, 3.044522 ≤ 3.367879 | true; Lean integer division is floor for m > 0 (checked: −7 / 3 = −3) |
| 3.12 swatches (finding-free, headline input) | bounds of both clauses against PressureLawsAndTaggedPackets §2.12; ℚ(i) radius | branch: e ≥ D·log side(w) − mℓ − D·m·e^(−g) ≥ D·w − bill(·, D); all colours: D·(w − bill(·, 1)), h ≤ D·duty(·, w, 0); radius 1 + (1 + 1) = 3, r ≤ 4 ≤ 20 | agrees with Fr/Swatch.lean (mono_paint, all_paint, direct_load) |
| 3.13 spin | w = 2.5, w = −1; D = 2, #L = 1, m = 1, ℓ = log 2, g = 1, u = v = 0, w = 10 | log 13 ≥ 2.5; side(−1) = 1, e_x = 0 ≥ −C; 2·(20 − log 2 − 2e^(−1)) = 37.142188 | agrees with Fr/Spin.lean (Ready fields, spin: m > 0, w ≥ 10, g ≥ 1) |
| 3.14 twists | ℚ, A = (1/2), cost 0 | Denom(A, 1) fails, Denom(A, 2) holds; twist 2p₂ − p₁ ∈ [−3, 3]; rowHt((1)) = log⁺ 1 = 0; flare = 12.693147; e^(flare − 4) = 5961.92 | agrees with Fr/Twist.lean; `exists_integral_multiples` gives the integer denominator |
| 4.15 dial | slot ((1, 2), 1), notch 1.5; reversed convention; endpoints in (c) | 0.405465 + 0.287682 = 0.693147; id ∘ 0 = 0 ≠ id; rank 0 at s.a, dim X(s) at s.b | agrees with Fr/Dial.lean (dial_rank: s live, k ∈ R_G, all t ≤ s) |
| 5.17 dispatch, solo, duo | cabin of order 0; K = ℚ | β_X(σ) = 1, g_X = F (RestrictionSpacesOfStationsPartIV §4.16(b)); one colour, c_X = β_X(id) | agrees with RM/Dispatch.lean, RM/Bundle.lean |
| 5.18 weaves, value | order 0; single vectors | Θ = F^L, weave = T^I, both lengths 0; stitching of (β_X(σ) at σ, 0 elsewhere) ≡ 0 mod every β_X(τ) | agrees with RM/Braid.lean, RM/Salvo.lean (Letter.value) |
| 5.19 discount | D = 2, #L = m = b = n = 1, p = 2, err = μ_v = e^(−1); X = B_s(sep) | 9.056652 = 5.545177 + 3.511475 (an identity when err = μ_v = e^(−n)); fee = 0 | hypotheses match RM/Price.lean (discount), Re/Sale.lean (Discount, Masked, read) |
| 5.22 price | p = 2, N = 10, h = 1, μ = 0.01; p = 3, N = 5, h = 2, μ = 0.3; k_D = 0 | 0.720167 ≤ 0.752897, N·err = 0.717735 ≤ 0.742897; depths (9, 11, 13, 17, 20), 2.562739 ≤ 3.037151, depth 21 would add 0.024573; r ≤ 0 | agrees with RP/Value.lean (Value, Coupon, price) and the bound in the route of PressureLawsAndTaggedPacketsPartIV §3.7 |
| 6.20 rich palettes | masses 1/2, 1/3, x = 1; mass 0; C empty; dyadic(0) | 8 codes, all with n ≤ 6; infinitely many codes of volume 0; only the empty code; #Ω = 2 | agrees with ER/Flux/Rich.lean, Broad.lean (finite_code asks positive masses; a grid has masses ≥ 0), BroadGate.lean |
| 5.16 hearing (R02) | pane with k_D = 0; windows at μ = 0.1, e = 2, band (1, 1.5) | 𝔡 = R, Value iff ρ ≤ 0; t ≤ 0.133333 and t ≥ 0.2 | definitions agree with RP/Ray.lean; `hears` is a submodule there |
| Scope paragraph (R01) | the six hypotheses against the filed text | four carry their proofs, two do not | R01 |

## Supplier citations

Every citation of a *Needs:* line, read at the supplier's open head, at the accepted board design (the three HyperfiniteLengthCategories roadmaps) or, for SimultaneousArithmeticRealization, in the three candidate designs on the board. For 4.15, 6.20 and 6.21 the rows are those of the layer's Dependencies paragraph, to which the *Needs:* line points.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | 1.5 Worlds: hits, quietness, tags and carrying | yes | subject and definitions as cited |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | 1.9 Setups, desks and tags | yes | finite nonempty alphabets, H_x, e_x, Vanish, PowerTag, lower orders and inner bands |
| 1.1 | SimultaneousArithmeticRealizationPartII §1.1 | 1.1 Budgets, the entropy preorder and packing | yes | (a) budgets; (b) preorder; (c) packets and decks; (d) good flows |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | 1.9 Setups, desks and tags | yes | finite nonempty alphabets, H_x, e_x, Vanish, PowerTag, lower orders and inner bands |
| 1.3 | PressureLawsAndTaggedPackets §1.4 | 1.4 Two-sided ghost sequences | yes | subject and definitions as cited |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | 1.5 Worlds: hits, quietness, tags and carrying | yes | subject and definitions as cited |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | 1.9 Setups, desks and tags | yes | finite nonempty alphabets, H_x, e_x, Vanish, PowerTag, lower orders and inner bands |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | 2.1 The world rules | yes | subject and definitions as cited |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | 2.6 Harvest | yes | entries, separated families, Tagged; second clause of Harvest with the constant 100, as 2.9(b) uses |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | 3.7 Witt prisms | yes | prisms, PrismAPI (fine for Galois K), β(i) prime |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.8 | 3.8 The prism statement holds | yes | PrismAPI holds |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §4.9 | 4.9 Branch kernels, the tag rule and WAPI | yes | (a) products of branch powers; (b)–(d) tag rule and WAPI |
| 1.3 | PressureLawsAndTaggedPacketsPartXI §1.1 | 1.1 The calculus of tags | yes | (a) sums and differences of tags; (b) constants, vanishing maps, carry under WAPI |
| 1.3 | RestrictionSpacesOfStations §1.6 | 1.6 Stamps, slots and cells | yes | stamps (b ≤ 2a, order ⌈nt⌉, the order ≤), slots, cells, μ_s additive, restrictions |
| 1.4 | PressureLawsAndTaggedPacketsPartXI §1.2 | 1.2 Reveals, merges, holding and vanishing | yes | (a) reveals; (b) merges and products; (d)(i) functions of vanishing maps; Check on point models |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | 2.3 Grading | yes | flow laws plus fresh, merge, image, kernel and block clauses |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | 1.1 Decks | yes | decks, laws, sums and supports |
| 2.5 | PressureLawsAndTaggedPacketsPartXI §1.2 | 1.2 Reveals, merges, holding and vanishing | yes | (a) reveals; (b) merges and products; (d)(i) functions of vanishing maps; Check on point models |
| 2.5 | RestrictionSpacesOfStations §4.14 | 4.14 Charges, kernels and gaps | yes | (a) kernel of (x, f) as 2.5 uses it; gap_m |
| 2.5 | RestrictionSpacesOfStations §4.16 | 4.16 Domination as a marginal | yes | (a) under; (b) under from Dom, under gives ≤ |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.1 | 1.1 Budgets, the entropy preorder and packing | yes | (a) budgets; (b) preorder; (c) packets and decks; (d) good flows |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.2 | 1.2 Independent products and powers of decks | yes | (a) sums of copies; (c) products; (d) blocks |
| 2.6 | PressureLawsAndTaggedPackets §1.8 | 1.8 The flow laws | yes | Q(v, 0, exact) ≤ d·ent and ent ≤ rangeLog |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | 2.3 Grading | yes | flow laws plus fresh, merge, image, kernel and block clauses |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §1.1 | 1.1 Consequences of the flow laws | yes | (a) monotone Q; (f) ent calculus; (o) order on tests |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.1 | 1.1 Decks | yes | decks, laws, sums and supports |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.2 | 1.2 Rank, entropy, data processing and the Ruzsa inequality | yes | rank and ent of decks with their laws |
| 2.6 | RestrictionSpacesOfStations §4.15 | 4.15 Quotes and the height b | yes | (a) the two rules generating quotes |
| 2.6 | RestrictionSpacesOfStations §4.16 | 4.16 Domination as a marginal | yes | (a) under; (b) under from Dom, under gives ≤ |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.1 | 1.1 Budgets, the entropy preorder and packing | yes | (a) budgets; (b) preorder; (c) packets and decks; (d) good flows |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.2 | 1.2 Independent products and powers of decks | yes | (a) sums of copies; (c) products; (d) blocks |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.1 | 1.1 Decks | yes | decks, laws, sums and supports |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.2 | 1.2 Rank, entropy, data processing and the Ruzsa inequality | yes | rank and ent of decks with their laws |
| 2.8 | SimultaneousArithmeticRealizationPartII §1.1 | 1.1 Budgets, the entropy preorder and packing | yes | (a) budgets; (b) preorder; (c) packets and decks; (d) good flows |
| 2.9 | PressureLawsAndTaggedPackets §2.6 | 2.6 Harvest | yes | entries, separated families, Tagged; second clause of Harvest with the constant 100, as 2.9(b) uses |
| 2.9 | RestrictionSpacesOfStations §1.4 | 1.4 Kits | yes | kits, cost ≥ 0, |σ(b_τ)| ≤ e^cost |
| 2.9 | RestrictionSpacesOfStations §1.6 | 1.6 Stamps, slots and cells | yes | stamps (b ≤ 2a, order ⌈nt⌉, the order ≤), slots, cells, μ_s additive, restrictions |
| 2.9 | RestrictionSpacesOfStationsPartII §1.3 | 1.3 Coordinates at a station | yes | coeff, act, surcharge = log[K:ℚ] + cost + 1 ≥ 0 and its three bounds |
| 2.10 | PressureLawsAndTaggedPackets §2.3 | 2.3 Grading | yes | flow laws plus fresh, merge, image, kernel and block clauses |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | 1.1 Consequences of the flow laws | yes | (a) monotone Q; (f) ent calculus; (o) order on tests |
| 2.10 | PressureLawsAndTaggedPacketsPartV §1.2 | 1.2 Rank, entropy, data processing and the Ruzsa inequality | yes | rank and ent of decks with their laws |
| 2.10 | PressureLawsAndTaggedPacketsPartXI §1.2 | 1.2 Reveals, merges, holding and vanishing | yes | (a) reveals; (b) merges and products; (d)(i) functions of vanishing maps; Check on point models |
| 2.11 | PressureLawsAndTaggedPackets §1.6 | 1.6 Reads, tests and recoverability | yes | subject and definitions as cited |
| 2.11 | PressureLawsAndTaggedPackets §1.8 | 1.8 The flow laws | yes | Q(v, 0, exact) ≤ d·ent and ent ≤ rangeLog |
| 2.11 | PressureLawsAndTaggedPackets §2.3 | 2.3 Grading | yes | flow laws plus fresh, merge, image, kernel and block clauses |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | 1.1 Consequences of the flow laws | yes | (a) monotone Q; (f) ent calculus; (o) order on tests |
| 3.12 | PressureLawsAndTaggedPackets §1.10 | 1.10 Batches and excess | yes | batches with lanes, h and e per lane |
| 3.12 | PressureLawsAndTaggedPackets §2.12 | 2.12 Packet estimates | yes | discFactor, r_F, branch clause and all-colours clause with the bounds 3.12(b) uses |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | 4.9 Branch kernels, the tag rule and WAPI | yes | (a) products of branch powers; (b)–(d) tag rule and WAPI |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §4.8 | 4.8 Tilings, lattice points and volumes | yes | (b) basis tiling of radius 1 + Σ sup |e_i(b_j)|; (c) r_K |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.1 | 1.1 The calculus of tags | yes | (a) sums and differences of tags; (b) constants, vanishing maps, carry under WAPI |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.3 | 1.3 Batches from images and reveals; sealed batches | yes | (a) Out and Copy with tags under WAPI; (b) spreads |
| 3.12 | RestrictionSpacesOfStations §1.4 | 1.4 Kits | yes | kits, cost ≥ 0, |σ(b_τ)| ≤ e^cost |
| 3.12 | RestrictionSpacesOfStationsPartII §1.3 | 1.3 Coordinates at a station | yes | coeff, act, surcharge = log[K:ℚ] + cost + 1 ≥ 0 and its three bounds |
| 3.13 | PressureLawsAndTaggedPackets §2.3 | 2.3 Grading | yes | flow laws plus fresh, merge, image, kernel and block clauses |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.2 | 1.2 Reveals, merges, holding and vanishing | yes | (a) reveals; (b) merges and products; (d)(i) functions of vanishing maps; Check on point models |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.3 | 1.3 Batches from images and reveals; sealed batches | yes | (a) Out and Copy with tags under WAPI; (b) spreads |
| 3.14 | RestrictionSpacesOfStations §1.1 | 1.1 Sizes of numbers and matrices | yes | rowHt = log⁺ of the row-sum size; integral matrices |
| 3.14 | RestrictionSpacesOfStationsPartII §1.3 | 1.3 Coordinates at a station | yes | coeff, act, surcharge = log[K:ℚ] + cost + 1 ≥ 0 and its three bounds |
| 4.15 | RestrictionSpacesOfStations §1.6 | 1.6 Stamps, slots and cells | yes | stamps (b ≤ 2a, order ⌈nt⌉, the order ≤), slots, cells, μ_s additive, restrictions |
| 4.15 | RestrictionSpacesOfStations §1.7 | 1.7 Roofs and the parameters of a station | yes | roofs with ⊥ < r < h < G and bar moderate at r |
| 4.15 | RestrictionSpacesOfStations §3.11 | 3.11 Projectors and radial views | yes | radial views on [a, b], slices, resolutions of the identity |
| 4.15 | RestrictionSpacesOfStations §3.12 | 3.12 Approximate inclusion, split subobjects, sized views | yes | sized views |
| 4.15 | RestrictionSpacesOfStationsPartII §1.1 | 1.1 Widths and live slots | yes | live slots; smaller slots live; a, 1/a, t moderate at d |
| 4.15 | HyperfiniteLengthCategories §4.9 | 4.9 Spaces, laws, plots, legal elements (accepted board design) | yes | subject and definitions as cited |
| 4.15 | HyperfiniteLengthCategories §4.10 | 4.10 Legality on internal types (accepted board design) | yes | subject and definitions as cited |
| 4.15 | HyperfiniteLengthCategories §4.11 | 4.11 Closure rules of legality (accepted board design) | yes | subject and definitions as cited |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.2 | 1.2 The horizon and the scales (accepted board design) | yes | (d) moderate elements, monotone in the scale |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.4 | 1.4 Density of scales (accepted board design) | yes | subject and definitions as cited |
| 4.15 | HyperfiniteLengthCategoriesPartII §2.6 | 2.6 The residue field and the residue map (accepted board design) | yes | R_G, res on moderate arguments |
| 4.15 | HyperfiniteLengthCategoriesPartIII §2.4 | 2.4 Length categories at a scale (accepted board design) | yes | subject and definitions as cited |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.10 | 3.10 Wire maps that descend; binary products (accepted board design) | yes | subject and definitions as cited |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.12 | 3.12 Maps, images and kernels (accepted board design) | yes | (a) maps agreeing on elements; (c) rank–nullity |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.13 | 3.13 Injective and surjective maps; isomorphisms (accepted board design) | yes | subject and definitions as cited |
| 5.16 | PressureLawsAndTaggedPackets §1.4 | 1.4 Two-sided ghost sequences | yes | subject and definitions as cited |
| 5.16 | PressureLawsAndTaggedPackets §1.5 | 1.5 Worlds: hits, quietness, tags and carrying | yes | subject and definitions as cited |
| 5.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | 3.7 Witt prisms | yes | prisms, PrismAPI (fine for Galois K), β(i) prime |
| 5.16 | PressureLawsAndTaggedPacketsPartIV §3.7 | 3.7 The rebates | yes | route holds values, coupons and the bound #(L × basis)·k·(h·log p·(1 + err) + μ) − r |
| 5.16 | PressureLawsAndTaggedPacketsPartXI §1.1 | 1.1 The calculus of tags | yes | (a) sums and differences of tags; (b) constants, vanishing maps, carry under WAPI |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.1 | 1.1 Relative indices, lengths and gaps | yes | relative indices, len, transfer along injective maps |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.4 | 1.4 The localised ring and its lattices | yes | F, ι, κ with κ(a) = ι(1 ⊗ a) |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.5 | 1.5 Reduction modulo an element; clean elements | yes | congruence modulo x is a ring congruence; I(x) |
| 5.16 | RestrictionSpacesOfStationsPartIV §2.9 | 2.9 Crates | yes | (b) len(C(k, d), O) = k·d·n_K·μ |
| 5.16 | RestrictionSpacesOfStationsPartV §1.1 | 1.1 Atlases, chips and cells | yes | meshes with err = e^δ − 1, ceiling depth, panes, scanners; (c) fit |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | 3.7 Witt prisms | yes | prisms, PrismAPI (fine for Galois K), β(i) prime |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §4.9 | 4.9 Branch kernels, the tag rule and WAPI | yes | (a) products of branch powers; (b)–(d) tag rule and WAPI |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.4 | 1.4 The localised ring and its lattices | yes | F, ι, κ with κ(a) = ι(1 ⊗ a) |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.5 | 1.5 Reduction modulo an element; clean elements | yes | congruence modulo x is a ring congruence; I(x) |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.6 | 2.6 Canonical lattices and cuts | yes | (a) lat(x) = O + I(x) form |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.7 | 2.7 Forks: the Chinese remainder theorem in F | yes | forks and focus |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.9 | 2.9 Crates | yes | (b) len(C(k, d), O) = k·d·n_K·μ |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.10 | 3.10 Branch powers and stitching | yes | branch powers, stitching, Π_σ B_σ = X_j^m |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.12 | 3.12 The separated lattice and representatives | yes | (a) sep(j, m) and stitched representatives |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.15 | 4.15 Lanes, matrix maps and masts | yes | matrix maps on F^Λ |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.16 | 4.16 Cabins, lattice options and power lattices | yes | cabins, codes, g_X = I(c_X); (b) order 0 gives g_X = F |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.17 | 4.17 Letters | yes | realisation of a branch message |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.1 | 1.1 Relative indices, lengths and gaps | yes | relative indices, len, transfer along injective maps |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.4 | 1.4 The localised ring and its lattices | yes | F, ι, κ with κ(a) = ι(1 ⊗ a) |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.5 | 1.5 Reduction modulo an element; clean elements | yes | congruence modulo x is a ring congruence; I(x) |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.10 | 3.10 Branch powers and stitching | yes | branch powers, stitching, Π_σ B_σ = X_j^m |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.12 | 3.12 The separated lattice and representatives | yes | (a) sep(j, m) and stitched representatives |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.15 | 4.15 Lanes, matrix maps and masts | yes | matrix maps on F^Λ |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.16 | 4.16 Cabins, lattice options and power lattices | yes | cabins, codes, g_X = I(c_X); (b) order 0 gives g_X = F |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.17 | 4.17 Letters | yes | realisation of a branch message |
| 5.19 | PressureLawsAndTaggedPackets §1.9 | 1.9 Setups, desks and tags | yes | finite nonempty alphabets, H_x, e_x, Vanish, PowerTag, lower orders and inner bands |
| 5.19 | PressureLawsAndTaggedPackets §2.5 | 2.5 Sensors and the pressure laws | yes | subject and definitions as cited |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §4.9 | 4.9 Branch kernels, the tag rule and WAPI | yes | (a) products of branch powers; (b)–(d) tag rule and WAPI |
| 5.19 | PressureLawsAndTaggedPacketsPartIV §3.7 | 3.7 The rebates | yes | route holds values, coupons and the bound #(L × basis)·k·(h·log p·(1 + err) + μ) − r |
| 5.19 | RestrictionSpacesOfStationsPartII §1.3 | 1.3 Coordinates at a station | yes | coeff, act, surcharge = log[K:ℚ] + cost + 1 ≥ 0 and its three bounds |
| 5.19 | RestrictionSpacesOfStationsPartV §1.1 | 1.1 Atlases, chips and cells | yes | meshes with err = e^δ − 1, ceiling depth, panes, scanners; (c) fit |
| 5.19 | RestrictionSpacesOfStationsPartV §1.2 | 1.2 Lands | yes | lands |
| 5.19 | RestrictionSpacesOfStationsPartV §1.6 | 1.6 Density and volume | yes | len at a chip; req(X, Y)(v) = Σ_i (1/a_i − 1/b_i)·len |
| 5.19 | RestrictionSpacesOfStationsPartV §2.7 | 2.7 Rods and pens | yes | pens are rods from L to L; r^* |
| 5.19 | RestrictionSpacesOfStationsPartV §2.8 | 2.8 Winds: gusts, ballasts, strokes, jibs and nibs | yes | gusts U^d and ballasts p^e |
| 5.19 | RestrictionSpacesOfStationsPartV §3.10 | 3.10 Rooms, ghosts and berths | yes | rooms: order m_s(n) at lit chips, 0 otherwise; berths |
| 5.19 | RestrictionSpacesOfStationsPartV §3.16 | 3.16 Notes, taxes and visas | yes | Note(s, r, M) |
| 5.22 | PressureLawsAndTaggedPackets §1.4 | 1.4 Two-sided ghost sequences | yes | subject and definitions as cited |
| 5.22 | PressureLawsAndTaggedPackets §1.5 | 1.5 Worlds: hits, quietness, tags and carrying | yes | subject and definitions as cited |
| 5.22 | PressureLawsAndTaggedPackets §1.6 | 1.6 Reads, tests and recoverability | yes | subject and definitions as cited |
| 5.22 | PressureLawsAndTaggedPackets §1.7 | 1.7 Flows, contexts, dominance and rebates | yes | subject and definitions as cited |
| 5.22 | PressureLawsAndTaggedPackets §1.8 | 1.8 The flow laws | yes | Q(v, 0, exact) ≤ d·ent and ent ≤ rangeLog |
| 5.22 | PressureLawsAndTaggedPackets §2.2 | 2.2 Probing | yes | subject and definitions as cited |
| 5.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | 3.7 Witt prisms | yes | prisms, PrismAPI (fine for Galois K), β(i) prime |
| 5.22 | RestrictionSpacesOfStationsPartIV §1.1 | 1.1 Relative indices, lengths and gaps | yes | relative indices, len, transfer along injective maps |
| 5.22 | RestrictionSpacesOfStationsPartIV §2.9 | 2.9 Crates | yes | (b) len(C(k, d), O) = k·d·n_K·μ |
| 5.22 | RestrictionSpacesOfStationsPartV §1.1 | 1.1 Atlases, chips and cells | yes | meshes with err = e^δ − 1, ceiling depth, panes, scanners; (c) fit |
| 6.20 | SimultaneousFeasibilityOfPrices §1.1 | 1.1 Grids, shapes, contexts, clocks, tables and catalogs | yes | grids: finite colour type, masses ≥ 0; codes and volumes |
| 6.20 | SimultaneousFeasibilityOfPrices §1.4 | 1.4 Blocks, bundles and their prices | yes | bundles and product bundles |
| 6.20 | SimultaneousFeasibilityOfPrices §1.5 | 1.5 The tower of scales | yes | (b) B ≤ l ≤ L ≤ G ≤ G³ ≤ M |
| 6.20 | SimultaneousFeasibilityOfPrices §1.6 | 1.6 Rolls, coupons and palettes | yes | rolls, coupons, palettes |
| 6.20 | SimultaneousFeasibilityOfPrices §1.7 | 1.7 The inventory contract | yes | menus, extras, tables |
| 6.20 | SimultaneousArithmeticRealization §2.8 | 2.8 Stages and the register (three candidate board designs, none accepted) | yes, in each candidate | masses of g(r) positive |
| 6.20 | SimultaneousArithmeticRealization §3.12 | 3.12 Items, demands and scripts (three candidate board designs, none accepted) | yes, in each candidate | (c) demands; (d) scripts |
| 6.20 | SimultaneousArithmeticRealization §3.13 | 3.13 Tones, casts, palettes and direct prices (three candidate board designs, none accepted) | yes, in each candidate | (c) casts; (e) tables and Direct |
| 6.20 | SimultaneousArithmeticRealization §3.15 | 3.15 Voices, shows, houses and Audience (three candidate board designs, none accepted) | yes, in each candidate | (c) extra(x) |
| 6.21 | GlobalAndLocalRegisters §2.5 | 2.5 Inputs | yes | subject and definitions as cited |
| 6.21 | GlobalAndLocalRegisters §3.7 | 3.7 Registers and arrows | yes | (b) many(w) as transfer of the product; (c) legality |
| 6.21 | GlobalAndLocalRegisters §3.8 | 3.8 The register signature | yes | subject and definitions as cited |
| 6.21 | GlobalAndLocalRegisters §3.9 | 3.9 Bundles, capacity, cost and entropy readers | yes | (a) projection of bundles; (b) cap |
| 6.21 | GlobalAndLocalRegisters §5.13 | 5.13 The mill | yes | (v) zones of ores, images under projections |
| 6.21 | HyperfiniteLengthCategories §4.9 | 4.9 Spaces, laws, plots, legal elements (accepted board design) | yes | subject and definitions as cited |
| 6.21 | HyperfiniteLengthCategories §4.10 | 4.10 Legality on internal types (accepted board design) | yes | subject and definitions as cited |
| 6.21 | HyperfiniteLengthCategories §4.11 | 4.11 Closure rules of legality (accepted board design) | yes | subject and definitions as cited |
| 6.21 | HyperfiniteLengthCategories §4.12 | 4.12 Packing, quantifiers over testable types, sections, selection (accepted board design) | yes | subject and definitions as cited |
| 6.21 | HyperfiniteLengthCategoriesPartII §2.7 | 2.7 Legal residue families; small types (accepted board design) | yes | (d) small types |
| 6.21 | HyperfiniteLengthCategoriesPartII §4.12 | 4.12 Residue sums and averages at a scale (accepted board design) | yes | (b) residue sums over small types |
| 6.21 | HyperfiniteLengthCategoriesPartIII §2.7 | 2.7 Detection, length, rank–nullity and modularity for zones (accepted board design) | yes | (b) U ≤ V with dim V ≤ dim U gives U = V |
| 6.21 | HyperfiniteLengthCategoriesPartIII §3.12 | 3.12 Maps, images and kernels (accepted board design) | yes | (a) maps agreeing on elements; (c) rank–nullity |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.15 | 4.15 Hyperfinite products and meets (accepted board design) | yes | subject and definitions as cited |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.17 | 4.17 Weights and the dimension of a hyperfinite product (accepted board design) | yes | (c) dim ΠU = Σ_i dim U_i |
| 6.21 | SimultaneousFeasibilityOfPrices §1.4 | 1.4 Blocks, bundles and their prices | yes | bundles and product bundles |

## Duplication and ownership

The six declarations of `Suggested.lean` were searched by object in the pinned Mathlib and Tau Ceti: `side` and `chunk` exist there only as unrelated objects in other namespaces (polygon sides, a graph-regularity chunk), and no carrier of the other layers (setups, desks, Harvest, kits, stamps, prisms of this kind, radial views, atlases) is declared at the pins. SimultaneousFeasibilityOfPrices does not state the finiteness of codes of bounded volume. Mesh coupons and values appear inside the route of PressureLawsAndTaggedPacketsPartIV §3.7, not as a statement; 5.22 states them here and says where they belong, that roadmap being in a pull request. The overlap report lists no other pull request changing this roadmap, no dropped id and no second copy.

Overlap check: read RestrictionSpacesOfStationsPartV, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartVI, PressureLawsAndTaggedPacketsPartIV, GlobalAndLocalRegisters; meshes, panes, scanners, lands, berths, pens and notes are owned by RestrictionSpacesOfStationsPartV, kits, stamps and radial views by RestrictionSpacesOfStations, the rebates by PressureLawsAndTaggedPacketsPartIV, registers, ores and mills by GlobalAndLocalRegisters; nothing shared.

## Checks run

Dependency check:

```text
depcheck: 155 roadmaps, 815 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); GlobalAndLocalRegisters (#9167 at e7d3cee)
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Elaboration of `packages/InterpolationAtRetainedPlaces/Suggested.lean` from the content checkout: four warnings `declaration uses 'sorry'` (lines 62, 71, 84, 95), nothing else. No `set_option`, no sorry'd data, one Mathlib import.

One-tactic probe, all four theorems, on a copy of the file: `simp`, `rfl`, `infer_instance`, `exact?`, `decide` and `omega` each fail on `log_card_le_mul_log_side`, `log_card_le_mul_add_two`, `eq_of_chunk_eq_of_modEq` and `finite_setOf_codeVolume_le`. None restates a definition, mirrors a Check or treats a boundary case. No padding.

Library names opened at the pin with `#check`: `IsLocalization.exist_integer_multiples_of_finite`, `exists_integral_multiples` (for A, K, L with K the fraction field and L finite over K: a nonzero y ∈ A with every y • x integral), `Ideal.absNorm_mem`, `IsGalois.card_aut_eq_finrank`, `NumberField.Embeddings.card`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` (asks 0 ≤ a), `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`, `Real.log_le_sub_one_of_pos`, `Algebra.TensorProduct.basis`, `Nat.ceil`, `Real.exp`, `Real.log`; and the junk values `Real.log 0 = 0`, `(5 : ℤ) / 0 = 0`.

## Verified sound

- Sources, the seeded sample: 15 of 15 sampled sections checked against the files their Locators lines name, at commit 25d68c0 (Fr/Mark, Shade, Crayon, Shard, Ceiling, Coat, Granule, Spin, Twist; RC/W/Tag; Re/Tin, Capacity; RM/Dispatch, Bundle, Braid, Salvo; ER/Flux/Rich, Broad, BroadGate): every one of the 161 declaration names cited in those and in the Locators of 2.5, 3.12, 4.15, 5.19 and 5.22 exists in its file, and hypotheses and conclusions agree with the README (the 19 files of the sample and Dial, Swatch, Sale, Price, Value read statement by statement). No locator was flagged by the author as unverified.
- Manuscript locators: OAI26TSF Definition 8.12 (p. 172), the one-record estimate and Definition 8.14 (p. 173), Example 8.15 and Definition 8.16 (p. 174), Theorem 8.19 (p. 175), Definition 8.20 (p. 176), §8.2.5, Theorem 15.1 and Definition 15.2 (p. 399), Definition 15.16 (p. 405), §15.2 (p. 406); OAI26BSD Definitions 3.28 (p. 50), 3.32 (p. 52), 3.42 and Proposition 3.43 (p. 63), Definition 3.44 (p. 68): 16 of 16 at the stated printed pages (C03 concerns what one of them is cited for).
- Numerical Checks: all recomputed (the table above); none false.
- Supplier citations: 151 rows, all resolved; depcheck and section check clean.
- Backticked names of this roadmap in the README (`side`, `log_card_le_mul_log_side`, `log_card_le_mul_add_two`, `chunk`, `eq_of_chunk_eq_of_modEq`, `finite_setOf_codeVolume_le`): 6 of 6 declared. Elaborated types compared with 2.7(b), 2.11(a) and 6.20(a): same hypotheses, same generality; no section variable is involved.
- Headline theorems: the Summary names the ceiling 2.9(b), the spin 3.13(b), the discount 5.19 and the dial 4.15(b)–(c); none is statable at the pins and the module docstring names each with the carriers it lacks, together with 2.10(b)–(c), 3.12(d), 5.18(b), 5.22 and 6.21(a). Nothing stands in for them.
- `metadata.toml`: `topic = "math.NT"`, `core = true`, right for number theory. `additions.json`: one record, 5.22 as a section of this roadmap with the sentence saying it belongs at the end of Layer 3 of PressureLawsAndTaggedPacketsPartIV; no unit file, no gap anywhere in the text.
- No process narrative, pull-request number or machine path in the README, the Lean file or the manifest.
- Downstream use: the entropy ceiling 2.9(b) (InterpolationAtRetainedPlacesPartII and PartIII use it), 8 clauses: K Galois → Conventions and Mathlib `IsGalois`; setup with Harvest → PressureLawsAndTaggedPackets §§1.9, 2.6; kit, coordinates, surcharge → RestrictionSpacesOfStations §1.4, RestrictionSpacesOfStationsPartII §1.3; stamps with ordered bands and t_i ≤ b → RestrictionSpacesOfStations §1.6; Trim → 2.9; tags of every hue → 1.3; H_x(f) → PressureLawsAndTaggedPackets §1.9; slush → 2.9.
- Downstream use: the discount 5.19 (InterpolationAtRetainedPlacesPartII), 9 clauses: atlas with b ≥ 0 → RestrictionSpacesOfStationsPartV §1.1; Laws(P) → PressureLawsAndTaggedPackets §2.5; stamp with s.b ≤ b → RestrictionSpacesOfStations §1.6; integral M → RestrictionSpacesOfStations §1.1; pen with Note → RestrictionSpacesOfStationsPartV §§2.7, 3.16; land and berths → RestrictionSpacesOfStationsPartV §§1.2, 3.10; ballast and gust at dusk → RestrictionSpacesOfStationsPartV §§1.1, 2.8; fee as req → RestrictionSpacesOfStationsPartV §1.6; Discount, Masked, read → 5.19, with the price of 5.22.
- Downstream use: the dial 4.15(b)–(c) (InterpolationAtRetainedPlacesPartIV), 6 clauses: station parameters → RestrictionSpacesOfStations §1.7; length category with signature → HyperfiniteLengthCategoriesPartIII §2.4; legality of X and r → HyperfiniteLengthCategories §§4.9–4.11; live slots, notches, restrictions → RestrictionSpacesOfStationsPartII §1.1, RestrictionSpacesOfStations §1.6; bijective pair map → HyperfiniteLengthCategoriesPartIII §§3.10, 3.13; radial view, slice and res → RestrictionSpacesOfStations §3.11, HyperfiniteLengthCategoriesPartII §2.6. In Lean: none of the three is statable, the carriers being roadmap objects absent from the pins; no trial statement could be written.
- Fidelity to the filed text of board issue 41808: sections §§1–21 and the Scope, Statuses, Notation and Why paragraphs were compared with the README one by one; C02 is a comparison clause, not a statement. The citations of LinearFormsInLogarithms §3.3 in the filed §2 and §14 are carried as the Mathlib declarations that state the fact, that roadmap being one never cited as a supplier, and the package report says so; the primed clauses, 5.22, the Checks and the Lean statements are additions, each true where tested. The end goal of the filed "Why" is the Summary's first two sentences.

Filed text: 25 sections compared; departures: R01, R02

Source independence: 33 passages compared with 3 sources (25 library files against the sections that cite them, 8 manuscript passages against the Comparisons and the scope paragraph), none shared beyond the titles of Example 8.15, Theorem 15.1 and Proposition 3.43 used as titles; largest share OAI26lib, 22 of 22 section locator lines; contents compared with the file tree of OAI26lib: most sections have the scope of one file, the order is the dependency order of the *Needs:* lines and not the tree's, and Layers 2 and 5 cut across its folders: independent.

Research link: the layers are the tools of the formal proof of OAI26TSF Theorem 15.1 (interpolation at all retained places) with Theorem 8.19 (OpenAI, 2026, unrefereed), which the collection's proofs of its statements on zeros, ranks and Tate–Shafarevich groups apply; this rests on the README's Summary and on OAI26TSF pp. 172–176 and 399–406, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose files I opened for the ceiling, spin, dial and discount. Field: number theory. No cited author matches the pull request's author. The lowest rung is stated against Mathlib.

## Not verifiable

- SimultaneousArithmeticRealization §§2.8, 3.12, 3.13 and 3.15: that roadmap is not on main, has no content pull request and is not in the merge order; its design has not been accepted. I read the four sections in the three candidate designs on the board, where they carry the same ids and state what 6.20 uses; no accepted text exists to check against.
- The filed status "proved in the collection's Lean development": the library was read as text at commit 25d68c0, not built.
- RP/ScalarHit.lean, RP/Tune.lean, RP/Scan.lean, RP/Pays.lean, RP/Extend.lean, RP/Wave.lean and Re/Local/Dual.lean, named in the T2 routes of 5.16 and 5.22, were not opened: 5.16 and 5.22 are outside the sample, and their statements were checked against RP/Ray.lean and RP/Value.lean only.
- Automatic checks set aside as false positives: seven cross-roadmap citations reported as found nowhere (the three HyperfiniteLengthCategories roadmaps, SimultaneousArithmeticRealization, ObstructionToMixingPartIII, HyperfiniteLengthCategoriesPartV, GlobalAndLocalRegistersPartV) resolve to board designs; the first four are treated above, the last three are cited in the scope paragraph only.

## Source issues

- none

## For the human reviewers

- Scope of a supplier: SimultaneousArithmeticRealization, which 6.20 cites at §§2.8, 3.12, 3.13 and 3.15, has three competing board designs and no place in the merge order; its Parts II to V are in the order. Its text and placement need settling before this roadmap is ported.
- Licence: `side` and `chunk` in `packages/InterpolationAtRetainedPlaces/Suggested.lean` agree in name, binders and body with openai/math, lean/OAI/NumberTheory/RankCircuits/Rectangle/Tin.lean and Frost/Granule.lean (the filed text reports Apache-2.0 with an unfilled copyright line).
- Licence: all three sources are machine-written and unrefereed; the README says so in Conventions and References.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6dbc4206c0b40e8834e9d821648f53b38ac8837f", "job": "REV-PKG-InterpolationAtRetainedPlaces", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
