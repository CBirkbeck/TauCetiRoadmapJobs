# DESIGN-EntireCurvesAndGeneralTypePartIII

Design of `EntireCurvesAndGeneralTypePartIII`, §§12–16 of the four-part family begun by EntireCurvesAndGeneralType. Deliverables: `packages/EntireCurvesAndGeneralTypePartIII/design/README.md`, `packages/EntireCurvesAndGeneralTypePartIII/design/plan.json`, `packages/EntireCurvesAndGeneralTypePartIII/sources.toml` (cited_for and locator updated) and this report.

## What the design covers

Five layers, numbered as the family's §§12–16, each organised by its mathematics; every filed label is kept as a bold alias.

- **Layer 12** (Monge–Ampère bounds in the viscosity sense and the envelope of supersolutions): class P, det ≥ c at a point and in the viscosity sense, the matrix lemma and its Levi-matrix reading (12.2(d)), the upper semicontinuity of φ_min,δ (12.3(e)), regular level sets on a cone (54), the smooth minimum (55), the bump (56) and the viscosity bound of the envelope (58).
- **Layer 13** (plurisubharmonic functions in disc and viscosity form): the two definitions, the comparison with SingularHermitianMetricsAndL2Methods §0.1 (new clause 13.1(d), correction 5 of the brief), the C² criterion (new clause 13.1(e)), (4), (6), circled mollifiers 13.4(c) and (5), (7), (8), (9).
- **Layer 14** (L² estimates for ∂̄): (10), (11), (12), (13), admissible triples 14.4(a), (14), (15), (16).
- **Layer 15** (peak functions and the bump property): (17), (19), (20), the bump property 15.4(a), (21), (22).
- **Layer 16** (holomorphic functions on a branched cover): 16.1(a)–(c), (25), (26), (27), (28), (29).

Counts: 42 plan targets (27 labelled statements and 15 definitions and clauses), 49 tests; no gaps. Nothing is left to another roadmap that the target listed as owned here; nothing was merged into this target.

### Filed label → design section (for EntireCurvesAndGeneralTypePartIV)

| filed label | design section |
|---|---|
| §12(a), (b), (c) | 12.1(a), 12.1(b), 12.1(c) |
| §12(d) | 12.2(d) |
| §12(e) | 12.3(e) |
| (54) | 12.4 |
| (55), (56) | 12.5 |
| (58) | 12.6 |
| §13(a), (b); the §13 Remark; the C² criterion | 13.1(a), 13.1(b); 13.1(d); 13.1(e) |
| (4) | 13.2 |
| (6) | 13.3 |
| §13(c), (5) | 13.4 |
| (7), (8) | 13.5 |
| (9) | 13.6 |
| (10) | 14.1 |
| (11), (12) | 14.2 |
| (13) | 14.3 |
| §14 (admissible triples), (14) | 14.4(a), 14.4 |
| (15), (16) | 14.5 |
| (17) | 15.1 |
| (19) | 15.2 |
| (20) | 15.3 |
| §15 (bump property), (21), (22) | 15.4(a), 15.4 |
| §16(a)–(c) | 16.1(a)–(c) |
| (25), (26), (27), (28), (29) | 16.2, 16.3, 16.4, 16.5, 16.6 |

Part IV's citations §12(a)–(c), (58), §16(b) and (29) keep their meaning.

### Route statuses

- T1: 12.2(d), (e), (54), (55), (56), (58), 13.1(d), 13.1(e), (5), (8), (10), (13), (15), (17), (20), (22), (25), (26), (27), (28), (29).
- T2: (4), (6), (7), (9), (11), (12), (14), (16), (19), (21).
- T3: none.

