<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38622#issuecomment-7849138390 -->
Red team round 2 pass b (claude) of 4c696cb

Verdict: accepted

**Source independence:** 32 locators and 8 further passages (Conventions, routes of (33), (41), (38), (52), the Remarks of 8.2 and 11.2, two docstrings) compared with 1 source, none shared (the source is Lean code without prose); largest share AAC26, 32 of 32 locators; contents compared with AAC26 (the order of its steps): independent in Layers 7–9 (steps 33–37 and 40–42; then 43–46; then 38–39), and the order of Layers 10 and 11 is forced by the needs lines of (52) and (53).

**Research link:** Layers 7–11 are the analytic core of the Alpöge–Anonymous–Claude development (2026) that a projective variety whose punctured cone has no entire curve has function field of general type; (53) bounds strict supersolutions of a complex Monge–Ampère equation. Rests on the README's Summary and 8.2 Remark, and on AAC26.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for AAC26 project 04, which carries (33) for ℂ^N, (41) existence, (38), (53) and every central notion. Field: complex analysis and geometry. The normed-space form of (33) and the uniqueness clauses are proved in the README.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. One small correction and one format note, neither blocking. All ten repairs of round 1 are in place and none introduced an error. The second pass compared every definition and step statement with the source development's Lean text (the definitions file and the statements file, both read in full), recomputed every Check and route step listed in the table below, opened the cited Tau Ceti declarations at the pin, and read the cited sections of BanachAlgebras on main and of the base roadmap in its board design. The base roadmap EntireCurvesAndGeneralType is still a board design whose review asked for changes (in sections this roadmap does not cite); that is recorded under "Not verifiable" and for the human reviewers.

## Round 1 repairs, finding by finding

Round 1 raised no finding; it raised four small corrections and seven format notes. Each is checked at this head.

| round 1 item | repaired passage at this head | status |
|---|---|---|
| pass a C01 = pass b C01 (uniqueness of (40), (41) credited to steps that state existence) | 7.5, line 102: "step 40, which states existence; the uniqueness is this roadmap's addition; proof of existence in …"; line 114 the same for step 41 | repaired. Witness: AAC26 lines 82–83 and 85–88 (Regular.lean) have no uniqueness clause |
| pass a N01 ("embeds 𝒟(ℂ)") | 7.1, line 39: "Restriction to 𝔻̄ maps 𝒟(ℂ) onto a subalgebra of Tau Ceti's disc algebra" | repaired |
| pass a N02 (needs lines of (43), (44), (52), (53)) | line 286 begins "8.1, 8.2(a), 8.2(b), (e), (f)"; line 343 "8.1, (a), (f)"; line 547 "8.2(a), 9.1, (42), …"; line 560 "8.2(a), 8.4(c), 8.4(d), (34), …"; line 360 ((46)) "8.1, 8.2(a), (41), …"; Layer 11 Dependencies "Layer 8 (8.2(a), 8.4, (46))" | repaired; every added id is an earlier section, no forward edge |
| pass a N03 (shorthand "its §2.3", "its §4.3") | line 606 "owned by ToeplitzOperators §2.3"; line 229 "beside EntireCurvesAndGeneralType §4.3" | repaired |
| pass b C02 (NoncommutativeGeometry N2 not named) | line 605: "NoncommutativeGeometry N2, in its proof that the cyclic pairings are invariant under smooth homotopies, conjugates a smooth path of idempotents … while the path of dilations in (36)(ii) is only continuous" | repaired. Witness: NoncommutativeGeometry README on main, N2, the paragraph on Fréchet algebras (e′ = [x, e], u′ = xu, "in every Banach algebra"); it is inside a proof and is no unit |
| pass b C03 (one goal theorem against "two theorems") | Summary, line 3: "…; and the variant in which the punctured cone is hyperbolic modulo the zero set of a homogeneous form not vanishing on the variety" | repaired; agrees with the base design's Summary |
| pass b N01 (uniqueness cited from the existence theorem) | (41) step 4, line 121, names `IsCompact.eqOn_zero_of_eqOn_of_tendsto_cocompact`; it is on the needs line (128) and in the Tau Ceti contract (624) | repaired. Witness: the declaration at the pin, `TauCeti/Analysis/Complex/SeparationOfSingularities.lean`, hypotheses K compact, V open, K ⊆ V, g holomorphic on V, h holomorphic off K with limit 0, g = h on V ∖ K; conclusion g = 0 on V and h = 0 off K. Step 4 uses it with K the closed disc of radius r′ < 1 and V = B(0, ρ), ρ > 1 |
| pass b N02 ((52), sum and max(A₄₆, 0)) | step 2 "Σ_j FS(X̂; b_j) ≤ A₄₆"; step 3 "≤ Σ_i FS(X̂; b_i) ≤ max(A₄₆, 0) on 𝕋 (the terms are ≥ 0)"; step 5 "2n·max(A₄₆, 0)·E"; the Check of 11.1 without its proviso | repaired; recomputed below |
| pass b N03 (needs line of (38) lacks §4.5(d)(i)) | line 401: "EntireCurvesAndGeneralType §§3.2(c)(iii), 4.5(d)(i), 4.5(d)(ii) and 4.5(d)(iv)"; Layer 9 Dependencies likewise | repaired |
| pass b N04 (no Lean statement for the BanachAlgebras unit) | not taken up, with the reason that the invertibility clause is a few lines from `Units.oneSub` | settled: it was offered as an option, and BanachAlgebras' Lean file on main states headline theorems only |

