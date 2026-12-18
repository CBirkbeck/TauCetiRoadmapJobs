<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38622#issuecomment-7849060864 -->
Red team round 2 pass a (claude) of 4c696cb

Verdict: accepted

**Source independence:** 20 statements (19 steps and the form Q) and 6 further passages (Conventions, the routes of (33), (38), (41) and (52), the Remark of 11.2) compared with 1 source, none shared (the source file is Lean code without prose); largest share AAC26, 32 of 32 locators; contents compared with AAC26 (the order of its step statements): independent, the README's order is 33, 35, 36, 40, 41, 34, 37, 42 | 43, 45, 44, 46 | 38, 39 | 48–51 | 52, 53, grouped by subject. Only AH/HyperbolicCones/Regular.lean was readable in this pass; the definitions file and the other cited files were not (see Not verifiable).

**Research link:** Layers 7–11 are the analytic estimate (steps 33–53) in the proof that a projective variety whose punctured cone carries no entire curve has function field of general type, as formalised by Alpöge–Anonymous–Claude (2026); (41) is a Wiener–Hopf factorisation beside the Fejér–Riesz theorem of PositiveDefiniteSequencesAndToeplitzForms §4.1. Rests on the README's Summary and on AAC26, AH/HyperbolicCones/Regular.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test: all four headlines are carried only by the unrefereed Alpöge–Anonymous–Claude development (GitHub repository, commit 91ea0fd, read through the sources service). Field: mathematics (complex analysis and geometry). No author match with the pull request's author. Fit: the lowest rung uses Tau Ceti's disc algebra, Levi form and block Toeplitz operators.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Source independence: 20 statements (19 steps and the form Q) and 6 further passages (Conventions, the routes of (33), (38), (41) and (52), the Remark of 11.2) compared with 1 source, none shared (the source file is Lean code without prose); largest share AAC26, 32 of 32 locators; contents compared with AAC26 (the order of its step statements): independent, the README's order is 33, 35, 36, 40, 41, 34, 37, 42 | 43, 45, 44, 46 | 38, 39 | 48–51 | 52, 53, grouped by subject. Only AH/HyperbolicCones/Regular.lean was readable in this pass; the definitions file and the other cited files were not (see Not verifiable).

Research link: Layers 7–11 are the analytic estimate (steps 33–53) in the proof that a projective variety whose punctured cone carries no entire curve has function field of general type, as formalised by Alpöge–Anonymous–Claude (2026); (41) is a Wiener–Hopf factorisation beside the Fejér–Riesz theorem of PositiveDefiniteSequencesAndToeplitzForms §4.1. Rests on the README's Summary and on AAC26, AH/HyperbolicCones/Regular.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test: all four headlines are carried only by the unrefereed Alpöge–Anonymous–Claude development (GitHub repository, commit 91ea0fd, read through the sources service). Field: mathematics (complex analysis and geometry). No author match with the pull request's author. Fit: the lowest rung uses Tau Ceti's disc algebra, Levi form and block Toeplitz operators.

**Summary.** No finding; one small correction and two format notes, none blocking. All eleven remarks of round 1 are settled at this head (ten repaired, one declined with a reason that holds), and no repair introduced an error. The second pass recomputed every statement, Check and worked example of the five layers and of the unit added to BanachAlgebras, compared the six Lean theorems with their README statements, and resolved every library name and every citation of a roadmap on main. One matter remains outside what a pass can settle, as in round 1: the base roadmap EntireCurvesAndGeneralType is readable only as a design on the board.

## Round 1: the earlier remarks at this head

