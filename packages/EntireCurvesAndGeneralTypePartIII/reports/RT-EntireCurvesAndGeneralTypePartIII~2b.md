<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38840#issuecomment-7853048154 -->
Red team round 2 pass b (claude) of fce2b69

Verdict: accepted

**Source independence:** 45 locators (39 statements against the code of AAC26, 6 against DemaillyCADG) and 6 further passages (Conventions on integrals, the routes of (11), (14) and (19), the Remark of 12.6, the docstring of `exists_peak_function`) compared with 2 sources, none shared (the AAC26 files are Lean code without prose; the Demailly passages share no run of words with the README); largest share AAC26, 41 of 44 locators; contents compared with AAC26 (three statement files and the order of its steps): independent. Layer 12 states steps 54–58, which come last in the source; Layers 13–15 draw on one file and Layer 16 on another; (6) stands before (5); where the step order is kept the needs lines force it ((7) needs (6); (9) needs (5); (14) needs (11) and (13); (21) needs (4)–(10), (19), (20); (27) needs (21), (22), (25); (29) needs (26)–(28)).

**Research link:** Layers 12–16 are the pluripotential and L² steps of the Alpöge–Anonymous–Claude Lean development (readable edition by Sutherland, 2026) proving that a projective variety whose punctured cone carries no entire curve is of general type; Layer 14 states Hörmander-type estimates in the form of Demailly's *Complex Analytic and Differential Geometry* (2012). Rests on the README's Summary and on both sources as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for AAC26 (GitHub repository, unrefereed), whose statement files carry (4), (19), (21), (29), (58) and every central notion (read). Field: several complex variables. No source author is the pull request's author. Lowest rung: Tau Ceti's Levi form, Weyl lemma, Sard theorem, all at the pin.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. One small correction and one format note, neither blocking. Every line of `packages/EntireCurvesAndGeneralTypePartIII/README.md` (803 lines) and `Suggested.lean` (376 lines, 36 declarations) was read again at this head. The ten remarks of round 1 are repaired, and no repair introduced an error (first section below). The full pass was then run again: all 42 bold targets and 61 Checks were recomputed, the statement files of the source development for steps 4–22, 25–29 and 54–58 and its cone file were read beside the README, the six Demailly locators were read at their printed pages, every cited section of the suppliers on main and of EntireCurvesAndGeneralTypePartII at its open head was opened, and the 43 cited library declarations were located at the pins. The base roadmap EntireCurvesAndGeneralType is still only a design on the board; its citations were checked against that design (see "Not verifiable" and the last section).

Source independence: 45 locators (39 statements against the code of AAC26, 6 against DemaillyCADG) and 6 further passages (Conventions on integrals, the routes of (11), (14) and (19), the Remark of 12.6, the docstring of `exists_peak_function`) compared with 2 sources, none shared (the AAC26 files are Lean code without prose; the Demailly passages share no run of words with the README); largest share AAC26, 41 of 44 locators; contents compared with AAC26 (three statement files and the order of its steps): independent. Layer 12 states steps 54–58, which come last in the source; Layers 13–15 draw on one file and Layer 16 on another; (6) stands before (5); where the step order is kept the needs lines force it ((7) needs (6); (9) needs (5); (14) needs (11) and (13); (21) needs (4)–(10), (19), (20); (27) needs (21), (22), (25); (29) needs (26)–(28)).

Research link: Layers 12–16 are the pluripotential and L² steps of the Alpöge–Anonymous–Claude Lean development (readable edition by Sutherland, 2026) proving that a projective variety whose punctured cone carries no entire curve is of general type; Layer 14 states Hörmander-type estimates in the form of Demailly's *Complex Analytic and Differential Geometry* (2012). Rests on the README's Summary and on both sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for AAC26 (GitHub repository, unrefereed), whose statement files carry (4), (19), (21), (29), (58) and every central notion (read). Field: several complex variables. No source author is the pull request's author. Lowest rung: Tau Ceti's Levi form, Weyl lemma, Sard theorem, all at the pin.

## Round 1: the earlier remarks at this head

Both earlier passes raised no finding; their ten distinct remarks are all repaired.