No repair changed a hypothesis or a conclusion, and `Suggested.lean` is unchanged since round 1.

## C01 — The entry for Part III under Downstream consumers lists (43)(i) and (43)(iv) but not (43)(iii), which the Part III design takes from this roadmap

A reader who uses the Downstream list to decide which clauses of (43) other parts depend on would conclude that (43)(iii) has no consumer. The design of EntireCurvesAndGeneralTypePartIII on the board (`packages/EntireCurvesAndGeneralTypePartIII/design/README.md`, the list "From TauCetiRoadmap.EntireCurvesAndGeneralTypePartII") takes from §8.3 the clauses "(i) constant supersolutions …; (iii) scaling, and supersolutions at a point from a negative value of ω_(δ,φ) on T_y; (iv) stability on compact sets", used in its (e), (55) and (56). The first bullet of Downstream consumers here (line 580) says Part III "is to use 8.2(a) and 8.2(b) with the notation of 8.1, and (43)(i) and (43)(iv)".

The smallest change: "…, and (43)(i), (43)(iii) and (43)(iv)". Nothing else depends on it; (43)(iii) is stated and routed here already.

## N01 — The paragraph on idempotents in Banach algebras does not name the Tau Ceti file that already treats the intertwiner of nearby idempotent operators

`TauCeti/Analysis/Normed/Operator/IdempotentRange.lean` at the pin has `TauCeti.isOpen_setOf_isUnit_intertwiner` and `TauCeti.continuousOn_inverse_intertwiner`: for a continuous family of bounded operators on a Banach space, the intertwiner with a base point is invertible on an open set. It is weaker than the unit added to BanachAlgebras (operators only, no norm criterion ‖(p − q)(2p − 1)‖ < 1, no statement along a path, no subalgebra), so nothing is duplicated; naming it in the boundary paragraph (line 605) would tell an implementer of BanachAlgebras §2.3 which file to generalise.

## Suggested.lean: declarations and context

27 declarations, namespace `TauCetiRoadmap.EntireCurvesAndGeneralTypePartII`, no `variable` carrying a hypothesis (only `{N n : ℕ}` in the `Cone` namespaces), no `include`, no instance arguments other than those written in each signature. Each definition and each of (38), (53) was set beside the source development's Lean text.