| remark | status | witness at 4c696cb |
|---|---|---|
| pass a C01, pass b C01 (uniqueness of (40), (41) credited to the steps) | repaired | 7.5, both locators: "step 40, which states existence; the uniqueness is this roadmap's addition; proof of existence in …", and the same for step 41. AAC26 lines 82–83 and 85–88 state existence only, as the new wording says. |
| pass a N01 ("embeds 𝒟(ℂ)") | repaired | 7.1, last bullet: "Restriction to 𝔻̄ maps 𝒟(ℂ) onto a subalgebra of Tau Ceti's disc algebra". |
| pass a N02 (needs lines) | repaired | (43): "8.1, 8.2(a), 8.2(b), (e), (f)"; (44): "8.1, (a), (f)"; (46): "8.1, 8.2(a), (41), …"; (52): "8.2(a), 9.1, …"; (53): "8.2(a), 8.4(c), 8.4(d), …"; Layer 11 Dependencies: "Layer 8 (8.2(a), 8.4, (46))". Every added id is an earlier section. |
| pass a N03 (shorthand citations) | repaired | "ToeplitzOperators §2.3" in the paragraph on Toeplitz operators; "beside EntireCurvesAndGeneralType §4.3" in 8.1(f). |
| pass b C02 (NoncommutativeGeometry N2 not named) | repaired | The paragraph on idempotents now says that N2 conjugates a smooth path by the solution of a linear differential equation. Read in NoncommutativeGeometry N2 on main (the paragraph on Fréchet algebras: e′ = [x, e], x = [e′, e], u′ = xu, "in every Banach algebra"): the new sentence is accurate. |
| pass b C03 (one theorem against "two theorems") | repaired | Summary, first sentence: "…; and the variant in which the punctured cone is hyperbolic modulo the zero set of a homogeneous form not vanishing on the variety." |
| pass b N01 (uniqueness cited from the existence theorem) | repaired | (41), step 4, the needs line and the Tau Ceti contract name `IsCompact.eqOn_zero_of_eqOn_of_tendsto_cocompact`. Opened at the pin (`TauCeti/Analysis/Complex/SeparationOfSingularities.lean`): K compact inside V open, g holomorphic on V, h holomorphic off K with limit 0 at infinity, g = h on V ∖ K, conclusion g = 0 on V and h = 0 off K. With K the closed disc of radius r′ < 1 and V = B(0, ρ), ρ > 1, the hypotheses hold. |
| pass b N02 (A₄₆ against max(A₄₆, 0)) | repaired | (52), step 2: "Σ_j FS(X̂; b_j) ≤ A₄₆"; step 3: "≤ Σ_i FS(X̂; b_i) ≤ max(A₄₆, 0) on 𝕋 (the terms are ≥ 0)"; step 5: "2n·max(A₄₆, 0)·E"; the Check now holds for every sign of A₄₆ (recomputed below). |
| pass b N03 (§4.5(d)(i) missing in (38)) | repaired | Needs line of (38) and Layer 9 Dependencies list "4.5(d)(i)". |
| pass b N04 (no Lean statement for the added unit) | declined, reason holds | The remark was offered as an option. The invertibility clause is `Units.oneSub` applied to the identity u = 1 − (p − q)(2p − 1), so it is not a headline of BanachAlgebras; the unit stays in prose. |

No repair changed a hypothesis or a conclusion; `Suggested.lean` is unchanged from round 1.

## C01 — The unit added to BanachAlgebras says that membership of u in the generated subalgebra "is what passes the similarity" to a subalgebra that is not closed; the similarity there also needs the inverse of u

