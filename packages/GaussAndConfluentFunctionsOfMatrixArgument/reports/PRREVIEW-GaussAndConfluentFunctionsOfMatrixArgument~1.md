# Review of GaussAndConfluentFunctionsOfMatrixArgument (pull request #5742 at a56fecf)

**Verdict:** needs changes

**Summary.** Needs changes, for two sentences of commentary that are false as written: the remark in the uniqueness route of §4.2 that no single degree-lowering operator is injective (on symmetric polynomials each one has the same kernel as the stacked map), and the unqualified growth rate of the degree-`k` part of the Gauss series at `I` in §2.1. Every stated theorem I recomputed held, in degenerate cases and against the suppliers' sections. There are four small corrections and three format notes. None of the four cited sources could be read legally, so no source locator was checked; that, the Butler–Wood layer and the author's earlier formalizations are left to the human reviewers.

## R01 (P2) — In the uniqueness route of §4.2, "No single `L₋⁽ⁱ⁾` … is injective in general" is false on symmetric polynomials

The parenthesis in the uniqueness route of §4.2 (line 542) says that neither a single `L₋⁽ⁱ⁾` nor their sum is injective, and justifies only the sum. An implementer reads it as: all `m` equations are needed for uniqueness. That is not so. The operators are equivariant: for a permutation `σ` of the variables, `L₋⁽σ(i)⁾(g ∘ σ) = (L₋⁽ⁱ⁾ g) ∘ σ`. For symmetric `g`, `L₋⁽ⁱ⁾ g = 0` for one `i` therefore gives it for every `i`, so on symmetric homogeneous polynomials the kernel of one `L₋⁽ⁱ⁾` is the kernel of the stacked map, which the same paragraph proves to be `0` for admissible `c`.

Computed at `m = 2`: on degree 2, `L₋⁽¹⁾(x² + y²) = (2 + 2c)x + 2θy` and `L₋⁽¹⁾(xy) = (c − θ)y`, kernel `0` unless `c = −1` or `c = θ`; on degree 3, `L₋⁽¹⁾(x³ + y³) = (6 + 3c)x² + 3θxy + 3θy²` and `L₋⁽¹⁾(x²y + xy²) = (2 + 2c − θ)xy + (c − θ)y²`, kernel `0` unless `c = −2` or `c = θ`. All four exceptional values are non-admissible, and `c = θ` at degree 2 is the README's own negative control (`c = 1/2`, `θ = 1/2`).

The smallest change: keep the statement about the sum and replace the claim about a single operator by what is true, for example "(Their sum is not injective: it maps degree `k` to degree `k − 1`, a smaller space for most `k`. A single `L₋⁽ⁱ⁾` has, on symmetric polynomials, the same kernel as the stacked map, by permuting the variables.)" The theorems of §4.2 and §4.3 are unaffected; their hypothesis "for every `i`" is then equivalent to "for one `i`", which the README may say.

## R02 (P2) — The degree-`k` part of the Gauss series at `I` does not behave like `k^(a+b−c−1+r)` for all parameters

The sentence after the two statements of §2.1 (lines 219–220) gives this rate without restriction. It is the rate of the one-row terms, and of the whole degree-`k` part only when `a + b − c` is small enough (near the threshold `−r`, where it is used). In general it is false: at `a = b = c = 3`, `m = 2`, the series is `₁F₀(3; ·)` and its degree-`k` part at `I` is `(6)_k/k!` (HypergeometricFunctionsOfMatrixArgument §1.3), which is `96560646`, `2872408791`, `88578967581` at `k = 100, 200, 400`, growing like `k⁵`; the sentence predicts `k³` (complex field) or `k^2.5` (real field).

The smallest change: state it for the one-row terms, which is what the necessity route uses and is true for all real parameters with nonvanishing factors: "the one-row terms of the series at `I` are of order `k^(a+b−c−1+r)`"; or keep the degree-`k` part and add "for `a + b − c` near `−r`". The Check that fits the exponent at `(0.6, 0.7, 1.6)` is in that range and stands.

## C01 — §5.2 cites SpecialFunctionsConfluent §1.4 for Kummer's transformation of `U`, which is in its §3.3

The statement of §5.2 (line 676) says that at `m = 1` the transformation is "Kummer's transformation of `U`, SpecialFunctionsConfluent §1.4". On main, §1.4 defines Tricomi's function and proves holomorphy and the equation; `U(a, b, z) = z^(1−b) U(a − b + 1, 2 − b, z)` (DLMF 13.2.40) is the first item of §3.3. Cite §3.3.

