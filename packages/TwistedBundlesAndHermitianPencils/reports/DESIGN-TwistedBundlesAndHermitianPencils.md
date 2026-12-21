# Design report: TwistedBundlesAndHermitianPencils

Deliverables:

- `packages/TwistedBundlesAndHermitianPencils/design/README.md`;
- `packages/TwistedBundlesAndHermitianPencils/design/plan.json` (18 targets, one gap);
- `packages/TwistedBundlesAndHermitianPencils/sources.toml`, where only the locators, `cited_for` and one `version_note` were edited and the service fields were left alone.

`sources check` on the manifest reports 0 problems. No `Suggested.lean` was written: this job does not ask for one. The README therefore puts none of this roadmap's proposed Lean names in backticks.

## What the design covers

This is Part I of the five-part filing, built from the triage in `packages/TwistedBundlesAndHermitianPencils/target.md`. It follows decisions D1–D5 and D7–D9 of that triage. It departs from D6 and from the planned Layer 3 for one reason, explained under "Proposed Part IIs" below: two of the cited roadmaps are designs on the board, not roadmaps on main.

| Filed | Triage id | README | Status |
|---|---|---|---|
| (general input) | 0.1 | §0.1 | Planned. Generalised from smooth projective integral X to every proper X over an algebraically closed field. |
| §1(a)–(c) | 1.1–1.3 | §§1.1–1.3 | Planned for every scheme with ℓ invertible, and owned here (D4). |
| §2(a)–(d) | 2.1–2.4 | §§2.1–2.4 | Planned (see the list below). |
| §3(a)–(b) | 3.1–3.2 | §§3.1–3.2 | Planned for every noetherian integral scheme with regular local rings. The filed field case is the Check on Generic. |
| §4(a)–(e) | 4.1–4.5 | §§4.1–4.5 | Planned. 4.1 is canonical, through models (D9). 4.5 is an interface that is never asserted. |
| §5(a)–(b) | 5.1–5.2 | §§5.1–5.2 | Planned. 5.1 allows Z smooth of dimension at most one and possibly empty; 5.2 covers every smooth projective X of dimension at most two. |
| (none) | 5.3 (D5) | §5.3 | Planned. It concludes MotivesAndAlgebraicCycles §7.2's Tate in codimension one, not DCS's (C_ℚ). |
| §6(a)–(d) | 6.1–6.4 | not planned | Left to TwistedBundlesAndHermitianPencils, Part IV (Scope paragraph). |
| §6 bridge | 6.5 with 0.2 | not planned | Left to Part IV, with its prerequisite 0.2. |
| "Relation to DCS", "The manuscript" | Scope prose | Scope and ownership | Two comparison paragraphs. |

Section 2 in more detail:

- 2.1 covers curves over any algebraically closed field, with a component-by-component form.
- 2.2 covers every proper X.
- 2.3 has a pure dimension d form for (a)–(b) and a surface form for (c).
- 2.4 covers every surface, connected or not.

The README has six layers, Layers 0–5. The layer numbers match the section numbers, so Layer k contains the sections §k.n. The frozen ids are kept. The ids 0.2 and 6.1–6.5 are not used, so they are not reused for anything else.

### Generalisations and the routes that support them

- **0.1.** The triage noted that no roadmap on main states that (Pic⁰)_red is an abelian variety in every dimension. The route avoids that fact.
  - It uses Pic^τ_{X/k} of finite type (AlgebraicModuliForArithmeticGeometryPartII §2.5) to get the finite index m.
  - It uses the ℓⁿ-divisibility of the identity component G⁰(k). That divisibility is the one supplier addition (see "Gaps").
  - KLE05 Remark 5.25 is kept as the alternative route for normal X. KLE05 Theorem 5.4, which the triage also listed, is not needed.
- **2.2–2.3.** The curve-detection route uses only the normalisation form of numerical triviality, the freeness of Num, and the trace on curves.
  - The orthogonal decomposition on a surface is derived from curve detection, with no Hodge index theorem.
  - The manuscript obtains it from the Hodge index theorem: OAI26TCD line 944.
