<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38840#issuecomment-7851336196 -->
Red team round 1 pass b (claude) of dcb241a

Verdict: accepted

**Source independence:** 46 locators and 6 further passages (Conventions on integrals and on derivatives, the routes of (14) and (19), the Remark of 12.6, the docstring of (58)) compared with 2 sources, none shared (AAC26 is Lean code without prose; the Demailly passages at pp. 330, 332, 364, 370–371, 376 share no run of words with the README); largest share AAC26, 43 of 46 locators; contents compared with AAC26 (its statement files and the order of its steps): independent. Layers 13, 14 and 15 all draw on one statement file, Layer 16 on a second and Layer 12 on a third whose steps (54–58) come last in the source and first here; inside Layer 13, (6) precedes (5). Where the step order is kept it is forced: (7) needs (6); (9) needs (5); (14) needs (11)–(13); (19) needs (13), (17); (21) needs (4)–(10), (19), (20); (27) needs (21), (22), (25); (29) needs (26)–(28).

**Research link:** Layers 12–16 are the pluripotential and L² part of the Alpöge–Anonymous–Claude development (2026) proving that a projective variety whose punctured cone has no entire curve has function field of general type; Layer 14 states Hörmander-type L² estimates in the form of Demailly's *Complex Analytic and Differential Geometry* (2012), Chapter VIII. Rests on the README's Summary and on AAC26 and DemaillyCADG as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for AAC26 project 04, which carries (4), (58), (19), (21), (29) and every central notion (statement files read). Field: several complex variables, mathematics. No author match with the pull request's author. Lowest rung: Tau Ceti's Levi form, Weyl lemma and Sard theorem, all at the pin.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections and five format notes, none blocking. Every line of `packages/EntireCurvesAndGeneralTypePartIII/README.md` (803 lines) and `Suggested.lean` (374 lines, 36 declarations) was read. Each statement and each Check was recomputed (tables below); each definition and step statement was set beside the source development's Lean text (its statement files for steps 4–22, 25–29 and 54–58, its cone file and its structure of steps, all opened); every cited section of the three suppliers on main was opened; every cited Mathlib and Tau Ceti declaration was opened at the pins; the six Demailly locators were read at their printed pages. The base roadmap EntireCurvesAndGeneralType is not on main, not an open pull request and has no package README: its citations were checked against its board design, whose review asked for changes. That is recorded under "Not verifiable" and for the human reviewers.

Source independence: 46 locators and 6 further passages (Conventions on integrals and on derivatives, the routes of (14) and (19), the Remark of 12.6, the docstring of (58)) compared with 2 sources, none shared (AAC26 is Lean code without prose; the Demailly passages at pp. 330, 332, 364, 370–371, 376 share no run of words with the README); largest share AAC26, 43 of 46 locators; contents compared with AAC26 (its statement files and the order of its steps): independent. Layers 13, 14 and 15 all draw on one statement file, Layer 16 on a second and Layer 12 on a third whose steps (54–58) come last in the source and first here; inside Layer 13, (6) precedes (5). Where the step order is kept it is forced: (7) needs (6); (9) needs (5); (14) needs (11)–(13); (19) needs (13), (17); (21) needs (4)–(10), (19), (20); (27) needs (21), (22), (25); (29) needs (26)–(28).

Research link: Layers 12–16 are the pluripotential and L² part of the Alpöge–Anonymous–Claude development (2026) proving that a projective variety whose punctured cone has no entire curve has function field of general type; Layer 14 states Hörmander-type L² estimates in the form of Demailly's *Complex Analytic and Differential Geometry* (2012), Chapter VIII. Rests on the README's Summary and on AAC26 and DemaillyCADG as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for AAC26 project 04, which carries (4), (58), (19), (21), (29) and every central notion (statement files read). Field: several complex variables, mathematics. No author match with the pull request's author. Lowest rung: Tau Ceti's Levi form, Weyl lemma and Sard theorem, all at the pin.

## C01 — The Summary announces four headline theorems, while the Conventions and `Suggested.lean` name five

