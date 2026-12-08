# Review of TightBindingAlphaModelDimensionlessConstants (pull request #3912 at 7e61375)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the heading of 6.3, its docstring and the description say that for odd `N` the gap of the staggered chain "is exactly `2 |m|`", while the spectrum has no eigenvalue at `-m` and the spectrum-free interval around zero is strictly wider (at `N = 3`, `t = m = 1` it is `(-√3, 1)`); the Lean statement itself is true and only the wording has to change. Every other statement was recomputed and holds, and the previous review's remarks are all repaired. There are four small corrections and one format note, none blocking, and the scope questions for the human reviewers stand.

## R01 (P2) — For odd `N` the spectral gap of `staggeredPathHamiltonian t m N` is not `2 |m|`: only one of `±m` is an eigenvalue

The heading of 6.3 (line 116) reads "The gap is exactly `2 |m|` for odd `N`", the docstring of `exists_staggeredPathHamiltonian_mulVec_abs_eq` says "the bound is attained, so the gap is `2 |m|`", and the description repeats "for odd `N` the gap is exactly `2 |m|`". A reader takes this as the distance between the negative and the positive spectrum, and an implementer may try to prove that `-m` is an eigenvalue too. It is not. By 6.1, `H² = m² + t² A²`, so the eigenvalues are `±√(m² + t² λ²)` over the positive eigenvalues `λ` of `openChainAdj N`, together with one eigenvalue on the kernel of `A`; for odd `N` that kernel is the line of `pathSinVec N ((N + 1) / 2)`, on which `pathSublattice N` is `+1`, so the eigenvalue is `m` and never `-m` when `t ≠ 0`, `m ≠ 0`.

Computed at `N = 3`, `t = m = 1`: the characteristic polynomial vanishes at `-√3, 1, √3` and equals `-4` at `-1`; the spectrum-free interval around `0` is `(-√3, 1)`, of width `1 + √3 ≈ 2.732`, not `2`. At `N = 5`: spectrum `{-2, -√2, 1, √2, 2}`, width `1 + √2`. In general the width is `|m| + √(m² + 4 t² sin²(π/(N + 1)))`, since the least positive eigenvalue of the path is `2 sin(π/(N + 1))`. What 6.3 proves, and what the Lean statement says, is that the bound `|m| ≤ |E|` of 6.2 is attained.

Smallest change: head 6.3 "The bound `|m| ≤ |E|` is attained for odd `N`", end the docstring "for odd `N` the bound is attained (by the eigenvalue `m`; `-m` is not an eigenvalue when `t ≠ 0`)", and write the same in the description. If the two-sided statement is wanted, state the width above instead.

## C01 — The summary and the first scope bullet describe five layers; the README has six

The summary (line 3) says "five connected layers" and lists (1)–(5); Layer 6 (staggered mass) is in neither the summary nor the ownership bullet (line 123), which also omits Layer 5's `chainSpectralGap`, `massConstantSq`, `latticeUnifiedGap` and `mandelstamTammRatio`. A reader of the overview does not learn that the roadmap owns the staggered chain. Add a clause (6) to the summary ("the staggered-mass chain `m S − t A(P_N)`, whose eigenvalues satisfy `|m| ≤ |E|`, with equality attained for odd `N`") and the Layer 5 and 6 objects to the ownership bullet.

## C02 — Ten Layer 5 statements follow in one step from Layer 3 and ask an implementer for nothing

With the Layer 3 targets available, each of these closed with one tactic on a copy of the file: `massConstantSq_two`, `massConstantSq_three` (`simp` with the 3.1 values), `massConstantSq_four_eq` (rewrite and `ring`), `massConstantSq_pos` (`sub_pos` on 3.2), `massConstantSq_eq_zero_iff` (`sub_eq_zero` then 3.1), `latticeUnifiedGap_pos` (`lt_min` of 5.1 and 5.2), `mandelstamTammRatio_two`, `mandelstamTammRatio_three` (`simp`), `mandelstamTammRatio_lt_one` (`div_lt_one`), `one_sub_mandelstamTammRatio` (`field_simp`). They restate 3.1–3.2 through `x − 1` and `1 / x`. The Layer 1–3 statements of this kind are marked "(sanity check of the definitions)" in their docstrings; mark these the same way, or keep `latticeUnifiedGap_four_four` and `chainSpectralGap_*` as the Layer 5 targets and leave the rest in the README.