- **3.1.** The route is PurityForFlatCohomology §7.9(b) with §7.4, followed by `TauCeti.TateModule.map_injective_of_injective`.
- **5.1.** Z may be any closed subscheme smooth of dimension at most one.
  - The weight step uses the purity of H¹ of each component of dimension one (DeligneWeightsAndPurity §§0.12 and 1.7).
  - Components of dimension zero have H¹ = 0.

## Adversarial-pass table

There is one row per statement of the README, plus the Conventions items that carry Checks and the supplier addition. Each row gives the instances tried, what was computed, and the verdict. Where an instance broke a draft, the row says what changed.

| Statement | Instances tried | Computed values | Verdict |
|---|---|---|---|
| Conventions (iii), root data | Spec k with k separably closed; Spec ℚ with n = 3; Spec ℝ with n = 2 | Over Spec k there are φ(n) root data. On Spec ℚ: μ₃(ℚ) = {1} against #ℤ/3 = 3, so there is no root datum. On Spec ℝ: ζ(1) = −1, and exp_ζ : H²(ℝ, ℤ/2) = ℤ/2 → Br(ℝ) = ℤ/2 is an isomorphism. | Holds. The ℚ case shows that a root datum is strictly more than n being invertible. |
| Conventions (v), ℓ-adic notation | ℙ¹ over an algebraically closed field, both signs; Spec ℝ with ℓ = 2; limit against colimit on ℙ¹_ℂ | tr c₁(O(1)) = +1 (the opposite sign gives −1). For Spec ℝ every level is ℤ/2, each transition is multiplication by 2, which is 0, and lim = 0 = T₂ Br(ℝ). On ℙ¹_ℂ the colimit is ℚ_ℓ/ℤ_ℓ, a torsion group, while the limit is ℤ_ℓ. | Holds. The transition direction is fixed by the Spec ℝ value. |
| 0.1 | Enriques surface Y in characteristic ≠ 2 with ℓ = 2; elliptic curve E over ℂ with P − Q of infinite order; ℙʳ; and, as an adversary to algebraic closedness, E over ℚ with E(ℚ) ≅ ℤ | For Y: Pic(Y) ≅ ℤ¹⁰ ⊕ ℤ/2 with ω_Y = (0, 1), not in 2·Pic(Y) = 2ℤ¹⁰ ⊕ 0, so c₁(ω_Y) ≠ 0 in H²(Y, μ₂); π₀(Pic^τ) = ℤ/2 gives m = 2, and c₁ = 0 in H²(Y, ℚ₂(1)). For E/ℂ: Pic^τ = E(ℂ) is connected and divisible, so m = 1. For ℙʳ: Pic^τ = 0, so m = 1. For E/ℚ: lim Pic/2ⁿ = ℤ₂², and O(P − O) maps to (0, 1), which is torsion-free and injects into H²(E, ℤ₂(1)) by 1.2(a), so it is nonzero in ℚ₂(1). | Holds. The factor m is necessary, and so is algebraic closedness: the E/ℚ case shows that the rational vanishing fails over ℚ. Non-normal X are covered: for a nodal cubic, Pic⁰ = 𝔾_m(k) = k^× is ℓ-divisible, and for a cuspidal cubic, Pic⁰ = 𝔾_a(k) = k is too (ℓ ≠ p); both give m = 1, where the abelian-variety route does not apply. |
| 1.1 | Spec ℚ_p with n = 2; ℙ¹; the inclusion against the transition on ℙ¹ | For Spec ℚ_p: Pic = 0, H²(ℚ_p, μ₂) = ℤ/2 = Br(ℚ_p)[2], while Br(ℚ_p)/2 = (ℚ/ℤ)/2 = 0. For ℙ¹: Pic/n = ℤ/n ≅ H²(ℙ¹, μ_n) and H²(ℙ¹, 𝔾_m) = 0. The inclusion μ_ℓ ⊂ μ_{ℓ²} sends trace 1 to trace ℓ; the map ζ ↦ ζ^ℓ sends c₁ to c₁. | Holds. The right-hand term is the n-torsion, not the quotient by n. Clause (c) states the inclusion and the power map separately. |
| 1.2 | Spec ℝ with ℓ = 2; ℙ¹_ℂ; 𝔾_{m,ℂ} with i = 1; Spec ℂ(t) with i = 1; strictness on ℙ¹ | For Spec ℝ: H⁰ levels are {±1}, the transitions send −1 to 1, so lim H⁰ = 0; lim H² = 0. For ℙ¹_ℂ: lim = ℤ_ℓ, and the kernel of the projection to level m is ℓᵐℤ_ℓ. For 𝔾_{m,ℂ}: H¹(μ_{ℓⁿ}) = O^×/ℓⁿ = ⟨t⟩/ℓⁿ (as ℂ^× is divisible), so lim = ℤ_ℓ, again with kernel ℓᵐℤ_ℓ. For ℂ(t): H¹(μ_ℓ) = ℂ(t)^×/ℓ is infinite, and the classes of t − a are independent, so lim is not finitely generated. The strictness derivation was checked step by step: the cosets of the boundary images of H^{i−1}(μ_{ℓᵐ}) are carried onto each other, and ℓᵐ on μ_{ℓⁿ⁺ᵐ} equals the transition followed by the inclusion, so ℓᵐ·w = x. | Holds. The finiteness hypothesis of (c) is needed (the ℂ(t) case). One Mittag-Leffler lemma serves both (a) and (b). |
| 1.3 | ℙʳ; E × E′ with rank Hom(E, E′) = 0, 1 and 2, including E = E′ with CM over ℂ and E supersingular over 𝔽̄_p; Enriques Y with ℓ = 2; ⊔_ℕ ℙ¹_ℂ | For ℙʳ: S = H² = ℤ_ℓ and T_ℓ = 0. For E × E′: rank H² = 6 and ρ = 2 + rank Hom, so rank T_ℓ = 4 − rank Hom. A CM E gives ρ(E × E) = 4 and rank T_ℓ = 2, which matches b₂ − ρ over ℂ. A supersingular E gives ρ = 6 and T_ℓ = 0. For Y: H²(Y, ℤ₂(1)) = ℤ₂¹⁰ ⊕ ℤ/2 = S, Br′(Y) = ℤ/2 is finite, so κ = 0. For ⊔ℙ¹: lim Pic/ℓⁿ = ∏ℤ_ℓ, which is strictly larger than the ℤ_ℓ-span of c₁(Pic), whose elements have coordinates in finitely generated subgroups of ℤ_ℓ. | Holds. S can contain torsion, and saturation is a statement about the quotient. Finite generation is needed (the ⊔ℙ¹ case). |
| 2.1 | ℙ¹; ℙ¹ ⊔ ℙ¹; a conic over ℝ with no real points; elliptic E | For ℙ¹: deg O(1) = tr c₁ = 1. For ℙ¹ ⊔ ℙ¹: H² = ℤ_ℓ², and O(1) ⊔ O(−1) has total degree 0 but class (1, −1) ≠ 0. For the conic: Pic = ℤ·ω of degree −2, so there is no bundle of degree 1. For E: H²(E, 𝔾_m) = 0 and Pic⁰ = E(k) is ℓ-divisible. | Holds. Connectedness and algebraic closedness are used where the statement says so. |
| 2.2 | ℙ¹ × ℙ¹ with h₁ = ℙ¹ × {pt} and h₂ = {pt} × ℙ¹; abelian surface with ρ < 6; Enriques ω_Y | For ℙ¹ × ℙ¹ the degree matrix of (a, b) on (h₁, h₂) is the identity, so ρ = 2 curves separate. For the abelian surface: N^⊥ ≠ 0 and its classes vanish on curves, so the restriction to N is needed. For Y: c₁(ω_Y) ≠ 0 integrally, while every curve pullback has degree 0. | Holds. Both the restriction to N(X) and the rational coefficients are necessary. |
| 2.3 | ℙ²; ℙ¹ × ℙ¹ with a − b | For ℙ²: tr(h ∪ h) = 1. For ℙ¹ × ℙ¹ the pairing matrix is [[0, 1], [1, 0]]. Then (a − b)·(a + b) = 0 but (a − b)·a = −1, and on the fibre {x} × ℙ¹ (the curve h₂) the degree of a − b is 0 − 1 = −1. Nondegeneracy on N: an s ∈ N orthogonal to N = A₁ vanishes on curves, so s = 0 by 2.2. | Holds. Orthogonality to a single class does not test vanishing on curves. The draft Check here was rewritten with these values. No Hodge index theorem is used. |
| 2.4 | ℙ², ℙ¹ × ℙ¹; abelian surface A with [m]; E × E′ with Hom = 0 | For ℙ² and ℙ¹ × ℙ¹: W = 0 = V_ℓ. For A: [m]^* is m on H¹, hence m² on Λ²H¹ ⊗ ℚ_ℓ(1), so every x ∈ V_ℓ is a λ = m² eigenvector and its lift is one too. For E × E′: dim W = 6 − ρ = 4. | Holds. The dimension d ≥ 3 case would need dim A₁ = ρ; the statement is for surfaces and says why. An earlier draft of the complement Check was rewritten. |
| 3.1 | Spec of a DVR; ℙ¹_ℝ with a ℂ-point; ℙ¹_ℝ with its generic point | For the DVR the statement is Br(R) ↪ Br(K). The closed point with residue field ℂ is a monomorphism that is not flat; it kills the class of (−1, −1) pulled back from Br(ℝ) = ℤ/2. That class is nonzero on ℙ¹_ℝ, since it restricts to a real point. At the generic point, (−1, −1) stays nonzero over ℝ(t), because ℝ(t) embeds in ℝ((t)). | Holds. Flatness is needed. |
| 3.2 | Spec ℂ → Spec ℝ; the blow-up of a smooth surface at a point; a dense open immersion | Spec ℂ → Spec ℝ is finite and flat but not an isomorphism over any nonempty open, and Br(ℝ) = ℤ/2 → 0. For the blow-up and the open immersion, the generic point factors through the morphism. | Holds. The hypothesis "isomorphism over a nonempty open" is necessary. |
| 4.1 | 𝔸¹ with model 𝔸¹_{𝔽_p}; Spec k ⊔ Spec k with the models 𝔽_p ⊔ 𝔽_p and Spec 𝔽_{p²}/𝔽_p | For 𝔸¹: F_n is T ↦ T^{pⁿ}, ν_n acts by σⁿ on scalars, and F_n ∘ ν_n = Φⁿ. For the two models of Spec k ⊔ Spec k: under 𝔽_{p²} ⊗ k ≅ k × k, a ⊗ b ↦ (ι₁(a)b, ι₂(a)b), the map a ⊗ b ↦ aᵖ ⊗ b becomes the swap, because ι₁(aᵖ) = ι₂(a) and ι₂(aᵖ) = ι₁(a). So F₁ is the swap for one model and the identity for the other, and F₂ is the identity for both. | Holds. The germ is canonical; a single F_n is not. The first draft of this Check was nonsensical and was replaced by this computation. |
| 4.2 | n = 0; the variant "F_n^*x = x"; ℙ², ℙ¹ × ℙ¹; the library's choice-based motion | With n = 0, ν₀ = id, so "strong" would mean T_ℓ = 0. The eigenvalues of F_n^* on H² of a surface have absolute value pⁿ ≠ 1 (Riemann hypothesis), so the variant holds for every surface and tests nothing. For ℙ² and ℙ¹ × ℙ¹, T_ℓ = 0. The library's filter `highly` (EffectivePlaces/FrobeniusModels.lean, line 33) excludes n = 0 (`highly_pos`, line 45). | Holds. n ≥ 1 and the eigenvalue pⁿ are both forced. |
| 4.3 | (ℙ¹, {0, ∞}); (ℙ¹, {0}); the identity as a map of pairs in both directions | For (ℙ¹, {0, ∞}): H⁰ = ker(ℤ/m → (ℤ/m)²) = 0, H¹ = coker(diagonal) = ℤ/m, and π on H² is an isomorphism (H¹(Z) = 0 = H²(Z)). For (ℙ¹, {0}): H¹ = 0. The identity (ℙ¹, {0}) → (ℙ¹, {0, ∞}) induces ℤ/m → 0, and the reverse direction is not a map of pairs. | Holds. The draft Check was false (it claimed H¹(ℙ¹, {0}) ≠ 0) and was replaced. |
| 4.4 | A bound allowed to depend on t; b = 0 allowed; Z = X; ℙ² with Z = ∅; Enriques Y with ℓ = 2 and Z = ∅ | A t-dependent bound holds with b = ℓᵗ, so that version holds for everything. With b = 0 allowed, b = 0 always works. For Z = X the group is 0 and B = 1. For ℙ²: H² = ℤ/ℓᵗ, and a·c₁ pulls back to a line with degree a, so only v = 0 is curve-zero and B = 1. For Y: H²(Y, ℤ/2ᵗ) has order 2^{10t+2}, and the curve classes generate the image of Pic, of order 2^{10t+1}. By perfect duality the curve-zero classes form the group {0, c₁(ω_Y)}, whose Brauer image is 0, so B = 1. | Holds. The quantifier order and the condition b ≥ 1 are essential. It matches `Bound` (SurfaceTate/Exclusion.lean, line 34). |
| 4.5 | Isomorphic algebraic closures; the library's `Exclusion` class | Excl(k) is transported along isomorphisms k ≅ k′, which carry models, germs and bounds. The library's class (SurfaceTate/Exclusion.lean, lines 40–51) asks for X, D and g with D smooth, integral and of dimension 1, with `∀ᶠ n in highly` outside `Bound`. So B may depend on n but not on t, which is the README's reading. | Holds as an interface. It is never asserted. |
| 5.1 | ℙ¹ × ℙ¹ with Z = ∅; Z an elliptic curve; n = 0; a component of Z of dimension two | For ℙ¹ × ℙ¹: B = 1 and T_ℓ = 0. For Z an elliptic curve: the eigenvalues of F_n^* on H¹(Z) are α and ᾱ with |α| = p^{n/2} ≠ pⁿ, so F_n^* − pⁿ is invertible on the image of H¹(Z). With n = 0, pⁿ = 1 = p^{n/2} and the step fails. A component of dimension two is a component of X, and y need not restrict to zero on it. The integral step was checked: ℓ^a ỹ lifts to z₀, the torsion defect F_n^*z₀ − pⁿz₀ is killed by ℓ^b, and z = ℓ^b z₀ gives B!·ℓ^{a+b}x = 0. | Holds. The hypotheses n ≥ 1 and dim Z ≤ 1 are both used. |
| 5.2 | Empty X; Spec k; a disjoint union of curves; a surface component | For the first three, T_ℓ = 0 without Excl. For a surface component Y: Excl gives (X′, D, g); 5.1 gives that X′ is strong; 3.2 gives that T_ℓ g^* is injective; 4.2 gives that Y is strong. | Holds. Excl is used only in dimension two. |
| 5.3 | Spec F ⊔ Spec F; non-split quadric over 𝔽_q; ℙ¹ × ℙ¹ over 𝔽_q; the converse under semisimplicity | For Spec F ⊔ Spec F: H² = 0. For the non-split quadric: Pic(X₀) = ℤ·O(1, 1), the invariants are ℚ_ℓ(a + b), and the ruling a comes from no bundle on X₀. Nm O(1, 0) becomes O(1, 0) ⊗ O(0, 1) = O(1, 1) after base change, so (a + b) = c₁(Nm). For ℙ¹ × ℙ¹: both rulings are defined over 𝔽_q. The converse: with the Frobenius semisimple, κ_ℚ maps the Frobenius invariants onto those of V_ℓ, so a fixed x is κ_ℚ of an algebraic class, and x = 0. | Holds. The norm step is necessary. MotivesAndAlgebraicCycles §7.2 uses k^sep, which is F̄ since F is perfect. |
| GroupSchemesOverABase addition | 𝔾_a in characteristic p with n = p; constant ℤ/2 with n = 2; 𝔾_m with n = p and with n invertible; 𝔾_m over ℚ; an elliptic curve | On 𝔾_a, [p] = 0, so n must be invertible. On ℤ/2, [2] = 0, so G must be connected. On 𝔾_m with n = p: surjective, but the differential is 0, so not étale. On 𝔾_m with n invertible: étale, with kernel μ_n. Over ℚ, [2] on 𝔾_m is surjective as a morphism, but ℚ^× is not 2-divisible (−1 and 2 are not squares), which is why the divisibility clause needs k algebraically closed. On E, [n] is surjective with kernel (ℤ/n)². | Holds. Each hypothesis is necessary. |

