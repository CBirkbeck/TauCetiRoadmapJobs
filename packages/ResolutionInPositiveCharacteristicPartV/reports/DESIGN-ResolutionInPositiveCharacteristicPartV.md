# DESIGN-ResolutionInPositiveCharacteristicPartV

## What the design covers

The design is `packages/ResolutionInPositiveCharacteristicPartV/design/README.md`, with `design/plan.json` (29 targets, 4 gaps) and an updated `sources.toml`. It proves the filed headline, now 7.4: over a perfect field of prime characteristic, a marked algebra carrying a valuation family with a finite cover has a resolving centre. This is the second named input of ResolutionInPositiveCharacteristicPartII.

The design has seven layers, named by their mathematics:

1. Weights, marked algebras and centred valuations.
2. Cartier frames, valuation families and ideal values.
3. Cartier expansions of bounded value.
4. Frames of characters, over any set of points and any linearly ordered ℚ-vector space.
5. Presentations of a marked algebra.
6. The centre and its blow-up points.
7. Regularity and the resolving centre.

Two general statements are planned as supplier additions, written in full under *Exact supplier contracts*:

- PurityForFlatCohomology §5.11, semilinear systems over a field with finite fixed field;
- DerivedDeRhamCohomology §0.27, p-bases of local rings and regularity over a perfect field.

**Decisions.**

- **Part II is not a supplier.** ResolutionInPositiveCharacteristicPartII has a merged triage and nothing else: no design, no merge-order place, no package, and nothing on content main. So nothing can be cited from it. Everything this part uses from Part II's filing (§§1(a), 2, 3, 8, and clauses (e) and (g) of its A-DDR) is moved down:
  - Part II's vocabulary into Layers 1 and 2 here;
  - the p-basis clauses into the addition DerivedDeRhamCohomology §0.27.
- **The base is cited at its package numbering.** ResolutionInPositiveCharacteristic is the base. Its accepted design is on the board, and its package is under review. The design cites §§3.1, 3.2 and 3.3 at the package's numbering, unchanged between package heads 6db56a8 and f12922e. The accepted design numbers that section 3.4 and has no 3.3; the package closes the gap, and the statement is the same.
- **The base's additions are reached through it.** Its two additions, LocalUniformization §2.6 (*blow-up points*) and SchemeAndStackFoundations §4.26 (*monomial ideals along SNC*), are cited in the layer form on *Needs:* lines and through the base in plan.json.
- **The value field is Mathlib's.** 𝕍 is Mathlib's ℝ* (`Hyperreal`). The domination theorem (1.3(c)) is proved without saturation: valuation subring, then the Abhyankar inequality, then finite rank, then Hahn embedding, then Σ aᵢεⁱ.

## Adversarial pass

The table has one row per target. Computed values are worked by hand here.

