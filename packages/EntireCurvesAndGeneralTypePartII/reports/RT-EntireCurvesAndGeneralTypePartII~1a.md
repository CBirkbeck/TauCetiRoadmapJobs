<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38622#issuecomment-7847234875 -->
Red team round 1 pass a (claude) of adc0730

Verdict: accepted

**Source independence:** 32 locators and 7 further passages (Conventions, routes of (33), (38), (41), (52), Remarks of 8.2 and 11.2) compared with 1 source, none shared (the cited files are Lean code without prose); largest share AAC26, 32 of 32 locators; contents compared with AAC26 (its folders and the order of the fields 33–53): independent, the statements stand in the order 33, 35, 36, 40, 41, 34, 37, 42 | 43, 45, 44, 46 | 38, 39 | 48–51 | 52, 53, grouped by subject.

**Research link:** Layers 7–11 are the analytic estimate (steps 33–53) of the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); (41) is a Wiener–Hopf factorisation next to the Fejér–Riesz theorem of PositiveDefiniteSequencesAndToeplitzForms §4.1. Rests on the README and on AAC26, AH/HyperbolicCones/Regular.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test: all four headlines are carried only by the unrefereed Alpöge–Anonymous–Claude development (GitHub repository, commit 91ea0fd, read through the sources service). Field: mathematics (complex analysis and geometry). No author match with the pull request's author. Fit: the lowest rung uses Tau Ceti's disc algebra, Levi form and block Toeplitz operators.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and three format notes, none blocking. Every statement, Check and worked example of the five layers was recomputed and holds; the six Lean theorems say what the README says and are true as typed in the degenerate cases tried; all 51 cited library names exist at the pins; the 20 step statements, the definitions and the step numbering agree with the source development. One matter is outside what this pass can settle and is put to the human reviewers: the base roadmap EntireCurvesAndGeneralType is a design on the board, neither on main nor in the merge order, so its clauses were read in its design text and not in an accepted roadmap.

Source independence: 32 locators and 7 further passages (Conventions, routes of (33), (38), (41), (52), Remarks of 8.2 and 11.2) compared with 1 source, none shared (the cited files are Lean code without prose); largest share AAC26, 32 of 32 locators; contents compared with AAC26 (its folders and the order of the fields 33–53): independent, the statements stand in the order 33, 35, 36, 40, 41, 34, 37, 42 | 43, 45, 44, 46 | 38, 39 | 48–51 | 52, 53, grouped by subject.

Research link: Layers 7–11 are the analytic estimate (steps 33–53) of the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); (41) is a Wiener–Hopf factorisation next to the Fejér–Riesz theorem of PositiveDefiniteSequencesAndToeplitzForms §4.1. Rests on the README and on AAC26, AH/HyperbolicCones/Regular.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test: all four headlines are carried only by the unrefereed Alpöge–Anonymous–Claude development (GitHub repository, commit 91ea0fd, read through the sources service). Field: mathematics (complex analysis and geometry). No author match with the pull request's author. Fit: the lowest rung uses Tau Ceti's disc algebra, Levi form and block Toeplitz operators.

## C01 — The uniqueness clauses of (40) and (41) are this roadmap's additions, but their locators give step 40 and step 41 for the whole statement

