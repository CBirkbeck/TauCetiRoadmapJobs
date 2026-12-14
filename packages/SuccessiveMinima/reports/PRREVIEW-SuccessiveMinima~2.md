# Review of SuccessiveMinima (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `66d1f26`. The change adds eleven section headings to Layer 1, one at each existing target 1.1–1.11, and changes the scope bullet's "(Layer 1)" to "(1.11)"; no statement, `*Needs:*` line, Check or Lean declaration changes, and the folder is the same as at the head the previous review read. I checked the source locators of 1.1–1.11 in Evertse's notes and Henk's paper, recomputed the Checks of each section, resolved the citations other roadmaps make of Layer 1, ran the dependency check and elaborated `Suggested.lean`: nothing blocks. The previous review had no finding; its three small corrections, all on untouched text, and its format note still stand, none blocking. One licence fact is left for a human.

## C01 — Untouched text: README, Layer 1 (1.1–1.11) and 0.2.1, 2.1.4–2.1.6, 2.2.2, 3.4: the items the pinned Tau Ceti proves do not name the declarations that prove them

A reader who takes one of the new sections cannot tell that the library already proves it, and the README is the record the roadmap's coverage is read from. At the pinned Tau Ceti, `TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean` and `TauCeti/MeasureTheory/Group/GeometryOfNumbers/SuccessiveMinima.lean` hold:

- 1.1: `MeasureTheory.successiveMin`, `MeasureTheory.coe_successiveMin`; 1.1a: `ZLattice.successiveMinNat`, `ZLattice.successiveMinNat_of_lt`, `ZLattice.successiveMinNat_eq`; 1.1b: the proposal's lemmas under the same names in `MeasureTheory` (for example `MeasureTheory.exists_directional_basis`).
- 1.2: `ZLattice.finite_setOf_gauge_le`. 1.3: `ZLattice.successiveMin_isLeast_gauge`. 1.4: `ZLattice.successiveMin_le_iff_finrank`. 1.5: `ZLattice.exists_basis_gauge_eq_successiveMin`.
- 1.6: `ZLattice.successiveMin_antitone_body`. 1.7: `ZLattice.successiveMin_antitone_lattice`. 1.8: `ZLattice.successiveMin_smul` (it also allows `c = 0`). 1.9: `ZLattice.successiveMin_map`, `ZLattice.successiveMin_comap`. 1.10: `ZLattice.successiveMin_zero_le_iff`. 1.11: `ZLattice.exists_basis_mem_flag_of_gauge_lt_successiveMin`.
- 0.2.1: `ZLattice.exists_basis_span_image_eq_flag`. 2.1.4: `ZLattice.two_pow_div_factorial_mul_covolume_le_prod_successiveMin_mul_measureReal` (`TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`). 2.1.5 and 2.1.6: `ZLattice.successiveMin_box`, `ZLattice.successiveMin_crosspolytope`. 2.2.2: `Matrix.exists_ne_zero_int_abs_sum_mul_le`. 3.4: `ZLattice.successiveMin_pow_mul_measureReal_le_two_pow_mul_covolume`.

These items are the roadmap's own, so nothing is deleted: each statement stays, followed by a line ``*In Tau Ceti:* `…`.`` naming its declaration.

## C02 — Untouched text: `Suggested.lean`, lines 31–144 and 162–320: the headline and the Layer 1 statements are restated with `sorry` although the pinned Tau Ceti proves them, several under the same fully qualified names

The file's acceptance test asks for nothing still open, and it declares `MeasureTheory.successiveMin`, `MeasureTheory.coe_successiveMin`, the proposal's lemmas up to `MeasureTheory.exists_directional_basis`, and `Convex.smul_mono_of_zero_mem`, names Tau Ceti declares at the pin (the first block in `TauCeti/MeasureTheory/Group/GeometryOfNumbers/SuccessiveMinima.lean`, the comparison in `TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`, the last in `TauCeti/Analysis/Convex/Star.lean`), so the file could not be imported beside the library. The smallest repair would be to import those Tau Ceti modules and replace each restatement by a `#check` of the declaration that proves it, the module docstring saying that the headline lower half is proved; or to keep the Mathlib-only header and say so in the docstring. The README keeps every statement either way.

## C03 — Untouched text: README 3.1, line 841: the `*Needs:*` line names the multiplicative translation lemma for an additive group

`MeasureTheory.measure_preimage_mul_right` (`Mathlib/MeasureTheory/Group/Measure.lean`) is stated for a right-invariant measure on a multiplicative group; translates in the additive group `E` use its additive form `MeasureTheory.measure_preimage_add_right`. An implementer following the line looks for the wrong lemma. Replace the name.

