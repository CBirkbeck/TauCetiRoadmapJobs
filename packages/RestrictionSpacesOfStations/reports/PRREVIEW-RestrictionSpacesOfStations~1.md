# Review of RestrictionSpacesOfStations (pull request #9131 at 6d21986)
**Verdict:** accepted

**Summary.** Accepted, with no findings. Every section in the sample, the four headline theorems, the four `Suggested.lean` statements and the supplier addition ClassicalArithmeticCompletion §3.68 checked out against their sources, the supplier sections they cite and computed instances. There is one small correction: the description does not mention the three HyperfiniteLengthCategories suppliers, and it miscounts the addition. There are no format notes. Two questions are left for the human reviewers: a merge-order decision about those three suppliers, which exist only as designs on the board, and the licence of the public formalisation that the Lean statements match.

## C01 — The description says that every roadmap the README names off main is a consumer, but three are suppliers that are not yet pull requests

This is the sentence in the description's dependency paragraph: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite". The merge-order block lists only open pull requests. HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII account for 62 of the 74 cross-roadmap items on the *Needs:* lines. They are cited in 1.5–1.7, 2.8–2.10, 3.11–3.13 and 5.17–5.19, and the Conventions name them on line 31. They are not on main and none of them has a pull request. A reader who approves from the description would not learn that these citations will not resolve in the repository until those three roadmaps land. The same reader would not learn that the "0 problem(s)" of the dependency gate is reached without reading those citations: they are written without the section sign, so the checks skip them.