A reader who opens the two steps to find the uniqueness of the splitting (up to a constant κ) or of the factor (up to a constant unitary matrix) does not find it: the step statements assert existence only (AAC26, AH/HyperbolicCones/Regular.lean, lines 82–83 and 85–88 of the worker's extraction). Elsewhere the README says where it goes beyond a step ((33): "stated there for ℂ^N with a constant depending on N and L"; (42): "which states the inequality"; (52): "with A existential"), so the silence here reads as a claim that the steps contain the clauses. Both uniqueness statements are true and their routes are complete (the maximum modulus argument of 7.5 for (40); Q = ŨU⁻¹ unitary on the closed disc for (41)), and `Suggested.lean` states them.

The smallest change is one clause in each locator, in 7.5 at lines 102 and 114: "step 40, which states existence; the uniqueness is this roadmap's addition", and the same for step 41.

## N01 — "Restriction to 𝔻̄ embeds 𝒟(ℂ)" (7.1, line 39): 𝒟(ℂ) is defined as a set of maps ℂ → ℂ, and two of them that agree on 𝔻̄ restrict to the same element, so the restriction is not injective; "maps 𝒟(ℂ) onto a subalgebra of" says what is used.

## N02 — Four `*Needs:*` lines omit an earlier section of this roadmap that the statement or route uses: (52) and (53) are stated for supersolutions (8.2(a)) and (53) for the two conditions of 8.4; the route of (43)(i) draws a conclusion about 8.2(b); the route of (44) uses det_FS and 𝒯_y of 8.1. All are earlier sections of the same or an earlier layer, so no order changes; listing them makes each line complete.

## N03 — "ToeplitzOperators (its §2.3)" in the paragraph on Toeplitz operators (line 606) and "beside its §4.3" in 8.1(f) (line 229) cite another roadmap's section by a shorthand; `ToeplitzOperators §2.3` and `EntireCurvesAndGeneralType §4.3` read the same to a person and are unambiguous to a tool. (This package also gives BanachAlgebras a §2.3, which makes a bare "§2.3" three ways ambiguous.)

## Suggested.lean: declarations and context

All 27 declarations were read with their elaborated types. None depends on a section variable beyond the implicit `{N n : ℕ}`; every hypothesis is a binder of the declaration itself.

| declaration | section and context | README | compared, with the instance computed |
|---|---|---|---|
| `Cone` (structure), `Cone.pts`, `Cone.IsTangent`, `Cone.IsFrame` | carriers; `{N n}` | Conventions, line 24 (base §4.1) | c = 0 with all equations 0: pts = ℂ^N ∖ {0}, every basis a frame; conic y_1y_3 − y_2² at (1,0,0): tangent iff V_3 = 0 |
| `fsLength`, `gramDet`, `lev`, `hermForm` | carriers | Conventions (base §4.2, Conventions) | FS(2e_1; e_2) = (4 − 0)/16 = 1/4; Gram(2e_1, e_2) = 4 = 16·(1/4) |
| `Cone.IsCurvatureField` | carriers | base §4.4 | scaling written K(cy) = (‖c‖²)⁻¹K(y); ℂ²: Gram(B) = \|det B\|², Levi form 0, so K = 0 passes |
| `IsScaleInvariant`, `omega`, `potential`, `energy`, `greenIntegral` | carriers | base §4.5 | ℂ², K = 0, δ = φ = 0, X = (1, z): ω = −2/(1 + \|z\|²)², I = −8·(log 2)/4 = −2 log 2, E = π log 2 |
| `exists_sq_mul_norm_deriv_sq_div_le` | Layer 7; universe `u`; no instance beyond `NormedAddCommGroup`, `NormedSpace ℂ` | (33) | L < 0: hypothesis ∫ ≤ L fails, vacuous; 𝕍 = 0: X ≠ 0 fails, vacuous; X = (1, Rz): R² ≤ c·π log(1 + R²) forces c → ∞ with L, and c depends on L only |
| `exists_sum_mul_eq_one` | Layer 7 | (35)(i) | m = 0: hypothesis false (the closed disc is nonempty); m = 1: f = z − λ, a unit iff \|λ\| > 1; f = (z, 1 − z): c = (1, 1) |
| `exists_add_conj_eq_on_sphere` | Layer 7 | (40) | f = Re z: (z/2, z/2) and (z/2 + 1, z/2 − 1), κ = 1; f = 1/(z − 1/2): a = 0, b = 2w/(2 − w), conj(b(z)) = 2/(2z − 1) on 𝕋 |
| `exists_conjTranspose_mul_self_eq_on_sphere` | Layer 7 | (41) | k = 0: empty matrices; k = 1, H = \|1 + z/2\|²: U = 1 + z/2, the factor z + 1/2 excluded by det ≠ 0 at −1/2; k = 2: U = [[1,0],[z,1]], U*U = [[2, z̄],[z, 1]], UU* = [[1, z̄],[z, 2]] |
| `Cone.IsAdmissible` | Layer 7 | 7.6(c) | x = 0: X(0) = 0 ∉ pts, empty; X = (1, 1/(1 − z)): density 1/(ρ²(1 + ρ²)) not integrable, excluded |
| `Cone.IsSupersolutionAt`, `Cone.IsSupersolution` | Layer 8 | 8.2(a) | n = 0: empty sum, 0 < 0 false; ℂ², K = 0, φ = γ: holds iff δ − 2 < e^γ |
| `Cone.HasDerivativeBound` | Layer 8 | 8.4(c) | D < 0: the constant disc gives 0 ≤ D, false; ℂ²: x + Rzv gives R²\|v\|²/\|x\|², no bound |
| `Cone.EnvelopeCondition` | Layer 8 | 8.4(d) | does not mention K (Φ_(δ,0) does not); ℂ², level 2: A = 0; level 0: −2 log(1 + R²) unbounded below |
| `functionalJ`, `Cone.IsMaximiser` | Layer 9 | 9.1 | ℂ²: J_ε(X_R) = R² + (2 − επ) log(1 + R²) → ∞, no maximiser |
| `Cone.exists_isMaximiser` | Layer 9 | (38) | n = 0: FS = ω = 0 on the line, J = −εE, the constant disc is a maximiser with I = 0 ≤ D; no sign condition on δ in either text |
| `Cone.supersolution_bound` | Layer 11 | (53) | n = 0: no supersolution on a cone with a point, vacuous; ℂ²: no derivative bound, vacuous, as it must be since every constant is a supersolution at level 0 |

I ran no Lean (this pass is read-only); the types are those of the elaborated signatures supplied with the package, and nothing in the file was changed.

Headline theorems of the README: (33), the Bezout identity (35), the splitting (40), the factorisation (41), extremal discs (38), the supersolution bound (53). All six are stated, on the roadmap's objects; the module docstring says that all are statable. No declaration is padding: the 21 definitions are each used by (38) or (53), none restates a library definition, and there is no `example`, boundary-case theorem or mirrored Check.

## Supplier citations

EntireCurvesAndGeneralType, the base, is a design on the board: it is not on main, not an open pull request of the roadmap repository and not in the merge order. Its clauses were read in the text of its repaired design; "base design" below means that text.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 (35) | BanachAlgebras §3.1 | yes, on main | yes | "characters are evaluations on the closed disk"; the coordinate has spectrum the closed unit disc |
| 7.4 (36) | BanachAlgebras §2.3 | the unit this package adds; Layer 2 on main ends with 2.2 and no sentence of that README reserves 2.3 | yes | u = 1 − (p − q)(2p − 1) recomputed; invertibility under the norm bound; path statement with u in the generated subalgebra |
| 7.6(b) | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iii), 4.3(b)(iv) | base design | yes | frames; T_(cy) = T_y; every frame spans T_y |
| 7.6(c) | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.5(d)(ii) | base design | yes | FS ≤ \|V\|²/\|y\|²; \|ω\| ≤ b·FS |
| 7.7 (34) | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(i), 4.5(d)(ii) | base design | yes | ω(y; ·) a Hermitian form, so ω(y; rV) = r²ω(y; V) |
| 7.8 (d) | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iv) | base design | yes | the span of gradients is taken from the route of (iv), where it is proved |
| 7.8 (37) | EntireCurvesAndGeneralType §4.3(b)(iv) | base design | yes | dim T_y = n + 1 |
| 7.9 (42) | EntireCurvesAndGeneralType §§3.1(b)(iii), 4.3(b)(iii) | base design | yes | ∫∂g = π·m(conj(z)·g) |
| 8.1 | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(ii) | base design | yes | invariance under V ↦ cV + ay |
| 8.1 (f) | EntireCurvesAndGeneralType §§4.3(b)(ii), 4.3(b)(iv) | base design | yes | polynomial fields spanning T_y |
| 8.2 (a) | EntireCurvesAndGeneralType §§4.1, 4.5 | base design | yes | the formula of ω |
| 8.3 (43) | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(iii), 4.4, 4.5(d)(i), 4.5(d)(ii) | base design | yes | compact unit slice; continuity of K and of H(y) on pts |
| 8.4 (c), (d) | EntireCurvesAndGeneralType §§4.2(a), 4.4, 4.5(d)(iv) | base design | yes | Jensen identity with X, B analytic near the closed disc, as (d) quantifies |
| 8.6 (44) | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(ii) | base design | yes | fields of one degree e |
| 8.7 (46) | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(i) | base design | yes | ∫ Lev_z u = (π/2)·m(∂_r u) follows from (iii) applied to ∂̄u; checked on u = \|z\|²: π = (π/2)·2 |
| 9.1, 9.2 (38) | EntireCurvesAndGeneralType §§3.2(c)(iii), 4.2(a), 4.5(d)(ii), 4.5(d)(iv) | base design | yes | (d)(ii) includes \|φ\| ≤ b, which step 2 of (38) uses for the term −2b |
| 10.1, 10.2 (48) | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iv), 4.6(e) | base design | yes | hypotheses of the charts (‖y‖_∞ ≤ T, T‖y‖_∞ ≥ 1, ‖B‖, ‖L‖ ≤ T) are met with the bound N·T |
| 10.3 (49) | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(ii), 4.5(d)(i), 4.5(d)(iii) | base design | yes | (iii) along complex lines through (t_0, z_0) |
| 10.5 (51) | EntireCurvesAndGeneralType §§3.1(b)(ii), 3.1(b)(iii), 4.2(a) | base design | yes | Lev log\|·\|² = FS |
| 11.1 (52) | EntireCurvesAndGeneralType §§4.2(a), 4.4, 4.5(d)(iv) | base design | yes | Gram inequality with exponent 2(k + 1); K ≥ 0 |
| Scope (boundaries) | StableHomotopyKTheory §4.29; ToeplitzOperators §2.3; PositiveDefiniteSequencesAndToeplitzForms §4.1; SingularHermitianMetricsAndL2Methods | yes, on main | yes | §4.1 is the scalar theorem and that roadmap's scope excludes matrix coefficients; nothing is consumed from these four |

