<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38953#issuecomment-7853381897 -->
Review (claude) of 68aeb86

Verdict: accepted

**Source independence:** 15 sampled statements and 8 further passages (the definitions of 17.1(a), 18.1 and 18.4, the form of 19.1, the statement of (62), and the docstrings of `IsClosedHomogeneous`, `HasNoEntireCurve` and `modelPoints`) compared with 1 source (25 of its files), no prose shared: the cited files are Lean code without prose. Three short formal bodies coincide with the source's (see C02 and the human reviewers). Largest share AAC26, 18 of 18 locators; contents compared with AAC26 (its folders and the order of its steps 59–63, 69, 81, 83–85): independent — Layer 18 groups steps 60, 63, 69, Layer 19 steps 61, 81, Layer 20 step 62, and the order 17 → 18 → 19 → 20 → 21 is forced by the needs lines of 18.2, 19.3, 20.1 and 21.1.

**Research link:** Theorems A and B are the statements "no entire curve on the cone, or hyperbolicity modulo a hypersurface section, implies general type" that the Alpöge–Anonymous–Claude development (2026) combines with a Bombieri–Lang hypothesis to get finiteness of rational points (AAC26, AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean, read); (59) is Brody's reparametrisation lemma. Rests on AAC26 and the README's Downstream consumers.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for Theorems A, B and 21.1, carried only by the unrefereed Alpöge–Anonymous–Claude Lean development (statements read at its steps 59–63, 69, 81, 83–85). Field: mathematics (complex hyperbolicity). No author match with the submitter. Fit: the lowest rung uses Tau Ceti's Levi form and Dirichlet problem and Mathlib's Borel–Carathéodory theorem.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted: no finding. Every statement of Layers 17–21 was recomputed (routes, Checks and the arithmetic of the count in 21.1), the fifteen sampled targets were read against the source development at the files and steps the README names, every cited section of the three earlier parts was opened and states what is used, and `Suggested.lean` elaborates at the pins with `sorry` as its only warning and no padding. There are three small corrections and two format notes, none blocking. Two facts about the suppliers and one about reuse are for the human reviewers.

**Source independence:** 15 sampled statements and 8 further passages (the definitions of 17.1(a), 18.1 and 18.4, the form of 19.1, the statement of (62), and the docstrings of `IsClosedHomogeneous`, `HasNoEntireCurve` and `modelPoints`) compared with 1 source (25 of its files), no prose shared: the cited files are Lean code without prose. Three short formal bodies coincide with the source's (see C02 and the human reviewers). Largest share AAC26, 18 of 18 locators; contents compared with AAC26 (its folders and the order of its steps 59–63, 69, 81, 83–85): independent — Layer 18 groups steps 60, 63, 69, Layer 19 steps 61, 81, Layer 20 step 62, and the order 17 → 18 → 19 → 20 → 21 is forced by the needs lines of 18.2, 19.3, 20.1 and 21.1.

**Research link:** Theorems A and B are the statements "no entire curve on the cone, or hyperbolicity modulo a hypersurface section, implies general type" that the Alpöge–Anonymous–Claude development (2026) combines with a Bombieri–Lang hypothesis to get finiteness of rational points (AAC26, AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean, read); (59) is Brody's reparametrisation lemma. Rests on AAC26 and the README's Downstream consumers.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for Theorems A, B and 21.1, carried only by the unrefereed Alpöge–Anonymous–Claude Lean development (statements read at its steps 59–63, 69, 81, 83–85). Field: mathematics (complex hyperbolicity). No author match with the submitter. Fit: the lowest rung uses Tau Ceti's Levi form and Dirichlet problem and Mathlib's Borel–Carathéodory theorem.

## C01 — The framed map (1, ξ) of the trivial cover is cited at "EntireCurvesAndGeneralType §6.5, Examples", which is not where it stands

A reader who opens §6.5 of the base finds its definition, clauses (h) and (i) and one Check about n = 0, and no example of an adapted framed map. The map u(p) = (1, ξ), u_1 = (0, 1) with the presentation (ξ, T − X, 1), Gram = 1 and B = 1 is the second bullet of the Examples that close Layer 6 of the base. In the Check of 19.3 (line 297), write "EntireCurvesAndGeneralType Layer 6, Examples".