A reader of the Summary who then opens the Lean file finds a fifth theorem, `exists_peak_function`, with no bullet to match it, and cannot tell whether (19) is a headline or a step. The Summary (lines 5–10) lists the equivalence (4), the envelope bound (58), the bump property (21) and the polynomials (29). The paragraph "Formal statements" of the Conventions (line 25) says "the five headline theorems (4), (58), (19), (21) and (29)", and the module docstring of `Suggested.lean` lists the same five.

The smallest change: add a bullet for (19) to the Summary (peak functions with Gaussian decay, the constant depending on n, l, Λ only), between the envelope bound and the bump property. Nothing else changes; the Lean file is right as it stands.

## C02 — Two clauses that are this roadmap's additions are credited to source steps that do not state them

A reader who looks up step 6 to see how the sphere-mean inequality is proved finds only the inequality at the centre of the unit ball. In 13.3 the statement (6) (line 235) has two conclusions: w(c) is at most the ball mean, and w(x) is at most the mean over ∂B_e(x, t) for every closed ball inside B̄_e(c, r), with the comparison to PDE §3.2a. The parenthesis says "step 6, for the unit ball of ℝ^d". The source's step 6 (AAC26 line 96 to line 100, in the statement file for steps 4–22) concludes only `w 0 ≤ ⨍ y in ball 0 1, w y`. The route given in the README does prove the sphere clause, so nothing is false; the attribution is incomplete, where 13.1(d) and (15) say plainly what is the roadmap's own.

The same holds for clause (i) of (58) (line 148): the source's step 58 concludes class P and the local determinant bounds, and not the finiteness of φ_min,δ on χ(U) (it takes the infimum in ℝ).

The smallest change: in (6), "step 6, which states the ball mean at the centre of the unit ball of ℝ^d; the sphere means and the comparison with PDE §3.2a are this roadmap's"; in (58), "step 58, which states (ii) and (iii)".

## N01 — "a file of the development the sources service does not read" (lines 416 and 635)

The parentheses of (14) and (26) describe how the text was obtained, which a reader of the roadmap cannot use. "the statement is in Space.lean" (and "in EqnRoot.lean") says what the reader needs.

## N02 — `measureSpaceOfInnerProductSpace` is declared in `Mathlib/MeasureTheory/Measure/Haar/OfBasis.lean`

The Mathlib contract (line 756) gives one file, `Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean`, after both `measureSpaceOfInnerProductSpace` and `OrthonormalBasis.volume_parallelepiped`; only the second is there.

## N03 — Shorthand for another roadmap in the first boundary paragraph (line 741)

"in its sections 0.1, 0.3(a), 0.3a, 1.2, 3.1 with 3.8, 3.2 and 9.1" and "Its §3.8a" name SingularHermitianMetricsAndL2Methods by a pronoun; several of these numbers could one day be section numbers of a sibling part. Would read safely as "SingularHermitianMetricsAndL2Methods §§0.1, 0.3(a), 0.3a, 1.2, 3.1, 3.8, 3.2 and 9.1" and "SingularHermitianMetricsAndL2Methods §3.8a". The needs lines and Dependencies paragraphs are all written with the full name and a sign and need no change.

## N04 — Four needs lines omit an earlier section their routes use

13.1(e) (line 206) uses 13.1(a) and 13.1(b); (5) (line 263) uses 12.1(a) for "bounded and Borel"; (25) (line 626) uses the bullet of 13.1(a) on composition with affine maps; (27) (line 661) uses 12.1(a) for the boundedness of w∘β. All are earlier sections, so no order changes.

## N05 — The route of (20) divides by √n, and (20) is stated for every n

For n = 0 the constant θ = (ε/(12√n))^(2n)/(…) of the route (line 520) is 0/0. The statement is true for n = 0 (ℂ^0 is a point of measure 1, k = 1, c = 1/2); a clause "for n = 0 take k = 1" would cover it.

## Suggested.lean: declarations and context

36 declarations in `namespace TauCetiRoadmap.EntireCurvesAndGeneralTypePartIII`; the only `variable` lines are `{N n : ℕ}` and `{n : ℕ}`; no `include`, no `set_option`, no `lemma`, no `#check`, no sorry'd data. I ran no Lean: the elaborated type of each declaration, as recorded for this head, was compared with its README statement, and none lost a binder.