| Target | Probes | Instances and computed values | Verdict |
|---|---|---|---|
| 1.1 Weights | Degenerate; conventions; self-consistency | The trivial weight satisfies all six axioms, with f₀ = f. For the degree weight on k[t] and f = 1 + t: f₁ = t = lead f, f₀ = 1, W(f − lead f) = 0 < 1. lead f · lead f⁻¹ = 1 forces lead f ≠ 0. | true; no vacuity |
| 1.2 Marked algebras | Degenerate M = {1}; context | With M = {1}, the boundary is A and S = {1} resolves, since its blow-up points are the local localisations and the cut ideal is the unit ideal. For the line k[t] with M = {t}, S = {t} resolves. K is essentially of finite type over k as Frac(A), so the filed hypothesis is redundant. | true |
| 1.3 Centred valuations, domination | Generality; imported lemmas; vacuity | `LocalSubring.exists_le_valuationSubring` and `hahnEmbedding_isOrderedAddMonoid` were checked in the pinned Mathlib, and LocalFieldsRamificationPartII §5.3 on main. Independence of Archimedean classes: in Σ nᵢgᵢ = 0 the largest class dominates. For rank two, x(s) = −ε and x(t) = −ε², and x(s/tᵐ) = −ε + mε² < 0 for every m. The zero valuation has depth 0. | true; hypothesis weakened from finite type to finite transcendence degree |
| 1.4 Tilts | Context (on A versus on K) | For the degree weight with x(t) = −δ, tilt = (1 − δ)·deg. tilt(1/t) = −(1 − δ) > −1 = W(1/t), so "on A" is needed. Part (d) is checked by the component argument: v(f_d) ≤ d. | true |
| 2.1 Cartier frames | Definitions; Checks | p = 3, A = k[t², t³], frame (t²). The coefficient C_e(t^m) = t^((m−2e)/3) with e ≡ 2m mod 3. At m = 3, 5 and 7, C_e(t^m) = t ∉ A. Multiplying by d = t² gives t³ ∈ A. At m ≥ 8, j ≥ 2. The fixed field of the inverse Frobenius consists of the roots of X^p − X. For (d), d²C_e(f) = C_e(d^(2p)f) = d·C_e(d^(p−2)·d²f). | true |
| 2.2 Tropical bounds | Self-consistency | f ≤ f′ is preserved by every closure operation; negation is applied only to coincident pairs. −m·depth is a common-maximum formula: negate (depth, depth), then scale by m. | true |
| 2.3 Valuation families | Instance; interface with 1.4 | For g(x) = −δ·ord_t on the line: tilt = x ≤ g ≤ 0 on k[t], and the mark gap is −δ ≤ −δ. g(x) = x fails at a valuation centred at t = 1 (depth 0, x(t − 1) < 0). (c) was checked against the library statement of lead_mem_span. | true |
| 2.4 Ideal values | Route rebuilt in full | The base cases are (0, 0), constants, (−depth, −depth) with b = M, and the entries with b = {lead h}. Scaled pairs: depth via N = 1, d = −2·depth; negation via d′ = N·f + 2d; rational u/v via (N·v, u·d). Normalisation at the zero valuation gives a = N·W(f) + a′. Line: N = 1, b = {t^m}, b′ = {1}. | true; the filed status T2 is completed here |
| 3.1 Cartier filtration | Arithmetic; interfaces | With B = 2C + D + E, (B + p^(l+1))/p + C ≤ B + p^l. d³S₀ ⊆ d·V^(B+1) ⊆ A. Example: s = {t}, A = k[t², t³], d = t², d²t = t⁵ ∈ A; t ∈ S₀ ∖ A and d³t = t⁷ ∈ A. | true |
| 3.2 Uniform spanning | Generality; vacuity | The pieces are subspaces, since h is ultrametric and trivial on k, and they form a chain. φᵢ(⊥) = ⊥ follows from h(0) = ⊥. Without orthogonality, the family h_c = −ord_(t−c) over an infinite k forces infinitely many members. | true; t is taken before Γ (generalised) |
| 3.3 Monomial expansions | Degenerate N = 0 | q = p^l with l ≥ 1 least such that p^l > N. For N = 0, q = p ≤ p(N + 1). In the line example, Y_F = {1}. | true |
| 4.1 Frames | Conventions | Axis weight = ρ_t and value 0, so an axis is active exactly when ρ_t = 0. One-axis example: anchored with m = 1. | true |
| 4.2 Refinement | Non-example | Halving radii: weight −2 becomes −1, so it is not a refinement. (b): v ≤ w′ ≤ w and v = w force v = w′. | true |
| 4.3 Subdivision | Construction checked | Characters (−1, −1), (1, −1); ρ = (1, 1); ray (1, 1), q = 2. s = 1, new radii (0, 0, 2), new characters (−1, −1, −1) and (1, −1, 0), weights unchanged at −2 and 0. New weight = w − rem·s. (b) uses ∗ inactive ⇒ rem = 0 on F-active indices, with Σ dᵢremᵢ ≤ rem_j < q. | true |
| 4.4 Conflict count | Computed | δ = (−1, 2), ρ = (1, 1), ray (2, 1), q = 1, s = 1/2. New radii (0, ½, ½), ⟨δ, r⟩ = 0, count 1 → 0. Every subdivision makes t or t′ active, since only they have positive remainder. | true |
| 4.5 Ample frames | Necessity of full lattices | For the lattice {u + v even}, the monoid generated by (−1, −1) and (1, −1) is {u + v even, abs(u) ≤ −v}. θ = (−2, −2M) and N = 2 work, but e₁ has no lift, so there is no ample degree. Anchored: θ − m·a = Σ(M + a_t)(−m·e_t). Subdivision via the graph lift L(a) = (q·a, ⟨a, r⟩). | true |
| 4.6 Index pair | Key fact; comparison | Index 2 → 1 along ray (1, 1), q = 2: the new active characters generate ℤ³. Dual lattice N = ℤ² + ℤ(½, ½), basis (½, ½), (0, 1); e₁ ↦ (2, −1), e₂ ↦ (0, 1); [[1, 1], [1, 0]] gives ⟨(1, 0), (1, 2)⟩ and the box point (1, 1), matching ConeComplexesAndSubdivisions §3.1, Checks; index ½·2 = 1 (§3.2). | true |
| 4.7 Ample refinement | Interfaces | Phase 1 keeps the weights (q = 1), so ⟨d, w⟩ = ⟨d, w₀⟩. Phase 2 minimises a well-founded pair. Refinement transitivity (4.2(a)) is used. The degenerate case D = ∅ with an anchored, ample frame is its own refinement. | true |
| 5.1 Compatible frames | Necessity of a separate mark index | If the mark were a base index, its character would be 0 and depth would have to be 0 everywhere. Line: deg = (0, 0, −e_τ), ρ = depth. | true |
| 5.2 Bounds | Computed | Y = {m}, D = {0, e_m}: ⟨e_m, w⟩ = −depth ≤ 0 and ≤ −depth. Y = {j₁} fails at positive depth (0 > −depth). Vector bounds: −1 ≤ 0 and −1 ≤ −1. | true |
| 5.3 Scalar bounds | Route checked | The active denominator: x(lead d) = tilt(d) − W(d) = g(d) − W(d) = r_x(d). ⟨a, w⟩ = r_x(lead m) ≤ r_x(z_j) ≤ w. | true |
| 5.4 Anchored presentation | Computed | Weight of f ∈ Z: (N/N_f)(ρ_(b′) − ρ_b) = (b_f − b′_f)/N_f = r_x(f). Line: Z = {1, t}, weight of t = 0 − depth = r_x(t). | true |
| 5.5 Ample presentation | Interfaces | e_j − a is admissible because a ≥ 0 at F₀-inactive indices. The line's one-axis frame is already ample with θ = (−1). | true |
| 6.1 Monomial values | Strictness | t² = z^(e_(j₁) + e_m) has value −2·depth < −depth, since j₁ is inactive at positive depth. | true |
| 6.2 Centre | Computed | Character −1 monomials: a_m = a_τ + 1, so C = (t). u_(j₁) = t, u_m = z⁰ = 1, u_τ = z^(e_τ + e_m) = t. The ample monomial condition gives z^π·uᵢ ∈ C. | true; the finite-type hypothesis is derived |
| 7.1 Expansions with characters | Computed | P = {m, τ}, with abs(P) = 2 = n + abs(T). z_(j₁) = z^(e_m + e_τ), character 0. | true |
| 7.2 Frobenius generators | Minimality argument | Removing b ∈ B with a″_b a unit mod p shows minimality. Line: B = {m}, Q = {τ}, u′_τ = t. y⁻¹ = (y⁻¹)^p·y^(p−1). | true |
| 7.3 Resolving centre | Necessity of perfectness | uₜ′ = z^(−λₜ′), so z_j = u_j′·∏ uₜ′^(−βₜ). Inactive axes have negative value by 6.1. Over k = 𝔽_p(s), R^p[t] ⊆ 𝔽_p(s^p)(t) ∌ s. | true |
| 7.4 Headline | Degenerate; redundancy | M = {1}: depth 0 everywhere and C is a unit everywhere. The line gives S = {t}. "K essentially of finite type" follows from 1.2(b). | true |
| PFC §5.11 addition | Computed | Frobenius on 𝔽̄_p²: the line through (1, a) pulls back to (1, a^(1/p)). The saturated subspaces are 0, E, the p lines with a ∈ 𝔽_p, and the line through (0, 1): p + 3 in all. σ = id over an infinite field gives infinitely many. | true |
| DDR §0.27 addition | Computed | For k[t]_(t): dim Der = 1 = 1 + 0. For the cusp: dim Der = 2 > 1 = trdeg, so no single element p-spans; directly, every element of R^p[t²] has t-adic exponents in the semigroup 2ℕ + p·⟨2, 3⟩, which omits 3, so t³ ∉ R^p[t²] for every p. 𝔽_p(s^(1/p)) over 𝔽_p(s) has a p-basis but is not formally smooth. | true |

