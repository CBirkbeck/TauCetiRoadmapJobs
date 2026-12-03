# Review of PositiveOperatorsAndMuntzTheorems (pull request #3468 at f5ab08d)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 132 lines changed since 27e08fa. The new headline of 5.2 (Gram determinant of a completed family equals the Gram determinant times the squared distance to the span) and its Schur-complement route were recomputed, including the empty family, a dependent family and a complex case, and the new route for the pointwise form of 2.3 was checked at the endpoints and in the interior; both hold. `Suggested.lean` elaborates with 31 `sorry` warnings and nothing else. One small correction remains, not blocking. No cited book could be read legally, and the relation of the new headline to Tau Ceti's main branch is left to the human reviewers.

## C01 — *Scope and ownership* says two Gram results are "Formalized in Tau Ceti", but they are not in the pinned Tau Ceti and are not named

A reader who opens the pinned library after reading the bullet "Formalized in Tau Ceti: the Gram determinant of a family completed by further vectors …" (README lines 734–740) finds neither result: at the pin `TauCeti/Analysis/InnerProductSpace/Gram/` holds only `Factor.lean`, `Fischer.lean`, `Hadamard.lean`, `Perturbation.lean` and `Rigidity.lean`, and the contract "From Tau Ceti: None" (line 793) no longer says, as the earlier text did, that the results are newer than the pin. They exist on Tau Ceti's main branch, as `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection` (`TauCeti/Analysis/InnerProductSpace/Gram/Projection.lean`) and `LinearIndependent.gram_inv_apply_self_eq_inv_infDist_sq` (`TauCeti/Analysis/InnerProductSpace/Gram/Distance.lean`); the prose description of both in the bullet is accurate.

The smallest change: in that bullet, name the two declarations with their files and say that they are on Tau Ceti's main branch, later than the pinned revision. The pull-request description already says this; the README does not.

## Previous findings

The previous review (of 27e08fa) had no finding; its small corrections, format notes and questions are accounted for here.

- C01 (earlier) — partly repaired: 5.2 now owns the distance formula with a route from Mathlib only, so nothing is consumed from Tau Ceti; the Scope bullet still names no declaration and no longer says "after the pin" (C01 above).
- C02 (earlier) — repaired: "is an instance of 1.4, not a target, and is sharper than the rate of §5.3" (README line 744); no route is proposed for the supplier.
- N01 (earlier) — repaired: "the README's targets in prose are of the same standing" in the README (lines 51–52) and the module docstring.
- N02 (earlier) — repaired: the heading is "Beyond this roadmap" and the synopsis entry numbers are gone from *Prior formalization*.
- Question on 2.3 — answered: the target now says "for `x₀ ∈ [0, 1]`, endpoints included" and gives a route (difference quotient at the endpoints, Taylor polynomial plus remainder in the interior), checked below.
- Question on 1.4 — answered: the text now says only that the estimate "is of Shisha–Mond type" and attributes no specific form to the paper.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.2 `det_gram_sumElim_eq_mul_infDist_sq` | `ℝ²`, `v₀ = (1,0)`, `g = (2,2)`; `n = 0`; `v = (u,u)`; `ℂ²`, `v₀ = (1,i)`, `g = (1,0)` | `det [[1,2],[2,8]] = 4 = 1·2²`. `n = 0`: `‖g‖²` both sides. Dependent: `0 = 0·d²`. Complex: `det [[2,1],[1,1]] = 1 = 2·(1/2)`. | holds | none |
| 5.2 route (Schur complement) | block form with `bₖ = ⟪vₖ, g⟫`; `c = A⁻¹b`; projection lemma on `Kᗮ` | `⟪vᵢ, ∑ cⱼvⱼ⟫ = (Ac)ᵢ = bᵢ`; `‖g − p‖² = ‖g‖² − c*b = ‖g‖² − b*A⁻¹b` (`A` Hermitian); `‖Kᗮ.starProjection g‖ = infDist g Kᗮᗮ`. | holds | none |
| 5.2 `iInf_integral_sq_rpow_sub_sum` (route now cites the new headline) | `q = 3`, `λ = (0,1,2)`; `n = 0` | Ratio of Cauchy determinants `= (1/7)(3/4)²(2/5)²(1/6)² = 1/2800`; `n = 0`: `1/(2q+1)`. | holds | none |
| 2.3 pointwise form, endpoint | `f = xᵏ` at `x₀ = 0`; Peano remainder `o(hᵏ)` | `n(n−1)⋯(n−k+1)·k!/nᵏ → k!`; remainder contributes `nᵏ·2ᵏ·o(n⁻ᵏ) → 0`. | holds | none |
| 2.3 pointwise form, interior | `k = 1`; general term `nⁱ(ν − nx)ʲ`, `2i + j ≤ k`; tail | `k = 1`: near part `≤ ε n⁻¹ Tₙ,₂/X = ε`. General: `ε n^((2i+j−k)/2) ≤ ε`. Tail: `nᵏ · C(δ, s) n⁻ˢ → 0` for `s > k`. | holds | none |
| 1.4 (wording of the route changed only) | `1 + λ ≤ 1 + λ²` for `λ ≥ 1`; `δ = 0` | Statement unchanged; `δ = 0` gives right side 0 against `1/2`. | holds | none |