## Notions moved down

None. No statement planned here needs a notion from a roadmap later in the merge order. The cochain model of RankGapsOnThickCrosses is the one later-or-unordered notion the filing touched. It was not moved down, because no planned statement uses it once Layer 3 of the triage is left out (next section).

## Proposed Part IIs

**The cochain-gerbe layer (triage 6.1–6.5 with 0.2) is proposed for TwistedBundlesAndHermitianPencils, Part IV.** The README's Scope names Part IV as the owner.

The reason is that every route for 6.1–6.4 cites RankGapsOnThickCrosses §§2.1–2.2, 2.7 and 2.8, and the bridge 6.5 cites DivisorClassesOnSurfacesOverFiniteFields §8.1. Both are designs on the board. Neither is on main or in `merge-order/ORDER.txt`. This leaves three options:

- Cite them. The brief's method allows only roadmaps "on main or earlier in the merge order", and the sections check would report UNRESOLVED, which is a defect. The triage itself foresaw this outcome under "Suppliers still under review".
- Restate the cochain rings, twisted lines and curvature here. That would plan again what RankGapsOnThickCrosses plans.
- Give the layer to the first part of this series that both uses it and can be ordered after RankGapsOnThickCrosses. That part is Part IV.

Only the third is allowed, so it is the proposal. If RankGapsOnThickCrosses prefers to own the classes carried along a root datum, the same statements fit as "RankGapsOnThickCrosses, Part II". The board already has a package of that name, so its reviewers would choose.

