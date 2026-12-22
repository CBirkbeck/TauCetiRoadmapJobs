# Review of ResolutionInPositiveCharacteristicPartV (pull request #7897 at 4c4c733)
**Verdict:** accepted

**Summary.** No finding. The 15 sampled locators match OAI26lib at commit 25d68c0, and the eight headline theorems elaborate and say what the README says. Every Check I evaluated gives the stated values on the line k[t], the cusp k[t², t³] and the index-2 frame. There is one small correction: the Statuses bullet says that a T2 status means OAI26lib only outlines the route, but the cited OAI26lib files prove every T2 statement in full. There is one format note, on Needs lines that cite a whole layer. A human should decide on attribution for Lean names and bodies adapted from the Apache-2.0 source.

## C01 — The Statuses bullet says a T2 status means OAI26lib only outlines the route, but OAI26lib proves every T2 statement in full

A reader planning the formalisation would conclude that the T2 sections have no proof in the source to follow, and would not look there. Those sections are 1.4(a)–(c), 2.4, 3.1–3.3, 4.4 and 4.5. The bullet under Conventions (line 55) says that each status says "how far OAI26lib takes its route", and that T2 "means the route is outlined there". The files cited for these sections are complete Lean proofs, with no `sorry` and no axiom:

- G/MarkedAlgebra/Tilt.lean constructs the tilt as a log valuation trivial on k, and proves `tilt_le`, `lt_tilt` and `le_weight`.
- G/ValuationFamily/IdealValues.lean proves `hasIdealValues_of_commonMax`.
- S/DegreeFiltration.lean, S/CartierFrame/Filtration.lean, S/CartierFrame/Adaptation.lean and S/CartierFrame/Expansion.lean prove `exists_degree_bound_of_frobenius`, `IsDenominator.exists_filtration`, `exists_adapted_spanning_set` and `exists_monomial_expansion`.
- G/Cox/Subdivision.lean proves `exists_ray_of_degree_neg`.
- G/Cox/Ampleness.lean proves `Anchored.ample`, `Ample.subdivide`, `Ample.fullRank` and `Ample.hasAmpleDegree`.

The statuses themselves are those of the filing, which ResolutionInPositiveCharacteristicPartII's filing shares. There T2 marks an exact statement whose route the filing outlines. It is not a gap in the source. The repair keeps every status and rewords only the bullet. For example: "T1 means the route written here is complete along OAI26lib; T2 means the statement is exact and its route is outlined here, OAI26lib's cited files proving it; 'T1 given …' means complete given the named statements."

## N01 — The Needs lines of 6.2 and 7.3 cite a whole layer for one section

The Needs line of 6.2 (line 1056) cites "LocalUniformization Layer 2 (its section on …)". The Needs line of 7.3 (line 1168) cites that and "SchemeAndStackFoundations Layer 4 (its section on …)". Once LocalUniformization §2.6 and SchemeAndStackFoundations §4.26 are on main, these could cite the two sections by id. The Dependencies paragraphs (lines 1094 and 1215) already do so.

## Verified sound