The unit added to BanachAlgebras ("2.3 Similarity of nearby idempotents") was reviewed as part of the package: it belongs to Layer 2's subject, is stated for any unital complex Banach algebra, carries a needs line in the supplier's form and no record line, cites no source (its two statements are derived in its own text from the identity and the Neumann series), and is stated neither in BanachAlgebras, nor in another roadmap, nor in the pinned libraries (Tau Ceti has the intertwiner and `IsIdempotentElem.intertwiner_mul`, and no invertibility under a norm bound as a public statement). Its three Checks were recomputed: (p − q)(2p − 1) = [[0, z],[0, 0]] and u = [[1, −z],[0, 1]] with qu = up = [[1, 0],[0, 0]]; for q = 1, u = p is singular and the norm is exactly 1.

Dependency check:

    depcheck: 43 roadmaps, 144 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. The check draws no edge to the base, which is not in the order.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.1 classes | z^k; (z, z) in ℂ²; Σ z^(2^j)/j² | ∫\|kz^(k−1)\|² = πk; π in the sup norm against 2π Euclidean; π·Σ 2^j/j⁴ = ∞ | true | none |
| (33) constant | L = 0; X = (1, z); route with k log 2 ≥ 32πL | k = 1 admissible at L = 0; ℓ² ≤ 2πE/(k log 2) ≤ 1/16; ‖X(0)‖ ≥ m(e^(−1/4) − 1/4) ≥ m/2; 4ℓ²/ρ² ≤ 4^(k+2)ℓ² | true | none |
| (36) and its Checks | P = [[1, z],[0, 0]] | u = [[1, −z],[0, 1]], Pu = uP(0) = [[1, 0],[0, 0]]; u = 1 − (p − q)(2p − 1) expanded both ways | true | none |
| (40) uniqueness | a + conj b = 0 on 𝕋 | Re(a + b) = 0 and Im(a − b) = 0, so a = κ, b = −conj κ | true | none |
| (41) route, steps 5–7 | V*κHV on 𝕋 | modes ≤ 0 and Hermitian, constant term V(0)*; U*U = κ⁻¹(V*)⁻¹V(0)V⁻¹ = H | true | none |
| 7.6(b) bounds | X = (1, z), L_1 = (−z, 1) | L_1·X = 0, L_1·B_1 = 1; ∫‖L_1′‖_∞² = π; 1/(NT) = 1/(2π) ≤ 1 | true | none |
| (34) and Checks | X = (1, z), r = 1/2 | I(X_r) = −2 log(1 + r²) (by ∫_0^1 −log u·a/(1 + au)² du = log(1 + a)); 2 log(8/5) = 0.940 ≤ 4(log 2)² = 1.922 | true | none |
| (d), (37) | conic at (1,0,0); X = (1, z) in ℂ² | JQ = μ(μJ − J_I adj(J_I) J) = 0; Q = diag(1,1,0); P = [[0,0],[−z,1]], U = [[1,0],[z,1]], L_1 = (−z, 1) | true | none |
| (42) identity | N = 1; X = (1, 1 + z) | E(e^hX) = 0 = E − ∫\|X′/X\|²; g = (1 + √5)/2, π·log(g⁴/(g⁴ − 1)) = 0.4955 | true | none |
| 8.1 | y = 2e_1, V = e_2 | Gram = 4 = \|y\|⁴·FS | true | none |
| (e) | n = 0; n = 1; W with a negative, a zero, all positive eigenvalues | n = 0: left false, right φ > 0; M = diag(t, 1, …), diag((κ/λ_j)^(1/2)), (μ_1 large, s small): trace < n and \|det M\|² > e^(−φ) in each case; converse by AM–GM | true for n ≥ 1, as stated | none |
| (43) Checks | ℂ², δ = 3, γ = 1; ψ = 1 − η + η log(\|w\|²/\|y\|²) | 3 < 2 + e; η + log(1 + η) = 0.9998 at 0.557, 1.070 at 0.6 | true | none |
| (45) Check | c = \|y_1\|²/\|y\|², X = (1, t) | ∂∂̄ log(1/(1 + \|t\|²)) = −1/(1 + \|t\|²)² = −FS | true | none |
| (44) Check, (46) Example | ℂ², c = e^(−γ); X = (1, z)/√2, b_1 = (0, s) | \|ξ·b_1\|² = \|q\|², so \|q\|² = e^(−γ); Gram = s²/2; d/dr[r²/(1 + r²)²] = 0 at r = 1 | true | none |
| (38) steps 2–5 | ε_k = η·2^(−k−1) | Σ ε_k E(X_k) ≤ 2(D + A₁); ε_k(1 + E) ≤ η/2 + η/2; I ≤ FS − εE ≤ D | true | none |
| (39) | disc B(a, (1 − \|a\|)/2), \|a\| ≥ 2/3 | inside {\|z\| > (3\|a\| − 1)/2 ≥ 1/2}; energy ≤ (3/2)κ(1 − \|a\|); μ = 6cκ; log(1/r) ≤ 2(1 − r) on [1/2, 1) | true | none |
| 10.1 identity and Checks | X = (1, z), V = (1, 0); V = gX with g = iz | left (1 − s)/(1 + s)³; right (1 − 4s + s²) + 2s + 2s(1 − s) = 1 − s² over (1 + s)⁴; wrong order gives 4(Re z)²/(1 + \|z\|²) | true | none |
| (49), (50) Checks | X = (1, 0), V = (0, z) | 2s² − 2 log(1 + s²) ≤ s⁴ ≤ ηs² for s² ≤ η; Q = π; coefficient of t·t̄ re-expanded: \|N₁ − pX′\|² − FS·\|X′\|² | true | none |
| (51) | X = (1, z)/√2, V = (1, 0) | Q = π/2 = 0 + π/3 + π/6; bound π log 2 = 2.18; ∫\|∂p − a′\|² = ∫\|∂̄p\|² − ∫\|b′\|² | true | none |
| (52) steps 4–7, (53) | bookkeeping | S ≤ n + ε(A₄₆(1 + E) + 2nA₄₆E) + η; −log(Gram/\|X̂(0)\|^(2(n+1))) ≥ n − S; three losses of η/3 | true | none |
| Remark of 11.2 | λ > 2, f = rz | 1 − r² = 2/λ; J_0 = λ − 2 + 2 log(2/λ) ≥ 0; log(2/λ) ≥ −λ | true | none |