| earlier remark | state | the repaired passage at this head |
|---|---|---|
| pass a C01, pass b C01: four headlines in the Summary, five elsewhere | repaired | Conventions, "Formal statements" (line 25): "states the four headline theorems of the Summary, (4), (58), (21) and (29), and the peak functions with Gaussian decay (19), the L² step on which the bump property (21) rests"; the module docstring of `Suggested.lean` (lines 20–22) says the same. Count: 5 theorems in the file = 4 Summary bullets + `exists_peak_function`; the route of (21), step 3, applies (19). |
| pass a C02: (11) called a case of SingularHermitianMetricsAndL2Methods §3.2 with η ≡ 1 | repaired | Remark of 14.2 (line 365): "with η ≡ 1, in the limit λ → 0"; boundary paragraph (line 741): "with η ≡ 1 and in the limit λ → 0". With η ≡ 1 that section gives (1 + λ)‖∂̄*u‖² + ‖∂̄u‖² ≥ …, and (11) has coefficient 1. |
| pass a C03, pass b N01: "a file … the sources service does not read" | repaired | (14) (line 416) and (26) (line 635) now end "proof in AH/PlurisubharmonicWeights/DifferentiableOnConstHM.lean" and "proof in AH/PlurisubharmonicWeights/NormIdentityKey.lean"; no line of the README mentions the service. |
| pass a C04, pass b N02: file of `measureSpaceOfInnerProductSpace` | repaired | Mathlib contract (line 756): "(`measureSpaceOfInnerProductSpace`, `Mathlib/MeasureTheory/Measure/Haar/OfBasis.lean`; `OrthonormalBasis.volume_parallelepiped`, `Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean`)". |
| pass a N01: the Check of (19) uses a section its needs line lacks | repaired | needs line of (19) (line 503): "for the second Check only, EntireCurvesAndGeneralType §3.2(c)". |
| pass a N02, pass b N03: bare section lists for another roadmap | repaired | line 741: "SingularHermitianMetricsAndL2Methods §§0.1, 0.3(a), 0.3a, 1.2, 3.1, 3.8, 3.2 and 9.1", "SingularHermitianMetricsAndL2Methods §3.8a", "SingularHermitianMetricsAndL2Methods §0.1"; line 743: "PDE §3.2a"; route of (19), step 4: "SingularHermitianMetricsAndL2Methods §3.7(a) with the weight Ψ_0". All ten headings exist on main. |
| pass a N03: one goal theorem against "the family's two theorems" | repaired | Summary, first sentence: "…; and the variant in which the punctured cone is hyperbolic modulo the zero set of a homogeneous form not vanishing on the variety." |
| pass b C02: two clauses credited to source steps that do not state them | repaired | (6) (line 235): "step 6, which states the ball mean at the centre of the unit ball of ℝ^d; the sphere means and the comparison with PDE §3.2a are this roadmap's"; (58) (line 152): "step 58, which states (ii) and (iii) … clause (i) is this roadmap's". Witness: AAC26 (Space.lean) line 96 to line 100 concludes the ball mean only; AAC26 (Brody.lean) line 43 concludes class P and the determinant bound only. |
| pass b N04: four needs lines omitted earlier sections | repaired | 13.1(e) lists 13.1(a), 13.1(b); (5) lists 12.1(a); (25) lists 13.1(a), 13.1(b); (27) lists 12.1(a); the Dependencies of Layer 16 list all three. |
| pass b N05: the route of (20) divides by √n | repaired | route of (20), last sentences: "This is the case n ≥ 1, where θ is defined. For n = 0, ℂ^0 is a point of measure 1, G is that point, and k = 1 with y_1 that point and c = 1 serves for every ε and s." Computed: k·s^0 = 1 ≥ 1, B(y_1, s) = {y_1} ⊆ G. |

No repair changed a hypothesis or a conclusion; the two new clauses of the Summary and of (20) were recomputed (rows of the pass below).

## C01 — The route of (14) never says where (12) is used, although the needs line of (14) lists it

An implementer of the cut-off existence theorem cannot tell from the text whether the weak inequality (12) is an input of (14) or not, and (12) has no other consumer, so its place in the build is unclear. The needs line of (14) (line 425) reads "(a), (11), (12), (13)", and the Remark of 14.2 says that "(12) and (14) use" the coordinate form of (11). The route of (14) (lines 418–423) names (11) in step 2 and (13) in step 4, and passes from smooth compactly supported forms to all of Dom T* ∩ Dom S by the density statement of step 1; (12) appears in none of the four steps.

The two readings give the same theorem. If f ∈ Dom T* ∩ Dom S, then η_k·f is square integrable with compact support in Ω and its weak divergence and weak curl are square integrable, which is exactly the hypothesis of (12); so (12), applied to η_k·f, gives the inequality of step 2 without any mollification, and the limit k → ∞ uses ‖Dη_k‖² ≤ b·e^ψ. The smallest change is one clause in step 1 or step 2, for example: "by (12), the inequality of step 2 holds for η_k·f, f ∈ Dom T* ∩ Dom S, and the bound on Dη_k lets k → ∞". If instead the density of smooth forms is meant to be proved directly, (12) leaves the needs line.

## N01 — `fsLength` has one body here and another in EntireCurvesAndGeneralTypePartII

The restated carrier `fsLength` is the explicit quotient (‖y‖²‖V‖² − ‖⟪y, V⟫‖²)/‖y‖⁴ here and `Real.pi * (TauCeti.fubiniStudyHermitian ℂ y V V).re` in the second part's file. The two are equal at every y, V (at y = 0 both are 0; the pinned form divides by π‖z‖⁴), so nothing is wrong; one body in both files would spare a reader the comparison.

## Suggested.lean: declarations and context

36 declarations in `namespace TauCetiRoadmap.EntireCurvesAndGeneralTypePartIII`; the only `variable` lines are `{N n : ℕ}` (twice, in `namespace Cone`) and `{n : ℕ}` (twice, in `namespace BranchedCoverData`); no `include`, `set_option`, `lemma`, `#check`, sorry'd data or `True`. I ran no Lean; the elaborated type of each declaration recorded for this head was read beside its README statement, and none lost a binder (every `def` mentions each variable it uses in its own signature).