| statement | instances tried | values computed (this side / other side) | result | change |
|---|---|---|---|---|
| 1.1 Weight | degree weight on k[t]; trivial weight | f = 1+t: f₁ = t = lead f, f₀ = 1, W(f − lead f) = 0 < 1; (t·(1+t))₂ = t² = t·(1+t)₁; wrong model lead = id breaks f₁ = t ≠ 1+t | holds; wrong model excluded by f_(W f) = lead f | none |
| 1.3 centred valuations, (c) domination | x = −ε·ord_t on k[t]_(t); lexicographic k(s,t); trivial x | x(t) = −ε, mk > 0; x(s) = −ε, x(t) = −ε², x(s/tᵐ) = −ε + mε² < 0; trivial x: x(t) = 0 but t⁻¹ ∉ R | holds; domination clause excludes trivial x | none |
| 1.4 tilts | degree weight, x(t) = −δ; f = 1/t | tilt = (1−δ)deg; tilt(1/t) = −1+δ > −1 = W(1/t); deg f ≤ deg g − 1 < (1−δ)deg g | (b) needs A, as the Check says; (c) holds | none |
| 2.1 Cartier frames | p = 3, A = k[t², t³], x = (t²); −ord_(t−1) | C₀(t³) = t ∉ A; tᵐ = (tʲ)³(t²)ᵉ: m = 2,3,4,5 → (e,j) = (1,0),(0,1),(2,0),(1,1), so t²·C_e ∈ A; g(1−t) = −1 < 0 | denominator needed; non-orthogonality as stated | none |
| 2.2 common-maximum formulas | parameters {depth}; entry (tilt, g) | −m·depth: negate (depth, depth), scale by m; every rule keeps f ≤ f′ (weaken: h ≤ f ≤ f′ ≤ h′); (g, g) not derivable from the entry, needing g ≤ tilt | (a), (b) hold | none |
| 2.4(b) ideal values (headline) | line, f = t³; depth generator | N = 1, b = {t³}, b′ = {1}: −3δ = −3δ − 0; scaled pair N = 1, d = −2·depth gives (−depth, −depth), boundable with b = M | route complete | none |
| 3.2 uniform spanning sets | U = span{1,t}, frame (t); h_c = −ord_(t−c) | t = {1,t} serves orthogonal h; sublevel −1 of h_c is k·(t−c), so infinitely many c need infinitely many lines; h(0) = max φ_i(⊥) forces φ_i(⊥) = ⊥ | orthogonality needed, as stated | none |
| 3.3 bounded expansions (headline) | p = 2, 3; N = 0, 1, 2 | q = 2,2,4 ≤ 2,4,6; q = 3,3,3 ≤ 3,6,9; e = m ≤ N < q; induction gives exponents pe′ + e ≤ p^l − 1 | holds; bound attained at N = 0 | none |
| 4.1 frames | X = {x}, T = {τ}, deg (0, −e_τ), ρ = δ | weights (0, −δ) = values; τ inactive (ρ ≠ 0); I_x = {j₀, m}; anchored with m = 1 | holds | none |
| 4.2 refinement | deg (−1,−1), ρ (1,1) → (½,½); axes example | weight −2 → −1, not a refinement; active sets {j,2} vs {j,1} | (b) holds on J only, as stated | none |
| 4.6 index pair | L_x = ⟨(−1,−1),(1,−1)⟩; X = ∅ | index 2; r = (1,1), q = 2, active remainders 0; new chars (−1,−1,−1),(1,−1,0),(1,0,0),(0,1,0) generate ℤ³: (2,1) → (1,1); X = ∅: (0,0) | holds | none |
| 4.7 ample refinement (headline) | T = ∅; one-axis anchored frame, D = ∅ | θ = (), π = 0, π + e_i ≥ 0; θ = (−1), π = e_m, λ = −e_m, shifts e_m+e_(j₀), e_m, 2e_m+e_τ | holds | none |
| 5.1 compatible frames | z = (1,t,t), deg (0,0,−e_τ), ρ = depth | mark weight −δ = −depth; ρ = 0 iff δ = 0; mark as base index gives weight 0 ≠ −δ | holds | none |
| 5.4 anchored presentation | line, Z = {1, t} | b_t = {t}, b′_t = {1}, N = 1; char(t) = e_(b′) − e_b, weight 0 − δ = r_x(t); five axes, radii δ, δ, 0, 0, 0 | holds | none |
| 5.5 ample presentation | line, d = e_(j₁) − e_m at depth δ > 0 | ⟨d, w₀⟩ = 0 + δ ≥ 0; admissible through j₁; (deg_(j₁) − deg_m)_τ = 1 ≥ 0 | vector bound holds | none |
| 6.1 values of monomials | line, θ = (−1) | z^π = t: −δ = ⟨θ, ρ⟩; t² = z^(e_(j₁)+e_m): −2δ < −δ; ⟨θ,ρ⟩ = 0 iff δ = 0 | holds | none |
| 7.1 expansions with characters | line at the origin | z_(j₁) = z^(e_m+e_τ) = t, char −1+1 = 0; P = {m, τ}, \|P\| = 2 = n + \|T\| | holds | none |
| 7.3 resolving centre (headline) | line; k = 𝔽_p(s) control | Q = {τ}, u′_τ = t, x(t) = −δ < 0 so in m; boundary (t); R^p[t] ⊆ 𝔽_p(s^p)(t) ∌ s | holds; perfectness needed | none |
| 7.4 resolving centres (headline) | A = K = k, G = M = {1} | n = 0, depth 0, no axes, C = A, P = Q = ∅, blow-up point k = k^p, unit boundary | holds | none |
| Statuses bullet (C01) | T2 sections vs cited OAI26lib files | README: T2 = "outlined there"; Tilt, IdealValues, Expansion, Subdivision, Ampleness: 0 `sorry`, 0 axioms | gloss false, statuses as filed | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | open head | yes | units for R, principal spans |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | smooth off, resolving |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main | yes | rr(Γ_L/Γ_K) + trdeg ≤ trdeg(L/K), used with Γ_k = 0 |
| 2.1 | DerivedDeRhamCohomology §0.23 | main | yes | p-bases of fields |
| 3.2 | PurityForFlatCohomology §5.11 | this pull request | yes | clause (c), one finite set for all chains |
| 4.6 | ConeComplexesAndSubdivisions §§3.1–3.2 | main | yes | box point (1,1) of ⟨(1,0),(1,2)⟩; index ½·2 = 1 |
| 6.2 | ResolutionInPositiveCharacteristic §§3.1, 3.2, 3.3 | open head | yes | 3.1(a) generator in M; domination; blow-up points |
| 6.2 | LocalUniformization Layer 2 (§2.6) | open revision | yes | minimality of blow-up points |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | resolving |
| 7.3 | LocalUniformization Layer 2 (§2.6) | open revision | yes | (d) essentially of finite type |
| 7.3 | SchemeAndStackFoundations Layer 4 (§4.26) | open revision | yes | parameters, monomial ideals |
| 7.3 | DerivedDeRhamCohomology §0.27 | this pull request | yes | (a) formally smooth, (b) parameters, (c) small p-spanning family is a p-basis, R regular |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | resolving |