## Verified sound

- Declarations read: 27 of 27, each against its README statement and its elaborated type.
- Targets read: all labelled statements of Layers 7–11 (7.1(a), (33), (35), (36), (40), (41), (b), (c), (34), (d), (37), (42), 8.1, (f), (a), (b), (e), (43), (c), (d), (45), (44), (46), 9.1, (38), (39), 10.1, (48)–(51), (52), (53)), with every route marked T1 followed step by step.
- Checks and worked examples tested: all of them (55 Check items, the Examples of each layer and the two Remarks); none is false, and none is vacuous: each names the wrong variant it excludes or computes a value.
- Locators verified: the 20 step statements 33–46 and 48–53 in AAC26, AH/HyperbolicCones/Regular.lean (lines 53–146 of the worker's extraction) and Brody.lean (lines 15–20, step 43); the 12 definitions cited to AH/HyperbolicCones/Cone.lean (the two classes at lines 44–48, T-bounded data 78–83, admissible discs 115–116, supersolutions 103–106, the infimum 108, the derivative bound 71, the envelope condition 73–76, J and its maximisers 113–119, deformations 85–89, the adapted metric 121–131); the form Q (Regular.lean 125–127); the projector family (AH/HyperbolicCones/Matrix.lean 151–157); and the step numbering (fields 33–53 of the structure in AH/AnalyticStepProofs/BirationalData.lean, matched to their statements through its lines 137–160).
- Library names: the 19 Tau Ceti declarations and 32 Mathlib declarations of the supplier contracts, each found at the pin in the file the README names; `IsIdempotentElem.intertwiner_mul` states `intertwiner p q * p = q * intertwiner p q`, the direction the README uses.
- Sibling citations checked: 2 of BanachAlgebras, 4 boundary citations on main, and 19 groups of citations of the base (table above).
- Ownership: no roadmap on main or open pull request states the splitting or the matrix factorisation on the circle, a Bezout identity for the disc algebra, a Dirichlet class on the disc or supersolutions in this sense (searched by object in the open roadmaps and on main); the pinned libraries state none of the six headline theorems.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request number or process narrative, no machine path; the pull request changes only the package folder.

## Not verifiable

- The base's clauses in an accepted text: EntireCurvesAndGeneralType has no README on main, in an open pull request or in the merge order. The clauses were read in its design, which a first review returned for changes in sections that this roadmap does not cite.
- The 20 proof files named after "proof in" (for example AH/AnalyticStepProofs/LogLogPos.lean): only their names were read; that each proves its step was not checked. The statements do not depend on them.
- The routes marked T2 ((41) for k ≥ 2, (44), (45), (46), (48), (50)) are outlines by the README's own convention; their steps were checked for consistency, and the parts they leave to the source development ((46) uniformity of T′, (48) and (50) remainder estimates) were not reproved.
- The licence text of the AAC26 repository: the manifest records Apache-2.0; the licence file itself was not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` restates definitions and five theorem statements nearly as in AAC26 (GitHub AndrewVSutherland/alpoge-anon-claude, AH/HyperbolicCones/Cone.lean and Regular.lean): `Cone` with `pts`, `eqn`, `smooth`, and the bodies of frames, curvature fields, admissible discs, supersolutions, both conditions. Manifest says Apache-2.0.
- **Order of merging.** The base EntireCurvesAndGeneralType is a board design, not on main and not in the merge order; this roadmap cites it in every layer and can be ported only after it. Its clause labels may still change.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "adc0730250e56ee64f62273a4f92634f332d41db", "job": "RT-EntireCurvesAndGeneralTypePartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