| declaration | context | README side | Lean side, values computed | result |
|---|---|---|---|---|
| `Cone` | structure, (N n) | base §4.1: N = n + 1 + c, homogeneous G_j, c independent gradients and h·G_j in their ideal | fields `r`, `c`, `eqn`, `dim_eq`, `isHomogeneous`, `smooth`; for G = y_1y_2 in ℂ² (n = 0, c = 1): gradient (0, a) ≠ 0 at (a, 0), h = 1 | agrees |
| `Cone.pts` | {N n} | common zeros y ≠ 0 | set of y ≠ 0 with all `eqn` vanishing; for G = y_1y_2: two punctured axes | agrees |
| `Cone.IsTangent` | {N n} | ∇G_j(y)·V = 0, bilinear | Σ_i ∂_iG_j(y)·V_i = 0; at (a, 0): V_2 = 0 | agrees |
| `Cone.IsFrame` | {N n} | y ∈ pts, n + 1 independent tangent vectors | conjunction of the three; n = 0: (y) with y ∈ pts | agrees |
| `fsLength` | {N} | FS(y; V), no 1/π | y = 2e_1, V = e_2: (4·1 − 0)/16 = 1/4; y = 0: 0/0 = 0 | agrees (N01) |
| `gramDet` | {N k} | det(⟪B_a, B_b⟫) | ((1, t), (0, 1)): (1 + abs(t)²)·1 − abs(t)² = 1 | agrees |
| `lev` | E complex normed | Re of `TauCeti.leviForm f y v v` | `TauCeti.re_leviForm_apply`: (D²f(v, v) + D²f(iv, iv))/4; f = abs(z)²: (2 + 2)/4 = 1 on v = 1 | agrees |
| `hermForm` | {N} | ⟪V, HV⟫ | H = diag(2, 1/4), V = (1, 1): 9/4 | agrees |
| `Cone.IsCurvatureField` | {N n}, own binders | base §4.4 | continuity on pts; PSD, K(y)y = 0, K(cy) = abs(c)⁻²K(y); Levi form of log Gram along analytic framed curves = K(X(z))(X′(z)); C = ℂ^(n+1): Gram = abs(det B)², Levi form 0, K = 0 passes | agrees |
| `IsScaleInvariant` | {N} | smooth off 0, φ(cy) = φ(y), c ≠ 0 | `ContDiffOn ℝ ∞ φ {0}ᶜ` and invariance; constants pass, abs(y)² fails (c = 2: 4 ≠ 1) | agrees |
| `omega` | {N}, n explicit | (1 + δ)K − (n + 1 − δ)FS + Lev φ | C = ℂ², K = 0, δ = 3, φ const: −(2 − 3)·FS = FS | agrees |
| `potential` | {N}, n explicit | (1 + δ)log Gram − (n + 1 − δ)log abs(y)² + φ | χ = (1, t), δ = 0, φ = 0: −2·log(1 + abs(t)²) | agrees |
| `frameOf` | {n N} | F_χ(t) = (χ, ∂_1χ, …, ∂_nχ) | χ(t) = (1, t): ((1, t), (0, 1)) | agrees |
| `Cone.IsSupersolutionAt` | {N n} | PartII §8.2(a) | frame (y, V) through y, Σω < n, e^(−φ)·abs(y)^(2(n+1)) < Gram; n = 0: 0 < 0 false, as PartII's bullet | agrees |
| `Cone.IsSupersolution` | {N n} | scale-invariant, at every point of pts | conjunction | agrees |
| `Cone.phiMin` | {N n} | infimum in [−∞, +∞], +∞ if none | `⨅` in `EReal`; empty infimum = ⊤; C = ℂ², K = 0, δ = 0: all constants, value ⊥ | agrees |
| `BranchedCoverData` | structure, (n) | base §6.1 | P monic, 0 < natDegree, Δ ≠ 0, C Δ = aP + b·P′; P = t² − ξ: 4ξ = −4P + 2t·2t | agrees |
| `evalAt` | {n} | S(ξ, t) | map by evaluation at ξ, then evaluate at t; S = t² − ξ at (4, 2): 0 | agrees |
| `BranchedCoverData.pts` | {n} | P = 0, Δ ≠ 0 | set of p; trivial cover: {(ξ, 0)} | agrees |
| `BranchedCoverData.IsBranch` | {n} | U open, β holomorphic, graph in pts | conjunction; U = ∅ passes vacuously on both sides | agrees |
| `BranchedCoverData.quotNormSq` | {n}, e, {N} | Σ_i abs(X_i)²/abs(Δ)^(2e) | X_0 = Δ^e: first term 1, so value ≥ 1 on pts | agrees |
| `polydisc` | {n} | {z : ‖z − y‖_∞ < s} | preimage of the sup-metric ball of `Fin n → ℂ`; (1, i) ∈ B(0, 1.1), ∉ B(0, 1); n = 0, s > 0: the point | agrees |
| `IsClassP` | E topological space | 12.1(a) | usc on Ω and locally bounded below on neighbourhoods in E; identical to AAC26 (Space.lean) line 26 | agrees |
| `DetGeAt` | {n} | 12.1(b), rows M_j | n = 1: abs(m)²·Lev ≥ 1 for abs(m)² > 1/c iff Lev ≥ c; c ≤ 0: no M; n = 0: det = 1, empty sum 0 ≥ 0 | agrees |
| `DetGeViscosity` | {n} | 12.1(c) | ψ smooth on ℂ^n, local maximum of w − ψ at y ∈ Ω; w = abs(z): no ψ at 0 | agrees |
| `Cone.envelopeWeight` | {N n}, own binders | w of (58) | `potential` with φ = `toReal ∘ phiMin`, minus (1 + δ)log abs(g)²; equals the README's w where φ_min is finite, which (i) asserts on χ(U) | agrees |
| `Cone.envelope_viscosity_bound` | {N n}, hn : 1 ≤ n, hK, hU, hχ, hg, hframe, hg0, hbdd | (58)(i)–(iii) | three conjuncts; hbdd is "∃ D, eventually near t, every supersolution ≥ −D at χ(s)"; n ≥ 1 present | agrees |
| `IsPshDisc` | E complex normed | 13.1(a) | class P and circle mean; identical in shape to AAC26 (Space.lean) line 29 | agrees |
| `IsPshViscosity` | E complex normed | 13.1(b) | smooth ψ on E, local maximum, 0 ≤ lev ψ y v | agrees |
| `isPshViscosity_iff_isPshDisc` | {n}, hΩ open, hw class P | (4) | iff; both hypotheses present | agrees |
| `exists_peak_function` | n, hn, l, Λ, hl | (19) | ∃ C ∀ R ≥ 3 ∀ v …: C before R and v; decay in `‖WithLp.ofLp y‖` (sup norm); integral as `lintegral` | agrees |
| `dbarNormSq` | {n} | Σ_j abs(∂̄_j g)² | g = conj(z): 1 | agrees |
| `HasBumpProperty` | {n} | 15.4(a) | ∀ C ≥ 0 ∃ τ ∈ (0, 1] ∀ᶠ m ∃ k ≥ Cτm^n …; strict inequality in [0, ∞] | agrees |
| `hasBumpProperty_of_detGeViscosity` | {n}, hn, hr, hc, hw, hb, hdet | (21) | all five hypotheses of the README present; ψ = 0 | agrees |
| `BranchedCoverData.HasLocalDetBounds` | {n} | 16.1(b)(ii) | class P on U and polydisc ⊆ U with c > 0, for every branch | agrees |
| `BranchedCoverData.exists_linearIndependent_growth` | {n}, hn, hX, ha, hw, hwA, hC | (29) | ∀ C ≥ 0 ∃ τ ∃ E ∀ᶠ m ∃ k …: τ, E after C and before m; exponent ⌈m(a + τ)⌉₊ + E; `natDegree` below that of P | agrees |

