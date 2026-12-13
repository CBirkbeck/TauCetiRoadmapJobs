# Review of SuccessiveMinima (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `66d1f26`. The change adds eleven section headings to Layer 1, one at each existing target 1.1–1.11, and changes the scope bullet's "(Layer 1)" to "(1.11)". Each heading names the mathematics of the text below it, and no statement, `*Needs:*` line, Check or Lean declaration changes. I checked the sampled locators of 1.1–1.11 in Evertse's notes and Henk's paper, ran the dependency check and elaborated `Suggested.lean`, and found nothing that blocks. There are three small corrections and one format note, none blocking. The three corrections concern untouched text: the pinned Tau Ceti already proves Layer 1 and the headline lower half, but the README and `Suggested.lean` do not record it. One licence fact is left for a human.

## C01 — Untouched text: README, Layer 1 (1.1–1.11) and 2.1.4: the items the pinned Tau Ceti proves do not name the declarations that prove them

Someone who picks up one of the new sections can't tell that the library already proves it, and the README is the record that the roadmap's coverage is read from. At the pinned Tau Ceti, `TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean` and `TauCeti/MeasureTheory/Group/GeometryOfNumbers/SuccessiveMinima.lean` prove each Layer 1 item at the README's generality or more:

- 1.1: `MeasureTheory.successiveMin`, `MeasureTheory.coe_successiveMin`.
- 1.1a: `ZLattice.successiveMinNat`, `ZLattice.successiveMinNat_of_lt`, `ZLattice.successiveMinNat_of_le`, `ZLattice.successiveMinNat_eq`.
- 1.1b: the proposal's lemmas under the same names in `MeasureTheory`.
- 1.2: `ZLattice.finite_setOf_gauge_le`.
- 1.3: `ZLattice.successiveMin_isLeast_gauge`.
- 1.4: `ZLattice.successiveMin_le_iff_finrank`.
- 1.5: `ZLattice.exists_basis_gauge_eq_successiveMin`.
- 1.6: `ZLattice.successiveMin_antitone_body`.
- 1.7: `ZLattice.successiveMin_antitone_lattice`.
- 1.8: `ZLattice.successiveMin_smul`, which also allows `c = 0`.
- 1.9: `ZLattice.successiveMin_map` and `ZLattice.successiveMin_comap`.
- 1.10: `ZLattice.successiveMin_zero_le_iff`.
- 1.11: `ZLattice.exists_basis_mem_flag_of_gauge_lt_successiveMin`.

Beyond Layer 1:

- 2.1.4: `ZLattice.two_pow_div_factorial_mul_covolume_le_prod_successiveMin_mul_measureReal`, in `TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`, with exactly the README's hypotheses.
- 0.2.1: `ZLattice.exists_basis_span_image_eq_flag`.
- 2.1.5 and 2.1.6: `ZLattice.successiveMin_box` and `ZLattice.successiveMin_crosspolytope`.
- 2.2.2: `Matrix.exists_ne_zero_int_abs_sum_mul_le`.
- 3.4: `ZLattice.successiveMin_pow_mul_measureReal_le_two_pow_mul_covolume`.

These items are this roadmap's own, so this is no duplication. Each statement stays, followed by a line ``*In Tau Ceti:* `…`.`` naming the declaration.

## C02 — Untouched text: `Suggested.lean`, lines 31–144 and 162–320: the headline and the Layer 1 statements are restated with `sorry` although the pinned Tau Ceti proves them, several under the same fully qualified names

As written, the file's acceptance test asks for nothing that is still open. It also declares `MeasureTheory.successiveMin`, `MeasureTheory.coe_successiveMin`, the proposal's lemmas from `MeasureTheory.successiveMin_of_finrank_le` to `MeasureTheory.exists_directional_basis`, and `Convex.smul_mono_of_zero_mem`. Tau Ceti declares exactly these names at the pin: the first block in `TauCeti/MeasureTheory/Group/GeometryOfNumbers/SuccessiveMinima.lean` (namespace `MeasureTheory`), the comparison in `TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`, and the last in `TauCeti/Analysis/Convex/Star.lean`. The file therefore could not be imported beside the library. `minkowski_second_lower` is proved there too (C01). The smallest repair would be to import those Tau Ceti modules and replace each restatement with a `#check` of the declaration that proves it, the module docstring saying that the headline is proved. Alternatively, keep the Mathlib-only header and record this in the docstring instead of the `sorry`s. Either way the README keeps every statement.

## C03 — Untouched text: README 3.1, line 841: the `*Needs:*` line cites the multiplicative translation lemma for an additive group

`MeasureTheory.measure_preimage_mul_right` (`Mathlib/MeasureTheory/Group/Measure.lean`) needs a right-invariant measure on a multiplicative group. Translates in the additive group `E` use its additive form, `MeasureTheory.measure_preimage_add_right`, and an implementer following the line looks for the wrong lemma. Replace the name.

## N01 — Sections 1.2, 1.3, 1.4, 1.5 and 1.8 carry no source locator of their own

