# Review of ZonalPolynomialsOfMatrixArgument (pull request #5621 at 5e03e45)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. The one-box update of `β_κμ` in 6.2 now carries the column hypothesis `κ′ᵣ = μ′ᵣ` for `r < μ_k` and all four factors of the product, and the statement, its worked value and its three negative controls were recomputed exactly and agree (920 of 920 cases). There is one small correction (the consumer line for MatrixVariateDistributionsAndLatentRoots names 5.1, which that roadmap does not cite, and omits 5.5, which it does) and one format note, neither blocking. The locators into Forrester, Faraut–Korányi, Muirhead, Gross–Richards and Takemura remain unverified and are flagged to the human reviewers.

## C01 — The consumer line for MatrixVariateDistributionsAndLatentRoots lists the averaging identity (5.1), which that roadmap does not cite, and omits the beta integral (5.5), which it does

A reader who uses *Downstream consumers* to see what a change to 5.1 or 5.5 would affect is pointed the wrong way. The line this head rewrites (line 959) reads "MatrixVariateDistributionsAndLatentRoots uses the bound (3.3), the averaging identity (5.1), the Laplace integral (5.4) and the positivity and rank criterion (4.2)". At its open head that roadmap cites this one in four places: §§3.3 and 5.4 (the *Needs* line of its noncentral density), §4.2 (positivity, twice), and §5.5 (the zonal moments of the beta law, in the route and the *Needs* line); its *From ZonalPolynomialsOfMatrixArgument* contract lists §3.3, §4.2, §5.4 and §5.5. It never cites §5.1.

Write "uses the bound (3.3), the positivity and rank criterion (4.2) and the Laplace and beta integrals (5.4, 5.5)".

## N01 — "the range that the proof uses" (6.2, line 919) is the range of the proof's products, not of its text

The proof of Lemma 3.2 repeats the printed range `r ≤ k − 1` in its own sentence; only its products run over the columns `r ≤ μ_k − 1`. "the range over which the proof's products run" would match what a reader finds there.

## Previous findings

- R01 — repaired: "let the column lengths agree, `κ′ᵣ = μ′ᵣ`, for the columns `r < μ_k`"; the product is given as `α` and three products in `uᵣ`, `vᵣ`, `wᵣ`, and the printed range is noted as not to be used.

## Verified sound

Supplier and consumer citations of the changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 (one-box update) | none (4.1, 6.1 of this roadmap; Koev–Edelman (3.9), (3.10)) | n/a | n/a | no cross-roadmap citation added |
| Downstream consumers | MatrixVariateDistributionsAndLatentRoots | yes (open pull request, new roadmap) | n/a (consumer) | it cites §§3.3, 4.2, 5.4, 5.5 and not §5.1: C01 |

Adversarial table:

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 6.2 one-box update, column hypothesis `r < μ_k` | `α ∈ {2, 3/2, 1, 1/3}`, `κ`, `μ` with two and three rows, parts ≤ 4; 1288 strip pairs | 920 satisfy the hypothesis; ratio from (3.9) equals the product in 920 of 920 | holds | none |
| 6.2 Check `α = 2`, `κ = (3,1)`, `μ = (2,1)`, `k = 1` | `ν = (1,1)` | `β_κν = 7`, `β_κμ = 14/5`, ratio `5/2`; product `5/2` | holds | none |
| 6.2 negative control, rows | row condition `κᵣ = μᵣ`, `r < k` | 920 cases satisfy it, 255 fail (none at `α = 1`, where the two hooks agree); `κ = (2,1)`, `μ = (2,0)`: `β_κν = 2 + α`, `β_κμ = (2+α)/(1+α)`, ratio `1 + α`, product `2` (checked at `α = 2, 5`) | as the Check says | none |
| 6.2 negative control, printed range `r ≤ k − 1` | same instance, `k = 1` | condition empty; ratio `1 + α` against `2`; 213 of 1068 cases fail overall | as the Check says | none |
| 6.2 denominators of the product | `α > 0`, hypothesis in force | `vᵣ = k − r + α(μᵣ − μ_k) ≥ 1`; `wᵣ ≥ α` since `μ′ᵣ ≥ k` for `r < μ_k`; `uᵣ + α − 1 = k − r + α(κᵣ − μ_k + 1) ≥ α` | no zero denominator | none |
| 6.2 form of (3.10) against the source | `u`, `v`, `w`, `t` as written | source: `uᵣ = t + 1 − r + ακᵣ` over `uᵣ + α − 1`, `vᵣ = t − r + αμᵣ`, `wᵣ = μ′ᵣ − t − αr`, ranges `r ≤ k`, `r ≤ k − 1`, `r ≤ μ_k − 1` | same formula | none |