Changes against the brief's "Statuses after the corrections": (55), (56) and (58) are T1 (the routes, reconstructed from FormHeightToCone.lean, FormHeightPts.lean and SpaceField.lean, are complete from (54), EntireCurvesAndGeneralTypePartII (43)(iii)–(iv) and EntireCurvesAndGeneralType §§4.3(b), 4.5(d), 4.6(f); a cited clause being T2 in its own roadmap does not make this route an outline); (5), (25), (26), (28) are T1; (19) is T2 (the brief had T3): the peak-section outline closes with constants depending on n, l, Λ only (step 2 of the route, A = (2/l)·∫|∂̄θ + θ·∂̄P/2|²e^((l/2)|z|²)|z|^(−2n), finite since |∂̄P| ≤ nΛ‖z‖_∞ by (17)). (21) stays T2 with the comparison of the weights m·w and m·w_s left to the development's HlengthBall.lean, as the brief anticipated.

## Corrections and decisions beyond the brief

1. **PDE §3.2a is on main.** The brief says it exists only in an open pull request. At main 30a4ed9, PDE has `### 3.2a Upper semicontinuous subharmonic functions` (and §3.4a), and its scope excludes viscosity solutions. (6) now states that a viscosity subharmonic function on a ball is subharmonic in the sense of PDE §3.2a, and 13.1(d) uses §3.2a's notion on complex lines. PDE becomes a supplier (§3.2a).
2. **Tau Ceti has the full Riemann extension theorem.** The brief says Tau Ceti has only the coordinate-hyperplane case. At the pin, `TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero` (`TauCeti/Analysis/Complex/RiemannExtension.lean:221`) extends a holomorphic function bounded near the common zero set of a family of analytic functions on an open subset of a finite-dimensional complex space. (26) cites it and is T1; ComplexKahlerGeometry §3.5 is no longer a supplier (named only as a boundary).
3. **(15) and (16) with the constant 1.** SingularHermitianMetricsAndL2Methods §3.8 gives ∫|u|²e^(−φ) ≤ ∫|v|²_(i∂∂̄φ)e^(−φ) with constant 1, and admissibility says exactly that F bounds |∂̄g|²_(i∂∂̄φ). So (15) is stated on all of Ω with constant 1 (the development's form, interior of a compact Q and constant 2, is a consequence, stated in the clause), and (16) likewise (route: regularisations of SingularHermitianMetricsAndL2Methods §0.3(a) on the relatively compact pseudoconvex sublevel sets, §3.8, weak limits). The Check Ω = ℂ, φ = |z|², g = conj(z) shows constant 1 is optimal. (14) keeps its constant 2, which Hörmander's three-weight argument produces.
4. **(9) by the development's route, not the Riesz measure.** The brief's correction 6 outline (Riesz measure, Lebesgue differentiation of μ, dyadic sums) needs passing the kernel bound from the regularisations to w, which is delicate. The development (HconvBall.lean) instead uses a maximal estimate for tr Lev of the regularisations (Vitali covering, mass bound by integration by parts) and a lim inf argument; with circled ρ the Green formula on complex lines gives (v_k)_s(y) − v_k(y) ≤ n·π^n·‖ρ‖_∞·Λ_0·s² directly, without a dyadic sum. The design writes that route (T2).
5. **12.3(e) states only the upper semicontinuity.** Invariance under scalars and φ_min,δ < +∞ are EntireCurvesAndGeneralTypePartII §8.2(b) and are cited, not restated.
6. **12.2(d)(i), the matrix lemma, is stated here** (correction 4): EntireCurvesAndGeneralTypePartII §8.2(e) contains the argument only inside its route.
7. **(17) is stated with Re P = v exactly** and |∂̄P(y)(u)| ≤ Λ·|y|·|u| ≤ nΛ·‖y‖_∞·‖u‖_∞ on any polydisc B(0, r) where v is smooth with |Lev v| ≤ Λ; the development's existence form (v on B(0, 3), P on B(0, 1), |Re P − v| ≤ CΛ‖y‖²) follows.
8. **(10) route**: polydisc sub-mean value from the disc form, a cover of B̄(0, 1) by Euclidean balls of radius 1/2, and SingularHermitianMetricsAndL2Methods §1.2's uniform statement with A = 1 applied to k(y + x/2)/α, giving κ = α(n, 1)/(36π)^n.
9. **(54) route** uses finitely many charts through frames (EntireCurvesAndGeneralType §4.3(b)(v)–(vi)) and the Morse–Sard theorem; the constant g avoids finitely many null sets of critical values.
10. **Harmless additions**, as the brief listed: B(t, r) ⊆ U in (58) and B(ξ, r) ⊆ U in 16.1(b)(ii).
11. **Branches** are written (U, β) (Part I writes (U, τ)); τ is the bump parameter.
12. **Shorthand citations** ("§x there", "its §x") were removed from routes so that the tools do not read them as this roadmap's ids.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None. A later roadmap on viscosity solutions of complex Monge–Ampère equations (comparison principles, Perron's method, Bedford–Taylor products, which ComplexHessianEquations and SingularHermitianMetricsAndL2Methods exclude) could consume Layers 12–13; it would be a new roadmap, not a Part II of this one.

