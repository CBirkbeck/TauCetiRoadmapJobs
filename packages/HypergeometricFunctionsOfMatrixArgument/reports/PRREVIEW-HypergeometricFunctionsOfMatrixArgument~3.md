# Review of HypergeometricFunctionsOfMatrixArgument (pull request #5654 at 5461915)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 93 lines changed since `6a5ba7b`, and both findings of the previous review are repaired without a new problem. The summary and the guide now claim divergence only where 2.1 proves it, and the rewritten negative control of 4.4 is true: all fourteen of its new values were recomputed from the series at `m = 2` over both fields and agree to the digits printed. There are no small corrections and no format notes. Only Koev–Edelman could be read; the locators into the other five sources remain unverified and are flagged to the human reviewers, as before.

## Previous findings

- R01 — repaired: the summary now reads "A non-terminating series diverges at every nonzero argument when `p > q + 1` and at spectral radius greater than `1` when `p = q + 1`; on the sphere of spectral radius `1` convergence … is not treated here"; 2.1 adds the example `₂F₁(1, 1; 3; 1) = 2`.
- R02 — repaired: the Check now says "without the rescaling the limit is not `₁F₁(0.7; 1.9; X)`", with values at `diag(0.5, 0.3)` and at `diag(−0.5, −0.3)`, where "they tend to `0`"; all recomputed (table below).
- C01 — repaired: the description reads "Divergence is stated at every nonzero self-adjoint argument when `p ≥ q + 2` and at spectral radius greater than `1` when `p = q + 1`, for non-terminating series … at spectral radius `1` nothing is claimed."
- C02 — repaired: the module docstring of `Suggested.lean` reads "the corollaries stated in prose in the README are targets of the same standing."
- N01 — repaired: the *Needs* line of 4.1 opens "1.3, 2.1, 2.4".
- N02 — repaired: 2.3 says the stability of the zonal polynomials "belongs with its Layer 6, next to the branching rule of its §6.2 from which it is proved; it is stated here because … that roadmap does not state it".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.1, the new paragraph on the boundary | `m = 1`, `₂F₁(1, 1; 3; 1)` | term `(1)_k (1)_k/((3)_k k!) = 2 k!/(k + 2)! = 2/((k + 1)(k + 2))`; telescoping sum `2` | holds | none |
| Summary and guide against `not_summable_pfqTerm` | `m = 1`: `₂F₀(1, 1; ; x)`, `₂F₁(1, 1; 3; 1.2)`; a terminating series | terms `k! x^k`, unbounded at `x ≠ 0`; `2·1.2^k/((k + 1)(k + 2))`, unbounded; `Terminates A` excluded by the hypothesis on `A` | prose equals the Lean hypotheses | none |
| 4.4 negative control, `X = diag(0.5, 0.3)` | `₂F₁(0.7, c; 1.9; X)`, `c = 2, 5, 10`, both fields, `|κ| ≤ 120` and `≤ 160` | `ℝ`: `2.17501, 9.08494, 193.804`; `ℂ`: `2.16804, 6.59571, −53.4771`; README `2.175, 9.085, 193.8` and `2.168, 6.596, −53.48` | holds | none |
| 4.4 negative control, `X = diag(−0.5, −0.3)` | `c = 2, 5, 10, 20`, both fields | `ℝ`: `0.612119, 0.321718, 0.138364, 0.047730`; `ℂ`: `0.611369, 0.296037, 0.098591, 0.021486`; README agrees to four digits | holds | none |
| 4.4 negative control, comparison values | `₁F₁(0.7; 1.9; X)` at both `X`, both fields | `1.355427`, `1.342496`; `0.751682`, `0.745244`; README `1.35543`, `1.34250`, `0.75168`, `0.74524` | holds | none |
| 4.4, degree-one term | `κ = (1)`, `C_(1)(X) = tr X` | `[0.7]_(1) [c]_(1)/[1.9]_(1) = 0.7 c/1.9`; term `0.7 c tr X/1.9` | holds | none |
| Control of the evaluation used above | `₂F₁(0.7, 1.3; 2.1; 0.45 I)`; `Σ_(|κ|=3) C_κ(I₂)`; `C_(2)(I)`, `C_(1,1)(I)` | `1.648476` (`ℝ`), `1.675464` (`ℂ`), the README's 2.2 values; `8 = 2³`; `8/3, 4/3` and `3, 1` | agrees | none |
| 2.3, the new paragraph on stability | `m + 1 = 2`, `κ = (2)`, `(1, 1)`, from the supplier's §6.2 | `C_(2)(x₁, 0) = x₁² = C_(2)(x₁)`; `C_(1,1)(x₁, 0) = 0`; the supplier's §4.2 gives the vanishing only for semidefinite arguments | supplier does not state it; placement as described | none |
| 4.1, *Needs* | the bound `(m Re a)_k ‖S⁻¹‖^k` of the route | it is the degree sum of 1.3 at `a ↦ Re a`; 1.3 is earlier in the build | listed | none |