## C02 — The Checks point to seventeen scripts under `notes/` that are not in the folder

Thirty-one Checks end with a pointer such as `notes/check_transforms.py` (seventeen distinct files). The folder holds `README.md`, `Suggested.lean` and `metadata.toml`, and no file of that name is in the repository, so a reader who wants to rerun a Check finds nothing. Either drop the pointers (each Check already says what is computed and to what degree or node count), or say once where the scripts are published.

## C03 — The route of §4.2 re-derives the injectivity of the Laplace transform that GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 states

Step 1 of the existence route (line 490) gets injectivity from "holomorphy in `y` on the tube and `MeasureTheory.Measure.ext_of_charFun`". The supplier's §4.1 has it as a target (uniqueness: two functions with absolutely convergent transforms that agree at every real `S > 0` are equal almost everywhere on the cone), and its list of consumers names this roadmap for it. The *Needs* line of §4.2 lists §3.1 of that supplier but not §4.1. Cite §4.1 in step 1 and in the *Needs* line; the two functions here are continuous, so almost-everywhere equality is equality.

## C04 — The module docstring calls the eight prose targets headlines without naming them or saying why they are not stated

The docstring of `Suggested.lean` and the Coverage convention say that "the other headlines of the README are targets of the same standing, stated in prose". A reader cannot tell which they are or whether they are missing carriers. At least two are statable with what the file already has: the limit at large negative argument of §2.2 (the corrected form of a source statement, on `gaussEuler` and `detPow`), and Tricomi's function at `m = 1` of §5.1 (against `Complex.kummerU`, which the pinned Tau Ceti defines in `TauCeti/Analysis/SpecialFunctions/Hypergeometric/Kummer/Tricomi/Basic.lean`). The theorems of the Summary are all stated, so nothing is missing from the acceptance test; the smallest repair is to list the eight in the docstring as corollaries and comparisons, or to state the large-negative-argument limit.

## N01 — `Suggested.lean` ends with a heading that holds no declaration

The section "Supplier declarations named in the README" (line 557) holds 21 `#check` lines and the docstring calls it a catalogue. The supplier contracts of the README already list these names; the section could go, or keep only the lines that pin a declaration a statement uses.

## N02 — The routes name the sequence form of dominated convergence for limits in a real parameter

§2.2, §5.3 and §6.2 take limits along `X → I`, `c → ∞` and `t → ∞` and cite `MeasureTheory.tendsto_integral_of_dominated_convergence`, which is stated for sequences `F : ℕ → α → G`. `MeasureTheory.tendsto_integral_filter_of_dominated_convergence` in the same file is the form for a countably generated filter.

## N03 — The parameter-uniform convergence of §3.1 is a statement about the supplier's series

The first statement of §3.1 strengthens HypergeometricFunctionsOfMatrixArgument §2.1 from fixed parameters to compact sets of parameters, with the same route. One sentence saying that it belongs with that section (Layer 2 of that roadmap) would tell a later reader where to look for it.

