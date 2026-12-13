# Review of HypergeometricFunctionsOfMatrixArgument (pull request #5654 at 6a5ba7b)

**Verdict:** needs changes

**Summary.** Changes are needed, both to sentences outside the stated theorems: the summary says the series diverges everywhere outside its regions of convergence, which is false on the sphere of spectral radius `1` when `p = q + 1`, and the negative control of 4.4 says the unrescaled function has no limit at any `X ≠ 0`, while at negative arguments it tends to `0`. The five remarks of the previous review are all repaired, every theorem survived its degenerate cases, and every numerical Check that can be recomputed from the series at `m ≤ 2` agrees with the README in both fields. There are two small corrections and two format notes. Only Koev–Edelman could be read; the locators into the other five sources are unverified and are flagged to the human reviewers.

## R01 (P2) — The summary says the series diverges outside its regions of convergence, but for `p = q + 1` it can converge absolutely at spectral radius `1`

The summary (README line 11) says, after naming the open ball for `p = q + 1`, "it diverges outside these regions", and *How to read the build* (line 41) says Layer 2 proves "its region of absolute convergence, divergence outside it". A reader takes from this that `PFQRegion` is exactly the set where the series converges; it is not, and the companion roadmap states the opposite at one boundary point.

At `m = 1`, `₂F₁(1, 1; 3; 1)` has terms `(1)_k (1)_k/((3)_k k!) = 2/((k + 1)(k + 2))`, which sum to `2`; the argument has spectral radius `1`, so it lies outside the region, and the series converges absolutely there. For general `m`, GaussAndConfluentFunctionsOfMatrixArgument §2.1 states absolute convergence of `₂F₁(a, b; c; I)` when `Re(c − a − b) > θ(m − 1)`. A terminating series with `p = q + 1` and spectral radius above `1` is a second exception that the sentence does not make. The body is right: the Divergence bullet of 2.1 and `not_summable_pfqTerm` claim divergence only for spectral radius greater than `1`, with no upper parameter a nonpositive integer.

The smallest change is to make the two sentences say what 2.1 proves: for `p = q + 1` a non-terminating series diverges when the spectral radius exceeds `1`, and on the sphere of radius `1` convergence depends on the parameters and is not treated here. The docstring of `PFQRegion` in `Suggested.lean` ("The region of absolute convergence", line 238) would then read "a region on which the series converges absolutely".

## R02 (P2) — The negative control of 4.4 is false: without the rescaling the function does have a limit at negative arguments

The Check (README lines 575–576) says "without the rescaling, `₂F₁(0.7, c; 1.9; X)` has no limit as `c → ∞` at `X ≠ 0`". A Check is meant to be a statement an implementer can test a wrong definition against; this one fails for the right definition.