| declaration | section and context | README side | source side (AAC26 files Cone.lean, Regular.lean) | result |
|---|---|---|---|---|
| `Cone` (structure) | carriers; none | base §4.1: r equations, codimension c, N = n + 1 + c, c independent gradients and the local ideal condition | same six fields (number of equations, codimension, equations, dimension identity, homogeneity, smoothness) | agree |
| `Cone.pts`, `Cone.IsTangent`, `Cone.IsFrame` | `{N n}` | common zeros y ≠ 0; ∇G_j(y)·V = 0; n + 1 independent tangent vectors at y ∈ pts | same three bodies | agree |
| `fsLength` | `{N}` | (‖y‖²‖V‖² − ‖⟪y, V⟫‖²)/‖y‖⁴; FS(e_1; e_2) = 1 | same with the squared Euclidean norm | agree |
| `gramDet`, `hermForm`, `lev` | explicit binders | det of the Gram matrix (real part); Re Σ conj(V_i)H_ij V_j; real part of `TauCeti.leviForm f y v v` | same | agree |
| `Cone.IsCurvatureField` | `{N n}` | continuous on pts, positive semidefinite, K(y)y = 0, K(cy) = ‖c‖⁻²K(y), Levi form of log Gram along framed curves | same; the scaling law is written there as K(y) = ‖c‖²·K(cy), equivalent for c ≠ 0 | agree |
| `IsScaleInvariant` | `{N}` | smooth off 0, φ(cy) = φ(y) | same | agree |
| `omega`, `potential` | n explicit | (1 + δ)K − (n + 1 − δ)FS + Lev φ; (1 + δ)log Gram − (n + 1 − δ)log‖y‖² + φ; n is cast to ℝ before the subtraction | same | agree |
| `energy`, `greenIntegral` | explicit | ∫_𝔻 ‖X′‖²/‖X‖²; ∫_𝔻 (2/π)·log(1/‖z‖)·ω | same; the source writes −log‖z‖, equal to log(1/‖z‖) also at z = 0 (both 0) | agree |
| `exists_sq_mul_norm_deriv_sq_div_le` (33) | `L` explicit; 𝕍 in `Type u` inside the existential | c > 0 before 𝕍; L < 0 makes the hypothesis ∫ ≤ L impossible (integrand ≥ 0), so the statement holds for every real L | source: ℂ^N, constant depending on N and L; the README proves the stronger form (row (33) below) | true as typed; equal to README |
| `exists_sum_mul_eq_one` (35)(i) | `{m}` | m = 0: the hypothesis asks a nonzero value among no functions at each point of a nonempty disc, false; so no claim 0 = 1 | not in the source (which states (ii)) | true as typed |
| `exists_add_conj_eq_on_sphere` (40) | none | existence, and uniqueness up to (a + κ, b − conj κ) on the closed disc | existence at AAC26 lines 82–83 | true; uniqueness recomputed |
| `exists_conjTranspose_mul_self_eq_on_sphere` (41) | none | existence with det U ≠ 0 on the closed disc, uniqueness up to a constant unitary on the left; k = 0 trivial | existence at AAC26 lines 85–88 | true; uniqueness recomputed |
| `Cone.IsAdmissible` 7.6(c) | `{N n}` | holomorphic on 𝔻, values in pts, X(0) = c·x, finite energy | same | agree |
| `Cone.IsSupersolutionAt`, `Cone.IsSupersolution` 8.2(a) | `{N n}` | frame (y, V), Σ ω < n, e^(−φ(y))‖y‖^(2(n+1)) < Gram; n = 0: empty sum < 0 is false | same (the source writes (‖y‖²)^(n+1)) | agree |
| `Cone.HasDerivativeBound` 8.4(c) | `{N n}` | every disc in pts with X(0) = x has FS(x; X′(0)) ≤ D | same | agree |
| `Cone.EnvelopeCondition` 8.4(d) | `{N n}` | ∃ A, Φ_(δ,0)(x, B(0)) − A ≤ m(Φ_(δ,0)(X, B)) for X, B analytic near 𝔻̄, B a frame at X | same | agree |
| `functionalJ`, `Cone.IsMaximiser` 9.1 | explicit | FS − I − ε·E; admissible and maximal among admissible | same | agree |
| `Cone.exists_isMaximiser` (38) | `{N n}`; hK, hφ (scale-invariant), hx, hD, hA, hη explicit | δ real, φ scale-invariant, as the standing data of the README | AAC26 lines 74–76: the same hypotheses in the same order | agree; n = 0 computed: discs lie in a line ℂx, ω = 0, J_ε = −ε·E, the constant disc is a maximiser, ε = η, I = 0 ≤ D |
| `Cone.supersolution_bound` (53) | `{N n}`; hK, hδ, hφ (supersolution), hx, hD, hA explicit | δ ≥ 0 | AAC26 lines 145–146: the same | agree; n = 0: hφ and hx contradict each other, vacuous |

No declaration lost a binder: every hypothesis a statement needs is written in its own signature, as the table shows; no `set_option`, no `lemma`, no sorry'd data, no declaration that follows in one step from the library.

