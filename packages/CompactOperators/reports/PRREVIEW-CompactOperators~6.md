# Review of CompactOperators (pull request #8480 at 872a870)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `9f030c7`. Accepted: the one change is a supplier addition, §1.8 at the end of Layer 1, which bounds an ultrametric determinant by row weights `a` and column weights `b`. Its statement, route, two Checks and comparison with the Tau Ceti row and column bounds are correct, a Lean proof against the pinned Mathlib confirms the statement, and no other roadmap or library states it. There is one format note and no small corrections; for the humans, only the provenance and Coleman points already recorded for this roadmap remain.

## N01 — The Downstream consumers section does not name the roadmap that uses §1.8

ActivationOfProjectedProductsPartIII cites §1.8 in its §1.3(b) for the bound `Σq ≤ Σp`. The section `## Downstream consumers` (line 1123 onwards) still lists only LocallyAnalyticDistributions, AdicSpacesPartIII, PadicDifferentialEquationsAndRigidCohomology, ModularSymbolsPadicLFunctions and the geometric roadmaps. A reader of this roadmap therefore cannot see why §1.8 is there. One list item would fix it, for example "ActivationOfProjectedProductsPartIII uses §1.8 in its §1.3."

## Previous findings

The previous review of this roadmap (of another pull request, at 1214d63) was an acceptance with no finding, small correction or format note. Nothing is carried over.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.8, `‖det M‖ ≤ ∏ a i·b i` | `ι` empty; `ι` a singleton; `R = ℚ_p × ℚ_p` with max norm, `M = diag((1,0),(0,1))`, `a = b = 1`; sign of `a, b` | empty: `‖1‖ = 1 = 1`; singleton: `‖m‖ ≤ a·b`; product ring: `det = (0,0)`, `0 ≤ 1`; a Lean proof against the pinned Mathlib closes, even without `a, b ≥ 0` (the hypothesis forces `a i·b j ≥ 0`) | true; nonnegativity harmless | none |
| §1.8 route (Leibniz, sign, ultrametric) | term `sign π·∏ M(π i) i`, `π` a transposition | `‖−x‖ = ‖x‖`; `∏ a(π i) b i = ∏ a i·∏ b i` by reindexing along `π`; sum ≤ max term, via Mathlib `IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg` and `Finset.norm_prod_le` | as stated | none |
| §1.8: `b ≡ 1`, `a ≡ 1` are §1.1's row and column bounds; Tau Ceti names | Tau Ceti `LinearAlgebra/Matrix/AbsoluteValue.lean` | `abv_det_le_prod_of_le`: `abv (A i j) ≤ b i` gives `≤ ∏ b i` (rows); primed: `≤ b j` (columns); primed proved by Leibniz plus `IsNonarchimedean.finset_image_add_of_nonempty`, unprimed by transposition | order and route correct | none |
| §1.8 two-sided specialisation | `σ = 1/p`, `S = {0,1}`, `w = (0,2)`, `w' = (0,1)`; `w = (0)`, `w' = (1)` | first: entry bounds `1, 1, σ², σ`, product of diagonal `a i b i` is `1·σ = σ`; `N = [[1,1],[p²,p]]` has `‖det‖ = ‖p − p²‖ = 1/p = σ`, attained; second: `δ = −1`, bound `1/σ ≥ 1 ≥ ‖N₀₀‖` | true, also with negative `δ` | none |
| §1.8 Check 1, `M = [[1,1],[p,2p]]` | `p = 2`, `p = 3` | `p = 2`: `‖4‖ = 1/4 ≤ 1/2`, `det = 2`, `‖2‖ = 1/2 = 1·1·(1/2)·1`; `p = 3`: `‖6‖ = 1/3 ≤ 1/3`, `det = 3`, norm `1/3` | true; bound attained | none |
| §1.8 Check 2, over `ℝ` | `M = [[1,1],[−1,1]]` | `det = 1 − (−1) = 2` (checked in Lean); `∏ a i b i = 1` | true; shows the ultrametric hypothesis is needed | none |
| §4.4 two-sided Check (affected by §1.8's claim to be its finite form) | `aᵢⱼ = p^max(2i − j, 0)`, `S = {0,1,2}` | `w = 2i`, `w' = j`, `δᵢ = i`; §1.8 gives `‖minor_S‖ ≤ p^(−(0+1+2)) = p^(−3)`; the `S = {0}` minor `‖1‖ = 1 = p⁰` | consistent | none |
| Consumer use, ActivationOfProjectedProductsPartIII §1.3(b) | `a_i = exp p_i`, `b_j = exp(−q_j)` | `|C_ij| ≤ exp(p_i − q_j) = a_i b_j`, so `|det C| ≤ exp(Σp − Σq)`; with `|det C| = 1` this gives `Σq ≤ Σp` | §1.8 states what is used | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| ActivationOfProjectedProductsPartIII §1.3(b) | CompactOperators §1.8 | yes, at this head | yes | §1.8 itself cites no other roadmap; its *Needs:* is Mathlib `Matrix.det_apply` only |

- Downstream use: ActivationOfProjectedProductsPartIII §1.3(b), `Σq ≤ Σp`, 4 clauses: a field with a nonarchimedean absolute value as an ultrametric normed commutative ring with `‖1‖ = 1` → Mathlib `WithAbs.normedField`, `WithAbs.norm_eq_apply_ofAbs`, `IsUltrametricDist.isUltrametricDist_of_isNonarchimedean_norm`; the weighted entry bound → hypothesis of §1.8; `|det C| ≤ exp(Σp − Σq)` → §1.8; `|det C| = 1` → Tau Ceti `Matrix.abv_det_eq_one_of_mul_eq_one`.
- Source locators checked this round: 2. These are Serre1962 §5, Proposition 7 and the proof of 7(b), pp. 75–76 (lines 273–294: principal minors bounded by products of row maxima, which is §1.8 with `b ≡ 1`), and Kedlaya2007 §3, Theorem 16, p. 5 (lines 191–196, the sampled §4.4). §1.8 itself carries no locator, and its derivation is given in its route.
- Library declarations opened at the pins: Tau Ceti `Matrix.abv_det_le_prod_of_le`, `Matrix.abv_det_le_prod_of_le'` and `Matrix.abv_det_eq_one_of_mul_eq_one` (`LinearAlgebra/Matrix/AbsoluteValue.lean`); Mathlib `Matrix.det_le` (`LinearAlgebra/Matrix/AbsoluteValue.lean`, the factorial bound, not this one), `Finset.norm_prod_le` and `IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg`. No weighted form `‖M i j‖ ≤ a i·b j` exists in Mathlib or Tau Ceti.
- Duplication: §1.8 is stated in no other roadmap on main or at an open head. ArithmeticTensorPrices and LocallyAnalyticDistributions use only the row or column forms, cited from Tau Ceti and from §1.1. The README at the merge base has every layer and item of the head; numbering is untouched, and `1.8` occurs nowhere in the merge-base README.
- Automatic checks: the worker's list has no failure. Running the gate myself, every check passed except `outside-folder`, which flagged the three files of ActivationOfProjectedProductsPartIII; this brief names that folder as the pull request's own. Dependency check: `depcheck: 118 roadmaps, 527 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9f030c76cf5e`. Nothing outside the named folders changes.
- Elaboration: `Suggested.lean` is unchanged and elaborates with 22 `sorry` warnings and nothing else. §1.8 adds no declaration, which is consistent with the file stating only headline theorems.
- Overlap check: read PadicFunctionalAnalysis (main and #7833 head), RestrictedPowerSeries, PadicDifferentialEquationsAndRigidCohomology, PadicFamilies and AutomorphicGaloisRepresentations (open), and LocallyAnalyticDistributions and NewtonPolygons (main). None states a weighted determinant bound; §1.8 is owned here alone. The doubled id PadicFunctionalAnalysis §1.5 concerns another folder of this pull request.
- Filed text: none found.

Source independence: changed passages only; 4 passages compared (the statement and route of §1.8, its specialisation paragraph, and its two Checks) with 2 sources (Serre1962 §5, pp. 75–76; Kedlaya2007 §3, p. 5), none shared; largest share Serre1962, 20 of 41 source mentions; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 1–3 are Serre's (1962) Fredholm–Riesz theory, extended by Coleman (1997) to Banach algebras of coefficients for families of modular forms; Johansson–Newton (arXiv v4, §§2.1–2.2) use it for extended eigenvarieties. §1.8 is the finite minor estimate behind the two-sided bounds of §4.4. Rests on the README summary and JohanssonNewton's abstract and §2.

Scope: mainstream mathematics — Serre, Publ. Math. IHÉS 12 (1962), venue read on the Numdam copy; Coleman, Invent. Math. 127 (1997), from its DOI, not read; Johansson–Newton, arXiv v4 of a published article. §1.8 rescales the row bound of Serre §5 (proof of Prop. 7(b)) and makes precise what §1.1 already asks.

## Filed text

Filed text: none found.

## Not verifiable

- Coleman 1997 (Invent. Math. 127), Appendix A3–A4: recorded as uncertified (paywalled) and not read. The change does not cite it.

## Source issues

- **Misprint** in Kedlaya2007 at §3, the sentence before Theorem 16, p. 5: the source calls the theorem the archimedean analogue of Weyl's inequality; it should say nonarchimedean, the section being over a nonarchimedean field; affects nothing.

## For the human reviewers

- Licence: the Provenance section (README line 1165) names W. Coram's PhD repository, whose `06_TwoSidedBound` file covers the subject of §1.8. §1.8 was not compared with that repository.
- Not tested: Coleman 1997 is paywalled and recorded as uncertified; the change does not rely on it.