## C02 — The manifest says that no identifier or line of the development is reused, and the README and the Lean file say otherwise

The `version_note` of the entry AAC26 in `sources.toml` ends "No identifier or line of it is reused." The README's own Conventions (Sources, line 31) say that the names `pts` and `Cone` are the development's, and three bodies of `Suggested.lean` coincide with the development's token for token apart from the name of the ambient space: `HasNoEntireCurve` (lines 92–94) with AAC26 lines 45–46 of Brody.lean, `IsClosedHomogeneous` (lines 197–199) with AAC26 lines 48–49, and the structure `ProjectiveVariety` field for field with the structure in P/AbcPolynomialMethod/AbcStatements/ProjVariety.lean. These are definitions that can hardly be written another way, so this is no copying of expression; but the sentence of the manifest is not true as written and a reader of the licence note would rely on it. Replace it with what the README says: the names `pts` and `Cone` are the development's, and the formal statements of the definitions restated in `Suggested.lean` agree with the development's where the mathematics leaves one form.

## C03 — Three needs lines omit a section their route uses

An implementer who takes the needs line as the list of inputs is short by one item in each case. Step 3 of the route of 18.3 bounds FS(y + Y(0); Y′(0)) by |Y′(0)|²/|y|², which is the third clause of EntireCurvesAndGeneralType §4.2(a), and the opening of that route takes two facts from 18.2 (its step 1 and its first Check); the needs line of 18.3 (line 176) lists neither §4.2(a) nor 18.2. The statement and route of (62) are written with Φ_(δ,φ), which is EntireCurvesAndGeneralType §4.5; the needs line of 20.1 (line 332) and the Dependencies of Layer 20 list §4.4 and not §4.5. Add "EntireCurvesAndGeneralType §4.2(a)" and "18.2 (route only)" to the first and "EntireCurvesAndGeneralType §4.5" to the other two. No cycle arises: 18.2 precedes 18.3, and Layer 17 already needs §4.2(a).

## N01 — The planned consumer is named with different parts here and in the base

Downstream consumers (line 420) names "EffectiveBombieriLangAndLangVojta and its Parts III and IV"; the base's Downstream consumers name "EffectiveBombieriLangAndLangVojta and its Parts II–IV". No roadmap of that name is on main, in an open pull request, in the merge order or on the board; the README rightly calls it planned. Use one list of parts in both.

## N02 — The guard `x ∈ C.pts →` in `Cone.HasLocalDerivativeBound` is redundant

`Cone.HasDerivativeBound C x D` holds for every x off the cone (no disc in the cone has X(0) = x; a three-line proof elaborates), so the body `∀ᶠ x in 𝓝 y, x ∈ C.pts → C.HasDerivativeBound x D` equals the development's unguarded form. Harmless; a clause in the docstring would say so.

## Verified sound

**Elaboration.** `lake env lean` on `packages/EntireCurvesAndGeneralTypePartIV/Suggested.lean` from the content repository: four warnings `declaration uses sorry` (lines 204, 231, 246, 255), nothing else. No `set_option`, no sorry'd data, no `lemma`, eleven imports all existing at the pins (ten Mathlib modules, `TauCeti.Analysis.InnerProductSpace.FubiniStudy`).

**Padding probe, all four theorems.** Each `sorry` replaced in turn by `simp`, `rfl`, `infer_instance`, `trivial`, `simp_all`, `exact?`, `aesop`: 28 attempts, 28 failures. None of the four restates a definition, mirrors a Check or treats a boundary case.

**Signatures.** `#check @name` on the four theorems and on `Cone.HasLocalDerivativeBound`, `modelPoints`, compared with the README: (59) has `∃ D, 0 ≤ D ∧ ∀ X, …` with D chosen before X (D depends on S only); 21.1 carries `[Algebra k K] [Algebra k ℂ]`, the transcendence basis `Fin n → K`, `IsModel k x`, `C.pts = modelPoints k x`, `aeval x h ≠ 0`; Theorems A and B carry `[Algebra k ℂ]` and the basis in `↥V.functionField`; B has G with `∃ d, G.IsHomogeneous d` and `G ∉ V.I`. No binder is lost; the generality equals the README's (all n ≥ 0, where the development has n ≥ 1; the README says so at 21.1–21.3 and proves n = 0 separately).

