# Review of ZonalPolynomialsOfMatrixArgument (pull request #5621 at 43b436f)

**Verdict:** needs changes

**Summary.** Changes are needed, both in the proof routes that this head adds to 6.1: the Pieri formula is routed through interpolation Jack polynomials, which no layer, supplier or library provides, and the dual Cauchy expansion is deduced from an eigen-equation whose eigenvalue does not separate partitions. The statements themselves hold: the branching rule, the Pieri formula, the dual Cauchy expansion and the numerical Checks were recomputed exactly, and both findings of the previous review are repaired. There are two small corrections and three format notes. Only Koev–Edelman could be read; the locators into Faraut–Korányi, Muirhead, Gross–Richards, Forrester and Takemura are unverified and are flagged to the human reviewers.

## R01 (P2) — The route of the Pieri formula evaluates at the vanishing points of interpolation Jack polynomials, which nothing in the roadmap, its suppliers or the pinned libraries constructs

An implementer of the Pieri formula (and so of the branching rule, whose route uses it) finds that the step which determines the coefficients rests on a theory nobody builds: the existence and uniqueness of the interpolation polynomials, their top homogeneous part, and their vanishing at partitions.

In the proof route of 6.1 (lines 836–837): "the coefficients are found by evaluating at the vanishing points of the interpolation (shifted) Jack polynomials". These polynomials occur nowhere else in the README; the `*Needs:*` line of 6.1 lists 4.1, MacdonaldPolynomials §3.1 and JackIntegralTransforms §1.1a (the one-box case, "for comparison"); a search of every roadmap on main and at the open heads for interpolation or shifted Jack polynomials finds this sentence only; the pinned Tau Ceti and Mathlib have no Jack polynomial of any kind. The statement itself is sound: with the definitions of `verticalStrips` and `pieriCoeff` as written, `e_r P_μ = Σ ψ′_λ/μ P_λ` holds exactly in 592 cases (`α ∈ {2, 1, 3/2, 1/3}`, `m ≤ 4`, `|μ| ≤ 4` (`≤ 3` at `m = 4`), `0 ≤ r ≤ m + 1`).

Add to 6.1 a target that states what the route uses of the interpolation Jack polynomials (for each partition `μ` with at most `m` parts: the polynomial, symmetric in the shifted variables, of degree at most `|μ|`, that vanishes at the other partitions of size at most `|μ|`; that its top homogeneous part is `P_μ^(α)`; and its vanishing at every `λ` not containing `μ`), with locators, and name it on the `*Needs:*` line. Or replace the step by one whose inputs are owned, and say which.

## R02 (P2) — The route of the dual Cauchy expansion concludes "a multiple of `P_κ′^(1/α)`" from the eigen-equation alone, and the eigenvalue does not separate partitions

The step as written does not prove the expansion, so a reader who follows it is left with a possible component along another Jack polynomial and with no value for the constant.

In the proof route of 6.1 (lines 838–840): "`ω_α P_κ^(α)` is an eigenfunction of the Jack operator at parameter `1/α`, hence a multiple of `P_κ′^(1/α)` by 4.1's uniqueness". The uniqueness of 4.1 is that of a polynomial with all five properties of `IsJackPoly`, dominance triangularity included; the route gives the eigen-equation only. The eigenvalue is not enough: for `m = 4`, `jackEigenvalue θ (3,1,1,1) = 6 + 24θ = jackEigenvalue θ (2,2,2,0)` for every `θ` (18 and 18 at `θ = 1/2`, 30 and 30 at `θ = 1`), and the two partitions are incomparable in dominance (partial sums `3, 4, 5` against `2, 4, 6`). So for `κ = (4,1,1)`, `κ′ = (3,1,1,1)`, the step does not exclude a component along `P_(2,2,2)^(1/α)`. The involution `ω_α` is not defined in the README, and the route does not say why the multiple is `1`. The statement itself holds: it was recomputed exactly in 60 cases (`α ∈ {2, 1, 3/2, 1/3}`, `m, n ≤ 3`, `m n ≤ 6`, the cases `m = 0` and `n = 0` included).

