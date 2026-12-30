# Review of PlanarGaussianFreeField (pull request #10340 at fa0725f)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed at its degenerate cases and conventions (the 2π normalisation, the circle covariances, the conformal radius, the pullback Jacobian), every source locator and supplier section was opened, and `Suggested.lean` elaborates with `sorry` as its only warning. There are one small correction (the Lean statement on the regular part asserts real-analyticity where the README says smooth) and four format notes, none blocking. Two points on licences are left to the human reviewers.

## C01 — `regularPart_smooth` asserts real-analyticity, while §1.3 asks for a smooth extension

A reader matching §1.3 to its formal statement finds two different regularity classes. In `Suggested.lean`, `regularPart_smooth` (line 160) is stated with `ContDiffOn ℝ ⊤`, and at the pinned Mathlib the exponent of `ContDiffOn` has type `WithTop ℕ∞`, whose `⊤` is the analytic class `ω` (`Mathlib/Analysis/Calculus/ContDiff/FTaylorSeries.lean`, the scoped notation `ω`); smoothness is `∞`. The README, §1.3 (line 167), says "a unique smooth extension".

Both are true: a locally bounded function harmonic in each variable separately is harmonic on the product, hence real-analytic. Either write `(∞ : ℕ∞)` as the exponent in the Lean statement, or say "real-analytic" in §1.3 and add the one-line reason to its route.

## N01 — The mathematics is written with TeX delimiters

Inline and display formulas throughout the README use `$…$`, `$$…$$` and TeX macros (`\mathbb`, `\operatorname`, `\begin{aligned}` in §4.1), about six hundred occurrences. The house style is Unicode with code spans or indented code blocks; the formulas would say the same mathematics there.

## N02 — Three sentences describe the state of the work rather than the mathematics

§1.2 (line 99) says "in the prototype", and the supplier contracts for CapacityAndFinePotentialTheory and ClassicalArithmeticCompletion (lines 547 and 561) cite "revision `afebe3b7`". A reader a year on cannot resolve either. For line 99, stating the target directly would do: the kernel defined in complex coordinates equals 2π times the Green function of CapacityAndFinePotentialTheory §2.1 under the real-linear isometry of ℂ with ℝ². The two revision clauses can go, since the cited sections carry the content.

## N03 — `pole` is declared in `Suggested.lean` and not named in the README

§1.2 uses the logarithmic pole only in words. Naming `pole` where §1.2 introduces the kernel lets the two files be matched declaration for declaration.

## N04 — §2.3 has no source locator

The expansion of the field in an orthonormal basis of the Dirichlet space with independent standard normal coefficients is BP Theorem 1.45 and the series before it in §1.7 (there for regular bounded domains and convergence in a negative Sobolev space); a "Compare" clause as in the other sections would fit.

## Verified sound