| declaration | context | README side | Lean side, values computed | result |
|---|---|---|---|---|
| `Cone`, `Cone.pts`, `Cone.IsTangent`, `Cone.IsFrame` | `{N n}` | base design 4.1: N = n + 1 + c, c independent gradients, local ideal condition; frame = n + 1 independent tangent vectors at y ∈ pts | same six fields and three bodies as the source's cone file; G = y_1·y_2: pts two punctured axes, T_y = ℂ·y | agree |
| `fsLength`, `gramDet`, `lev`, `hermForm` | explicit | FS(e_1; e_2) = 1; Gram((1,t),(0,1)) = 1; Lev(\|z\|²; y; v) = \|v\|² | bodies give the same values | agree |
| `Cone.IsCurvatureField`, `IsScaleInvariant`, `omega`, `potential`, `frameOf` | explicit | base design 4.4, 4.5, 4.1 | n cast to ℝ before n + 1 − δ; `frameOf χ t 0 = χ t` | agree |
| `Cone.IsSupersolutionAt`, `Cone.IsSupersolution`, `Cone.phiMin` | `{N n}` | Part II §8.2(a), (b); values in [−∞, +∞] | iInf in `EReal`, ⊤ when no supersolution; n = 0: 0 < 0 false, phiMin = ⊤ | agree |
| `BranchedCoverData`, `evalAt`, `.pts`, `.IsBranch`, `.quotNormSq` | `{n}` | base design 6.1 | P = t, Δ = 1: pts = {(ξ, 0)}; X_0 = Δ^e gives quotNormSq ≥ 1 on pts | agree |
| `polydisc` | `{n}` | {z : ‖z − y‖_∞ < s} | preimage of the sup-norm ball; n = 0, s > 0: the point; s ≤ 0: empty | agree |
| `IsClassP` | `[TopologicalSpace E]` | 12.1(a) | neighbourhood in E, not in Ω; \|z\| on ℂ: true; log\|z_1\| truncated to ℝ by 0 at −∞: not usc, false | agree |
| `DetGeAt` | `{n}` | 12.1(b), rows M_j | n = 0: det = 1, sum 0 ≥ 0 true; c ≤ 0: vacuous; n = 1: Lev ≥ c | agree |
| `DetGeViscosity` | `{n}` | 12.1(c) | w = \|z\|, c > 0: true on B(0, 1/(4c)); constant w, c > 0: false (ψ = w) | agree |
| `Cone.envelopeWeight` | explicit | weight of (58) | `toReal` of phiMin, used where finite | agree |
| `Cone.envelope_viscosity_bound` (58) | `hn : 1 ≤ n`, `hK` | 12.6 | C = ℂ², χ = (1, t): Gram = 1, c = 1/(2e^D(1 + \|t\|²)²); hypotheses and three conclusions as in README | true as typed, equal to README |
| `IsPshDisc`, `IsPshViscosity` | complex normed E | 13.1(a), (b) | \|z_1\|² − ½\|z_2\|²: circle mean along e_2 is w(y) − ½, false; Lev(ψ; y; e_2) = −½ with ψ = w, false | agree |
| `isPshViscosity_iff_isPshDisc` (4) | `hΩ`, `hw` | 13.2 | n = 0: both sides true; \|z_1\|: both true; \|z_1\|² − ½\|z_2\|²: both false | true as typed |
| `exists_peak_function` (19) | `hn`, `hl` | 15.2, C before R and v | Λ < l: no v, vacuous; v = l\|z\|², n = 1: h = c with c² = l/(π(1 − e^(−l))) | true as typed |
| `dbarNormSq`, `HasBumpProperty` | `{n}` | 15.4(a) | C = 0: k = 0 allowed; g_i = 0 excluded (0 < 0); ∞ < ∞ excluded; w = 0 on a disc fails for C = 1 (4/j² ≈ 0.69) | agree |
| `hasBumpProperty_of_detGeViscosity` (21) | `hn`, `hr`, `hc`, `hw`, `hb`, `hdet` | 15.4 | w = \|z\|²: Gaussian bumps, ratio of order m·e^(−1/(4A)) | true as typed |
| `BranchedCoverData.HasLocalDetBounds` | `{n}` | 16.1(b)(ii), with B(ξ, r) ⊆ U | trivial cover, w = a·ℓ: det = a^n(1 + \|ξ\|²)^(−(n+1)) > 0 | agree |
| `BranchedCoverData.exists_linearIndependent_growth` (29) | `hn`, `hX`, `ha`, `hw`, `hwA`, `hC` | 16.6, τ and E after C and before m | trivial cover, b = 0: binom(D + n, n) ≥ (ma)^n/n! polynomials, D = ⌈m(a + τ)⌉ + E | true as typed |

