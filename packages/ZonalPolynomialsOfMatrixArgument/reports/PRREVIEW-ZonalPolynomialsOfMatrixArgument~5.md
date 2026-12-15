# Review of ZonalPolynomialsOfMatrixArgument (pull request #5621 at 71d18df)

**Verdict:** accepted

**Summary.** Accepted: this head changes 20 lines of the README and repairs both non-blocking remarks of the previous review. The consumer line for MatrixVariateDistributionsAndLatentRoots now names the sections that roadmap cites (3.3, 4.2, 5.4, 5.5), and the sentence of 6.2 on Koev and Edelman's Lemma 3.2 now speaks of the columns in the products of their proof. There are no findings, no small corrections and no format notes. The locators into Forrester, Faraut–Korányi, Muirhead, Gross–Richards and Takemura remain unverified and are flagged to the human reviewers.

## Previous findings

The previous report had no finding; its two non-blocking remarks are accounted for here.

- C01 — repaired: "MatrixVariateDistributionsAndLatentRoots uses the bound (3.3), the positivity and rank criterion (4.2) and the Laplace and beta integrals (5.4, 5.5) for noncentral Wishart laws, beta laws and latent-root laws."
- N01 — repaired: "the range of the columns in the products of their proof, which makes the formula true, is `r < μ_k`."

## Verified sound

Supplier and consumer citations of the changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts (heading now a link) | GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*, §§1.2, 1.3, 2.1, 2.2, 3.1, 3.2 | yes, on main; the link target exists | yes: 1.2 product arguments, 1.3 triangular decomposition and generalized powers, 2.1 coordinate measure, 2.2 congruence, inversion and invariant measure, 3.1 gamma function, 3.2 vector beta integral | the supplier reached main since the previous review; its folder is unchanged by this pull request |
| Downstream consumers | MatrixVariateDistributionsAndLatentRoots | yes (open pull request, new roadmap) | n/a (consumer) | it cites §§3.3 and 5.4 (noncentral density), §4.2 (positivity), §5.5 (beta law) and not §5.1; its contract lists the same four |
| 6.2 (reworded sentence) | none (4.1, 6.1 of this roadmap; Koev–Edelman (3.9), (3.10)) | n/a | n/a | no cross-roadmap citation |

Adversarial table (the diff changes no statement; the rows are for the statement the reworded sentence of 6.2 is about):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 6.2 one-box update, columns `r < μ_k` | `α = 2`, `κ = (3,1)`, `μ = (2,1)`, `k = 1` | `κ′₁ = μ′₁ = 2`; `t = −3`, `u₁ = 3`, `w₁ = 3`; product `2 · 3/4 · 5/3 = 5/2`; README ratio `7/(14/5) = 5/2` | holds | none |
| 6.2 negative control, printed range `r ≤ k − 1` | `κ = (2,1)`, `μ = (2,0)`, `k = 1`, general `α` | `κ′₁ = 2 ≠ μ′₁ = 1`, so outside `r < μ_k = 2`; `t = 1 − 2α`, `u₁ = 1`, `w₁ = α`; product `α · 1/α · 2 = 2` against ratio `1 + α` | as the Check and the reworded sentence say | none |
| Copied definitions against the supplier on main | the 18 definitions and one instance copied from GammaBetaAndLaplaceIntegralsOnMatrixCones | 19 of 19 declarations identical, character for character, to that roadmap's `Suggested.lean` on main; namespaces differ, so no name is declared twice | agree | none |

The rows of the previous review, of `5e03e45`, stand for every statement not listed here.

- Source locators checked against the text: none this round; the diff changes no locator, and none of the seeded sample (1.2, 2.1, 2.3, 3.1–3.4, 4.1–4.4, 5.1, 5.3, 5.4, 6.1) falls in a changed passage.
- Library declarations opened at the pin: none new; `Suggested.lean` is unchanged since `5e03e45`.
- Cross-roadmap citations resolved: 8 (seven headings of GammaBetaAndLaplaceIntegralsOnMatrixCones on main, and the consumer line against MatrixVariateDistributionsAndLatentRoots at its open head: seven citing lines and its contract).
- Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 35 `sorry` warnings and nothing else; no `set_option`. The automatic checks, run again, all pass; the pull request changes nothing outside the folder against its merge base with main.
- The pull request's text against this head: GammaBetaAndLaplaceIntegralsOnMatrixCones is listed under suppliers on main, which is now so; the four open consumers named are the four of *Downstream consumers*; 35 statements and 35 `sorry`, Lean 4.37.0-rc1, Mathlib 9a422c5 and Tau Ceti f98bd9c agree with the files; the *Source issue* paragraph agrees with 6.2. No sentence is contradicted and the change of this head needs no mention.

Overlap check: read GammaBetaAndLaplaceIntegralsOnMatrixCones (scope, consumers and the cited sections, on main) and MatrixVariateDistributionsAndLatentRoots (at its open head) at this round; HypergeometricFunctionsOfMatrixArgument, BesselFunctionsOfMatrixArgumentAndHankelTransforms, GaussAndConfluentFunctionsOfMatrixArgument, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials as in the previous reviews, the diff touching no owned object; nothing shared. Ownership against open pull requests other than these was not checked again.

Source independence: changed passages only; 1 passage compared with 1 source (the reworded sentence of 6.2 on Koev–Edelman's Lemma 3.2, against the text as read in the previous review), none shared; largest share Faraut–Korányi, about 26 of about 56 locators; its text and contents page could not be read; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The targets are the zonal-polynomial theory of Gross–Richards (1987) and Faraut–Korányi (1994) and the branching formula of Koev–Edelman (2006) and Forrester (2010), used for hypergeometric functions of matrix argument and noncentral Wishart and latent-root laws (Muirhead 1982); rests on the README's sources and downstream consumers, and on Koev–Edelman as read.

## Not verifiable

- Forrester, *Log-Gases and Random Matrices* (6.1): no legal copy; untouched by this change.
- Faraut–Korányi, Muirhead, Gross–Richards, Takemura: no legal copy; untouched by this change.
- Koev–Edelman was read in the arXiv version in the previous review and not opened again; whether the printed Lemma 3.2 has the same range of `r` was not seen.

## Source issues

- none

## For the human reviewers

- Not tested: Faraut–Korányi has the largest share of the locators (about 26 of 56) and could not be read, nor could Muirhead, Gross–Richards, Forrester or Takemura; wording and arrangement were compared with Koev–Edelman only.
- Licence: the README (*Prior formalization*) says the author's lean-SFMAT (Apache 2.0, commit `2e824fb`) states these targets for real symmetric matrices; `Suggested.lean` was not compared with that repository.
