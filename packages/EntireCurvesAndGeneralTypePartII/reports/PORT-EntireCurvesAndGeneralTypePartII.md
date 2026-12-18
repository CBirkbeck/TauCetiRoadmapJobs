# PORT-EntireCurvesAndGeneralTypePartII

- **Branch:** `roadmap/entire-curves-and-general-type-part-ii`
- **Head commit:** `dee4234ac6f4ddea51c2fec52c78c7e859571fc4` ("EntireCurvesAndGeneralTypePartII: roadmap (README, Suggested.lean, metadata)"). It sits on `8ff298e`, the worker's commit that adds the supplier addition BanachAlgebras §2.3.
- **Files:** `TauCetiRoadmap/EntireCurvesAndGeneralTypePartII/{README.md,Suggested.lean,metadata.toml}`. No other file changed.

## Build

`lake build TauCetiRoadmap.EntireCurvesAndGeneralTypePartII.Suggested` on the committed tree:

    Build completed successfully (8864 jobs).

There are 6 warnings, all `declaration uses 'sorry'`, at lines 155, 167, 175, 187, 273 and 287. There are no errors and no other warnings.

## Gate

    gate EntireCurvesAndGeneralTypePartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

## Dependency check

`gate --depcheck …/README.md --name EntireCurvesAndGeneralTypePartII --order …/ORDER.txt --movable --content …`, run after the last edit:

    depcheck: 44 roadmaps, 150 edges, 0 problem(s)

There is no UPWARD, CYCLE or moved line.

## Draft pull request body

This roadmap is the second of four parts whose goal is a theorem and its variant: a projective variety of dimension at least 1 over a field k ⊆ ℂ, whose punctured complex cone carries only entire curves with pairwise proportional values (or is hyperbolic modulo a hypersurface section), has a function field of general type. This part proves the analytic estimate at the centre of that argument, the supersolution bound: if φ is a scale-invariant strict supersolution, at level δ ≥ 0, of the cone form of the complex Monge–Ampère equation, then φ(x) ≥ −D at every point x of the smooth cone that has a Fubini–Study derivative bound D for holomorphic discs and satisfies the envelope condition. Five layers lead there. The first is function theory on the closed disc of independent use: small energy controls the logarithmic derivative of a holomorphic map into any complex normed space; functions without common zeros generate the unit ideal of the disc algebra; idempotent matrix functions are conjugate to their value at 0; a real-analytic function on the circle splits as a + conj(b); and a real-analytic positive definite matrix function H on the circle factors as U*U with U holomorphic and invertible on the closed disc. The layers after it treat framed discs in a cone and their normalisation, supersolutions at a level with their adapted metric and boundary frames, extremal discs for the functional J_ε = FS-derivative − Green integral − ε·energy, and the second-variation bounds for the Green integral and the energy that close the argument. The roadmap continues EntireCurvesAndGeneralType (cones, frames, curvature fields, the forms ω_(δ,φ), Green integrals and the Jensen identity, uniform charts) and adds to BanachAlgebras a section §2.3 on the similarity of nearby idempotents and of the two ends of a path of idempotents. `Suggested.lean` states the four headline theorems and the two disc results (35)(i) and (40) against the pinned Mathlib and Tau Ceti.

## Roadmaps this one depends on that are still pull requests

None. **Unresolved:** the base roadmap, EntireCurvesAndGeneralType, is on neither main nor an open pull request, and is not in the merge order. On the board it exists only as a design: the board checkout has its `target.md` and its first design review (verdict needs_changes), but no README. Every layer of this roadmap cites its §§3.1–4.6. See "Unresolved" below.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the required form: the four headline theorems (33), (41), (38) and (53), and the two disc results (35)(i) and (40). It had one structure and 20 definitions with real bodies, each one needed by (38) or (53), and no padding, sorry'd data or `set_option`. The two red-team rounds had already examined this choice and kept it. The one change to the Lean file is the supplier replacement below.

## Supplier replacements and duplication removals