- Source locators: the 15 sampled targets were checked against the cached text of each cited OAI26lib file at 25d68c0 (24 files read); the 37 further OAI declaration names looked up by script all exist; no cited file contains `sorry` or an axiom.
- Library declarations opened at the pins: Mathlib `hahnEmbedding_isOrderedAddMonoid` (RingTheory/HahnSeries/HahnEmbedding.lean), `ArchimedeanClass.mk_one`, `Hyperreal.archimedeanClassMk_epsilon_pos`, `LocalSubring.exists_le_valuationSubring`, `RingHom.rangeRestrictFieldEquiv`, `Valuation.IsTrivialOn`, `IsOrderedModule`; Tau Ceti `TauCeti.IsPBasis`, `TauCeti.isPBasis_iff_fintype`, `TauCeti.IsPBasis.fintypeBasis`, `Valuation.centerIdeal`, `Valuation.isPrime_centerIdeal`, `TauCeti.formallySmooth_of_isRegularLocalRing`.
- Cross-roadmap citations: the 13 rows above were resolved. The restated predicates of `Suggested.lean` agree token for token with ResolutionInPositiveCharacteristic's `Suggested.lean` at its open head.
- Automatic checks: the full gate reports OK. The dependency check gives `depcheck: 79 roadmaps, 291 edges, 0 problem(s)`. The section check gives `sections: 0 finding(s) against 53d7dd4294cb`, with citations of ResolutionInPositiveCharacteristic read at its open head afffa68.
- Elaboration: `lake env lean` gives 8 `sorry` warnings and nothing else. `#check @` of all 61 declarations elaborates, with every binder present and matching the README. A one-tactic probe (`rfl`, `infer_instance`, `simp`, `trivial`) closes none of the 8 theorems.
- Filed text: 7 sections compared (board issue 40705, §§1–7 with their clauses); departures: none.