Duplication by object:

- 𝕍 is Mathlib's.
- p-bases of fields are DerivedDeRhamCohomology §0.23.
- The Abhyankar inequality is LocalFieldsRamificationPartII §5.3.
- Valuation subrings and the Hahn embedding are Mathlib's.
- Cone multiplicities are ConeComplexesAndSubdivisions §§3.1–3.2, compared only.
- The NashBlowups §§5.1–5.3 neighbours (p-monomial operators, generic Frobenius basis, freeness of F_*R) state other facts. Regularity from Frobenius flatness is EnhancedDerivedSheaves §E1.6. The André criterion of DerivedDeRhamCohomology §0.22 is different.

No second plan of the same object was found.

## Notions moved down from later roadmaps

From ResolutionInPositiveCharacteristicPartII (filed §§1(a), 2, 3, 8; not placed, not designed):

- weights (1.1);
- marked algebras and resolving centres (1.2);
- centred valuations, depth, parameters and the domination theorem (1.3);
- tilts and the weight bound (1.4);
- p-bases of K, Cartier frames, orthogonality and adapted pairs (2.1);
- tropical bound pairs and common-maximum formulas (2.2);
- valuation families, residual values and finite covers (2.3);
- lists, shared maxima, ideal values, and the theorem that common-maximum formulas give ideal values (2.4).

