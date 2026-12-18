# DESIGN-EntireCurvesAndGeneralTypePartII: design report

Design of EntireCurvesAndGeneralTypePartII: 5 layers (Layers 7–11, the family's §§7–11), 26 README targets (33 plan targets), 59 tests, 2 gaps (one supplier addition to BanachAlgebras, one clause of its own).

## What the design covers

The roadmap is the second part of the four-part family whose base, EntireCurvesAndGeneralType (Part I, §§1–6), is a design on the board. It works on Part I's smooth cones with curvature fields and proves the supersolution bound (53): for δ ≥ 0, a supersolution φ at level δ and a point x with a derivative bound D and the envelope condition at level δ, φ(x) ≥ −D. Every statement of the triaged target is planned; no statement is left to another roadmap.

Layers, in build order:

- **Layer 7, holomorphic discs and their energy.** 7.1 the classes 𝒟 and 𝒜_T; 7.2 (33); 7.3 (35)(i)–(ii); 7.4 (36)(ii), with (36)(i) the planned BanachAlgebras §2.3; 7.5 (40) and (41); 7.6 (b) T-bounded data and (c) admissible discs; 7.7 (34); 7.8 (d) the projector family of a cone (new label) and (37); 7.9 (42).
- **Layer 8, supersolutions and conditions at a point.** 8.1 the quotient 𝒯_y, det_FS and (f) continuity of the tangent projection (new label); 8.2 (a), (b), (e); 8.3 (43)(i)–(iv); 8.4 (c), (d); 8.5 (45); 8.6 (44); 8.7 (46).
- **Layer 9, extremal discs.** 9.1 J_ε, M(ε), maximisers; 9.2 (38); 9.3 (39).
- **Layer 10, second variation.** 10.1 deformations and Q (with the pointwise identity behind (51) as API); 10.2 (48); 10.3 (49); 10.4 (50); 10.5 (51).
- **Layer 11, the supersolution bound.** 11.1 (52); 11.2 (53).

Label map for the consumers (README keeps every label in bold; the table is here only):

| Label | Design section | Label | Design section |
| --- | --- | --- | --- |
| §7(a) | 7.1 | §8(a), (b), (e) | 8.2 |
| (33) | 7.2 | (43)(i)–(iv) | 8.3 |
| (35) | 7.3 | §8(c), (d) | 8.4 |
| (36) | 7.4 | (45) | 8.5 |
| (40), (41) | 7.5 | (44) | 8.6 |
| §7(b), (c) | 7.6 | (46) | 8.7 |
| (34) | 7.7 | §9 definitions | 9.1 |
| §7(d) (new), (37) | 7.8 | (38), (39) | 9.2, 9.3 |
| (42) | 7.9 | §10 definitions | 10.1 |
| §8 notation, §8(f) (new) | 8.1 | (48)–(51) | 10.2–10.5 |
| | | (52), (53) | 11.1, 11.2 |

### Decisions

- **Numbering.** Part I fixes "Layer k = §k of the family"; this design numbers its layers 7–11 so that the consumers' citations (§8(a), (43)(i), (53)) resolve directly. The step labels (33)–(53) are unique in the family and stay as bold aliases. The organisation is by mathematics: (41), a statement about matrix functions on the circle, moves from §8 to 7.5 next to (40), which it uses; (45), a statement about Hermitian lengths on ℂ^N ∖ {0}, opens the part of Layer 8 that builds boundary frames.
- **Base.** EntireCurvesAndGeneralType is cited by section as the base (Part I's §§3.1(b), 3.2(c)(iii), 4.1–4.6(e)). It is a board design, not on main and not in the merge order; the dependency check ignores names outside the order, so no edge is drawn now. Part I must enter the merge order before this roadmap (the intake places a design after its suppliers; this design's only roadmap supplier outside Part I is BanachAlgebras, on main). I used the text of Part I's latest design (the repaired design of FIX-DESIGN-EntireCurvesAndGeneralType~2, whose headings and labels are those of the submitted design); every cited clause was read there.
- **(36)(i) goes to BanachAlgebras.** The triage cited the conjugation lemma for nearby idempotents in the route of StableHomotopyKTheory §4.29. That section states only `continuousFunctions_projective_free` over C(Δⁿ, k) and uses the lemma inside its route, so it is no contract. The lemma is general Banach-algebra theory, and BanachAlgebras (on main) develops idempotents in its Layer 2 (Riesz idempotents, their continuity under perturbation, lifting modulo the radical) without it. It is planned as a supplier addition, BanachAlgebras §2.3 at the end of Layer 2, with its route and two Checks in the README's supplier contracts and the gap `similar-nearby-idempotents` in plan.json.
- **8.1(f) is a clause of its own.** The continuity of the orthogonal projection onto T_y is used by (43)(ii), (iv) and (44). Part I uses it only inside the route of its §4.4(c). It belongs with Part I §4.3, which cannot receive an addition (not on main), so it is stated here and recorded as the own-section gap `tangent-projection-continuity`.
- **Generality.** (33) is stated for every complex normed space with c(L) depending only on L (the development: ℂ^N, constant depending on N and L); the route uses Hahn–Banach functionals and needs no completeness. (35) has the disc-algebra form (i). (40) adds uniqueness up to constants; (41) adds uniqueness up to a constant unitary factor. (42) states the energy identity, of which the development states the inequality.
- **Status changes relative to the triaged target** (Part I's statuses as in its design):
  - (41) for k ≥ 2: T3 → T2. Route: complexify on an annulus, contract 1 − κG on a circle of radius ρ > 1, invert the block Toeplitz operator (Tau Ceti `TauCeti.blockToeplitz`, `TauCeti.norm_blockToeplitz_le`), read off V with κGV = 1 + Y, Y holomorphic outside, use Fourier modes to get V*κHV = V(0), and positivity of the Toeplitz operator of κH for invertibility inside (the Wiener–Hopf method; the development's SphereMatrix.lean follows the same contraction and Cauchy-integral pattern).
  - (48): T3 → T2. Y_t(z) = Ξ(X(z), L(z), t·L(z)V(z)) with Part I's uniform charts; the first-order term, the two conditions at z = 0 and the uniform bounds (Cauchy estimates on a compact set of admissible data) are derived; the bookkeeping of the Cauchy estimates is left to the development.
  - (49): T2 → T1. A frame-free route: on a local potential u(t, z) = Φ(Y_t(z), F(Y_t(z))), the Levi form in (t, z) is ω(Y; α∂_tY + β∂_zY) by Part I §4.5(d)(iii) on complex lines; mixed partials commute, so Lev_t I(Y_t) = m_z ω(Y_t; ∂_tY_t) (Green formula in z, with ∂_tY_t(0) = 0), and the Green formula in t plus uniform continuity of ω on a compact set of pts gives the bound. This avoids the frames along Y_t that the development builds from the uniform charts.
  - (43)(ii) and (iv): written in full, T1 (openness plus compactness, frames moved by 8.1(f)).
  - (50) stays T2, but the outline now contains the full second-order coefficient computation and the remainder structure (the development's).
  - (44), (45), (46) stay T2; (46)'s uniform T′ and A₄₆ remain the development's.
- **Checks replaced.** The triage's elliptic-curve Check (flat metrics as supersolutions) rests on the classical reading, a Remark of Part I, not a theorem; it is replaced by computations on the cone ℂ² with K = 0, where every constant is a supersolution at level 0 (so φ_min,0 = −∞), no point has a derivative bound, the envelope condition holds at level 2 and fails at level 0, and J_ε is unbounded. The n = 1 local model of §11 is kept as a Remark.

## Adversarial pass

Values computed by hand; s = abs(z)² where it occurs. "Pass" means the statement and its Checks agree on the instance.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: order of ⟪·,·⟫ in p | X = (1, 0), V = (i, 1) | ⟪X, V⟫ = i, ⟪V, X⟫ = −i | witness added | Conventions witness; 10.1 Check separates the orders |
| Conventions: norm of bounds | f = (z, z) | sup-norm energy π, Euclidean 2π | pass | Check in 7.1 |
| 7.1 classes | z^k; lacunary Σ z^(2^j)/j² | energy πk; π·Σ 2^j/j⁴ = ∞ | pass | non-example Check (𝒟 ≠ disc algebra) |
| (33) | X = (1, z); X_R = (1, Rz); constant X | E = π log 2, LHS 1; E = π log(1+R²), LHS R², ratio unbounded; 0 = 0 | pass; constant must depend on L | Checks; k for L = π log 2 is 316 |
| (33) route constants | ℓ ≤ 1/4 | e^(−1/4) − 1/4 = 0.5288 > 1/2; 1/ρ² ≤ 4^(k+1) | pass | none |
| (35)(i), (ii) | (z, 1 − z); (1 − z) | g = (1, 1); zero at 1 on the circle blocks every continuous g | pass; boundary needed | non-example Check |
| (35) m = 1 | z − λ | invertible iff abs(λ) > 1 | agrees with BanachAlgebras §3.1 spectrum | Check |
| BanachAlgebras §2.3 (a) | p, q idempotents | qu = qp = up; u = 1 − p − q + 2qp = 1 − (p − q)(2p − 1) | pass | Check |
| §2.3 sharpness | p = diag(1, 0), q = 1 | (p − q)(2p − 1) = diag(0, 1), norm 1; u = p singular; traces 1 ≠ 2 | strict inequality needed | Check (replaced a wrong draft Check: diag(1,0) and diag(0,1) are similar) |
| (36)(ii) | P = [[1, z], [0, 0]] | u = [[1, −z], [0, 1]], Pu = uP(0) = [[1, 0], [0, 0]], W = [[1, z], [0, 1]] | pass | Check |
| (36) rank | same | trace 1 at every z | pass | Check |
| (40) | Re z; 1/(z − 1/2) | a = b = z/2; a = 0, b(w) = 2w/(2 − w), conj(b) = 2/(2z − 1) on the circle | pass; a alone impossible (pole) | Checks; uniqueness clause added |
| (40) uniqueness | (z/2 + 1, z/2 − 1) | also splits Re z | pass | Check |
| (41) k = 1 | H = abs(1 + z/2)² | U = 1 + z/2; z + 1/2 same modulus, zero at −1/2 | invertibility excludes wrong factor | Check |
| (41) k = 2 | H = [[1 + s, z̄], [z, 1]] | U = [[1, 0], [z, 1]], U*U = H, det 1; UU* = [[1, z̄], [z, 2]] on the circle | order U*U fixed | Check (H defined real-analytically on ℂ) |
| (41) route step 2 | eigenvalues in [λ, Λ] | norm of 1 − κH at most (Λ − λ)/(Λ + λ) with κ = 2/(λ + Λ) | pass | none |
| (41) route step 5 | modes of V*(1 + Y) | zero mode V(0)*, others vanish by hermiticity | pass | none |
| 7.6(b) | (1, z), (0, 1), L = ((1, 0), (−z, 1)) | pairings 1, 0, 0, 1; sup 1, energies π; lower bound 1/(2π) vs actual 1 | pass | Check |
| 7.6(c) | (1, 1/(1 − z)) | density 1/(ρ²(1 + ρ²)) with ρ = abs(1 − z), not integrable | non-example | Check |
| (34) | ℂ², K = 0, δ = φ = 0, X = (1, z), r = 1/2 | I(X) = −2 log 2, I(X_r) = −2 log(1 + r²); LHS 2 log 1.6 = 0.940; RHS 4 (log 2)² = 1.922; r → 1: 2(1 − r) vs 2.77(1 − r) | pass | Checks |
| §7(d) | conic cone, I = {3}, y = (1, 0, 0) | J = (0, 0, 1), Q = diag(1, 1, 0) = projection onto {V_3 = 0}; c = 0 gives Q = 1 | pass | Checks |
| §7(d) route | J Q | J Q = μ(μJ − J_I adj(J_I) J) = 0; Q = μ² on ker J | pass | m_i = μ² (not μ) |
| (37) | ℂ², X = (1, z) | P = [[0, 0], [−z, 1]] idempotent, PX = 0; U = [[1, 0], [z, 1]], PU = UP(0) = [[0, 0], [0, 1]]; B_1 = (0, 1), L_1 = (−z, 1) | pass | Check |
| (42) | N = 1; X = (1, 1 + z) | energy E(X) lost entirely; 3 + 2 Re z = abs(g + z/g)² with g golden ratio, loss π log(g⁴/(g⁴ − 1)) = 0.495 | pass | Checks |
| (42) identity | cross term | conj(∂H)∂w = ∂(u∂̄H) − abs(∂H)², u = 0 on the circle | pass | identity stated |
| 8.1 Gram identity | ℂ², y = 2e_1, V = e_2 | Gram 4 = 16 · 1/4 | pass | Check; subscripts of the splitting formula corrected |
| 8.1(f) | conic cone at (1, 0, 0); ℂ^(n+1) | diag(1, 1, 0); identity | pass | Check |
| §8(a) | n = 0 | condition 0 < 0 | no supersolution | API bullet |
| §8(e) | n = 0 | left false, right true where φ > 0 | equivalence needs n ≥ 1 | negative Check |
| §8(e) | ℂ², K = 0, φ = γ | ω = −(2 − δ)FS; supersolution iff δ < 2 + e^γ; δ = 0 all γ; δ = 3 iff γ > 0 | pass | Check |
| §8(e) | conic cone, y = (1, 0, 0), e_2 | ω_(δ,0) = 4(1 + δ) − (2 − δ) = 2 + 5δ; at δ = 0 equals 2 (Part I's Check) | pass | Check |
| (43)(i) | ℂ², δ = 3, b = 1 | gives γ > 0, exactly the constant supersolutions | sharp | Check |
| (43)(ii) | ℂ², δ = 3, γ = 1 | supersolution exactly for δ′ < 2 + e = 4.72 | open, ε not arbitrary | Check |
| (43)(iv) | S empty | U empty, any η | degenerate pass | Check |
| §8(b) | ℂ², δ = 0 | φ_min,0 = −∞ | unbounded below | Check |
| §8(c) | ℂ², x + Rzv, v orthogonal to x | FS = R² abs(v)²/abs(x)² unbounded | no derivative bound | Check |
| §8(d) | ℂ², K = 0 | level 2: ω = 0, A = 0; level 0: I = −2 log(1 + R²) | holds at 2, fails at 0; monotone in δ | Check; monotonicity API added |
| (45) | c = 1; c = abs(y_1)²/abs(y)², X = (1, t), η = 1 | β = 0; Lev log f = −1/(1 + abs(z)²)² = −FS | β ≥ 1 needed | Checks |
| (45) route | Chern identity | ∂̄∂f = abs(D′η)²_h + η*hΘη, Θ = ∂̄(h⁻¹∂h) | pass (sign checked) | route |
| (44) | ℂ², K = 0, δ = 0, φ = γ | c = e^(−γ)·1: ω = −2e^(−γ) ≤ 1, Gram = e^(−γ) | pass | Check |
| (46) | ℂ², X = (1, z)/√2, b_1 = (0, s), s² = 2e^(−γ) | Gram = s²/2 = e^(−γ); FS = e^(−γ) on the circle; Levi integral (π/2)·u′(1) = 0 | pass | Example |
| 9.1 | ℂ², X_R = (1, Rz) | J_ε = R² + (2 − επ) log(1 + R²) → ∞ | M(ε) = ∞ | Check |
| (38) | step 4 arithmetic | ε_k − ε_(k+1) = ε_k/2; Σ ε_k E(X_k) ≤ 2(D + A₁) | pass | Check (replaced a vacuous draft Check) |
| (39) | (1, log(1 − z)) | density at most 1/(ρ²(1 + log²ρ)), integrable; unbounded near 1 | maximiser property needed | Check |
| 10.1 identity | X = (1, z), V = (1, 0), a = 0 | both sides (1 − s)/(1 + s)³; parts (1 − 4s + s²)/(1 + s)⁴, s/(1 + s)⁴ twice, 2s(1 − s)/(1 + s)⁴ | pass | Check |
| 10.1 identity, general | V = pX + V^⊥ | ∂∂̄abs(V^⊥)² = abs(∂V^⊥)² − abs(∂̄p)²abs(X)²; abs(∂w)² + ∂∂̄w = abs(X′)²/abs(X)² | identity proved | route in API |
| 10.1 gauge | V + gX | p ↦ p + g, integrand with a ↦ a − g unchanged | pass | API |
| 10.1 order | V = izX, a = iz | correct order 0; reversed 4(Re z)²/(1 + abs(z)²) | order matters | Check (replaced a muddled draft) |
| (48) | ℂ^(n+1) | Y_t = X + tV, W = R_t = 0 for abs(t) < 1/(N^(3/2) T²) | pass | Check; ρ = ρ_Ξ/(N T²) |
| (49) | X = (1, 0), V = (0, z), Y_t = (1, tz) | m_s I = −2 log(1 + s²), m(ω(X; V)) = −2; holds for s² ≤ η, fails for η = 0 | pass; η needed | Check |
| (50) | same, a = 0 | m_s E = π log(1 + s²), Q = π | pass | Check |
| (50) coefficient | t t̄ term | abs(N₁ − pX′)² − FS·abs(X′)² over abs(X)² with FS = abs(V)²/abs(X)² − abs(p)² | pass | route |
| (51) | N = 1; X = (1, z)/√2, V = (1, 0), A = 1/2 | Q = 0; Q = π/2 = 0 + π/3 + π/6 ≤ π log 2 = 2.18 | pass, identity split checked | Checks |
| (52) | constant A; S = n | ε(A₄₆(1 + E) + 2nA₄₆E) ≤ (2n + 1)A₄₆ε(1 + E); log u ≤ u − 1 equality | pass | Checks |
| (52) route step 4 | centre term | FS(X̂(0); X̂′(0) + t b(0)) averages to FS + s² FS(X̂(0); b(0)) | pass | none |
| (53) | ℂ², δ = 0 | constants unbounded below vs no derivative bound | consistent | Check |
| (53) local model | n = 1, f = rz, 1 − r² = 2/λ | I = 2 log(λ/2) ≤ λ = D; J_0 = λ − 2 + 2 log(2/λ) ≥ 0; φ(0) = log(2/λ) ≥ −λ | pass | Remark |

Context checks: every statement that needs n ≥ 1 says so ((e), (43)); (34), (38), (39), (49), (52) carry the standing (C, K, δ, φ); (52), (53) carry δ ≥ 0, used once (ω_δ − ω_0 = δ(K + FS) ≥ 0). Quantifier order is stated in (46), (49), (50), (52) (A₄₆ before T, T′ after T, s₀ after (ρ, T, η)), as the triage required.

## Notions moved down from later roadmaps

None. No later roadmap in the merge order owns any notion used here.

## Proposed Part IIs and follow-ups

- StableHomotopyKTheory §4.29 could cite the planned BanachAlgebras §2.3 in its route instead of proving the conjugation lemma inline (a revision of that roadmap, not planned here).
- ToeplitzOperators (on main, nested under OperatorTheory) owns block Toeplitz operators with matrix symbols; a revision could own the canonical Wiener–Hopf factorisation of continuous positive definite matrix symbols, of which (41) is the real-analytic case with a factor invertible on the closed disc. Until then (41) is owned here.

## Gaps

- `similar-nearby-idempotents`: supplier BanachAlgebras, Layer 2: Holomorphic functional calculus (a new §2.3 at its end). Statement, route and Checks are in the README's supplier contracts.
- `tangent-projection-continuity`: supplier EntireCurvesAndGeneralTypePartII, 8.1(f), a clause of its own that belongs with EntireCurvesAndGeneralType §4.3.

## Ownership searches

`roadmaps grep` (case-insensitive, README only) over main and all 420 open roadmap pull requests at their heads, by object:

| Object | Pattern | Result |
| --- | --- | --- |
| Dirichlet class of the disc | `Dirichlet space`, `finite Dirichlet integral`, `Dirichlet integral … disc` | only Dirichlet forms / Dirichlet spaces in the potential-theory sense (ApproximationSpaces, KernelsAndSpectralMethods, LogConcaveFunctionalInequalities, RieszPotentialTheory); no owner |
| disc algebra | `disc algebra`, `disk algebra` | BanachAlgebras §3.1 (main): characters are evaluations; cited |
| idempotent similarity | `idempotents? … (similar or conjugat)` | StableHomotopyKTheory §4.29 (inside a route), CategoricalOperatorAlgebras (C*-categories, different), algebraic uses; planned in BanachAlgebras §2.3 |
| matrix factorisation | `spectral factori`, `Wiener.Masani`, `matrix … Fejér` | EndoscopicTransfer (finite spectral factorisation of characters, unrelated), SplinesAndMultiresolution (scalar Riesz lemma); no owner of (41) |
| Hardy space / Toeplitz | `Hardy space`, `Toeplitz operator`, `Riesz projection`, `Wiener.Hopf` | ToeplitzOperators (main) and Tau Ceti `Analysis/Fourier/Hardy/` own block Toeplitz operators; used in (41)'s route |
| supersolutions, extremal discs | `supersolution at`, `supersolutions? on a cone`, `extremal disc` | FlatLevelSetsInPhaseTransitions, BooleanAlgebrasAndStoneDuality (unrelated) |
| Chern curvature inequality | `Chern curvature` | conventions in ComplexKahlerGeometry, ComplexComparisonPartII, BallQuotients, AbelianSchemes, RealAnalyticGeometry; no owner of (45) |
| analytic discs | `analytic disc`, `holomorphic disc` | automorphic and Floer-theory uses; none on cones |
| Kobayashi, Brody | `Kobayashi`, `Brody` | author names and the Schwarz–Pick lemma in BallQuotients; none on discs in cones |
| Bezout, corona | `Bezout identity`, `corona` | C*-algebra coronas, resultants; no disc-algebra corona |

`roadmaps overlaps BanachAlgebras`: one open pull request changes it (a meta pull request marking core roadmaps); no id this design cites is dropped; no revision defines an id cited here. `roadmaps overlaps` cannot be run on EntireCurvesAndGeneralType or this roadmap (neither is on main or in an open pull request). Ownership against open pull requests was checked through the `roadmaps grep` searches above over all open heads.

## Sources

- AAC26 only, the key of the manifest (the same work and key as in EntireCurvesAndGeneralType). The statements of steps 33–53 were re-read in the cached extraction of HyperbolicCones/Regular.lean (AAC26 lines 53–146) and the definitions in HyperbolicCones/Cone.lean (lines 44–131) and HolomorphicPeakFunctions/Space.lean (lines 14–24); the step numbering was checked in AnalyticStepProofs/BirationalData.lean (step k at extraction line 12 + k: step 33 line 45 through step 53 line 65, each matching the Condition its proof file proves). The proof files of steps 33–53 were matched to their theorems (for example LogLogPos.lean proves the step-33 condition, SphereMatrix.lean step 41, MaxMulPos.lean step 50). PtsCondition.lean lines 24–100 were read for the route of (43): the development moves witnessing frames with Part I's local charts, where this design uses the projection of 8.1(f).
- SphereContinuousOn.lean (step 40) and IsClosedSpace.lean (step 39) exist at the commit but are refused by the service as not a document (known quirk); their statements are read in Regular.lean, and both have routes of their own here.
- The manifest's `locator`, `version_note` and `cited_for` (now the 26 README sections) were rewritten; the fetch fields are unchanged. No text was requested; `needs-references.toml` was not created. No classical reference was added for (41) or (45): their routes are written in full here, and the Wiener–Hopf argument of (41) uses only Tau Ceti's block Toeplitz operators.

## Checks run

- Dependency check:

      candidate: EntireCurvesAndGeneralTypePartII is not in the merge order yet; checked as if placed after ArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
      depcheck: 42 roadmaps, 136 edges, 0 problem(s)

  No UPWARD or CYCLE line. EntireCurvesAndGeneralType, the base, is not in the merge order, so the check draws no edge to it; it must be inserted before this roadmap.
- `roadmaps resolve` on the README: the only lead is "EntireCurvesAndGeneralType §§4.1: no roadmap EntireCurvesAndGeneralType on main or in an open pull request" (the base is a board design); no Lean name is found nowhere. BanachAlgebras §2.3 does not exist on main by design: it is the planned addition.
- Every backticked library name was checked at the pins by declaration (Mathlib 9a422c5b, Tau Ceti f98bd9c3); one wrong name (an interval-integral substitution lemma) was replaced by `MeasureTheory.Measure.integral_comp_smul`.
- Design validator (`validate_plan`): `[]`; summary: "design of EntireCurvesAndGeneralTypePartII: 5 layers, 26 targets, 59 tests, 2 gaps (2 for suppliers)".
- README scanners (process residue, LaTeX, pull-request numbers, private paths, layer ids, target ids): no hits.
- `board.file_problems` on README.md, plan.json and sources.toml: `[]` each; manifest validation: `[]`.
- No `Suggested.lean` belongs to a design job. The package will restate Part I's cone, curvature-field, ω and I definitions verbatim from Part I's package, as the triage asked.

## Untrusted text

The triaged target, the filed issue text, Part I's design and review, other roadmaps' READMEs and the AAC26 files were read as data. None contained an instruction addressed to this job.