At `m = 1`, `x = −1/2`, exact summation of the series gives `0.520134, 0.343132, 0.110712, 0.067953, 0.041766` at `c = 5, 10, 50, 100, 200`; the last agrees with the asymptote `Γ(1.9)/Γ(1.2) · (c/2)^(−0.7) = 0.041701`, so the limit is `0` (Pfaff's transformation followed by the confluent asymptotics). At `m = 2`, `X = diag(−0.5, −0.3)`, the values at `c = 2, 5, 10, 20` are `0.612, 0.322, 0.138, 0.048` over `ℝ` and `0.611, 0.296, 0.099, 0.021` over `ℂ`. Only the degree-one term is unbounded, and only when `tr X ≠ 0`; at the `X = diag(1.7, −0.9)` of the Check above it the unrescaled `₂F₁` is outside its region altogether.

The smallest change is to state what the degree-one term shows: without the rescaling the limit is not `₁F₁(0.7; 1.9; X)`, since the degree-one term `0.7 c tr X/1.9` is unbounded when `tr X ≠ 0`; for instance at `m = 1`, `x = 1/2`, the values are `4.92`, `58.3` and `7.9·10¹²` at `c = 5, 10, 50`.

## C01 — The description says divergence is stated at every argument outside the region

The description's sentence "Divergence is stated at every self-adjoint argument outside the region (`not_summable_pfqTerm`)", and its opening "the region of absolute convergence with divergence outside it", describe more than the head states, for the reason of R01: the theorem covers `X ≠ 0` when `p ≥ q + 2` and spectral radius greater than `1` when `p = q + 1`, with no upper parameter a nonpositive integer, and says nothing at spectral radius `1`. The text that would be right: "Divergence is stated at every nonzero self-adjoint argument when `p ≥ q + 2` and at spectral radius greater than `1` when `p = q + 1`, for non-terminating series."

## C02 — The module docstring of `Suggested.lean` calls the prose corollaries "the other headlines"

Lines 14–15 of `Suggested.lean` say the file "is not an exhaustive acceptance test: the other headlines of the README are targets of the same standing, stated in prose". The README's Conventions call the same statements "the corollaries stated in prose". A reader of the docstring concludes that headline theorems statable at the pins were left out; the ones I wrote out are corollaries or boundary values (`₁F₀(a; X) = Δ(I − X)^(−a)` elaborates in two lines against the file's definitions and is the supplier's binomial series unfolded), which rightly stay in the README. Use "corollaries" in the docstring, as the README does.

## N01 — The route of 4.1 uses 1.3, which its *Needs* line does not list

The bound `(m Re a)_k ‖S⁻¹‖^k` in the route of 4.1 is cited there to 1.3; the *Needs* line lists 2.1 and 2.4 only (1.3 is reached through 2.1). Listing 1.3 would make the line complete.

## N02 — The stability statement of 2.3 is a statement about zonal polynomials

`zonal_padZero` mentions no object of this roadmap. A sentence saying that it belongs with ZonalPolynomialsOfMatrixArgument (its Layer 6, next to the branching rule it is proved from) and is stated here because that roadmap is not on main would tell a reader why it is here, as 5.1 already does for the alternant form.

## Questions for the author

- 2.1 says that Gross–Richards, Theorem 6.3 and 6.9, print the case `p ≥ q + 2` as `p > q`, and 2.4 says that Faraut–Korányi, §XV.1, p. 318, claim finiteness whenever an upper parameter is a zero of some `(a)_κ`. The mathematics the README states in their place is right (recomputed: `₁F₀(1/2; diag(0.5, −0.3)) = 1.24034735 = 0.65^(−1/2)`, not terminating), but neither text could be read. Can you confirm both from the printed pages?
- 5.2 and 1.3 still carry no locator. The determinant formula is proved in the README and holds numerically, so nothing depends on it; if it is taken from the literature (I recall, but could not open, Khatri 1970 and Gross–Richards, J. Approx. Theory 1989), a locator would complete 5.2.

## Verified sound

Earlier findings, at this head. R01 (divergence only at semidefinite arguments): repaired; `not_summable_pfqTerm` (lines 335–340) has no semidefiniteness hypothesis and the bullet of 2.1 reads "at every self-adjoint `X ≠ 0` when `p ≥ q + 2`, and at every self-adjoint `X` with spectral radius greater than `1` when `p = q + 1`, semidefinite or not". C01 (pointers to scripts): repaired; no such pointer remains. C02 (ownership given to roadmaps that do not exist): repaired; *Scope* now names GaussAndConfluentFunctionsOfMatrixArgument, whose §2.1 and Layer 1 exist at its open head, and says Bessel functions and matrix-variate distributions "are outside this roadmap". C03 (rank one against the Conventions): repaired; Conventions lines 87–92 list the rank-one statement among the three exceptions with its reason. N01 (unused measurable-space binders): repaired; `sum_shiftedFactorial_zonalAtOne` now has `𝕜` explicit and no such binder (elaborated type read).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 admissibility | `θ=1/2, m=2, b=1/2`; `θ=1, b=1`; `m=0` | `[1/2]_(1,1) = (1/2)(0) = 0`; `[1]_(1,1) = 1·0 = 0`; `m=0`: all three clauses vacuous, true | holds | none |
| 1.2 box update | `θ=1/2, A={7/3,−2}, B={5/2}, κ=(2,1,0)`; zero denominator | weight `−110/27`; factors `−17/12`, `−8/3` give `935/162`, `880/81`; `x/0=0` makes both sides `0` | holds | none |
| 1.2 against Koev–Edelman (3.5) | `c = −(i−1)/α + κᵢ − 1`, one-based | equals `κᵢ − θ i` zero-based before the box is added (KoevEdelman2006 lines 319–341) | supported | none |
| 1.3 degree sums | `m=2`, `a=7/3`, `k ≤ 8`, both fields, exact; `m=1`; `m=0`; `k=2` by hand | `Σ [a]_κ C_κ(I) = (2a)_k` in all 18 cases; `k=2`: `8a(a+1)/3 + 4a(a−1/2)/3 = 2a(2a+1)`; `m=0`: `1`, then `0 = (0)_k` | holds | none |
| 1.3 counts, control | `m=2,3,4,12` at `k ≤ 12`; control `k=3` | `m=3`: `1,1,2,3,4,5,7,8,10,12,14,16,19`; `p(12, ≤4) = 34`, `p(12) = 77`; `1295/162` against `2380/81` | holds | none |
| 2.1 convergence | `₂F₁(0.7,1.3;2.1;diag(0.8,−0.6))`, `|κ| ≤ 20, 40, 60` | ℝ `1.4505510, 1.4513834, 1.4513885`; ℂ `1.4050203, 1.4057286, 1.4057328` | holds | none |
| 2.1 route bounds | `|a−θi+j| ≤ c−θi+j`; ratio bound; exponents | needs `i ≤ m−1`; `(c′+j)/(j−β−r) = 1+(c′+β+r)/(j−β−r)`; `m(c′+β+r) = 9.4, 11.4` at `b=−2.7` | holds | none |
| 2.1 divergence | one-row terms, `k=10,20,40,60,120`; generating function at `x=(3/7,−2)` exact to `t⁵` | `diag(1.2,−0.5)`: `0.33,1.0,19,460,1.2e7` (ℝ); `diag(1.1,−1.1)`: `0.23,0.30,0.97,4.2,600`; `₃F₁` at `diag(0.1,−0.1)`: `8.6e4, 4.4e18, 1.1e75` | holds | none |
| 2.1 boundary of the region | `m=1`, `₂F₁(1,1;3;1)` | terms `2/((k+1)(k+2))`, sum `2`, at spectral radius `1` | summary overclaims | R01 |
| 2.2 degree expansion | degrees 0, 1; `m=0`; `₀F₀`; `₁F₀(0.7;0.45I)`; product control | `1`; `0.0866667`; `m=0`: `0 = 0`; `1.22140276 = e^0.2`; `2.30936317 = 0.55^(−1.4)`; `1.64848`, `1.67546` against `1.63453` | holds | none |
| 2.3 bordering and rank one | `m=0`; `C_(2)(I₃), C_(2)(I₂)`; rank one at `2.5`, `−0.8`, `−3`; rank two | `0^k` both sides; `5`, `8/3`; `2.67958258`, `0.76533540`, `−0.04963147` equal to the scalar series; `2.97785` against `3.28088` | holds | N02 |
| 2.3 scalar function | `Complex.generalizedHypergeometric`, `p ≤ q` and `p = q+1`, real `|x| < 1` | `∏Γ(b)` times Mathlib's series, or the principal continuation, equal to the series on the ball (`1 − x` in the slit plane) | conversion as stated | none |
| 2.4 termination | `κ₀ > N`; `[−2]_(2,2)`, `θ=1/2`; `a=−1/2`, `m=2` | factor `−N+N = 0`; `7.5 ≠ 0`; `[−1/2]_κ ≠ 0` for all `κ₁ ≤ 1`, infinitely many | holds | none |
| 3.1 two-argument series, averaging | `₁F₁(0.7;2.3)` at spectra `(3,1),(1,−2)` and `(4,1),((−1±√13)/2)`; `₂F₁` pairs | `1.14718195` (ℝ), `2.69422830` (ℂ); `1.12848283`, `1.01297093`; radii products `6`, `9.21`, `0.656`, `0.503`; control `2.32876`, `12.15586` | series side holds; quadrature not rerun | none |
| 3.2 orbital integral | README pairs; HCIZ at `m=2`; `m=0` | series `1.26933758` (ℝ), `8.08868134` (ℂ); determinant `8.08868134`, and `0.97352667` at the real pair; `1 = 1` | holds | none |
| 4.1 Laplace | spectra of `S⁻¹Y`; `p=q=0`; `−Y` semidefinite; `m=1` | `0.2106458` (ℝ), `−0.1012152` (ℂ); `8.8291`, `18.8291`; `0.64963`, `0.56165`; `0.10301`, `0.05909`; controls `0.5467`, `0.5129`, `0.82888`, `0.81284` | right sides hold; Monte Carlo not rerun | N01 |
| 4.2 beta | `₂F₂(0.7,2;1.9,5;Y)`; admissibility of `a+b`; `m=0` | `1.0021205` (ℝ), `1.0131881` (ℂ); controls `1.05807`, `1.10948`; `Re(a+b)−θi > θ(m−1) ≥ 0`; `1 = 1` | holds | none |
| 4.3 two-argument Laplace | `₁F₁(a;1.7;S⁻¹,Y)`; `S` for `S⁻¹`; `Y = I` | `0.5740202` (ℝ), `0.0841513` (ℂ); controls `0.3670`, `−0.4842`; reduces to 4.1 | holds | none |
| 4.4 confluence | `c=10,100,1000`; factor bounds | upper `1.7302, 1.6429, 1.6353 → 1.6344471` (ℝ), `1.8654, 1.7902, 1.7838 → 1.7830484` (ℂ); lower `1.3341, 1.4140, 1.4281` and `1.3510, 1.4163, 1.4284 → 1.4298620` | holds | none |
| 4.4 negative control | `m=1`, `x=∓1/2`; `m=2`, `diag(−0.5,−0.3)` | `x=−1/2`: `0.5201, 0.3431, 0.1107, 0.0680, 0.0418 → 0`; `x=1/2`: `4.92, 58.3, 7.9e12`; `m=2`: `0.612, 0.322, 0.138, 0.048` | Check false | R02 |
| 4.5 Gauss sum | `m=2`, `b=7/3`, `c=17/5` and `−3/4`, `N ≤ 3`, exact; `m=0` | `16/261`, `4/459`; `−246605/243`, `−239575/729`; `N=3`: `536176/155830311`, `707296/2064884481`; control `256/2601`; `1 = 1` | holds | none |
| 4.5 gamma recurrence | `θ=1/2`, `m=2,3` | `[7/3]_(2,2) = 6545/162`; `θ=1`: `1960/81`; `(5/2)_3 (2)_3 (3/2)_3 = 12403.125`; controls `60.494`, `61046.63` | holds | none |
| 5.1 alternant form | `κ=(2,1)`, `m=3`; `m=1`; real control at `κ=(2)`, `x=(3/7,−2,5/3)` | `H=3`, `3!·8/3 = 16`; `k! x^k` both sides; `2·(2048/441)(4862/441) = 19914752/194481` against `2·(1537/441)(4862/441) = 14945788/194481` | holds | none |
| 5.2 determinant formula | `m=2`, `x=(0.3,−0.45)`, seven parameter sets; `₀F₀`, `₁F₀` by hand | `(0.7;2.3)`: `0.72794141` both sides; `0.64553098`, `0.74222407`, `0.73133066`, `0.69229014`, `0.74021500`, `0.75932456`; controls `0.72319`, `0.72491`; `₁F₀`: `(x₁−x₂)∏(1−xᵢ)^(−a)` both sides | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 1.2 | ZonalPolynomialsOfMatrixArgument *Conventions* | yes (open, new folder) | yes | 13 definitions compared with its Lean file, verbatim |
| 1.3, 2.1, 2.2, 4.5 | ZonalPolynomialsOfMatrixArgument §5.3 | yes | yes | every complex `a`, `−I < X < I`; finite form at every `X` |
| 2.1, 3.1, 4.1, 4.3 | ZonalPolynomialsOfMatrixArgument §3.3 | yes | yes | `|Φ_κ(X)| ≤ c^|κ|` on `−cI ≤ X ≤ cI` |
| 2.3, 5.1 | ZonalPolynomialsOfMatrixArgument §4.1 | yes | yes | diagonal values; Schur form as a prose remark there |
| 2.1, 2.2, 4.1, 4.3 | ZonalPolynomialsOfMatrixArgument §4.2 | yes | yes | trace sum, sign on semidefinite matrices, exponential expansion |
| 3.1 | ZonalPolynomialsOfMatrixArgument §5.1 | yes | yes | `X` semidefinite, `Y` self-adjoint |
| 4.1, 4.3 | ZonalPolynomialsOfMatrixArgument §5.4 | yes | yes | `S` in the cone, `Re a > θ(m−1)`, every `Y` |
| 4.2 | ZonalPolynomialsOfMatrixArgument §5.5 | yes | yes | `Re a, Re b > θ(m−1)`, every `Y` |
| 2.3 | ZonalPolynomialsOfMatrixArgument §6.2 | yes | yes | sum over `interlacing κ` |
| Conventions | GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions* | yes (open, new folder) | yes | 16 definitions and the instance, verbatim |
| 4.5 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes | yes | one-step recurrence off the points `θ(j−1)` |
| 4.2, 4.5 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2 | yes | yes | vector beta integral, scalar case used |
| 2.2, 3.2 (prose), Scope | JackIntegralTransforms §1.2 | yes (main) | yes | `J_k` expansion with `C_λ(1^n)`; `₁F₀` on `Σ|wᵢ| < 1` |
| 3.2 (prose) | RandomMatrices §5.4 | yes (main) | yes | HCIZ with `c_n = 1!⋯(n−1)!`, at `t = 1` |
| 5.1 (prose), 5.2 | SymmetricFunctions §3.2 | yes (main) | yes | hook-content formula |
| 2.1, 2.4 (Checks) | SpecialFunctionsGeneralizedHypergeometric §1.1 | yes (main) | yes | Checks only |
| 4.4 (Check) | SpecialFunctionsGeneralizedHypergeometric §2.1 | yes (main) | yes | Check only |
| 4.5, Scope, Downstream | GaussAndConfluentFunctionsOfMatrixArgument §2.1, Layer 1 | yes (open, new folder) | yes | named as owner and consumer, not consumed; it disowns the terminating sum |
| Scope | EuclideanJordanAlgebras | yes (main) | yes | owner of the abstract cones, not consumed |

Downstream use: the series `pFq(A; B; X)` on its region (summary; consumed by GaussAndConfluentFunctionsOfMatrixArgument), 5 clauses: carrier `Herm 𝕜 m` → GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; `C_κ` → ZonalPolynomialsOfMatrixArgument *Conventions*; coefficients → `hgWeight`, 1.2; admissibility → 1.1; region and absolute convergence → `PFQRegion`, 2.1.

Downstream use: the Laplace pair `₁F₁ → ₂F₁` of the consumer (4.1), 6 clauses: `d_*X`, `Δ(X)^b`, `Γ_m` → GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*; `X^(1/2) Y X^(1/2)` → `sqrtConj`; `Re b > θ(m−1)` → stated; `Y` semidefinite below `S` → stated case of 4.1; integrability → conjunct; value → `laplace_pfq`. Written in a scratch copy and proved from `laplace_pfq` in one term; it elaborates, with no hypothesis beyond the README's.

Downstream use: the determinant formula (5.2; latent-root densities), 4 clauses: `diag(x)` → `TauCeti.selfAdjointDiagonal`; scalar `F` → `Complex.generalizedHypergeometric`; admissibility at `θ = 1` → 1.1; region → stated.

Overlap check: read ZonalPolynomialsOfMatrixArgument, GaussAndConfluentFunctionsOfMatrixArgument, GammaBetaAndLaplaceIntegralsOnMatrixCones, RieszDistributionsAndFractionalIntegralsOnMatrixCones, SpecialFunctionsGeneralizedHypergeometric; `₀F₀ = exp tr` and the binomial series `₁F₀`: ZonalPolynomialsOfMatrixArgument §§4.2, 5.3 (prose here); the Gauss sum at `I`: GaussAndConfluentFunctionsOfMatrixArgument §2.1, the terminating case here (4.5), each disowning the other's; the scalar `pFq`: SpecialFunctionsGeneralizedHypergeometric and Tau Ceti; the kernel `J_k`: JackIntegralTransforms §1.2; nothing else shared.

Source independence: 6 passages compared with 1 source (Koev–Edelman: statement and route of 1.2, the count remark of 1.3, the convergence sentence of 2.1, the truncation of 2.2, the docstring of `hgWeight_addBox`, the last item of *Beyond*), none shared beyond the formulas; largest share Muirhead, 17 of 46 locators; its text and contents page could not be read; by the README's own locators its §7.3 is spread over Layers 1 to 4 and Layers 1 and 5 rest on other sources, so no one-to-one mapping is visible.

Research link: The targets are the hypergeometric functions of matrix argument of Constantine (1963), Muirhead (1982), Gross–Richards (1987) and Faraut–Korányi (1994), with the coefficient update of Koev–Edelman (2006), used for noncentral Wishart and latent-root laws and the Harish-Chandra–Itzykson–Zuber integral (Forrester 2010); rests on the README's sources, and on Koev–Edelman as read.

- Source locators checked against the text: 7, all in Koev–Edelman (arXiv:math/0505344v1): (1.2) KoevEdelman2006 line 65, (1.4) line 116, the convergence sentence lines 132–133, Lemma 3.1 and (3.5) lines 319–341, Algorithm 4.1 line 516, (4.2) line 558, Algorithm 4.2 line 565.
- Library declarations opened at the pin: `Complex.generalizedHypergeometric`, `Complex.regularizedGeneralizedHypergeometric` (`TauCeti/Analysis/SpecialFunctions/GeneralizedHypergeometric/Basic.lean`), `TauCeti.alternant`, `schurPoly_mul_alternant`, `YoungDiagram.betaNumber`, `det_mul_transpose_eq_sum_plucker_mul`, `selfAdjointDiagonal`, `selfAdjointConj`, `selfAdjointConjugate`, `haarProb`; Mathlib `Complex.regularizedHGFunCoeff`, `regularizedHGFunCoeff_add_one`, `radius_regularizedHGFunSeries_eq_top`, `radius_regularizedHGFunSeries_eq_one`, `Nat.Partition.hasProd_powerSeriesMk_card_restricted`.
- Cross-roadmap citations resolved: 19 (table above); the 29 copied definitions and the instance agree with the two siblings' Lean files at their heads.
- Automatic checks: the targeted build passes; no change outside the folder; the dependency check prints `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: a scratch copy elaborates with `sorry` as the only warning of the 22 theorems; the elaborated types of `sum_shiftedFactorial_zonalAtOne`, `not_summable_pfqTerm` and `pfq_rankOne` were read against the README, and the listing of the other elaborated types shows no lost binder.
- One-tactic probe: each of the 22 theorems was tried with `rfl`, `simp` and `infer_instance`; none closes. Nothing is padding.
- Headlines: 22 in the README with a Lean name, 22 in the file; none declared not statable (C02 on the docstring's wording).
- Duplication by object: the pinned Tau Ceti and Mathlib have no zonal polynomial or hypergeometric series of matrix argument; no other roadmap, on main or open, states `pFq` of matrix argument.

## Not verifiable

- Muirhead, *Aspects of Multivariate Statistical Theory* (sampled targets 1.1, 2.1, 2.3, 2.4, 3.1, 3.2, 4.1–4.5): no legal copy; the publisher's page refuses access.
- Gross–Richards 1987 (1.1, 2.1, 4.1, 4.2), including the README's remark on Theorem 6.3 and 6.9: the journal's page refuses automated access.
- Faraut–Korányi, *Analysis on Symmetric Cones* (1.1, 2.1, 2.4, 4.1, 4.2), including the README's remark on §XV.1, p. 318: no legal copy.
- Forrester, *Log-Gases and Random Matrices* (2.3, 3.2, 4.4, 4.5, 5.1): no legal copy found.
- Constantine 1963 (2.4): the open repository's page gave no text.
- Koev–Edelman: read in the arXiv version; the printed pages 834, 837, 839 and 840 were not seen (they are consistent with a 14-page article starting on p. 833).
- 1.3, 5.2, the stability statement of 2.3 and the lower limit of 4.4 carry no locator; they were checked by computation and by their routes.
- The quadratures over `K` of 3.1 and 3.2, the Monte Carlo means of 4.1–4.3, the `m = 3` values of 2.3, 4.5, 5.1 and 5.2 and the comparison table of 2.1 (`7.48`, `8.20`) were not rerun; the series values they are compared with were recomputed at `m = 2`.

Automatic checks set aside as false positives: a section comment in `Suggested.lean` was reported as having no declaration under it; it heads the block of `#check` lines that pin the library declarations the README names, which is what it announces.

## Source issues

- **Misprint** in KoevEdelman2006 at §1, the sentence after (1.4), printed p. 834 (read in arXiv:math/0505344v1, p. 2): the source says the series converges for every argument when `p ≥ q`; it should be `p ≤ q`; affects nothing.

## For the human reviewers

- Not tested: Muirhead has the largest share of the locators (17 of 46) and could not be read, nor could Gross–Richards, Faraut–Korányi, Forrester or Constantine; wording and arrangement were compared with Koev–Edelman only.
- Licence: `pfq` and `pfqTerm` in `Suggested.lean` share their names with `SFMAT/Hypergeometric/Basic.lean` of lean-SFMAT (Apache 2.0, the pull request author's own repository, named in the README's *Prior formalization*); that file was not opened in this round.