## Supplier citations

BanachAlgebras was read on main; EntireCurvesAndGeneralType (ECGT below) in its board design, `packages/EntireCurvesAndGeneralType/design/README.md`, whose §§3.1, 3.2 and 4.1–4.6 were read in full.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 (35) | BanachAlgebras §3.1 | yes (main) | yes | "characters are evaluations on the closed disk"; the coordinate has spectrum the closed unit disc |
| 7.4 (36) | BanachAlgebras §2.3 | this package's addition | yes | Layer 2 on main ends with 2.2; 2.3 is free and no sentence of that README reserves or cites a bare §2.3 |
| 7.6(b) | ECGT §§4.1, 4.3(b)(iii), 4.3(b)(iv) | design | yes | frames at and through y; T_(cy) = T_y; dim T_y = n + 1, frames span |
| 7.6(c) | ECGT §§4.1, 4.2(a), 4.5(d)(ii) | design | yes | FS ≤ ‖V‖²/‖y‖²; ‖ω‖ ≤ b·FS on pts for scale-invariant φ |
| 7.7 (34) | ECGT §§4.2(a), 4.5(d)(i), 4.5(d)(ii) | design | yes | Hermitian form H(y); the constant b |
| 7.8(d) | ECGT §§4.1, 4.3(b)(iv) | design | yes | c independent gradients; its route puts every gradient in their span |
| 7.8 (37) | ECGT §4.3(b)(iv) | design | yes | a frame through every point |
| 7.9 (42) | ECGT §§3.1(b)(iii), 4.3(b)(iii) | design | yes | ∫_𝔻 ∂g = π·m(conj(z)·g) for g of class C¹ near 𝔻̄ |
| 8.1 | ECGT §§4.2(a), 4.5(d)(ii) | design | yes | invariance of FS and ω under V ↦ cV + ay |
| 8.1(f) | ECGT §§4.3(b)(ii), 4.3(b)(iv) | design | yes | polynomial fields spanning T_y; constant dimension |
| 8.2(a) | ECGT §§4.1, 4.5 | design | yes | the formula for ω_(δ,φ) |
| 8.3 (43) | ECGT §§4.3(b)(i), 4.3(b)(iii), 4.4, 4.5(d)(i), 4.5(d)(ii) | design | yes | compact unit slice; K and H continuous on pts |
| 8.4(c) | ECGT §4.2(a) | design | yes | FS(cy; cV) = FS(y; V) |
| 8.4(d) | ECGT §§4.4, 4.5(d)(iv) | design | yes | K ≥ 0; Jensen identity for X, B analytic near 𝔻̄ |
| 8.6 (44) | ECGT §§4.3(b)(i), 4.3(b)(ii) | design | yes | fields homogeneous of one degree e |
| 8.7 (46) | ECGT §§3.1(b), 4.3(b)(i) | design | yes | (ii) and (iii) give ∫_𝔻 Lev u = (π/2)·m(∂_r u) |
| 9.1 | ECGT §§4.2(a), 4.5(d)(ii) | design | yes | invariances with c = g(z), a = g′(z) |
| 9.2 (38) | ECGT §§3.2(c)(iii), 4.5(d)(i), 4.5(d)(ii), 4.5(d)(iv) | design | yes | normal families in the "for all large k" form, used on Ω = 𝔻 coordinatewise |
| 10.1 | ECGT §4.1 | design | yes | pts and tangent vectors |
| 10.2 (48) | ECGT §§4.3(b)(iv), 4.6(e) | design | yes | the chart's hypotheses ‖y‖_∞ ≤ T̃, T̃‖y‖_∞ ≥ 1, ‖B_a‖_∞, ‖L_a‖_∞ ≤ T̃ hold with T̃ = N·T (N ≥ 1) |
| 10.3 (49) | ECGT §§3.1(b), 4.3(b)(ii), 4.5(d)(i), 4.5(d)(iii) | design | yes | Green formula (i); Levi form of Φ along framed curves |
| 10.5 (51) | ECGT §§3.1(b)(ii), 3.1(b)(iii), 4.2(a) | design | yes | both Cauchy–Pompeiu forms; Lev log‖·‖² = FS |
| 11.1 (52) | ECGT §§4.2(a), 4.4, 4.5(d)(iv) | design | yes | Gram ≤ ‖y‖^(2(n+1))(Σ FS/n)^n; Jensen at level 0 |
| Scope (boundaries) | StableHomotopyKTheory §4.29 | yes (main) | yes | conjugation by ff′ + (1 − f)(1 − f′) inside the route of its theorem, no separate unit |
| Scope (boundaries) | ToeplitzOperators §2.3 | yes (main, in OperatorTheory) | yes | "Finite block symbols" |
| Scope, Downstream | PositiveDefiniteSequencesAndToeplitzForms §4.1 | yes (main) | yes | scalar Fejér–Riesz; its scope excludes matrix coefficients |
| Scope (boundaries) | NoncommutativeGeometry N2 | yes (main) | n/a | named as a neighbour, nothing consumed |
| Downstream | EntireCurvesAndGeneralTypePartIII | board design | see C01 | planned consumer |