## Adversarial mathematics pass

"abs" stands for the modulus where a bar would break the table. Each row was computed in this round.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, measure | v = (1, i); unit polydisc of ℂ | abs(v)² = 2, ‖v‖_∞ = 1; λ(B(0, s)) = πs²; ∫e^(−abs(z)²) = π | consistent | none |
| Conventions, G | ∫_𝔻 G dA | (2/π)·2π·∫_0^1 r·log(1/r) dr = 4·(1/4) = 1 | true | none |
| 12.1(a) | sums, restriction, composition; compact K | neighbourhoods are taken in E, so composition with continuous g keeps the lower bound; on K finite cover | true | none |
| 12.1(b) | n = 1; c ≤ 0; n = 0 | n = 1: Lev ≥ c; c ≤ 0: vacuous; n = 0: 0 ≥ 0 | true | none |
| 12.1(c), C² bullet | w C², ψ = Taylor + ε·abs(z − y)² | Σ Lev ψ = Σ Lev w + εΣabs(M_j)² ≥ n for all ε, so Σ Lev w ≥ n | true | none |
| 12.1 Check, w = abs(z) | z ≠ 0; z = 0 | Lev = 1/(4abs(z)) ≥ c iff abs(z) ≤ 1/(4c); at 0 Dψ(0)(±x) ≥ abs(x) impossible; from below ψ = 0 gives 0 < c | true | none |
| 12.2(d)(i) | W = diag(2, 1/4), c = 1; W = −I; W singular; c = 0 | abs(det M)² = 0.4·3.2 = 1.28 > 1, trace 0.8 + 0.8 = 1.6 < 2; negative direction: trace → −∞; singular: trace s²Σλ_j < n with det → ∞; c = 0: no M | true, c > 0 needed and stated | none |
| 12.2(d)(ii) | N = Mᵀ | Σ_j ⟪M_j, HM_j⟫ = tr(N*HN), abs(det N) = abs(det M) | true | none |
| 12.3(e) | C = ℂ², K = 0, δ = 0; n = 0 | δ < 2 + e^γ for all γ: infimum −∞, usc; n = 0 has no supersolution (0 < 0), infimum +∞, excluded by n ≥ 1 | true | none |
| (54) | f = abs(y_1)²/abs(y)² on ℂ²; n = 0 cone y_1y_2 | critical values 0 and 1; c = 0 fails at (0, 1); c ∉ {0, −1} works; n = 0: c ∉ {−a_1, −a_2} | true | none |
| (55) | regions λ ≤ ε, λ ≥ 1 − ε, between; φ = 2, ψ = 1 | 2εB ≤ ε_1B/(B + 1) < ε_1; w·log 2 < ε_1/4; middle: λ(1 − λ) ≥ ε/2, Σω ≤ BF_0 − εm_0/(2w) < 0; example: χ = 1 − w·log(1 + e^(−1/w)) ∈ (1 − w·log 2, 1) | true | none |
| (56) | bands d < r_1, r_1 ≤ d ≤ r_2, d > r_2; γ > 0 constant | ψ′ ≥ ψ − 4ε ≥ ψ − η_0; ψ′ ≥ ψ + 8ε − 4ε > χ_0 + ε; ψ′ ≥ ψ + M − 4ε > χ_0 + ε; at y: φ ≤ ψ − 3ε; example γ/2 < γ | true | none |
| (58) | χ = (1, t), g = 1; step 2 inequality chain | Gram = 1, c = 1/(2e^D(1 + abs(t)²)²); abs(det M)²·Gram > Gram/c > e^D·abs(y)^(2(n+1)) ≥ e^(−φ′(y))·abs(y)^(2(n+1)); Σω = ΣLev ψ < n | true | none |
| 13.1(d) | w real, class P; log abs(z_1) | disc form gives circle sub-means on every line, closed disc in Ω; log abs(z_1) is not real-valued, outside the statement | true | none |
| 13.1(e) | w = abs(z_1)² − ½abs(z_2)² | Laplacian 4 − 2 = 2, Lev(e_2) = −½, circle mean w(y) − ½ | true | none |
| (4) | ψ_K with p = 0; n = 1; v = 0 | Lev(ψ_K; v) = −ε·1 + 0; maximum on abs(ζ) = 1 with K·abs(u_K)² bounded; n = 1: u = 0, tube = disc; v = 0: w(y) ≤ w(y) | true | none |
| (6) | E = ℝ: abs(x), −abs(x); abs(x)² on ℝ^d; dim 0 | 0 ≤ 1/2; ψ = −Kx² gives Δψ = −2K < 0 and 0 > −1/2; 0 ≤ d/(d + 2); dim 0: both sides w(c), spheres empty | true | none |
| 13.4(c), (5) | w = abs(z)²; first moment a ≠ 0; n = 0 | w_s = abs(y)² + s²m_2; at y = −a: −2s·abs(a)² + s²m_2 < 0 for s < 2abs(a)²/m_2; n = 0: ρ = 1 | true | none |
| (7) | w = c^(1/n)·abs(z)²; n = 1; ball mean expansion | det of Levi matrix c on both sides; ⨍_(B(0,t)) U − U(0) = t²ΔU(0)/(2(2n + 2)); Lev(ψ; M_j) = Lev(φ; e_j) + 1 | true | none |
| (8) | H = diag(t, 1/t), c = 1; n = 1 | λ_1 = 1/t ≥ t/(t² + 1) = 1/Λ; exponent 0 would need 1/t ≥ 1; n = 1: Λ^0 = 1 | true | none |
| (9) | w = abs(z)², w = abs(z) on the unit disc; n = 0; step 4 | Λ = 1 works everywhere; at 0, s·m_1 > Λs² for small s; n = 0: Λ = 0; ∫_(B(0,1)) trLev v_k(y + ξsζ) dλ(ζ) = (abs(ξ)s)^(−2n)∫_(B(y, abs(ξ)s)) ≤ Λ_0π^n | true | none |
| (10) | k = κ(abs(z)²/16 − 1); k = −M; k_κ; n = 0 | ≤ πe^κ; πe^M unbounded; 16π(1 + κ − 2·log 4) for κ ≥ 2·log 4; scaling: ∫_(B_e(0,2)) (−u_y) ≤ 4^n(9π)^nκ/α ≤ 1 at κ = α/(36π)^n | true | none |
| (11) | n = 1, φ = a·abs(z)², α = e^((a−c)abs(z)²) | left aπ/(2c − a); right c²π/(2c − a)²; a(2c − a) ≤ c²; wrong sign: 0 at c = 2a against π/3 | true, sign pinned | none |
| (12) | route | all terms converge in L² on ‖y‖_∞ ≤ R + 1 | true | C01 concerns its use |
| (13) | u = conj(z_2) | ∂̄_2u = 1 ≠ 0; Δφ = 4Σ∂̄_j∂_jφ | true | none |
| 14.4(a) | g = conj(z), φ = abs(z)² | abs(∂̄g(v))² = abs(v)² = Lev: F = 1 admissible, 1/2 not; equals the norm of SingularHermitianMetricsAndL2Methods §3.8 | true | none |
| (14) | Ω = ℂ, ψ = 0, g = conj(z) | T*f = −e^(−ψ)(Σδ_jf_j + Σ∂_jψ·f_j); conclusion ≤ 2π, h = 0 gives π | true | none |
| (15), (16) | Ω = ℂ, φ = abs(z)², g = conj(z); ∫Fe^(−φ) = ∞ | minimum over holomorphic h is π = ∫F e^(−φ): constant 1 sharp; infinite right side: h = 0 | true | none |
| (17) | v = abs(z)²; v = (Re z)² | P = abs(y)², ∂̄P(y)(u) = y·conj(u); P = y·Re y, bound abs(y)abs(u)/2 attained with Λ = 1/2 | true | none |
| (19) | v = l·abs(z)², h constant; Λ < l; decay chain | c² = l/(π(1 − e^(−l))) gives integral 1; Λ < l: no v, vacuous; e^(−(l/2)abs(y)²)·abs(y)^(2n) ≤ C·e^(−(l/4)abs(y)²) ≤ C·e^(−(l/8)‖y‖_∞²) | true | none |
| (20) | G = closed unit disc; G a point; n = 0; the choice of θ | k·s² ≈ π/36; a point: k ≤ 1, ks² → 0, excluded by λ(G) > 0; θ·λ(B_e(x, 6√n·s)) < (εs/2)^(2n) < (πε²s²)^n; cube of side 3s ⊆ B(q, 3s) since (3/2)√2 < 3 | true | none |
| 15.4(a) | w = 0, n = 1, C = 1; C = 0 | ∫abs(∂̄g)² = ¼∫abs(∇g)² ≥ (j²/4)τm∫abs(g)², so C < 4/j² ≈ 0.69; C = 0: k = 0 allowed | true | none |
| (21) | w = abs(z)², n = 1; w = abs(z) + abs(z)²; constants | m·s² = σ²; k(a) ≥ −(1 + 64n)Λσ² ≥ −κ; mΛ·abs(z − a)² ≤ 64nΛσ² on B(a, 8s); count c_0m^n/(σR)^(2n) ≥ (C + 1)τm^n; support τm(Rs/2)² ≤ 1/4 | true | none |
| (22) | ψ = Re(az); ψ constant | remainder 0; factor in [e^(−nK/2), e^(nK/2)], ratio grows by at most e^(nK) | true | none |
| 16.1 | trivial cover; P = t² − ξ | ρ_a = (2 + abs(ξ)²)^(−a²); h = t is a square root on each branch | true | none |
| (25) | Lev ℓ at ξ = (1, 0); trivial cover | 1/4 along e_1, 1/2 along e_2; lower bound abs(v)²/(1 + abs(ξ)²)²; disc D_ξ of area πρ_a; C = c_1/ρ_min | true | none |
| (26) | P = t(t − ξ), Δ = ξ²; trivial cover | (2t − ξ)² = 4P + ξ²; h = t/ξ is 0 and 1 on the sheets; s_1 = 1/ξ not a polynomial; Δ·h = ξt; Δ^d = ±N(b)·D_0 | true | none |
| (27) | trivial cover, w = abs(ξ)²; C′ = 0 | ‖g − h_g∘β‖² ≤ (C_25/C′)‖g‖² ≤ ‖g‖²/4; all ξ^j qualify; C′ = 0: k = 0 | true | none |
| (28) | trivial cover, h = ξ^q, w = jℓ | L² iff j > q + 1; conclusion abs(ξ)^(2q) ≤ B(1 + abs(ξ)²)^(j+E′) | true | none |
| (29) | trivial cover, w = aℓ; a = 0 = b | det of Levi matrix a^n(1 + abs(ξ)²)^(−(n+1)); binom(D + n, n) ≥ (ma)^n/n!; a = b = 0: w bounded above and plurisubharmonic on ℂ^n, constant, no determinant bound | true | none |