## Verified sound

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 1.1 Euler integral (`analyticOnNhd_gaussEuler`) | `m = 0`; supplier instance `A = {a}`, `B = ∅` | `m = 0`: both sides 1. Supplier §4.2 gives `Γ_m(b)Γ_m(c−b)/Γ_m(c) · ₂F₁(b, a; c; X)`; normalization cancels | holds |
| 1.2 Pfaff, Euler of the integral | scalar forms; Euler route parameters | `−X(I−X)⁻¹ = I − (I−X)⁻¹`; exponents `−a + (c − b)` sum to `c − a − b`; each exchange stays in the Euler range | holds |
| 2.1 Gauss sum (`hasSum_gauss_one`) | `m = 0`; `a = −1`, `m = 2`, `θ = 1`; README values | `m = 0`: 1 = 1. `a = −1`: series `(c−b)(c−b−1)/(c(c−1))` = Gamma quotient. `−144.2293217980` (ℝ), `−21.5531794918` (ℂ) recomputed | holds |
| 2.1 threshold and necessity | `m = 2`, `θ = 1` term asymptotics; one-row terms | terms `~ (k₁−k₂+1)² (k₁k₂)^(s−2)`: summable iff `s < −1 = −r`. One-row `~ k^(s−1+r)`. `a=b=c=3`: `(6)_k/k! ~ k⁵` | theorems hold; sentence false (R02) |
| 2.2 limit and large negative argument | parameters `(a, c − b; c)`; `(0.7, 3, 5)`, `m = 2`, ℝ | excess `Re(b − a)`; quotient `Γ_m(c)Γ_m(b−a)/(Γ_m(c−a)Γ_m(b))` = `2.7448`; no pole of `Γ_m(c−a)` in the Euler range | holds |
| 3.1 Pfaff, Euler of the series | `m = 2`, ℂ, `(0.7+0.2i, −0.3, 0.8)`, `x = (0.3, −0.2)` by Schur functions | all three `0.9475224712 − 0.0042999756i`; `b` unchanged: `1.172330 + 0.066026i`; `ρ < 1/2` maps into `(−1, 1/3)` | holds |
| 3.2 Kummer | `m = 2`, ℂ, `(0.6+0.3i, 0.3)`, `X = diag(1.2, −0.7)`; degree 1 | both sides `2.7917935066 + 2.2219317306i`; degree 1: `(a/c) tr X` on both sides | holds |
| 4.1 analyticity | `m = 0, 1` | `m = 1`: scalar series, junk `0` beyond `|x| = 1`, so not analytic across | holds |
| 4.2 Gauss system | `m = 2`, `θ = 1`, degrees 0 and 1 of equation 1; `m = 1` | degree 0: `(c−r)ab/c + r ab/c = ab`. Degree 1: `x₁`: `2A₂(c+1) − (ab/c)(a+1)(b+1) = 0`; `x₂`: 0. Without `+1`: `ab/c ≠ 0` | holds |
| 4.2 uniqueness route | descent identity by hand; `m = 2` kernels, degrees 2, 3 | descent: coefficient `s(s−1+c−r)` confirmed; single-operator kernels nonzero only at `c = −1, θ` and `c = −2, θ` | theorem holds; sentence false (R01) |
| 4.3 confluent system | rescaling `x/t`, limit `t → ∞`; degree 0 | Gauss equation divided by `t` tends to the stated equation; degree 0: `a` on both sides | holds |
| 5.1 convergence, two values | `c = a + h`; `X = 0`, `m = 2`, `a = 1.7`, `c = 0.2` | `Δ(X)^(−a)`; `Γ_m(h−c)/Γ_m(a+h−c)` = `0.3930001906` (ℝ), `0.2454454227` (ℂ) | holds |
| 5.2 transformation | derivation redone | `Δ(W)^(a−c) = Δ(W)^(a′−h)`, `c′ = 2h − c`, prefactor `Δ(X)^(h−c)`; scalar: DLMF 13.2.40 | holds |
| 5.3 confluence and system | substitution exponents; scalar limit; system parameters | power of `I + S`: `a − c`; limit parameters `(b, b − a + h)`; `c′ − r = b − a + 1` matches (17) | holds |
| 6.1 truncation bound | `m = 0`; `tr(UX) ≤ tr X` | `m = 0`: tail 0, bound 0; Lagrange remainder in `[0, e^s s^(N+1)/(N+1)!]` | holds |
| 6.2 rays | `m = 2`, ℝ, `(1.6, 3.9)` | `Γ_m(c)/Γ_m(c−a) = 14.538`; positive ray from Kummer with `c − a` | holds |
| 6.3 expansion | `m = 2`, `X = I`, `(1.8, 0.9)`; `m = 0` | degree 1: `−8.64` (ℝ), `−10.44` (ℂ); degree 2: `61.949` (ℝ), `89.4708` (ℂ); `m = 0`: difference 0 | holds |
| 7.1 root (`saddleRoot_spec`) | `x < 0`, `x = 0`, `x > 0`; `(1.3, 3.1)` | `0.142857`, `0.419355`, `0.611027`, `0.942637`; `x < 0`: both roots positive, smaller in `(0, 1)`; symmetry sum `1.0` | holds |
| 7.2 Butler–Wood (`butlerWood_kummer`) | `m = 0`; `x = (2.5)`, `(1.2, −0.7)`, `(3, 0.5, −2)` | `3.405944253665`, `1.312997519078`, `2.881472573487` on both sides; `L(0)`: `0.139788`, `0.022491` | holds |