The addition to BanachAlgebras ("2.3 Similarity of nearby idempotents") was read as part of the work: it has the form of that layer's last unit (a `###` heading, a needs line, prose, Checks), is stated for every unital complex Banach algebra, carries no record line, no source and no gap, and follows from what its needs line cites (`TauCeti.intertwiner p q` is q·p + (1 − q)(1 − p) at the pin and `IsIdempotentElem.intertwiner_mul` is u·p = q·u; `Units.oneSub` gives the inverse of 1 − t for ‖t‖ < 1). Its three Checks were recomputed (table). The only library text on the same object is the operator case of N01.

Dependency check output:

    depcheck: 44 roadmaps, 150 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

## The adversarial pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| (33) and its constant | L = 0; X = (1, z); X = (1, Rz); 𝕍 not complete; k ↦ c | L = 0 forces E = 0, ℓ = 0, both sides 0; ℓ² ≤ 2πE/(k·log 2) ≤ 1/16, e^(−1/4) − 1/4 = 0.529 > 1/2, ratio² ≤ 4ℓ²/ρ² ≤ 4^(k+2)ℓ²; 4^(k+2)/k increases (ratio 4k/(k + 1) ≥ 2), least c = 2π·64/log 2; in a non-complete 𝕍 the map is analytic in the completion with derivative in 𝕍, so g(r) is continuous | true | none |
| (34), c_φ = 2b/π | ℂ², K = 0, δ = φ = 0, X = (1, z), r = 1/2 | both error terms bounded by (2/π)·log(1/r)·b·E on the two regions, sum (2b/π)·E·log(1/r); 2·log(8/5) = 0.940 ≤ 4(log 2)² = 1.922 | true | none |
| (35), (36), BanachAlgebras §2.3 | f = (z, 1 − z); f = 1 − z; p = e₁₁, q = [[1, z], [0, 0]]; p = e₁₁, q = 1 | g = (1, 1); fails at z = 1; (p − q)(2p − 1) = [[0, z], [0, 0]], u = [[1, −z], [0, 1]], qu = up = e₁₁; norm 1 and u = p singular | true | none |
| (40) | f = Re z; f = 1/(z − 1/2); a + conj(b) = 0 on 𝕋 | (z/2, z/2); b = 2w/(2 − w), conj(b(z)) = 2/(2z − 1); Re(a + b) = 0 and Im(a − b) = 0 give a = κ, b = −conj κ | true | none |
| (41) | k = 0, 1, 2; steps 5–7; uniqueness | ‖1 + z/2‖² with z + 1/2 excluded by its zero; U = [[1, 0], [z, 1]], U*U = [[1 + ‖z‖², z̄], [z, 1]], UU* = [[1, z̄], [z, 2]] on 𝕋; V*κHV has modes ≤ 0 and is Hermitian, so equals V(0)*; U*U = κ⁻¹(V*)⁻¹V(0)V⁻¹ = H; Q = ŨU⁻¹ unitary on 𝕋, ‖Q‖, ‖Q⁻¹‖ ≤ 1 inside, Σ‖Q_ij‖² = k constant | true | none |
| 7.6(b), (c) | X = (1, z) with its dual; X = (1, 1/(1 − z)) | L·F = 1, sup norms 1, ∫‖L′‖_∞² = π; density 1/(‖1 − z‖²(1 + ‖1 − z‖²)), not integrable at 1 | true | none |
| 7.8(d), (37) | conic, I = {3}, y = (1, 0, 0); μ(y) = 0; route identities | J·Q = μ(μJ − J_I·adj(J_I)·J) = 0; Q = diag(1, 1, 0); Q = 0 = m·V; PX = RX − (a·RX)X = 0, P² = P, L_j·B_k = ℓ_j·W·U·P(0)·V_k = δ_jk | true | none |
| (42) | N = 1; X = (1, 1 + z) | ‖X′ + h′X‖²/‖X‖² = ‖X′‖²/‖X‖² + 2Re(∂̄H·∂w) + ‖∂H‖², ∂w·∂̄H = ∂(u∂̄H) − ‖∂H‖²; g² + g⁻² = 3, ∫‖1/(g² + z)‖² = π·log(g⁴/(g⁴ − 1)) = 0.4955; E ≤ N³T³ | true | none |
| 8.1, 8.2(e) | y = 2e₁, V = e₂; W negative, definite, singular; n = 0, 1 | Gram 4 = 16·(1/4); M = diag(t, 1, …), diag(μ_j) with μ_j² = κ/λ_j and trace nκ < n, μ_1 large; n = 0 separates the two sides; n = 1 gives ω < e^φ·FS | true | none |
| (43) | ℂ², K = 0, δ = 3; γ = 1; η = 0.5, 0.557, 0.6 | ω_(3,0) = FS, b = 1, constants γ > 0; levels δ′ < 2 + e; for η = 1/2 every admissible ψ has a witness with FS ∈ (e^(−1/2), 2/3) = (0.607, 0.667); η + log(1 + η) = 0.9998, 1.070 | true; equal to the source's four clauses | none |
| 8.4 | constant disc; ℂ² with x + Rz·v; levels 2 and 0 | D ≥ 0; FS = R²‖v‖²/‖x‖²; ω_(2,0) = 0; I_(0,0) = −2·log(1 + R²) | true | none |
| (45) | c = 1; c = ‖y₁‖²/‖y‖², X = (1, t) | ∂∂̄f = ‖D′η‖²_h + η*hΘη, so ∂∂̄ log f ≥ η*hΘη/f; Lev log f = −1/(1 + ‖z‖²)² = −FS | true | none |
| (44), (46) | ℂ², φ = γ, c = e^(−γ); X = (1, z)/√2, b₁ = (0, s) | ‖ξ·b₁‖² = ‖ξ‖²·Gram(y, b₁) for ξ·y = 0, so ‖b₁^⊥‖² = e^(−γ); Gram = s²/2, FS = e^(−γ) on 𝕋, radial derivative of 2s²r²/(1 + r²)² at 1 is 0 | true on the instances; equal to the source's statements | none |
| 9.1, (38), (39) | X_R on ℂ²; steps 2–5; X = (1, log(1 − z)) | J_ε = R² + (2 − επ)·log(1 + R²); I ≥ −A − 2b; ε·E ≤ D + A₁ + 1; Σ ε_k·E(X_k) ≤ 2(D + A₁); E(X; r < ‖z‖ < 1) ≤ κ(1 − r), μ = 6cκ; finite energy, unbounded | true | none |
| 10.1 | X = (1, z), V = (1, 0); V = gX; Cauchy bound | identity derived in general (∂∂̄‖V^⊥‖² = ‖∂V^⊥‖² − ‖∂̄p‖²‖X‖², ‖∂w‖² + ∂∂̄w = ‖X′‖²/‖X‖²); (1 − s)/(1 + s)³ on both sides; ‖g′(t)‖ ≤ 8√N·T·‖t‖² ≤ 4ρ√N·T·‖t‖ | true | none |
| (48)–(51) | ℂ^(n+1); X = (1, 0), V = (0, z); X = (1, z)/√2, V = (1, 0) | ‖t‖ < 1/(N^(3/2)T²); −2·log(1 + s²) ≤ s²(−2 + η) for s² ≤ η, false at η = 0; π·log(1 + s²) ≤ s²·π; Q = π/2 = 0 + π/3 + π/6 ≤ π·log 2 | true | none |
| (52), (53) | step 4 averaged; step 5; step 7; loss terms | s²·FS(b_j(0)) ≤ s²(m(ω) + η′) + εs²(Q_j + η′) + θ; S ≤ n + ε(A₄₆(1 + E) + 2n·A₄₆⁺·E) + η; φ(x) ≥ n − S − I_(0,φ) ≥ −I − Aε(1 + E) − η; three thirds of η | true | none |
| Remark of 11.2 | λ > 2, f = rz | ∂∂̄ log h_P = h_P; maximum of λσ + 2·log(1 − σ) at 1 − σ = 2/λ; log(2/λ) ≥ −λ | consistent with (53) | none |