Definitions against wrong models: the side of contact (12.1 Check), trace against determinant (12.2 Check), Laplacian against Levi form (13.1 and 13.2 Checks), circled against arbitrary mollifiers (13.4 Check), the sign in δ_j ((11) Check), the factor 2 in P ((17) Check), the scaling z = y + s·x ((21) Check) and e = 0 ((26) Check) each exclude the plausible wrong variant by a computed value.

## Supplier citations

EntireCurvesAndGeneralType was read in its design on the board (it has no package README, is not on main and is not an open pull request); EntireCurvesAndGeneralTypePartII at the head of its open pull request, which adds a new roadmap; the others on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions; 13.1(e), (4), (9) | EntireCurvesAndGeneralType §3.1(b) | design | yes | (i): m(u) − u(0) = ∫_𝔻 G·Lev(u; z; 1) for u of class C² near the closed disc |
| (19) (second Check), (25), (28) | EntireCurvesAndGeneralType §3.2(c) | design | yes | (ii) polydisc sub-mean-value inequality; (iii) normal families in eventual form |
| (15), (16), (19) | EntireCurvesAndGeneralType §3.3(d) | design | yes | smooth exhaustion with nonnegative Levi form; polydisc in its Checks |
| (58), Conventions | EntireCurvesAndGeneralType §4.1 | design | yes | cones, pts, T_y, frames, F_χ |
| (58), (25) | EntireCurvesAndGeneralType §4.2(a) | design | yes | Lev(log abs(·)²) = FS; Gram(MB) is a pinned declaration it lists |
| (54), (55), (56), (58) | EntireCurvesAndGeneralType §4.3(b)(i)–(vi) | design | yes | (i) compact slice, (ii) fields σ_i, (iii) scaling, (iv) frame through a point, (v) charts, (vi) local surjectivity |
| Conventions | EntireCurvesAndGeneralType §4.4 | design | yes | curvature fields |
| (54), (55), (56), (58) | EntireCurvesAndGeneralType §4.5 with (d)(ii), (d)(iii) | design | yes | bound by b·FS on pts for every V; Levi form of Φ along framed curves |
| (58) | EntireCurvesAndGeneralType §4.6(f) | design | yes | hypotheses: χ analytic at t_0, F_χ(t_0) independent, ψ smooth near t_0 |
| 16.1, (25), (26), (28) | EntireCurvesAndGeneralType §6.1 | design | yes | Z, pts, branches, ρ_a, S/Δ^e |
| 16.1, (25), (26), (27), (28) | EntireCurvesAndGeneralType §6.2(a) | design | yes | (i) nonempty, (ii) uniqueness, (iii) branch on B(ξ_0, ρ_a(ξ_0)) for all large a, with abs(Δ(ξ_0)) ≤ 2abs(Δ(ξ)) |
| (25) | EntireCurvesAndGeneralType §6.2(b) | design | yes | pseudoconvex Ω ⊆ ℂ × ℂ^n, root r, a ∈ ℕ |
| (e), (55), (58), Conventions | EntireCurvesAndGeneralTypePartII §8.2(a), §8.2(b) | open head | yes | supersolutions at a point for C² functions; infimum in [−∞, +∞], scale invariance |
| 12.2(d) (source parenthesis) | EntireCurvesAndGeneralTypePartII §8.2(e) | open head | yes | the three cases of its route are those of (d)(i) |
| (e), (55), (56) | EntireCurvesAndGeneralTypePartII §8.3 | open head | yes | (43)(i), (iii), (iv), each for n ≥ 1; 12.5 states n ≥ 1 |
| 13.1(d), (15), (16) | SingularHermitianMetricsAndL2Methods §0.1 | main | yes | usc, < ⊤, sub-mean along holomorphic discs; line criterion; C² criterion |
| (16) | SingularHermitianMetricsAndL2Methods §0.3 | main | yes | (a): radial mollifications smooth, plurisubharmonic, decreasing, for u not ≡ −∞ |
| (10) | SingularHermitianMetricsAndL2Methods §1.2 | main | yes | the uniform statement, n ≥ 1, Euclidean balls; (10) treats n = 0 apart |
| (15), (16) | SingularHermitianMetricsAndL2Methods §3.1 | main | yes | pseudoconvex = continuous plurisubharmonic exhaustion |
| (19) | SingularHermitianMetricsAndL2Methods §3.7 | main | yes | (a) with A ≥ 0 and A·abs(z − a)² − φ plurisubharmonic; used with A = Λ and A = Λ + 2n |
| (15), (16), (19) | SingularHermitianMetricsAndL2Methods §3.8 | main | yes | φ plurisubharmonic of class C², datum with L²_loc coefficients, constant 1; its norm is the one of 14.4(a) |
| Remark of 14.2, boundaries | SingularHermitianMetricsAndL2Methods §§3.2, 3.8a, 0.3a, 9.1 | main | n/a | comparison only |
| 13.1(d), (6) | PDE §3.2a | main | yes | sphere means on every closed ball in the open set, values in [−∞, ∞) |
| 12.3 | EntireCurvesAndGeneralTypePartII §§8.2(b) and 8.3 | open head | yes | (e): scale invariance of the infimum from §8.2(b); φ_min,δ < +∞ from (43)(i) of §8.3, for n ≥ 1 |
| 12.5 | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b) and 8.3 | open head | yes | (55) uses §8.2(a) and §8.3; (56) uses §8.2(b) and §8.3; (43)(iii), (iv) are stated there for n ≥ 1, as 12.5 assumes |
| 12.6 | EntireCurvesAndGeneralTypePartII §§8.2(a) and 8.2(b) | open head | yes | (58): supersolutions at a point for C² functions and the infimum with values in [−∞, +∞] |
| 13.3 | PDE §3.2a | main | yes | (6): the conclusion is subharmonicity in that section's sense, sphere means on every closed ball in the open set |
| 14.1 | SingularHermitianMetricsAndL2Methods §1.2 | main | yes | (10): the uniform statement with A = 1, n ≥ 1; its route also reads plurisubharmonicity in the sense of §0.1 through 13.1(d) |
| 14.5 | SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 3.1 and 3.8 | main | yes | (15): §§0.1 (C² criterion), 3.1, 3.8; (16): the same and §0.3(a) for the radial regularisations |
| 15.2 | SingularHermitianMetricsAndL2Methods §§3.7 and 3.8 | main | yes | (19): §3.8 for the solution with weight Ψ_ε, §3.7(a) for the pointwise bound with A = Λ and A = Λ + 2n |
| 12.1(c), 13.1(b), (6) | FiniteDifferenceStabilityAndMethodOfLines §8.1 | main | yes | subsolution: F ≤ 0 at local maxima of u − φ relative to K, F nonincreasing in the Hessian |
| boundaries | ComplexHessianEquations, OptimalTransport, HamiltonJacobiAndConservationLaws, PseudoholomorphicCurveAnalysis §3.2, ComplexKahlerGeometry §3.5 | main | n/a | each exclusion or heading read on main |