Supplier citations of the sections (all are new):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2, §4.1 | yes, open head | yes | beta integral with integrability; holomorphic logarithm on the tube |
| 1.1 | ZonalPolynomialsOfMatrixArgument §5.3 | yes, open head | yes | binomial series for `I ± X` in the cone |
| 1.1 | HypergeometricFunctionsOfMatrixArgument §4.2 | yes, open head | yes | `A = {a}`, `B = ∅`, region is the spectral ball |
| 1.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2 | yes, open head | yes | equal characteristic polynomials of the two symmetrized products |
| 2.1 | ZonalPolynomialsOfMatrixArgument §5.3, §5.5 | yes, open head | yes | beta integral of `C_κ` at `Y = I` |
| 2.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2 | yes, open head | yes | |
| 2.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2 | yes, open head | yes | |
| 3.1 | ZonalPolynomialsOfMatrixArgument §3.3, §4.2 | yes, open head | yes | §3.3 bounds `Φ_κ`; `C_κ = C_κ(I) Φ_κ` gives the form used |
| 3.1 | HypergeometricFunctionsOfMatrixArgument §1.3, §2.1 | yes, open head | yes | degree sums `(m a)_k`; fixed-parameter convergence |
| 3.2 | HypergeometricFunctionsOfMatrixArgument §2.2, §4.2 | yes, open head | yes | `₀F₀ = exp(tr ·)`; `A = B = ∅`, every `X` |
| 4.1 | JackIntegralTransforms §1.1a | yes, main | yes | nonnegative monomial coefficients of `P_λ`, `α > 0` |
| 4.1 | ZonalPolynomialsOfMatrixArgument §4.1 | yes, open head | yes | diagonal values through the Jack polynomial |
| 4.1 | HypergeometricFunctionsOfMatrixArgument §2.1 | yes, open head | yes | Check cites §2.3 (rank one): yes |
| 4.2 | HypergeometricFunctionsOfMatrixArgument §2.1, §2.2, §4.1 | yes, open head | yes | §4.1 at `p < q` (any `Y`) and at `p = q` with `0 ≤ Y < S`: both uses covered |
| 4.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes, open head | yes | §4.1 uniqueness is used and not cited (C03) |
| 4.3 | HypergeometricFunctionsOfMatrixArgument §4.4 | yes, open head | yes | upper confluence, `p ≤ q` |
| 5.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1, §3.3, §4.3 | yes, open head | yes | |
| 5.1 | SpecialFunctionsConfluent §2.1 | yes, main | yes | Laplace integral of `U`, `Re a > 0` |
| 5.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2, §4.3 | yes, open head | yes | |
| 5.2 | SpecialFunctionsConfluent §1.4 | yes, main | no | the transformation is in §3.3 (C01); comparison only |
| 5.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2, §2.2 | yes, open head | yes | |
| 6.1 | ZonalPolynomialsOfMatrixArgument §4.2, §5.5 | yes, open head | yes | |
| 6.1 | HypergeometricFunctionsOfMatrixArgument §2.2 | yes, open head | yes | |
| 6.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3 | yes, open head | yes | Check cites SpecialFunctionsConfluent §5.2: yes |
| 6.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2, §2.2, §3.1 | yes, open head | yes | |
| 6.3 | ZonalPolynomialsOfMatrixArgument §5.3, §5.4 | yes, open head | yes | statement cites SpecialFunctionsConfluent §5.1: yes |
| 1.1, 1.2, 2.1, 2.2, 3.1 (Checks) | SpecialFunctionsHypergeometric §1.1, §4.2, §5.1 | yes, main | yes | Euler's integral; Gauss's sum and limit; Pfaff–Euler |

Downstream use: Kummer's transformation of `₁F₁` (consumer: matrix-variate distributions), 4 clauses: series `pfq` → HypergeometricFunctionsOfMatrixArgument Conventions; admissible `c` → its §1.1; every self-adjoint `X` → its §2.1 (`p ≤ q`); identity → §3.2 (`pfq_kummer`).

Downstream use: confluent system with uniqueness (consumer: Bessel functions of matrix argument), 5 clauses: eigenvalue function → §4.1 (`eigFun`, `TauCeti.selfAdjointDiagonal`); operator → Conventions (`kummerOp`, `coordDeriv`); admissible `c` → supplier §1.1; existence → §4.3 (`kummer_system`); uniqueness on a ball → §4.3 (`eq_eigFun_of_kummer_system`).

Downstream use: Gauss sum at `I`, 4 clauses: series at `I` → supplier Conventions; threshold `Re(c − a − b) > θ(m − 1)` → §2.1; value with `Γ_m` → GammaBetaAndLaplaceIntegralsOnMatrixCones Conventions (`coneGamma`); divergence below the threshold → §2.1 (`not_summable_gauss_one`).