A reader of the new §2.3 who works in a subalgebra B that is not closed (the unit's own example is the matrix functions with square-integrable derivative) would conclude from the last sentence of its second paragraph that p_0 and p_1 are similar in B as soon as the path lies in B. What the unit proves is that the element u with p_1·u = u·p_0 lies in B and is invertible in the ambient algebra; u⁻¹ is a Neumann series, a limit, and lies in B only when B is inverse-closed. The roadmap itself supplies exactly this in the route of (36)(ii): "W = U⁻¹ lies in 𝒟(M_m(ℂ)) by the inverse-closedness of 7.1". So the statement of the unit is correct and the consumer uses it correctly; only the explanatory sentence promises more than the unit gives.

The smallest change is in that sentence: "Membership in the generated subalgebra places u in a subalgebra that is not closed, such as …; its inverse lies there as well when the subalgebra is inverse-closed." It would also help to write "an element u of the subalgebra generated by the p_t, invertible in A" in the sentence before, so that "invertible" is not read as invertible in the subalgebra.

## N01 — The paragraph on idempotents under Scope and ownership names StableHomotopyKTheory §4.29 and NoncommutativeGeometry N2 but not OperatorKTheory §1.1, which states that a norm-continuous path of projections of a C*-algebra has equivalent endpoints. That statement is about self-adjoint projections and Murray–von Neumann equivalence, so it is no second owner; one clause saying so would show it was seen.

## N02 — The module docstring of `Suggested.lean` calls its six theorems "the headline theorems of the roadmap", while the README's Summary lists four ((33), (41), (38), (53)) and its Conventions call the six "the statements `Suggested.lean` states". Would one wording serve both: either the docstring says "the four headline theorems and the two statements (35)(i) and (40) on which (37), (41), (42) and (51) rest", or the Summary lists six.

## Suggested.lean: declarations and context

All 27 declarations were read against the README and against their elaborated types (no Lean was run in this pass). The file has two `variable {N n : ℕ}` lines inside `namespace Cone` and no `include`; every hypothesis is an explicit binder, so no declaration can lose one.

| declaration | section, context | README | instances and values | result |
|---|---|---|---|---|
| `Cone` (structure) | carriers; fields r, c, eqn, dim_eq, isHomogeneous, smooth | Conventions; base §4.1 | c = 0: `Fin 0 → Fin r`, empty family independent, h·G_j ∈ ⊥ forces G_j = 0, so pts = ℂ^N ∖ {0} or ∅, as the base says; N = 0 has no cone (n + 1 + c = 0) | agrees |
| `Cone.pts`, `Cone.IsTangent`, `Cone.IsFrame` | `{N n}` | Conventions | conic at (1,0,0): ∇G = (0,0,1), tangent iff V_3 = 0; a frame has n + 1 = 2 vectors | agrees |
| `fsLength`, `gramDet`, `lev`, `hermForm` | carriers | Conventions | y = 2e_1, V = e_2: (4·1 − 0)/16 = 1/4; Gram(y, V) = 4 = 16·(1/4); H(V) = Re(V*HV), conjugate-linear in the first slot | agrees |
| `Cone.IsCurvatureField` | explicit `{N n}` | base §4.4 | ℂ²: Gram = \|det B\|², Levi form of its logarithm 0, K = 0 passes; conic: K = 0 fails (value 4 at t = 0) | agrees |
| `IsScaleInvariant`, `omega`, `potential`, `energy`, `greenIntegral` | carriers; n cast to ℝ in `(n + 1 - δ)` | base §4.5 | ℂ², K = 0, δ = φ = 0: ω = −2·FS; X = (1, z): E = π·log 2, I = −2·log 2 | agrees |
| `exists_sq_mul_norm_deriv_sq_div_le` | Layer 7; `universe u`, no completeness on 𝕍 | (33) | L < 0: hypothesis false (integral ≥ 0), any c > 0; X = (1, Rz): R² against c·π·log(1 + R²) | true as typed |
| `exists_sum_mul_eq_one` | Layer 7 | (35)(i) | m = 0: hypothesis false on the nonempty disc; m = 1, f = z − λ: unit iff \|λ\| > 1 | true as typed |
| `exists_add_conj_eq_on_sphere` | Layer 7 | (40) | f = Re z: (z/2, z/2) and (z/2 + 1, z/2 − 1), κ = 1; f = 1/(z − 1/2): a = 0, b = 2w/(2 − w) | true as typed |
| `exists_conjTranspose_mul_self_eq_on_sphere` | Layer 7 | (41) | k = 0: empty matrices; k = 1, H = \|1 + z/2\|²: U = 1 + z/2, and z + 1/2 excluded by det ≠ 0 at −1/2; k = 2: U*U = H and UU* ≠ H | true as typed |
| `Cone.IsAdmissible` | Layer 7, `{N n}` | 7.6(c) | X = (1, 1/(1 − z)): density 1/(ρ²(1 + ρ²)), not integrable, excluded | agrees |
| `Cone.IsSupersolutionAt`, `Cone.IsSupersolution` | Layer 8 | 8.2(a) | n = 0: empty sum < 0 is false; ℂ², K = 0, φ = γ: true iff δ < 2 + e^γ | agrees |
| `Cone.HasDerivativeBound`, `Cone.EnvelopeCondition` | Layer 8 | 8.4(c), (d) | ℂ²: X = x + Rz·v gives R²\|v\|²/\|x\|², no bound; level 2: I = 0, A = 0; level 0: −2·log(1 + R²), fails | agrees |
| `functionalJ`, `Cone.IsMaximiser` | Layer 9 | 9.1 | X_R = (1, Rz): R² + (2 − επ)·log(1 + R²) → ∞ | agrees |
| `Cone.exists_isMaximiser` | Layer 9 | (38) | cone ℂ (N = 1, n = 0): K = 0, φ constant, I = 0, J_ε = −ε·E, maximiser X = x with ε = η, I = 0 ≤ D since D ≥ 0 | true as typed |
| `Cone.supersolution_bound` | Layer 11 | (53) | n = 0: no supersolution on a cone with a point, vacuous; ℂ², δ = 0: no point has a derivative bound, vacuous, as the Check says | true as typed |

Headline theorems of the README: (33), (41), (38), (53); all four are stated, with (35)(i) and (40) beside them. None is forced through a stand-in, no definition has a `sorry` body, there is no `set_option` and no `lemma`. One-tactic probe: none of the six follows from a pinned lemma (Tau Ceti has the disc algebra but no theorem on its characters or ideals; it has the separation of singularities but not the splitting on the circle; it has block Toeplitz operators but no factorisation); no declaration restates a definition or mirrors a Check.

## Supplier citations

EntireCurvesAndGeneralType was read in its design on the board (it is not on main and not an open pull request); the other roadmaps on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 (35) | BanachAlgebras §3.1 | yes, main | yes | "characters are evaluations on the closed disk"; the coordinate has spectrum the closed disc |
| 7.4 (36) | BanachAlgebras §2.3 | the unit this package adds | yes | Layer 2 on main ends with `### 2.2`; the README of BanachAlgebras cites no bare §2.3; the unit takes the heading form and the needs line of 2.2 |
| 7.6 | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(iii), 4.3(b)(iv), 4.5(d)(ii) | board design | yes | frames span T_y; scaling; \|ω\| ≤ b·FS |
| 7.7 (34) | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(i), 4.5(d)(ii) | board design | yes | ω(y; ·) a Hermitian form |
| 7.8 | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iv) | board design | yes | c independent gradients, dim T_y = n + 1 |
| 7.9 (42) | EntireCurvesAndGeneralType §§3.1(b)(iii), 4.3(b)(iii) | board design | yes | ∫_D ∂g = π·m(conj(z)·g) |
| 8.1, (f) | EntireCurvesAndGeneralType §§4.2(a), 4.3(b)(ii), 4.3(b)(iv), 4.5(d)(ii) | board design | yes | polynomial fields of one degree span T_y |
| 8.2 | EntireCurvesAndGeneralType §§4.1, 4.4 (Checks), 4.5 | board design | yes | K((1,0,0))(e_2) = 4 is the base's Check |
| 8.3 (43) | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(iii), 4.4, 4.5(d)(i), 4.5(d)(ii) | board design | yes | compact unit slice; K continuous on pts |
| 8.4 | EntireCurvesAndGeneralType §§4.2(a), 4.4, 4.5(d)(iv) | board design | yes | Jensen identity for frames on the closed disc |
| 8.6 (44) | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(ii) | board design | yes | |
| 8.7 (46) | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(i) | board design | yes | Green formula for C² functions near the closed disc |
| 9.1 | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(ii) | board design | yes | FS(cy; cV + ay) = FS(y; V), and the same for ω |
| 9.2 (38) | EntireCurvesAndGeneralType §§3.2(c)(iii), 4.5(d)(i), 4.5(d)(ii), 4.5(d)(iv) | board design | yes | normal families in the "eventually holomorphic" form; \|φ\| ≤ b |
| 10.1 | EntireCurvesAndGeneralType §4.1 | board design | yes | |
| 10.2 (48) | EntireCurvesAndGeneralType §§4.3(b)(iv), 4.6(e) | board design | yes | charts E(y, L, v) for T·‖y‖_∞ ≥ 1, used with the bound N·T |
| 10.3 (49) | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(ii), 4.5(d)(i), 4.5(d)(iii) | board design | yes | Levi form of Φ along analytic framed curves |
| 10.5 (51) | EntireCurvesAndGeneralType §§3.1(b)(ii), 3.1(b)(iii), 4.2(a) | board design | yes | Lev(log\|·\|²; y; V) = FS(y; V) |
| 11.1 (52) | EntireCurvesAndGeneralType §§4.2(a), 4.4, 4.5(d)(iv) | board design | yes | Gram ≤ \|y\|^(2(n+1))·(ΣFS/n)^n; K ≥ 0 |
| Scope, idempotents | StableHomotopyKTheory §4.29; NoncommutativeGeometry N2 | yes, main | boundary only | §4.29 uses the conjugation inside the route of its theorem, as the README says |
| Scope, Toeplitz | ToeplitzOperators §2.3; PositiveDefiniteSequencesAndToeplitzForms §4.1 | yes, main | boundary only | §2.3 "Finite block symbols"; §4.1 is the scalar Fejér–Riesz theorem, and its Scope leaves matrix coefficients out |
| Scope, plurisubharmonicity | SingularHermitianMetricsAndL2Methods | yes, main | boundary only | nothing consumed |

