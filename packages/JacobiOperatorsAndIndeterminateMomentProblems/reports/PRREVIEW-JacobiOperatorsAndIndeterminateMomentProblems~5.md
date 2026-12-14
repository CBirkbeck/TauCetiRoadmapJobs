# Review of JacobiOperatorsAndIndeterminateMomentProblems (pull request #3487 at c67befe)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 44 lines changed since `830c91c`: the *Needs:* line of 3.3 now lists §1.4, the list of downstream consumers names four roadmaps on main and each sentence about them was read against that roadmap and is true, the module docstring of `Suggested.lean` no longer says that the decomposition of the maximal domain lacks a carrier, and the description's sentence on the neighbouring roadmaps is corrected. No statement changed; `Suggested.lean` elaborates with 30 `sorry` warnings and nothing else. The four cited books remain not legally readable, so their page locators and the comparison of wording and arrangement with Schmüdgen 2017 are left to the human reviewers, as before.

## Previous findings

The previous review, of `830c91c`, had no finding (no R01). Its four non-blocking remarks at this head:

- C01 — repaired: the docstring lists "the decomposition of the maximal domain and the self-adjoint extensions in `ℓ²` as a one-parameter family" among the corollaries kept in prose, and names the Mathlib carriers.
- C02 — repaired: the description reads "NevanlinnaPickInterpolation (disc only) and ChebyshevSeriesAndRationalApproximation …, both on main, and the open proposal on finite Jacobi matrices (#3349) do not overlap".
- N01 — repaired: "*Needs:* §§1.4, 3.1–3.2; SpecialFunctionsOrthogonalPolynomialsGeneral §3.4; Tau Ceti `IsMomentDeterminate.of_isCompact_of_measure_compl_eq_zero`."
- N02 — repaired: *Downstream consumers* names MultivariateMomentProblemsAndPositivstellensatze §4.1, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, OrthogonalPolynomialsOnTheUnitCircle and ChebyshevSeriesAndRationalApproximation §10.4.

No repair introduced a new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.3 Riesz's criterion (its *Needs:* line changed; the added §1.4 is the step "μ solves the problem of its Jacobi matrix") | Gaussian, `aₙ = √(n+1)`, `b = 0`; `aₙ = n + 1`, `b = 0` | `s₂ = a₀² = 1`, `s₄ = ‖J²e₀‖² = a₀⁴ + a₀²a₁² = 3`, the Gaussian moments; second case `s₄ = 1 + 4 = 5` | holds; 1.4 is used, and 3.1 already needs it, so no order changes | none |
| 3.5 Stieltjes form (cited by the new consumer line on ChebyshevSeriesAndRationalApproximation §10.4) | moments `j!` of `e⁻ᵘ du`; lognormal `sₙ = e^(n²/2)` | partial sums of `(j!)^(−1/(2j))`: `6.47, 27.98, 141.93` at `10, 100, 2000`, terms `/√(e/j) → 0.9988`: divergent; lognormal sum `3.5208 = 1/(e^(1/4) − 1)`: convergent | holds; same condition `∑ μ_j^(−1/(2j)) = ∞` on Stieltjes moments as §10.4 there, whose two Checks give the same two verdicts | none |
| 4.4 prose target (decomposition of the maximal domain; the docstring sentence about it changed) | carriers named by the docstring at the Mathlib pin | `LinearPMap.closure` in `Mathlib/Topology/Algebra/Module/LinearPMap.lean`, `LinearPMap.domRestrict` in `Mathlib/LinearAlgebra/LinearPMap.lean`; both pinned by `#check` in the file; `vonNeumann_solutions` has the conjuncts `jacobiMin ≤ A ∧ A ≤ jacobiMax ∧ IsSelfAdjoint A` | docstring true | none |