## C03 — The `*Needs:*` line of Layer 6 names three declarations that the pinned Tau Ceti does not have

Line 106 lists `TauCeti.pathSinVec`, `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec` and `TauCeti.pathSinVec_ne_zero`. None exists at the pinned Tau Ceti (its `Combinatorics/SimpleGraph/` has `PathGraph.lean` and no spectrum file); they are in `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean` on Tau Ceti's main branch, where `pathSinVec_ne_zero` needs `1 ≤ j ≤ n`. What 6.3 uses is this roadmap's own 1.2 at `j = (N + 1) / 2` and that the vector is `1` at the vertex `0`. Write "*Needs:* 1.2 (at `j = (N + 1) / 2`), 6.1, …", and keep the library names for the scope bullet that already gives their file.

## C04 — `massConstantSq` of 5.2 is the `CM` that `TightBindingAlphaModel` 1.1 defines

At its open head, `TightBindingAlphaModel` 1.1 defines `CM d := CoherenceConstantSq d − 1` and proves `CM 2 = 0`, `CM 3 = 0`, `0 < CM d` for `d ≥ 4`: the object and the three statements of 5.2 here. This roadmap is the supplier, so it is the owner; the consumers line (line 132) would say so: "*Consumers:* `TightBindingAlphaModel` 1.1 (its `CM` is `massConstantSq` of 5.2)", so that the consumer cites 5.2 instead of defining it again.

## N01 — `Matrix.dotProduct_self_eq_zero` is `dotProduct_self_eq_zero`

In the `*Needs:*` line of Layer 6: at the pin the declaration is in the root namespace (`Mathlib/LinearAlgebra/Matrix/DotProduct.lean`); the `Matrix.` name does not resolve.

## Questions for the author

- 6.3 cites Kogut–Susskind 1975 by its page range only. Which section or equation is meant, and does it treat the open chain with an odd number of sites, or the bulk dispersion `±√(m² + …)` (for which the gap is `2 |m|`)? The article is behind the publisher's paywall and I could not read it.

## Previous findings

The previous report (at d342816) had no finding. Its other remarks at this head:

