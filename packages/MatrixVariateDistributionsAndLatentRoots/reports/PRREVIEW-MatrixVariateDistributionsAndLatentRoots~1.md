# Review of MatrixVariateDistributionsAndLatentRoots (pull request #6166 at 45712ff)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated formula and every numerical Check of the eleven sections was recomputed (closed forms, zonal series at `m = 2` in both fields, quadrature of the eigenvalue density) and agrees with the README, the real identifications agree with Tau Ceti's densities at the pin, and every supplier section cited exists and states what is used. There are five small corrections and two format notes, none blocking. None of the seven cited books and articles could be read legally, so no source locator was checked against its text; that is left to the human reviewers.

## C01 — The Laplace uniqueness cited in 2.2 is a statement about functions, and the route does not say why the shifted Gram law has a density

In the route of 2.2 (lines 311–313) the law of `(A + B)ᴴ(A + B)` for `l ≥ m` is identified with the noncentral law because "the transforms agree … both laws are finite, and Laplace uniqueness (GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1) identifies them". That section's uniqueness statement is for two functions on the cone with absolutely convergent transforms, with conclusion equality almost everywhere for `dX`; it says nothing about two finite measures. An implementer who follows the route has one law given as an image measure and no cited statement that applies to it.

The missing step is available: for `l ≥ m` the image of Lebesgue measure under `A ↦ Aᴴ A` has a density against `dX` (GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5, or RieszDistributionsAndFractionalIntegralsOnMatrixCones §5.1, last bullet), hence so does the image of the shifted Gaussian law. One clause saying so, and §3.5 or §5.1 in the `*Needs:*` line of 2.2 (line 318), closes it. The same remark applies in 2.3 (line 342), where the right side is Tau Ceti's Poisson mixture of chi-squared laws: say that it has a density for `2a > 0`, or cite the determinacy of a law by its moment generating function instead.

## C02 — Twelve Checks point to scripts `notes/check_*.py` that are not in the roadmap folder

The Checks of 1.1, 1.2, 1.3, 2.1, 2.2, 2.3, 3.1, 3.2, 4.1, 4.2 and 4.3 end with a file name (`notes/check_gamma_wishart.py`, `notes/check_noncentral.py`, `notes/check_beta.py`, `notes/check_latent.py`, `notes/check_andreief.py`; first at line 146). The folder holds `README.md`, `Suggested.lean` and `metadata.toml` only, so a reader who looks for the script finds nothing. Either drop the file names (the Checks state the inputs fully enough to be recomputed, as this review did) or say where the scripts are published.

## C03 — *Scope and ownership* leaves the statistics "built from these laws" without owners, though roadmaps on main own them

The last item of "It does not own" (lines 604–606) lists Wilks' `Λ`, noncentral quadratic forms and Cochran's theorem, Hotelling's statistic and the von Mises–Fisher law, and names no roadmap. On main these are WilksLambdaAndMANOVA (Layers 2–3), NoncentralQuadraticFormsAndGeneralizedCochran (Layers 2–3), QuadraticFormsAndMultivariateTests (§§3.2–3.3) and CircularDataInference (Layer 1). A reader cannot tell from the README that these are planned work with owners. Name the four roadmaps in that item; no dependency arises, since nothing is consumed from them.

## C04 — The description lists as open pull requests four roadmaps that are on main

The description says "Related open roadmaps by others, not consumed and not named in the README: WilksLambdaAndMANOVA (#4351), NoncentralQuadraticFormsAndGeneralizedCochran (#4367), QuadraticFormsAndMultivariateTests (#3199) and CircularDataInference (#4682)". All four folders are on the base branch now. The text that would be right: "Related roadmaps on main, not consumed: WilksLambdaAndMANOVA, NoncentralQuadraticFormsAndGeneralizedCochran, QuadraticFormsAndMultivariateTests and CircularDataInference" (and, with C03 applied, "named in the README's scope section").

## C05 — The gamma law at unit scale is the measure that BesselFunctionsOfMatrixArgumentAndHankelTransforms declares as `laguerreWeight`, and the README does not say so