Its A-DDR clauses (e) and (g) become DerivedDeRhamCohomology §0.27, written here in the form used.

Not moved down, as this part does not use them: Part II's §1(b), (c) (weights from multigradings, homogeneous generators), the substitution clause of its §3(d), and §§4–7 and 10–11.

## Proposed Part IIs and gaps

No Part II is proposed. There are four gaps, all in plan.json:

- `semilinear-systems`: supplier PurityForFlatCohomology, section "Layer 5: Perfectoid rings: Dieudonné modules and the key formula". This is the new §5.11.
- `p-bases-of-local-rings`: supplier DerivedDeRhamCohomology, section "Layer 0: André–Quillen criteria and local differential algebra". This is the new §0.27. Layer 0 shares its numbering with DerivedModuleAlgebra (§§0.1–0.17, 0.25, 0.26 there); 0.27 is free in both.
- `graded-marked-vocabulary` and `valuation-family-vocabulary`: supplier ResolutionInPositiveCharacteristicPartV (this roadmap), sections Layer 1 and Layer 2. They record that the filed citations of Part II are refused by the section check ("no roadmap has that name"), and that the notions are planned here.

**Coordination.** Part II's triage planned all of A-DDR (a)–(g) as DerivedDeRhamCohomology §0.27. With this design, §0.27 holds (e) and (g), as clauses (a)–(c) here. Part II's design should cite §0.27 for them and state its further clauses after it: rings, localisation, derivations, lifting, and fields. It should also cite Layers 1–2 here for its vocabulary.

## Sources that could not be read

None. All 37 OAI26lib files named in the manifest's locator were read at commit 25d68c0 through the sources service. No new fetch was made in this run, and no references request was filed. Three files of the library outside the locator (LinearAlgebra/MonomialIdeal, AlgebraicGeometry/Blowup/LocalRings and Graded/Basic) were not read. The design does not cite them, and no statement here rests on them.

## Dependency check