The same paragraph's "new sections at the end of a layer" covers a single section. Suggested wording: "It also rests on HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII, cited by section, which are not yet pull requests and must reach main first. Supplier addition: ClassicalArithmeticCompletion §3.68, at the end of its Layer 3."

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 rowHt laws (headline, Lean) | (1, i) over ℚ(i); A = B = (1) over ℚ; x = 2; empty inner index | rowHt = log 2 ≈ 0.693 vs entrywise 0; log 2 ≤ 1 but > 0; rowHt(2·(1)) = log 2; AB = 0 | holds; the +1 is needed | none |
| 1.2 Clears, commonPrice (headline, Lean) | (1/2), (1/4) over ℚ; b = 0; α = ∅ | rowPrice(1/2) = log 2 > rowHt = 0; rowPrice(1/4) = log 4 = 2·log 2; b = 0 would give 0; α = ∅: price 0, b = 0 works (Lean) | holds | none |
| 1.5 station fields, primes | ★ℚ(i); num(p) = 2 | dg = 2, rd = log 4/2 ≈ 0.693, Ram iff p = 2 (d = −4); 1/2 ≤ log 2 ≈ 0.693 ≤ 2 | holds | none |
| 1.6 stamps, cells | (1, 2), t = 1; cell (1, 1.5); band (1, 3) | μ = 0.6931, ν = 0.5, self = 0.5298 ∈ [0.25, 2]; 0.333 ≤ μ_s = 0.405 ≤ 0.5; ℓ(1, 3) = 1.099 excluded | holds | none |
| 1.20 row-sum size | (1, i) and its transpose; (1, i)·(1; −i); I = ∅ | N = 2 vs 1; N(AB) = 2 ≤ 2·1 (equality); N(1) = 0 on ∅, 1 otherwise | holds | none |
| 1.21 coordinates, regular representation | basis (1, i) of ℚ(i) | ΩΩ⁻¹ = I multiplied out; ‖Ω‖ = 2, ‖Ω⁻¹‖ = 1; R(i) = [[0, −1], [1, 0]], entries 1 ≤ bound 2 | holds | none |
| 2.8 rolls | ℤ/p³ with ρ₁; ℤ/p², U = X, V = 0; shift on k² | Ker₁ + Im₁ = 1 + 2 = 3; leak(pX, 0) = 1 = leak(X, pX); the shift sends k(1, 0) out of itself | holds | none |
| 2.9 free bars (headline) | (ℤ/p³)²; ℤ/p ⊕ ℤ/p⁵; ℤ/p³ ⊕ ℤ/p² ⊕ ℤ/p with B = 3, m = 2 | dims 6, 4, 2, 0: free; ℓ(pM) = 4 ≥ 4 but p³M ≠ 0; ℓ(pM) = 3 < 4 and ℓ(p²M) = 1 < 2: criterion rejects | holds; ρ_B(U) = 0 needed | none |
| 2.10 exactness | projection (ℤ/p²)² → ℤ/p²; multiplication by p on ℤ/p² | kernel free (2, 1), image free (2, 1); kernel has length 1 and ρ₁(ker) = 0 ≠ 1/2 | holds | none |
| 3.11 projectors, radial views | diag([x ≥ 1], [x ≥ 2], [x ≥ 3]) on k³; the max variant; projection with U = k(1, 1) | rank slice(1, 2) = 1 = 2 − 1; max forces id = 0; 1 + 1 − 1 = 1 = leak(pU, U) | holds | none |
| 3.12 approximate inclusion, sized views | g > G; slot ((1, 2), 1), k = 1 | ⊆ₐ becomes ≤ (leak = 0); dim X = res(log 2) ≈ 0.693, not an integer | holds | none |
| 3.13 lucid, whole | (A, U, 0) with U < V; zero arrow, w = dim | lucid, V ≰ num so not whole; w(0(U)) = 0 < dim U, no retraction | holds | none |
| 4.14 charges, kernels, gaps | point decks; fresh deck on two points; x = 0 in the Ruzsa form | ent, charge, gap 0; gap₀(point 0, y) = −log 2 < 0; reduces to ent(z + my) ≤ ent(my) + ent z | holds; m ≥ 1 needed | none |
| 4.15 heights of decks (headline) | S = 0; x = k = point a (Full: empty context) | b⁰ = 0 through the quote (0, ent x); (c) reads 0 + 0 + 0 ≤ 0 + 2S·0 | holds | none |
| 4.16 under | point(5) and the fresh deck on {0, 1} over ℤ | point(5) ≤ x (SimultaneousArithmeticRealizationPartII §1.1 Check); 5 ∉ support, so not under | holds | none |
| 5.17 gauges | trivial gauge (labels = ∅, ρ_t = id); D = 0 | dim pull = dim(U ⊓ V) = dim U − leak; grading is rank–nullity; a bar of length 0 has dim 0 | holds | none |
| 5.18 reduction operations | p ∉ labels; a rebate term | active = 0, both sides 0; dim f(red U) ≤ D·dim f(U) | holds | none |
| 5.19 grading on pairs (headline) | w = dim, two lines in a plane, f = id; w = dim² | 0 + 2 = 1 + 1 (modular); dim²: 0 + 4 > 1 + 1, and (1 + 1)² = 4 ≠ 2 breaks the product axiom | holds; product axiom needed | none |
| ClassicalArithmeticCompletion §3.68 (addition) | ℤ/p ⊕ ℤ/p³; multiplication by p on ℤ/p² with B = 1; ℤ/p³ ⊕ ℤ/p² ⊕ ℤ/p | d = 0, 2, 3, 4, 4; ker and image of type (1¹), M of type (2), so π^B M = 0 is needed; (iii) fails at s = 1, 2 | holds | none |
| Lean: exists_clears_of_commonPrice_lt, commonPrice_mul_le | α = Empty; one-tactic probes | commonPrice = 0 (Real.sInf_univ), b = 0 works; `simp` leaves goals in all four theorems | not padding; [Nonempty α] superfluous in the first (kept as filed) | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets Conventions | yes (#7656 head) | yes | Arch K |
| 1.4 | PressureLawsAndTaggedPackets Conventions | yes | yes | har_σ |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes | yes | first bullet: sum of squares 2\|σ(y)\|² |
| 1.5 | HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7 (4 rows) | board design only | yes | internal types, transfer, \|A\|ₕ, ★log |
| 1.6 | PressureLawsAndTaggedPackets Conventions | yes | yes | bands |
| 1.6 | HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7 (4 rows) | board design only | yes | as for 1.5 |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | board design only | yes | (d) moderation |
| 1.7 | HyperfiniteLengthCategories 2.5, 3.6 (2 rows) | board design only | yes | transfer of Nat.card ≥ 1 |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1, 1.2, 4.12 (3 rows) | board design only | yes | 1.2(c) linear order, (d) larger scales; 4.12(a) light sets |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.4, 2.6, 2.7, 2.8, 3.9, 3.10, 3.12, 3.14 (8 rows) | board design only | yes | 2.8(a) monotone leak; 3.12(a) graphs; 3.14(b) |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.9 | board design only | yes | (c) maximum of a legal map |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9, 3.12, 3.14 (3 rows) | board design only | yes | 3.9(c) dim 0 gives ⊥ |
| 2.9 | ClassicalArithmeticCompletion §§3.4, 3.41 and 3.68 (3 rows) | yes (main; §3.68 added here) | yes | comparison and Checks only, as the text says |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12, 3.13, 3.14 (3 rows) | board design only | yes | 3.12(b), (d); 3.14(a) |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.9, 3.12, 3.13 (3 rows) | board design only | yes | 3.13(c) endomorphism ring |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.1, 1.2, 2.6 (3 rows) | board design only | yes | 2.6(a) val tiny gives 0 |
| 3.12 | HyperfiniteLengthCategoriesPartIII 1.1, 2.8, 3.10, 3.12, 3.14 (5 rows) | board design only | yes | 2.8(a) dim U ≤ dim V + D |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.12 | board design only | yes | (b) linearity |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6, 2.7, 3.9, 3.10, 3.12, 4.15, 4.17 (7 rows) | board design only | yes | 4.17(a), (c) |
| 4.14 | PressureLawsAndTaggedPackets §§1.7 and 1.8 | yes | yes | weighted requests; Q(v, 0, exact(d, f)) ≤ d·ent f |
| 4.14 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes (#8425 head) | yes | 1.2(c) third bullet both statements; 1.2(d); 1.2(e) second and last forms |
| 4.14 | SimultaneousArithmeticRealizationPartII §§1.1 and 1.2 | yes (#8905 head) | yes | preorder, pack, grade; 1.2(d) blocks |
| 4.15 | SimultaneousArithmeticRealizationPartII §§1.1 and 1.2 | yes | yes | budgets; blocks |
| 4.16 | PressureLawsAndTaggedPackets §1.7 | yes | yes | Dom |
| 4.16 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | representatives |
| 4.16 | SimultaneousArithmeticRealizationPartII §1.1 | yes | yes | Dom gives ≤; packing |
| 5.17 | HyperfiniteLengthCategoriesPartII 2.6, 4.12 (2 rows) | board design only | yes | residue sums |
| 5.17 | HyperfiniteLengthCategoriesPartIII 2.4, 3.14, 4.17 (3 rows) | board design only | yes | weights |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | board design only | yes | (b) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.6, 2.7, 2.8, 4.15, 4.17 (5 rows) | board design only | yes | 2.7(c), 4.17(c) |
| 5.19 | HyperfiniteLengthCategoriesPartII 4.12 | board design only | yes | f(i) ≤ Σ f |
| 5.19 | HyperfiniteLengthCategoriesPartIII 2.7, 4.17 (2 rows) | board design only | yes | 2.7(d), (e); 4.17(a) |

- Source locators checked against the text: M2 Definitions 16.2, 16.3, 16.4–16.6, 16.8, 16.9, 16.11, 16.14, 10.13, 10.19, 10.20, 7.52, §§7.5.5, 10.2.1, 16.1, 16.1.2, 16.3 (printed pages 160, 277, 279, 282, 283, 436–442, 446, 447). M1 Definitions 3.28–3.31, 3.33, 3.81, §3.4.1 (pp. 50–52, 104). Con25PID Theorem 5.7 (p. 16) and Example 5.32 (p. 23). OAI26lib: 24 files at 25d68c0, every declaration named on the sampled Locators lines present, and the key statements (rowHt, Clear, commonPrice, Rolls, Sub.Free, depth_concave, free_of_one, Kernel, gap, gap_change, charge_change, Under, QBar, QGauge, b_grade, ht_whereIn, ht_whereIn_plain, Stamp, Sized, eye) read.
- Library declarations opened at the pins: Mathlib `NumberField.house`, `house_mul_le`, `Matrix.linfty_opNorm_def`, `linfty_opNNNorm_mul`, `linfty_opNorm_mulVec`, `IsLocalization.exist_integer_multiples_of_finite`, `Real.sInf_of_not_bddBelow`, `round_two_inv`, `round_neg_two_inv`, `round_eq_zero_iff`, `abs_sub_round`, `Algebra.discr_not_zero_of_basis`, `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two`, `Algebra.leftMulMatrix_eq_repr_mul`, `Algebra.leftMulMatrix_injective`, `NumberField.house.basis_repr_norm_le_const_mul_house`, `NumberField.inverse_basisMatrix_mulVec_eq_repr`, `NumberField.Embeddings.card`, `IsIdempotentElem.one_sub`, `CompleteOrthogonalIdempotents`, `Submodule.gc_map_comap`, `Module.free_of_flat_of_isLocalRing`, `IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain`, `Module.length`, the Real.log lemmas. Tau Ceti `TauCeti.house`, `TauCeti.house_eq_numberField_house`, `Matrix.mulHeight`, `TauCeti.length_quotSMulTop_eq_length_torsionBy` and the three `TauCeti.IsDiscreteValuationRing` count lemmas.
- Cross-roadmap citations resolved: 74 *Needs:* items (12 at the heads of #7656, #8425 and #8905 or on main; 62 against the accepted designs of the three HyperfiniteLengthCategories packages). The comparison citations (UnboundedOperators §1.5, GraphConnectivityAndFlows §4.1, SlopesOfHermitianVectorBundles §§1.4–1.5, ActivationOfProjectedProducts §4.10, PressureLawsAndTaggedPacketsPartIII §§3.7–3.8, SimultaneousArithmeticRealizationPartIV §2.4, PressureLawsAndTaggedPacketsPartX) were all found. LinearFormsInLogarithms §§3.2–3.3 on main do not state 1.20 or 1.21. The supplier addition, ClassicalArithmeticCompletion §3.68, is the next free id after §3.67 and sits at the end of Layer 3. It is the only change outside the folder, it adds no list line, no old line changes, and no Lean was needed (§§3.4 and 3.41 have no signatures). Its sources are locators that both READMEs already give.
- Automatic checks: all passed. Dependency check: `depcheck: 142 roadmaps, 709 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f72d124025c6`. With the HyperfiniteLengthCategories ids signed in a scratch copy, the section check reports each of them as `UNRESOLVED … no roadmap has that name`.
- Elaboration: `lake env lean` on `Suggested.lean` gave only the 4 `sorry` warnings. I ran `#check @` on all 9 declarations: each elaborated type matches its README statement and no binder was lost. One-tactic probes fail on all 4 theorems.
- Filed text: 19 sections compared, plus the Scope, Owned-elsewhere and end-goal paragraphs. Departures: none. The filed additions to LinearFormsInLogarithms §3.2 are stated here as 1.20 and 1.21, since that roadmap is never to be cited as a supplier. The rows corrected after design finding F03 (4.14(c), (d)) were checked.
- Downstream use: sizes and prices, 9 clauses: K → Mathlib `NumberField`; matrices → `Matrix`, `Fintype`; Arch K → `K →+* ℂ`; H → `NumberField.house`; N → 1.20 `rowSumSize`; rowHt → 1.1; integrality → `IsIntegral ℤ`; Clears, commonPrice → 1.2; denominators → `IsLocalization.exist_integer_multiples_of_finite`.
- Downstream use: free bars, 7 clauses: length category at G → HyperfiniteLengthCategoriesPartIII 2.4; subobjects, dim → HyperfiniteLengthCategoriesPartIII 3.9, 2.6; R_G → HyperfiniteLengthCategoriesPartII 2.6; rolling action, ker ρ_t → 2.8(a)–(b); concavity → 2.9(b) through HyperfiniteLengthCategoriesPartII 3.9(c); Free → 2.9; one-time criterion → 2.9(d).
- Downstream use: grading on pairs, 7 clauses: weight → HyperfiniteLengthCategoriesPartIII 4.17; where, f(U) ⊔ V → HyperfiniteLengthCategoriesPartIII 2.6; leak → HyperfiniteLengthCategoriesPartIII 2.7; gauge, red_p, D, δ → 5.17; red on products → 5.18(c); residue sum → HyperfiniteLengthCategoriesPartII 4.12(b); shear → 5.19(d) route.

Overlap check: I read RestrictionSpacesOfStationsPartIII, SimultaneousArithmeticRealizationPartII, SamplingFromExpandingNetsPartII, SimultaneousArithmeticRealizationPartIV and PressureLawsAndTaggedPacketsPartIV; no roadmap on main is among the closest. Nothing is shared. Part III cites §§1.1–1.7, 5.18 and 5.19, and SimultaneousArithmeticRealizationPartII owns budgets, packets and the preorder, which this roadmap cites. The kit, roll, quote, station and kernel of the other three are other objects, as the Conventions say. Ownership against the 143 open pull requests given was checked by object (rolling action, free bar, radial view, row height, clearing price, Hartley matrix, gap, reduction data), and no second owner turned up.

Source independence: 14 passages compared with 4 sources (the comparisons of 1.1, 1.4, 1.6, 1.7, 2.8, 2.9, 4.14, 4.15, 5.17 and 5.19, the classical half of 2.9, the source paragraph of §3.68, and the statements of 1.2, 2.9 and 5.17 against the library's docstrings), none shared beyond formulas. The largest share is OAI26lib, 19 of 43 source citations. I compared the contents with OAI26lib's folder layout: Layers 2, 4 and 5 each restate one folder (RC/HX, RC/Flow, ER/QBar), and Layers 1 and 3 draw on three and two folders. The *Needs:* lines force the order within each layer, the layering is the filed text's, and the manuscripts' order (§§7.5.5, 10.2.1, 16.1) is not the layers'. Independent.

Research link: The README's Summary places this vocabulary in one step of the collection's formal assemblies, for zeros of completed L-functions of elliptic curves over ℚ, for rank equal to the order of vanishing, and for finiteness of Ш (OpenAI 2026; OAI26TSF §16.1, OAI26BSD §3.4.1, both of which I read). The classical counterpart is modules over a PID (Con25PID Theorem 5.7).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics, and importance and fit: openai/math at 25d68c0 carries all four headlines (RowHt, RowPrice, BarDepth, Height, QBar/Rebate, read). Field: mathematics (number fields, modular lattices with dimension, entropy-type inequalities). No cited author matches the pull request's author.

## Not verifiable

- I did not open the Locators outside the sample: RC/Glaze, RC/Square/Kit, Roof and the rest of Station beyond the cached file, RC/Analytic/Hartley, RC/Place/Calibrate and Frame, ER/QBar/Flat, and the rest of RC/Flow/Height. Nothing is claimed about them.

## Source issues

- none

## For the human reviewers

- Merge order: HyperfiniteLengthCategories and its Parts II and III exist only as accepted board designs. They are above this roadmap in the merge order, but none is on main and none is a pull request. 62 of the 74 cross-roadmap *Needs:* items cite them. They are written unsigned, a form the README announces on line 31, so the section and dependency checks read none of them. Should this pull request wait until those three land?
- Licence: the declarations `rowHt` and `commonPrice` in `Suggested.lean`, and the four theorems, match by name or statement the public formalisation openai/math, lean/OAI/NumberTheory/RankCircuits/Square/RowHt.lean and RowPrice.lean, at 25d68c0. The filed text reports that repository as Apache-2.0, with the copyright placeholder left blank.