Adversarial table. Notation: E the normalised energy, q the squared dual norm, G = 2π × Green function, R the regular part, C the circle covariance.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 energy, `dualSq`, `embed`, `exists_representative` | L = Jf; L = L_{−Δf}; D = ∅ | q(Jf) = E(f,f); L_{−Δf} = 2πJf so q = 4π²E(f,f); ⟪embed f, embed g⟫ = (2π)⁻¹∫∇f·∇g = E; D = ∅ gives q = 0 | agrees with Check | none |
| §1.1 weak solution | −Δu = g | L_g(f) = ∫∇u·∇f = ⟪v, ∇f/√(2π)⟫, so ∇u = v/√(2π) | agrees | none |
| §1.2 `kernel`, `green`, `green_disk` | z = w ∈ D; w ∉ D; D = ∅; unit disk | pole(0) = ⊤ so kernel = ⊤, `green` = 0; minorant = ⊤ off D so kernel = 0; 2π·`planarGreenKernel` = log\|1 − z̄w\| − log\|z − w\| from the pinned definition | agrees | none |
| §1.2 `measure_energy` | μ = 0; μ = δ_a; Lebesgue on D; route steps | 0 = 0; ∞ = ∞ (log cutoffs, kernel(a,a) = ⊤); potential of −Δf/(2π) is f since the minorant is harmonic; E(u_ε) = I(μ_ε, μ_ε) from −Δu_ε = 2πμ_ε | true, both directions | none |
| §1.3 `regularPart`, `regularPart_diag`, `crad_bounds`, `crad_map` | unit disk; dilation by 2; B(0,2) ∪ B(4,1/2) | h_z(z) = log\|φ′(z)\| so R(z,z) = log crad; crad(z) = 1 − \|z\|²; R(0,0) = log 2 on both; `crad` = 0 on the disconnected set; Schwarz gives crad ≤ diam | agrees with Checks | C01 |
| §2.1 `IsGFF`, `existsUnique_law`, `test_cov` | D = ∅; empty finset; density pairing | point mass; Gaussian law of the empty restriction forces P(Ω) = 1; q(L_f) = ∬ f G f = 2π‖f‖²_{H⁻¹} on both sides | consistent | none |
| §2.1 `realize_distribution` | Fourier weights in dimension 2 | Σ_k (1+\|k\|²)⁻² < ∞; coefficients ≤ C(1+\|k\|²)⁻²‖f‖_{C⁴} | route closes | none |
| §2.2 `coeff`, `IsPairing`, `exists_pairings`, `pairing_unique` | L = Jg, f = g; covariance of coefficients | Cov(a_f, a_g) = (4π²)⁻¹·4π²E(f,g) = E(f,g); distance 0 forces X = a_g(h); E[h[L]a_g] = L(g) | agrees with Check | none |
| §2.3 `IsDirichletBasis`, `basis_expansion` | L = Je_k | L(e_j) = δ_{jk}: partial sums 0 before k, ξ_k after; q(L) = 1 = ΣL(e_j)² | agrees with Check | none |
| §3.1 `markov` | U = D; U = ∅; f crossing ∂U | projection identity; X = 0 and pairing distance 0; Var X(f) = q_U(f\|_U) > 0; Π v_{L_f} is the representative of f\|_U | agrees with Check | none |
| §3.2 `IsPullback`, `pullback`, `pullback_comp` | ψ(z) = 2z; basis coefficient | g(w) = f(w/2)/4; Δ(e∘ψ) = \|ψ′\|²(Δe)∘ψ so the density pushed forward is Δe and the coefficients agree for every T; matches BP Theorem 1.57 | agrees with Check | none |
| §4.1 `pairing_circle_cov`, `circle_cov_disjoint`, `circle_cov_center`, `circle_bounds` | unit disk at 0, radii 1/2, 1/3; tangent circles; m = max(r, s, \|z−w\|) | C = log 2, variances log 2 and log 3; tangent: ∫log\|a−w\| = log\|z−w\| so C = G(z,w); log m ≤ ∫log max(s,\|a−w\|) ≤ log 2m | agrees; bound holds with 3m | none |
| §4.2 `IsCircleAverage`, `exists_circleAverage`, `circle_indistinguishable` | increment 1/2 → 1/2 − δ at 0; exponents | variance −log(1 − 2δ); p even > 6, q = p/2 > d = 3, orders below 1/2 − 3/p as StochasticCalculus §1.1 gives | agrees | none |
| §4.3 `circle_brownian` | times t, u; radius s ≥ r | Cov(B_t, B_u) = min(t,u); Cov(B_t, h_s) = −log s + log s = 0 | agrees | none |
| §4.4 `circle_projection`, `circle_uniform` | z = 1/2, r = 1/4, n = 0 | crad = 3/4, variance log 3; residual variance C − Σσ(e_j)² ≥ 0 by Bessel | agrees with Check | none |

Supplier citations of the sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | CapacityAndFinePotentialTheory §2.1 | yes | yes | Green function by the greatest harmonic minorant with Φ = −(2π)⁻¹log; bounded planar sets Greenian; monotone exhaustion, lower semicontinuity, barrier points, disk agreement |
| 1.2 | CapacityAndFinePotentialTheory §3.1 | yes | yes | energy positivity, Cauchy–Schwarz, lower semicontinuity on a fixed compact |
| 1.2 | PDE §3.4 | yes | yes | Newtonian potential theorem including n = 2; exterior-cone barriers |
| 1.3 | ClassicalArithmeticCompletion §6.20 | yes | yes | 1/\|φ′(p)\| for the normalised map, 0 off the eligible class, phase independence |
| 4.2 | StochasticCalculus §1.1 | yes | yes | metric-parameter Kolmogorov–Chentsov, exponents γ < (q − d)/p, open exhaustion |