No citation is a list after a singular or bare opener: every list of sections of another roadmap follows the roadmap's name and a doubled section sign.

Dependency check on this head: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.1 classes | z^k; (z, z); Σ z^(2^j)/j² | ∫\|kz^(k−1)\|² = πk; sup-norm π against Euclidean 2π; π·Σ 2^j/j⁴ = ∞ | true | none |
| (33) constant | a = 0, s = 1; L = 0 | ℓ² ≤ 2πE/(k·log 2) ≤ 1/16; e^(−1/4) − 1/4 = 0.529 ≥ 1/2; 4ℓ²/ρ² ≤ 4^(k+2)·ℓ²; k = 1 for L = 0 | true, no completeness of 𝕍 used | none |
| (35) | (z, 1 − z); 1 − z alone; z − λ | g = (1, 1); zero at 1 ∈ 𝕋; unit iff \|λ\| > 1 | true | none |
| (36) and the added unit | p = diag(1,0), q = [[1,z],[0,0]]; q = 1 | u = 1 − (p − q)(2p − 1) = [[1,−z],[0,1]], qu = up = diag(1,0); for q = 1 the norm is 1 and u = p is singular | true | C01 on one sentence |
| (40) uniqueness | a + conj(b) = 0 on 𝕋 | Re(a + b) = 0 and Im(a − b) = 0 on 𝕋, so a + b = iα, a − b = β, a = κ, b = −conj(κ) | true | none |
| (41) route | steps 2, 5, 6, 7 | ‖1 − κH‖ ≤ (Λ − λ)/(Λ + λ); zero mode of V*(1 + Y) is V(0)*; (1 + Y)ξ/(z − z_0) has modes ≤ −1; κ⁻¹(V*)⁻¹V(0)V⁻¹ = H; the symbol norm of `TauCeti.BlockSymbol` is the operator norm | consistent | none |
| 7.6 Checks | X = (1, z), L_1 = (−z, 1); X = (1, 1/(1 − z)) | L_1·X = 0, L_1·B_1 = 1, ∫‖L′‖_∞² = π; density 1/(ρ²(1 + ρ²)) | true | none |
| (34) | ℂ², X = (1, z), r = 1/2 | I(X_r) = −2·log(1 + r²); 2·log(8/5) = 0.940 ≤ 4(log 2)² = 1.922 | true | none |
| (d), (37) | conic, I = {3}; ℂ², X = (1, z) | J·Q = μ(μJ − J_I·adj(J_I)·J) = 0; Q = diag(1,1,0); P = [[0,0],[−z,1]], P² = P, PX = 0; L_1 = ℓ_1WP = (−z, 1) | true | none |
| (42) | N = 1; X = (1, 1 + z) | E(e^hX) = 0 = E − ∫\|X′/X\|²; g² + g⁻² = 3; π·log(g⁴/(g⁴ − 1)) = 0.4955; E(X) ≤ N³T³ | true | none |
| 8.1 | y = 2e_1, V = e_2 | Gram = 4 = \|y\|⁴·FS = 16·(1/4) | true | none |
| (e) | W with a negative direction; W ≥ 0 with det < e^φ; a zero eigenvalue; n = 0 | tr → −∞ with \|det M\|² = t²; tr = nκ < n, \|det M\|² = κ^n/∏λ > e^(−φ); tr = s²Σλ_j, det = μ_1²s^(2n−2); 0 < 0 against ¬(1 ≥ e^φ) | true, n ≥ 1 needed | none |
| (43) | ℂ², δ = 3; ψ = 1 − η + η·log(\|w\|²/\|y\|²) | b = 1, γ > 0 exactly; 1 + η < e^(1−η): 0.557 + log 1.557 = 0.9998, 0.6 + log 1.6 = 1.070 | true, sharp | none |
| 8.4 | constant disc; level δ′ ≥ δ | D ≥ FS(x; 0) = 0; I_(δ′,0) − I_(δ,0) = (δ′ − δ)∫G(K + FS) ≥ 0 | true | none |
| (45) Checks | c = 1; c = \|y_1\|²/\|y\|², X = (1, t) | Lev log\|η\|² = FS(η; η′) ≥ 0; Lev log f = −1/(1 + \|z\|²)² = −FS(X; X′), so β ≥ 1 | true | none |
| (44) Check | ℂ², c = e^(−γ)·1 | \|ξ·b_1\|² = \|det(y, b_1)\|² for the unit ξ ⊥ y; Gram = e^(−γ); ω = −2e^(−γ) ≤ 1 | true | none |
| (46) example | X = (1, z)/√2, b_1 = (0, s) | Gram = s²/2; u(r) = 2s²r²/(1 + r²)², u′(1) = 0 | true | none |
| 9.1, (38) | M monotone; step 4 | M(ε′) ≥ M(ε) + (ε − ε′)E(X); ε_k − ε_(k+1) = ε_k/2; Σ ε_kE(X_k) ≤ 2(D + A₁) | true | none |
| (39) | r ≥ 1/2; \|a\| ≥ 2/3 | 1 − r² ≤ 2(1 − r), log(1/r) ≤ 2(1 − r); B(a, (1 − \|a\|)/2) ⊆ {\|z\| > (3\|a\| − 1)/2}; μ = 6·c·κ | true | none |
| 10.1 identity | general; X = (1, z), V = (1, 0) | ∂∂̄\|V^⊥\|² = \|∂V^⊥\|² − \|∂̄p\|²\|X\|²; (1 − 4s + s²) + 2s + 2s(1 − s) = 1 − s², both sides (1 − s)/(1 + s)³ | true | none |
| 10.1 remainder | \|t\| < ρ/2 | \|g′(t)\| ≤ √N·T·(2\|t\|)³/\|t\| = 8√N·T\|t\|² ≤ 4ρ√N·T\|t\| | true | none |
| (48) | V(0) = 0 | differentiating ∇G_j(X)·V = 0 at 0 gives V′(0) ∈ T_(X(0)), so Y_t′(0) = X′(0) + tV′(0) | true | none |
| (49) | Y_t = (1, tz) | ∫_(\|t\|<s)(2/π)·log(s/\|t\|) dA = s²; −2·log(1 + s²) ≤ s²(−2 + η) for s² ≤ η, false for η = 0 | true | none |
| (50) | coefficient of \|t\|² | \|N₁\|² − 2Re(conj(p)⟪X′, N₁⟫) + \|p\|²\|X′\|² + \|X′\|²(\|p\|² − \|V\|²/\|X\|²) = \|N₁ − pX′\|² − FS·\|X′\|² | true | none |
| (51) | X = (1, z)/√2, V = (1, 0) | Q = π/2 = 0 + π/3 + π/6; ∫\|∂u\|² = ∫\|∂̄p\|² − ∫\|b′\|²; bound π·log 2 = 2.18 | true | none |
| (52) | averaging; step 5 with (n, A₄₆, E, ε) = (1, −1, 3, 0.1) | mean of q(u + tv) over \|t\| = s is q(u) + s²q(v); 0.1·(−4 + 0) = −0.4 ≤ 0 | true | none |
| (53) | loss terms | η/3 + (A/(A + 1))·η/3 + η/3 ≤ η | true | none |
| Remark of 11.2 | λ > 2, f = rz | ∂∂̄ log h_P = h_P; maximum at 1 − σ = 2/λ; J_0 = λ − 2 + 2·log(2/λ) ≥ 0; log(2/λ) ≥ −λ | consistent with (53) | none |