## N01 — Sections 1.2, 1.3, 1.4, 1.5 and 1.8 carry no source locator of their own

Their sources stand once, in the layer's opening paragraph (line 314: Evertse2023, §2.3, Lemma 2.8; Cassels, Ch. VIII, Lemma 1 for 1.5). A reader who takes one of the new sections alone sees none; a `(Source: …)` line in each, as 1.6, 1.7 and 1.9–1.11 have, would carry it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 `MeasureTheory.coe_successiveMin` | ℤ⊂ℝ, K=[−2,2], i=0; 2ℤ, [−1,1]; ℤ(1,0)⊂ℝ², unit square, i=1 | 1/2 = 1/2; 2 = 2; both threshold sets empty, 0 = 0 | holds without lattice hypotheses | none |
| 1.1a `successiveMinNat` | ℤ², K₂₃, i = 0, 1, 2 | 2, 3, 0; foundational value at 2: rank never exceeds 2, sInf ∅ = 0 | holds | none |
| 1.1b attainment and `successiveMin_mono` | 2ℤ with [−1,1] and (−1,1); ℤ(1,0)⊂ℝ², unit square | [2,∞) ∋ 2; (2,∞), 2·(−1,1)∩2ℤ = {0}; λ₀ = 1 > λ₁ = 0, excluded by j < 1 | hypotheses load-bearing | none |
| 1.2 `finite_gauge_sublevel` | ℤ², [−1,1]², R=2; ℤ, [−1/10,1], R=2; R=−1; R=0 | 5×5 = 25 points; ℤ∩[−1/5,2] = {0,1,2}; ∅; {0} | holds | none |
| 1.3 `successiveMin_isLeast_gauge` | ℤ², K₂₃, K₃₂; ≤ replaced by < | gauges e₀: 2, e₁: 3, (1,1): 3; A₀=[2,∞), A₁=[3,∞); with <: (2,∞), no least element; K₃₂ first span ℝe₁ | holds; strict variant false | none |
| 1.4 `successiveMin_le_iff_finrank` | ℤ, [−1,1], r = 0, 1/2, 1 | λ₀=1 ≤ r: F, F, T; dim span(ℤ∩[−r,r]) ≥ 1: F, F, T | sides agree | none |
| 1.5 `exists_successiveMin_witnesses` | ℤ, [−1/10,1]; ℤ², unit square, (1,1),(1,−1) | b₀=1 has gauge 1, gauge(−1)=10, strict sublevel {0} = flag 0; diagonals: gauges 1, 1, det −2 | holds; a real basis only | none |
| 1.6 `successiveMin_antitone_body` | ℤ, [−1,1] ⊆ [−2,2] | λ([−2,2]) = 1/2 ≤ 1 = λ([−1,1]) | holds | none |
| 1.7 `successiveMin_monotone_lattice` | 2ℤ ≤ ℤ, [−1,1] | λ(ℤ) = 1 ≤ 2 = λ(2ℤ) | holds | none |
| 1.8 `successiveMin_smul_body` | ℤ, [−1,1], c = 3, 1/2 | λ([−3,3]) = 1/3 = 1/3; λ([−1/2,1/2]) = 2 = 1/(1/2) | holds | none |
| 1.9 `successiveMin_linearEquiv` | e = 2·id on ℝ; shear on ℤ², unit square | λ(2ℤ,[−2,2]) = 1 = λ(ℤ,[−1,1]); lattice alone moved: 2 ≠ 1; shear: (1,1) both sides | holds; both transported | none |
| 1.10 `successiveMin_first_le_iff` | ℤ, [−1,1], r = 1, 1/2; d = 0 | T/T (x = ±1); F/F; d = 0 excluded by d > 0 | holds | none |
| 1.11 `exists_integral_minimum_flag` | ℤ², K₂₃; bases (e₀,e₁), ((1,1),(0,1)) | gauge < 3: {0, ±e₀}; ℝe₀ = flag 1 of (e₀,e₁); ℝ(1,1) ∌ e₀ | holds; wrong basis excluded | none |
| scope bullet "(1.11)" | the heading it cites | "### 1.11 The integral minimum flag" exists at line 614 with that statement | resolves | none |
| 2.1.4 `minkowski_second_lower` (headline, unchanged) | ℤ, [−1,1]; 2ℤ, [−3,3] | (2/1)·1 = 2 = 1·2; (2/1)·2 = 4 = (2/3)·6 | holds; proved at the pin | C01, C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.11 | HeightsAndUnits 2.1 | yes, "2.1 A basis from the minima" (completed roadmap) | yes: the integral basis with gauge bounds for a symmetric body | cited only as the contrasting bounded form; untouched text |