A route through owned inputs: define `ω_α` by `p_r ↦ (−1)^(r−1) α p_r`; MacdonaldPolynomials §2.1 (`ω_{q,t} P_λ(q,t) = Q_λ′(t,q)`) with the degeneration of its §3.2 gives `ω_α Q_λ^(α) = P_λ′^(1/α)`; applying `ω_α` in the `y` variables to the Jack Cauchy identity `Σ_λ P_λ(x) Q_λ(y) = ∏ (1 − xᵢ yⱼ)^(−1/α)` of JackIntegralTransforms §1.2 gives `∏ (1 + xᵢ yⱼ)` on the right, since `exp(Σ_r p_r(x) p_r(y)/(r α))` becomes `exp(Σ_r (−1)^(r−1) p_r(x) p_r(y)/r)`. Replace the sentence by this (or prove the triangularity of `ω_α P_κ^(α)` with respect to `κ′` that the uniqueness needs), and add the sections used to the `*Needs:*` line of 6.1.

## C01 — The route of 2.1 says the matrices do not inherit local compactness, but the pinned Tau Ceti has that instance

In the proof route of 2.1 (lines 222–224): "which the type synonym `Matrix` does not inherit automatically and which is transferred in one line". At the pin, `TauCeti/Topology/Instances/Matrix.lean` declares `LocallyCompactSpace (Matrix m n α)` for finite `m`, `n` and locally compact `α`; with that module imported, instance search finds `LocallyCompactSpace (Matrix.GeneralLinearGroup (Fin 3) ℝ)` and the same over `ℂ`. Say that Tau Ceti's instance gives the local compactness, and list the file under *From Tau Ceti*. Unimodularity of `GL(m, 𝕜)` is indeed in neither library, as the route says.

## C02 — The sentence on the cost of the recursion in 6.2 is marked "stated in prose", while *Beyond this roadmap* puts the cost analysis outside

After the statement of 6.2 (lines 881–883): "makes the recursion cost linear in the number of terms, stated in prose". "Stated in prose" is the README's mark for a target (Conventions, *Coverage*), yet a cost has no meaning without the cost model that *Beyond this roadmap* says is missing, and Lemma 3.2 of Koev–Edelman is an identity for the ratio `β_κν/β_κμ`, not a cost statement (KE05 lines 400–405). Either state the identity of Lemma 3.2 as the prose target, or keep the sentence as a remark without "stated in prose".

## N01 — The **Checks.** bullet of *Conventions* is printed twice (lines 131–138).

## N02 — The `*Needs:*` line of 5.4 omits 3.3, which its integrability step uses (`|C_κ(X^(1/2) Y X^(1/2))| ≤ C_κ(I) ‖Y‖^|κ| (tr X)^|κ|`).

## N03 — In `Suggested.lean` seven statements that involve no measure (`vectorPower_natCast_eq_minorPower`, `iSupIndep_sphericalSpace`, `sphericalSpace_irreducible`, `sphericalSpace_inequivalent`, `lbOp_comp_congr`, `lbOp_minorPower`, `lbOp_selfAdjointDiagonal`) carry `[MeasurableSpace 𝕜] [BorelSpace 𝕜]` from the section; harmless, and avoidable by stating them before the section opens.

## Verified sound

Findings of the previous review at this head: R01 (weight of the off-diagonal directions in 3.4) repaired: "each time as `Eₐ/√2`, so with weight `1/2` in the second derivative; the two weights add to `1`". R02 (irreducibility not stated) repaired: `sphericalSpace_irreducible` and `sphericalSpace_inequivalent` are stated, `jack_pieri` and `jack_dualCauchy` are stated, and the module docstring names the one headline that is not statable. C01 (pointers to scripts) repaired: none remain. C02 (circular route of the mean value) repaired: the mean value is now proved directly from the triangular decomposition. N01 repaired: 5.5 lists §2.2, and SpecialFunctionsGroupModels §5.2 is listed as a remark.