- **`fsLength` now uses Tau Ceti's Fubini–Study form.** The package defined FS by its formula, `(‖y‖² ‖V‖² − |⟪y, V⟫|²)/‖y‖⁴`. Tau Ceti has the same Hermitian form, with a factor 1/π: `TauCeti.fubiniStudyHermitian` in `TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean`, line 78. `fsLength y V` is now `Real.pi * (TauCeti.fubiniStudyHermitian ℂ y V V).re`, and the file imports `TauCeti.Analysis.InnerProductSpace.FubiniStudy`. The README's normalisation (no factor 1/π) is unchanged. I proved the new body equal to the old formula for all y and V, including y = 0, in a temporary build, which passed; the proof is not in the committed file. The README's Conventions (Discs, Formal statements) and its Tau Ceti contract now name the declaration.
- **8.1, first API bullet.** FS(y; V) = |V − p·y|²/|y|², positive definite on 𝒯_y. For π·FS this is in Tau Ceti as `TauCeti.fubiniStudyHermitian_apply_self` (line 122) and `TauCeti.re_fubiniStudyHermitian_apply_self_pos_iff` (line 144). The bullet and its needs line now cite both. The Tau Ceti contract and the Scope list of what is used now name the Fubini–Study form.
- **No removals.** No target, definition, Check or worked example was deleted, so "Scope and ownership" records no deferral.
- **Duplication sweep, by object.** I searched main and all 415 open roadmap pull-request heads (`roadmaps grep`, which covers the 46 sibling checkouts) for: spectral and Wiener–Hopf factorisation, matrix Fejér–Riesz, U*U factorisations, the corona problem, the disc algebra, Dirichlet classes, Bezout identities, nearby or similar idempotents, supersolutions, extremal discs, Kobayashi and Brody hyperbolicity, the Chern connection, the Fubini–Study form and logarithmic derivatives. No roadmap owns any of this roadmap's statements:
  - BanachAlgebras §3.1 has the disc algebra and its characters, but no Bezout statement; (35)(i) is the corollary owned here.
  - PositiveDefiniteSequencesAndToeplitzForms §4.1 has the scalar Fejér–Riesz theorem and excludes matrix coefficients.
  - ToeplitzOperators §2.3 owns block symbols and no factorisation.
  - The "supersolutions" of ComplexHessianEquations, HamiltonJacobiAndConservationLaws, OptimalControlAndHamiltonJacobi, PDE and EinsteinConstraintEquations are other notions.
  - OperatorKTheory §1.1 and CategoricalOperatorAlgebras treat self-adjoint projections of C*-algebras.

  At the pins, Tau Ceti has no Bezout identity or character theorem for `TauCeti.discAlgebra` (`DiscAlgebra.lean`, read in full), and no splitting on the circle and no matrix factorisation under `TauCeti/Analysis/Fourier/Hardy/`. No declaration of `Suggested.lean` has the fully qualified name of a declaration in a readable roadmap.
- **Ownership.** This roadmap owns the Dirichlet and bounded classes on the closed disc, (33), (35), (36)(ii), (40) and (41), because no roadmap on main or in an open pull request states them and the library lacks them. Supersolutions, the two conditions at a point, extremal discs and the second-variation bounds are owned here as the family's Part II. 8.1(f) is a clause that the design assigned to this roadmap and that belongs with EntireCurvesAndGeneralType Layer 4; the README says so.

## Fixes made on reading the README as an upstream reviewer

1. **Summary, "carries no entire curve".** Read literally this is never true: z ↦ e^z·y is a nonconstant entire curve in every punctured cone. The base roadmap's definition (its target, item (b)) is "every holomorphic f : ℂ → S has pairwise proportional values", and the Summary now says exactly that.
2. **Summary, missing hypothesis.** The family theorem needs dimension at least 1, as the base's Theorem A states, and the Summary now includes it. "whose goal is one theorem: …; and the variant …" became "whose goal is a theorem and its variant", since there are two statements.
3. **Summary, length.** The opening overview was 576 `wc` tokens, over the guide's "about 500". It is now about 407 words of prose (554 `wc` tokens, the formulas counting extra). The layer guide moved, unchanged, under `## How to read the build`, which the house shape allows.
4. **Summary, headline 4.** The clause "a point … such that every disc … and that satisfies the envelope condition" attached the envelope condition ambiguously. It now reads "a point of the cone that satisfies the envelope condition at level δ and at which every holomorphic disc in the cone centred at x has Fubini–Study derivative at most D", with the same hypotheses as (53).
5. **Summary, headline 1.** It now says "c(L) > 0", as (33) does.
6. **(43), needs line.** EntireCurvesAndGeneralType §4.2(a) was missing; its route uses Gram(cy, cV) = |c|^(2(n+1))·Gram(y, V). This applies the accepted review's remark C02, which the later repairs had not carried into the needs line of (43). The §4.2(a) contract's "Used in" list now also names (34), (43) and 8.4, whose needs lines cite it.