## Verified sound

- Declarations read: 27 of 27, each against its README statement and its elaborated type; README and Lean agree in every name (the 27 names of `Suggested.lean` all appear in the README, and every backticked name of the roadmap's own is declared).
- Targets read: 33 (the 20 step statements (33)–(46), (48)–(53); the lettered clauses 7.1(a), 7.6(b), 7.6(c), 7.8(d), 8.1(f), 8.2(a), 8.2(b), 8.2(e), 8.4(c), 8.4(d); the definitions of 8.1, 9.1 and 10.1) and the unit added to BanachAlgebras; every route marked T1 was followed step by step.
- Checks tested: 55 in the README and 3 in the added unit; none false, none vacuous, none a restatement.
- Locators verified in this pass: the 19 step statements of AH/HyperbolicCones/Regular.lean that the README cites and the form Q (AAC26 lines 53–146), each against the README's hypotheses, quantifier order and conclusion: (46) "∃ A, ∀ T, ∃ T′" (line 103), (48) "∃ ρ > 0, ∃ T′" (line 116), (52) with A existential (line 140), (42) the inequality only (line 92), (40) and (41) existence only.
- Library names: every Mathlib and Tau Ceti declaration named in the README and in the added unit exists at the pins in the file given (61 names); the statements of `IsIdempotentElem.intertwiner_mul`, `AnalyticOnNhd.exists_complexification_pi`, the two separation theorems, `TauCeti.norm_blockToeplitz_le`, `TauCeti.inner_blockToeplitz_apply`, `TauCeti.mem_discAlgebra_iff` and `exists_dual_vector` were opened and say what the README uses.
- Sibling citations checked: 2 sections of BanachAlgebras, 5 boundary citations on main, 17 groups of citations of the base (table above).
- The supplier addition: it belongs to Layer 2 of BanachAlgebras (idempotents of a Banach algebra, after the Riesz idempotents of 2.1), takes the next free id, has the layer's needs line and no record line, cites no source and derives its statement from the pinned intertwiner and `Units.oneSub`; neither BanachAlgebras, another roadmap, Mathlib nor Tau Ceti states it as a result (Tau Ceti has the algebraic relation and the openness of invertibility for continuous families of operators, not the norm criterion).
- Ownership by object, on main and at the open heads: no second owner of a Bezout identity for the disc algebra, of a Dirichlet class on the disc, of the splitting or the matrix factorisation on the circle, or of supersolutions in this sense.
- Policy: the pull request changes only the package folder; no pull-request number, process narrative or machine path in the README, the Lean file or the manifest; every target has a locator.

## Not verifiable

- The base's clauses in an accepted text: EntireCurvesAndGeneralType has no README on main or in an open pull request; its clauses were read in its design on the board, whose review asked for changes in sections this roadmap does not cite.
- The 12 locators into AH/HyperbolicCones/Cone.lean, the locators into Brody.lean (step 43) and Matrix.lean (the projector family), the step numbering in AH/AnalyticStepProofs/BirationalData.lean and the 20 files named after "proof in": only Regular.lean was readable in this pass. Round 1 read them and found them correct; the order of the statements in Regular.lean is consistent with the numbering.
- The routes marked T2 ((41) for k ≥ 2, (44), (45), (46), (48), (50)) are outlines by the README's convention; their steps were checked for consistency, and what they leave to the source development was not reproved.
- Elaboration: no Lean was run in this pass; the elaborated types were read, not recomputed.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` states (33), (40) and (41) with the hypotheses in the order of AAC26 lines 53–56, 82–83 and 85–88, and keeps the names `Cone`, `pts`, `eqn`, `smooth` of the development (GitHub AndrewVSutherland/alpoge-anon-claude); the manifest records Apache-2.0.
- **Not tested.** The base EntireCurvesAndGeneralType is a design on the board whose review asked for changes; this roadmap cites it in every layer and can be ported only after it, and its clause labels may still change.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4c696cb6c1302ec11ec80f0b0bb8131f787ca69d", "job": "RT-EntireCurvesAndGeneralTypePartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