## Verified sound

- Declarations read: 27 of 27, each beside the source's Lean text; the six theorems are (33), (35)(i), (40), (41), (38), (53), and the four headline theorems of the Summary are among them. The module docstring says every headline is statable. Nothing is padding.
- Targets read: 38 (the 21 step statements, 10 lettered clauses, and the definitions of 7.1, 8.1, 9.1, 10.1 with their bullets).
- Locators verified: 32 of 32. The step numbers were recounted as fields of the structure in AH/AnalyticStepProofs/BirationalData.lean (fields 33 to 53), and each field's conclusion is the statement the README gives; the premises of fields 42, 43 and 53 there match the needs lines of (42), (43) and (53).
- Checks tested: 58 (55 of the README, 3 of the added unit); none false, vacuous or a restatement.
- Supplier citations checked: 28 rows above, covering every cross-roadmap item of every needs line.
- Library names: 71 backticked library declarations found at the pins; the statements of the 14 Tau Ceti declarations the routes of (36), (40), (41), 8.1 and the Conventions rely on were opened and say what the README says.
- Ownership by object: searched main and the listed open heads for the similarity of nearby idempotents, the disc-algebra Bezout identity, the Dirichlet class, and matrix factorisation on the circle. No second owner; the nearest texts are the three the boundary paragraphs name and the Tau Ceti file of N01. No declaration of `Suggested.lean` has the fully qualified name of a declaration in a roadmap that could be read.
- Policy: the pull request changes only the package folder; no pull-request numbers, process narrative, gap wording or machine paths in the README, the Lean file or the added unit; every target has a locator.