**Headline theorems.** The README names four (Theorem A, Theorem B, Brody's lemma on a cone, general type from local derivative bounds); all four are stated, and the module docstring says all are statable. All 22 backticked names the README attributes to this roadmap are declared in `Suggested.lean` (16 restated carriers, 3 definitions, 4 theorems; `Cone.pts` counted with `Cone`). The restated `Cone`, `Cone.pts`, `fsLength` and `Cone.HasDerivativeBound` agree token for token with those in the `Suggested.lean` of EntireCurvesAndGeneralTypePartII; the namespaces differ, so no fully qualified name is declared twice.

**Library declarations opened at the pins** (name, file): `Complex.borelCaratheodory`, Mathlib/Analysis/Complex/BorelCaratheodory.lean (hypotheses 0 < M, Re f ≤ M on the ball: as the README quotes); `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq`, Analysis/Complex/Harmonic/Analytic.lean; `AnalyticOnNhd.circleAverage_log_norm`, Analysis/Complex/JensenFormula.lean (needs f(c) ≠ 0; the divisor terms `log(R‖c − u‖⁻¹)` are ≥ 0 on the closed disc, as step 3 of 19.2 uses); `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`, Analysis/Complex/Liouville.lean; `Complex.differentiableOn_update_limUnder_of_bddAbove`, Analysis/Complex/RemovableSingularity.lean (vector-valued, as 17.1(d) needs); `DifferentiableOn.hasFPowerSeriesOnBall`, Analysis/Complex/CauchyIntegral.lean; `HasFPowerSeriesOnBall.tendstoUniformlyOn`, Analysis/Analytic/Basic.lean; `TendstoLocallyUniformlyOn.deriv` and `Complex.differentiableOn_tsum_of_summable_norm`, Analysis/Complex/LocallyUniformLimit.lean; `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff`, Analysis/Analytic/IsolatedZeros.lean; `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`, Analysis/Analytic/Uniqueness.lean; `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv`, RingTheory/MvPolynomial/EulerIdentity.lean; `MvPolynomial.funext`, Algebra/MvPolynomial/Funext.lean; `Matrix.det_mul`; `IsCompact.exists_isMaxOn`, Topology/Order/Compact.lean. Tau Ceti: `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`, TauCeti/Analysis/PDE/PoissonIntegral/Ball.lean; `TauCeti.le_of_laplacian_nonneg_le_frontier`, TauCeti/Analysis/InnerProductSpace/Laplacian/WeakMaximumPrinciple.lean; `TauCeti.leviForm_comp_apply`, TauCeti/Analysis/Complex/LeviForm/Basic.lean; `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose`, TauCeti/LinearAlgebra/Matrix/Determinant/Rectangular.lean; `TauCeti.fubiniStudyHermitian`, TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean, whose body is `(‖z‖²⟪v, w⟫ − ⟪v, z⟫⟪z, w⟫)/(π‖z‖⁴)`: π times the real part at (V, V) is the README's FS, and the value at (e_1; e_2, e_2) is 1/π. 20 declarations, all present, none missing.

**Sources, the seeded sample (15 of 15 verified; no locator was flagged as unverified by the author).** "Step k" was checked as the k-th field of the structure in AH/AnalyticStepProofs/BirationalData.lean (85 fields): 59 ↦ the implication ending in the Brody statement, 60 ↦ transport from sets without entire curves, 61, 62, 63 (derived from steps 18 and 30), 69, 81 (derived from the bound of step 77 and step 61, as the README says), 83, 84, 85.

- 17.1: the three conditions of a closed homogeneous set, AAC26 lines 48–49; clause (d) is the README's own strengthening of the private division lemma inside the proof file of step 60 (AH/AnalyticStepProofs/SpaceMvPolynomial.lean), which divides on the disc of radius 1/2 by a function differentiable at 0.
- 17.2: AH/HolomorphicCurveEstimates/SpaceEqBall.lean has 0 ∉ S, 64R² ≤ FS and the bound 16, as the README reports; the README's 4R² and 16/9 are its own route.
- 17.3: AH/PlurisubharmonicWeights/DifferentiableOnEqBall.lean has 0 < r < R, the bound B ≥ 0, Im h(0) = 0, the lower bound e^(−(B+1)r²) and the upper bound N, as the README reports.
- 17.4: AAC26 lines 51–52 (statement, with ∃ D and no sign condition; the README's D ≥ 0 is justified in its route); proof in BrodyCondition.lean; gluing in SpaceNeDeriv.lean (hypotheses L_(m+1) = e^(ψ_m)·L_m on the disc of radius m + 1, conclusion an entire f with f′(0) = c·L_0′(0) + a·L_0(0)).
- 18.1: the conclusions of AAC26 lines 54–58 and of Chain.lean, `∃ D, ∀ᶠ x in 𝓝 y, …`; the derivative condition itself in Cone.lean.
- 18.2: AAC26 lines 54–58: a arbitrary polynomial map, b homogeneous of degree e > 0, a(y) ∈ S ∪ {0}, b(a(y)) = h(y)·y, conclusion at h(y) ≠ 0. 18.3: Chain.lean: adds a homogeneous of degree e′ and a(y) ∉ Δ; Δ arbitrary. Proofs in the two files named.
- 18.4: the condition on S in Dominates.lean (y ≠ 0 and vanishing of every homogeneous G with G(x) = 0). 18.5: step 69 in Dominates.lean, including 0 < e, both homogeneities, h(x)·G(a(x)) ≠ 0 and the closed-homogeneity of S(V); proof in AH/LogGeneralType/MvPolynomialIsHomogeneousCondition.lean.
- 19.1: the form Σ_i Σ_α l_(i,α)·y_i·minor_α and the framed maps, AAC26 lines 60–78. 19.2: AAC26 lines 80–85 (m > 0, j ≤ (1 + δ)m, (i), (ii) with exponent (n + 2)m, conclusion where (fg)(u(p)) ≠ 0); proof in HboundCompare.lean. 19.3: step 81 in Dominates.lean; proof in HbmaxHcons.lean.
- 21.1: step 83 in Dominates.lean with 0 < n; inputs in HyperbolicFiniteCondition.lean; proof in AddSubOfLe.lean. 21.2: step 84 with 0 < n; final theorem in IntegralFilter.lean; route in CharZeroRingHom.lean; model in RelevantCoord.lean.
- 21.4: the status of every statement it lists was read in the three earlier parts: §4.4(c), §4.6(e), §4.6(f), §4.7(g), §5.3(a), §5.6(e)(ii), §6.2(a)(iii), §6.2(b), §6.4(f), §3.2(c)(ii) are T2 in the base; (44), (45), (46), (48), (50) are T2 in Part II; (16) and (21) are T2 in Part III, and the needs lines of (25), (27), (28), (29), (58) there give the chains as the Remark states them.

The 15 proof files fetched contain no `sorry`, `admit` or `axiom`.

**Adversarial table** (sampled targets, headlines, values computed here).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.1(a) | S = ∅; unit sphere; {y_0 ≠ 0}; empty intersection | ∅: 0 ∉ ∅, {0} closed, scalar law vacuous: is one (also elaborated). Sphere: e_1 in, 2e_1 out. {y_0 ≠ 0} ∪ {0} misses its limit point (0, 1). ⋂∅ = ℂ^N ∋ 0 | Checks true; "nonempty family" needed | none |
| 17.1 Check (cubic) | f = σ³·(℘, ℘′, 1) at 0 | σ³℘ = z + …, σ³℘′ = −2 + O(z⁴), σ³ = z³ + …: f(0) = (0, −2, 0), f′(0) = (1, 0, 0), FS = (4·1 − 0)/16 = 1/4 | true | none |
| 17.1(d) | X = (z, z²); X = (z − 1/2)(1, z) | p = z, X̃ = (1, z); second: X(0) = (−1/2, 0), X′(0) = (1, −1/2), FS = ((1/4)(5/4) − 1/4)/(1/16) = 1 = FS((1,0); (0,1)) | true | none |
| 17.2 | z_0 = 1/2, w = 1/2; X = (1, Mz) | φ(1/2) = 4/5, φ′(1/2) = 12/25, (3/4)(12/25) = 9/25 = 1 − 16/25. u(z) = 2R(1 − \|z\|²)/(1 + 4R²\|z\|²), max 2R at 0, Y = (1, ζ), FS = (1 + \|ζ\|²)⁻² ≤ 1 ≤ 16/9. General: FS(Y) ≤ (1 − \|ζ\|²/λ²)⁻² ≤ 16/9 for \|ζ\| < λ/2, and R ≤ λ/2 | true | none |
| 17.3 | Y = (1, z), Λ = 1; Λ = 0 | Δ(v − H) = Δv ≥ 0; Δ(H − v − Λ(r′² − \|z\|²)) = 4Λ − Δv ≥ 0; so −Λr′² ≤ v − H ≤ 0. Example: (1 + \|z\|²)/(1 + r′²) ∈ [1/(1 + r′²), 1], and 1/(1 + r′²) ≥ e^(−r′²) ≥ e^(−2r²). Λ = 0: ratio ≡ 1 | true; upper bound 1 (source: N) is correct | none |
| (59) | N = 0, 1; S = ∅; S = ℂ² ∖ {0}; punctured line | N = 1: FS = (\|y\|²\|V\|² − \|ȳV\|²)/\|y\|⁴ = 0, D = 0. ℂ² ∖ {0}: discs (1, Rz), FS = R², unbounded, hypothesis fails ((1, z) entire). Step 3: \|Re ψ\| ≤ (Λ + 1)(m + 2)²/2, ψ(0) real; step 5: θ_(m+1) − θ_m = E_m + (ψ_m − E_m) = ψ_m; step 6: FS = 1 ≠ 0 | true; hypothesis needed | none |
| 18.1 | C = ℂ²; cone y_1y_2 = 0 | ℂ²: FS(x; Rv) = R²\|v\|²/\|x\|², no bound. Axes: discs are λ(z)·v, FS = 0, D = 0. Off pts the bound is vacuous (elaborated) | true | N02 |
| 18.2 | Veronese a, b = (w_0, w_1), h = y_0, at x = (1, 1) and (1, 0), V = (0, 1) | b(a(y)) = (y_0², y_0y_1) = y_0·y. x = (1,1): FS(x; V) = 1/4; a(x) = (1,1,1), DaV = (0,1,2), FS = (15 − 9)/9 = 2/3; κ = 3/2; 1/4 ≤ 1. x = (1,0): 1 ≤ 1·1. Degrees: deg h = ee′ − 1 = 1 | true | none |
| 18.3 | y = (1, 0), x = (1, s); Δ = S; Δ = ∅ on ℂ² ∖ {0} | ν = 1/(1 + \|s\|²), Y = (0, s), \|Y\|² = \|s\|² = \|y\|²(1/ν − 1). Cauchy: FS ≤ ε/((1 − ε)r_k²) = k²/4 < k². Δ = S: empty conclusion. Step 6: h(q)·q = c^e·h(y)·y | true; both directions of the exceptional set tested | C03 |
| 18.4 | x = (1, t); (1, t, t²); (1, u², u³); non-homogeneous variant | I_x = 0; (Y_0Y_2 − Y_1²); cusp: gradient (y_2², −3y_1², 2y_0y_2) = 0 at (1, 0, 0), tangent space of dimension 3 ≠ 2. Variant: (1,1,1) in, (2,2,2) out (2 ≠ 4) | true; homogeneity needed | none |
| 18.5 | ℙ¹ with the model (1, t, t²); identity case | a = (Y_0², Y_0Y_1), b = (X_0², X_0X_1, X_1²), h = Y_0³; b(a(Y)) − hY = (0, 0, Y_0²(Y_1² − Y_0Y_2)) ∈ I_x; deg h = 3 = ee′ − 1. General: deg h = (e − 1) + ed = e(d + 1) − 1 | true | none |
| 19.1 | y = (1, ξ), Q = ((1, ξ), (0, 1)), c = 2, Λ = diag(1, 3) | P_l = 1; P_l(2y; ΛQ) = 2·3 = 6 = c·det Λ·P_l; without y_i: 3 | true | none |
| 19.2 | exponent bookkeeping; ℂ² with (1, ξ) | Step 4: (j + r)·log Gram + (j + r − E)·log\|X\|² with j + r = (1 + δ)m, E = (n + 2)m gives m·Φ_(δ,0). Example: (ii) forces j ≥ 3m + deg f(1, ·), so δ ≥ 2; directly m(Φ) − Φ(centre) = −(2 − δ)·log(1 + R²) | true | none |
| 19.3 | degrees in step 3; K = k(t) | f(S)·S_b^E = Δ^(e+1+E)·g(x)·s·x_b^E and ξ̂_i^j·g(S)·Δ^E = Δ^(e+1+E)·g(x)·ξ̂_i^j; \|u\|^(2E) ≤ (M + 1)^(E−1)·Σ_b\|u_b\|^(2E); sections at (3m, j): degree ≤ j − 3m, so δ ≥ 2 | true | C01 |
| (62) | (W2); negative control δ = 2 on ℂ² | (1 + δ) + (n + 1 − δ) = n + 2, A = (1 + δ)·log B + γ. Control: constants are supersolutions for δ < 2 + e^γ, so φ_min,2 = −∞; (W2) gives w ≤ A, impossible with det ≥ c > 0 | true; (H1) needed | C03 |
| 21.1 | a = 1, τ = 1/2, E_1 = 3, m = 10; general inequalities; n = 0 | j_0 = 9, j_1 = 18, i = 9 ∈ [4, 10), j_1 + 1 = 19 < 20. General: E_1 + 1 ≤ i < mτ + E_1 + 2 ≤ 2mτ; ν_m ≤ C′·i·(j_1 + 1)^(n−1) < 2C′(a + 2)^(n−1)τm^n < C_1τm^n ≤ ν_m. Cubic: dim H(3m, j) = 9(j − m), C′ = 9. Genus 2: degree 2j − 3d(m − j), a = 3d/(3d + 2) < 1 | true; quantifier order C_1, then τ and E_1, then m as stated | none |
| Theorem A | ℙ¹; cubic; V = (1, (X_1)); G = 1 in 18.5 | ℙ¹: (1, z) entire, κ = −∞; cubic: entire curve, κ = 0; dimension 0: S(V) one punctured line, K = k of general type in dimension 0 (m = 0, ω = 1). 1 ∉ I as I is proper | consistent in all three | none |
| Theorem B | ℙ¹ with any G ≠ 0; G = 1 | d_S ≡ 0 on ℂ² ∖ {0} (length log((R + 1)/(R − 1)) → 0), two non-proportional points off G = 0 violate the hypothesis. G = 1: exceptional set empty; the instance elaborates. G ∉ I prime in characteristic 0 does not vanish on S(V), so the hypothesis is not empty | consistent | none |
| `IsOfGeneralType` (restated) | m = 0 with n ≥ 1; n = 0 | m = 0, ω = 1: g_i regular on every valuation ring forces g_i integral over k, so not independent: m = 0 does not trivialise n ≥ 1. n = 0: m = 0, ω = 1 works | the definition is not vacuous | none |

**Supplier citations.** EntireCurvesAndGeneralTypePartII was read at the head of its open pull request, EntireCurvesAndGeneralTypePartIII in its package on the board, EntireCurvesAndGeneralType in its design on the board (see the human reviewers). One row per section and roadmap.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.1 | EntireCurvesAndGeneralType §§1.1(a), 4.2(a) | yes | yes | S(V) stable and S(V) ∪ {0} closed is the second bullet of 1.1(a); the scaling law keeps the label (a) |
| 17.2, 17.3 | EntireCurvesAndGeneralType §4.2(a) | yes | yes | Lev(log\|·\|²) = FS |
| (59) | EntireCurvesAndGeneralType §§1.2(b), 3.2(c)(iii), 4.2(a) | yes | yes | (iii) is in eventual form, which step 4 needs (G_(m,k) exists for k > m only) |
| 18.1 | EntireCurvesAndGeneralType §4.1; EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | same definition, same Lean body |
| 18.2 | EntireCurvesAndGeneralType §§4.1, 4.2(a); EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | FS ≤ \|V\|²/\|y\|² |
| 18.3 | EntireCurvesAndGeneralType §§1.2(c), 4.3(b)(i), (iii)–(vi); EntireCurvesAndGeneralTypePartII §8.4(c) | yes | yes | scaling, symmetry and triangle inequality of d_S are proved in 1.2(c) |
| 18.4 | EntireCurvesAndGeneralType §§1.1(a), 2.1, 4.7(g), 4.3(b)(iv), (vii) | yes | yes | 4.7(g) defines "a cone of x" by pts = S_x |
| 18.5 | EntireCurvesAndGeneralType §§1.1(a), 2.1 | yes | yes | third bullet of 1.1(a) |
| 19.1 | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(iii), (iv), 6.5 | yes | yes | P_l(p) of 6.5 is P_l(u(p); F(p)) |
| 19.2 | EntireCurvesAndGeneralType §§3.1(b)(i), 4.2(a), 4.3(b)(iii), (iv), 4.5, 6.1, 6.5; EntireCurvesAndGeneralTypePartII §8.4(d) | yes | yes | the envelope condition quantifies over X, B holomorphic near the closed disc, as step 2 takes them |
| 19.3 | EntireCurvesAndGeneralType §§5.1, 5.2, 6.1, 6.3, 6.4(e), 6.5; EntireCurvesAndGeneralTypePartII §8.4 | yes | yes | see C01 for the Examples pointer |
| (62) | EntireCurvesAndGeneralType §§4.4, 6.1, 6.2(a)(i), (iii), 6.5; EntireCurvesAndGeneralTypePartII §§8.2(b), 8.3, 8.4(c), (d), 11.2; EntireCurvesAndGeneralTypePartIII §§12.1, 12.6, 16.1(b), 16.6 | yes | yes | (53) asks δ ≥ 0 and the envelope condition at the level of the supersolution: step 2 applies it at δ′ > δ; (58) asks n ≥ 1 and a bound uniform over supersolutions |
| 21.1 | EntireCurvesAndGeneralType §§1.4(e), 5.2, 5.3(b), 5.4(c), 5.6(e), 6.5(h), (i); EntireCurvesAndGeneralTypePartIII §16.6 | yes | yes | (29) asks X_0 = Δ^e, a ≥ 0, b ∈ ℕ, n ≥ 1 and gives E ∈ ℕ; 5.6(e) asks n ≥ 1; 6.5(h) does not ask smoothness |
| 21.2, 21.3 | EntireCurvesAndGeneralType §§1.1(a), 1.2(b), (c), 1.4(e), 2.1, 2.4(d), 4.7(g) | yes | yes | 2.4(d) asks characteristic 0, which ι gives |
| Downstream consumers | EntireCurvesAndGeneralType §1.2, Remark | yes | yes | the base's review asked for a change to that Remark (it holds for sets stable under scalars); the Remark of 17.1 here is stated for such sets only |

The base's Conventions write labels as "§4(d)(iv)"; this README writes "§4.5(d)(iv)" (section, then clause), as Parts II and III do. Each such label names one clause.

**Dependency check.** Output: `depcheck: 45 roadmaps, 152 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every needs line and Dependencies paragraph writes another roadmap's sections with its full name and a sign; no shorthand, no bare list. `additions.json` is empty and the package adds nothing to a supplier; no gap token or "must provide" line.

**Duplication audit.** By object, over main and the open pull requests: "Brody" occurs only as an author on lens spaces; "entire curve", "hyperbolic modulo" and the chain pseudo-distance occur in no other roadmap in this sense; Zalcman's lemma and Kobayashi hyperbolicity are excluded by BlochLandauAndSchottky (its scope paragraph, read); BallQuotientsAndComplexHyperbolicLattices §10.1 and GeometricFreyMazur are as the README's boundary paragraph describes them. The pinned Mathlib and Tau Ceti have no Brody lemma, no general type and none of the 22 names (Tau Ceti has a private `chainDist` in Analysis/Convex/LocalToGlobal.lean, another object in another namespace). The three sibling parts own what they are cited for; this README restates none of their statements, and its `Suggested.lean` restates carriers only, as the Scope section says.

Overlap check: read EntireCurvesAndGeneralTypePartII, BlochLandauAndSchottky, ComplexHessianEquations, SingularHermitianMetricsAndL2Methods, OptimalControlAndHamiltonJacobi; nothing shared (the derivative bound and envelope condition at a point are owned by EntireCurvesAndGeneralTypePartII §8.4 and cited here; Jensen's formula on a disc by ComplexHessianEquations §7.1 through the base's §3.1).

**Completeness.** 17 statements and definitions, each with hypotheses, a locator, a route and a needs line (C03 for three omissions); five layers, each with Examples and Dependencies; 35 Check bullets evaluated, all true, each separating the statement from a named variant or a failing instance. No process residue, no machine path, no LaTeX delimiters, no HTML anchor.

Downstream use: Theorem A, 6 clauses: projective variety V → EntireCurvesAndGeneralType §1.1(a) (`ProjectiveVariety`); dimension n → Mathlib `IsTranscendenceBasis` on `V.functionField`; ι → `Algebra k ℂ`; S(V) → §1.1(a) (`ProjectiveVariety.complexCone`); no entire curve → §1.2(b) (`HasNoEntireCurve`); general type → §§1.3(d), 1.4(e) (`IsOfGeneralType`).

Downstream use: Theorem B, 8 clauses: the six of Theorem A with hyperbolicity in place of entire curves; G homogeneous, G ∉ I → Mathlib `MvPolynomial.IsHomogeneous`; hyperbolic modulo {G^ι = 0} → §1.2(c) (`HasChain`, `chainDist`, `IsHyperbolicModulo`). Scratch instance with G = 1 elaborates with `MvPolynomial.isHomogeneous_one` and the properness of I; it needed no further hypothesis.

Downstream use: (59), 4 clauses: closed homogeneous S → 17.1(a) (`IsClosedHomogeneous`); no entire curve → §1.2(b); holomorphic discs → Mathlib `DifferentiableOn` on `ball 0 1`; FS → §4.2 (`fsLength`, Tau Ceti `TauCeti.fubiniStudyHermitian`).

## Not verifiable

- The proofs of the source development were not compiled here; the statements were read, and the files were searched for `sorry`, `admit` and `axiom`.
- EntireCurvesAndGeneralType exists as a design, not as a package or a roadmap: its sections were read at the head of its design, whose text may still change.
- The status of (41) in EntireCurvesAndGeneralTypePartII, named in the Remark of 21.4, was not opened; the other statuses were.
- Ownership against open pull requests was checked through the search over their heads, not by reading each of the 47 listed roadmaps.

Automatic checks set aside as false positives: the two citations reported as resolving nowhere (EntireCurvesAndGeneralType is a design and EntireCurvesAndGeneralTypePartIII a package on the board, not yet in the roadmap repository), and the five Lean names reported as occurring nowhere in the pinned libraries (each is declared in `Suggested.lean`, as the README says).

## Source issues

- none

## For the human reviewers

- Supplier status: EntireCurvesAndGeneralType, cited in every layer, exists only as a board design whose review asked for changes, and is absent from the merge order; Part III is a board package, Part II an open pull request. Whether Part IV proceeds first is yours to decide.
- Licence: three definitions of `Suggested.lean` (`HasNoEntireCurve`, `IsClosedHomogeneous`, `ProjectiveVariety`) coincide in body with the Apache-2.0 development AndrewVSutherland/alpoge-anon-claude (HyperbolicCones/Brody.lean, AbcStatements/ProjVariety.lean); names differ.
- Scope: README line 12 says Theorems A and B have one source, an unrefereed Lean development; no refereed statement of them was found in the README, and none was searched for beyond it. Decision 1 is applied.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "68aeb86c32f3c625b0045652d1fdd5323319a1c6", "job": "REV-PKG-EntireCurvesAndGeneralTypePartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
