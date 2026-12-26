<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46553#issuecomment-8096649594 -->
Review (claude) of 9581f68

Verdict: needs_changes

**Source independence:** 44 passages compared with 3 sources (36 library files against the sections that cite them, 8 manuscript passages against the Comparisons and the definition of 1.4), none shared beyond the title of Example 8.15 used as a title and the two words "naive cost"; largest share OAI26lib, 22 of 22 section Locators lines; contents compared with the file tree of OAI26lib and with §8.2 of OAI26TSF: most sections have the scope of one file, the order is the one the *Needs:* lines force (1.2 needs 1.1, 1.3 needs 1.2, 2.10 needs 2.6, 2.8 and 2.9, 3.12 needs 2.10, 5.19 needs 5.18 and 5.22, 6.21 needs 6.20) and not the tree's, and Layers 2 and 5 cut across its folders: independent.

**Research link:** the layers are the tools of the formal proof of OAI26TSF Theorem 15.1 (interpolation at all retained places) with Theorem 8.19 (OpenAI, 2026, unrefereed), which the collection's proofs of its statements on zeros, ranks and Tate–Shafarevich groups apply; this rests on the README's Summary and on OAI26TSF pp. 172–176, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose files I opened for the ceiling, spin, dial and discount. Field: number theory. No cited author matches the pull request's author. The lowest rung is stated against Mathlib.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed status of the theorem clauses, proved in the collection's Lean development under their stated hypotheses, is carried nowhere, and the Conventions say instead that the library is never an input of a route.

   A reader of a T2 clause (1.3(a); the submodule clause and (a), (c), (d) of 5.16; 5.17(a); the price of 5.22) is told that its route "names the library's steps in order" and, two sentences earlier, that the three sources "serve as comparisons and locators, never as inputs of a route". Nothing in the README then says what establishes such a clause: step 4 of the route of 5.22, the scanner's rebate, has no provider but the library files it names. The filed text settles this. Its Statuses paragraph (board issue 41808), after defining T1 and T2, ends: "Definitions specify the objects of the cited declarations; theorem clauses are proved in the collection's Lean development under their stated hypotheses. A statement only a manuscript makes is one the manuscript states." In the Conventions, under "Sources and status" (line 33), the README keeps the two definitions and replaces those sentences by "All three are machine-written and unrefereed and serve as comparisons and locators, never as inputs of a route"; the words "Lean development" occur nowhere in the README, and no Locators or Status line says that a clause is proved there. The other parts of the collection on the board carry the status (RestrictionSpacesOfStationsPartV defines "Proved in the collection's Lean development" in its Conventions and writes it in its sections, 21 times in all; RestrictionSpacesOfStationsPartVI writes it after the declaration lists of its Locators lines). The accepted design has the same sentence, so the package did not restore the filed one, and the package report's row for the Statuses paragraph reads "same".

   The filed status is borne out where I could test it: I opened 36 files of OAI26lib at commit 25d68c0; all 196 declaration names on the Locators lines of 1.1–1.4, 2.5–2.11, 3.12–3.14, 4.15, 5.16–5.19, 5.22, 6.20 and 6.21 that lie in those files are declared there (the sampled sections were read statement by statement, with the hypotheses the README states), and none of the 36 files contains `sorry`, an axiom or `native_decide` (read as text, not built). The smallest change: in "Sources and status", replace the sentence quoted above by "All three are machine-written and unrefereed. The manuscripts are comparisons, and a statement only a manuscript makes is said to be the manuscript's. Definitions specify the objects of the declarations that the Locators lines name, and the unprimed theorem clauses are proved in the collection's Lean development under their stated hypotheses, at those declarations; a T1 route takes no step from the library, and a T2 route names the library's steps." Tested on the two instances: the price of 5.22 (T2) then has a stated ground, the library's Mesh.price, and 2.7 (T1) is unchanged, its route being complete from Mathlib. The row for the Statuses paragraph of the Filed text table records it.

**Summary.** Both findings of the earlier review are repaired, and so are its three small corrections and two format notes; every passage the repairs changed holds on recomputation, the fifteen sampled sections agree with the formal library at their locators, and the Lean file elaborates with `sorry` as its only warning. One change is still needed: the filed status of the theorem clauses, that they are proved in the collection's Lean development under their stated hypotheses, is carried nowhere in the README, whose Conventions say instead that the library is never an input of a route although the T2 routes are the library's steps (R01). There is one small correction and one format note, neither blocking.

## C01 — The filed sentence that the uniform fees contain the hypotheses this part takes is not carried, so the Boundaries read as if those hypotheses were additional to the six of the family's headline.

The filed Scope paragraph (board issue 41808), after listing Grading, Harvest, Laws, the flow laws and Packets(P, c) as what this part's statements take, adds "The uniform fees contain them all (SAR §17(a))". In Scope and ownership, Boundaries, the fourth bullet (line 807) lists the hypotheses and the second bullet (line 805) names the uniform fees as the fourth hypothesis of the headline, but no sentence joins them. The filed sentence holds in the supplier's filed text (board issue 42808, §17(a)): Score(P, K0) is Laws(P), Harvest(P) and Packets(P, K0/10^8), and Uniform(K0) asks Score of the setup of every host; Laws contains Grading (PressureLawsAndTaggedPacketsPartXI §1.2(c′)), and Grading contains the flow laws (PressureLawsAndTaggedPackets §2.3). One sentence at the end of the fourth bullet would carry it: "The uniform fees of the family's headline (SimultaneousArithmeticRealization §4.17(a)) contain Laws, Harvest and the packet estimates, and Laws contains Grading with the flow laws."

## N01 — The manifest's locator for OAI26lib lists EllipticRank/FQ/Kiln/Many among the located files; the README names no such file (the Comparison of 6.21 speaks of the product batch of GlobalAndLocalRegistersPartV without a path). Name the file there or drop it from the locator.

## Questions for the author