Source independence: 32 locators and 8 further passages (Conventions, routes of (33), (41), (38), (52), the Remarks of 8.2 and 11.2, two docstrings) compared with 1 source, none shared (the source is Lean code without prose); largest share AAC26, 32 of 32 locators; contents compared with AAC26 (the order of its steps): independent in Layers 7–9 (steps 33–37 and 40–42; then 43–46; then 38–39), and the order of Layers 10 and 11 is forced by the needs lines of (52) and (53).

Research link: Layers 7–11 are the analytic core of the Alpöge–Anonymous–Claude development (2026) that a projective variety whose punctured cone has no entire curve has function field of general type; (53) bounds strict supersolutions of a complex Monge–Ampère equation. Rests on the README's Summary and 8.2 Remark, and on AAC26.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for AAC26 project 04, which carries (33) for ℂ^N, (41) existence, (38), (53) and every central notion. Field: complex analysis and geometry. The normed-space form of (33) and the uniqueness clauses are proved in the README.

## Not verifiable

- EntireCurvesAndGeneralType is not on main, not an open pull request and not in the merge order; it was read as its board design, whose review asked for changes in its §1.2 and its Layer 3 Examples, neither cited here. Every cited section exists there and states what is used; whether the ids survive that roadmap's repair and packaging cannot be checked now.
- The routes of (44), (45), (46), (48) and (50) are outlines that leave named computations to the source development; the statements were compared with the source and tested on the README's instances, and the uniformity of T′ in (46) and the remainder bound of (50) were not re-derived.
- The proof files named at each statement were not reopened in this pass (the statements file, the definitions file, the step-43 file and the structure of steps were); round 1 opened them.
- No Lean was run in this pass.
- Ownership against open pull requests was checked through the search tool and the listed checkouts only.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` restates from AAC26's AH/HyperbolicCones/Cone.lean the structure `Cone` (names `Cone`, `pts`, `eqn`, `smooth`; the smoothness field line for line) and near-verbatim bodies of nine definitions; the source is Apache-2.0 and the README says so.
- Not tested: the base roadmap EntireCurvesAndGeneralType exists only as a board design whose review asked for changes; this package cites 15 of its sections and cannot be ported before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4c696cb6c1302ec11ec80f0b0bb8131f787ca69d", "job": "RT-EntireCurvesAndGeneralTypePartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
