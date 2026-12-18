# TARGET-EntireCurvesAndGeneralTypePartII: triage report

**Verdict:** `part-ii`, name EntireCurvesAndGeneralTypePartII (kept), base EntireCurvesAndGeneralType. The brief is `packages/EntireCurvesAndGeneralTypePartII/target.md`; the manifest is `packages/EntireCurvesAndGeneralTypePartII/sources.toml` (one key, AAC26). Nothing was requested in `needs-references.toml`.

## What I read

- The full filed text of board issue #37102 (the brief quotes it truncated), and the full texts of the sibling targets #37101 (Part I), #37103 (Part III) and #37104 (Part IV), for their citations of this part.
- Part I's triage brief, `packages/EntireCurvesAndGeneralType/target.md`, and its submitted design, `packages/EntireCurvesAndGeneralType/design/README.md` on the branch of DESIGN-EntireCurvesAndGeneralType (#38246): its Conventions, Layers 3 and 4, its labels and its statuses.
- The 36 development files the filed text names (AAC26; see Sources below).
- The supplier sections found by the searches: BanachAlgebras §3.1, StableHomotopyKTheory §4.29, PositiveDefiniteSequencesAndToeplitzForms Layer 4 and Scope, ComplexHessianEquations Scope, ShimuraVarieties §7.0g, QDifferenceIsomonodromy §5.2 and OperatorKTheory §1.4.
- The pinned Tau Ceti files Analysis/Complex/HolomorphicFunctions/DiscAlgebra.lean, Analysis/Complex/SeparationOfSingularities.lean and Analysis/Analytic/Complexification/{Basic,Neighborhood}.lean, and the pinned Mathlib files Analysis/CStarAlgebra/GelfandDuality.lean (`Ideal.toCharacterSpace`) and Analysis/Complex/CauchyIntegral.lean.

## Searches (ownership and duplication)

All `roadmaps grep` searches were case-insensitive over main and every open roadmap pull request. Each result is what decides ownership.