The dependency check printed, for this roadmap:

    depcheck: 45 roadmaps, 151 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. Ownership: the viscosity bound det ≥ c, the two forms of plurisubharmonicity for real functions, the bump property, peak functions on polydiscs and functions on branched-cover data were searched by object in the roadmaps on main and at the open heads; no other owner was found (the nearest, SingularHermitianMetricsAndL2Methods, owns the [−∞, ∞)-valued notion, which 13.1(d) cites and compares with). The pinned Tau Ceti has no plurisubharmonic, viscosity (other than the real Monge–Ampère one, cited) or weighted ∂̄ statement that a target restates.

## Verified sound

- Declarations read: 36 of 36, each against its README statement (table above); 5 theorems, 31 definitions and structures with real bodies; no padding (no declaration follows from a definition or one library lemma).
- Targets read: 42 of 42 bold targets, each recomputed on at least one instance (table above); 61 Checks read and tested, none false, none vacuous.
- Headlines: (4), (58), (21), (29) of the Summary and the step (19) are all stated in `Suggested.lean`; none is absent or stated through a stand-in.
- Locators verified: 39 statement locators against the source development (26 in Space.lean, 8 in EqnRoot.lean, 4 in Brody.lean, 1 in Cone.lean), hypotheses and quantifier order compared, with the departures the README declares ((15), (16) constant 1; (17) explicit P; (58)(i); the sphere clause of (6); B(ξ, r) ⊆ U in 16.1(b)); 6 Demailly locators at their printed pages (Chapter VII, Theorem 1.2, p. 330, and (2.1), p. 332; Chapter VIII, Theorem 1.2, p. 364, (4.2), p. 370, Theorem 4.5, p. 371, §6, p. 376).
- Sibling citations checked: 25 rows above (12 of the base design, 3 of the second part, 8 of SingularHermitianMetricsAndL2Methods, PDE and FiniteDifferenceStabilityAndMethodOfLines, 2 of boundaries), and 7 further rows that list the same citations by section (12.3, 12.5, 12.6, 13.3, 14.1, 14.5, 15.2).
- Library declarations: 43 names of the needs lines and contracts found at the pins; statements opened for `Vitali.exists_disjoint_subfamily_covering_enlargement_ball` (factor τ > 3, as the route of (9) uses), `upperSemicontinuousOn_iInf` (complete linear orders, so `EReal`), `TauCeti.addHaar_image_criticalPoints_eq_zero` (order ≥ dim E − dim F + 1), `TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero`, `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`, `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq`, `TauCeti.re_leviForm_apply`, `TauCeti.toMatrix₂_leviForm`, `TauCeti.wirtingerDeriv`, `TauCeti.conjWirtingerDeriv`, `TauCeti.fubiniStudyHermitian`.
- Policy: the pull request changes only the package folder; `additions.json` is empty and the README states no gap; no pull-request number, process narrative, machine path, `lemma` or `set_option`; every target has a locator or is declared the roadmap's own.