`gammaLaw 𝕜 m a (idH 𝕜 m)` unfolds to `(rieszMeasure 𝕜 m a).withDensity (ofReal (1^(−a) · exp(−tr X)))`, and the supplier's `Suggested.lean` declares `laguerreWeight 𝕜 m b` as `(rieszMeasure 𝕜 m b).withDensity (ofReal (exp(−tr X)))`, with the statement in its §5.3 that it is a probability measure for `b > r`. So the first conjunct of `gammaLaw_laplace` at `C = I` is a statement the supplier already makes about its own definition, under another name. Nothing is wrong, since this roadmap owns the law at every scale; but two names for one measure in two roadmaps that cite each other's sections will be formalised twice unless they are tied. One sentence in *Conventions* ("at `C = I` the gamma law is the Laguerre weight of BesselFunctionsOfMatrixArgumentAndHankelTransforms §5.3") is enough.

## N01 — `etr` has the opposite sign in two of the suppliers cited

*Conventions* (line 58) fixes `etr X = exp(−tr X)` and correctly says this is the convention of three suppliers. GaussAndConfluentFunctionsOfMatrixArgument and BesselFunctionsOfMatrixArgumentAndHankelTransforms write `etr(X) = exp(tr X)`, so the Kummer form in 4.2 (line 501) and the transform in the route of 2.1 (line 278) read with the opposite sign from the sections they cite (§3.2, §6.1; §2.1). The formulas are right in this README's convention; a clause in *Conventions* naming the two suppliers that differ would spare a reader the comparison.

## N02 — The prose targets are called headlines "of the same standing", yet all are statable with the definitions already in the file