Headline theorems of the README: (4), (58), (19), (21), (29). All five are stated; each names objects the roadmap defines. Nothing in the file is padding: every `def` is used by one of the five statements, there is no example, no boundary-case theorem and no restated library lemma.

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 12.1(b) | n = 0; c ≤ 0; n = 1 | empty sum 0 ≥ 0; no M; inf over \|m\|² > 1/c of \|m\|²·Lev ≥ 1 iff Lev ≥ c | true | none |
| 12.1(c) Checks | w = \|z\| | Lev = 1/(4\|z\|) ≥ c iff \|z\| ≤ 1/(4c); from below ψ = 0 gives 0 < c | true | none |
| 12.2(d)(i) | W = diag(2, 1/4), c = 1; W = I; c = 0; n = 1, W = 0 | \|det M\|² = 1.28, tr = 1.6 < 2; tr ≥ n\|det M\|^(2/n); vacuous left side; tr = 0 < 1 | true, both directions | none |
| (e) | C = ℂ², K = 0, δ = 0 | every constant is a supersolution (δ < 2 + e^γ), φ_min = −∞ | true | none |
| (54) | f = \|y_1\|²/\|y\|² on ℂ²; n = 0, G = y_1y_2 | critical values 0, 1, so c ∉ {0, −1}; c ∉ {−a_1, −a_2} | true | none |
| (55) | φ = 2, ψ = 1, δ = 3; the three ranges of λ | χ = 1 − w·log(1 + e^(−1/w)) ∈ (1 − w log 2, 1); 2εB ≤ ε_1; λ(1 − λ) ≥ 3ε/4; B·F_0 − (ε/2w)m_0 < 0 | true | none |
| (56) | y = e_1 in ℂ²; ψ = γ, δ = 3 | d = \|z_2\|²/\|z\|²; ψ′ ≥ ψ + 8ε − 4ε on r_1 ≤ d ≤ r_2; φ(y) ≤ ψ(y) − 3ε | true | none |
| (58) | χ = (1, t), M = (m) | frame Gram \|m\|² > 1/c > e^D\|y\|⁴ ≥ e^(−φ′(y))\|y\|⁴; Σ ω = Lev(ψ; s; M_j) < n | true | none |
| 13.1(d), (e) | log\|z_1\|; \|z_1\|² − ½\|z_2\|²; \|z_1\| | not class P; Laplacian 2 > 0 and Lev(e_2) = −½; Lev = \|v_1\|²/(4\|z_1\|) | true | none |
| (4) | ψ_K = −ε\|z_1\|² + K\|z_2\|²; v = 0; n = 0 | Lev(ψ_K; z; e_1) = −ε, Laplacian 4(K − ε); both sides trivial | true | none |
| (6) | E = ℝ, \|x\| and −\|x\|; \|x\|² on ℝ^d; dim E = 0 | 0 ≤ 1/2; ψ = −Kx², Δψ = −2K and 0 > −1/2; 0 ≤ d/(d + 2); both sides w(c) | true | none |
| (5) | \|z\|² on ℂ; ρ with first moment a ≠ 0 | w_s = \|y\|² + s²m_2; at y = −a, −2s\|a\|² + s²m_2 < 0 | true | none |
| (7), (8) | w = c^(1/n)\|z\|²; H = diag(t, 1/t) | ΔQ = 4n, mean-value constant 1/(4n + 4); λ_1 = 1/t ≥ t/(t² + 1) | true | none |
| (9) | \|z\|², \|z\| on the disc | m_2s² ≤ s², tr Lev = 1; w_s(0) = s·m_1 > Λs² for small s; constants nπ^n‖ρ‖_∞Λ_0 and (121π)^n‖ρ‖_∞Λ_0 | true | none |
| (10) | n = 0; k = −M; k_κ = max(log(\|z\|²/16), −κ) | e^κ; π·e^M; 16π(1 + κ − 2 log 4); (36π)^n·κ = α | true | none |
| (11) | φ = 0; φ = a\|z\|², α = e^((a−c)\|z\|²) | ∫\|∂α\|² = ∫\|∂̄α\|²; aπ/(2c − a) ≤ c²π/(2c − a)²; wrong sign gives 0 at c = 2a against π/3 | true, sign pinned | none |
| (13) | u = conj(z_2) | ∂̄_1u = 0, ∂̄_2u = 1 | true | none |
| 14.4(a), (14), (15), (16) | g = conj(z), φ = \|z\|², Ω = ℂ | F = 1 admissible, 1/2 not; h = 0 gives π ≤ 2π; conj(z) ⊥ holomorphic functions, minimum π = ∫F e^(−φ) | true; constant 1 sharp | none |
| (17) | \|z\|²; (Re z)² | P = \|y\|², ∂̄P = y·conj(u); P = y·Re y, Λ = 1/2 | true | none |
| (19) route | step 2 integrand near 0; step 4, ‖y‖_∞ ≥ 1 | \|z\|^(2−2n) integrable on ℝ^(2n); Lev(Ψ_0) ≤ Λ + 16n/9; e^(−(l/4)\|y\|²) ≤ e^(−(l/8)‖y‖_∞²) | true | none |
| (20) | G the closed disc; G a point; the density step | π/(36s²) centres; ks² → 0; θ·λ(B_e)(6√n s)^(2n) < (εs)^(2n)/4^n < (πε²s²)^n | true | none |
| (21) route | steps 3–5 with w = \|z\|² | m s² = σ²; k(a) ≥ −(1 + 64n)Λσ² ≥ −κ; support τm(Rs/2)² ≤ 1/4; count c_0m^n/(σR)^(2n) ≥ (C + 1)τm^n | true | none |
| (22) | ψ = Re(az); ψ constant | remainder 0; ratio changes by at most e^(nK) | true | none |
| (25) | ξ = (1, 0), v = e_1, e_2; trivial cover | Lev(ℓ) = 1/4 and 1/2; area of D_ξ = πρ_a | true; C = c_1/ρ_min | none |
| (26) | P = t(t − ξ), Δ = ξ², h = t/ξ; P = t | ξ² = −4P + (2t − ξ)∂_tP; s_1 = 1/ξ not a polynomial, Δ·h = ξt; Δ^d = ±N(b)·D_0 | true | none |
| (27), (28), (29) | trivial cover | ξ^j all L²; L² iff j > q + 1; binom(D + n, n) ≥ Cτm^n iff τ ≤ a^n/(C·n!); a = b = 0 impossible | true | none |