The rows for the statements the change does not touch stand as in the previous review, of `6a5ba7b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | ZonalPolynomialsOfMatrixArgument Layer 6, §6.2 | yes (open, new folder) | yes | branching over `interlacing κ`; no stability statement there |
| 4.1 | ZonalPolynomialsOfMatrixArgument §§3.3, 4.2, 5.4 | yes | yes | bound on the spectral ball; sign on semidefinite matrices; Laplace integral with free `Y` |
| 4.4 (Check) | SpecialFunctionsGeneralizedHypergeometric §2.1 | yes (main) | yes | Check only, unchanged |
| Downstream consumers, Scope | BesselFunctionsOfMatrixArgumentAndHankelTransforms | yes (open, new folder) | yes | its contracts list §§1.2, 2.1–2.4, 3.2, 4.1, 4.2, 4.4 of this roadmap, as the README says; it owns the Bessel functions, the Hankel transform and the Laguerre polynomials (its Layers 1–5); named as consumer, not consumed |
| Scope | EuclideanJordanAlgebras | yes (main) | yes | the link now resolves to its README; owner of the abstract cones, not consumed |

Overlap check: read ZonalPolynomialsOfMatrixArgument, GaussAndConfluentFunctionsOfMatrixArgument, BesselFunctionsOfMatrixArgumentAndHankelTransforms, GammaBetaAndLaplaceIntegralsOnMatrixCones, SpecialFunctionsGeneralizedHypergeometric; `₀F₀ = exp tr` and the binomial series `₁F₀`: ZonalPolynomialsOfMatrixArgument §§4.2, 5.3 (prose here); the Gauss sum at `I`: GaussAndConfluentFunctionsOfMatrixArgument §2.1, the terminating case here (4.5); `₀F₁` as Bessel functions, the Hankel transform and the Laguerre polynomials: BesselFunctionsOfMatrixArgumentAndHankelTransforms, which consumes the series from here; the scalar `pFq`: SpecialFunctionsGeneralizedHypergeometric and Tau Ceti; the kernel `J_k`: JackIntegralTransforms §1.2; nothing else shared.

Source independence: changed passages only: 4 passages (the summary's convergence sentences, the new paragraph of 2.1, the new paragraph of 2.3, the negative control of 4.4) compared with 1 source (Koev–Edelman, the sentence after (1.4), KoevEdelman2006 lines 132–133), none shared; largest share Muirhead, 17 of 46 locators, its text and contents page could not be read; the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The targets are the hypergeometric functions of matrix argument of Constantine (1963), Muirhead (1982), Gross–Richards (1987) and Faraut–Korányi (1994), with the coefficient update of Koev–Edelman (2006), used for noncentral Wishart and latent-root laws and the Harish-Chandra–Itzykson–Zuber integral (Forrester 2010); rests on the README's sources, and on Koev–Edelman as read.

- Source locators checked against the text: 1 again (Koev–Edelman, the convergence sentence after (1.4)); the change adds no locator and alters none.
- Library declarations: the change touches no statement; the four pinned declarations the file checks at its end (`selfAdjointConj`, `selfAdjointDiagonal`, `generalizedHypergeometric`, `alternant`) still print their types.
- Cross-roadmap citations resolved: 5 rows above (8 sections), at the open heads and on main.
- Automatic checks: rerun at this head; the targeted elaboration passes, there is no change outside the folder against the base, and the dependency check prints `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 22 warnings, all `sorry`, one per theorem, and no error; the diff changes three docstrings and one sentence of the module docstring and no signature.
- Pull request text: the title and description were read against this head; the divergence sentences, the new consumer line for BesselFunctionsOfMatrixArgumentAndHankelTransforms and the counts (22 theorems, 11 owned definitions, 29 copies and one instance, 63 declarations) agree with it.
- Headlines and padding: unchanged since the previous review (22 in the README with a Lean name, 22 in the file; none closes in one tactic).

## Not verifiable

- Muirhead, Gross–Richards 1987, Faraut–Korányi, Forrester and Constantine 1963 could not be read (no legal copy, or the publisher refuses access), as in the previous review; the change adds no locator into them.
- "They tend to `0`" in the negative control of 4.4 is confirmed by the decreasing values up to `c = 20` and, at `m = 1`, by the asymptote of the previous review; the limit at `m = 2` was not proved here.
- The quadratures, Monte Carlo means and `m = 3` values of untouched Checks were not rerun.

Automatic checks set aside as false positives: a section comment in `Suggested.lean` was reported as having no declaration under it; it heads the block of `#check` lines that pin the library declarations the README names, which is what it announces.

## Source issues

- **Misprint** in KoevEdelman2006 at §1, the sentence after (1.4), printed p. 834 (read in arXiv:math/0505344v1, p. 2): the source says the series converges for every argument when `p ≥ q`; it should be `p ≤ q`; affects nothing.

## For the human reviewers

- Not tested: Muirhead has the largest share of the locators (17 of 46) and could not be read, nor could Gross–Richards, Faraut–Korányi, Forrester or Constantine; wording and arrangement were compared with Koev–Edelman only.
- Licence: `pfq` and `pfqTerm` in `Suggested.lean` share their names with `SFMAT/Hypergeometric/Basic.lean` of lean-SFMAT (Apache 2.0, the pull request author's own repository, named in the README's *Prior formalization*); that file was not opened.