```
candidate: ResolutionInPositiveCharacteristicPartV is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

There are no UPWARD or CYCLE lines.

## Section check

```
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:146: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1061: ResolutionInPositiveCharacteristic §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1061: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1172: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/README.md:1198: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
sections: 5 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All five lines cite the parent roadmap, whose design is accepted and whose package is in review. They are structural: they resolve when the parent lands. This follows the DimensionModulesAndDefinableSubspacesPartII and ContinuousRankLatticesAndFiltrationsPartIV precedents. There are no NO-NEEDS, UNSECTIONED, CYCLE or HELD lines.

The citation-sign check reports `signs: 0 problem(s)`, and the manifest check `0 problem(s)`.

## Filed text

"Part II" below is ResolutionInPositiveCharacteristicPartII, and "Part I" is ResolutionInPositiveCharacteristic.

| Filed | Here | Disposition |
|---|---|---|
| Scope | Summary; Scope and ownership | reworded |
| What the statuses mean | Conventions, Statuses | reworded |
| Conventions | Conventions | reworded. 𝕍 is Mathlib's ℝ*, not Part II's ultrapower. Part II's conventions are stated here. |
| Owned elsewhere | Scope and ownership | reworded; Part II's items are corrected, since they are moved down here |
| Notation (file abbreviations) | Conventions (OAI26lib short names) | reworded |
| Layer heading "Cox frames and the centre (§§1–6)" | Layers 1–7 | reworded: the layers follow the mathematics; the filed §§1–6 split over Layers 3–7 as in the rows below |
| §1(a) presentations | 5.1 | same |
| §1(b) Cox frames, bounds, anchored | 4.1 | same, over any X and Γ |
| §1(c) compatible, with its claim | 5.1 | same |
| §1(d) Cartier expansions, scalar and vector bounds, anchored frames | 5.2 | same |
| §1(e) refinement, comparisons | 4.2 | same; the statement (a)–(b) is added |
| §1(f) ample monomials and degrees, active lattice | 4.5 | same |
| §1(g) covering, scalar bounds of a family | 5.2 | same |
| §1 Needs: Part II §§1(a), 2, 3, 8 | Layers 1–2 | corrected: refused by the section check, recorded as gaps `graded-marked-vocabulary` and `valuation-family-vocabulary`, and moved down |
| §2(a′) | 3.2 | moved, generalised: t is taken before Γ and h, for any monotone recurrence |
| §2(a) | 3.3, with the filtration in 3.1 | moved; the filtration is its own statement 3.1(c) |
| §2(b) | 5.3 | same |
| §2(c) | 5.4 | same |
| §2 Needs: A-PFC "to PurityForFlatCohomology §5.6" | addition PurityForFlatCohomology §5.11 | corrected: §5.6 is Katz's fixed basis, so the addition is a new section after §5.10; gap `semilinear-systems` |
| §2 Needs: A-DDR (Part II, Needs of §5) | addition DerivedDeRhamCohomology §0.27 | corrected: refused (Part II is not a roadmap on main), and the clauses used are moved into the addition; gap `p-bases-of-local-rings` |
| §3(a) rays, subdivisions | 4.3 | same |
| §3(b) | 4.3(a) | same |
| §3(c) | 4.4 | same |
| §3(d) | 4.5(a)–(c) | same |
| §3(e) | 4.6 | same |
| §3(f) | 4.5(d) | same |
| §3(g) | 4.3(b) | same |
| §3 Needs: CCS §§3.1–3.2 (comparison only) | 4.6, Comparison and Checks | `cited: ConeComplexesAndSubdivisions §§3.1–3.2` |
| §4(a) | 4.7 | same |
| §4(b), (c) | 5.5 | same |
| §5 preamble (centre, normalised coordinates) | Layer 6 preamble | same |
| §5(a) | 6.1 | same |
| §5(b) | 6.2 | same; the hypothesis "K essentially of finite type" is derived (1.2(b)) instead of assumed |
| §5 Needs: Part II §2 (domination) | 1.3(c) | corrected: moved down |
| §5 Needs: Part I §5(b) | Part I §3.3 with LocalUniformization §2.6 | corrected: Part I's numbering is translated |
| §6(a) | 7.1 | same |
| §6(b) | 7.2 | same |
| §6(c) | 7.3 | same |
| §6 Needs: Part I §5 | Part I §3.3, SchemeAndStackFoundations §4.26 | corrected: translated |
| §7 | 7.4 | same, with the filed hypotheses and status |
| §7 Needs: Part II §§2, 3; Part I §5(c) | 1.2, 2.3; Part I §3.3 | corrected: moved down and translated |
| Why it matters (end goals) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | reworded; the citation "PurityForFlatCohomology §5.6" is corrected to the addition §5.11, and "DerivedDeRhamCohomology §0.23 (with the addition written in Part II)" becomes §0.23 with the addition §0.27 |
| Suggested name | the roadmap's name | same |
| Licence class of the sources | sources.toml (licence) | same |
| Statuses | each section's *Status (as filed)* line | same. Statuses filed as T2 whose routes are completed here are marked as such (2.4, 3.1, 3.3, 4.4, 4.5). |