Conventions with a witness: ⟪u, v⟫ conjugate-linear in the first argument, (1, i) has \|v\|² = 2, ‖v‖_∞ = 1; ∂̄ conj(z) = conj(v); ∫_𝔻 G dA = (2/π)·2π·(1/4) = 1; ∫_ℂ e^(−\|z\|²) = π; FS carries no 1/π. Each agrees with the base design's Conventions and with the supplier's normalisation (in SingularHermitianMetricsAndL2Methods §3.1 the check φ = \|z\|², g = dz̄ gives π on both sides, as in 14.5 here).

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.1, 13.1(b) | FiniteDifferenceStabilityAndMethodOfLines §8.1 | yes, on main | yes | subsolutions with F ≤ 0 at local maxima, F nonincreasing in the Hessian, smooth test functions |
| (e) | EntireCurvesAndGeneralTypePartII §§8.2(b), 8.3 | yes, board package | yes | (43)(i) gives φ_min,δ < +∞ for n ≥ 1 |
| (54) | EntireCurvesAndGeneralType §§4.3(b)(i), (iii), (iv), (v), (vi), 4.5 | board design only | yes | see Not verifiable |
| (55) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.3 | yes | yes | (43)(iii), (iv) with the hypotheses used |
| (55) | EntireCurvesAndGeneralType §§4.3(b)(i), (ii), (iii), 4.5(d)(ii) | board design only | yes | |
| (56) | EntireCurvesAndGeneralTypePartII §§8.2(b), 8.3 | yes | yes | |
| (56) | EntireCurvesAndGeneralType §§4.3(b)(i), (iii), 4.5(d)(ii) | board design only | yes | |
| (58) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b) | yes | yes | |
| (58) | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(vi), 4.5(d)(iii), 4.6(f) | board design only | yes | 4.6(f) asks F_χ(t_0) independent and ψ smooth near t_0, as used |
| 13.1(d) | SingularHermitianMetricsAndL2Methods §0.1 | yes, on main | yes | disc definition and the reading on complex lines |
| 13.1(d) | PDE §3.2a | yes, on main | yes | sphere means on every closed ball in the open set |
| 13.3, (6) | PDE §3.2a | yes, on main | yes | (6) concludes the sphere-mean inequality on every closed ball in the open ball, which is the defining condition there |
| 13.1(e), (4), (9) | EntireCurvesAndGeneralType §3.1(b) | board design only | yes | (i), for u of class C² near the closed disc |
| 14.1, (10) | SingularHermitianMetricsAndL2Methods §1.2 | yes | yes | the uniform statement with A, α(n, A), C |
| (15) | EntireCurvesAndGeneralType §3.3(d) | board design only | yes | |
| 14.5, (15) | SingularHermitianMetricsAndL2Methods §§0.1, 3.1, 3.8 | yes | yes | 3.8: C² weight, L²_loc closed form, norm by the Levi form with 0/0 = 0 |
| (16) | EntireCurvesAndGeneralType §3.3(d) | board design only | yes | |
| 14.5, (16) | SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 3.1, 3.8 | yes | yes | 0.3(a): radial mollifications decrease to u |
| (19) | EntireCurvesAndGeneralType §3.3(d) | board design only | yes | polydisc exhaustion in its Checks |
| 15.2, (19) | SingularHermitianMetricsAndL2Methods §§3.7, 3.8 | yes | yes | 3.7(a) with A\|z − a\|² − φ plurisubharmonic |
| (25) | EntireCurvesAndGeneralType §§3.2(c), 4.2(a), 6.1, 6.2(a), 6.2(b) | board design only | yes | 6.2(b) word for word what step 1 uses |
| (26) | EntireCurvesAndGeneralType §§6.1, 6.2(a) | board design only | yes | (iii): \|t_0\| ≤ (2 + \|ξ_0\|²)^a |
| (27) | EntireCurvesAndGeneralType §6.2(a) | board design only | yes | (i) and (iii) |
| (28) | EntireCurvesAndGeneralType §§3.2(c), 6.1, 6.2(a) | board design only | yes | (iii): \|Δ(ξ_0)\| ≤ 2\|Δ(ξ)\| on B(ξ_0, ρ_a) |

