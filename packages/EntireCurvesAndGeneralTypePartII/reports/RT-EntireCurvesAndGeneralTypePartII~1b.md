<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38622#issuecomment-7847260807 -->
Red team round 1 pass b (claude) of adc0730

Verdict: accepted

**Source independence:** 32 passages compared with 1 source (AAC26, Lean code without prose), none shared; largest share AAC26, 32 of 32 locators; contents compared with AAC26: independent (Layer 7 holds steps 33–37 and 40–42 in its own order, Layer 9 holds steps 38–39 after Layer 8's 43–46, step 47 is in the base roadmap).

**Research link:** Layers 7–11 are the analytic core of the Alpöge–Anonymous–Claude development (2026) proving that a projective variety whose punctured cone has no entire curve has function field of general type; (53) bounds strict supersolutions of a complex Monge–Ampère equation. Rests on the README's Summary and 8.2 Remark, and on AAC26.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for AAC26 project 04, which carries (33) for ℂ^N, (41) existence, (38), (53) and every central notion. Field: complex analysis and geometry. The normed-space form of (33) and the uniqueness clauses are proved in the README.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Three small corrections and four format notes, none blocking. Every target was recomputed (table below), every source locator was opened, and every supplier citation was resolved. The base roadmap EntireCurvesAndGeneralType is readable only as a board design, which is recorded under "Not verifiable" and for the human reviewers.

## C01 — The uniqueness clauses of (40) and (41) are credited to source steps that state existence only

A reader who opens the source at steps 40 and 41 to see how uniqueness is proved finds nothing, because those steps assert only the existence of the splitting and of the factor (AAC26 lines 82–83 and 85–88 of AH/HyperbolicCones/Regular.lean: no uniqueness clause). The source lines of 7.5 (lines 102 and 114 of the README) credit the whole statement, and `exists_add_conj_eq_on_sphere` and `exists_conjTranspose_mul_self_eq_on_sphere` state both halves. The uniqueness proofs written in the two routes are correct (recomputed: a + conj(b) = 0 on the circle gives a = κ, b = −conj(κ); Q = ŨU⁻¹ is unitary on the circle, hence constant).

The other statements that go beyond the source say so ((33), (35), (42), (52)). Do the same here: "step 40, which states existence; the uniqueness is this roadmap's", and likewise for step 41.

## C02 — The boundary paragraph on idempotents does not name NoncommutativeGeometry N2, which states conjugacy along a smooth path of idempotents in every Banach algebra

After this package, two roadmaps state that the ends of a path of idempotents in a Banach algebra are conjugate: BanachAlgebras §2.3 (the new unit, continuous paths, by intertwiners) and NoncommutativeGeometry N2 ("Cyclic pairings with K-theory", the paragraph on Fréchet algebras: a smooth path e_t is u_t·e_0·u_t⁻¹ with u′ = xu, x = [e′, e], "in every Banach algebra"). The paragraph "Idempotents in Banach algebras" under Scope and ownership (line 605) names only StableHomotopyKTheory §4.29, so a reader cannot tell that the second statement was seen.

The two are not duplicates: N2 needs a smooth path and gives no norm criterion, and it is a step inside a pairing argument, not a unit. One sentence in the boundary paragraph saying this would settle it.

## C03 — The Summary announces one goal theorem, and the later sections speak of "the family's two theorems"

The first sentence of the Summary (line 3) gives the family's goal as one theorem. "Downstream consumers" (lines 581–582) and "The later parts" (line 608) then refer to "the family's two theorems" with nothing in this README saying what the second is. The base roadmap's Summary names it: the variant in which the cone is hyperbolic modulo the zero set of a homogeneous form not vanishing on the variety.

Add that variant to the first sentence, or write "the family's theorems" below.

## N01 — The route of (41) cites uniqueness "in `IsCompact.exists_eqOn_add_tendsto_cocompact`"

Step 4 of the route of (41) (line 121) takes uniqueness from the existence theorem. At the pin the uniqueness is a separate declaration, `IsCompact.eqOn_zero_of_eqOn_of_tendsto_cocompact`, in the same file `TauCeti/Analysis/Complex/SeparationOfSingularities.lean`. Name it there and in the needs line and the Tau Ceti contract.

## N02 — Steps 2 and 5 of the route of (52) write A₄₆ where (46) and step 3 give a sum and max(A₄₆, 0)

Step 2 (line 540) writes "FS(X̂; b_j) ≤ A₄₆" for what (46) states as a bound on the sum over j. Step 5 (line 543) writes "2n·A₄₆·E" where step 3 gives 2·max(A₄₆, 0)·E for each j. The conclusion is unaffected: the sum of the nonnegative FS terms is at most A₄₆, so A₄₆ ≥ 0 as soon as n ≥ 1 and a datum exists. Write the two expressions as (46) and step 3 have them.

## N03 — The needs line of (38) omits EntireCurvesAndGeneralType §4.5(d)(i)

Step 3 of the route of (38) (line 397) lets the integrands ω_(δ,φ)(X_k; X_k′) converge pointwise. That uses the continuity in y of the Hermitian form of §4.5(d)(i), which the needs line (line 401) does not list. The needs lines of (34), (43) and (49) do list it.

## N04 — The unit added to BanachAlgebras comes without a Lean statement

BanachAlgebras' `Suggested.lean` states theorems of its Layer 2, and the package's unit for §2.3 has no declaration. The invertibility clause would be short to state on `TauCeti.intertwiner` (a complete normed ring, two idempotents, the bound ‖(p − q)(2p − 1)‖ < 1). It is also a few lines from `Units.oneSub`, so leaving it out is consistent with a file of headline theorems. This is an option, not a request.

## Supplier citations

Supplier sections were read as follows. BanachAlgebras, StableHomotopyKTheory, ToeplitzOperators (under OperatorTheory), PositiveDefiniteSequencesAndToeplitzForms and SingularHermitianMetricsAndL2Methods: on main. EntireCurvesAndGeneralType (written ECGT in the table): its board design only (see "Not verifiable").

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 (35) | BanachAlgebras §3.1 | yes (main) | yes | disc algebra: characters are evaluations on the closed disc; the coordinate has spectrum the closed disc |
| 7.4 (36) | BanachAlgebras §2.3 | the package's own addition | yes | reviewed below; the next free id after 2.2 in Layer 2 |
| 7.6(b) | ECGT §4.1 | design | yes | cones, pts, tangent vectors, frames at and through y |
| 7.6(b) | ECGT §4.3(b)(iii) | design | yes | c·y ∈ pts and T_(cy) = T_y |
| 7.6(b) | ECGT §4.3(b)(iv) | design | yes | dim T_y = n + 1, y ∈ T_y, frames span |
| 7.6(c) | ECGT §4.1 | design | yes | pts |
| 7.6(c) | ECGT §4.2(a) | design | yes | FS(y; V) ≤ \|V\|²/\|y\|² |
| 7.6(c) | ECGT §4.5(d)(ii) | design | yes | \|ω(y; V)\| ≤ b·FS(y; V) on pts, for scale-invariant φ |
| 7.7 (34) | ECGT §4.2(a) | design | yes | FS ≤ \|V\|²/\|y\|² |
| 7.7 (34) | ECGT §4.5(d)(i) | design | yes | ω(y; ·) is a Hermitian form, so ω(y; rV) = r²·ω(y; V) |
| 7.7 (34) | ECGT §4.5(d)(ii) | design | yes | the constant b |
| 7.8(d) | ECGT §4.1 | design | yes | c independent gradients at each point |
| 7.8(d) | ECGT §4.3(b)(iv) | design | yes | its route puts all gradients in the span of the c independent ones |
| 7.8 (37) | ECGT §4.3(b)(iv) | design | yes | a frame through X(0) |
| 7.9 (42) | ECGT §3.1(b)(iii) | design | yes | ∫_𝔻 ∂g dA = π·m(conj(z)·g) for g of class C¹ near 𝔻̄ |
| 7.9 (42) | ECGT §4.3(b)(iii) | design | yes | invariance of frames under rescaling X |
| 8.1 | ECGT §4.2(a) | design | yes | FS(cy; cV + ay) = FS(y; V) (a clause kept under the label (a)) |
| 8.1 | ECGT §4.5(d)(ii) | design | yes | ω(cy; cV + ay) = ω(y; V) |
| 8.1(f) | ECGT §4.3(b)(ii) | design | yes | polynomial fields spanning every T_y |
| 8.1(f) | ECGT §4.3(b)(iv) | design | yes | dim T_y = n + 1 |
| 8.2(a) | ECGT §4.1 | design | yes | frames through y |
| 8.2(a) | ECGT §4.5 | design | yes | the formula for ω_(δ,φ) |
| 8.2 (Checks, Remark) | ECGT §4.4 Checks, §4.5 Remark | design | yes | K((1,0,0))(e_2) = 4; the classical reading |
| 8.3 (43) | ECGT §4.3(b)(i) | design | yes | the unit slice is compact |
| 8.3 (43) | ECGT §4.3(b)(iii) | design | yes | T_(cy) = T_y |
| 8.3 (43) | ECGT §4.4 | design | yes | K continuous on pts |
| 8.3 (43) | ECGT §4.5(d)(i) | design | yes | H continuous on pts |
| 8.3 (43) | ECGT §4.5(d)(ii) | design | yes | b, and the invariance of ω |
| 8.4(c) | ECGT §4.2(a) | design | yes | FS(cy; cV) = FS(y; V) |
| 8.4(d) | ECGT §4.4 | design | yes | K positive semidefinite |
| 8.4(d) | ECGT §4.5(d)(iv) | design | yes | the Jensen identity, for X, B analytic near 𝔻̄ |
| 8.6 (44) | ECGT §4.3(b)(i) | design | yes | compact unit slice |
| 8.6 (44) | ECGT §4.3(b)(ii) | design | yes | the fields σ_i, homogeneous of one degree e |
| 8.7 (46) | ECGT §3.1(b) | design | yes | (ii) and (iii) give ∫_𝔻 Lev_z u dA = (π/2)·m(∂_r u) |
| 8.7 (46) | ECGT §4.3(b)(i) | design | yes | compact unit slice |
| 9.1 | ECGT §4.2(a) | design | yes | invariance of FS |
| 9.1 | ECGT §4.5(d)(ii) | design | yes | invariance of ω |
| 9.2 (38) | ECGT §3.2(c)(iii) | design | yes | normal families in the eventual form, used coordinatewise |
| 9.2 (38) | ECGT §4.5(d)(ii) | design | yes | \|φ\| ≤ b and \|ω\| ≤ b·FS |
| 9.2 (38) | ECGT §4.5(d)(iv) | design | yes | Jensen identity for φ and for 0 |
| 10.1 | ECGT §4.1 | design | yes | pts and tangent spaces |
| 10.2 (48) | ECGT §4.3(b)(iv) | design | yes | frames span T_y |
| 10.2 (48) | ECGT §4.6(e) | design | yes | uniform charts; the hypotheses ‖y‖_∞ ≤ T̃, T̃·‖y‖_∞ ≥ 1, ‖B_a‖_∞, ‖L_a‖_∞ ≤ T̃ hold with T̃ = N·T |
| 10.3 (49) | ECGT §3.1(b) | design | yes | (i), for v of class C² near 𝔻̄ |
| 10.3 (49) | ECGT §4.3(b)(ii) | design | yes | local frame fields |
| 10.3 (49) | ECGT §4.5(d)(i) | design | yes | continuity of H |
| 10.3 (49) | ECGT §4.5(d)(iii) | design | yes | Levi form of Φ along analytic framed curves |
| 10.5 (51) | ECGT §3.1(b)(ii), (iii) | design | yes | both Cauchy–Pompeiu forms |
| 10.5 (51) | ECGT §4.2(a) | design | yes | Lev(log\|·\|²; y; V) = FS(y; V) |
| 11.1 (52) | ECGT §4.2(a) | design | yes | Gram(y, V) ≤ \|y\|^(2(n+1))·(Σ FS/n)^n |
| 11.1 (52) | ECGT §4.4 | design | yes | K ≥ 0 |
| 11.1 (52) | ECGT §4.5(d)(iv) | design | yes | Jensen identity at level 0 |
| Scope (boundaries) | StableHomotopyKTheory §4.29 | yes (main) | yes | a path of idempotents inside the route of its theorem on C(Δⁿ, k), no separate unit |
| Scope (boundaries) | ToeplitzOperators §2.3 | yes (main, under OperatorTheory) | yes | finite block symbols and block Toeplitz operators |
| Scope, Downstream | PositiveDefiniteSequencesAndToeplitzForms §4.1 | yes (main) | yes | scalar Fejér–Riesz factorisation |
| Scope (boundaries) | SingularHermitianMetricsAndL2Methods | yes (main, in a family folder) | n/a | named as a boundary, nothing consumed |
| Downstream | EntireCurvesAndGeneralTypePartIII, PartIV | board target only; none | n/a | named as planned consumers, nothing consumed |

The supplier addition (BanachAlgebras §2.3, "Similarity of nearby idempotents") was reviewed as follows.

- **Form and placement.** It has the form of Layer 2's last unit, §2.2: a `###` heading, then a needs line, then prose and Checks.
- **Generality.** It is stated for any unital complex Banach algebra, not for matrix functions.
- **Derivation.** Its statement follows from what its needs line cites: `TauCeti.intertwiner`, `IsIdempotentElem.intertwiner_mul` and `Units.oneSub` all exist at the pins.
- **Not already stated.** The pinned Tau Ceti has only the self-intertwiner and the C*-version for star projections (`IsIdempotentElem.isUnit_intertwiner_self`; `TauCeti/Algebra/Star/Projection/Pair.lean`). No roadmap on main states the Banach version as a unit (C02 for the nearest text).
- **Its three Checks** were recomputed (table below).
- **Clean.** It carries no record line, no gap and no source citation.

Dependency check output: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: p = ⟪X, V⟫/\|X\|² | X = (1, 0), V = (i, 1) | ⟪X, V⟫ = i; reversed order −i | as stated | none |
| 7.1 classes | z^k; (z, z); Σ z^(2^j)/j²; r = 0; T < 0 | ∫\|kz^(k−1)\|² = πk; ∫‖f′‖_∞² = π (Euclidean 2π); π·Σ 2^j/j⁴ = ∞; f_0 constant, both sides 0; 𝒜_T empty | true | none |
| (33) | X = (1, z); (1, Rz); constant; L = 0; route constants | E = π·log 2, left side 1; R² against π·log(1 + R²); 0 ≤ 0; k = 1, ℓ = 0; ℓ² ≤ 2πE/(k·log 2) ≤ 1/16, e^(−1/4) − 1/4 = 0.529 > 1/2, 4ℓ²/ρ² ≤ 4^(k+2)·ℓ²; least c is 2π·64/log 2 at k = 1 | true; route complete in any normed space | none |
| (35)(i), (ii) | m = 0; f = (z, 1 − z); f = 1 − z; m = 1, z − λ | hypothesis false for m = 0 (every point is a common zero); g = (1, 1); fails at z = 1; invertible iff \|λ\| > 1 | true; Lean hypothesis excludes m = 0 | none |
| (36)(i), addition §2.3 | general p, q; p = e₁₁, q = [[1, z], [0, 0]]; p = e₁₁, q = 1 | up = qp = qu; u = 1 − (p − q)(2p − 1); (p − q)(2p − 1) = [[0, z], [0, 0]], u = [[1, −z], [0, 1]], qu = up = e₁₁; norm 1, u = p singular | true | none |
| (36)(ii) | P(z) = [[1, z], [0, 0]] | u = [[1, −z], [0, 1]], P·u = u·P(0) = e₁₁, W = [[1, z], [0, 1]], trace 1 | true | none |
| (40) | f = Re z; f = 1/(z − 1/2); uniqueness | a = b = z/2; a = 0, b = 2w/(2 − w), and conj(b(z)) = 2z̄/(2 − z̄) = 2/(2z − 1) on the circle; a + b = iα, a − b = β real, so a = κ, b = −conj(κ) | true, Lean equal to README | C01 |
| (41) | k = 0; k = 1, H = \|1 + z/2\|²; k = 2, U = [[1, 0], [z, 1]]; route steps 5–7 | det of empty matrix 1; z + 1/2 vanishes at −1/2; U*U = [[1 + \|z\|², z̄], [z, 1]], UU* = [[1, z̄], [z, 2]] on the circle; V*κHV = V(0)*, U*U = κ⁻¹(V⁻¹)*V(0)V⁻¹ = H | true | C01, N01 |
| 7.6(b) | X = (1, z), B₁ = (0, 1), L = ((1, 0), (−z, 1)) | L·F = identity; all sup norms 1; ∫‖X′‖_∞² = ∫‖L′‖_∞² = π; \|X\| ≥ 1/(2π) | true | none |
| 7.6(c) | x = 0; X = (1, 1/(1 − z)) | Adm(0) empty; density 1/(\|1 − z\|²(1 + \|1 − z\|²)), not integrable | true | none |
| (34) | ℂ², K = 0, δ = φ = 0, X = (1, z), r = 1/2, r → 1 | I(X_r) = −2·log(1 + r²); 2·log(8/5) = 0.940 ≤ 4(log 2)² = 1.922; 2(1 − r) against 2.77(1 − r) | true | none |
| 7.8(d) | conic, I = {3}, y = (1, 0, 0); μ(y) = 0; c = 0 | J·Q = μ(μJ − J_I·adj(J_I)·J) = 0; Q = diag(1, 1, 0); Q = 0; Q = 1 | true | none |
| (37) | ℂ², X = (1, z) | P = [[0, 0], [−z, 1]], P² = P, PX = 0, U = [[1, 0], [z, 1]], L₁ = (−z, 1) | true | none |
| (42) | N = 1; X = (1, 1 + z) | energy 0 = E − E; \|X\|² = 3 + 2·Re z = \|g + z/g\|² with g² + g⁻² = 3; π·log(g⁴/(g⁴ − 1)) = 0.4955; E ≤ N³T³ | true | none |
| 8.1 | y = 2e₁, V = e₂ | Gram = 4 = 16·(1/4) | true | none |
| 8.2(a), (e) | n = 0; ℂ², φ = γ; conic at (1, 0, 0); W negative, singular, definite | 0 < 0 false; supersolution iff δ < 2 + e^γ; ω = 2 + 5δ; M = diag(t, 1, …), diag(μ_j) with μ_j² = κ/λ_j, tr = nκ < n | true; (e) fails for n = 0 as its Check says | none |
| (43)(i)–(iv) | ℂ², δ = 3; γ = 1; η = 0.5, 0.557, 0.6 | b = 1, γ > 0; levels δ′ < 2 + e = 4.72; η + log(1 + η) = 0.905, 0.9998, 1.070 | true | none |
| 8.4(c), (d) | constant disc; ℂ², x + Rz·v; level 2 and level 0 | D ≥ 0; FS = R²\|v\|²/\|x\|² unbounded; ω_(2,0) = 0; I = −2·log(1 + R²) | true | none |
| (45) | c = 1; c = \|y₁\|²/\|y\|², X = (1, t), η = 1 | Lev log\|η\|² = FS ≥ 0; Lev log f = −1/(1 + \|z\|²)² = −FS(X; X′) | true, β ≥ 1 needed | none |
| (44) | ℂ², K = 0, δ = 0, φ = γ, c = e^(−γ) | ξ ⊥ y gives \|ξ·b₁\|² = \|ξ\|²·\|b₁^⊥\|²; \|b₁^⊥\|² = e^(−γ); ω = −2e^(−γ) ≤ 1; Gram = e^(−γ) | true on the instance; equal to the source's statement | none |
| (46) | ℂ², X = (1, z)/√2, b₁ = (0, s), s² = 2e^(−γ) | Gram = s²/2 at every z; FS = e^(−γ) on the circle; u = 2s²r²/(1 + r²)², u′(1) = 0 | true on the instance; equal to the source's statement | none |
| 9.1 | X_R = (1, Rz) on ℂ²; constant disc | J_ε = R² + (2 − επ)·log(1 + R²) → ∞; J_ε = 0 | true | none |
| (38) | step 3 bound; step 4 with ε_k = η·2^(−k−1); n any | ε·E ≤ D + A₁ + 1; M(ε_(k+1)) − M(ε_k) ≥ (ε_k/2)·E(X_k), Σ ε_k·E(X_k) ≤ 2(D + A₁), ε_k ≤ η/2 | true, Lean equal to README | N03 |
| (39) | constants; X = (1, log(1 − z)) | (1 − r²) ≤ 2(1 − r), log(1/r) ≤ 2(1 − r) for r ≥ 1/2; B(a, (1 − \|a\|)/2) ⊆ {\|z\| > (3\|a\| − 1)/2}; μ = 6cκ; energy finite, unbounded near 1 | true | none |
| 10.1 identity and gauge | X = (1, z), V = (1, 0), a = 0; V = gX, g = iz; N = 1 | left (1 − s)/(1 + s)³; right (1 − 4s + s² + 2s + 2s(1 − s))/(1 + s)⁴ = (1 − s²)/(1 + s)⁴; wrong order gives 4(Re z)²/(1 + \|z\|²); ∫\|(V/X)′ − a′\|² | true | none |
| 10.1 Cauchy bound | \|t\| < ρ/2 | \|g′(t)\| ≤ 8√N·T·\|t\|² ≤ 4ρ√N·T·\|t\| | true | none |
| (48) | ℂ^(n+1), Y_t = X + tV | no zero for \|t\| < 1/(N^(3/2)T²); V′(0) tangent because V(0) = 0 | true | none |
| (49) | X = (1, 0), V = (0, z), Y_t = (1, tz) | m_s I = −2·log(1 + s²) ≤ s²(−2 + η) iff roughly s² ≤ η; fails at η = 0; ∫_(\|t\|<s) (2/π)·log(s/\|t\|) dA = s² | true | none |
| (50) | same data, a = 0; coefficient of t·t̄ | π·log(1 + s²) ≤ s²·π; \|N₁\|² − 2·Re(p̄⟪X′, N₁⟫) + \|p\|²\|X′\|² + \|X′\|²(\|p\|² − \|V\|²/\|X\|²) = \|N₁ − pX′\|² − FS(X; V)·\|X′\|², which over \|X\|² is the integrand of Q | true | none |
| (51) | N = 1; X = (1, z)/√2, V = (1, 0) | Q = 0; Q = π/2 = 0 + π/3 + π/6; bound π·log 2 = 2.18 | true | none |
| (52) | sum of step 5; step 7 at S = n | ε(A₄₆(1 + E) + 2n·A₄₆⁺·E) ≤ (2n + 1)·A₄₆⁺·ε(1 + E); n·log(S/n) ≤ S − n | true | N02 |
| (53) | ℂ², K = 0, δ = 0; n = 0; loss terms | no point has a derivative bound; hypothesis false in Lean for n = 0 (empty sum < 0); η/3 + η/3·A/(A + 1) + η/3 ≤ η | true, Lean equal to README | none |
| Remark of 11.2 | λ > 2, f = rz | ∂∂̄ log h_P = h_P; maximum of λσ + 2·log(1 − σ) at 1 − σ = 2/λ; J₀ = λ − 2 + 2·log(2/λ) ≥ 0; log(2/λ) ≥ −λ | consistent with (53) | none |
| Summary headlines | each of the four against its section | (33): same quantifiers; (41): same; (38): same; (53): same; the supersolution sentence carries \|y\|^(2(n+1)) | agree | C03 |

## Verified sound

- **Declarations read: 27 of 27.** The six theorems state (33), (35)(i), (40), (41), (38) and (53) at the README's generality. The 21 definitions have real bodies and are the carriers these need. No `set_option`, no sorry'd data, no `lemma`, and no declaration that follows in one step from the library.
- **Headlines.** The four headline theorems of the Summary are all stated, and the module docstring says that every headline is statable.
- **Elaborated types.** I compared the elaborated types the worker supplied with the README statements. No binder is lost, and the casts of n in `omega`, `potential` and `IsSupersolutionAt` are the intended ones.
- **Targets read: 38.** These are the 21 step statements (33)–(46) and (48)–(53), the lettered clauses 7.1(a), 7.6(b), 7.6(c), 7.8(d), 8.1(f), 8.2(a), 8.2(b), 8.2(e), 8.4(c), 8.4(d), and the definitions of 8.1, 9.1 and 10.1 with their API bullets. All were recomputed as in the table.
- **Locators verified: all 32 source lines of the README.**
  - The 21 step statements against AH/HyperbolicCones/Regular.lean (and Brody.lean for step 43), with the step numbers read off the field order of AH/AnalyticStepProofs/BirationalData.lean.
  - The 19 named proof files: each ends in a theorem of the cited step.
  - The definitions against AH/HyperbolicCones/Cone.lean.
  - The projector family against AH/HyperbolicCones/Matrix.lean.
- **Checks tested: 58** (55 of the README, 3 of the added unit). All hold, and none is vacuous or a restatement.
- **Supplier citations checked: 56 rows** (table above).
- **Library names: 62** at the pins. Two differ from the description given (N01); the rest are as described.
- **Ownership by object.** I searched main and the open heads for nearby idempotents, the disc-algebra Bezout identity, matrix factorisation on the circle, and the Dirichlet class. I found no second owner (C02 for the nearest text). No declaration of `Suggested.lean` carries a fully qualified name of another roadmap's file.
- **Policy.** The pull request changes only the package folder and its reports. The README has no pull-request numbers and no process narrative, and every target has a locator.

Source independence: 32 passages compared with 1 source (AAC26, Lean code without prose), none shared; largest share AAC26, 32 of 32 locators; contents compared with AAC26: independent (Layer 7 holds steps 33–37 and 40–42 in its own order, Layer 9 holds steps 38–39 after Layer 8's 43–46, step 47 is in the base roadmap).

Research link: Layers 7–11 are the analytic core of the Alpöge–Anonymous–Claude development (2026) proving that a projective variety whose punctured cone has no entire curve has function field of general type; (53) bounds strict supersolutions of a complex Monge–Ampère equation. Rests on the README's Summary and 8.2 Remark, and on AAC26.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for AAC26 project 04, which carries (33) for ℂ^N, (41) existence, (38), (53) and every central notion. Field: complex analysis and geometry. The normed-space form of (33) and the uniqueness clauses are proved in the README.

## Not verifiable

- **EntireCurvesAndGeneralType.** It is not on main, not an open pull request and not in the merge order. I read it as its board design; the design's review asked for changes, in its §1.2 and its Layer 3 Examples, neither of which is cited here. Every cited section exists there and states what is used. Whether the ids survive that roadmap's repair and packaging cannot be checked now.
- **Outlined routes.** The routes of (44), (45), (46), (48) and (50) are outlines that leave named computations to the source development. I checked the statements against the source and on the README's instances. I did not re-derive the uniformity of T′ in (46) or the remainder bound of (50).
- **Elaboration.** No Lean was run in this pass. The elaborated types are the worker's.
- **Open pull requests.** Ownership against them was checked through the search tool and the sibling checkouts only.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` shares three lines with AAC26's AH/HyperbolicCones/Cone.lean and Regular.lean (the header of `structure Cone`, its ideal-membership line, one hypothesis line) and the names `Cone`, `pts`, `eqn`, `smooth`; the source is Apache-2.0.
- Not tested: the base roadmap EntireCurvesAndGeneralType exists only as a board design whose review asked for changes; this package cites 15 of its sections and cannot be ported before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "adc0730250e56ee64f62273a4f92634f332d41db", "job": "RT-EntireCurvesAndGeneralTypePartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