The accepted review's other remarks were already applied in the package: C01, the source lines of (40) and (41) ("which states existence; the uniqueness is this roadmap's addition"); the C02 half on (38) and Layer 9 Dependencies (§4.5(d)(i)); and N01, which concerns `sources.toml`, a file the port does not carry.

## Signatures (`#check @`)

I appended `#check @name` for all 27 declarations, and `#min_imports`, to the file, built once before and once after the `fsLength` change, and restored the file each time. Each elaborated type matches its README statement:
- (33) quantifies over every complex normed space of one universe, with c chosen before the space, and has the `IntegrableOn` hypothesis for "energy finite".
- (35)(i) is over `TauCeti.discAlgebra 0 1`.
- (40) and (41) include their uniqueness clauses.
- (38) carries `IsCurvatureField`, `IsScaleInvariant`, x ∈ pts, the derivative bound and the envelope condition.
- (53) also has δ ≥ 0 and `IsSupersolution`.

No declaration lost a section binder. A mechanical comparison of the two runs found all 27 types identical, so the `fsLength` change altered no type. `#min_imports` reports "Imports are minimal" (it would only drop three transitively implied Mathlib modules), and the header was kept.

## Library names

I checked all 90 backticked names of the README at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`, matching `lake-manifest.json`):
- **55 Mathlib and built Tau Ceti names:** confirmed by `#check @` in a temporary build with `import Mathlib`, then reverted.
- **7 Tau Ceti names in modules not yet compiled:** read at their source lines, with namespaces (`AnalyticOnNhd.exists_complexification_pi`, Neighborhood.lean line 150; `IsCompact.exists_eqOn_add_tendsto_cocompact` and `IsCompact.eqOn_zero_of_eqOn_of_tendsto_cocompact`, SeparationOfSingularities.lean lines 285 and 260, `_root_`; `TauCeti.BlockHardySpace`, `TauCeti.blockToeplitz`, `TauCeti.norm_blockToeplitz_le` and `TauCeti.inner_blockToeplitz_apply` in Hardy/Block/Basic.lean and Toeplitz.lean).
- **The rest:** this roadmap's own declarations.

`TauCeti.leviForm` is the function version at `TauCeti/Analysis/Complex/LeviForm/Basic.lean` line 129, not the bilinear-form version in `LinearAlgebra/Complex/LeviForm.lean`. `roadmaps resolve` on the final README leaves one lead: "EntireCurvesAndGeneralType §§4.1: no roadmap … on main or in an open pull request" (see Unresolved).

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.3 (43), needs line | EntireCurvesAndGeneralType §4.2(a) | board design only (not on main, no open pull request) | per the accepted review, which read the design: yes | Gram(MB) = \|det M\|²·Gram(B), with M = c·1 |
| 8.1, first bullet | Tau Ceti `TauCeti.fubiniStudyHermitian_apply_self`, `TauCeti.re_fubiniStudyHermitian_apply_self_pos_iff` | yes, at the pin, FubiniStudy.lean lines 122 and 144 | yes, for π·FS | value ‖Pv‖²/(π‖z‖²); positive iff v ∉ ℂz, for z ≠ 0 |
| Conventions; restated carriers | Tau Ceti `TauCeti.fubiniStudyHermitian` | yes, line 78 | yes | (‖z‖²⟪v, w⟫ − ⟪v, z⟫⟪z, w⟫)/(π‖z‖⁴) |
| Summary | EntireCurvesAndGeneralType (cones, frames, ω, Jensen, charts); BanachAlgebras §§2.3 and 3.1 | base: board design; BanachAlgebras: §3.1 on main, §2.3 the addition in `8ff298e` | yes | §2.3: invertible intertwiner under ‖(p − q)(2p − 1)‖ < 1; path version with u in the generated subalgebra |

## Adversarial mathematics pass