The boundary citations (ComplexHessianEquations, OptimalTransport, HamiltonJacobiAndConservationLaws, PseudoholomorphicCurveAnalysis §3.2, ComplexKahlerGeometry §3.5, SingularHermitianMetricsAndL2Methods §§3.2, 3.8a, 9.1) were opened on main; each says what the README reports of it.

Dependency check, as run on the head:

    depcheck: 44 roadmaps, 151 edges, 0 problem(s)

No UPWARD or CYCLE line. EntireCurvesAndGeneralTypePartII is immediately before this roadmap in the merge order; the three other suppliers are on main. No roadmap of the never-cite list is cited.

## Verified sound

- Declarations read: 36 of 36, with their elaborated types. Targets read: the 42 bold-labelled units of Layers 12–16 (definitions and statements), each statement with its route.
- Locators verified: 46. AAC26: the 40 statement and definition locators (steps 4–17, 19–22, 25–29, 54–56, 58, the definitions of class P, the two determinant conditions, both forms of plurisubharmonicity, circled mollifiers, admissible data, the bump property, the branch conditions, the infimum of supersolutions), and the step numbering against the structure of steps (fields 4, 5, 6, 7, 11, 20, 22, 23, 57 counted). DemaillyCADG: Chapter VII Theorem 1.2 (p. 330) and (2.1) (p. 332); Chapter VIII Theorem 1.2 (p. 364), (4.2) (p. 370), Theorem 4.5 and its proof (p. 371), the opening of §6 (p. 376); the page markers of the extraction coincide with the printed numbers there (running heads read).
- Checks tested: 61 Check bullets, all recomputed; none false, none vacuous. Each key definition has a Check that a plausible wrong variant fails (trace instead of determinant; test functions from below; Laplacian instead of Levi form; uncircled mollifier; sign of ∂φ·α; missing factor 2 in (17); rescaling by 1/σ in (21)).
- Sibling and supplier citations checked: 24 rows above, plus 8 boundary citations.
- Pinned declarations opened: 34 of the 40 Mathlib names and all 18 Tau Ceti names of the contracts; all exist with the stated content. The six Mathlib names not opened are core carriers (`MeasureTheory.lintegral`, `MeasureTheory.toMeasurable`, `MeasureTheory.convolution`, `Matrix.IsHermitian.eigenvalues`, `Algebra.norm`, `Polynomial.Monic`). Of those opened (two to note: the Sard theorem asks C^k with k ≥ dim E − dim F + 1 in ℕ, met by smooth maps; the Riemann extension theorem asks local boundedness, which step 2 of (26) supplies).
- Ownership: no roadmap on main or open, and no pinned declaration, states the disc/viscosity equivalence, the determinant bound in the viscosity sense, the n-variable Weyl lemma for ∂̄, the bump property or the statements of Layer 16 (searched by object). No `Suggested.lean` name collides with a readable roadmap's fully qualified name: the restated carriers live in this roadmap's namespace.
- Policy: the pull request changes only this package's folder; `additions.json` is empty and no gap is declared; no pull-request number, no `set_option`, no `lemma`.