## Gaps

None. Every prerequisite is a pinned declaration, a section of EntireCurvesAndGeneralType or EntireCurvesAndGeneralTypePartII (the family's earlier parts), a section of SingularHermitianMetricsAndL2Methods or PDE on main, or an earlier target.

## Ownership and overlap checks

- Searched (`roadmaps grep`, main and the open heads) for the objects: viscosity sub/supersolutions and the viscosity sense; plurisubharmonic in viscosity form; complex Monge–Ampère with viscosity; the bump property; peak functions; circled mollifiers; Weyl's lemma for ∂̄; Morrey–Kohn–Hörmander a priori inequalities; entire functions with polynomial growth; branched covers; positive outer measure. Findings: viscosity solutions only in HamiltonJacobiAndConservationLaws (first order; second order excluded), OptimalControlAndHamiltonJacobi, LinearHyperbolicCauchyProblems; ComplexHessianEquations excludes viscosity solutions; "peak function" in ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties is a different object (a holomorphic function on a big cell of a Shimura variety); Weyl's lemma for ∂̄ in one variable in PseudoholomorphicCurveAnalysis §3.2 (and a planar roadmap in an open pull request); "branched cover" elsewhere means topological branched covers of surfaces (BelyiMaps, SurfaceTopology); no owner of the bump property, circled mollifiers, packing near sets of positive outer measure, or functions on branched-cover data. Nothing here is owned elsewhere.
- `roadmaps overlaps SingularHermitianMetricsAndL2Methods`: one open pull request changes it; at its head the sections cited here (§§0.1, 0.3, 0.3a, 1.2, 3.1, 3.2, 3.7, 3.8, 9.1) keep their ids and statements (provenance paragraphs added). No id cited here is dropped. `roadmaps overlaps` does not accept a design-stage name, so it was not run on this roadmap.
- The base parts are board designs: EntireCurvesAndGeneralType (latest text: its round-2 repair, labels unchanged) and EntireCurvesAndGeneralTypePartII (its design; its package keeps the section ids). EntireCurvesAndGeneralTypePartII is in the merge order (last line); EntireCurvesAndGeneralType is not, so the dependency check draws no edge to it, as for Part II.
- FlatLevelSetsInPhaseTransitions (an open pull request, two-sided continuous viscosity harmonic functions) is not cited; (6) is the one-sided upper semicontinuous form.

## Library checks at the pins

Every backticked Mathlib and Tau Ceti name of the README was found at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c), and the statements used were read: `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` (Weyl.lean:416, any finite-dimensional real inner product space, finite-dimensional coefficients), `TauCeti.HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq` (Wirtinger/Weyl.lean:148), `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (PoissonIntegral/Ball.lean:443), `InnerProductSpace.HarmonicOnNhd.integral_toSphere_eq_of_continuousOn` (MeanValue/Basic.lean:242), `TauCeti.addHaar_image_criticalPoints_eq_zero` (Sard/OutermostStratum.lean:333: C^n at each point of a set U with n ≥ dim E − dim F + 1), `TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero` (RiemannExtension.lean:221), `TauCeti.leviForm_scalar_comp_apply` (the second-order term is iteratedDeriv 2 φ times |extendRCLike Df(v)|²/4 = |∂f(v)|², matching the softplus computation of (55)), `TauCeti.toMatrix₂_leviForm` (entry (k, j) = ∂²f/∂z_j∂z̄_k, so Lev(f; y; v) = ⟪v, Hv⟫), `Differentiable.exists_eq_polynomial_eval_of_isBigO_pow` (one variable; (26) extends it by induction on n), `IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div`, `MeasureTheory.tendstoUniformlyOn_of_ae_tendsto`, `MeasureTheory.Measure.measure_toMeasurable_inter_of_sfinite`, `Vitali.exists_disjoint_subfamily_covering_enlargement_ball`, `MeasureTheory.tendsto_measure_iUnion_atTop` (monotone sets, no measurability), `upperSemicontinuousOn_iInf`, `UpperSemicontinuousOn.exists_isMaxOn`, `AddCircle.span_fourier_closure_eq_top`, `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`, `LinearMap.ker_ne_bot_of_finrank_lt`, `Matrix.det_vandermonde`, `Real.smoothTransition`, `taylor_mean_remainder_lagrange`, `differentiableAt_iff_restrictScalars`. Tau Ceti's `TauCeti.SubharmonicOn` is for continuous functions only and does not cover (6).

## Adversarial pass

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| Conventions, ∂̄ | g = conj(z) on ℂ | (Dg(v) + i·Dg(iv))/2 = (conj v + conj v)/2 = conj v; ∂g = 0; agrees with the development's `fderivInProof_2` | holds | none |
| Conventions, Levi matrix | f = abs(z)² on ℂ^n | Lev(f; y; v) = abs(v)², H = I, tr Lev = n, Δf = 4n | holds | none |
| 12.1(b) | n = 1, c > 0; c ≤ 0; n = 0 | abs(m)²·Lev ≥ 1 for all abs(m)² > 1/c iff Lev ≥ c; no M; c·1 > 1 iff c > 1 and 0 ≥ 0 | holds, degenerate cases trivial | none |
| 12.1(c) | w = abs(z) on ℂ | Lev = 1/(4 abs(z)) ≥ c iff abs(z) ≤ 1/(4c); no smooth ψ ≥ abs(z) touching at 0; from below ψ = 0 gives Lev 0 < c | direction from above is the one stated | Check added |
| 12.2(d)(i) | W = diag(2, 1/4), c = 1; W = I_n; c = 0, W = −I; n = 1 | M = diag(√0.4, √3.2): abs(det M)² = 1.28 > 1, tr = 0.8 + 0.8 = 1.6 < 2, det W = 0.5; Σσ² ≥ n abs(det)^(2/n) > n; left side vacuous; w ≥ c | holds; c > 0 needed | Checks added |
| 12.2(d)(i) route | three "only if" cases | t² ⟪e,We⟫ → −∞ with abs(det)² = t²; tr = nκ, abs(det M)² = κ^n/det W, κ ∈ ((det W/c)^(1/n), 1); tr = s²Σλ_j < n, abs(det)² = μ_1² s^(2n−2) → ∞ | complete | none |
| 12.3(e) | C = ℂ², K = 0, δ = 0 | every constant γ is a supersolution (0 < 2 + e^γ), φ_min,0 ≡ −∞ | usc holds; finiteness is not part of (e) | reduced to usc, rest cited from Part II §8.2(b) |
| (54) | C = ℂ², f = abs(y_1)²/abs(y)²; cone y_1y_2 (n = 0) | critical values {0, 1} (Df = 0 on ℂ² at y_1 = 0 or y_2 = 0); g = 0 fails at (0, 1); n = 0: f constant a_i on each axis, Df = 0 on T_y = ℂy, c ∉ {−a_1, −a_2} | holds; g = 0 does not work | none |
| (55) route | constants 2, 1 at δ = 3 on ℂ² | χ = 1 − w·log(1 + e^(−1/w)) ∈ (1 − w log 2, 1); κ_w′(0) = 1/2, κ_w″(0) = 1/(4w); thresholds: λ ≤ ε ≤ 1/4 ⇒ t ≤ 0; λ ≥ 1 − ε ⇒ t ≥ 0; ε < λ < 1 − ε ⇒ abs(t) < w log((1−ε)/ε), λ(1 − λ) ≥ ε(1 − ε) ≥ ε/2 | holds | none |
| (56) route | y = e_1 in ℂ²; region bounds | d = abs(z_2)²/abs(z)²; with ε ≤ σr_1/8: ψ + σr_1 − 4ε ≥ ψ + 4ε > χ_0 + 2ε; ψ′(y) = ψ(y) − 4ε, φ(y) ≤ ψ(y) − 3ε | holds | none |
| (58) | χ(t) = (1, t), g = 1 on ℂ² | Gram(F_χ) = (1 + abs(t)²) − abs(t)² = 1; c = 1/(2e^D(1 + abs(t)²)²); witness ((1, s), (0, m)) with Gram abs(m)²; Gram(MB) = abs(det M)² Gram(B) | holds | B(t, r) ⊆ U added (harmless) |
| 13.1(e) | abs(z_1)² − ½abs(z_2)² on ℂ² | real Laplacian 4 − 2 = 2; Lev(e_2) = −1/2; m(abs(y_2 + ζ)²) = abs(y_2)² + 1, so the disc mean is w(y) − 1/2 | fails both forms, as the criterion says | Check added |
| 13.1(d) | log abs(z_1); max(log abs(z_1), −k) | −∞ on a hyperplane, not class P; truncation class P and psh | comparison restricted to class P | none |
| (4) | ψ_K = −ε abs(z_1)² + K abs(z_2)²; abs(z_1); max(Re z_1, 0) | Levi diag(−ε, K), Laplacian 4(K − ε) > 0; no touching at kinks; Jensen for max(·, 0) | holds | none |
| (6) | ℝ: abs(x), −abs(x); abs(x)² on ℝ^d; dim 0 | 0 ≤ 1/2; ψ = −Kx² touches −abs(x) with Δψ = −2K, and 0 > −1/2; d/(d+2) (1/3 for d = 1); both sides w(c) | holds; hypothesis needed | generalised to any ball of any finite-dimensional inner product space |
| (5) | abs(z)², circled ρ; ρ with first moment a ≠ 0 | w_s − w = s²m_2, m_2 ∈ (0, 1); w_s(−a) − w(−a) = −2s abs(a)² + s²m_2 < 0 for s < 2abs(a)²/m_2 | circling needed | Check added |
| (7) | c^(1/n) abs(z)²; n = 1 | Levi c^(1/n)I, det c, unchanged by mollification; Δw_s = 4c; route: ⨍_(B_e(0,t)) U − U(0) = t²ΔU(0)/(2(2n + 2)); ΔQ = 2·2n = 4n | holds | none |
| (8) | H = diag(t, 1/t), n = 2, c = 1 | λ_1 = 1/t ≥ 1/(t + 1/t) = t/(t² + 1); exponent 0 would give 1/t ≥ 1, false for t > 1 | holds with Λ^(n−1) | Check added |
| (9) | abs(z)² on B(0, 1); abs(z) at 0 | Λ = 1, every y; w_s(0) − w(0) = s·m_1 > Λs² for s < m_1/Λ; route constant n·π^n·‖ρ‖_∞·Λ_0 from ∫_𝔻 G = 1 and averages at scale abs(ξ)s | holds; positive measure, not everywhere | route changed (see 4 above) |
| (10) | κ(abs(z)²/16 − 1); max(log(abs(z)²/16), −κ); constants −M | ≤ πe^κ; 16π(1 + κ − 2 log 4) for κ ≥ 2 log 4 (area π r_0²e^κ = 16π with r_0 = 4e^(−κ/2), plus 32π log(1/r_0)); πe^M; κ = α/(36π)^n gives 4^n(9π)^nκ ≤ α | holds; κ small needed | none |
| (11) | φ = 0, n = 1; φ = a abs(z)², α = e^((a−c)abs(z)²), c > a/2 | ∫abs(∂α)² = ∫abs(∂̄α)²; left aπ/(2c − a), right c²π/(2c − a)², ∫abs(∂̄α)²e^(−φ) = (a − c)²π/(2c − a)², a(2c − a) + (a − c)² = c²; opposite sign: (2a − c)²π/(2c − a)² = 0 at c = 2a < π/3 | holds; sign matters | Checks added |
| (13) | conj(z_2) on ℂ²; n = 1 | ∂̄_1 = 0, ∂̄_2 = 1; Tau Ceti's one-variable lemma | all j needed | none |
| 14.4(a) | g = conj(z), φ = abs(z)² | abs(∂̄g(v))² = abs(v)² = Lev(φ; v): F = 1 yes, F = 1/2 no | holds | none |
| (14) | ℂ, ψ = 0, η_k = θ(z/k), g = conj(z) | ‖Dη_k‖ = ‖Dθ‖/k; T*f = −e^(−ψ)(Σδ_jf_j + Σ∂_jψ f_j) from φ_1 − φ_2 = −ψ; h = 0 gives π ≤ 2π | holds | adjoint formula corrected in draft |
| (15), (16) | ℂ, φ = abs(z)², g = conj(z), F = 1, w = 0 | ∫conj(z)·conj(z^k)e^(−abs(z)²) = 0 for k ≥ 0, so ∫abs(conj(z) − h)²e^(−abs(z)²) ≥ π = ∫Fe^(−φ) | constant 1 holds and is optimal | constant 2 → 1 (see 3) |
| (17) | abs(z)²; (Re z)² | P = abs(y)², ∂̄P(y)(u) = y·conj(u), bound attained; Lev((Re z)²) = abs(u)²/2, P = y·Re y, abs(∂̄P) = abs(y)abs(u)/2; without the factor 2, Re P = (v + v(0))/2 | holds | explicit P, Re P = v exactly |
| (19) | v = l abs(z)², n = 1; rate β > l | c² = l/(π(1 − e^(−l))); normal-families limit h_∞ with abs(h_∞)² ≤ Ce^((l−β)abs(y)²) → 0, h_∞ = 0, against ∫ ≥ 1 | holds; rate ≤ l | T3 → T2 |
| (20) | closed unit disc; a point; route constants | ≈ π/(36s²) lattice points, k s² ≈ π/36; k s² → 0; θ·λ(B_e(0,1))(6√n)^(2n) < (ε/2)^(2n) < π^n ε^(2n), cubes ≥ μ_0/(2·9^n s^(2n)) | holds; c independent of ε | none |
| 15.4(a) | w = 0 on a disc, C = 1 | ∫abs(∂̄g)² = ¼∫abs(∇g)² ≥ (j²/4)τm∫abs(g)², j ≈ 2.405, j² ≈ 5.783, so C < 4/j² ≈ 0.692 | fails, as det ≥ c > 0 is needed in (21) | Check added |
| (22) | ψ = Re(az); ψ constant; general ψ | ∂ψ(y)(h) = ah/2, remainder 0, ratios unchanged; mτ·(nK/(2τm)) = nK/2, ratio factor ≤ e^(nK) | holds | none |
| 16.1 | P = t, Δ = 1; P = t² − ξ, Δ = 4ξ | 4ξ = −4P + 2t·∂_tP; h = t holomorphic on Z | holds | none |
| (25) | Lev(ℓ) at ξ = (1, 0) ∈ ℂ²; trivial cover | ((1 + 1)·1 − 1)/4 = 1/4 for e_1, 2/4 = 1/2 for e_2; D_ξ of area πρ_a(ξ); C = c_1/ρ_min | holds; C independent of w, l, g | T2 → T1 |
| (26) | P = t(t − ξ), Δ = ξ² | (2t − ξ)² = 4P + ξ²; h = t/ξ (0 and 1 on the sheets) needs s_1 = 1/ξ for e = 0; Δh = ξt for e = 1; Δ^d = ±N(b)·disc | e ≥ 1 needed; e = d works | Riemann extension from Tau Ceti |
| (27) | trivial cover, n = 1, w = abs(ξ)² | ∫ρ_a abs(ξ)^(2j)e^(−mabs(ξ)²)(1 + abs(ξ)²)^(−τm) < ∞ for all j; route: ‖g − h_g∘β‖² ≤ (C_25/C′)‖g‖² ≤ ‖g‖²/4 with C′ = max(C, 4C_25) | holds | none |
| (28) | trivial cover, n = 1, a = 0, h = ξ^q, w = jℓ | L² iff j > q + 1; E′ = a² + 2na″² + E deg Δ | holds; E, E′ independent of h, w, i, j, A | none |
| (29) | trivial cover, w = aℓ; a = 0, b = 0 | Levi det a^n(1 + abs(ξ)²)^(−(n+1)); binom(D + n, n) ≥ (ma)^n/n! ≥ Cτm^n for τ ≤ a^n/(C n!); a = 0: psh bounded above on ℂ^n is constant, constants fail det ≥ c > 0 | holds; growth a > 0 forced | none |
| Summary headlines | against (4), (58), (21), (29) | same hypotheses and quantifier order (C before τ before m; E before m) | agree | none |

Context checks: every statement on ℂ^n uses the polydisc B(y, s) of ‖·‖_∞ as in the development; (6) is the only statement on a general finite-dimensional real inner product space with Euclidean balls; the Euclidean balls of SingularHermitianMetricsAndL2Methods §§1.2 and 3.7(a) are converted explicitly in the routes of (10) and (19). Weighted integrals are lower integrals throughout; no statement switched to Bochner integrals except the mollifications, used only for bounded Borel functions.

## Sources

- AAC26 only, the same work and key as in Parts I and II; no new source, nothing requested in `needs-references.toml`.
- Read for this design (cached extractions): HolomorphicPeakFunctions/Space.lean (all statements of steps 4–22 and the definitions), HyperbolicCones/Brody.lean (steps 54–58), HyperbolicCones/EqnRoot.lean (steps 23–29 and the branch conditions), HyperbolicCones/Cone.lean (supersolutions and their infimum), AnalyticStepProofs/BirationalData.lean (step numbering; step k at extraction line 12 + k), PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean (the step implications), and the proof files AnalyticStepProofs/SpaceField.lean (58), FormHeightToCone.lean (55), FormHeightPts.lean (56), ArithmeticHyperbolic2.lean (27), HolomorphicCurveEstimates/HconvBall.lean (9), PlurisubharmonicWeights/HlengthBall.lean (21, structure only), HolomorphicPeakFunctions/EqOrNeCircleAverageConst.lean (4), PlurisubharmonicWeights/VolumeBall.lean (6).
- Not readable: PlurisubharmonicWeights/DifferentiableOnConstHM.lean (proof of (14)) and PlurisubharmonicWeights/NormIdentityKey.lean (proof of (26)) are refused by the sources service as "not a document", the known quirk for some files of this repository. Both exist at the commit; their statements were read in Space.lean and EqnRoot.lean, and neither route needs their proofs.
- Locators in the README are files and step numbers of the development; no extraction line numbers are used there.

## Checks run

- Dependency check:

      candidate: EntireCurvesAndGeneralTypePartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
      depcheck: 43 roadmaps, 145 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- `validate_plan`: `[]`. `design_summary`: "design of EntireCurvesAndGeneralTypePartIII: 5 layers, 27 targets, 49 tests, 0 gaps".
- `roadmaps resolve` on the README: no Lean name found nowhere; the two "citations found nowhere" are EntireCurvesAndGeneralType §3.1 and EntireCurvesAndGeneralTypePartII §8.2, the family's earlier parts, which are board designs and not yet roadmap folders.
- Manifest check (`manifest_text_problems`): `[]`; no field over 1000 characters.

## Suspicious text

None found in the brief's inputs, the sources or the roadmaps read.