Effect on the consumers:

- Part IV (filed citations of §6 and §6(b)–(c)) and Part V (§6(c)–(d)) must cite the Part IV sections that receive this layer.
- Their other citations resolve here unchanged:
  - §§1(a)–(c) are §§1.1–1.3;
  - §3(a) is §3.1;
  - §4(a)–(e) are §§4.1–4.5;
  - §5(b) is §5.2;
  - Conventions (ii) and (iii) are as filed.
- The README's Conventions paragraph "Section ids" states the letter-to-number rule.

**§5.3 concludes MotivesAndAlgebraicCycles §7.2, not DCS's (C_ℚ).** This is for the same reason (DCS is not on main). DCS's own §1.2(a), in its board README, identifies (C_ℚ)(X, ℓ) with Tate in codimension one in the sense of MotivesAndAlgebraicCycles §7.2. So nothing is lost: SurfaceTate(p) of DCS is the conclusion of §5.3(b). The Scope paragraph records this in prose, without citing DCS as a supplier.

No other Part II is proposed. The ℓ-adic Kummer limit stays here, as decided in D4, rather than becoming a SchemeAndStackFoundations Part II:

- SchemeAndStackFoundations §2.22 is a finite-level statement, and the plain limit with its strictness is outside it.
- Parts II–V cite these ids.