## Not verifiable

- **The base roadmap.** EntireCurvesAndGeneralType has no README on main, in an open pull request or in a package: only a board design, whose review asked for changes. All 14 rows marked "board design only" were checked against that design, where every cited id exists and states what is used. Whether the ids survive its revision cannot be known here. Its own list of what Part III uses is narrower than what this README takes (it omits §§3.2(c)(iii), 4.2(a), 4.3(b)(i), 4.3(b)(iv)–(vi), 4.4, 4.5(d) and 6.2(a)(ii)); that line is the base's to bring up to date.
- **Proof files of the source.** The 27 "proof in …" file names were not opened; two of them the README itself reports as unread. No statement here rests on them: every T2 route was checked as mathematics.
- **The measure on `EuclideanSpace ℂ (Fin n)`.** That the instance Lean selects is the one of `measureSpaceOfInnerProductSpace` (Conventions, line 19) was not confirmed by elaboration, since this pass runs no Lean. Either candidate is the Haar measure giving the unit cube measure 1, so no statement depends on the answer.

## Source issues

- none

## For the human reviewers

- **Licence.** Several bodies in `Suggested.lean` (`IsClassP`, `DetGeAt`, `DetGeViscosity`, `IsPshDisc`, `HasBumpProperty`, `BranchedCoverData`, the statement of (29)) coincide, up to names and carrier, with AAC26's statement files (repository AndrewVSutherland/alpoge-anon-claude, recorded as Apache-2.0).
- **Not on main.** The base roadmap EntireCurvesAndGeneralType exists only as a board design under revision; this package cites 14 groups of its sections.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dcb241aa98eeae5082526fcb0a253dde0c5439c8", "job": "RT-EntireCurvesAndGeneralTypePartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
