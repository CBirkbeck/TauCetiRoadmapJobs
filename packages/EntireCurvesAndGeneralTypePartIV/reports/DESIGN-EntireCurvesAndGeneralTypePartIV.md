# DESIGN-EntireCurvesAndGeneralTypePartIV

Design of `EntireCurvesAndGeneralTypePartIV`, §§17–21 of the four-part family begun by EntireCurvesAndGeneralType. Deliverables: `packages/EntireCurvesAndGeneralTypePartIV/design/README.md`, `packages/EntireCurvesAndGeneralTypePartIV/design/plan.json`, `packages/EntireCurvesAndGeneralTypePartIV/sources.toml` (AAC26 entry: locator, version note and cited_for updated) and this report.

## What the design covers

Five layers, numbered as the family's §§17–21 and organised by their mathematics; every filed label stays visible as a bold alias.

- **Layer 17** (derivative bounds from the absence of entire curves): closed homogeneous sets 17.1(a); the division of a disc in S ∪ {0} by its zeros, a new own clause 17.1(d); the reparametrisation 17.2(b); normalised lifts 17.3(c); the uniform bound (59) in 17.4.
- **Layer 18** (transport of derivative bounds): local derivative bounds 18.1; transport from sets without entire curve 18.2(a) [step 60]; transport from hyperbolicity modulo a set 18.3(b) [step 63]; the set S_x of a model 18.4; the maps between S_x and S(V) 18.5(c) [step 69].
- **Layer 19** (the envelope condition from a section): the form P_l with its scaling law and the frame-free comparison 19.1; 19.2(a) [step 61]; 19.3(b) [step 81].
- **Layer 20** (the weight at the threshold): (62) in 20.1.
- **Layer 21** (counting sections and the two theorems): 21.1(a) [step 83]; Theorem A, 21.2(b) [step 84]; Theorem B, 21.3(c) [step 85]; the assembly remark 21.4.

Counts: 17 plan targets (5 definitions, 12 theorems), 36 tests; no gaps. Nothing that the target lists as owned here is left to another roadmap; nothing was merged into this target.

### Filed label → design section

| filed label | section | plan id |
|---|---|---|
| §17(a), closed homogeneous sets | 17.1(a) | 17.a |
| new own clause, division by zeros | 17.1(d) | 17.d |
| §17 step 1, reparametrisation (triage R17(b)) | 17.2(b) | 17.b |
| §17 step 2, normalised lifts (triage R17(c)) | 17.3(c) | 17.c |
| (59) [step 59] | 17.4 | 17.59 |
| local derivative bounds | 18.1 | 18.1 |
| §18(a) [step 60] | 18.2(a) | 18.a |
| §18(b) [step 63] | 18.3(b) | 18.b |
| S_x | 18.4 | 18.4 |
| §18(c) [step 69] | 18.5(c) | 18.c |
| P_l(y; Q) | 19.1 | 19.1 |
| §19(a) [step 61] | 19.2(a) | 19.a |
| §19(b) [step 81] | 19.3(b) | 19.b |
| (62) [step 62] | 20.1 | 20.62 |
| §21(a) [step 83] | 21.1(a) | 21.a |
| §21(b) Theorem A [step 84] | 21.2(b) | 21.b |
| §21(c) Theorem B [step 85] | 21.3(c) | 21.c |
| the assembly | 21.4 (Remark) | none |

### Route statuses

- T1: every statement of this roadmap: 17.1(d), 17.2, 17.3, (59), 18.2, 18.3, 18.5, 19.1, 19.2, 19.3, (62), 21.1, 21.2, 21.3.
- T2, T3: none here. The outlines on which the two theorems rest are listed in 21.4, from the latest texts of the earlier parts: EntireCurvesAndGeneralType §§4.4(c), 4.6(f), 4.7(g), 5.3(a), 5.6(e)(ii), 6.2(a)(iii); EntireCurvesAndGeneralTypePartII (41) for k ≥ 2, (44), (45), (46), (48), (50); EntireCurvesAndGeneralTypePartIII (16), (21) and its other T2 statements upstream of (27).

## Corrections and decisions beyond the brief