The rows for the untouched statements stand as in the previous review, of `830c91c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | SpecialFunctionsOrthogonalPolynomialsGeneral §3.4 | yes, on main | yes: for the orthonormal system `J_n` is symmetric with diagonal `α_k`, off-diagonal `√β_k` | needs infinite support; the route splits off finite support |
| Downstream consumers | ChebyshevSeriesAndRationalApproximation §10.4 | yes, on main | yes: convergence of paradiagonal Padé approximants under `∑ μ_j^(−1/(2j)) = ∞`, cited to Baker–Graves-Morris, Theorem 5.5.1 with Carleman's criterion; its *Needs:* names no roadmap for the criterion | "could supply", not a supplier claim |
| Downstream consumers | MultivariateMomentProblemsAndPositivstellensatze §4.1 | yes, on main | yes: its route and *Needs:* use the Riesz criterion (§3.3) and its Carleman corollary the one-variable criterion (§3.5), from all moments of a measure on `ℝ`: the Hamburger form | |
| Downstream consumers | AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, *Beyond* | yes, on main | yes: Blumenthal's theorem through Weyl's theorem on compact perturbations of Jacobi operators on `ℓ²`; "The Jacobi operator belongs to" this roadmap | consumes no target |
| Downstream consumers | OrthogonalPolynomialsOnTheUnitCircle, scope | yes, on main | yes: this roadmap "owns Jacobi matrices on `ℓ²` and their spectral measures … nothing is shared" | consumes no target |

- Changed passages read in full: 4 (the *Needs:* line of 3.3, *Downstream consumers* with its four link definitions, the module docstring, the description). No Lean statement changed; the diff of `Suggested.lean` is docstring text only.
- Cross-roadmap citations resolved on main: 5 (the table above); the four new link targets exist on main and in this branch.
- Library declarations opened at the pin (Mathlib `9a422c5`, Tau Ceti `f98bd9c`, unchanged since the previous review): `LinearPMap.closure`, `LinearPMap.domRestrict`.
- Elaboration: no error, 30 `sorry` warnings, no other warning. No `set_option`, no `lemma`.
- Dependency check output: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder is changed against main.
- The pull request's title and description read against this head: counts (30 theorems, 30 `sorry`, 20 definitions), pins, suppliers, the neighbouring roadmaps and the *Downstream* paragraph (three consumers listed in the README; the local copy of `IsMomentDeterminate` in MultivariateMomentProblemsAndPositivstellensatze's `Suggested.lean` is there, described as such) agree with the head.
- Overlap check: read HankelFormsAndRealMomentProblems, SpecialFunctionsOrthogonalPolynomialsGeneral, MultivariateMomentProblemsAndPositivstellensatze; nothing shared (as in the previous review; the change adds no object, and no open pull request changes this roadmap or drops an id it cites).
- Source independence: changed passages only; 4 passages compared, none shared (they cite no source text: a *Needs:* line, consumer lines about other roadmaps, a docstring sentence); largest share Schmudgen2017, 75 of 89 locator mentions, text and table of contents not readable; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layers 2–4 are the operator-theoretic treatment of the Hamburger problem (Carleman's criterion, M. Riesz's density theorem, von Neumann solutions, Nevanlinna's parametrization) as in Simon (1998) and Schmüdgen (2017, Chs. 6–7); rests on Simon1998 and SchmudgenTenLectures, read in the previous review, and on the README's citations.

## Not verifiable

- Every page and theorem locator into Schmüdgen 2017, Schmüdgen 2012, Ismail 2005 and Koosis 1988: no legal copy, as in the previous review; the change adds no locator.
- That Baker–Graves-Morris, Theorem 5.5.1, p. 240, is what ChebyshevSeriesAndRationalApproximation §10.4 cites it for: that roadmap's locator, not read here; the new consumer line only reports the citation.

Automatic checks set aside as false positives: the section comment that introduces the `#check` lines at the end of `Suggested.lean` was reported as a heading with no declaration under it; the lines under it pin library declarations, which is what such lines are for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Schmüdgen 2017 carries 75 of 89 locator mentions and could not be read: wording and section-level arrangement were not compared with it; only the page ranges the README itself gives were set against its chapters.
- **Licence.** The README's *Prior formalization* names lean-CKMA (the author's project, Apache 2.0, commit f2c08ab) as a starting point for 3.5; `Suggested.lean` was not compared with that repository.