## Not verifiable

- The citations of EntireCurvesAndGeneralType rest on its design, whose review asked for changes. The sections cited here (§§3.1–3.3, 4.1–4.6, 6.1–6.2) exist there with the hypotheses used, and none of that review's remarks renumbers them; they must be checked again when that roadmap has a README.
- The proof files named after "proof in" (about 30 files of the source development) were not opened in this round; the statements they prove were. The repair of round 1 opened two of them.
- No Lean was run in this pass; elaboration is taken from the recorded signatures of this head.

## Questions for the author

- In 13.1(d), "only if", the route passes through the line criterion of SingularHermitianMetricsAndL2Methods §0.1, which says "subharmonic" for an upper semicontinuous function without naming a section; the README reads it as PDE §3.2a. Is that the notion that section intends? I could not settle it from its text (its needs line names only the continuous `TauCeti.SubharmonicOn`); the reading is the natural one.

## Source issues

- none

## For the human reviewers

- **Scope.** Covered by maintainers' decision 1: every headline and central notion is carried by AAC26 (GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, unrefereed); the only refereed-press source, DemaillyCADG, is cited for the classical forms of (11) and (14).
- **Licence.** AAC26 is Apache-2.0 by its repository notice, as `sources.toml` records. `Suggested.lean` restates its structure `Cone` with the field names `eqn` and `smooth` and the name `pts`; the five theorems follow its statements under new names.
- **Supplier at the design stage.** EntireCurvesAndGeneralType, cited in every layer, is a design on the board with a review asking for changes; this roadmap can be ported only after it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fce2b696dd542a7c863e453fcf4658fdd3b9061a", "job": "RT-EntireCurvesAndGeneralTypePartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