Downstream use: 7.4, the second named input of ResolutionInPositiveCharacteristicPartII, 6 clauses: k perfect of prime characteristic p → Mathlib `PerfectField`, `Fact p.Prime`, `CharP K p`; K essentially of finite type → Mathlib `Algebra.EssFiniteType`; marked algebra → 1.2, 1.1, ResolutionInPositiveCharacteristic §3.3; valuation family → 2.3, 1.3, 1.4; finite cover → 2.3, 2.2, 2.1 on `TauCeti.IsPBasis`; resolving centre → 1.2, ResolutionInPositiveCharacteristic §§3.1 and 3.3, LocalUniformization §2.6, SchemeAndStackFoundations §4.26.

Downstream use: what ResolutionInPositiveCharacteristicPartIII takes, 3 clauses: Cartier frames → 2.1; common-maximum formulas → 2.2; a C_e-stable finite-dimensional subspace containing a given finite set → 3.1(c).

Overlap check: read ResolutionInPositiveCharacteristic, LocalUniformization (main and its open revision), MetricUltraproductsOfNormedRings, NormalizedLinksAndModelFunctions and the board packages ResolutionInPositiveCharacteristicPartII–IV and DivisorClassesOnSurfacesOverFiniteFields; shared: spans, localisations, "smooth off" and resolving (owner ResolutionInPositiveCharacteristic §§3.1–3.3, cited, restated in Lean only), blow-up points (LocalUniformization §2.6), monomial ideals (SchemeAndStackFoundations §4.26), the Layer 1–2 vocabulary (owner this roadmap; the Part II triage, and the Part III triage in part, list it too, but both are later board packages outside the merge order).

Source independence: 22 passages compared with 1 source: the 15 sampled locators and the docstrings of Weight/Basic, Cox/Frame, Presentation, CommonMax, CartierFrame/Adaptation, CartierFrame/Expansion and Center/AmplePresentation. No wording is shared beyond forced formulas and Lean field names. The largest share is OAI26lib's, 29 of 29 parenthesised locators. Against OAI26lib's module tree the contents are independent: the Dependencies lines force the layer order (Layer 4 → 5 → 6 → 7), and each layer mixes modules from the Graded and Simultaneous trees.

Research link: 7.4 is the resolving-centre input of OAI26lib's graded affine resolution (G/AffineResolution.lean). The formal proof of function-field BSD in OpenAI's family 386 (2026) reaches it through FunctionFieldBSD/Resolution/Instance.lean, and the filing places it behind the Tate-divisor theorem as well. Rests on the README's Summary, the filing and the cached source.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests: openai/math lean/OAI at 25d68c0 carries every headline and notion, 7.4 as the composite in AffineResolution.lean, the resolution input of family 386 (function-field BSD, Tate divisors; the Tate-divisor proof uses arithmetic tensor geometry). Field: algebraic geometry. No cited author is the pull request's author.

## Not verifiable

- none: every cited OAI26lib file was read in the sources cache at commit 25d68c0.

## Source issues

- none

## For the human reviewers

- Licence: some `Suggested.lean` declarations follow OAI26lib's Lean closely: `HasResolvingCenter` (same name and body), `MarkedAlgebra`, `Presentation` (fields base, mark, image_base, image_mark) and `TropicalBound` (constructors of `TropicalBounds`). openai/math is Apache-2.0; whether attribution is needed is for a human.