Their sources are given once, in the layer's opening paragraph (line 314: Evertse2023, §2.3, Lemma 2.8; Cassels, Ch. VIII, Lemma 1 for 1.5). A reader who takes one of the new sections alone sees none. A `(Source: …)` line in each, as 1.6, 1.7 and 1.9–1.11 have, would carry it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 `MeasureTheory.coe_successiveMin` | ℤ⊂ℝ, K=[−2,2], i=0; ℤ(1,0)⊂ℝ², unit square, i=1; ℤ+ℤ√2, [−1,1], i=0 | 1/2 = 1/2 (first r with 1∈[−2r,2r]); both threshold sets empty, 0 = 0; both sets (0,∞), 0 = 0 | holds, no hypotheses needed | none |
| 1.1a `successiveMinNat` | ℤ², K₂₃, i = 0, 1, 2 | 2, 3, 0; foundational at 2: rank ≤ 2, empty set, 0 | holds | none |
| 1.1b attainment, `successiveMin_mono` | 2ℤ with [−1,1] and (−1,1); ℤ(1,0)⊂ℝ², unit square | compact: [2,∞) ∋ 2; open: (2,∞), 2·(−1,1)∩2ℤ={0}; λ₀=1 > λ₁=0, excluded by j < finrank ℤ L = 1 | hypotheses load-bearing as stated | none |
| 1.2 `finite_gauge_sublevel` | ℤ², unit square, R=2; ℤ, [−1/10,1], R=2; R=−1 | 25 points (5×5); {0,1,2}, gauge(−1)=10; ∅ | holds | none |
| 1.3 `successiveMin_isLeast_gauge` | ℤ², K₂₃ and K₃₂; ≤ replaced by < | A₀=[2,∞), A₁=[3,∞) (e₀: 2; e₁, (1,1): 3); with <, (2,∞) has no least element; K₃₂ first span ℝe₁ | holds; < version false | none |
| 1.4 `successiveMin_le_iff_finrank` | ℤ, [−1,1], r = 0, 1/2, 1 | λ₀=1 ≤ r: F, F, T; dim span(ℤ∩[−r,r]) ≥ 1: 0, 0, 1 → F, F, T | sides agree | none |
| 1.5 `exists_successiveMin_witnesses` | ℤ, [−1/10,1]; ℤ², unit-square diagonals | λ₀=1 by b₀=1, gauge(−1)=10, strict sublevel {0}; diagonals gauges 1, 1, det −2 | holds; a real basis, not an integral one | none |
| 1.6 `successiveMin_antitone_body` | ℤ, [−1,1] ⊆ [−2,2]; K=K′ | 1/2 ≤ 1; equality | holds | none |
| 1.7 `successiveMin_monotone_lattice` | 2ℤ ≤ ℤ, [−1,1] | λ(ℤ)=1 ≤ λ(2ℤ)=2 | holds | none |
| 1.8 `successiveMin_smul_body` | ℤ, [−1,1], c = 3 and 1/2 | λ([−3,3])=1/3 = 1/3; λ([−1/2,1/2])=2 = 1/(1/2) | holds | none |
| 1.9 `successiveMin_linearEquiv` | e=2·id on ℝ; shear (x,y)↦(x+y,y) on ℤ², unit square | λ(2ℤ,[−2,2])=1=λ(ℤ,[−1,1]); lattice alone: 2 ≠ 1; shear: (1,1) both sides | holds; both must be transported | none |
| 1.10 `successiveMin_first_le_iff` | ℤ, [−1,1], r = 1, 1/2; d = 0 | T/T (±1); F/F; d=0 excluded by d>0 | holds | none |
| 1.11 `exists_integral_minimum_flag` | ℤ², K₂₃; bases (e₀,e₁) and ((1,1),(0,1)) | gauge < 3: {0, ±e₀}; ℝe₀ ⊆ flag₁ for (e₀,e₁); ℝ(1,1) ∌ e₀ | holds; wrong basis excluded | none |
| 2.1.4 `minkowski_second_lower` (headline) | ℤ², diamond and square; 2ℤ, [−3,3]; d=0, μ=c·δ₀ | 2 = 1·2; 2 < 4; (2/1)·2 = 4 = (2/3)·6; c = c | holds; Tau Ceti hypotheses identical | C01, C02 |
| 0.1.2 (sample, unchanged) | i in ℂ; (1,0),(1,1) in ℝ² | Gram 1 (conjugated), bilinear −1; det [[1,1],[1,2]] = 1 ≤ 2 | holds | none |
| 0.2.1 (sample, unchanged) | w = ((2,0),(0,1)) in ℤ² | b₀ = ±(1,0); flags ℝe₀ and ℝ² agree | holds | none |
| 2.2.2 (sample, unchanged) | n=1, A=(2) and (−2), a=2 | z=±1: 2 ≤ 2; strict: z=0 only; same threshold at det −2 | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.11 | HeightsAndUnits 2.1 | yes, "2.1 A basis from the minima" in the completed roadmap | yes: the integral basis with gauge bounds, `ZLattice.exists_basis_mem_smul_successiveMin` | cited only as the contrasting bounded form |