| Object | Pattern(s) | Result |
| --- | --- | --- |
| supersolutions | `supersolution` | only PDE, CapacityAndFinePotentialTheory, FiniteDifferenceStabilityAndMethodOfLines, HamiltonJacobiAndConservationLaws: viscosity or elliptic sub/supersolutions, unrelated to the cone |
| Monge–Ampère with e^φ | `Aubin.Yau`, `Monge.Amp[eè]re.{0,80}e\^`, `Monge.Amp[eè]re.{0,60}(cone…viscosity)` | ComplexHessianEquations (Yau's theorem; README Scope excludes the Kähler–Einstein equation and points to ShimuraVarieties §7.0g). No owner of supersolutions on a cone |
| extremal discs, disc functionals | `extremal disc`, `disc functional`, `Poletsky`, `analytic discs?` | nothing relevant (Poletsky hits are quasiregular modulus inequalities) |
| second variation | `second variation.{0,60}(energy…)` | RiemannianGeometry (geodesics) and AllenCahnPhaseTransitions only |
| disc algebra | `disc algebra`, `disk algebra`, `maximal ideal space`, `characterSpace`, `Gelfand transform` | **BanachAlgebras §3.1 (main)**: the disk algebra, "characters are evaluations on the closed disk". Tau Ceti has the carrier `TauCeti.discAlgebra` (Banach algebra) but not the character theorem |
| corona / Bezout | `corona`, `Bezout identity` | only C*-algebra coronas and a resultant identity; no disc-algebra corona |
| idempotent similarity | `idempotents?.{0,60}similar`, `path of idempotent`, `close idempotent`, `Kaplansky…` | **StableHomotopyKTheory §4.29 (main)**: the conjugation lemma for nearby idempotents in a unital Banach algebra and its use along a compact path, inside the route of `continuousFunctions_projective_free`. OperatorKTheory §1.4 treats projections and unitaries only. No Tau Ceti declaration |
| matrix factorisation on the circle | `spectral factori`, `Fej[eé]r.Riesz`, `Wiener.Masani`, `Helson`, `matrix…factori…circle`, `Birkhoff factori`, `outer function` | PositiveDefiniteSequencesAndToeplitzForms §4.1, the scalar Fejér–Riesz theorem; its Scope excludes "Fejér–Riesz factorization with matrix or operator coefficients". QDifferenceIsomonodromy §5.2 is a meromorphic Birkhoff factorisation, a different statement. DiracScatteringAndNonlinearFourierTransform §2.8 has scalar outer functions on a half-plane. No owner of (41) |
| annulus splitting | `Laurent … annul`, `annul … Laurent`, `Cauchy integral formula … annul`, `real.analytic … circle` | no roadmap. **Tau Ceti** `IsCompact.exists_eqOn_add_tendsto_cocompact` (separation of singularities) and `AnalyticOnNhd.exists_complexification` give (40) |
| Hermitian length along discs | `Chern curvature`, `log … _h … (psh…)`, `(psh…) log … section` | Chern curvature appears only as convention in ComplexKahlerGeometry and ComplexComparisonPartII; no owner of the inequality behind (45) |
| holomorphic frames, Oka–Grauert | `holomorphic frame`, `Oka.Grauert`, `Grauert…` | only unrelated uses |
| Dirichlet space | `Dirichlet (space…integral)…(disc…)` | nothing |
| Brody, Ahlfors–Schwarz, FS derivative | `Brody`, `Ahlfors.Schwarz`, `Fubini.Study…(derivative…disc)` | Brody only as the lens-space author; Ahlfors–Schwarz in BlochLandauAndSchottky (open PR #3335), one variable and in the other direction; nothing on FS derivatives of discs |

Also checked:

- `roadmaps overlaps EntireCurvesAndGeneralType` reports no roadmap of that name on main or in an open pull request. The family exists only on the board.
- The merge order (`merge-order/ORDER.txt`) has no entry for the family.
- The board's package index is empty. `packages/` holds only Part I's package and this folder.
- The four EffectiveBombieriLangAndLangVojta targets (#38169–#38172) were read for citations: none imports §§7–11. #38170 mentions "Parts II–IV" only in a comparison of branched covers.

## Why `part-ii`, and why no merge or duplicate

- **Same development, same direction.** The four targets are one development cut into parts with continuous numbering. This part uses Part I's §§3–4 throughout and defines nothing Part I defines. Part I's triage (verdict `design`) and its design both list §§7–11 as this roadmap's.
- **Not a duplicate.** No roadmap, pull request, package or library declaration owns supersolutions on a cone, the derivative bound, the envelope condition, J_ε and its maximisers, deformations of framed discs, the second variations, or the bound (53). The three general facts that are owned elsewhere become suppliers: BanachAlgebras §3.1, the conjugation lemma of StableHomotopyKTheory §4.29, and the Tau Ceti annulus splitting. Owning one input does not make the target a duplicate.
- **No merge.**
  - Part III (#37103) imports §8(a), (b) and (43)(i), (iv).
  - Part IV (#37104) imports §8(b)–(e), (43)(i), (ii) and §11(53).
  - Both say so in their "owned elsewhere" lists, so they are consumers.
  - No other open target or design is about discs or Monge–Ampère inequalities on cones.

## Checking the filed statements against the development

Witnesses are `AAC26 (<file>) line N` of the worker's extractions. Each extraction has a 4-line header, so the file's own line L is extraction line L + 4.

- **Statements.** Every statement of §§7–11 agrees with the development's at its locator:
  - (33) Regular.lean line 53; (34) line 58; (35) line 63; (36) line 66; (37) line 71; (38) line 74; (39) line 78; (40) line 82; (41) line 85; (42) line 90; (44) line 94; (45) line 97; (46) line 103; (48) line 116; (49) line 119; Q line 125; (50) line 129; (51) line 135; (52) line 140; (53) line 145.
  - Definitions, all in Cone.lean: 𝒟 line 44; 𝒜_T line 47; the derivative bound line 71; the envelope condition line 73; T-bounded data line 82; deformations line 85; supersolutions at a point line 103 and on the cone line 106; the infimum, taken in ℝ, line 108; I line 110; J_ε line 113; Adm line 115; maximisers line 118; the adapted metric line 121.
  - (43): Brody.lean line 15.
  - The statement on cones of (37): Matrix.lean line 151.
- **Two differences, both deliberate and stated in the filed text.**
  - The development's (33) has a constant depending on N and L (Regular.lean line 53, "∀ N L, ∃ b"). The filed route gives a constant depending on L alone, and I checked that route (below).
  - The development states §8(a) and (43)(iv) for arbitrary real functions, with Fréchet derivatives read as 0 where they do not exist. The filed text restricts these to C² functions.
  - Also, (52)'s A is existential in the development (line 140). The filed value (2n + 1)·max(A₄₆, 0) comes out of the route.
- **Step numbers.** In BirationalData.lean the structure opens at line 12, so step k sits at line 12 + k. The filed Source lines agree: step 33 `SpaceDifferentiableOnCondition` line 45, step 41 line 53, step 43 line 55, step 53 line 65, and the same for every step in between.
- **File locators.** All twenty `file:line` locators of the filed Source lines that I checked land on the theorem holding the step. For example, LogLogPos.lean line 283 (file line 279) is the proof of step 33, Matrix.lean line 151 (file line 147) the statement on cones, and PtsCondition.lean line 475 (file line 471) the proof of step 43.
- **(43)'s proof is conditional on Part I's steps 18, 30 and 32.** ConeConditionPtsConditionCondition.lean line 68 has the hypotheses `DepLamAllDepData → ConeIsCompactCondition → SpaceContinuousOnCondition`. Its three components are separate lemmas (PtsCondition.lean line 477). This supports correction 6.

## Checks recomputed

- **(33).**
  - ∫ dr/r over [2^(−k−1), 1/2] is k·log 2, and ∫ r·g(r) dr = E.
  - ℓ² ≤ 2πE/(k·log 2) ≤ 1/16 when k·log 2 ≥ 32πL.
  - The Cauchy formula with X(ζ′) subtracted gives ρ·abs(X′(0)) ≤ m·ℓ, and e^(−1/4) − 1/4 ≈ 0.529 ≥ 1/2.
  - 1/ρ² ≤ 4^(k+1), so c(L) = 2π·4^(k+2)/(k·log 2).
  - Nothing depends on N, and nothing uses more than a norm. The route works verbatim in any complex normed space (generality item 8).
  - Sanity example: X(z) = (1, z) on 𝔻 has E = 2π·∫_0^1 r/(1 + r²) dr = π·log 2 and abs(X′(0))²/abs(X(0))² = 1.
- **(34).** The substitution w = rz turns G(z) into G(w) − (2/π)·log(1/r). Together with G ≤ (2/π)·log(1/r) on r < abs(w) < 1 and abs(ω) ≤ b·abs(V)²/abs(y)², this gives c_φ = 2b_φ/π.
- **(42), the energy identity.** With Y = e^h·X:
  - abs(Y′)²/abs(Y)² = abs(X′ + h′X)²/abs(X)² = abs(X′)²/abs(X)² + 2·Re(conj(h′)·⟨X′, X⟩)/abs(X)² + abs(h′)², where ∂w = ⟨X′, X⟩/abs(X)² and ∂H = h′.
  - With u = w + H, which vanishes on 𝕋: conj(∂H)·∂u = ∂(u·∂̄H), since ∂∂̄H = 0. Its integral vanishes by Cauchy–Pompeiu, since u = 0 on 𝕋.
  - So E(Y) = E(X) − ∫ abs(∂H)².
  - The bound ∫ abs(h′)² ≤ E(X) ≤ N³T³ uses abs(X) ≥ 1/(NT) and abs(X′)² ≤ N·‖X′‖_∞².
- **(36).** qu = q·qp = qp = up. u = 1 − p − q + 2qp = 1 − (p − q)(2p − 1). P·U = U·P(0) telescopes.
- **(37), the statement on cones.** Q_I = m_I·(m_I·Id − E_I·adj(J_I)·J) satisfies J·Q_I = m_I·(m_I·J − J_I·adj(J_I)·J) = 0, and Q_I = m_I²·Id on ker J. It vanishes where m_I = 0 (correction 4). The development's proof is indexed the same way: maps from c indices to the equations and to the coordinates (Matrix.lean line 160).
- **(40).** The composition with z ↦ ((z + 1/z)/2, (z − 1/z)/(2i)) maps 𝕋 to the real points cos θ, sin θ. In the splitting F = g + h, b(w) = conj(h(1/conj w)) has conj(b) = h on 𝕋, since 1/conj(w) = w there, and b is bounded near 0 because h → 0 at ∞.
- **§8(e).** The arithmetic–geometric mean inequality gives tr(M*WM) ≥ n·(abs(det M)²·det W)^(1/n) > n. The converse cases are V_1 = t·e_1 for a negative direction, and μ_j² = κ/λ_j with (e^(−φ)·∏λ_j)^(1/n) < κ < 1. The identity Gram(y, V) = abs(y)^(2(n+1))·det_FS(V) holds because FS(y; V_i, V_j) = ⟪πV_i, πV_j⟫/abs(y)², with π the projection off y.
- **(43)(i).** The constant route of correction 6: with c the constant, ω_(δ,c) = ω_(δ,0), the FS-eigenvalues lie in [−b, b], and det_FS ω ≤ b^n < e^c.
- **(51), the pointwise identity.** Take X = (1, z), V = (1, 0), a = 0 and s = abs(z)². Then p = 1/(1 + s), F = s/(1 + s)², e = 1/(1 + s)², and w = log(1 + s).
  - Left side: (p² − F)/abs(X)² = (1 − s)/(1 + s)³.
  - Right side: Lev F = (1 − 4s + s²)/(1 + s)⁴; abs(∂̄p)² = abs(∂p)² = s/(1 + s)⁴; 2·Re(∂F·∂̄w) = 2s(1 − s)/(1 + s)⁴.
  - The right side sums to (1 − s²)/(1 + s)⁴ = (1 − s)/(1 + s)³, the same.
  - A second case: X = (1, 0), V = (v_1, v_2). Both sides are abs(v_1′ − a′)² + abs(v_2′)².
  - Also ∂̄p = ⟨V^⊥, X′⟩/abs(X)², so abs(∂̄p)² ≤ F·e. On 𝕋, ∂̄w = (1/2)·(∂_r w)·z wherever w = 0 there.
- **(52).** The four steps were checked term by term.
  - The centre term: FS(cy; cV + αy) = FS(y; V), and the mean over abs(t) = s of a Hermitian form adds s²·FS(X(0); b_j(0)).
  - The inequality needs only upper bounds on the means of I and E, which is what (49) and (50) give.
  - The sum over j gives ε·(A₄₆·(1 + E) + 2n·A₄₆·E) ≤ (2n + 1)·A₄₆·ε·(1 + E).
  - Jensen at level 0, with Φ_(0,φ) ≥ 0 on 𝕋 since abs(X) = 1 there, and n·log(S/n) ≤ S − n.
- **(53).** J_ε(X_r) ≥ J_ε(X) − (1 − r²)·F_0 − c_φ·E·log(1/r) makes X_r a near-maximiser. The three thirds of η add up.
- **§11 Check, n = 1.** At 1 − r² = 2/λ: J_0 = λ − 2 + 2·log(2/λ), which is 0 at λ = 2 and has derivative 1 − 2/λ > 0. I = 2·log(λ/2), and log(2/λ) ≥ −λ.

## Corrections and why

Corrections 1–8 are in `target.md` under "Corrections the design must make". In short:

- (35) and (36) are imported library or roadmap facts, not new theory (BanachAlgebras §3.1, Mathlib `Ideal.toCharacterSpace`, Tau Ceti `TauCeti.discAlgebra`; StableHomotopyKTheory §4.29).
- (40) has a T1 route from two pinned Tau Ceti theorems, which makes (42) and (51) T1 and (41) T1 for k = 1.
- The statement on cones behind (37) has an adjugate route.
- (34) is T1 now that Part I's §4(a) and §4(d) are T1.
- (43)(i) is T1, and (43)(ii) and (iv) have openness-and-compactness routes. Parts III and IV cite them as T3, so this matters downstream.
- (45) has a T2 outline through the Chern-curvature inequality, using scale invariance.
- (33) is stated for any complex normed space, uniformly in the space.
- The conventions follow Part I's design. In particular Mathlib's inner product order is reversed relative to the filed ⟨·,·⟩, which matters in §10.

## Sources

- AAC26 (AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, Apache-2.0, `author-page`, certified) is the same key as in Part I.
  - The recorded fetch is AH/HyperbolicCones/Regular.lean.
  - 33 further files were read through the service, each into its own scratch manifest. None of the 34 contains `sorry`, `admit` or an `axiom`.
- Two files were refused as "an unrecognised file, not a document": AH/AnalyticStepProofs/SphereContinuousOn.lean (proof of (40)) and AH/AnalyticStepProofs/IsClosedSpace.lean (proof of (39)). This is the same quirk recorded for other files of this repository.
  - Both exist at the commit: the repository tree at 91ea0fd lists them, at 22522 and 11851 bytes.
  - Their statements are in Regular.lean (lines 82 and 78). The work is certified under AAC26, so they are not missing texts and no request was filed.
  - Correction 3 gives (40) a route independent of that file.
- No other work is cited, and `needs-references.toml` was not written.

## Untrusted text

Nothing in the issues, the roadmaps or the development files asked for any action. No passage is suspicious.

## Status of this job

Every deliverable is complete. No part of the brief depends on a missing text.