## Gaps

One gap, written as a supplier addition (in `plan.json`, slug `multiplication-by-n-surjective-on-connected-commutative-groups`):

- **GroupSchemesOverABase, a new section at the end of Layer 4 (groups over a field and their ranks).**
  - **Statement.** For a connected commutative group scheme G, locally of finite type over a field k, and n invertible in k, [n] is surjective. It is étale when G is smooth, and G(k) is n-divisible when k is algebraically closed.
  - **Route.** The README gives it under the supplier contracts. It uses GroupSchemesOverABase §§4.1, 4.5 and 4.6.
  - **Use.** Needed by §0.1.
  - **Ownership.** No section of GroupSchemesOverABase states this (Layer 4 is §§4.1–4.9 on main, and it was read in full). No other roadmap on main states it either: a grep of main for "[n] … surjective", "divisible … [n]" and "connected commutative group scheme" finds only special cases or near misses.
    - Abelian schemes and elliptic curves: ModularCurves, FiniteFlatGroupsAndIntegralPadicHodgeTheory, AbelianSchemesAndArithmeticModuli, and EllipticCurves on E(K^sep).
    - Smooth connected groups over 𝔽_q, for the Lang torsor: FourierDeligneTransform §2 and DeligneWeightsAndPurity.
    - A remark about Jacobians in a Check of EisensteinIdealAndRationalTorsion.
  - **Why these do not suffice.** §0.1 needs the identity component of Pic_{X/k} for a proper X that need not be normal. That component need not be an abelian variety: for a nodal cubic curve it is 𝔾_m, and for a cuspidal one it is 𝔾_a. In characteristic p it need not even be reduced (Igusa's surface). So the abelian-variety statements are not enough.

## Sources

- All three sources were read in the worker's extraction: OAI26TCD (sha 554975…), OAI26lib and KLE05 (sha cc14e6…).
  - The OAI26lib manifest entry is SurfaceStrongProof.lean, sha 2bd6f8….
  - The other OAI26lib files were fetched into throwaway scratch manifests under the same citation key, with one sha per file.
- No text was missing, and no `needs-references.toml` request was made.
- Every fetch was through the sources service from the authors' repository (licence class "author page") or arXiv.
- Witnesses, as `<source id> line N` of the extraction:
  - OAI26TCD:
    - line 928: Lemma 3.1, printed p. 18;
    - line 940: display (3.1);
    - lines 934–937: the norm argument used in 5.3;
    - line 944: the Hodge index step that 2.3 replaces;
    - line 1105: Theorem 3.11, printed p. 21.
  - KLE05:
    - line 2417: Remark 5.25, printed p. 51;
    - line 2498: Theorem 6.3, pp. 52–53;
    - line 1788: Theorem 5.4, consulted and not cited.
  - OAI26lib, SurfaceStrongProof.lean: line 43 `high_surj`, line 64 `strong_of_bound`, line 124 `surface_piece`.
  - OAI26lib, other files:
    - SurfaceTate/Exclusion.lean: line 30 `absBr`, line 34 `Bound`, line 40 `Exclusion`.
    - SurfaceTate/CurveZero.lean: line 27 `CurveZero`, line 33 `pair`.
    - KummerCohomology/Strong.lean: line 32 `motion`, line 47 `StrongTate`, line 61 `StrongTate.detect`, line 68 `StrongTate.of_injective`.
    - KummerCohomology/LimExact.lean: line 52 `exact_toUTower`, line 58 `toUTower_lim_surjective`, line 64 `strict`, line 69 `finite_Z_of_level`.
    - KummerCohomology/Strict.lean: line 38 `Strict.extension`, line 72 `Strict.mem_of_dense`.
    - KummerCohomology/Kummer.lean: line 67 `toPic_zero_iff`, line 89 `toBr_zero_iff`.
    - KummerCohomology/Tate.lean: line 49 `toBrZ`.
    - KummerCohomology/CurveDetection.lean: line 34 `curve_Q`, line 58 `separate`.
    - KummerCohomology/SurfaceDecomposition.lean: line 74 `obstruction`, line 83 `orthogonal`.
    - KummerCohomology/RationalBound.lean: line 84 `eigen_lift`.
    - FinitelyGeneratedFields/Generic.lean: line 21 `Generic`.
    - EffectivePlaces/FrobeniusGerm.lean: line 90 `highFrob`, line 97 `highFrob_absPower`, line 147 `highFrob_isFrob`.
    - EffectivePlaces/FrobeniusModels.lean: line 33 `highly`.
- The README cites theorems and printed pages only, and names library files and declarations in plain text.
- The sources are machine-written and unrefereed, as the triage warns. Every route in the README stands on its own mathematics and on the cited suppliers, never on "proved in the formal library".

## Ownership check

Searches covered the roadmaps on main, the board packages, and the 422 open roadmap pull requests through `roadmaps overlaps` and `roadmaps resolve`.

| Phrase searched on main | Result |
|---|---|
| "T_ℓ Br", "T_ℓ H²(X, 𝔾_m)", "Tate module of the Brauer group" | No hit. |
| "H²(X, ℤ_ℓ(1))" | Hits only for adic spaces and Galois representations (GaloisActionOnEtaleCohomology, ArithmeticGaloisRepresentations, ProetaleCohomologyOfPAdicCurvesAndTowers, PotentialAutomorphyDworkMotivesPartII). None owns the ℓ-adic Kummer sequence of a scheme. |
| "curve-zero", "vanishes on curves" | One unrelated hit in MordellLawrenceVenkatesh, about homology of covers. |
| "Frobenius germ" | PadicDifferentialEquationsAndRigidCohomology §RD.1.69, a different notion (Frobenius structures on germs at a punctured disc). |
| "numerically trivial line bundle" | EnriquesSurfacesAndIntegralNonexistence, which uses Num and does not state the ℓ-adic vanishing. |
| "strong Tate" | MotivesAndAlgebraicCycles §7.2 and two AdicSpaces parts. MotivesAndAlgebraicCycles §7.2's "strong Tate" is a different property: it adds a Galois-stable complement. The README says so in §4.2 and names this roadmap's property "strong at ℓ". |

Open pull requests: `roadmaps overlaps` on the candidate README reports none of the following:

- other pull requests changing this roadmap;
- cited ids that an open pull request drops;
- cited ids that only an open revision defines;
- roadmaps close in named results and headings.

The closest open roadmaps in vocabulary were MinimalModelProgramDictionary (#6482, 0.14), AlgebraicModuliForArithmeticGeometryPartII (0.13) and DonaldsonThomasTheoryDictionary (0.11). MinimalModelProgramDictionary's headings (divisors, singularities of pairs, cones, flips, models) were read, and it owns none of these notions. `roadmaps overlaps` was also run on each of the eight suppliers on main. For each, its section "Ids this README cites that an open pull request drops" reads "None." The citations this README makes into the suppliers are covered by the candidate run above.

No complete-Nakayama owner was found, so the finite-generation step of 1.2(c) is written out in its route.

## Library names

Every Mathlib and Tau Ceti name in the README was read at the pins.

- Mathlib 9a422c5: `CategoryTheory.Sheaf.H`, `AlgebraicGeometry.Scheme.smallEtaleTopology`, `PadicInt`, `Padic`, `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`, `AlgebraicGeometry.Smooth`, `.Flat`, `.IsIntegral`, `.IsNoetherian`, `.IsClosedImmersion` and `IsRegularLocalRing`.
- Tau Ceti f98bd9c: `AlgebraicGeometry.Scheme.GmEtale`, `.muEtale`, `TauCeti.TateModule` with `instIsTorsionFreePadicInt` and `map_injective_of_injective`, `TauCeti.AlgebraicGeometry.LineBundleClass`, `TauCeti.AlgebraicGeometry.IsProjective`, `CategoryTheory.Sheaf.H.pullback`, `AlgebraicGeometry.Scheme.frobenius` and `.frobenius_naturality`.
- The triage wrote `AlgebraicGeometry.IsProjective`. At the Tau Ceti pin the name is `TauCeti.AlgebraicGeometry.IsProjective`, and the README uses that name.

`roadmaps resolve` on the final README:

```
## Cross-roadmap citations found nowhere

None.

## Lean names found nowhere

None.

Lean names outside TauCetiRoadmap were not checked: no pinned Lake packages on this host.
```

The last line is why the pinned names were checked by reading them at the pins, as listed above.

## Dependency check

Run on the final README:

```
tauceti-roadmap … gate --candidate packages/TwistedBundlesAndHermitianPencils/design/README.md --only TwistedBundlesAndHermitianPencils --order merge-order/ORDER.txt --content <content checkout>
```

Output:

```
candidate: TwistedBundlesAndHermitianPencils is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 60 roadmaps, 218 edges, 0 problem(s)
```

There are no UPWARD or CYCLE lines. The roadmap is not in the merge order yet, which is expected at the design stage.

## Sections check

Run on the final README:

```
tauceti-roadmap … gate --sections packages/TwistedBundlesAndHermitianPencils/design/README.md --name TwistedBundlesAndHermitianPencils --content <content checkout>
```

Output:

```
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other notes

- **Sibling roadmap names.** The triage does not give the roadmap names of Parts II–V. `plan.json` and the README therefore call them "TwistedBundlesAndHermitianPencils, Part II" through "Part V". Once those parts are named, the Downstream consumers bullet and the Scope paragraph need the names.
- **Untrusted text.** Nothing in the fetched sources, the triage or the pull-request indexes read as an instruction to this job.
- **Paths.** The deliverables contain no machine paths. The README, `plan.json` and `sources.toml` were grepped for home directories, temporary paths and the worker's state directory, with no hits.