The rows of the previous review, of `6472770`, stand for every statement not listed here.

- Source locators checked against the text: 3, in Koev–Edelman, arXiv:math/0505344v1: (3.9) (KE05 lines 389–394), Lemma 3.2 with (3.10) (KE05 lines 403–423) and its proof (KE05 lines 424–504); p. 838 is page 6 of an article that begins on p. 833. Of the seeded sample only 6.2 falls in the changed passages.
- Library declarations opened at the pin: none new; the diff changes no Lean statement and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 1 (the consumer line, read against MatrixVariateDistributionsAndLatentRoots at its open head: four citing passages and its contract).
- Dependency check: `depcheck: 30 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 35 `sorry` warnings and the output of its `#check` lines, nothing else; no `set_option`. The automatic checks, run again, all pass; the pull request changes nothing outside the folder against its merge base.
- The pull request's text against this head: the *Source issue* paragraph (range `r ≤ μ_k − 1`, 920 of 920 cases, failure at `κ = (2,1)`, `μ = (2,0)`, `k = 1`) agrees with 6.2; the four open consumers it names are the four of *Downstream consumers*; 35 statements and 35 `sorry` agree with the file. No sentence is contradicted.

Overlap check: read HypergeometricFunctionsOfMatrixArgument, BesselFunctionsOfMatrixArgumentAndHankelTransforms, GaussAndConfluentFunctionsOfMatrixArgument, GammaBetaAndLaplaceIntegralsOnMatrixCones, MatrixVariateDistributionsAndLatentRoots, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, JackIntegralTransforms (MatrixVariateDistributionsAndLatentRoots read at this round for the consumer line; the others as in the previous review, the diff touching no owned object); nothing shared.

Source independence: changed passages only; 3 passages compared with 1 source (Koev–Edelman: the restated hypothesis and factors of (3.10), the sentence on the printed range, the route sentence), none shared beyond the formula itself, which is set out as a list of the README's own; largest share Faraut–Korányi, about 26 of about 56 locators; its text and contents page could not be read; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The targets are the zonal-polynomial theory of Gross–Richards (1987) and Faraut–Korányi (1994) and the branching formula of Koev–Edelman (2006) and Forrester (2010), used for hypergeometric functions of matrix argument and noncentral Wishart and latent-root laws (Muirhead 1982); rests on the README's sources and downstream consumers, and on Koev–Edelman as read.

## Not verifiable

- Forrester, *Log-Gases and Random Matrices* (6.1): no legal copy; untouched by this change.
- Faraut–Korányi, Muirhead, Gross–Richards, Takemura: no legal copy; untouched by this change.
- Koev–Edelman was read in the arXiv version; whether the printed Lemma 3.2 has the same range of `r` was not seen.

## Source issues

- **Misprint** in Koev–Edelman (arXiv:math/0505344v1) at Lemma 3.2, p. 838: the source says the column lengths of `κ` and `μ` agree for indices up to `k − 1`, and repeats that range in the proof; it should be for the columns up to `μ_k − 1`, over which the proof's products run; affects a stated result.

## For the human reviewers

- Not tested: Faraut–Korányi has the largest share of the locators (about 26 of 56) and could not be read, nor could Muirhead, Gross–Richards, Forrester or Takemura; wording and arrangement were compared with Koev–Edelman only.
- Licence: the README (*Prior formalization*) says the author's lean-SFMAT (Apache 2.0, commit `2e824fb`) states these targets for real symmetric matrices; `Suggested.lean` was not compared with that repository.
