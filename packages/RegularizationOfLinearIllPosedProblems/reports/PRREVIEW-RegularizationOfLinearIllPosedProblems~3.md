# Review of RegularizationOfLinearIllPosedProblems (pull request #3239 at f026bf5)

**Verdict:** accepted

**Summary.** Accepted: the two small corrections of the previous review are repaired and the 21 changed lines introduce no new problem. The scope and the downstream list now name BayesianInverseProblemsAndGaussianPriors with sections that exist at its open head and that agree with what it says it takes from §4.1 here, and the contract for the approximation numbers gives the file that defines them at the pin. There is no finding, no small correction and no format note. The locators into Kress, Engl–Hanke–Neubauer and Hansen still could not be read legally, which is left to the human reviewers.

## Previous findings

- C01 — repaired: "Gaussian measures, the Bayesian posterior and the maximum a posteriori estimator belong to the roadmap BayesianInverseProblemsAndGaussianPriors (Layers 1 and 3–5), which consumes 4.1"; the description names that roadmap and its §5.3.
- C02 — repaired: "Approximation numbers: `ContinuousLinearMap.singularValue` (`TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Basic.lean`)"; `Suggested.lean` imports that module and no longer pins the removed convergence theorem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Downstream consumers: the MAP estimator of a linear Gaussian problem is a Tikhonov solution (4.1, cited for BayesianInverseProblemsAndGaussianPriors §5.3) | prior `N(0, c I)`, noise `N(0, γ I)`; scalar `A = 1`, `c = γ = 1`, `y = 1` | `½γ⁻¹‖y − A u‖² + ½c⁻¹‖u‖² = (2γ)⁻¹(‖A u − y‖² + (γ/c)‖u‖²)`: functional of 4.1 with `α = γ/c`; scalar minimizer `½`; `R_1 y = (1+1)⁻¹ = ½`; that roadmap's Check: gain `½` | true; the two roadmaps agree on `α = γ/c` | none |
| Scope: owner of Gaussian measures, posterior and MAP | headings of BayesianInverseProblemsAndGaussianPriors at its open head | Layer 1 Gaussian measures; Layer 3 Bayes' theorem; Layer 4 well-posedness of the posterior; Layer 5 MAP estimators, with 5.3 "Linear Gaussian problems and Tikhonov regularization"; its `*Needs:*` of 5.3 and its supplier contract cite §4.1 here | true | none |
| "From Tau Ceti": approximation numbers | the pinned definition; `K = id` on `𝕜` | `singularValue` defined at `ApproximationNumber/Basic.lean:77` as the infimum of `‖T − R‖₊` over `rank R ≤ n`; `a₀(id) = 1 = ‖id‖`, `a₁(id) = 0` (take `R = id`) | file correct; zero-based as the Conventions say | none |
| `Suggested.lean` import of `ApproximationNumber.Basic` | elaboration; the one use, `example := @ContinuousLinearMap.singularValue` | exit 0; 43 `sorry` warnings, no error, no other warning | elaborates | none |

The rows for the untouched statements stand as in the previous review, of `e8728c4`.

- Source locators checked against the text: 0 (the changed passages carry no source locator; the seeded sample does not fall in them).
- Library declarations opened at the pin: `ContinuousLinearMap.singularValue` (`TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Basic.lean:77`).
- Cross-roadmap citations resolved: BayesianInverseProblemsAndGaussianPriors §5.3 and Layers 1, 3, 4, 5 at its open head (README lines 146, 441, 503, 600, 651), with its contract "From RegularizationOfLinearIllPosedProblems" (line 839); ConditioningAndPerturbation, on main, so the new relative link resolves there.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The Bayesian roadmap is named as a consumer and a scope boundary only, never as a supplier. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: exit 0, 43 `sorry` warnings and nothing else but the output of its `#check` lines; no `set_option`; single `import Mathlib`.
- No declaration's statement changed, so the `#check` comparison of signatures and the one-tactic probe stand as in the previous review.
- Automatic checks: all passed on this head.
- Description against the head: it names BayesianInverseProblemsAndGaussianPriors and its §5.3 as the README now does; 47 headlines and 16 definitions make the 63 declarations; 43 `sorry` and 4 proved sanity checks; pins `1b1ccf4` and `2fd255d` agree with the manifest; no sentence contradicted.

Overlap check: read BayesianInverseProblemsAndGaussianPriors at its open head (the others of the three lists stand as read in the previous reviews); Tikhonov operator and its variational characterization: owner this roadmap §4.1, cited by BayesianInverseProblemsAndGaussianPriors §5.3, which keeps a copy of `tikhonov` in its own namespace; Gaussian measures, posterior and MAP: owner BayesianInverseProblemsAndGaussianPriors, cited here; nothing else shared.

Source independence: changed passages only: 2 passages compared (the downstream bullet and the scope bullet, with BayesianInverseProblemsAndGaussianPriors §5.3, a project text), none shared and none taken from a source; largest share EHN, 39 of 88 locators; no layer added, removed or reordered, so the arrangement was not compared again; the texts and tables of contents of [EHN], [Kr] and [Ha] could not be read.

Research link: Regularization theory of linear inverse problems as in Engl–Hanke–Neubauer (1996) and Kress (2014); Layer 6 is the Bregman-distance error estimate for convex variational regularization surveyed by Benning and Burger (Acta Numerica, 2018), a current line of research in imaging. Rests on the README's references and on [BB] as read.

## Not verifiable

- The locators into [Kr], [EHN] and [Ha], including those of the seeded sample (1.1–5.2): the books resolve only to the publishers' paywalled pages and no legal copy is cached; as in the previous reviews.
- The printed numbering of [BB] in Acta Numerica 27: only arXiv 1801.09922v1 is open.

## Source issues

- none

## For the human reviewers

- **Not tested.** EHN has the largest share of the locators (39 of 88) and Kress the next (31); neither text nor table of contents could be read, so wording and arrangement were not compared with them.
- **Licence.** The README's "Prior formalization" section names the author's own repository lean-NASC (stated there as Apache-2.0, `NASC/Regularization.lean`) as a cited source; it was not opened, so reuse of its statements in `Suggested.lean` was not compared.