- C01 — repaired: "for the maximal-current state `ψ_x = iˣ (modeOneState d)_x` and hopping `t ≠ 0`, the prefactor equals `Var_ψ H / (t * cos θ) ^ 2` and `Var_ψ X = Var_mode1 X`".
- C02 — repaired: the source line of 3.2 now names `uncertaintyRatio_lt_sqrt_pi_sq_div_three_sub_two` and `one_lt_uncertaintyRatio` and says "The step `d = 3 → 4` is by the values of 3.1."
- N01 — repaired: "(`TauCeti.pathSinVec` and `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec` in Tau Ceti's `PathGraph/AdjSpectrum.lean`)".
- N02 — repaired: `Matrix.IsHermitian.eigenvectorBasis`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 three `IsHermitian` statements | read the proofs in the file | proved from `SimpleGraph.isHermitian_adjMatrix`, `IsHermitian.smul`, `isHermitian_diagonal`; elaborate | true | none |
| 1.2 `openHamiltonian_mulVec_pathSinVec` | `(N, j) = (1,1), (4,1), (4,0), (4,7), (5,5), (4,5)`, `t = 0.7` | residual `≤ 7e-16` in all six, including `j = 0` and `j > N` | true for all `N, j` | none |
| 1.3 `2 cos(π/5) = φ` | exact | `1.6180339887` both; Mathlib `cos (π/5) = (1 + √5)/4`; closes by `simp`, `ring` | true (marked sanity check) | none |
| 2.1 `tauStep_cancels_lattice_spacing` | `(t,a,N) = (0,2,3), (1.3,2,1), (1.3,2,0), (−1.3,2,4)` | `0 = 0`; `0 = 0` (cos = 0); `−0.384615` both; `0.475411` both | true, junk cases included | none |
| 2.2 `tauStep_pos` | `N ≥ 2`, `t ≠ 0`; `N = 1`, `N = 0` | `cos(π/(N+1)) ≥ 1/2`; at `N = 1` value `0`, at `N = 0` negative | true; `2 ≤ N` needed | none |
| 2.3 `maxCurrent_four_eq` | `t, a` arbitrary | `2·|at|·0.8090170 = 1.6180340·|at|` | true | none |
| 2.4 step-time convention | `t = 0`; `N = 1`; `(1.3, 0)`; `(−1.3, 4)`, `ħ = 1.1` | `0 = 0`; `0 = 0`; `−1.43` both; `1.156894` both | true with junk division | none |
| 3.1 values, iff | `d = 0..6` | `2, 0, 1, 1, 1.0170290, 1.0370370, 1.0562226`; `(99 − 42√5)/5 = 1.0170290` | true; `2 ≤ d` needed (`d = 0, 1` junk as README says) | none |
| 3.2 monotone, bounds | `d = 3..20000` | strictly increasing throughout; `1 < C² < 1.2898681` for `4 ≤ d ≤ 20001`; `C²(10000) = 1.2896103` | true | none |
| 3.3 limit, `deltaInf_pos` | `d = 100, 10000` | `1.265142, 1.289610 → π²/3 − 2 = 1.289868`; `√ = 1.135724 > 1` | true | none |
| 4.1 `connected_bounds` | `T = diag(3,1,1/2)`, `i0` at 3, `λ₁ = 1`, `x = (1,1,1)`, `k = 2`; `k = 0`; `n = 1` | `10.25 − 9 = 1.25 ∈ [0, 2]`; `k = 0`: equality; `n = 1`: `0 ≤ 0 ≤ 0` | true | none |
| 4.2 `connected_le_exp` | same | `1.25/9 = 0.1389 ≤ e^{−2 log 3}·3 = 0.3333` | true | none |
| 5.1 `chainSpectralGap` | `N = 0..5, 50`; `2 ≤ N < 5000` | `−4, 2, 2, 1.414214, 1, 0.732051, 0.011366`; positive on the range | true; `= 1` at `N = 4` | none |
| 5.2 `massConstantSq` | `d = 2, 3, 4` | `0, 0, 0.0170290 = (94 − 42√5)/5` | true | C02 |
| 5.3 `latticeUnifiedGap` | `(4,4)`; `N ≥ 2, d ≥ 4` | `min(1, 0.0170290) = 0.0170290 > 0` | true | C02 |
| 5.4 `mandelstamTammRatio` | `d = 2, 3, 4, 5`; `d = 1` | `1, 1, 0.983256, 0.964286`; `1 − r(4) = 0.0167439 =` mass/`C²`; at `d = 1`, `C² = 0`: `1 ≠ 0`, so `hC` is needed | true | C02 |
| 6.1 anticommutation | entrywise | `(SA)_{xy} = (−1)^x A_{xy}`, `(AS)_{xy} = (−1)^y A_{xy}`, `x, y` adjacent ⇒ opposite signs | true for every `N` | none |
| 6.2 norm identity | `N = 1, 2, 3, 6, 7`, `t = 1.3`, `m = −0.7`, random `v` | both sides `0.489487, 0.604869, 1.786511, 2.830561, 6.692904` | true | none |
| 6.2 `|m| ≤ |E|` | `N = 3, 4, 5`, `t = m = 1` | spectra `{−√3, 1, √3}`, `{±1.176, ±1.902}`, `{−2, −√2, 1, √2, 2}` | true | none |
| 6.3 attainment | `N = 1, 3, 5, 7` | `H v = m v` residual `≤ 8e-16`; `χ(m) = 0`; `χ(−m) = 2, −4, 6, −8 ≠ 0` | Lean statement true; "gap is exactly `2|m|`" false | R01 |

Downstream use: `TightBindingAlphaModel` 1.1 (`C²(2) = C²(3) = 1`, `C²(d) > 1` for `d ≥ 4`; from the consumers line), 3 clauses: the closed form → Conventions and `coherenceConstantSq`; values at 2, 3 → 3.1; `d ≥ 4` → 3.2 `one_lt_coherenceConstantSq_lt`.
Downstream use: positivity of the unified gap (summary, 5.3), 3 clauses: `2 ≤ N` → 5.1; `4 ≤ d` → 5.2 via 3.2; `min` → Mathlib `lt_min`.
Downstream use: the staggered gap bound (6.2), 3 clauses: anticommutation → 6.1; eigenvector with `v ≠ 0` → hypothesis; `v ⬝ᵥ v = 0 ↔ v = 0` → Mathlib `dotProduct_self_eq_zero`.