- Downstream use: variance of the circle average in a simply connected domain, 5 clauses: field → §2.1 `IsGFF`; circle charge → §4.1 `valid`, `circle`; version → §4.2 `IsCircleAverage`; conformal radius → §1.3 `crad`, ClassicalArithmeticCompletion §6.20; value → `circle_cov_center`.
- Downstream use: jointly measurable Hölder circle process, 4 clauses: measurable map on distributions → `exists_circleAverage`; pairing → §2.2 `IsPairing`; Hölder on compacts → `IsCircleAverage.regular`, StochasticCalculus §1.1; uniqueness → `circle_indistinguishable`.
- Downstream use: one coefficient filtration in both charts, 3 clauses: basis → §2.3 `IsDirichletBasis`; transport → §3.2 `pullback`; residual → §4.4 `circle_projection`.
- Source locators checked against the text: 16 in BP (§§1.2, 1.3, 1.5, 1.8, Example 1.17, Proposition 1.18, Theorems 1.29, 1.45, 1.49, 1.52, 1.57, 1.59, Proposition 1.58, Remark 1.32 with (1.30), Lemmas 2.2, 2.9; BP lines 956–975, 1283–1320, 1673–1678, 1828–1836, 1919–1925, 2032–2104, 2664, 3142) and 3 in DS (Propositions 3.1–3.3; DS lines 619–677).
- Library declarations opened at the pin: `TauCeti.planarGreenKernel`, `TauCeti.planarNewtonianKernel`, `TauCeti.D1p0.ofTestFunctionₗ`, `inner_ofTestFunctionₗ`, `denseRange_ofTestFunctionₗ`, `TauCeti.exists_isIsonormal`, `TauCeti.exists_isNormalizedRiemannMapOn`, `TauCeti.PDE.existsUnique_isWeakSolutionDirichlet_laplacian_of_subset_ball`, Mathlib `TestFunction.monoCLM`, `ContDiffOn`, `IsBrownianReal`, `IsGaussianProcess.isPreBrownianReal_of_covariance`, `circleAverage_log_norm_sub_const_of_mem_closedBall`, `UnitAddTorus.mFourierBasis`.
- Cross-roadmap citations resolved on main: 5 supplier sections (table) and 6 in Scope and Downstream consumers (ConstructiveFieldTheoryPhi4 §7.4, ComplexComparisonPartII C7.7, ConformalMappingPartII §1.3, SecondOrderRandomFields, WienerChaosAndMalliavinCalculus, DimerModelsAndLozengeTilings).
- Dependency check: `depcheck: 169 roadmaps, 1164 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder.
- Elaboration: 32 `sorry` warnings and nothing else; the one-tactic probe (`rfl`, `simp`, `infer_instance`) on a scratch copy closed none of the 32. Elaborated types compared with the README: one difference (C01).
- Overlap check: read ChordalSchrammLoewnerEvolution, PlanarBrownianLoopSoup, AndersonWeakDisorder, SelbergClassZeros, CriticalBranchingRandomWalks, BrownianSnakeExcursions, BrownianSnake; nothing shared. The Green function stays with CapacityAndFinePotentialTheory §2.1 and the conformal radius with ClassicalArithmeticCompletion §6.20, both cited; ConstructiveFieldTheoryPhi4 §7.4 is the whole-space massive field.
- Filed text: none found.

Source independence: 19 passages compared with 2 sources, none shared; largest share BP, 16 of 19 locators; contents compared with BP: independent (Layer 1 takes BP §§1.5, 1.3, 1.2 in another order and adds the energy identity on arbitrary bounded open sets; §§2.3 and 4.4 have no BP section).

Research link: The circle-average normalisation, regularity and projections are the inputs of the Liouville measure of Duplantier–Sheffield (2011) and Berestycki–Powell (2025), Chapter 2; rests on the README's Downstream consumers and on BP Lemmas 2.2 and 2.9 as read.

Scope: mainstream mathematics — Berestycki–Powell, Gaussian Free Field and Liouville Quantum Gravity, Cambridge University Press 2025, and Duplantier–Sheffield, Inventiones mathematicae 185 (2011) 333–393, state the headline targets; both venues verified from their Crossref records; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The published Cambridge edition of BP was not read; the README cites the author manuscript of 31 January 2025, which is the version checked.
- Of the five linked files of L. Bonanno's formalisation, two were opened (the zero-boundary definitions and `exists_markovMap`); the descriptions of the other three (law uniqueness, the Markov theorem, conformal pullback) were not checked.

## Source issues

- **Misprint** in BP at Theorem 1.57, p. 49 of the author manuscript: the source says the function f ranges over the dual space of distributions on the image domain; it should be the space of test functions on the image domain; affects nothing.

## For the human reviewers

- Licence: the BP author manuscript says on its first page that it is free for personal use and not for derivative works. The README cites it by locator and links to the author's page; no passage is reused.
- Licence: `markov` has the shape of `exists_markovMap` in github.com/leobon12/lean-formalizations (`InteractingSLE/GFF/Markov.lean`), and `IsGFF` shares field names with `IsZBGFFProcess` (`LQGMetric/Field/ZeroBoundary.lean`, no licence header). Names and carriers differ.