The *Coverage* item (lines 99–101) and the module docstring say the thirteen prose items are headlines of the same standing as the thirteen stated ones. Every headline of the opening summary is stated in `Suggested.lean`; the prose items are corollaries and variants (the sum law is the first marginal of `map_sum_ratio_gammaLaw`, the largest root is `gammaLaw_coneInterval` at `T = tI`). Calling them corollaries and variants would describe the file more accurately than "of the same standing".

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 1.1 `gammaLaw_laplace` | `m=1` two points; `m=2` real and complex `C,S`; `m=0` | `0.19847`, `0.757858`; `0.0842144`, `0.0910181`; `m=0`: mass 1, both sides 1 | agrees |
| 1.1 `gammaLaw_real` | density at `X=[[1.1,.3],[.3,.6]]`; Tau Ceti density at `(2a,C/2)`, `(2a,C)`, `(a,C/2)` | `0.0688281452` both; controls `0.0059507683`, `0.1155857787` | agrees; `2^(ap)(det C/2^p)^a = det C^a` |
| 1.1 controls | drop `Δ(C)^(−a)`; real `h` in complex law | `0.092164`, `0.080890`; `1.491234`, `1.453476` | agree |
| 1.2 `wishartLaw_eq`, `wishartLaw_real` | `l=1,3` both fields; `l=0`; variance-1 control | `0.583967`, `0.352734`, `0.199143`, `0.043887`; `l=0`: Dirac, transform 1; control `0.42603`, `0.00695` | agrees (controls within Monte Carlo error) |
| 1.3 `integral_zonal_wishartLaw` | `m=2` zonal polynomials built from the copied `zonalAtOne`; `Σ_κ C_κ = (tr)^k` tested to `k=3` | `2.1883`, `4.1822`, `−4.3472`, `−12.1410`; control `−2.1736`, `−4.0470`; `[θ]_(1,1)=0` | agrees |
| 1.3 gamma moments | `κ=(2)`; `E Δ^s`, `s=.7+.4i` | `22.1456`; `1.83674+1.45573i`, `1.46939+0.84832i` | agrees |
| 2.1 `noncentralLaw_laplace` | `m=1` two points; `m=2` both fields; `𝒥` control; no-`etr(H)` control | `0.3209383695`, `0.1476679729`; `0.0702501`, `0.0722611`; `0.01534`, `0.01518`; `0.789381`, `1.798964` | agrees |
| 2.2 `map_noncentralGram` | `l=1,3` both fields; row integral by completing the square | `0.492398`, `0.302313`, `0.152016`, `0.035862`; control `0.938811`, `0.156317` | agrees; C01 on the route |
| 2.3 `noncentralLaw_real_one` | mgf `(1−2t)^(−k/2) e^(λt/(1−2t))` at `k=2a`, `λ=2H`, `t=−s/2` | `0.3209383695`, `0.1476679729`; controls `0.3799345911`, `0.2993124665`, `0.4785459302`, `0.1895853016` | agrees |
| 3.1 `map_sum_ratio_gammaLaw` | `Q = T₀^(−1/2)C^(−1/2)T^(1/2)`: `QQᴴ = I`, `U = QᴴU₀Q`; zonal moments | `0.5476`, `16.8`; `1.315971`, `−0.742394`, `1.087761`, `−0.473862` | agrees at every common scale |
| 3.2 `map_ratio_gammaLaw` | `E V = a E Y⁻¹`, `E Δ(V)` | `0.7667`, `0.9200`; `0.3943`, `0.3417`; same `Q` argument fails since `V₀` depends on `Y₀` | agrees; unit scale needed |
| 4.1 `lintegral_eigvals_gammaLaw` | `c_2/2!`; kernel by series and closed form; mass and `E e^(−.3 tr X)` by quadrature, `C=diag(1,2)`; `m=0,1` | `π/2` both; `0.0820848613`, `0.0807437332`; mass `1.0000000000` both; `0.1855471678` both | agrees; wrong-`C` control `2^(−4.6)=0.0412` |
| 4.2 `gammaLaw_coneInterval` | `m=1`; `m=2` series both fields; `t=5` by series, by Kummer form and by quadrature of 4.1 | `0.2472395399`, `0.6681982858`; `0.750541`, `0.644374`; `0.676658`, `0.623137` three ways; control `0.322854`, `0.111033` | agrees |
| 4.2 complex unit scale | Andréief determinant against `₁F₁` series | `0.7545498659`, `0.0763757889` both; product control `0.92832899`, `0.31804765` | agrees |
| 4.3 `integral_exp_projection` | `l=2,m=1` closed forms `e^(tr B/2) I₀`, `(e^λ₁−e^λ₂)/(λ₁−λ₂)`; `m=l`; `m=0`; `m>l` | `2.602151`, `2.574720`; `4.953032` both; `1`; `m>l` gives `e^(tr B)`, so `m ≤ l` needed | agrees; control `1.634385`, `1.882000` |
| JackIntegralTransforms §2.2 at `λ=0` | exponent `μ−μ₀−1` at `k=θ`, `μ=a` | `a−θ(m−1)−1 = a−h` | agrees |
| GaussAndConfluent §6.1 hypotheses | parameters `(h, a+h)` | `h = 1+r > r`, `c−a = a > r` | covered |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | GammaBetaAndLaplaceIntegralsOnMatrixCones Conventions, §3.5 | yes | yes | 21 definitions identical to its Lean file |
| Conventions | ZonalPolynomialsOfMatrixArgument Conventions | yes | yes | 13 definitions identical |
| Conventions | HypergeometricFunctionsOfMatrixArgument Conventions, §2.1 | yes | yes | `hgWeight`, `pfqTerm`, `pfq`, `pfqTwo` identical |
| Conventions | RieszDistributionsAndFractionalIntegralsOnMatrixCones §2.1, §5.1 | yes | yes | `rieszDensity`, `gramH`, `gramMeasure` identical |
| Conventions | BesselFunctionsOfMatrixArgumentAndHankelTransforms §1.1, §4.1 | yes | yes | `besselI`, `rieszMeasure` identical |
| 1.1 | GammaBeta §2.1 | yes | yes | `coordVolume ℝ m` is the symmetric Lebesgue measure |
| 1.1 | GammaBeta §2.2 | yes | yes | congruence factor `|det C|^(2h)` |
| 1.1 | GammaBeta §3.1 | yes | yes | gamma integral; `coneGamma ℝ` is Tau Ceti's |
| 1.1 | GammaBeta §4.1 | yes | yes | densities on both sides |
| 1.1 | GammaBeta §4.3 | yes | yes | tube transform of `Δ^(a−h)` |
| 1.1 | StandardDistributions §6.4 | yes | yes | convolution at a fixed scale |
| 1.2 | Riesz §5.1 | yes | yes | Gram measure, rank, support, density for `j ≥ m` |
| 1.2 | Riesz §5.2 | yes | yes | transform `Δ(S)^(−a)` at `S = C⁻¹ + S` in the cone |
| 1.2 | StandardDistributions §6.4 | yes | yes | agreement for `l ≥ m`, exact rank |
| 1.3 | Zonal §3.3 | yes | yes | `|Φ_κ| ≤ c^|κ|` |
| 1.3 | Zonal §5.4 | yes | yes | at `S = C⁻¹` |
| 1.3 | GammaBeta §3.1 | yes | yes | |
| 1.3 | StandardDistributions §§6.4, 6.5 | yes | yes | mean; determinant moments |
| 2.1 | Bessel §2.1 | yes | yes | `𝓘_b` form, every self-adjoint `Y` |
| 2.1 | Zonal §4.2 | yes | yes | `C_κ ≥ 0` on positive semidefinite arguments |
| 2.2 | GammaBeta §4.1 | yes | in part | C01 |
| 2.2 | GammaBeta §3.5, Bessel §2.3 (route) | yes | yes | |
| 2.3 | GammaBeta §4.1 | yes | in part | C01 |
| 3.1 | GammaBeta §2.2, §3.2 | yes | yes | |
| 3.1 | Zonal §5.5 | yes | yes | |
| 3.2 | GammaBeta §§2.2, 3.1, 3.2, 3.3 | yes | yes | |
| 4.1 | GammaBeta §2.4 | yes | yes | constant on the decreasing chamber |
| 4.1 | Hypergeometric §2.2, §3.2 | yes | yes | orbital integral for all self-adjoint `X, Y` |
| 4.1 | RandomMatrices §5.3, §5.4 | yes | yes | Vandermonde convention `∏(aⱼ−aᵢ)` matches |
| 4.1 | JackIntegralTransforms §2.2 | yes | yes | positivity of `J_k` is its §1.2 |
| 4.2 | GammaBeta §2.2 | yes | yes | |
| 4.2 | Hypergeometric §4.2 | yes | yes | `b = h > r` |
| 4.2 | GaussAndConfluent §3.2, §6.1 | yes | yes | N01 on the sign of `etr` |
| 4.2 | RandomMatrices §8.2 | yes | yes | |
| 4.3 | Hypergeometric §2.3, §3.2 | yes | yes | bordering one zero at a time |
| 4.3 | Bessel §2.3 | yes | yes | |