- The filed Scope paragraph cites the family's own sections by number (the performance at Part V §27(c), Delivered at Part III §11(f), the theorem on cold slots at Part IV §26(1), the fairness of a boat at Part V §23); the Boundaries name the parts without sections. Is that because no text of Parts III to V carries section ids yet? I could not check: InterpolationAtRetainedPlacesPartII has a design on the board, the later parts only their targets.
- 6.20(a), the finiteness of the codes of bounded volume of a grid with positive masses, is a statement about the grids of SimultaneousFeasibilityOfPrices §1.1 alone; the earlier review asked whether it is meant to be owned here, and the repair left the Scope list as it was ("RichAt, Rich, dyadic rolls, lines and broad scripts"). Would a clause naming it there do?

## The earlier findings

- **F01 (P2), the proofs of two of the six hypotheses: repaired.** Boundaries, second bullet (line 805), now reads "the goal of the mixing obstruction (ObstructionToMixingPartIII §6.21(d), proved by the theorem of that section)" and "Hospitality (SimultaneousArithmeticRealization §4.16(a), proved in SimultaneousArithmeticRealization §4.16(b) from the modular prices of the star scene, which ArithmeticTensorProductFormulaPartX §4.2(a) proves)". I opened ObstructionToMixingPartIII §6.21 in its accepted board design: clause (d) is the goal and the section's Theorem says NeedsSampling implies it and SamplingFromExpandingNetsPartII §4.19(b) proves NeedsSampling. ArithmeticTensorProductFormulaPartX §4.2(a), at the head of its pull request, states that the star scene over ℕ has modular prices, with no hypothesis. The filed text of SimultaneousArithmeticRealization (board issue 42808) has Hospitality at §16(a) and at §16(b) the theorem "if the star scene has modular prices, Hospitality holds". The added hypothesis is true and the status "proved" stands.
- **F02 (P2), the hearing as an R-submodule: repaired.** 5.16 (line 559) now reads "hears(h, w, x) = {r ∈ R^N : Hit_w(label, 0, h, a ↦ map(r·x(a)))}, the integer coordinates of x being read in R, an R-submodule of R^N", with a first route bullet and the status "that the hearing is an R-submodule, and (a), (c) and (d), T2". The bullet agrees with the library: RP/Ray.lean declares hears as a subspace whose three closure fields are hit_zero, World.Hit.add and tone_smul with hit_smul (OAI26lib RP/Ray.lean lines 52–58, RP/ScalarHit.lean lines 31 and 38, RC/W/Slope.lean line 242), and the Check "Deep_k(h, 0) holds for all k and h" is in PressureLawsAndTaggedPackets §1.4. The same pattern in 5.16(d) is repaired too: "the R-submodule Y = {y : a·y ∈ X} (the preimage of X under multiplication by a)".
- **C01, the Summary's land: repaired** ("X a land such that X and its preimage under r contain the canonical berth of s and X contains p^m and U^dusk times the separated berth", which is hypotheses 2 and 3 of 5.19).
- **C02, the record tags of Definition 8.14: repaired** (1.4, line 149; OAI26TSF lines 8563–8582, printed p. 173, impose each record's tag on every lane of the output minus a matrix combination of the inputs).
- **C03, the upper bound after Theorem 8.19: repaired** (2.9, line 313, "the paragraph after M2 Theorem 8.19 (p. 175)"; OAI26TSF lines 8663–8683 hold the upper bound and, for the third condition, the form with (w − µ)⁺).
- **N01, R_K: repaired** (Conventions, "R_K = log|d_K|/D the root discriminant logarithm", the definition of PressureLawsAndTaggedPackets, Conventions). **N02, the manifest's locator: repaired** (ScalarHit, Tune and W/Slope are listed).

The repaired patterns were looked for in the rest of the package: the six hypotheses are named in the Boundaries only; dual is applied to a set not said to be a submodule nowhere else (step 2 of 5.22 says Y_i is an R-submodule; coef is a dual); the other manuscript locators agree with the printed pages (below). R01 is of the kind of F01, a filed status, in a paragraph the repair did not touch.

## Adversarial table

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Summary, discount hypothesis (changed) | r = 0; r = id | r = 0: r^*(X) is everything, so the condition is B_s(canon) ≤ X, as 5.19(2); r = id: B_s(canon) ≤ X twice | equals 5.19 |
| Conventions, R_K (changed) | ℚ; ℚ(i) | log 1/1 = 0; log 4/2 = 0.693147 | the supplier's definition log abs(d_K)/n_K |
| 5.16, hears is an R-submodule (changed) | r = 0; label with k_D = 0; N = ∅; scalar c = 0 | Deep_k(c, 0) holds; Deep_0 always holds, so hears = R^N; R^∅ = {0}; 0·r = 0 | true; the library's three closure fields |
| 5.16(d), Y = {y : a·y ∈ X} (changed) | a = 0; a = 1 | a = 0: Y = R^N, dual(Y) = 𝔡^N = floor ⊆ H, and 0·r = 0 ∈ H: both sides true; a = 1: Y = X, both sides read dual(X) ⊆ H | true (Pane.turn) |
| Boundaries, the six hypotheses (changed) | each against its supplier | (1) theorem of ObstructionToMixingPartIII §6.21; (3) filed §16(b) with ArithmeticTensorProductFormulaPartX §4.2(a), unconditional | as filed |
| 1.1 marks | A = 0; the empty predicate; "f = 0" | every map is 0 and the zero law holds; the empty predicate fails zero and vanish; on point-model desks every map vanishes (PressureLawsAndTaggedPacketsPartXI §1.2, Check) | agrees with Fr/Mark.lean (four laws, pull, all, both, Stronger) |
| 1.2 clearing | (1/2, 1/3) over ℚ; d = 0; α empty | 6 ↦ (3, 2), 12 ↦ (6, 4) = 2·(3, 2); with d = 0, Pass everywhere; d = 1 clears the empty map | agrees with Fr/Shade.lean (Clears asks d ≠ 0; carry through one d) |
| 1.4 dye mask | A = 1; A with the one entry A_12 = 1; Vanish(u) | maskMap(u, v) = spray(v − u); row 1 of act(A)F is F(σ)(2), so sh(σ, 2) must imply sh(σ, 1); the mask at (u, v) is the crayon at spray∘v | agrees with Fr/Crayon.lean (act_palette, dyeMask_vanish) |
| 2.5 packet operations | slice by 0 and by id; meld; kernel | e_k = e(d_p) − 0; e_k = e(d_p) − H(σ_p) = 0; e_z = e_p + e_q = ent prod; ent p̄ = ent k̄ + ent map(p̄, f) from e_k = e − H, which gives the ≤ of the kernel | agrees with Fr/Packet.lean (clasp from the image clause, slice_kernel) |
| 2.7 boxes | x = 0, 1, 2, 2.5, −10; X(1)²; d = 0 | side = 1, 3, 8, 13, 1; log 13 = 2.564949 ∈ [2.5, 3.5]; log 1 = 0 > −9; 9 = 3² and both sides 2.197225; \|m − n\| < 0 is impossible | true; x ≥ 0 needed |
| 2.8 small decks | w = z = 3; cube over ℤ at w = 1; I = ℕ | 2e³ = 40.171 ≤ e⁴ = 54.598; support {0, 1, 2}, log 3 = 1.098612 ≥ 1, 2 < e; {1} + {1} = {2} | agrees with Re/Capacity.lean (ent_le asks the flow laws, I finite, f injective, w ≥ 0) |
| 2.9 ceiling (headline) | ℚ(i), stamps ((1, 1.5), 1/2), ((1.5, 2), 1), n = 4; I = ∅; one stamp at n = 3 | m = (2, 4); ℓ = 1.961659 = n·Σt_iℓ_i; breadth 6 ≤ 10; slush(·, ·, 0, 0, 1) = 161.943791; slush(3, 1, 1, 0, 1) = 257.494936 | agrees with Fr/Ceiling.lean and with Harvest's second clause (constant 100) |
| 3.13 spin (headline) | w = 2.5; w = −1; D = 2, #L = 1, m = 1, ℓ = log 2, g = 1, u = v = 0, w = 10 | log 13 ≥ 2.5; side(−1) = 1, e_x = 0 ≥ −C; 2·(20 − log 2 − 2e⁻¹) = 37.142188 | agrees with Fr/Spin.lean (five Ready fields; m > 0, w ≥ 10, g ≥ 1) |
| 4.15 dial (headline) | slot ((1, 2), 1), notch 1.5; reversed convention; x = s.a, s.b | 0.405465 + 0.287682 = 0.693147; id∘0 = 0 ≠ id; rank 0 and dim X(s) = k·res μ_s | agrees with Fr/Dial.lean (dial_on, notch_rank, dial_rank) |
| 5.16 hearing | pane with k_D = 0; μ = 0.1, e = 2, band (1, 1.5); constant x | 𝔡 = R, Value iff ρ ≤ 0; t ≤ 0.133333 and t ≥ 0.2; blend = ι((Σc(a)) ⊗ 1)·κ(z) | agrees with RP/Ray, Blend, HueLink, Reel, Salvage (played_lo: q·t ≤ c.b·t ≤ e·μ) |
| 5.17 dispatch, solo, duo | cabin of order 0; K = ℚ | β_X(σ) = 1, g_X = F (RestrictionSpacesOfStationsPartIV §4.16(b)); one colour, c_X = β_X(id) | agrees with RM/Dispatch.lean, RM/Bundle.lean |
| 5.19 discount (headline) | D = 2, #L = m = b = n = 1, p = 2, err = μ_v = e⁻¹; X = B_s(sep) | 9.056652 = 5.545177 + 3.511475; fee = 0, and lat ⊆ sep (RestrictionSpacesOfStationsPartIV §4.16(a)) | hypotheses and lint match RM/Price.lean; Discount, Masked, read match Re/Sale.lean |
| 5.22 price | p = 2, N = 10, h = 1, μ = 0.01; p = 3, N = 5, h = 2, μ = 0.3; k_D = 0 | 0.720167 ≤ 0.752897, N·err = 0.717735 ≤ 0.742897; depths (9, 11, 13, 17, 20), 2.562739 ≤ 3.037151, a depth 21 adds 0.024573; r ≤ 0 | agrees with RP/Value.lean (Value, Coupon, price) and with the bound in the route of PressureLawsAndTaggedPacketsPartIV §3.7 |
| 6.20 rich palettes | masses 1/2, 1/3, x = 1; a mass 0; C = ∅; dyadic(0) | codes by length: 1 + 2 + 4 + 1 = 8, all with n ≤ 6; infinitely many of volume 0; only the empty code; #Ω = 2 | agrees with ER/Flux/Rich, Broad, BroadGate |
| 6.21 product ores | I = ∅; two factors; the dimension count | count 0, cap 0, the empty product of dimension 0; zone(x(1)) × zone(x(2)) is the product law of GlobalAndLocalRegisters §5.13(v); dim zone = res cap sums over I | agrees with ER/Flux/Pool.lean, OrePi.lean (proj, admits, fine, ingot) |
| Lean statements | I = ∅; C = ∅; x < 0; m > 0 with a negative dividend | α has one point, log 1 = 0 ≤ 0; only the empty code; the empty set; (−7)/3 = −3, the floor | true as stated |
| Conventions, status of the sources (R01) | a T2 clause (5.22); a T1 clause (2.7) | 5.22: step 4 of the route has the library as its only provider; 2.7: complete from Mathlib | R01 |

## Supplier citations

Every citation of the *Needs:* lines of the sampled sections and of the sections the repairs changed (1.4, 2.9, 5.16), read at the supplier's open head or, for the three HyperfiniteLengthCategories roadmaps, at the accepted board design. For 4.15, 6.20 and 6.21 the rows are those of the layer's Dependencies paragraph, to which the *Needs:* line points; 2.7 cites no roadmap.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | 1.5 Worlds: hits, quietness, tags and carrying | yes | worlds, Hit_w(l, h, d, g), Tag (order 0 always holds), Carries over every l : X → A_inf |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | 1.9 Setups, desks and tags | yes | desks with finite nonempty alphabets, H_x, e_x, Vanish, PowerTag with lower orders and inner bands |
| 1.1 | SimultaneousArithmeticRealizationPartII §1.1 | 1.1 Budgets, the entropy preorder and packing | yes | (a) budgets; (b) preorder; (c) packets, ent p̄ = e(d_p), support = range; (d) good flows, fresh packets |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | 1.9 Setups, desks and tags | yes | desks with finite nonempty alphabets, H_x, e_x, Vanish, PowerTag with lower orders and inner bands |
| 1.4 | PressureLawsAndTaggedPacketsPartXI §1.2 | 1.2 Reveals, merges, holding and vanishing | yes | (a) reveals: e_k = e_x − H_x(f), Vanish_k(f); (b) merges: e_z = e_x + e_y, products; (d)(i) functions of vanishing maps; Check on point models |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | 2.3 Grading | yes | fresh desk (e = log #α, ht = 0), merge (H_x = ent_c), image (e_y = H_x(f), ht_y ≤ ht_x), kernel, block |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | 1.1 Decks | yes | decks, mk, map, prod, +, supports |
| 2.5 | PressureLawsAndTaggedPacketsPartXI §1.2 | 1.2 Reveals, merges, holding and vanishing | yes | (a) reveals: e_k = e_x − H_x(f), Vanish_k(f); (b) merges: e_z = e_x + e_y, products; (d)(i) functions of vanishing maps; Check on point models |
| 2.5 | RestrictionSpacesOfStations §4.14 | 4.14 Charges, kernels and gaps | yes | (a) kernel of (x, f): k ≤ x, ent map(k, f) = 0, ent x ≤ ent k + ent map(x, f) |
| 2.5 | RestrictionSpacesOfStations §4.16 | 4.16 Domination as a marginal | yes | (a) under; (b) under from Dom, under gives ≤ |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.1 | 1.1 Budgets, the entropy preorder and packing | yes | (a) budgets; (b) preorder; (c) packets, ent p̄ = e(d_p), support = range; (d) good flows, fresh packets |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.2 | 1.2 Independent products and powers of decks | yes | (a) sums of copies; (c) products; (d) blocks |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.1 | 1.1 Decks | yes | decks, mk, map, prod, +, supports |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.2 | 1.2 Rank, entropy, data processing and the Ruzsa inequality | yes | (b) ent ≤ log #support, ent prod = sum, ent of a pair ≤ sum of the pushes |
| 2.8 | SimultaneousArithmeticRealizationPartII §1.1 | 1.1 Budgets, the entropy preorder and packing | yes | (a) budgets; (b) preorder; (c) packets, ent p̄ = e(d_p), support = range; (d) good flows, fresh packets |
| 2.9 | PressureLawsAndTaggedPackets §2.6 | 2.6 Harvest | yes | entries, separated, Tagged; second clause wt·H_x(f) ≤ #J(max(0, B − ℓ) + 100 log(4 + B + breadth + ℓ)) |
| 2.9 | RestrictionSpacesOfStations §1.4 | 1.4 Kits | yes | kits, cost |
| 2.9 | RestrictionSpacesOfStations §1.6 | 1.6 Stamps, slots and cells | yes | stamps (b ≤ 2a, m(n) = ⌈nt⌉, order ≤), slots, cells, μ_s additive, restrictions; (b) 0 < ℓ < 1 |
| 2.9 | RestrictionSpacesOfStationsPartII §1.3 | 1.3 Coordinates at a station | yes | coord_L, act, surcharge = log[K:ℚ] + cost + 1 ≥ 0, three size bounds |
| 3.13 | PressureLawsAndTaggedPackets §2.3 | 2.3 Grading | yes | fresh desk (e = log #α, ht = 0), merge (H_x = ent_c), image (e_y = H_x(f), ht_y ≤ ht_x), kernel, block |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.2 | 1.2 Reveals, merges, holding and vanishing | yes | (a) reveals: e_k = e_x − H_x(f), Vanish_k(f); (b) merges: e_z = e_x + e_y, products; (d)(i) functions of vanishing maps; Check on point models |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.3 | 1.3 Batches from images and reveals; sealed batches | yes | Out, Copy, spreads |
| 4.15 | RestrictionSpacesOfStations §1.6 | 1.6 Stamps, slots and cells | yes | stamps (b ≤ 2a, m(n) = ⌈nt⌉, order ≤), slots, cells, μ_s additive, restrictions; (b) 0 < ℓ < 1 |
| 4.15 | RestrictionSpacesOfStations §1.7 | 1.7 Roofs and the parameters of a station | yes | station parameters, roofs |
| 4.15 | RestrictionSpacesOfStations §3.11 | 3.11 Projectors and radial views | yes | (b) radial views on [a, b]; (c) rank slice = rank P(r) − rank P(l); (d) resolutions of the identity |
| 4.15 | RestrictionSpacesOfStations §3.12 | 3.12 Approximate inclusion, split subobjects, sized views | yes | sized views |
| 4.15 | RestrictionSpacesOfStationsPartII §1.1 | 1.1 Widths and live slots | yes | live slots, smaller slots live, moderation |
| 4.15 | HyperfiniteLengthCategories §4.9 | 4.9 Spaces, laws, plots, legal elements (accepted board design) | yes | spaces, laws, legal elements |
| 4.15 | HyperfiniteLengthCategories §4.10 | 4.10 Legality on internal types (accepted board design) | yes | legality on internal types |
| 4.15 | HyperfiniteLengthCategories §4.11 | 4.11 Closure rules of legality (accepted board design) | yes | closure rules |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.2 | 1.2 The horizon and the scales (accepted board design) | yes | scales, moderate elements |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.4 | 1.4 Density of scales (accepted board design) | yes | mids of scales |
| 4.15 | HyperfiniteLengthCategoriesPartII §2.6 | 2.6 The residue field and the residue map (accepted board design) | yes | R_G, val, res |
| 4.15 | HyperfiniteLengthCategoriesPartIII §2.4 | 2.4 Length categories at a scale (accepted board design) | yes | length categories with a signature |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.10 | 3.10 Wire maps that descend; binary products (accepted board design) | yes | binary products |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.12 | 3.12 Maps, images and kernels (accepted board design) | yes | maps, kernels, rank–nullity |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.13 | 3.13 Injective and surjective maps; isomorphisms (accepted board design) | yes | bijective maps |
| 5.16 | PressureLawsAndTaggedPackets §1.4 | 1.4 Two-sided ghost sequences | yes | ghost sequences, Deep, branch(v, j), signal; Check "Deep_k(h, 0) for all k, h" |
| 5.16 | PressureLawsAndTaggedPackets §1.5 | 1.5 Worlds: hits, quietness, tags and carrying | yes | worlds, Hit_w(l, h, d, g), Tag (order 0 always holds), Carries over every l : X → A_inf |
| 5.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | 3.7 Witt prisms | yes | prisms at (v, J), PrismAPI, β prime, Teichmüller u |
| 5.16 | PressureLawsAndTaggedPacketsPartIV §3.7 | 3.7 The rebates | yes | route steps 1–3: meshes, panes, values, coupons and the bound #(L × basis)·k·(h·log p·(1 + err) + μ) − r |
| 5.16 | PressureLawsAndTaggedPacketsPartXI §1.1 | 1.1 The calculus of tags | yes | (a) tags closed under sums and differences; (b) constants and vanishing maps power-tagged, carry under WAPI for K Galois |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.1 | 1.1 Relative indices, lengths and gaps | yes | relative indices, len, transfer |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.4 | 1.4 The localised ring and its lattices | yes | F, ι, κ, κ(a) = ι(1 ⊗ a) |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.5 | 1.5 Reduction modulo an element; clean elements | yes | congruences, I(x) |
| 5.16 | RestrictionSpacesOfStationsPartIV §2.9 | 2.9 Crates | yes | crates and their lengths |
| 5.16 | RestrictionSpacesOfStationsPartV §1.1 | 1.1 Atlases, chips and cells | yes | meshes with err = e^δ − 1, ceiling depth ⌈b_i·h/μ⌉, panes, scanners; (c) b_i·h ≤ depth·μ ≤ b_i·h + μ |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | 3.7 Witt prisms | yes | prisms at (v, J), PrismAPI, β prime, Teichmüller u |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §4.9 | 4.9 Branch kernels, the tag rule and WAPI | yes | (a) products of branch powers; (b)–(d) tag rule, WAPI |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.4 | 1.4 The localised ring and its lattices | yes | F, ι, κ, κ(a) = ι(1 ⊗ a) |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.5 | 1.5 Reduction modulo an element; clean elements | yes | congruences, I(x) |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.6 | 2.6 Canonical lattices and cuts | yes | canonical lattices |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.7 | 2.7 Forks: the Chinese remainder theorem in F | yes | forks |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.9 | 2.9 Crates | yes | crates and their lengths |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.10 | 3.10 Branch powers and stitching | yes | branch powers, stitching |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.12 | 3.12 The separated lattice and representatives | yes | separated lattice, representatives |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.15 | 4.15 Lanes, matrix maps and masts | yes | matrix maps |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.16 | 4.16 Cabins, lattice options and power lattices | yes | cabins, code, g_X = I(c_X); (a) lat ⊆ sep; (b) m = 0 gives c_X = 1, g_X = F |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.17 | 4.17 Letters | yes | realisations (letters) |
| 5.19 | PressureLawsAndTaggedPackets §1.9 | 1.9 Setups, desks and tags | yes | desks with finite nonempty alphabets, H_x, e_x, Vanish, PowerTag with lower orders and inner bands |
| 5.19 | PressureLawsAndTaggedPackets §2.5 | 2.5 Sensors and the pressure laws | yes | Sensors and the pressure laws |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §4.9 | 4.9 Branch kernels, the tag rule and WAPI | yes | (a) products of branch powers; (b)–(d) tag rule, WAPI |
| 5.19 | PressureLawsAndTaggedPacketsPartIV §3.7 | 3.7 The rebates | yes | route steps 1–3: meshes, panes, values, coupons and the bound #(L × basis)·k·(h·log p·(1 + err) + μ) − r |
| 5.19 | RestrictionSpacesOfStationsPartII §1.3 | 1.3 Coordinates at a station | yes | coord_L, act, surcharge = log[K:ℚ] + cost + 1 ≥ 0, three size bounds |
| 5.19 | RestrictionSpacesOfStationsPartV §1.1 | 1.1 Atlases, chips and cells | yes | meshes with err = e^δ − 1, ceiling depth ⌈b_i·h/μ⌉, panes, scanners; (c) b_i·h ≤ depth·μ ≤ b_i·h + μ |
| 5.19 | RestrictionSpacesOfStationsPartV §1.2 | 1.2 Lands | yes | lands |
| 5.19 | RestrictionSpacesOfStationsPartV §1.6 | 1.6 Density and volume | yes | len at a chip, req |
| 5.19 | RestrictionSpacesOfStationsPartV §2.7 | 2.7 Rods and pens | yes | rods and pens, r^* |
| 5.19 | RestrictionSpacesOfStationsPartV §2.8 | 2.8 Winds: gusts, ballasts, strokes, jibs and nibs | yes | gusts, ballasts |
| 5.19 | RestrictionSpacesOfStationsPartV §3.10 | 3.10 Rooms, ghosts and berths | yes | rooms, berths |
| 5.19 | RestrictionSpacesOfStationsPartV §3.16 | 3.16 Notes, taxes and visas | yes | notes |
| 5.22 | PressureLawsAndTaggedPackets §1.4 | 1.4 Two-sided ghost sequences | yes | ghost sequences, Deep, branch(v, j), signal; Check "Deep_k(h, 0) for all k, h" |
| 5.22 | PressureLawsAndTaggedPackets §1.5 | 1.5 Worlds: hits, quietness, tags and carrying | yes | worlds, Hit_w(l, h, d, g), Tag (order 0 always holds), Carries over every l : X → A_inf |
| 5.22 | PressureLawsAndTaggedPackets §1.6 | 1.6 Reads, tests and recoverability | yes | reads, tests, exact(d, f) |
| 5.22 | PressureLawsAndTaggedPackets §1.7 | 1.7 Flows, contexts, dominance and rebates | yes | flows, contexts, Dom, rebates |
| 5.22 | PressureLawsAndTaggedPackets §1.8 | 1.8 The flow laws | yes | flow laws: Q(v, 0, exact(d, f)) ≤ d·ent, ent ≤ rangeLog |
| 5.22 | PressureLawsAndTaggedPackets §2.2 | 2.2 Probing | yes | Probing |
| 5.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | 3.7 Witt prisms | yes | prisms at (v, J), PrismAPI, β prime, Teichmüller u |
| 5.22 | RestrictionSpacesOfStationsPartIV §1.1 | 1.1 Relative indices, lengths and gaps | yes | relative indices, len, transfer |
| 5.22 | RestrictionSpacesOfStationsPartIV §2.9 | 2.9 Crates | yes | crates and their lengths |
| 5.22 | RestrictionSpacesOfStationsPartV §1.1 | 1.1 Atlases, chips and cells | yes | meshes with err = e^δ − 1, ceiling depth ⌈b_i·h/μ⌉, panes, scanners; (c) b_i·h ≤ depth·μ ≤ b_i·h + μ |
| 6.20 | SimultaneousFeasibilityOfPrices §1.1 | 1.1 Grids, shapes, contexts, clocks, tables and catalogs | yes | grids (finite colours, masses ≥ 0), codes, volumes |
| 6.20 | SimultaneousFeasibilityOfPrices §1.4 | 1.4 Blocks, bundles and their prices | yes | (b) bundles, single, turn, Π_i x_i |
| 6.20 | SimultaneousFeasibilityOfPrices §1.5 | 1.5 The tower of scales | yes | (b) 1 ≤ B ≤ l ≤ L ≤ G ≤ G³ ≤ M |
| 6.20 | SimultaneousFeasibilityOfPrices §1.6 | 1.6 Rolls, coupons and palettes | yes | rolls, coupons, palettes |
| 6.20 | SimultaneousFeasibilityOfPrices §1.7 | 1.7 The inventory contract | yes | menus, extras, tables, rkey |
| 6.20 | SimultaneousArithmeticRealization §2.8 | no design or README of that roadmap in this checkout; its filed text (board issue 42808) read | in the filed text, yes | filed §8: stages, g(r), Pair(r), masses ω(c)·width/W, said positive |
| 6.20 | SimultaneousArithmeticRealization §3.12 | no design or README of that roadmap in this checkout; its filed text (board issue 42808) read | in the filed text, yes | filed §12(c) demands, (d) scripts and request(r, j, S) |
| 6.20 | SimultaneousArithmeticRealization §3.13 | no design or README of that roadmap in this checkout; its filed text (board issue 42808) read | in the filed text, yes | filed §13(c) casts and Meets, (d) palette(x), (e) Direct with the winner inequality |
| 6.20 | SimultaneousArithmeticRealization §3.15 | no design or README of that roadmap in this checkout; its filed text (board issue 42808) read | in the filed text, yes | filed §15(c) extra(x) |
| 6.21 | GlobalAndLocalRegisters §2.5 | 2.5 Inputs | yes | inputs |
| 6.21 | GlobalAndLocalRegisters §3.7 | 3.7 Registers and arrows | yes | registers, many, legality |
| 6.21 | GlobalAndLocalRegisters §3.8 | 3.8 The register signature | yes | signature |
| 6.21 | GlobalAndLocalRegisters §3.9 | 3.9 Bundles, capacity, cost and entropy readers | yes | (a) projection of bundles; (b) cap; Ore, fine |
| 6.21 | GlobalAndLocalRegisters §5.13 | 5.13 The mill | yes | (v) zone(x), images under projections, zone(prod(x, y)) = zone(x) × zone(y) for fine ores, cap =ₐ val dim zone |
| 6.21 | HyperfiniteLengthCategories §4.9 | 4.9 Spaces, laws, plots, legal elements (accepted board design) | yes | spaces, laws, legal elements |
| 6.21 | HyperfiniteLengthCategories §4.10 | 4.10 Legality on internal types (accepted board design) | yes | legality on internal types |
| 6.21 | HyperfiniteLengthCategories §4.11 | 4.11 Closure rules of legality (accepted board design) | yes | closure rules |
| 6.21 | HyperfiniteLengthCategories §4.12 | 4.12 Packing, quantifiers over testable types, sections, selection (accepted board design) | yes | packing, internal families |
| 6.21 | HyperfiniteLengthCategoriesPartII §2.7 | 2.7 Legal residue families; small types (accepted board design) | yes | small types |
| 6.21 | HyperfiniteLengthCategoriesPartII §4.12 | 4.12 Residue sums and averages at a scale (accepted board design) | yes | (b) residue sums over small types |
| 6.21 | HyperfiniteLengthCategoriesPartIII §2.7 | 2.7 Detection, length, rank–nullity and modularity for zones (accepted board design) | yes | (b) U ≤ V and dim V ≤ dim U give U = V |
| 6.21 | HyperfiniteLengthCategoriesPartIII §3.12 | 3.12 Maps, images and kernels (accepted board design) | yes | maps, kernels, rank–nullity |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.15 | 4.15 Hyperfinite products and meets (accepted board design) | yes | hyperfinite products |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.17 | 4.17 Weights and the dimension of a hyperfinite product (accepted board design) | yes | (c) dim ΠU = Σ_i dim U_i |
| 6.21 | SimultaneousFeasibilityOfPrices §1.4 | 1.4 Blocks, bundles and their prices | yes | (b) bundles, single, turn, Π_i x_i |

The route of 5.16 that the repair added cites PressureLawsAndTaggedPackets §1.4 (row above). The Boundaries bullet that the repair changed cites, outside any *Needs:* line, ObstructionToMixingPartIII §6.21 (accepted board design: (b) the veto, (d) the goal, and the Theorem), ArithmeticTensorProductFormulaPartX §4.2(a) (open head: the star scene over ℕ has modular prices) and SimultaneousArithmeticRealization §4.16 (its filed text only).

## Duplication and ownership

The six declarations of `Suggested.lean` were searched by object at the pins: no declaration of Mathlib or Tau Ceti states the counting bounds, the separation of granules or the finiteness of codes of bounded volume, and no carrier of the other layers (setups, desks, Harvest, kits, stamps, prisms of this kind, radial views, atlases, registers) is declared there. Mesh coupons and values stand inside the route of PressureLawsAndTaggedPacketsPartIV §3.7 (steps 1–3), not as a statement; 5.22 states them here and says they belong at the end of that roadmap's Layer 3, whose heading is as 5.22 quotes it; that roadmap being a pull request, this is the place for it. RestrictionSpacesOfStationsPartVI says in its Conventions that its dyes, hues, marks and paints are colours of a fair boat and not the objects of this roadmap. No other pull request changes this roadmap, no id it cites is dropped, and there is no second copy.

Overlap check: read RestrictionSpacesOfStationsPartV, RestrictionSpacesOfStations, PressureLawsAndTaggedPacketsPartIV, RestrictionSpacesOfStationsPartVI, GlobalAndLocalRegisters (no roadmap on main is listed as close); meshes, panes, scanners, lands, berths, pens and notes are owned by RestrictionSpacesOfStationsPartV, kits, stamps, slots and radial views by RestrictionSpacesOfStations, the rebates by PressureLawsAndTaggedPacketsPartIV, registers, ores and mills by GlobalAndLocalRegisters, each naming this roadmap among its consumers; nothing shared.

## Checks run

Dependency check:

```text
depcheck: 149 roadmaps, 776 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); GlobalAndLocalRegisters (#9167 at e7d3cee)
sections: 0 finding(s) against 11d00f51f834 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The *Needs:* lines of 4.15, 6.20 and 6.21 name HyperfiniteLengthCategories, its Parts II and III and SimultaneousArithmeticRealization without section ids and leave the ids to the Dependencies paragraphs. I tested whether that is still forced: on a copy with those four roadmaps' sections signed on the *Needs:* lines of 4.15 and 6.20, the section check gives 14 lines "no roadmap has that name". The form stays as the design settled it until those roadmaps are readable to the check.

Elaboration of `packages/InterpolationAtRetainedPlaces/Suggested.lean` from the content checkout: four warnings `declaration uses 'sorry'` (lines 62, 71, 84, 95) and nothing else. No `set_option`, no sorry'd data, one Mathlib import, 101 lines. The file is unchanged since the earlier round.

One-tactic probe, all four theorems, on a copy: `simp`, `rfl`, `infer_instance`, `omega`, `decide` and `exact?` each fail on `log_card_le_mul_log_side`, `log_card_le_mul_add_two`, `eq_of_chunk_eq_of_modEq` and `finite_setOf_codeVolume_le`. None restates a definition, mirrors a Check or treats a boundary case. No padding.

`#check @name` on the six declarations, compared with 2.7(b), 2.11(a) and 6.20(a): same hypotheses and generality; no section variable is involved, and nothing changed.

Library names opened at the pin with `#check`: `IsLocalization.exist_integer_multiples_of_finite`, `exists_integral_multiples` (A, K its fraction field, L finite over K: a nonzero y ∈ A with every y • x integral), `Ideal.absNorm_mem`, `IsGalois.card_aut_eq_finrank`, `NumberField.Embeddings.card`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` (asks 0 ≤ a), `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`, `Real.log_le_sub_one_of_pos`, `Algebra.TensorProduct.basis`, `Nat.ceil`, `Real.exp`, `Real.log`: 13 of 13 exist. Junk values: `Real.log 0 = 0`, `(5 : ℤ) / 0 = 0`, `(−7 : ℤ) / 3 = −3`.

## Verified sound

- Sources, the seeded sample: 15 of 15 sampled sections (1.1, 1.2, 1.4, 2.5, 2.7, 2.8, 2.9, 3.13, 4.15, 5.16, 5.17, 5.19, 5.22, 6.20, 6.21) read statement by statement against the library files their Locators lines name, at commit 25d68c0: Fr/Mark, Shade, Crayon, Packet, Ceiling, Spin, Dial; Re/Tin, Capacity, Sale; RP/Ray, Blend, HueLink, Reel, Salvage, ScalarHit, Value, Scan; RM/Dispatch, Bundle, Price; RC/W/Slope; ER/Flux/Rich, Broad, BroadGate, Pool, OrePi. Hypotheses and conclusions agree. No locator was flagged by the author as unverified. 2.5 and 6.21, which the earlier round's table did not cover, were reviewed in full.
- Declaration names: 196 of 196 names checked on the Locators lines of 22 sections exist in the 36 files opened (the sample's and Shard, Coat, Granule, Swatch, Twist, Braid, Salvo, Wave, Extend).
- Manuscript locators of the sample: OAI26TSF Definition 8.12 (p. 172, line 8523), the one-record estimate (p. 173, lines 8549–8554) and Definition 8.14 (p. 173, line 8563), Example 8.15 and Definition 8.16 (p. 174, lines 8593 and 8601), Theorem 8.19 and the paragraph after it (p. 175, lines 8643 and 8663), Definition 8.20 (p. 176, line 8698), §8.2.5 (line 8782): 9 of 9 at the stated printed pages, each supporting what it is cited for.
- Numerical Checks: all recomputed (the table above); none false.
- Supplier citations: 106 rows, every cited section found; depcheck and section check clean.
- Backticked names of this roadmap in the README (`side`, `log_card_le_mul_log_side`, `log_card_le_mul_add_two`, `chunk`, `eq_of_chunk_eq_of_modEq`, `finite_setOf_codeVolume_le`): 6 of 6 declared.
- Headline theorems: the Summary names the ceiling 2.9(b), the spin 3.13(b), the discount 5.19 and the dial 4.15(b)–(c); none is statable at the pins, and the module docstring names each with the carriers it lacks, together with 2.10(b)–(c), 3.12(d), 5.18(b), 5.22 and 6.21(a). Nothing stands in for them. The reason still holds: no roadmap on main declares setups, desks, kits, stamps, prisms, length categories or registers in a Lean file.
- `metadata.toml`: `topic = "math.NT"`, `core = true`, right for number theory. `additions.json`: one record, 5.22 as a section of this roadmap; 5.22 carries the sentence saying where it belongs; no unit file, and no gap anywhere in the text.
- No process narrative, pull-request number, date of the work or machine path in the README, the Lean file or the manifest; no HTML anchor.
- Downstream use: the entropy ceiling 2.9(b) (InterpolationAtRetainedPlacesPartII and PartIII are to use it), 8 clauses: K Galois → Conventions, Mathlib `IsGalois`; setup with Harvest → PressureLawsAndTaggedPackets §§1.9, 2.6; kit, coordinates, surcharge → RestrictionSpacesOfStations §1.4, RestrictionSpacesOfStationsPartII §1.3; stamps with ordered bands and t_i ≤ b → RestrictionSpacesOfStations §1.6; Trim → 2.9; tags of every hue → 1.3; H_x(f) → PressureLawsAndTaggedPackets §1.9; slush → 2.9.
- Downstream use: the discount 5.19 (InterpolationAtRetainedPlacesPartII), 9 clauses: atlas with b ≥ 0 → RestrictionSpacesOfStationsPartV §1.1; Laws(P) → PressureLawsAndTaggedPackets §2.5; stamp with s.b ≤ b → RestrictionSpacesOfStations §1.6; integral M → RestrictionSpacesOfStations §1.1; pen with Note → RestrictionSpacesOfStationsPartV §§2.7, 3.16; land and berths → RestrictionSpacesOfStationsPartV §§1.2, 3.10; ballast and gust at dusk → RestrictionSpacesOfStationsPartV §§1.1, 2.8; fee as req → RestrictionSpacesOfStationsPartV §1.6; Discount, Masked, read → 5.19, with the price of 5.22.
- Downstream use: the dial 4.15(b)–(c) (InterpolationAtRetainedPlacesPartIV), 6 clauses: station parameters → RestrictionSpacesOfStations §1.7; length category with a signature → HyperfiniteLengthCategoriesPartIII §2.4; legality of X and r → HyperfiniteLengthCategories §§4.9–4.11; live slots, notches, restrictions → RestrictionSpacesOfStationsPartII §1.1, RestrictionSpacesOfStations §1.6; bijective pair map → HyperfiniteLengthCategoriesPartIII §§3.10, 3.13; radial view, slice and res → RestrictionSpacesOfStations §3.11, HyperfiniteLengthCategoriesPartII §2.6. In Lean: none of the three is statable, the carriers being roadmap objects absent from the pins; no trial statement could be written.
- Fidelity to the filed text of board issue 41808: §§1–21, the Layer 5 preamble and the Scope, Statuses, Notation and Why paragraphs were compared with the README. The sections are carried with their clauses and hypotheses; the renamings (wire(sh), coef, spot, Reach, mcap, yield) are those of the Conventions; the citations of LinearFormsInLogarithms §3.3 in the filed §2 and §14 are carried as the Mathlib declarations that state the fact; the route of §5 writes an equality where the filed route has ≤, which holds (e_k = e − H). The primed clauses, 5.22, the Checks, the Lean statements and the hypothesis named for Hospitality are additions, true where tested. The end goal of the filed Why is the Summary's first two sentences. C01 is a clause of the Scope paragraph, not a statement of this roadmap.

Filed text: 26 sections compared; departures: R01

Source independence: 44 passages compared with 3 sources (36 library files against the sections that cite them, 8 manuscript passages against the Comparisons and the definition of 1.4), none shared beyond the title of Example 8.15 used as a title and the two words "naive cost"; largest share OAI26lib, 22 of 22 section Locators lines; contents compared with the file tree of OAI26lib and with §8.2 of OAI26TSF: most sections have the scope of one file, the order is the one the *Needs:* lines force (1.2 needs 1.1, 1.3 needs 1.2, 2.10 needs 2.6, 2.8 and 2.9, 3.12 needs 2.10, 5.19 needs 5.18 and 5.22, 6.21 needs 6.20) and not the tree's, and Layers 2 and 5 cut across its folders: independent.

Research link: the layers are the tools of the formal proof of OAI26TSF Theorem 15.1 (interpolation at all retained places) with Theorem 8.19 (OpenAI, 2026, unrefereed), which the collection's proofs of its statements on zeros, ranks and Tate–Shafarevich groups apply; this rests on the README's Summary and on OAI26TSF pp. 172–176, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose files I opened for the ceiling, spin, dial and discount. Field: number theory. No cited author matches the pull request's author. The lowest rung is stated against Mathlib.

## Not verifiable

- SimultaneousArithmeticRealization §§2.8, 3.12, 3.13, 3.15 (6.20) and §§4.16, 4.17 (Boundaries): that roadmap is not on main, has no content pull request and is not in the merge order, and the board checkout holds no design of it, only its target and two design reviews asking for changes. I read its filed text (board issue 42808), which has what 6.20 uses at §§8, 12, 13 and 15 and Hospitality at §16; the ids 2.8 to 4.17 are those the earlier review and the design reviews of that roadmap report, which I could not open.
- The filed status "proved in the collection's Lean development": the library was read as text at commit 25d68c0, not built.
- RP/Tune.lean, RP/Pays.lean and Re/Local/Dual.lean, named in the T2 routes of 5.16 and 5.22, were not opened; the statements of 5.16 and 5.22 were checked against RP/Ray, Blend, HueLink, Reel, ScalarHit, Value and Scan.
- 3.12, 3.14, 2.6, 2.10, 2.11 and 5.18 are outside the sample: their Locators names were checked and their Checks recomputed, and for their statements this round relies on the earlier round's rows, which carry computed values.
- Automatic checks set aside as false positives: seven cross-roadmap citations reported as found nowhere (HyperfiniteLengthCategories, its Parts II, III and V, ObstructionToMixingPartIII, GlobalAndLocalRegistersPartV and SimultaneousArithmeticRealization). The first three and ObstructionToMixingPartIII resolve to accepted board designs, read above; HyperfiniteLengthCategoriesPartV and GlobalAndLocalRegistersPartV are named in the Boundaries only, as where two hypotheses of the family's headline are proved; SimultaneousArithmeticRealization is the item above.

## Source issues

- none

## For the human reviewers

- Scope of a supplier: SimultaneousArithmeticRealization, which 6.20 cites at §§2.8, 3.12, 3.13 and 3.15, is not in the merge order and has no accepted design (two design reviews asking for changes are on the board); its Parts II to V are in the order. Its text and place need settling before this roadmap is ported.
- Licence: `side` and `chunk` in `packages/InterpolationAtRetainedPlaces/Suggested.lean` agree in name and body with openai/math, lean/OAI/NumberTheory/RankCircuits/Rectangle/Tin.lean (line 17) and Frost/Granule.lean; the filed text reports Apache-2.0 with an unfilled copyright line.
- Licence: all three sources are machine-written and unrefereed; the README says so in Conventions and References.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9581f68a6f94f003d98cf2cb7a2962b693e0b504", "job": "REV-PKG-InterpolationAtRetainedPlaces~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