- Previous review: no finding to repair; its C01–C03 (untouched text) and N01 are unrepaired and carried above; the folder is byte-identical to the head it read.
- Merge base against head: 4 layers in both; no layer, item or id removed or retitled; 11 headings added at the existing ids 1.1–1.11; no heading anchor renamed.
- Source locators checked: 8, in Evertse2023 (definition and Lemma 2.8 at Evertse2023 lines 403–431, printed pp.23–24; remark after Theorem 2.9 at lines 444–455, printed pp.24–25; Lemma 2.10 at lines 514–522, printed p.26) and Henk2002 (p.2 at Henk2002 lines 49–53; (2.1)–(2.3) at lines 140–174, pp.3–4). M1 and M2 confirmed in the text.
- Library declarations opened at the pins: 24 in Tau Ceti (`Algebra/Module/ZLattice/SuccessiveMinima.lean`, `MeasureTheory/Group/GeometryOfNumbers/SuccessiveMinima.lean`, `NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`, `BoxMinima.lean`, `LinearForms.lean`, `Algebra/Module/ZLattice/AdaptedBasis.lean`, `Analysis/Convex/Star.lean`, `Analysis/Convex/Gauge/Basic.lean`); in Mathlib `MeasureTheory.measure_preimage_mul_right`.
- Cross-roadmap citations of this roadmap resolved at this head: FaltingsFinitenessAndIsogenyTheoremsPartII (§0.1, §1.5), GeometryOfNumbersAndQuadraticArithmetic (Layer 1, 1.4), GeometricTopology and ExplicitNumberFields (Layer 1), SubspaceTheorem (§0), the §2 and §3 citations of three further roadmaps: all still resolve.
- Overlap check: read AdelicHeightsAndSuccessiveMinima, HeightsAndUnits, GeometryOfNumbersAndQuadraticArithmetic; nothing shared (the first and third consume this roadmap's minima; HeightsAndUnits owns its 2.1, which 1.11 cites). The other open pull request that touches this folder merges cleanly with this head; no id dropped on either side.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folders the pull request owns.
- Elaboration: `lake env lean` of `Suggested.lean` exits 0; 44 warnings, all `declaration uses sorry`. The file is unchanged by the pull request, so the one-tactic probe and the downstream-use check were not rerun; C02 covers its restatements. Pull request text: its entry "SuccessiveMinima: 1 → 11" matches the head.

Source independence: 12 passages compared with 2 sources (the eleven headings and the scope line against Evertse2023 §2.3 and Henk2002 §§1–2), none shared; changed passages only; largest share Evertse2023; contents not compared, since the change adds, removes and reorders no layer.

Research link: Layers 1–2 are the calculus of successive minima and Minkowski's second theorem (1910) with its sharpness, as in Evertse2023 §2.3 and Henk2002, where the flag of 1.11 enters Henk's lattice-point bounds; the README's Layer 0 Gram–Hadamard bound serves Couveignes2020. Rests on the README and the two texts read.

## Not verifiable

- Cassels 1959, Ch. VIII, Lemmas 1–2, p.204 (cited for 1.5 and 1.11): no legal open copy; the same statements were read in Evertse2023, Lemma 2.8, and Henk2002 (2.1)–(2.3).
- The line range of the successive-minima proposal's revision `8423d1c` cited in 1.1b: untouched text, not reopened.
- Couveignes2020 (0.1) and Evertse2023 §2.2 (2.2): outside the changed text, not opened.

Automatic checks set aside as false positives: ten Mathlib declarations named in backticks in the scope list and in `*Needs:*` lines of Layers 2 and 3 (Blichfeldt's theorem, both forms of Minkowski's first theorem, five measure-null and union lemmas, the frontier-measure lemma for convex sets, a translation lemma and an ℓ^p volume bound) were read as this roadmap's own declarations because `Suggested.lean` declares other names in the same `MeasureTheory` and `Convex` namespaces; they are library names.

## Source issues

- **Misprint** in Evertse2023 at Lemma 2.10, printed p.26: the source says the coefficient index runs from 1 to n; it should be 1 to r, matching the two sums over the r given vectors; affects nothing.
- **Misprint** in Evertse2023 at the remark after Theorem 2.9, printed pp.24–25: the source says φ is any linear transformation of ℝⁿ; it should be an invertible one, since otherwise φ(L) is no lattice and the determinants do not cancel; affects nothing.

## For the human reviewers

- Licence: `TauCetiRoadmap/SuccessiveMinima/Suggested.lean` lines 31–144 take, by design (README Conventions), the names, binders and statements of the successive-minima proposal at `khwilson/mathlib4` revision `8423d1c`, a fork of Mathlib. This change does not touch them.