- Source locators checked against the text: 0 of about 38 (Faraut–Korányi about 17, Muirhead about 15, Butler–Wood 4, Herz 2); no source is readable.
- Library declarations opened at the pins: 14 Mathlib names of the *Needs* lines (all exist; one fits sequences only, N02), `TauCeti.selfAdjointDiagonal`, `TauCeti.haarProb`, `Matrix.UnitaryGroup.selfAdjointConj`, `Complex.kummerU`; no matrix-argument hypergeometric object exists in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 27 rows above (three suppliers at their open heads, three roadmaps on main); the 35 copied definitions agree with the suppliers' files at their heads.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings and nothing else; `#check @name` types compared with the README for the 24 theorems, no binder lost; one-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the 24.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. The three suppliers that are still pull requests add new roadmap folders and are named in the description.
- Numeric Checks recomputed in pure Python: complex-field series by Schur functions (§3.1, §3.2), Gauss-sum values (§2.1), value of `Ψ` at `0` (§5.1), expansion coefficients (§6.3), all Butler–Wood values (§7.1, §7.2); all agree to the digits printed.

Overlap check: read HypergeometricFunctionsOfMatrixArgument, ZonalPolynomialsOfMatrixArgument, GammaBetaAndLaplaceIntegralsOnMatrixCones, RieszDistributionsAndFractionalIntegralsOnMatrixCones, SpecialFunctionsHypergeometric, SpecialFunctionsConfluent, SpecialFunctionsGeneralizedHypergeometric, JackIntegralTransforms; nothing shared (the first hands the transformations, the Gauss sum at `I`, second-kind functions and radial systems to this roadmap and keeps the terminating Gauss sum; the scalar functions stay with the scalar roadmaps).

Source independence: 0 passages compared with 0 sources, since none of the four sources could be read; largest share Faraut–Korányi, about 17 of 38 locators; contents not compared with its text. By the README's own locators the layers do not follow one source: Layers 1, 2 and 4 draw on its §XV.3 together with Muirhead §7.4–7.5, Layer 5 on Muirhead §10.6, Layer 7 on Butler–Wood.

Research link: the targets are the matrix-argument `₂F₁`, `₁F₁` and `Ψ` of Herz (1955), Muirhead (1982) and Faraut–Korányi (1994), used for distributions of latent roots, and the Laplace approximation of Butler–Wood (2002); from the README's references and Downstream consumers.

## Not verifiable

- Faraut–Korányi, *Analysis on Symmetric Cones* (all locators, including Propositions XV.3.2–XV.3.5, Theorems XV.2.6, XV.3.9, XV.3.13, Lemmas XV.3.10–XV.3.12): no legal copy; the publisher's page is closed.
- The two defects the README reports in Faraut–Korányi (the missing `+1` in Theorem XV.3.13, the condition `‖z‖ → ∞` in Proposition XV.3.5 (ii)): the mathematics of the README's corrected statements was checked, the printed text was not.
- Muirhead, *Aspects of Multivariate Statistical Theory* (Theorems 7.4.2, 7.4.3, 7.5.5, 7.5.6, Lemma 10.6.4, Theorem 10.6.5, pp. 472–473): no legal copy.
- Herz 1955, (2.8)–(2.9), p. 488: JSTOR, not fetched.
- Butler–Wood 2002, §4.1 (7)–(8), §4.2 (9)–(10), (15)–(18), pp. 1162–1163: the DOI resolves to Project Euclid, whose page and PDF path return a bot-block page instead of the text.
- The numeric Checks that need quadrature over the cone or the interval (§1.1, §5.1–§5.3 at `m = 2`, §6.2) and the finite-difference Checks of §4.2 were not recomputed.

## Source issues

- none

## For the human reviewers

- Not tested: Faraut–Korányi has the largest share of the locators (about 17 of 38) and could not be read, nor could Muirhead, Herz or Butler–Wood; wording and arrangement were not compared with any source.
- Licence: the README's "Prior formalization" names two public Lean projects of the pull request's author (lean-SFMAT, lean-DLMF, Apache 2.0) stating these targets; their files were not compared with `Suggested.lean`.
- Scope: Layer 7 defines the Butler–Wood approximation and proves its calibration and Kummer symmetry; the README states no theorem relating it to `₁F₁` ("No error bound is claimed", §7.2). Its source is Annals of Statistics 30 (2002).