The rows for the untouched statements stand as in the previous review, of 27e08fa.

- Source locators checked against the text: 0 (no cited text is legally readable; the new locators DeVore–Lorentz (2.5)–(2.6), pp. 306–307, are among them).
- Library declarations opened at the pin: `Matrix.det_fromBlocks₁₁` (`Mathlib/LinearAlgebra/Matrix/SchurComplement.lean:369`, needs `Invertible A`), `Matrix.det_gram_ne_zero_iff_linearIndependent` (`Mathlib/Analysis/InnerProductSpace/GramMatrix.lean:126`), `Submodule.norm_starProjection_eq_infDist` (`Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean:256`), `taylor_isLittleO` (`Mathlib/Analysis/Calculus/Taylor.lean:243`, needs `ContDiffOn`, so not the one-point Peano form 2.3 asks for). The two Tau Ceti declarations of C01 were read on Tau Ceti's main branch.
- Cross-roadmap citations: none added or changed by the diff; the citation of PolynomialInterpolationAndBestApproximation §5.3 in the reworded Scope bullet resolves on main.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the roadmap folder.
- Automatic checks: all passed at this head. Elaboration: 0 errors, 31 `sorry` warnings, no other warning; single import, no `set_option`.
- One-tactic probe (`rfl`, `simp`, `simp_all`, `exact?`) on a copy of the new theorem: does not close. No Mathlib or pinned Tau Ceti declaration states it.
- Elaborated type of `det_gram_sumElim_eq_mul_infDist_sq` compared with the README bullet: no binder lost, same generality (`RCLike 𝕜`, no completeness, arbitrary finite family); nothing changed.
- Overlap check: read SplineApproximationAndTotalPositivity, ChebyshevSeriesAndRationalApproximation, SplinesAndMultiresolution, GaussQuadratureErrorsAndExtrapolation, PolynomialInterpolationAndBestApproximation, HankelFormsAndRealMomentProblems, HardyHilbertAndCarlemanInequalities (their scopes as read in the previous review; at this head every open roadmap and every roadmap on main was searched for a Gram-determinant distance formula, with no hit outside this roadmap); the modulus of continuity is shared and owned by PolynomialInterpolationAndBestApproximation §5.1 (cited here); the Gram-determinant distance formula is stated by none of them; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources (no text readable); largest share devore-lorentz, about 50 of 75 source citations in the layers; its contents could not be opened. The diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the Müntz layers are the base cases of the full Müntz theorems in `C[0, 1]` and `Lᵖ[0, 1]` (Borwein and Erdélyi, 1995, Theorems 4.2.1–4.2.4) and Layer 4 of higher-order Voronovskaya expansions (Gupta and Tachev, 2017) and Ditzian–Totik characterizations; rests on the README's "Beyond this roadmap" section, not on a text read.

## Not verifiable

- DeVore–Lorentz, *Constructive Approximation* (1993): paywalled Springer book, no legal copy found; all its locators unchecked, including the new (2.5)–(2.6), pp. 306–307, and Proposition 5.3, p. 346.
- Borwein–Erdélyi, *Polynomials and Polynomial Inequalities* (1995): paywalled; §4.2, E.2 a], p. 176 unchecked.
- de Villiers (2012), Gupta–Tachev (2017), Tikhomirov (1990): unreadable, as in the previous review.
- That the source's proof of DeVore–Lorentz, Theorem 2.1 (ii) proceeds as the new route of 2.3 says: not checkable without the text; the route was verified on its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators, DeVore–Lorentz, and the other four books could not be read legally: wording and arrangement were not compared with any text.
- **Licence.** README "Prior formalization" names lean-CKMA (the author's project, Apache 2.0, commit f2c08ab) as the starting point for §1.3, §§5.2 and 6.2; the Lean statements were not compared with that repository.
- **Pin.** The new headline `det_gram_sumElim_eq_mul_infDist_sq` (5.2) is not in the pinned Tau Ceti, but on Tau Ceti main it is the one-vector case of `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection` (`Gram/Projection.lean`). Whether the roadmap should own it is yours to decide.