1. **Theorems A and B are stated in full (correction 1)** in 21.2 and 21.3, with the predicates of EntireCurvesAndGeneralType §§1.1(a), 1.2(b), 1.2(c) and 1.4(e). They are stated for every dimension n: for n = 0 the conclusion holds outright (EntireCurvesAndGeneralType §1.4(e), second bullet), and the n ≥ 1 restriction of the development is recorded in the locators and in a Check. 21.1 is likewise stated for every n.
2. **Cite, do not re-prove (correction 2).** S(V) closed homogeneous is the first bullet of 17.1(a), cited from EntireCurvesAndGeneralType §1.1(a); 18.3 uses EntireCurvesAndGeneralType §1.2(c) for the scaling, symmetry and triangle inequality of d_S; S_x (18.4) is shown to be S(V_x) for the projective variety (M, I_x), which also identifies it with the points of the cones of EntireCurvesAndGeneralType §4.7(g) and §6.5(h); the framed-map constant is EntireCurvesAndGeneralType §6.5's B; (W1) is EntireCurvesAndGeneralTypePartIII §16.1(b)(ii).
3. **(59) is T1 (correction 4).** The reparametrisation is stated in the stronger form FS(X(0); X′(0)) > 4R² ⇒ bound 16/9 (the development's 64R² ⇒ 16 follows; witness: the discs (1, Mz) reparametrise to (1, ζ)). The normalised lift is stated for every bound Λ ≥ 0, with upper bound 1 (the development has N). Steps 3–5 of the route use Mathlib's Borel–Carathéodory theorem, EntireCurvesAndGeneralType §3.2(c)(iii) coordinatewise, and Taylor polynomials with `Complex.differentiableOn_tsum_of_summable_norm` for the gluing; all names were read at the pin.
4. **New own clause 17.1(d)** (dividing a disc with values in S ∪ {0} by its zeros on a slightly larger disc than 𝔻̄). Both transport statements use it; the development has the same lemma on a disc of radius 1/2 inside the proof of step 60 (AnalyticStepProofs/SpaceMvPolynomial.lean).
5. **Routes reconstructed and checked against the development's proof files** (read through the sources service): 18.2 (pointwise transport FS(x; V) ≤ κ(x)·FS(a(x); Da(x)V) from Euler's identity and the invariance of FS); 18.3 (local chains through EntireCurvesAndGeneralType §4.3(b)(v)–(vi), the cone Γ_ε about y, the Cauchy estimate in the chart Y = abs(y)²X/⟪y, X⟫ − y, and a limit point off ℂy at chain distance 0); 18.5 (explicit a_i = Y_0·A_i^hom, b_j = B_j and h = Y_0^(e−1)·T(A^hom) of degree ee′ − 1, the construction of AH/LogGeneralType/MvPolynomialIsHomogeneousCondition.lean); 19.2 (the meromorphic quotient Ψ = f(X)·P_l(X; Q)^j/(g(X)·X_0^E) is bounded on 𝔻̄ by the pointwise bound, hence holomorphic, and Jensen's formula `AnalyticOnNhd.circleAverage_log_norm` closes the estimate; this matches AH/LogGeneralType/HboundCompare.lean); 19.3 (common denominator Y_0·B_x, hypothesis (i) from the homogeneous relations of x, (ii) from EntireCurvesAndGeneralType §§5.1 and 6.4(e), the hypersurface from §6.3; matches AH/ModelsAndBlowups/HbmaxHcons.lean); (62) (matches AH/AnalyticStepProofs/FrameSpace.lean: the lower bound −D from (53) at levels δ′ > δ given by (43)(ii), extended from the dense set q ≠ 0 by continuity, then (58) along each branch); 21.1 (the slope a as the infimum of j/m over nonzero sections, a ≥ 1, then the count of EntireCurvesAndGeneralType §5.6(e)(ii) against (29) and §6.5(i), with the ceiling arithmetic of AH/LogGeneralType/AddSubOfLe.lean).
6. **Theorem A uses G = 1** in 18.5 (homogeneous of degree 0, not in the proper ideal I), as the development does (AH/AnalyticStepProofs/CharZeroRingHom.lean); Theorem B uses h′ = h·G(a).
7. **Branches are (U, β)** as in Part III; the framed-map constant is B (Part I's name); the polynomials of Layer 19 are f, g; the nonzero polynomial in ξ is q; the circle mean m(u) is distinguished from the integer m by writing integer products with a dot.
8. **Correction 5 applied:** the cubic Check uses the explicit lift σ³·(℘, ℘′, 1), not the lifting Remark of EntireCurvesAndGeneralType §1.2.
9. **No citation of a Remark as a statement.** The classical readings (EntireCurvesAndGeneralType §5.4's Remark) appear only in Checks marked as such.
10. **For EntireCurvesAndGeneralType (correction 6, not a change here):** its Downstream consumers line for this part omits §1.1(a) (Theorems A and B, 18.5) and §3.1(b)(i) (19.2), and also §§2.1, 4.1, 4.3(b), 4.4, 4.5, 5.1, 5.2, 5.4(c), 5.6(e), 6.1, 6.3 and 6.5, which this design cites. A later revision of that roadmap may add them.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None. A roadmap on Kobayashi hyperbolicity of complex spaces (Brody's theorem for compact complex manifolds, the Kobayashi pseudo-distance) would be a new roadmap that compares itself with (59) and EntireCurvesAndGeneralType §1.2(c); the logarithmic analogue of Theorem B, kept as a named hypothesis by the EffectiveBombieriLangAndLangVojta targets, would be a new roadmap reusing (59), 18.2, 18.3 and 19.2.

## Gaps

None. Every prerequisite is a pinned declaration, a section of EntireCurvesAndGeneralType, EntireCurvesAndGeneralTypePartII or EntireCurvesAndGeneralTypePartIII (the family's earlier parts), or an earlier target of this roadmap.

## Ownership and overlap checks

- `roadmaps grep -i` (main and the open heads) for Brody, "entire curve", "hyperbolic modulo", reparametri, "closed homogeneous", "Kobayashi (pseudo|hyperbol|metric|distance)" and EntireCurvesAndGeneralType. Findings agree with the triage: Brody only as E. J. Brody of the lens spaces (GeometricTopology); "entire curve" only in unrelated senses (the whole curve of a fibre); "hyperbolic modulo" and the family's name nowhere; "closed homogeneous" only for homogeneous quotients of groups; Kobayashi in BlochLandauAndSchottky (an exclusion), BallQuotientsAndComplexHyperbolicLattices §10.1 (distance-decreasing maps and hyperbolic embedding of ball quotients, on main) and GeometricFreyMazur (inside one route). No roadmap owns closed homogeneous sets, Brody's lemma in any form, local derivative bounds, their transport, S_x, the envelope condition from sections, the weight at the threshold, the counting argument or the two theorems.
- None of the 45 open roadmap pull requests of the brief's list is a family member or owns these objects; `roadmaps overlaps` does not accept a design-stage name, and the three suppliers are board designs, not open pull requests, so no id cited here can be dropped by an open revision.
- The base parts are board designs, read at their latest texts: EntireCurvesAndGeneralType at its round-2 repair (labels unchanged from the submitted design), EntireCurvesAndGeneralTypePartII at its package (section ids of its design), EntireCurvesAndGeneralTypePartIII at its round-2 repair. Every cited section and clause was checked to exist there with the statement used. EntireCurvesAndGeneralTypePartII is in the merge order (last line); EntireCurvesAndGeneralType and EntireCurvesAndGeneralTypePartIII are not, so the dependency check draws no edge to them, as for the earlier parts.
- The reader of the content repository (`gen_umbrella` `Tree.refs`, run on a scratch tree holding this README and the three supplier texts) resolves every citation: EntireCurvesAndGeneralType §§1.1–6.5 (24 sections), EntireCurvesAndGeneralTypePartII §§8.2, 8.3, 8.4, 11.2, EntireCurvesAndGeneralTypePartIII §§12.1, 12.6, 16.1, 16.6, and 18 own units; no unresolved id. A first draft had "§6.3, 1/(fg)…", which the reader took as Layer 1 of the base; the sentence was rephrased, and the shorthand "§x there" was replaced by the roadmap's name throughout.

## Library checks at the pins

Mathlib 9a422c5, Tau Ceti f98bd9c. Every backticked name of the README was found and its statement read: `Complex.borelCaratheodory` (BorelCaratheodory.lean:109, M > 0, Re f ≤ M on the ball), `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq` (Harmonic/Analytic.lean:74), `AnalyticOnNhd.circleAverage_log_norm` (JensenFormula.lean:524: analytic on the closed ball, f(c) ≠ 0, the divisor terms are nonnegative for analytic f), `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` (Liouville.lean:80), `Complex.differentiableOn_update_limUnder_of_bddAbove` (RemovableSingularity.lean:101), `DifferentiableOn.hasFPowerSeriesOnBall` (CauchyIntegral.lean:716, on a closed ball), `HasFPowerSeriesOnBall.tendstoUniformlyOn` (Analytic/Basic.lean:918), `TendstoLocallyUniformlyOn.deriv` (LocallyUniformLimit.lean:157), `Complex.differentiableOn_tsum_of_summable_norm` (LocallyUniformLimit.lean:174), `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff` (IsolatedZeros.lean:178), `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero` (Uniqueness.lean:205), `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv` (EulerIdentity.lean:76), `MvPolynomial.funext`, `Matrix.det_mul`, `IsCompact.exists_isMaxOn`; Tau Ceti `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (PoissonIntegral/Ball.lean:443), `TauCeti.le_of_laplacian_nonneg_le_frontier` (Laplacian/WeakMaximumPrinciple.lean:83: continuous on a compact K, C² with nonnegative Laplacian on its interior, bounded by a bound on the frontier), `TauCeti.leviForm_comp_apply`, `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose` (Determinant/Rectangular.lean:92), `TauCeti.fubiniStudyHermitian`. `TauCeti.montel` (Montel/Basic.lean:65) maps into any proper complex normed space, so the coordinatewise use of EntireCurvesAndGeneralType §3.2(c)(iii) in (59) could also cite it directly. `roadmaps resolve` reports no Lean name found nowhere; it does not check Mathlib and Tau Ceti names on this host, hence the hand check above.

## Adversarial pass

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| Conventions, FS | e_1, e_2 in ℂ²; (1, 0), (0, M) | FS = 1 (Tau Ceti's form 1/π); FS = M² | holds | none |
| 17.1(a) | ℂ² minus 0; punctured line; unit sphere; y_0 ≠ 0 | yes; yes; e_1 in, 2e_1 out; (0, 1) in the closure of the union with 0 | the three conditions are independent | Checks added |
| 17.1(a), cubic | lift f = σ³(℘, ℘′, 1) | f(0) = (0, −2, 0), f′(0) = (1, 0, 0), FS = (4·1 − 0)/16 = 1/4 | S(V) has an entire curve | Check (correction 5) |
| 17.1(d) | (z, z²); (z − 1/2)(1, z) | order min(1, 2) = 1, X̃ = (1, z); dividing by z² gives (1/z, 1); FS(X(0); X′(0)) = ((1/4)(5/4) − 1/4)/(1/16) = 1 = FS((1, 0); (0, 1)) | least order needed; FS preserved | new clause |
| 17.2(b) | z_0 = 1/2, w = 1/2; X = (1, Mz) | φ = 4/5, φ′ = 12/25, (3/4)(12/25) = 9/25 = 1 − 16/25; u(z) = 2R(1 − abs(z)²)/(1 + 4R²abs(z)²), λ = 2R, Y = (1, ζ), FS(Y; Y′) = (1 + abs(ζ)²)^(−2) | holds; constant 16/9 at abs(ζ) < λ/2: (1 − 1/4)^(−2) | hypothesis 4R², bound 16/9 |
| 17.3(c) | Y = (1, z), Λ = 1; Λ = 0 | Lev(log(1 + abs(z)²)) = (1 + abs(z)²)^(−2) ≤ 1; H = log(1 + r′²); ratio in [1/(1 + r′²), 1]; r′² ≤ 2r² and 1/(1 + r′²) ≥ e^(−2r²); Λ = 0 gives ratio 1 | holds; maximum principle signs: Δ(H − v − Λ(r′² − abs(z)²)) = 4Λ − Δv ≥ 0 | B parameter Λ, upper bound 1 |
| (59) | N = 1; ℂ² minus 0; cubic cone; punctured line | FS ≡ 0; FS((1, 0); (0, R)) = R²; R²/4; FS(λv; λ′v) = 0 | holds; no-entire-curve hypothesis needed | none |
| (59), step 3 | bounds of step 2 | 2 Re ψ ∈ [−(Λ+1)(m+2)², (Λ+1)(m+1)²], so abs(Re ψ) ≤ (Λ+1)(m+2)²/2; ψ(0) real | Borel–Carathéodory applies (M > 0) | none |
| (59), step 5 | θ_m = Σ_(j<m) E_j − Σ_(j≥m)(ψ_j − E_j) | θ_(m+1) − θ_m = E_m + (ψ_m − E_m) = ψ_m; e^(−θ_(m+1))G_(m+1) = e^(−θ_m − ψ_m)e^(ψ_m)G_m | consistent gluing | none |
| 18.1 | ℂ²; cone y_1y_2 = 0 | FS(x; Rv) = R²abs(v)²/abs(x)²; discs in one axis, FS = 0 | none / D = 0 | Checks added |
| 18.2(a), degrees | Veronese a, b = (w_0, w_1), h = y_0 | b(a(y)) = (y_0², y_0y_1) = y_0·y; h(cy) = c^(ee′−1)h(y), ee′ − 1 = 1 | consistent | Check |
| 18.2(a), step 2 | x = (1, 1), V = (0, 1); x = (1, 0) | FS(x; V) = 1/4; a(x) = (1, 1, 1), Da(x)V = (0, 1, 2), FS = (15 − 9)/9 = 2/3; κ = 1·3/(1·2) = 3/2; 1/4 ≤ 1; at (1, 0) both sides 1 | inequality holds, sharp at (1, 0) | Check |
| 18.2(a), e ≥ 1 | b of degree 0 | b(0) ≠ 0 possible, so a(x) = 0 not excluded | e ≥ 1 used in step 1 | none |
| 18.3(b), step 3 | y = (1, 0), x = (1, s) | ν = 1/(1 + abs(s)²), Y = (0, s), abs(Y)² = abs(s)² = abs(y)²(1/ν − 1); r_k² = 4(ε/(1 − ε))/k² gives the bound k²/4 < k² | Cauchy step correct | Check |
| 18.3(b), step 6 | a(q) = c·a(y), c ≠ 0 | b(a(q)) = c^e b(a(y)): h(q)q = c^e h(y)y, h(q) ≠ 0 on Γ_ε, so q ∈ ℂy, against ν(q) = 1 − ε < 1 | contradiction valid; a(y) ∉ Δ used | none |
| 18.3(b), Δ | Δ = S; Δ = ∅ with ℂ² minus 0 | conclusion empty; S not hyperbolic modulo ∅ | consistent | Check |
| 18.4 | (1, t); (1, t, t²); all G; cusp (1, u², u³) | S_x = ℂ² minus 0; conic; (1, 1, 1) in, (2, 2, 2) out (2 ≠ 4); gradient (y_2², 2y_0y_2, −3y_1²) = 0 at (1, 0, 0), tangent space ℂ³ of dimension 3 ≠ 2 | homogeneity needed; cusp has no cone | Checks added |
| 18.5(c) | coordinate model; V = ℙ¹, x = (1, t, t²) | a = b = id, h = 1, G(v) ≠ 0; a = (Y_0², Y_0Y_1), b = (X_0², X_0X_1, X_1²), h = Y_0³, b(a(Y)) − hY = (0, 0, Y_0²(Y_1² − Y_0Y_2)) ∈ I_x | degrees (e, e′) = (2, 2), deg h = 3 = ee′ − 1 | Checks |
| 19.1 | ℂ², c = 2, Λ = diag(1, 3) | P_l = 1; P_l(2y; ΛQ) = 2·3 = 6; variant without y_i gives 3 | scaling law c·det Λ | Check |
| 19.2(a), step 1 | y = y_0·u(p′) | LHS = abs(y_0)^(2d+2E)·abs(f(u′))²·abs(u′)^(2E)·abs(P_l(y; Q))^(2j) ≤ c·abs(g(y))²·abs(y_0)^(2E)·(abs(P_l)²(1 + abs(ξ′)²))^j ≤ c·B^j·abs(g(y))²·abs(y_0)^(2E)·(abs(y)²Gram(Q))^j | holds | none |
| 19.2(a), steps 4–5 | logarithmic algebra | log abs(Ψ)² + t(lG + lX) − log(cB^j) ≤ (j + t)(lG + lX) − E·lX = m(1+δ)lG − m(n+1−δ)lX; centre: −j·lX − m(n+1−δ)lX = t·lX − E·lX | both inequalities exact | none |
| 19.2(a) | ℂ², trivial cover, g = y_0^d | Gram((1, ξ), (0, 1)) = 1, B = 1; (ii) forces j ≥ 3m + deg f(1, ·), so δ ≥ 2; disc (1, Rz): Gram = R², mean − centre = −(2 − δ)log(1 + R²) | consistent with Part II §8.4 Checks | Check |
| 19.2(a), sign | t < 0 | the term t·(log Gram + log abs(X)²) has mean ≥ centre value, so t < 0 reverses it | j ≤ (1 + δ)m needed | Check |
| 19.3(b) | K = k(t), x = (1, t), presentation (t, T − X, 1) | sections at (3m, j) are polynomials of degree ≤ j − 3m; nonzero iff j ≥ 3m; δ ≥ 2 | consistent with 19.2 | Check |
| 19.3(b), step 3 | homogeneity | f(S(ξ, t)) = Δ^(e+1)f(x); s·x_b^E·g(x)·Δ^(e+1+E) = f(S)·S_b^E; (Σ abs(u_b)²)^E ≤ (M + 1)^(E−1)Σ abs(u_b)^(2E) | bound (ii) obtained | none |
| (62) | ℂ², K = 0, δ = 2 | (H2) with q = 1; (H1) fails; γ is a supersolution at level 2 iff 2 < 2 + e^γ: all γ, φ_min,2 = −∞; (W2) gives w ≤ A on ℂ, Liouville | (H1) cannot be dropped | Check |
| (62), (W2) | trivial cover of ℂ² | w = −(2 − δ)ℓ + φ_min,δ, right side A − (2 − δ)ℓ; A = (1 + δ)log B + γ uses 1 + δ ≥ 0 | δ ≥ 0 used | Check |
| (62), step 2 | quantifier order | D from (H1) at the branch point, before φ; δ′ from (43)(ii) depends on φ, q on δ′; density of q ≠ 0 removes the dependence | uniform in φ | none |
| 21.1(a) | a = 1, τ = 1/2, E_1 = 3, m = 10 | j_0 = 9, j_1 = 18, i = 9 ∈ [4, 10), 2mτ = 10, j_1 + 1 = 19 < 20 | arithmetic holds | Check |
| 21.1(a), C_1 | C′ = 0 | ν_m ≤ 0 < C_1τm^n | contradiction still reached | none |
| 21.1(a), classical | plane cubic; genus 2, degree d | a = 1, dim H(3m, j) = 9(j − m); degree 2j − 3d(m − j) ≥ 2 iff j/m ≥ (3d + 2/m)/(3d + 2), inf = 3d/(3d + 2) < 1 | consistent with κ = 0 and general type | Checks |
| 21.2, 21.3 | ℙ¹; cubic; n = 0 | (1, z) entire curve; d_S ≡ 0 on ℂ² minus 0; κ(k(t)/k) = −∞; σ-lift; punctured lines, algebraic k(V) | consistent | Checks; stated for all n |

Context and generality: every statement carries its hypotheses in its own sentence (no standing variable block); the generalities are those of the development or wider (17.2 with 4R² and 16/9, 17.3 for every Λ with bound 1, 21.1–21.3 for every n). Vacuity: (62) states its formula for every curvature field and proves existence through EntireCurvesAndGeneralType §4.4(c); 19.2's hypothesis (i) ties f, g to the framed map; no statement quantifies over data unrelated to the construction. Duplication by object: Tau Ceti and Mathlib have no Brody, Kobayashi, entire-curve or chain declaration (grep at the pins), so nothing here restates the library.

## Sources

- AAC26 only, the key of Parts I–III. The recorded fetch stays HyperbolicCones/Brody.lean; the manifest's locator, version note and cited_for (sections 17.1–21.3) were updated.
- Read for this design (cached extractions, all at commit 91ea0fd, none with sorry, admit or axiom): HyperbolicCones/Brody.lean, Chain.lean, Cone.lean, SpaceMvPolynomial.lean, EqnRoot.lean; AnalyticStepProofs/BirationalData.lean (step k at extraction line 12 + k), SpaceMvPolynomial.lean, FrameSpace.lean, CharZeroRingHom.lean, RelevantCoord.lean, IntegralFilter.lean; ModelsAndBlowups/Dominates.lean, HbmaxHcons.lean, HyperbolicFiniteCondition.lean; LogGeneralType/HboundCompare.lean, AddSubOfLe.lean, MvPolynomialIsHomogeneousCondition.lean; HolomorphicCurveEstimates/BrodyCondition.lean, SpaceEqBall.lean, SpaceNeDeriv.lean; PlurisubharmonicWeights/DifferentiableOnEqBall.lean, ConeConditionPtsConditionCondition.lean. LogGeneralType/IsLogGeneralType.lean, named in the Boundaries, was fetched into a scratch manifest to confirm it (158 lines, the definitions of logarithmic general type, no sorry).
- Checked against the statements: (59) at AAC26 Brody.lean line 51–52; (60) at lines 54–58 (b homogeneous of degree e > 0, no homogeneity on a); (61) at lines 80–85 (f, g homogeneous of one degree, 0 < m, j ≤ (1 + δ)m, hypotheses (i), (ii)); (62) at lines 87–92 (0 < n, 0 ≤ δ); (63) at Chain.lean lines 24–30; steps 69, 81, 83 and Theorems A, B at Dominates.lean lines 68–75, 166–170, 179–182, 22–24, 26–29; the reparametrisation at SpaceEqBall.lean lines 48–52; the lifts at DifferentiableOnEqBall.lean lines 77–82; the division lemma at AnalyticStepProofs/SpaceMvPolynomial.lean lines 149–153.
- Not readable: R. Brody, *Compact manifolds and hyperbolicity*, Trans. Amer. Math. Soc. 235 (1978), DOI 10.1090/S0002-9947-1978-0470252-3. A fetch of the publisher's PDF through the sources service, into a scratch manifest, gave HTTP 403 again (as at triage). No statement depends on it: the route of 17.2 is self-contained, and "Brody's lemma" is used only as the name of the statement. It is not recorded in `sources.toml`, not cited in References, and not requested; `needs-references.toml` was not written.
- Locators in the README are files and step numbers of the development; no extraction line numbers are used there.

## Checks run

- Dependency check (`gate --candidate … --only EntireCurvesAndGeneralTypePartIV`):

      candidate: EntireCurvesAndGeneralTypePartIV is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
      depcheck: 43 roadmaps, 145 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- `validate_plan`: `[]`. `design_summary`: "design of EntireCurvesAndGeneralTypePartIV: 5 layers, 17 targets, 36 tests, 0 gaps".
- The design lane's README scanners (process residue, LaTeX, TeX residue, PR numbers, private paths, layer ids, target ids): no hit. `board.file_problems` on the four deliverables: `[]`. `manifest_text_problems` and `sources.validate_manifest`: `[]`.
- `roadmaps resolve` on the README: no Lean name found nowhere; the three "citations found nowhere" are EntireCurvesAndGeneralType §§1.1, EntireCurvesAndGeneralTypePartII §8.4 and EntireCurvesAndGeneralTypePartIII §12.1, the family's earlier parts, which are board designs and not yet roadmap folders.

## Suspicious text

None found in the brief's inputs, the sources, the supplier texts or the roadmaps read.
