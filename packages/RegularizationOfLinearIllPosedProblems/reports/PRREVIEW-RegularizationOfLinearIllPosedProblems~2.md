# Review of RegularizationOfLinearIllPosedProblems (pull request #3239 at e8728c4)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since 1.1 and the Conventions now take the compact Schmidt series and `sₙ = aₙ(K)` from BanachSpaceTheory §4.5 and keep only the reading of that series as an unordered singular system. The new target, saturation of Tikhonov regularization for noisy data, was checked by an independent proof and by its negative control, and it elaborates. There are two small corrections and no format note, none blocking. The locators into Kress, Engl–Hanke–Neubauer and Hansen still could not be read legally, which is left to the human reviewers.

## C01 — The Bayesian roadmap that the scope and the description call absent is now an open pull request

"Not owned here" says of Gaussian measures, the posterior and the maximum a posteriori estimator that "no Tau Ceti roadmap owns them" (line 675), and the description says the Bayesian roadmap is "not yet filed". The roadmap BayesianInverseProblemsAndGaussianPriors is now open as pull request #3261: its Layers 3–5 own those objects, and its scope and its contract "From RegularizationOfLinearIllPosedProblems" take the Tikhonov operator and its variational characterization from §4.1 here, with a local copy of `tikhonov` in its own namespace (no clash of names). Nothing is owned twice, but the README sentence becomes false when that roadmap merges. It would be accurate to say that these belong to BayesianInverseProblemsAndGaussianPriors, which consumes 4.1, and to replace "not yet filed" in the description by the roadmap's name.

## C02 — The contract for the approximation numbers points at the wrong file

After the removal of `IsCompactOperator.tendsto_singularValue`, the line "Approximation numbers: `ContinuousLinearMap.singularValue`" under "From Tau Ceti" (lines 703–704) still gives `TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Compact.lean`. At the pin `singularValue` is defined in `TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Basic.lean`, line 77; `Compact.lean` held only the removed convergence theorem. Give `Basic.lean`.

## Previous findings

- R01 — repaired: "The compact Schmidt series is BanachSpaceTheory §4.5 … What is owned here is the reading of that series as an `IsSingularSystem` in the unordered form of the Conventions", with a `### From BanachSpaceTheory` contract.
- C01 — repaired: "belong to GaussianLinearModels §1.1. Here 2.1 is the statement for a bounded operator between Hilbert spaces over `RCLike 𝕜`".
- C02 — repaired: the noisy saturation is the target `eq_zero_of_isLittleO_tikhonov_noisy` with its quantifiers; the statement on `ν > 1` is labelled a remark.
- C03 — repaired as asked, and overtaken since: "no Tau Ceti roadmap owns them, and this roadmap states no result about them" (C01 of this report).
- C04 — repaired: "Negative control for the hypothesis `α δ → l` of the a priori choice: for the Tikhonov family of 4.1 with `K = id` on `𝕜`".
- N01 — repaired: "the roadmap ConditioningAndPerturbation; this roadmap has no finite-dimensional conditioning statement".
- N02 — repaired: "with `dualPairing = (topDualPairing ℝ U).flip`, the pairing `u, p ↦ p u`".
- N03 — repaired: "The numbers are those of the layers above".
- N04 — repaired: "Locators into [BB] are those of the Acta Numerica printing; the arXiv version (1801.09922v1) numbers definitions, lemmas and examples in separate sequences".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 existence, route from the Schmidt series | `fⱼ = sⱼ⁻¹ K eⱼ`; finite and infinite rank; `K = 0` | `K* fⱼ = sⱼ⁻¹ K*K eⱼ = sⱼ eⱼ`; `x ⊥` all `eⱼ` gives `K x = ∑ sⱼ·0·fⱼ = 0`; `j ↦ eⱼ` injective, so cofinite on `{eⱼ}` is the image of `atTop`; finite set: cofinite `= ⊥`; `K = 0`: `s = ∅` | true | none |
| Conventions: `sₙ = aₙ(K)` | `diag(1, ½)`; pinned definition | `a₀ = ‖K‖ = 1`, `a₁ = ½`, `a₂ = 0`: rearrangement `(1, ½)` padded by zeros, zero-based as in the supplier | true | none |
| 4.2 `eq_zero_of_isLittleO_tikhonov_noisy` | `x ∉ (ker K)ᗮ`; data `K x + s δₖ gₖ`, `δₖ = σₖ³`, `s = −xₖ/abs xₖ`; `K = id`, `α = δ` | exact data: error `≤ E δ → 0` puts `x` in the closed `(ker K)ᗮ`; `eⱼ`-part `α abs(xⱼ)/(α + σⱼ²) = o(σₖ²)` gives `αₖ = o(σₖ²)`; `eₖ`-part `(σₖ⁴ + αₖ abs xₖ)/(αₖ + σₖ²) ≥ σₖ²/(1 + o(1))`, not `o(σₖ²)` | true for every data-dependent choice; rank hypothesis needed | none |
| 4.2 Check: finite rank control | `K = id` on `𝕜`, `x = 1`, `α = δ`, `abs(yᵟ − 1) ≤ δ` | `abs(yᵟ/(1+δ) − 1) = abs(yᵟ − 1 − δ)/(1+δ) ≤ 2δ/(1+δ) ≤ 2δ`; `2δ/δ^{2/3} = 2δ^{1/3} → 0` | true | none |
| 4.2 remark on `ν > 1` | `K = id`, `ν = 2`, `w = 1` | error `α/(1+α)`, ratio to `α` tends to `1`, not `0` | true | none |
| 3.1 Check: constant choice for Tikhonov, `K = id` | `α₀ = 1`, `y = 1` | `R = 1/(1+α₀)`, noise `δ/2 → 0`, error at exact data `abs(½ − 1) = ½ = α₀/(α₀+1)` | true | none |
| Scope: least squares against GaussianLinearModels §1.1 | the two predicates | `‖K x − y‖ ≤ ‖K z − y‖` for all `z` here; `‖y − X b‖ ≤ ‖y − X b'‖` there: equal by symmetry of the norm | true | none |
| Scope: Bayesian topics | open pull requests | BayesianInverseProblemsAndGaussianPriors is open and cites §4.1 here | sentence out of date | C01 |

