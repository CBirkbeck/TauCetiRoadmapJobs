# Review of JacobiOperatorsAndIndeterminateMomentProblems (pull request #3487 at 16021d3)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 42 lines changed since `46d5b1f`; the previous review had no finding, and both of its small corrections are repaired: the existence and uniqueness of the spectral measure is now cited from SelfAdjointSpectralTheory instead of being listed as lacking a carrier, and the two theorems that did not need `aₙ > 0` are stated for every real sequence `a`, which was recomputed and holds. There are no small corrections and no format notes. The four cited books are still not legally readable, so the comparison of wording and arrangement with Schmüdgen 2017 remains with the human reviewers.

## Previous findings

- The previous review, of `46d5b1f`, had no finding (no R01). Its two small corrections, at this head:
- C01 (existence of the spectral measure filed under "carrier not in the pinned libraries") — repaired: "is not a target: it is SelfAdjointSpectralTheory SA-E05 with SA-E44 read through the resolvent, and is consumed"; 3.1 of the README says the same.
- C02 (positivity hypothesis not needed in two theorems) — repaired: `firstKind_eq_monicThreeTerm (a b : ℕ → ℝ) (n : ℕ)` and `abs_le_of_norm_jacobiMin_le (a b : ℕ → ℝ) {c : ℝ}`; README 1.1 and 2.5 say "for every real sequence `a`", each with a Check.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 monic form, every real `a` (`firstKind_eq_monicThreeTerm`) | induction step with `0⁻¹ = 0`; `a ≡ −1, b = 0`; `a = (1, 0, 1, …)`; 2000 random integer `a` with zeros, `n ≤ 8`, exact rationals | step needs `aₙπₙ⁻¹ = πₙ₊₁⁻¹aₙ²`, true for `aₙ = 0` too; `p₁ = −X`, `p₂ = X² − 1 = P₂`; `pₙ = 0 = πₙ⁻¹` for `n ≥ 2`; all 2000 agree, both kinds | holds | none |
| 1.1 sentence "if `aₘ = 0`, both sides vanish from `n = m + 1` on" | `m = 0`; `m = 1` | `p₁ = 0`, `p₂ = a₁⁻¹(0 − 0·p₀) = 0`; `pₘ₊₂ = aₘ₊₁⁻¹(0 − aₘpₘ) = 0`; right side has `πₙ⁻¹ = 0` | holds | none |
| 2.5 converse, every real `a` (`abs_le_of_norm_jacobiMin_le`) | `u = e₀`; `u = eₙ`; `a ≡ −1, b = 0` | `c ≥ ‖Te₀‖ ≥ 0`; `Teₙ = aₙ₋₁eₙ₋₁ + bₙeₙ + aₙeₙ₊₁`, so `aₙ₋₁² + bₙ² + aₙ² ≤ c²`; `‖−(S + S*)‖ ≤ 2`, `−1 ≤ 2` | holds | none |
| 3.1 existence and uniqueness cited from the supplier | sign against SA-E05; uniqueness | supplier: `⟪ξ, R(z)ξ⟫ = ∫(z − s)⁻¹dμ_ξ`, `R(z) = (z − A)⁻¹`; here `u = −R(z)ξ`, so `⟪ξ, u⟫ = ∫(x − z)⁻¹dμ_ξ`; SA-E44 route: Borel transform determines a finite measure | holds | none |

The rows for the untouched statements stand as in the previous review, of `46d5b1f`.

- Changed passages: six (README 1.1, the Checks of Layers 1 and 2, 2.5, 3.1, the heading of *Beyond*; the module docstring and two theorems of `Suggested.lean`). All read; no file outside the folder is changed.
- Source locators: the change adds none. The seeded sample meets the changed text at 1.1 (Schmüdgen 2017, Corollary 5.7, p. 98), 2.5 (Proposition 6.21, p. 133) and 3.1; these locators are unchanged and not readable (below).
- Cross-roadmap citations resolved on main: SelfAdjointSpectralTheory SA-E05 and SA-E44 (`TauCetiRoadmap/OperatorTheory/SelfAdjointSpectralTheory/README.md`, lines 1476–1490), with the statements used.
- Elaboration of `Suggested.lean`: no error, 30 `sorry` warnings, no other warning. `#check` of the two restated theorems on a copy: the types are the README's statements, with no positivity binder. One-tactic probe on the two (`simp` with the definitions unfolded, `constructor <;> rfl`, `simp_all`): neither closes.
- Dependency check output: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's title and description read against this head: nothing contradicted (30 theorems and 20 owned definitions still; suppliers unchanged; *Beyond* still so called).
- Overlap check: read HankelFormsAndRealMomentProblems, SpecialFunctionsOrthogonalPolynomialsGeneral, UnboundedOperators, FiniteJacobiMatricesAndInverseSpectralProblems, ChebyshevSeriesAndRationalApproximation, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (as in the previous review; the change adds no object and no supplier); nothing shared.
- Source independence: changed passages only: 6 added passages, 0 compared with a source text: they state facts for coefficients that are not positive and a citation of a supplier roadmap, which the cited sources (all with `aₙ > 0`) do not state, and no source was reopened; largest share Schmudgen2017, 73 of 89 locator mentions, not readable; arrangement not compared again (no layer added, removed or reordered).
- Research link: Layers 2–4 are the operator-theoretic treatment of the Hamburger problem (Carleman's criterion, M. Riesz's density theorem, the von Neumann solutions, Nevanlinna's parametrization) as in Simon (1998) and Schmüdgen (2017, Chs. 6–7); rests on Simon1998 and SchmudgenTenLectures, read in the previous review, and on the README's citations.

## Not verifiable

- The page locators into Schmüdgen 2017 at the changed passages (Corollary 5.7, p. 98; Proposition 6.21, p. 133; Theorem 6.1, Proposition 6.2, Corollary 6.3, pp. 121–123): the book resolves only to a paywalled page, as the previous review recorded; not fetched again.
- The locators into Schmüdgen 2012, Ismail 2005 and Koosis 1988: no legal copy, as the previous review recorded; the change touches none of them.

Automatic checks set aside as false positives: the section comment that introduces the `#check` lines at the end of `Suggested.lean` was reported as a heading with no declaration under it; the lines under it pin library declarations, which is what such lines are for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Schmüdgen 2017 carries 73 of 89 locator mentions and could not be read: wording and section-level arrangement were not compared with it. At chapter level the layers regroup its Chapters 4–7 (Crossref chapter list).
- **Licence.** The README's *Prior formalization* names lean-CKMA (the author's project, Apache 2.0, commit f2c08ab) as a starting point for 3.5; `Suggested.lean` was not compared with that repository.