- Source locators checked against the text: 12 (Brouwer–Haemers §1.4.4 on printed p. 9 of the authors' 2011 text; 10 physlib declarations in 5 files, among them `mandelstamTammRatio_maxCurrentState`, `mandelstam_tamm`, `cramer_rao`, with their hypotheses `t ≠ 0`, `2 ≤ N` or `4 ≤ N`).
- Library declarations opened at the pin: `Real.cos_pi_div_five`, `Real.cos_lt_cos_of_nonneg_of_le_pi` (`Trigonometric/Basic.lean`), `Real.continuous_sinc`, `Real.pi_gt_three`, `SimpleGraph.pathGraph_adj` (`Hasse.lean`), `SimpleGraph.transpose_adjMatrix`, `SimpleGraph.isHermitian_adjMatrix`, `dotProduct_self_eq_zero`, `Matrix.IsHermitian.spectral_theorem`.
- Cross-roadmap citations resolved: `GraphSpectra` 2.6 on main (path spectrum, derived from the sine vectors); `TightBindingAlphaModel` 1.1 at its open head.
- Dependency check: `depcheck: 49 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean`: 36 `sorry` warnings, nothing else; no `set_option`, no `variable` block, no sorried definition. The 62 elaborated types were compared with the README statements: none differs.
- One-tactic probe on a copy: 14 statements close in one step (the ten of C02; `two_mul_cos_pi_div_five_eq_goldenRatio`, `tauStep_cancels_lattice_spacing`, `maxCurrent_four_eq`, `deltaInf_pos`, already marked as sanity checks).
- Pull request text read against the head: six layers described, one supplier; the one sentence the head contradicts is in R01.

Overlap check: read TightBindingAlphaModel, GraphSpectra; the path spectrum is owned by GraphSpectra 2.6 and cited here; `coherenceConstantSq` and `massConstantSq` are owned here, and TightBindingAlphaModel 1.1 defines the latter again as `CM` (C04; the change belongs to the consumer); nothing else shared.

Source independence: 9 passages compared with 2 sources (physlib file headers and docstrings; Brouwer–Haemers §1.4.4), none shared beyond formulas; largest share physlib, 12 of 15 source locators; contents compared with physlib's `TightBindingChain/` files: independent (3.1–3.3 draw on three files in the opposite order of their imports; Layers 1, 2, 4, 6 have no counterpart file read). Kogut–Susskind not read.

Research link: Layer 6 is the staggered-mass term of Kogut–Susskind 1975 (README; text not read). Layer 1.2 is the path spectrum of Brouwer–Haemers 2012, §1.4.4 (read). For `C_N(d)` and Layer 5 no refereed source was found; the only prior statement read is the 2026 physlib formalisation.

## Not verifiable

- Kogut–Susskind, Phys. Rev. D 11 (1975): paywalled, not in the sources cache; the citation at 6.3 was not checked.
- Ownership against open pull requests: the overlap lists, `TightBindingAlphaModel` and a search of all open heads for the staggered chain were done; the other open roadmaps were not read in full.

Automatic checks set aside as false positives: the name `mandelstamTammRatio_maxCurrentState` in the source line of 5.4 was read as a declaration this roadmap claims; it is a declaration of physlib, cited as the source, and exists there.

## Source issues

- none

## For the human reviewers

- **Scope.** Layers 3 and 5 (`C_N(d)`, the "mass constant", the "unified lattice gap") cite no refereed source; the only prior statement found is `PhyslibAlpha/CondensedMatter/TightBindingChain/` in physlib (2026).
- **Scope.** The one named consumer, `TightBindingAlphaModel` (open), calls its framework new definitions with no external source. Layers 4 and 6 are cited by no roadmap, this one included.
- **Scope.** The Conventions (README line 11) attach a physical reading, "for a Yukawa coupling `y` … `m = y * v`", that no statement uses.
- **Licence.** `maxCurrent` and `mandelstamTammRatio` carry the names of physlib's `Current/SpeedLimit.lean` and `Current/MandelstamTamm.lean`, and `coherenceConstantSq d` equals its `uncertaintyRatioSqForm (d + 1)`; the file headers read state Apache 2.0.
- **Duplication ahead of the pin.** Tau Ceti's main branch has `TauCeti.pathSinVec`, `adjMatrix_pathGraph_mulVec_pathSinVec` and `largestEigenvalue_pathGraph_four` (README 1.2 up to `-t`, and 1.3); the pinned Tau Ceti does not.
- **Not tested.** Kogut–Susskind 1975 could not be read; the wording of Layer 6 was not compared with it.