- Source locators checked against the text: 0 of 25 (no cited source could be read).
- Library declarations opened at the pin: 13 in Tau Ceti (`Probability/Distributions/Wishart/{Basic,Nonsingular,Transforms,CharFun,Agreement,Determinant,Moments}.lean`, `NoncentralChiSquared/{Basic,Transforms,Gaussian}.lean`), all present under the names the README gives; 5 Mathlib declarations by the file's own `#check` lines.
- Cross-roadmap citations resolved: 36 rows above, 6 suppliers at their open heads and 3 on main; 40 copied definitions compared token for token with the owners' Lean files, all identical.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean`, 13 `sorry` warnings, no error, no `set_option`, no sorry'd data.
- Signatures: the elaborated types of the 61 declarations show no lost binder; the 13 theorem signatures were compared with their README statements, no difference. The one-tactic probe was decided by reading: no theorem restates a definition or follows from one library lemma.
- Downstream use: noncentral Wishart law of a shifted Gaussian sample, 4 clauses: Gaussian matrix → `gaussMatrix`; `l ≥ m` → hypothesis; density with `₀F₁` → `noncentralLaw` (Bessel §1.1, §4.1); identification → 2.2 (`map_noncentralGram`).
- Downstream use: largest-root law of a gamma matrix, 3 clauses: law → `gammaLaw` (1.1); event `X < tI` → `coneInterval` (GammaBeta Conventions); value → 4.2 (`gammaLaw_coneInterval`, Hypergeometric §4.2). Downstream use: independence of sum and ratio, 3 clauses: product law → Mathlib `Measure.prod`; symmetric root → `sqrtConj`, `hermInv`; laws → 3.1 (`map_sum_ratio_gammaLaw`).