Supplier citations (every section is new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions* | yes (open pull request, new roadmap) | yes | the 19 copied declarations are identical to that head, in another namespace |
| 1.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §1.3 | yes | yes | triangular decomposition; `Δ_s(T Y Tᴴ) = Δ_s(T Tᴴ) Δ_s(Y)` for positive definite `Y` |
| 2.1 | SpecialFunctionsGroupModels §5.1 | yes (main) | yes | symmetric pairs: unimodular locally compact `G`, compact `K`, `G = K P`; the route supplies each |
| 2.1, 2.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes | yes | `map_invMeasure`: congruence and inversion |
| 2.2 | SpecialFunctionsGroupModels §5.2 | yes (main) | yes | `sphericalTransform μ φ f = ∫ f(x) φ(x⁻¹) dμ`; remark only |
| 2.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1 | yes | yes | region `Re sⱼ > θ(j − 1)`, value `coneGammaVec` |
| 3.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §§1.3, 3.1 | yes | yes | the polynomial form of multiplicativity is argued in the route itself |
| 3.4 | GammaBetaAndLaplaceIntegralsOnMatrixCones §1.3 | yes | yes | as 1.2 |
| 4.1 | JackIntegralTransforms §1.1a | yes (main) | yes | `c_λ`, `c′_λ`, `P_λ(1^n)`, nonnegative coefficients |
| 4.1 | JackIntegralTransforms §1.2 | yes | yes | `C_λ = u_λ P_λ`, `u_λ = α^m m!/c′_λ`, trace sum |
| 4.1 | MacdonaldPolynomials §3.1 | yes (main) | yes | monic triangular orthogonal `P_λ^(α)`, `J = c P`, positive definite α-Hall form |
| 4.1 | MacdonaldPolynomials §3.2; FiniteGelfandPairsAndZonalPolynomials §3.2 | yes (main) | yes | `α = 1` Schur comparison; `Z_λ = J_λ^(2)` (remarks) |
| 4.2 | JackIntegralTransforms §§1.1a, 1.2 | yes | yes | trace sum, nonnegativity |
| 4.3 | MacdonaldPolynomials §3.1 and *Examples* | yes | yes | `J_(2) = p₁² + α p₂`, `J_(1,1) = p₁² − p₂` |
| 4.4 | GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2 | yes | yes | equal characteristic polynomials for semidefinite `X`, `Y` |
| 5.3 | JackIntegralTransforms §1.2 | yes | yes | `₁F₀` identity, absolute on `Σ|wᵢ| < 1` |
| 5.4 | GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1 | yes | yes | |
| 5.5 | GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.2 | yes | yes | congruence Jacobian `|det C|^(2h) = 1` for unitary `C`; vector beta with integrability |
| 6.1 | MacdonaldPolynomials §3.1 | yes | yes for the basis | the route needs more than it cites: R01, R02 |
| 6.1 | JackIntegralTransforms §1.1a | yes | yes | one-box Pieri `ψ′ = ∏_(C∖R) b_λ/b_μ`, agrees with `pieriCoeff` at `r = 1` |
| contracts | SymmetricFunctions §3.2 | yes (main) | yes | hook-content formula |

Adversarial table (hand computation, and exact rational arithmetic on Jack polynomials solved from the five conditions of `IsJackPoly`, `α ∈ {2, 1, 3/2, 1/3}`, `m ≤ 3` with `|κ| ≤ 5` and `m = 4` with `|κ| ≤ 4`):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 natural exponents | `X = [[4,2],[2,3]]`, `κ = (2,1)`; `diag(1,−2)`, `(1,1)`; non-antitone `(0,1)` | `4·8 = 32` both; `Δ₂ = −2`; truncated exponent gives `Δ₂`, so `hκ` needed | holds | none |
| 1.2 product formula | `m = 1`; `s = (1,0)`, `X = diag(1,3)`, `Y = diag(3,1)`; `m = 2` over ℂ | `(xy)^s`; averaged `2·2 = 4`, unaveraged `3`; `∫₀¹ (λ₂ + t(λ₁−λ₂))^c dt` matches closed form | holds | none |
| 2.1 commutativity | `m = 1`, `1_[1,2]`, `1_[1,3]`, `x = 5/2`; `X` off the cone | `log 2` both; with `dy`: `1`, `5/4`; both sides `0` off the cone | holds | C01 |
| 2.2 eigenfunction, multiplicativity | `m = 1`; sign of `s` | `∫ y^s f(x/y) dy/y = x^s ∫ f(u) u^(−s) du/u`; product formula at `Y⁻¹`, `X` | holds | none |
| 2.3 gamma as transform | `m = 0, 1`; `s = 0`; region against `ρ` | `1 = 1`; `Γ(s)`; divergence at `s = 0`; `θ(m−1)/2 + ρⱼ = θ(j−1)` | holds | none |
| 3.1 decomposition, mean value, irreducibility, inequivalence | `m = 0, 1`; `m = 2` degree 2; `g = cI`; `κ = (0,1)` | `ℝ = P_∅`; `6 = 5 + 1`, `10 = 9 + 1`; `c^(2k)` separates degrees; `P_(0,1) = P_(1,1)` | holds | none |
| 3.2 basis | `m = 2, k = 2`; `m = 3, k = 3`; `m = 0` | 2 invariants, `shapes 2 2 = {(2,0),(1,1)}` (decided in Lean); 3 and 3; `⊥ = ⊥` for `k > 0` | holds | none |
| 3.3 bound | `diag(1,−1/2,1/4)`, `κ = (3)`; `cI`; `κ = (0,1)`, `c > 1` | `41/320`, `11/128`; equality; `c² > c`, so `hκ` needed | holds | none |
| 3.4 operator, eigenvalues, radial part | `κ = (1)`; `det`, `m = 2`; `(2)`, `(1,1)` over ℝ; `m = 1`; cross terms | `h`; `−2θ + 2(1+θ) = 2`; `5`, `2`; `x²p″ + xp′`; Euler `(1+θ(m−1)) − 2θ(m−1)` | holds | none |
| 4.1 uniqueness, diagonal values | 184 partitions; `m = 0`; `e_κ − e_μ` for `μ < κ` | unique solution each; `p = 1`; `2Δn(κ′) + 2θΔn > 0`; `C_κ(1^m) = zonalAtOne` in all 184 | holds | none |
| 4.2 trace sum, sign, rank | 92 sums in that range; `m = 0`; `diag(1,−2,0)` | `Σ C_κ − p₁^k = 0`; `0^k`; `−8/3`, `−2` | holds | none |
| 4.3 degree two | `m = 1`; `I_m` | `(1+α)x²` both; `m(m+α)/(1+α)` and `αm(m−1)/(1+α)` both | holds | none |
| 4.4 product arguments | `X = diag(1,0)`, `Y` all ones | spectra `{1, 0}` both | holds | none |
| 5.1 averaging | `X₁`, `Y₀` of the Checks, both fields | `12·(11/3)/(8/3) = 33/2`; `21·4/3 = 28`; `−8`, `−12`; without division `−32/3`, `84` | holds | none |
| 5.2 binomial coefficients | `(2)` ℝ, `(1,1)` ℂ, `m = 2`; `(3,1)`, `m = 4`; 50 partitions | `1,2,1,0`; `1,2,0,1`; `11/3`, `14/5`; degree sums `binom(k,j)` in all 50 | holds | none |
| 5.3 series, finite form | `X = diag(0.6,−0.5)`, `a = 7/3`; `(m,N)` five pairs; `m = 0` | partial sum `3.2652425` both fields, limit `3.2934197`; exact polynomial identity; `1 = 1` | holds | none |
| 5.4 Laplace integral | `m = 0, 1`; `a = 3`, `Y₀` | `1 = 1`; `Γ(a+k)s^(−a−k)y^k`; `44`, `−20`, `48`, `−18`; wrong sign `−28`, `−36` | holds | N02 |
| 5.5 beta integral | `m = 1`; `a = 2`, `b = 3`, `Y₀` | `B(a,b)(a)_k/(a+b)_k`; `11/15`, `−16/45`, `4/5`, `−3/10` | holds | none |
| 6.1 branching | 184 partitions, `m + 1 ≤ 4`; `(2)`, `(1,1)` | identity exact in all; `β = 1+α, 2, 1`; `2`; exchanged hooks `6` | holds | none |
| 6.1 Pieri | 592 cases; `r = 0`, `r > m`; `α = 2`, `μ = (1)` | exact in all; `1`; both sides `0`; `ψ′ = 1`, `4/3` | statement holds; route unowned | R01 |
| 6.1 dual Cauchy | 60 cases; `m = 0`, `n = 0`; `α` on both sides, `m = n = 2` | exact; `1 = 1`; coefficient of `x₁x₂y₁y₂`: `2` against `4/3` | statement holds; route step invalid | R02 |
| 6.1 eigenvalue separation | `(3,1,1,1)`, `(2,2,2,0)`; `(4,1,1)`, `(3,3,0)` | `6 + 24θ` both; `21`, `21` at `θ = 1/2` | eigenvalue does not separate | R02 |
| 6.2 zonal branching | 184 partitions; `(2)`, `(1,1)` | exact in all; `1, 2/(1+α), 1`; `2α/(1+α)` | holds | C02 |

- Downstream use: `exp(tr X) = Σ_κ C_κ(X)/|κ|!` (HypergeometricFunctionsOfMatrixArgument §2.2), 4 clauses: self-adjoint `X` → `Herm` (supplier *Conventions*); partitions with at most `m` parts → antitone vectors (Conventions); `C_κ` → `zonal`; value and convergence → 4.2 (`sum_zonal` and its prose corollary). A trial `HasSum` statement over `{κ // Antitone κ}` elaborates with no further hypothesis.
- Downstream use: the Laplace integral with a free argument (HypergeometricFunctionsOfMatrixArgument §4.1), 7 clauses: `S` in the cone → `posCone`; `Re a > θ(m − 1)` → 5.4; `Y` self-adjoint → `Herm`; `d_*X` → `invMeasure` (supplier §2.1); `[a]_κ` → `shiftedFactorial`; `Γ_m(a)` → `coneGamma` (supplier §3.1); `C_κ(S^(−1/2) Y S^(−1/2))` → `sqrtConj (hermInv S) Y`; integrability is a conjunct.
- Source locators checked against the text: 5, all in Koev–Edelman, arXiv:math/0505344v1 (KE05 lines 284–291, 383–385, 389–394, 403–405, 629–640): (3.1)–(3.2), (3.8), (3.9), Lemma 3.2, §5; they agree with the README, and the pages 837 and 838 agree with an article that begins on p. 833.
- Library declarations opened at the pin: `LocallyCompactSpace (Matrix m n α)` (`TauCeti/Topology/Instances/Matrix.lean`), `YoungDiagram.IsVerticalStrip` (`TauCeti/Combinatorics/Young/VerticalStrip.lean`), `interlacingShapes` (`TauCeti/Combinatorics/Young/Interlacing.lean`), `Complex.one_add_cpow_hasFPowerSeriesOnBall_zero` (`Mathlib/Analysis/Analytic/Binomial.lean`); the 26 `#check`ed declarations elaborate. No Jack polynomial, Gelfand pair, spherical function of the cone or interpolation polynomial in either library.
- Cross-roadmap citations resolved: 21 rows above, all found; RandomMatrices §5.2 and EuclideanJordanAlgebras (named in scope as not used) are on main.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. The one open supplier is a new roadmap in an open pull request, named in the description. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with 35 `sorry` warnings and nothing else; 35 theorems, 35 owned and 18 copied definitions, one instance; no `set_option`, no sorry'd data. The elaborated types of all 89 declarations were compared with the README: `RadialCompact` drops the two measurability instances and does not need them; nothing a statement needs is lost. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded) on all 35: none closes; no padding.
- The pull request's title and description agree with the head (35 statements, 35 owned definitions, suppliers and pins Lean 4.37.0-rc1, Mathlib 9a422c5, Tau Ceti f98bd9c).

Overlap check: read HypergeometricFunctionsOfMatrixArgument, GaussAndConfluentFunctionsOfMatrixArgument, GammaBetaAndLaplaceIntegralsOnMatrixCones, RieszDistributionsAndFractionalIntegralsOnMatrixCones, FiniteGelfandPairsAndZonalPolynomials, JackIntegralTransforms, MacdonaldPolynomials; nothing shared: the first two consume this roadmap and own only their series and integrals; the third owns the copied carriers; Jack polynomials in eigenvalue variables stay with JackIntegralTransforms and MacdonaldPolynomials; `Z_λ` of `(S_2n, H_n)` stays with FiniteGelfandPairsAndZonalPolynomials.

Source independence: 7 passages compared with 1 source (Koev–Edelman: the normalization (3.1)–(3.2), the rule (3.8), the coefficient (3.9), the remark on Lemma 3.2, the hook sentence of Conventions, the docstrings of `stripHook` and `branchCoeff`), none shared beyond the formulas; largest share Faraut–Korányi, about 26 of about 56 locators; its text and contents page could not be read; by the README's own locators the layers draw on its chapters XIV, XIV, XI/XII/VI, none, XI/XV/XII, none, which is not the book's order: independent as far as that shows.

Research link: The targets are the zonal-polynomial theory of Gross–Richards (1987) and Faraut–Korányi (1994) and the branching formula of Koev–Edelman (2006) and Forrester (2010), used for hypergeometric functions of matrix argument and noncentral Wishart and latent-root laws (Muirhead 1982); rests on the README's sources and downstream consumers, and on Koev–Edelman as read.

## Not verifiable

- Faraut–Korányi, *Analysis on Symmetric Cones* (1.2, 2.1–2.3, 3.1–3.4, 4.2, 4.3, 5.1–5.3): no legal copy; the publisher's page refuses access.
- Muirhead, *Aspects of Multivariate Statistical Theory* (3.4, 4.1–4.3, 5.1, 5.2, 5.4, 5.5, Table 2): no legal copy; the two table values quoted (`11/3`, `14/5`) were recomputed.
- Gross–Richards 1987 (3.1, 3.2, 4.2, 4.4, 5.1, 5.4, 5.5): the journal's page refuses automated access, by DOI and by direct address.
- Forrester, *Log-Gases and Random Matrices* (6.1: Propositions 12.8.1, 12.8.2, 12.8.5–12.8.7 and (12.187)–(12.204)): no legal copy; the identities were recomputed, the numbers and pages were not checked, and neither was what its proofs use.
- Takemura, *Zonal Polynomials* (4.1): the series page gives no file.
- Koev–Edelman was read in the arXiv version; the printed pages were not seen.
- The Monte Carlo and quadrature Checks (1.2, 2.3, 3.3, 3.4, 4.1, 5.1, 5.4, 5.5) were checked against the exact values they are compared with, which were recomputed; the samples were not rerun.
- So of the fifteen sampled targets, only 6.2 has a locator that was checked against its text; the other fourteen were checked by computation alone.

## Source issues

- none

## For the human reviewers

- Not tested: Faraut–Korányi has the largest share of the locators (about 26 of 56) and could not be read, nor could Muirhead, Gross–Richards, Forrester or Takemura; wording and arrangement were compared with Koev–Edelman only.
- Licence: the README (*Prior formalization*) says the author's lean-SFMAT (Apache 2.0, commit `2e824fb`) states these targets for real symmetric matrices; `Suggested.lean` was not compared with that repository.