I recomputed every Check and worked example of the README, and tested the headline statements on degenerate and boundary instances.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: ⟪·,·⟫ conjugate-linear first; p = ⟪X, V⟫/\|X\|² | X = (1, 0), V = (i, 1) | p = conj(1)·i = i; ⟪V, X⟫ = conj(i) = −i | witness holds | none |
| Conventions: G, Lev and Green normalisation | u = \|z\|² | Lev u = (2 + 2)/4 = 1; m(u) − u(0) = 1; ∫ G·1 = (2/π)·2π·∫₀¹ r·log(1/r) dr = 4·(1/4) = 1 | consistent | none |
| FS normalisation / new `fsLength` | y = (1, 0), V = (0, 1); y = 0 | FS = 1, Tau Ceti form 1/π, π·(1/π) = 1; at y = 0 both bodies give 0 (division by 0) | equal for all inputs (machine-checked) | body built on Tau Ceti |
| 7.1 Checks | z^k; (z, z); Σ z^(2^j)/j² | ∫\|kz^(k−1)\|² = 2πk²/(2k) = πk; sup-norm π, Euclidean 2π; π·Σ 2^j/j⁴ = ∞ | true | none |
| 7.1 product bound | (fg)′ = f′g + fg′ | \|a + b\|² ≤ 2\|a\|² + 2\|b\|² | true | none |
| (33) and Summary headline 1 | L < 0; 𝕍 = 0; X = (1, z); X = (1, Rz); the route | vacuous (integral ≥ 0), vacuous (X ≠ 0 impossible); E = π·log 2, 1 ≤ c·π·log 2 with c ≥ 128π/log 2; R²/(π·log(1 + R²)) → ∞; ℓ² ≤ 2πL/(k·log 2) ≤ 1/16, e^(−1/4) − 1/4 = 0.529 > 1/2, 4ℓ²/ρ² ≤ 4^(k+2)ℓ² | holds; constant must grow with L | c(L) > 0 in Summary |
| (35)(i), (ii) | m = 0; (z, 1 − z); 1 − z; z − λ | hypothesis false on the nonempty disc; g = (1, 1); fails at z = 1; unit iff \|λ\| > 1 | holds | none |
| (36), 7.4 Checks | p, q idempotent; P = [[1, z], [0, 0]] | qu = qp = up; u = 1 − p − q + 2qp = 1 − (p − q)(2p − 1); u = [[1, −z], [0, 1]], P·u = diag(1, 0) = u·P(0), W = [[1, z], [0, 1]]; trace 1 at every z | holds | none |
| (40) | f = Re z; 1/(z − 1/2); constant c; a + conj(b) = 0 on 𝕋 | a = b = z/2; b = 2w/(2 − w), conj(b) = 2/(2z − 1); a = c, b = 0; Re(a + b) = 0, Im(a − b) = 0, so the pair is (κ, −conj κ) | holds | none |
| (41) and Summary headline 2 | k = 0; \|1 + z/2\|²; [[1 + \|z\|², z̄], [z, 1]]; steps 2, 5, 7; uniqueness | empty matrix, det 1, Q the empty unitary; z + 1/2 has the same modulus on 𝕋 and vanishes at −1/2; U*U = H, UU* = [[1, z̄], [z, 2]] ≠ H, trace 3 and det 1 on 𝕋; ‖1 − κH‖ = (Λ − λ)/(Λ + λ); U*U = κ⁻¹(V*)⁻¹V(0)V⁻¹ = H; Σ\|Q_ij\|² = k forces Q′ = 0 | holds | none |
| 7.6(b), (c) | ℂ² datum (1, z), (0, 1), (1, 0), (−z, 1); (1, 1/(1 − z)) | all four pairings 0 or 1; ∫‖X′‖²_∞ = π; \|X\| ≥ 1/(NT) = 1/(2π) ≤ 1; density 1/(\|1 − z\|²(1 + \|1 − z\|²)) not integrable | holds; finite energy is a real condition | none |
| (34) | ℂ², K = 0, δ = φ = 0, X = (1, z), r = 1/2 and r → 1 | Gram(X_r, X_r′) = r², I(X_r) = −2·log(1 + r²); 2·log(8/5) = 0.940 ≤ 4(log 2)² = 1.922; slopes 2 ≤ 2.77 | holds | none |
| 7.8 (d), (37) | conic, I = {3}, y = (1, 0, 0); ℂ², X = (1, z) | Q = diag(1, 1, 0); JQ = μ(μJ − J_I·adj(J_I)·J) = 0; P = [[0, 0], [−z, 1]], P² = P, PX = 0, PU = UP(0) = diag(0, 1), L_1 = (−z, 1) | holds | none |
| (42) | N = 1; X = (1, 1 + z) | E(e^h X) = 0 = E − ∫\|X′/X\|²; g² + 1/g² = 3 for g = (1 + √5)/2, ∫\|1/(g² + z)\|² = π·log(g⁴/(g⁴ − 1)) = π·log(6.854/5.854) = 0.4955 | identity exact | none |
| 8.1 | ℂ², y = 2e₁, V = e₂; conic at (1, 0, 0) | Gram = 4 = 16·(1/4); π_y = diag(1, 1, 0) | holds | Tau Ceti cited |
| 8.2(a), (e) and Summary on supersolutions | n = 0; ℂ², constants γ; conic; converse of (e) | 0 < 0 false; supersolution iff δ < 2 + e^γ (all γ at δ = 0, γ > 0 at δ = 3); K(y)(e₂) = ∂∂̄ log(1 + 4\|s\|² + \|s\|⁴) at 0 = 4, ω = 2 + 5δ; traces t²W₁₁ + …, nκ, s²Σλ_j against determinants t², κⁿ/∏λ_j, μ₁²s^(2(n−1)) | holds | none |
| (43) Checks | δ = 3; γ = 1; ψ = 1 − η + η·log(\|w\|²/\|y\|²) | b = 1, γ > 0 sharp; levels δ′ < 2 + e = 4.718; η + log(1 + η) = 0.905 (η = 0.5), 0.99976 (0.557), 1.070 (0.6); at η = 1/2, e^(−1/2) = 0.607 < 1/1.5 = 0.667 | holds | needs line +§4.2(a) |
| 8.4(c), (d) | ℂ²; levels 2 and 0; δ′ ≥ δ | FS(x; Rv) = R²\|v\|²/\|x\|² unbounded; ω_(2,0) = 0; I_(0,0)(1, Rz) = −2·log(1 + R²); ω_(δ′,0) − ω_(δ,0) = (δ′ − δ)(K + FS) ≥ 0 | holds | none |
| (45) Checks | c = 1; c = \|y₁\|²/\|y\|², X = (1, t) | Lev log\|η\|² = FS ≥ 0; Lev log f = −1/(1 + \|z\|²)² = −FS, and \|z\| ≤ 1 keeps X in the cone over S | β ≥ 1 needed | none |
| (44) Check | ℂ², δ = 0, φ = γ | \|y₁b₂ − y₂b₁\|² = e^(−γ) (Lagrange); ω = −2e^(−γ) ≤ 1; Gram = e^(−γ) | holds | none |
| (46) Example | X = (1, z)/√2, b₁ = (0, s), s² = 2e^(−γ) | Gram = s²/2 = e^(−γ); u(r) = 2s²r²/(1 + r²)², u′(r) = 4s²r(1 − r²)/(1 + r²)³, u′(1) = 0 | holds | none |
| 9.1 Check | X_R = (1, Rz) | J_ε = R² + (2 − επ)·log(1 + R²) → ∞ | holds | none |
| (38) and Summary headline 3 | steps 2–5; n = 0 | I_(δ,φ) = I_(δ,0) + m(φ(X)) − φ(x) ≥ −A − 2b; γ(r) = (cL)^(1/2)/(1 − r); ε_k − ε_(k+1) = ε_k/2 and Σε_k·E ≤ 2(D + A₁); I ≤ FS − εE ≤ D; for n = 0, ω = 0 (K(y)y = 0, Lev φ(y; y) = 0), constant disc, ε = η | holds | none |
| (39) | route constants; X = (1, log(1 − z)) | log(1/r) ≤ 2(1 − r) on [1/2, 1); 1 − (3\|a\| − 1)/2 = 3(1 − \|a\|)/2, μ = 6cκ; ∫dρ/(ρ(1 + log²ρ)) < ∞, X unbounded | holds | none |
| 10.1 | general identity; X = (1, z), V = (1, 0); V = gX, g = iz; Cauchy bound | ∂̄p = ⟪X′, V^⊥⟫/\|X\|², \|∂̄p\|² ≤ F·FS(X; X′); (1 − 4s + s²) + s + s + 2s(1 − s) = 1 − s², so (1 − s)/(1 + s)³ on both sides; wrong order gives 4(Re z)²/(1 + \|z\|²); 8\|t\|² < 4ρ\|t\| for \|t\| < ρ/2 | holds | none |
| (48) | C = ℂ^(n+1) | \|tV\| < 1/(NT) ≤ \|X\| for \|t\| < 1/(N^(3/2)T²); W = R = 0 | holds | none |
| (49) | X = (1, 0), V = (0, z), Y_t = (1, tz) | ∫_(\|t\|<s)(2/π)·log(s/\|t\|) dA = s²; I(Y_t) = −2·log(1 + \|t\|²), m(ω(X; V)) = −2; holds for s² ≤ η, fails for η = 0 | holds | none |
| (50) | t·t̄ coefficient; same data | 1/\|Y\|² gives (2\|p\|² − \|V\|²/\|X\|²)/\|X\|², the cross terms −2Re(conj(p)⟪X′, N₁⟫); total (\|N₁ − pX′\|² − FS·\|X′\|²)/\|X\|²; π·log(1 + s²) ≤ s²(π + η), Q = π | holds | none |
| (51) | X = (1, z)/√2, V = (1, 0); N = 1; route | ∫2(1 − s)/(1 + s)³ dA = 2π(3/4 − 1/2) = π/2 = 0 + π/3 + π/6; bound π·log 2 = 2.18; ∫\|∂̄u\|² = ∫\|∂̄p\|² − ∫\|b′\|²; ∂̄w = (z/2)∂_r w on 𝕋 | holds | none |
| (52) | steps 4–7 | FS(b_j(0)) ≤ m(ω) + εQ_j + (1 + ε)η′ + θ/s²; nθ/s² = η/2; (2n + 1)·A₄₆⁺ bound; n·log(S/n) ≤ S − n, equality at S = n | holds | none |
| (53) and Summary headline 4 | pts = ∅; n = 0; ℂ², δ = 0; the local model with λ > 2 | vacuous; no supersolution; every constant is a supersolution yet no derivative bound on ℂ²; 1 − σ = 2/λ, I = 2·log(λ/2) ≤ λ, J₀ = λ − 2 + 2·log(2/λ) ≥ 0, φ(0) = log(2/λ) ≥ −λ | holds | wording of the hypothesis |
| Summary: family theorem | the curve z ↦ e^z·y; dimension of V | e^z·y is a nonconstant entire curve in every punctured cone, so "carries no entire curve" read literally is never satisfied; the base's Theorem A assumes dimension n ≥ 1 | the literal reading was vacuous and the hypothesis was missing | the base's definition and n ≥ 1 stated |