Overlap check: read WilksLambdaAndMANOVA, QuadraticFormsAndMultivariateTests, NoncentralQuadraticFormsAndGeneralizedCochran (main) and GammaBetaAndLaplaceIntegralsOnMatrixCones, RieszDistributionsAndFractionalIntegralsOnMatrixCones, ZonalPolynomialsOfMatrixArgument, HypergeometricFunctionsOfMatrixArgument, BesselFunctionsOfMatrixArgumentAndHankelTransforms (open); the unit-scale gamma law is shared with the Bessel roadmap's `laguerreWeight` (owner of the law at every scale: this roadmap; C05); the Laguerre and Jacobi eigenvalue laws at natural parameters are RandomMatrices §5.3 (owner: RandomMatrices, cited); the three statistics roadmaps share nothing. Ownership against the other open pull requests was checked with the search over their heads for the noncentral, beta, Bingham and largest-root laws: no other owner.

Source independence: 0 passages compared with 0 sources, since none of the seven cited texts could be read; largest share Muirhead, 12 of 25 locators; contents of Muirhead not opened; by the README's own locators Layer 1 draws on its §§3.2 and 7.2, Layer 2 on §10.3, Layer 3 on §3.3 and Layer 4 on §§3.2 and 9.7, which is not a run of chapters in order.

Research link: Layers 1–4 state the Wishart, noncentral Wishart, matrix beta and latent-root laws of Constantine (1963), James (1964) and Muirhead (1982) for real and complex fields; the Laguerre and Jacobi ensembles of Forrester (2010) and the Bingham laws of Chikuse (2003) are their special cases. Rests on the README's sources and its downstream section.

## Not verifiable

- Muirhead 1982 (Theorems 3.2.1, 3.2.3, 3.2.18, 3.3.1, 9.7.1, 10.3.2, 10.3.3, Corollaries 7.2.8, 7.2.11, 9.7.2; pp. 85–444): the publisher's page refuses access; no open copy found by the sources service.
- Constantine 1963 ((34), (37), Theorem 4, p. 1278) and James 1964: the journal's landing pages give no readable file.
- Gupta–Nagar 1999 (Theorems 5.2.4, 5.2.5, pp. 168–169), Forrester 2010 (Propositions 3.2.2, 3.2.7, 3.6.1), Chikuse 2003 ((2.3.1), (2.3.3), (2.3.22)), Mathai–Provost–Haubold 2022 ((5.2a.4), (5.2a.5), (5.3a.6), (5.3a.7), §5.3.1): no legal copy reached; the publishers' prefixes are not resolved and the preprint search was refused at the time of the review.
- The translation of the noncentrality between Muirhead, Constantine and this roadmap (2.1, general scale): the algebra `H = C^(−1/2) MᵀM C^(−1/2)` at `C = 2Σ` was recomputed; the two sources' own normalizations were not read.

## Source issues

- none

## For the human reviewers

- Not tested: Muirhead 1982 carries 12 of the 25 source locators and could not be read, nor could any other cited source; neither the wording nor the arrangement was compared with a source text.
- Licence: the README credits lean-SFMAT (the pull request author's project, Apache 2.0, commit `5b4696c`); its `SFMAT/Distributions/Transforms.lean` uses the names `detPow`, `dimDivRank`, `sqrtConj` that `Suggested.lean` also uses; theorem names and statements differ.