The rows for the untouched statements stand as in the previous review, of `c508ef9`.

- Source locators checked against the text: 0 of the 2 in the changed passages ([Kr, Theorem 15.16], [EHN, Proposition 5.3 with (5.20)]); the note on [BB] agrees with arXiv 1801.09922v1 as read in the previous round.
- Library declarations opened at the pin: `ContinuousLinearMap.singularValue` (`TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Basic.lean:77`); `Compact.lean` of the same folder searched for it (absent).
- Cross-roadmap citations resolved: BanachSpaceTheory §4.5 on main (README lines 684–703: real or complex complete Hilbert spaces, `s_j > 0` nonincreasing, `f_j = s_j⁻¹ T e_j`, expansion vanishing on the kernel, `s_j → 0` in the infinite-rank case, `s_n = a_n(T)`); GaussianLinearModels §1.1 on main (lines 96–110); ConditioningAndPerturbation by name.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: no error, 43 `sorry` warnings and nothing else but the output of its `#check` lines; no `set_option`; single `import Mathlib`.
- `#check` of the two declarations touched: `eq_zero_of_isLittleO_tikhonov_noisy` carries `[CompleteSpace X] [CompleteSpace Y]`, `K` explicit, and the exponent `2 / 3` as a real power; it agrees with the README bullet. One-tactic probe on a scratch copy (`simp`, `rfl`, `simp_all`, `aesop`): not closed.
- Automatic checks: all passed on this head.
- Description against the head: 47 named headlines and 16 definitions make the 63 declarations; 43 `sorry` and 4 proved sanity checks; pins `1b1ccf4` and `2fd255d` agree with the manifest; suppliers listed agree with the README.

Overlap check: read BayesianInverseProblemsAndGaussianPriors, SecondKindIntegralEquations, BanachSpaceTheory, GaussianLinearModels (the others of the lists as in the previous review); compact Schmidt series and `sₙ = aₙ`: owner BanachSpaceTheory §4.5, cited; Tikhonov operator: owner this roadmap §4.1, cited by BayesianInverseProblemsAndGaussianPriors; Gaussian priors, posterior and MAP: owner BayesianInverseProblemsAndGaussianPriors (C01); first-kind equations: SecondKindIntegralEquations defers to §2.3 here; nothing else shared.

Source independence: changed passages only: 3 passages compared (the route of 1.1 with BanachSpaceTheory §4.5, a project text; the noisy saturation and its docstring with no readable source), none shared with a source; largest share EHN, 39 of 88 locators; no layer added, removed or reordered, so the arrangement was not compared again; the texts and tables of contents of [EHN], [Kr] and [Ha] could not be read.

Research link: Regularization theory of linear inverse problems as in Engl–Hanke–Neubauer (1996) and Kress (2014); Layer 6 is the Bregman-distance error estimate for convex variational regularization surveyed by Benning and Burger (Acta Numerica, 2018), a current line of research in imaging. Rests on the README's references and on [BB] as read.

## Not verifiable

- [EHN, Proposition 5.3 with (5.20), p. 120], cited for the noisy saturation, and the README's remark that its proof uses only data with `‖yᵟ - y‖ ≤ δ`: the book resolves only to the publisher's paywalled page and no legal copy is cached. The statement as written here was proved independently (table above).
- [Kr, Theorem 15.16, p. 309] in the rewritten bullet of 1.1, and the other locators into [Kr], [EHN] and [Ha]: as in the previous review.
- The printed numbering of [BB] in Acta Numerica 27: only arXiv 1801.09922v1 is open.

## Source issues

- none

## For the human reviewers

- **Not tested.** EHN has the largest share of the locators (39 of 88) and Kress the next (31); neither text nor table of contents could be read, so wording and arrangement were not compared with them.
- **Licence.** The README's "Prior formalization" section names the author's own repository lean-NASC (stated there as Apache-2.0, `NASC/Regularization.lean`) as a cited source; it was not opened, so reuse of its statements in `Suggested.lean` was not compared.