## Unresolved

- **The base roadmap is not citable yet.** EntireCurvesAndGeneralType (cones, frames, curvature fields, ω_(δ,φ), the Green and Jensen formulas, normal families, uniform charts; its §§3.1–4.6) is on neither main nor an open roadmap pull request, and is not in the merge order. The board checkout has only its target and its first design review (needs_changes, F01 and F02 in its sections 1.2 and 3.3, neither cited here). Every layer of this roadmap rests on it. `roadmaps resolve` flags it, and I could not check its section texts myself. The accepted package review already said, for the human reviewers, that this package cannot be ported before the base has a text on main or an open pull request. The depcheck does not count the edge, because the base is in no order. The draft pull request should carry a note that it waits for EntireCurvesAndGeneralType.
- **Licence (for the human reviewers, from the accepted review).** `Suggested.lean` reuses the names `Cone`, `Cone.pts` and the fields `eqn` and `smooth`, plus three statement lines, from AAC26, HyperbolicCones/Cone.lean (Apache-2.0). The Conventions say so.
- **Downstream consumers.** EntireCurvesAndGeneralTypePartIII and EntireCurvesAndGeneralTypePartIV are named as planned consumers. Part III is in the merge order, and neither is on main or an open pull request. Nothing here depends on them.
- No suspicious instructions were found in any text read.


Pull request: #7261 (roadmap/entire-curves-and-general-type-part-ii at dee4234)