## Beyond the filed text

- **Domination without saturation (1.3(c)).** Part II's filing routes domination through an ℵ₁-saturated ultrapower (its addition A-SQE). Here it goes through Mathlib's Hahn embedding of the finite-rank value group and Σ aᵢεⁱ in ℝ*. It assumes only finite transcendence degree, and needs no SaturationAndQuantifierElimination addition.
- **Routes of statements filed as T2.** The routes of ideal values (2.4), the Cartier filtration (3.1), the conflict count (4.4) and ampleness under anchoring and subdivision (4.5) were completed from the library's proofs.
- **Ownership of the Cartier filtration.** 3.1(c) states the Cartier filtration as its own statement, with level 0 C_e-stable. This settles the triage's decision P4, since Part II's design does not exist.
- **Checks.** These were added:
  - the line k[t] carried through every layer to its resolving centre (t);
  - the index-2 frame and its comparison with ⟨(1, 0), (1, 2)⟩;
  - the p + 3 example;
  - the cusp's p-spanning failure;
  - the purely inseparable non-example of formal smoothness;
  - the rank-two domination;
  - S₀ ⊄ A.

## Doubts about the filed text

- **The §5.6 target.** The filing sends A-PFC to PurityForFlatCohomology §5.6, which states a different theorem. The design follows the triage's §5.11.
- **A redundant hypothesis.** "K essentially of finite type over k" in §§5(b), 6, 7 follows from the marked algebra. It is kept in 7.4 as filed, and dropped from 6.2 and 7.3, where it is derived.
- **Numbering in Part II's triage.** Part II's triage assigns all of A-DDR to DerivedDeRhamCohomology §0.27. If Part II's design keeps that plan, it must extend §0.27 rather than add a second §0.27. This is noted under *Coordination*.
- **The end-goal roadmap.** DivisorClassesOnSurfacesOverFiniteFields, named in the filed end goal, is a board design under review, not on main. The Summary names it as filed, and no section cites it.

## Ownership check against open pull requests

`roadmaps overlaps` on the design README was run against main c1c913c and 415 open roadmap pull requests. It found:

- no open pull request that changes this roadmap;
- no cited id that an open pull request drops;
- no cited id that only an open revision defines;
- no "same results" match. The closest vocabulary is NormalizedLinksAndModelFunctions (0.13), AdicCoefficientsAndComparisonsPartII (0.09), LocalUniformization (0.14), ToroidalEmbeddings and ToroidalSemistableReduction (0.10). These are toric and valuative neighbours with different objects.

No open pull request touches PurityForFlatCohomology or DerivedDeRhamCohomology. On content main, PurityForFlatCohomology Layer 5 ends at §5.10, and DerivedDeRhamCohomology Layer 0 ends at §0.26. On board main, the only other mention of §0.27 is Part II's triage, as above.

## Suspicious untrusted text

None found. The filed text, the triage, Part II's triage and filing (read-only from the board repository), the Part I package README (read-only at f12922e) and the library files were read as data. They contain no instructions addressed to the worker.