- Merge base against head: 4 layers in both, no layer, item or id removed or retitled; 11 headings added, ids 1.1–1.11 unchanged; the scope citation "(1.11)" resolves to the new heading at line 614.
- Source locators checked: 9 of the locators in 1.1–1.11, against Evertse2023 (definition, Lemma 2.8 at Evertse2023 lines 403–431, printed pp.23–24; remark after Theorem 2.9 at lines 444–455, printed pp.24–25) and Henk2002 (p.2 at lines 49–54; (2.1)–(2.3) at lines 140–174, pp.3–4). M1 and M2 were confirmed in the text.
- Library declarations opened at the pins: in Tau Ceti, `TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean` lines 112–635 (20 declarations), `TauCeti/MeasureTheory/Group/GeometryOfNumbers/SuccessiveMinima.lean` lines 103–357, `MinkowskiSecond.lean` lines 696 and 795, `BoxMinima.lean` lines 127 and 138, `LinearForms.lean` line 50, `AdaptedBasis.lean` line 213. In Mathlib, the ten flagged names (for example `Mathlib/Analysis/Convex/Measure.lean:38` and `Mathlib/MeasureTheory/Group/Measure.lean:249`).
- Cross-roadmap citations: every citation of this roadmap on main (FaltingsFinitenessAndIsogenyTheoremsPartII §§0.1, 1.5, 1.11; GeometryOfNumbersAndQuadraticArithmetic 0.1, 1.1, 1.4, 1.10; SubspaceTheorem §0.1; AdelicHeightsAndSuccessiveMinima §2.1; Layer 1 citations) resolves at this head. No open pull request drops an id cited here. The other open revision of this folder leaves the README identical to main, and the two heads merge cleanly.
- Overlap check: read AdelicHeightsAndSuccessiveMinima, HeightsAndUnits and GeometryOfNumbersAndQuadraticArithmetic on main. Nothing shared: GeometryOfNumbersAndQuadraticArithmetic consumes 0.1, 1.1, 1.4 and 1.10; HeightsAndUnits owns its 2.1, which 1.11 cites; AdelicHeightsAndSuccessiveMinima cites the real minima and 2.1. The change adds no object.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folders the pull request owns.
- Elaboration: `lake env lean` of `Suggested.lean` exits 0 with 44 warnings, all `declaration uses sorry`. I compared the elaborated types of all 50 declarations with the README. The twelve binders that looked dropped (`hK`, `ha`, `ham`) are present in each type as unnamed hypotheses brought in by `include`.
- Downstream-use check and one-tactic probe not run: this is a review of a change, and `Suggested.lean` is unchanged. C02 covers the file's restatements.

Source independence: 12 changed passages (11 headings and the scope line) compared with 2 sources (Evertse2023 §2.3, Henk2002 §§1–2): none shared; changed passages only. Largest share is Evertse2023, 17 of 35 source-key mentions. Contents not compared: the change adds, removes and reorders no layer.

Research link: Layers 1–2 are Minkowski's second theorem (1910) with its sharpness, as proved in Evertse2023 §2.3 and Henk2002. Henk uses the integral flag of 1.11 to bound lattice points. Per the README, 0.1's Gram–Hadamard bound is the input of Couveignes2020's enumeration of number fields. Rests on the README and the two texts read.

## Not verifiable

- Cassels 1959, Ch. VIII, Lemmas 1–2, p.204 (cited for 1.5 and 1.11): a Springer book with no legal open copy, so I did not search further. The same statements were checked in Evertse2023, Lemma 2.8, and Henk2002 (2.1)–(2.3).
- The line range of the successive-minima proposal (revision `8423d1c`) cited in 1.1 and 1.1b: I read the file through a page summary. Names and binders matched the README, but line numbers matched only to within a few lines.
- Couveignes2020 (0.1) and Evertse2023 §2.2 (2.2): outside the changed text; not opened.

Automatic checks set aside as false positives: ten Mathlib declarations named in backticks in the scope list and in the `*Needs:*` lines of 2.1–3.2 were read as this roadmap's own, because `Suggested.lean` declares names in the same `MeasureTheory` and `Convex` namespaces. They are Blichfeldt's theorem, both forms of Minkowski's first theorem, five measure-null and union lemmas, `Convex.addHaar_frontier`, `MeasureTheory.measure_preimage_mul_right` and `MeasureTheory.volume_sum_rpow_le`, and each exists at the pinned Mathlib.

## Source issues

- **Misprint** in Evertse2023 at Lemma 2.10, printed p.26: the source says the coefficient index runs over 1 to n; it should be 1 to r, matching the two sums over the r given vectors; affects nothing.
- **Misprint** in Evertse2023 at the remark after Theorem 2.9, printed pp.24–25: the source says φ is any linear transformation of ℝⁿ; it should be invertible, since otherwise φ(L) is no lattice and the determinant does not cancel; affects nothing.

## For the human reviewers

- `TauCetiRoadmap/SuccessiveMinima/Suggested.lean` lines 31–144 take, by design (README Conventions), the names, binders and statements of the successive-minima proposal at `khwilson/mathlib4` revision `8423d1c` (a Mathlib fork, Apache-2.0). This change does not touch them.
