# Design report: DESIGN-ToroidalEmbeddings

Deliverables: `packages/ToroidalEmbeddings/design/README.md` (1516 lines), `packages/ToroidalEmbeddings/design/plan.json`
(10 layers, 36 targets, 97 tests, 2 gaps, validated by the worker's `design.validate_plan`: no error),
`packages/ToroidalEmbeddings/sources.toml` (locators and `cited_for` updated to the design's sections; `sources check`:
0 problems). Pins: Mathlib `1b1ccf4b088b32fa3f23f2de1127433254a81e1e`, Tau Ceti `2fd255d997f47c0b5d834ee416c7015d55444ce5`
(from `lake-manifest.json`; plan.json records them under the right keys).

## 1. What the design covers

The carrier is the toroidal scheme of the triage (D3): a Noetherian X with an open U such that (X, X ∖ U) is a log
regular pair of AdicCoefficientsAndComparisonsPartII §4.1 whose log structure is Zariski. Layers, by what the final
targets need, in build order:

| layer | subject | sections |
|---|---|---|
| 0 | toric monoids, their cones, ideals, saturation, order functions | 0.1, 0.2 |
| 1 | affine toric log schemes over ℤ, toric modifications and the toric lifting criterion, monomial ideals (normalized blow-up, integral closure, saturation threshold) | 1.1–1.3 |
| 2 | Zariski log structures, toroidal schemes and morphisms, central charts and examples | 2.1–2.3 |
| 3 | strata, Kato fans, the cone of a point, Σ_X, functoriality | 3.1–3.5 |
| 4 | modification of a subdivision, lifting criterion, toroidal modifications, the dictionary, toroidal birational maps | 4.1–4.5 |
| 5 | toroidal ideals and order functions, toroidal blow-ups, saturation = integral closure, projectivity | 5.1–5.4 |
| 6 | regularity criterion, blow-ups of strata, barycentric modification, resolution, principalization | 6.1–6.5 |
| 7 | toroidal morphisms, equidimensionality, reduced fibres | 7.1–7.3 |
| 8 | log regular pairs with self-intersection: generalized complex, passage to Zariski, resolution | 8.1–8.3 |
| 9 | comparison with chart-based toroidal embeddings and classical toroidal morphisms | 9.1–9.3 |

Layers 0–1 exist because the toroidal statements reduce, through central charts, to the toric models `A_P` and
their monomial ideals; no supplier states those local facts for a general toric monoid (CC is purely
combinatorial; IntegralClosureOfIdealsAndReductionsPartII §6.4 is the polynomial ring over a field). Layer 9 is
last because the comparisons use strata (3.1), cones (3.3), the dictionary (4.4) and toroidal morphisms (7.1).

### Target numbers of target.md → sections

| target.md | design |
|---|---|
| T1 (a) | 2.1, 2.2; Zariski criterion in 3.1 |
| T1 (b1) | 9.1 |
| T1 (b2), (b3) | 9.2 |
| T1 Checks | 2.2, 2.3 (Checks), 9.2 (imperfect field) |
| T2 | 3.1, 3.2 |
| T3 (a), (b) | 3.3 |
| T3 (c) | 3.4 |
| T3 (d) | 3.5 |
| T4 | 4.1 (with the toric lifting criterion 1.2) |
| T5 (a) | 4.3 |
| T5 (b) | 4.4 |
| T5 (c) | 4.5 |
| T6 (a) | 5.1 (stalkwise 0.2) |
| T6 (b) | 5.2 (toric case 1.3) |
| T6 (c) | 5.4 |
| T6 (d) | 5.3 (toric case 1.3) |
| T7 (a) | 6.1 |
| T7 (b) | 6.2 |
| T7 (c) | 6.3 |
| T8 (a) | 6.4 |
| T8 (b) | 6.5 |
| T9 (a) | 7.1 |
| T9 (b) | 9.3 |
| T9 (c) | 4.2 |
| T9 (d) | 7.1, Check (AdicCoefficientsAndComparisonsPartII §4.7) |
| T9 (e) | 7.2, 7.3 |
| T10 (a) | 8.1 |
| T10 (b) | 8.2 |
| T10 (c) | 8.3 |
| D9 | gap `kato-local-structure` |

### Filed layer letters → sections (for the sibling targets)

| filed | here | filed | here |
|---|---|---|---|
| 0 (a) formal definition | 9.1 | 3 (a)–(c) toroidal morphisms | 7.1, 9.3 |
| 0 (b) étale definition | 9.2 | 3 (d) Proposition 3.1 | 7.1 (Check) |
| 0 (c) other fields | 9.2 | 3 (e), (f) equidimensional, reduced | 7.2, 7.3 |
| 0 (d) strata, star | 3.1, 3.2 | 3 (g) comparison with log smooth | 9.3 |
| 1 (a) cones | 3.3 | 4 (a) toroidal schemes | 2.2 |
| 1 (b) faces | 3.3 | 4 (b), (c) Kato fans, fan of X | 3.2, 3.4 |
| 1 (c) the complex | 3.4 | 4 (d) Kato's structure theorem | gap `kato-local-structure` |
| 1 (d) functoriality | 3.5 | 4 (e), (e1), (e3) toroidal blow-ups | 5.2 |
| 1 (e) self-intersection | 8.1 | 4 (e2) order functions | 5.1 |
| 2 (a) toroidal modifications | 4.3 | 4 (e4) modification of a subdivision | 4.1 |
| 2 (b) modification of a subdivision | 4.1 | 4 (e5) saturation | 5.3 |
| 2 (c) correspondence | 4.4 | 4 (f) comparisons | 9.1–9.3 |
| 2 (d) regularity | 6.1 | 4 (g) self-intersection | 8.2 |
| 2 (e) projective subdivisions | 5.4 | 5 (a)–(c) centres, star, barycentric | 6.1–6.3 |
| 2 (f) lifting | 4.2 | 5 (d) principalization | 6.5 |
| 2 (g) toroidal birational maps | 4.5 | 5 (e) resolution | 6.4 |
| 6 settings | Conventions, 2.3, 9.1–9.2 | | |

## 2. Suppliers, ownership and overlaps

- Merge-order position: the dependency check places the roadmap right after ConeComplexesAndSubdivisions, its last
  supplier. Suppliers: CrystallineCohomology, AdicCoefficientsAndComparisonsPartII, LefschetzPencilsAndVanishingCycles,
  SchemeAndStackFoundations, StableReduction, GroebnerGeometry, PurityForFlatCohomology,
  AlgebraicModuliForArithmeticGeometry (on main), WeilConjectures (order 136), IntegralClosureOfIdealsAndReductionsPartII
  (430), ConeComplexesAndSubdivisions (459). Nothing from WeightedBlowUps, its Part II, ToricWeakFactorization or
  LocalUniformization is used (D7; LocalUniformization §3.2 was listed in target.md "wherever a route composes
  blow-ups", and no route does: composites of toroidal blow-ups go through ConeComplexesAndSubdivisions §4.3).
- Open-PR suppliers to name in the merge-order paragraph: ConeComplexesAndSubdivisions (new roadmap) and
  IntegralClosureOfIdealsAndReductionsPartII (new roadmap). Their sections were read at their heads
  (`roadmaps show`): CC §§0.1–8.2 as cited; ICP2 Conventions, §§5.1, 6.4, 6.5.
- Ids cited from roadmaps that open revisions touch: SchemeAndStackFoundations §§0.30, 4.11, 4.13, 4.17 have the same
  headings at the heads of #2531, #4396, #4628, #4629; CrystallineCohomology CR.5:log-algebra.1–4 at #4396, #4629;
  AdicCoefficientsAndComparisonsPartII §§4.1, 4.2, 4.3, 4.7 at #4629. `roadmaps overlaps` for those three roadmaps
  lists no dropped id. Nothing here is cited only by an open revision.
- Ownership searches (`roadmaps grep -i`, main and every open head): "Kato fan", "monoidal space", "spectrum of a
  monoid", "toric monoid": no match anywhere; "Zariski log" on main only in an unrelated PadicDifferentialEquations
  sentence and in ACC2's own route; "toroidal (scheme|modification|blow)" only in Shimura-variety roadmaps (another
  sense), ConeComplexesAndSubdivisions and ToricWeakFactorization (both name this roadmap as consumer). So this
  roadmap owns toric monoids with order functions, Zariski log structures, toroidal schemes, Kato fans and the
  dictionary. Owners found and cited instead of planned: factoriality of regular local rings (PurityForFlatCohomology
  §7.4; Tau Ceti has only dimension ≤ 2, `TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean:59`), Artin
  approximation (AlgebraicModuliForArithmeticGeometry §6.1), integral closure of Rees algebras (ICP2 §6.5), toric
  schemes over any ring (WeilConjectures §6.2). LogCalabiYauPairs (#4246, not in the merge order) is recorded as a
  comparison under Downstream consumers, as ConeComplexesAndSubdivisions did.
- Library checked at the pins (file:line): `TauCeti.Toric.IsIntegralLattice` (Lattice.lean:92), `TauCeti.Toric.IsToricCone`
  (Cone/Basic.lean:147), `TauCeti.Toric.Fan` (Fan/Basic.lean:97), `TauCeti.Toric.Fan.ofCone` (:191),
  `TauCeti.Toric.Fan.IsSubdivision` (Fan/Subdivision.lean), `TauCeti.Toric.dualSemigroup` (DualSemigroup/Basic.lean:53;
  the integral characters nonnegative on the cone), `TauCeti.Toric.affineToricScheme` (AffineScheme.lean:128, over ℂ
  only), `AlgebraicGeometry.Scheme.IdealSheafData.blowup` (Blowup/IdealSheaf.lean), `TauCeti.AlgebraicGeometry.IsModification`
  (Morphisms/Modification/Basic.lean:53) and `.isIso_of_isFinite` (Finite.lean:53: needs `IsReduced X`, `IsIntegral Y`,
  `IsNormalScheme Y`; applied componentwise), `TauCeti.AlgebraicGeometry.IsNormalScheme` (Scheme/Normal.lean:84),
  `TauCeti.AlgebraicGeometry.IsRegular` (Scheme/Regular/Scheme.lean:68); Mathlib `AlgebraicGeometry.Scheme.Hom.normalization`
  (Normalization.lean:122), `AlgebraicGeometry.Scheme.Hom.exists_isIso_morphismRestrict_toNormalization`
  (ZariskisMainTheorem.lean:206, Stacks 03GW; needs locally of finite type, separated, quasi-compact),
  `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite` (:373), `AlgebraicGeometry.IsProper.eq_valuativeCriterion`,
  `AlgebraicGeometry.IsSeparated.valuativeCriterion` (ValuativeCriterion.lean:331, :275). Tau Ceti's
  `Ideal.isPrincipal_of_height_eq_one` was considered for 6.1 and rejected: it needs the quotient by the prime to be
  regular, which is what is to be proved.
- Ownership against open pull requests: checked through `roadmaps grep` over the 400 open heads (the tool's index),
  not only the 38 sibling checkouts.

## 3. Notions moved down, proposed Part IIs, gaps

- Moved down from later roadmaps: none. No statement here needs a roadmap later in the order.
- Not planned, with reasons (recorded in Scope and ownership where they concern ownership):
  - 7.2–7.3 are stated over fields of characteristic 0 (target.md T9 (e) asked for the general form or a reason).
    The route needs the restriction of a toroidal morphism to strata to be smooth; in characteristic p the
    characteristic cokernels can carry p-torsion even for toroidal f (7.1, Check `(x, y) ↦ x^p y`). A positive
    characteristic form is a candidate for a ToroidalEmbeddingsPartII.
  - The converse "X_Σ′ → X projective ⇒ Σ′ projective" for an arbitrary relatively ample line bundle (target.md T6 (c),
    "exactly when"): the only cited source is KKMS Theorem 10*, uncertified; 5.4 states "toroidal blow-ups are exactly
    the modifications of projective subdivisions", which is what the consumers use. Candidate for the Part II.
  - No ToroidalEmbeddingsPartII is needed for size (target.md Risk 5): 36 targets in 10 layers, comparable to
    ToricWeakFactorization (35) and ConeComplexesAndSubdivisions (12 layers).
- Gaps (both on CrystallineCohomology, on main):
  - `kato-local-structure` (CR.5:log-algebra.4): Kato's completed local form of log regular schemes (Kato (3.2)),
    generization of log regularity (Kato (7.1), AT17 Theorem 2.3.11), and Tor-independence over chart algebras
    (Kato (6.1)). Needed by 5.3 (Tor) and 9.1–9.3. This is D9 of target.md, broadened: the design found that the
    integral-closure route and the formal comparison also need the generization and Tor statements, which
    AdicCoefficientsAndComparisonsPartII §4.2 uses only inside its route.
  - `log-etale-cancellation` (CR.5:log-algebra.3): h, h∘g log étale ⇒ g log étale; strict log étale ⇒ étale. Needed by
    4.4 (steps 2 and 5).
- No other leap: every route input is a target here, a supplier section, a pinned declaration or one of the two gaps.

## 4. Departures from target.md and catches

1. **Toric schemes over non-regular rings are not toroidal** (target.md T1 Checks: "the toric scheme of a fan over any
   ring with its torus"). For R = k[ε]/(ε²) and the ray, X = Spec R[t] is not reduced, so not log regular
   (ACC2 §4.1 asks a reduced scheme). 2.3 (b) asks R regular Noetherian; the counterexample is a Check of 1.1 and 2.3.
2. **The printed route of AT17 Lemma 5.3.5 / Corollary 5.3.6** needs the Rees monoid P′ = ⊕ nJ saturated, which holds
   only when every nJ is saturated (degree-n part of P′^sat is (nJ)^sat, computed in 1.3). 1.3 and 5.3 re-prove the
   statements through ICP2 §6.5 (closure of the Rees algebra of an ideal of a normal domain) and the saturated Rees
   monoid; the toric normality input is 1.1 + ACC2 §4.1 (A_Q log regular ⇒ normal).
3. **Nizioł Theorem 4.7's one-lattice hypothesis** is not needed: 5.2 glues the local identifications (central chart +
   ACC2 §4.2 + 1.3); the global subdivision is ConeComplexesAndSubdivisions §4.2's Σ_ψ.
4. **T5 (b) converse** (target.md Risk 1): own five-step route in 4.4 (cone injectivity from the chart criterion; local
   open immersion into toric pieces by cancellation, a finite chart map and Zariski's main theorem; covering and
   non-overlap by the valuative criteria applied to the discrete valuation rings of the exceptional divisors of star
   subdivisions; final finite birational lift is an isomorphism). The degenerate check: the Kummer map A² → A²/μ₂ is
   proper, log étale with bijective cones but degree 2 over U, so no toroidal modification; the lattice index 2 is
   what step 5's finiteness argument handles.
5. **Torsion invertibility is a chart condition, not a characteristic-monoid one**: (x, y) ↦ x^p y in characteristic p
   is log smooth (chart 1 ↦ (p, 1), cokernel ℤ) though at a point of x = 0, y ≠ 0 the characteristic map is ℕ → ℕ,
   1 ↦ p (cokernel ℤ/p). A draft bullet of 7.1 claimed the contrary and was corrected; the example is a Check.
6. **AK Lemma 1.7 general form** (T9 (c)) is stated for every morphism of toroidal schemes (4.2), not only toroidal ones.
7. **T10 (c)** is stated for every Noetherian log regular pair (8.3: 8.2 then 6.4, Nizioł Cor. 5.7), with ADK's
   characteristic-0 statement as locator; it is LPVC §0.10's regular log blow-up resolution without its
   quasi-excellence hypothesis, made possible by the projectivity of 5.3–5.4 (no finiteness of normalization needed).
8. **Projectivity without excellence**: ACC2 §4.2 asks X quasi-excellent for projectivity of normalized blow-ups;
   for toroidal ideals 5.3 (saturation threshold) gives projectivity for every Noetherian toroidal X.
9. **6.1 route avoids Kato's structure theorem**: σ_x regular ⇒ regular by counting generators; regular ⇒ M̄_x free by
   factoriality (PurityForFlatCohomology §7.4) and 3.3.
10. **Non-commuting star subdivisions**: the simultaneous form of 6.2 needs pairwise disjoint centres; the two orders of
    blowing up the axes x = y = 0 and y = z = 0 of A³ give different subdivisions (computed in 6.2).

## 5. Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 cone of a toric monoid | ℕ²; A₁ monoid ⟨(2,0),(1,1),(0,2)⟩; ⟨2,3⟩; ℤ | quadrant, Spec ℕ² 4 points; σ = ⟨(1,1),(1,−1)⟩, det 2; 1 ≥ 0 on σ but 1 ∉ ⟨2,3⟩; σ_ℤ = {0} | holds with fs and sharp | saturation, sharpness as Checks |
| 0.1 sharp ⇔ interior to interior | h: P→Q with h(p)=0, p≠0 | all u∘h vanish on p, image in proper face p^⊥ | holds | none |
| 0.2 ord_J ↔ saturated ideals | J=⟨(1,0),(0,1)⟩, ⟨(2,0),(0,2)⟩, P, (−1,0)+ℕ² | min(a,b); 2min(a,b) with (1,1)∈J^sat∖J; 0; −a | holds | fractional ideals allowed, Check |
| 0.2 non-order functions | \|a−b\|, min(a,√2b) | convex; slope √2 non-integral | excluded | Check |
| 1.1 A_{P,R} log regular | R = k, ℤ; R = k[ε]/ε² | A² strata ℕ²,ℕ,0; Spec R[t] non-reduced | needs R regular | hypothesis added, Check |
| 1.2 toric lifting | log point (a,b)↦a+2b and a+b | ray (1,2) ⊂ ⟨(1,1),(0,1)⟩ = chart ℤ[x,y/x], v(y/x)=1; ray (1,1) common face | holds | chart corrected in the Check (first draft named ℤ[y,x/y]) |
| 1.2 star at (1,1) | quadrant | τ=⟨(1,0),(1,1)⟩: τ^∨ gens (0,1),(1,−1) → ℤ[y,x/y] | Bl₀A² | none |
| 1.3 normalized blow-up, closure | (x,y); (x²,y²); (x²,y) | Bl₀; chart y²=sx² non-normal, (y/x)²=s; Φ_J rays (1,0),(1,2),(0,1), det 2 | holds | n₀ = 1 for (x²,y²) |
| 1.3 printed route | Rees monoid of ⟨(2,0),(0,2)⟩ | 2·((1,1),1) ∈ P′, ((1,1),1) ∉ P′ | P′ saturated ⇔ all nJ saturated | route corrected |
| 2.1 Zariski | xy=0; nodal cubic at node | global chart ℕ²; M̄^Zar=ℕ vs étale ℕ² | holds | Checks |
| 2.2 toroidal scheme | (X,∅); A₁ pair; nodal cubic; V(xy(x−y)) | X regular; two normal lines; not Zariski; three branches in dim 2 | holds | Checks |
| 2.3 examples | xy=p; xy=p²; BPS chart ℕ→M̃_σ; ray over k[ε]/ε² | ℕ²; A₁ monoid (x+y=2p); coker M free; non-reduced | holds with R regular | T1 Check corrected (§4.1) |
| 3.1 strata, Zariski criterion | A² xy=0; two disjoint lines; P² line+conic; nodal cubic | 4 strata; X(1) two strata; 5 strata; component not normal | holds | criterion moved from 2.2 to 3.1 (its converse needs normality of stratum closures) |
| 3.2 Kato fan | A² xy=0; U = X regular; Spec ℕ | Spec ℕ² (4 points); generic points; 2 points | holds | none |
| 3.3 cone of a point | A₁ vertex; L∩C point; xy=p at x=0 | rays (1,1),(1,−1); quadrant v_L,v_C; ray face of quadrant | holds | star description proved (Cartier locus open) |
| 3.4 Σ_X | xy=0; P² line+conic; U = X | 4 cells; 2 quadrants glued along both rays, 1 zero cell; zero cells only | holds; several shared faces allowed | none |
| 3.5 Σ_f | (x,y)↦xy; s↦s^n; torus inclusion | (a,b)↦a+b; 1↦n, ℤ/n; inclusion of zero cells | holds | none |
| 4.1 X_Σ′ | star at (1,1); identity; xy=p star | Bl₀A²; id; blow-up of closed point, P¹ over 𝔽_p | holds | none |
| 4.2 lifting | id A² vs Bl₀; (x,y)↦xy | quadrant in no cone: no lift; all subdivisions qualify | holds for any morphism | generalized from toroidal f |
| 4.3 toroidal modification | Bl₀A²; Bl_{(0,1)}A² | log étale; at E ∩ strict transform x=x₁t, x ↦ (1,1), cone map (a,b)↦a+b not injective | definition excludes non-toroidal centres | Check |
| 4.4 dictionary | stars at (1,1),(1,2); Kummer A²→A²/μ₂ | common refinement rays e₁,(1,1),(1,2),e₂; bijective cones, degree 2, index 2 | holds; Kummer excluded by iso over U | own route; gap cancellation |
| 4.5 toroidal birational | Cremona of P² | Σ_Z rays ±e₁, ±e₂, ±(e₁+e₂); X₁ fan e₁,e₂,−e₁−e₂; X₂ fan −e₁,−e₂,e₁+e₂ | holds | none |
| 5.1 order functions | (x²,y²)·M; ideal of origin; empty stalk on A¹⊔A¹ | 2min, closure (x,y)²; min(a,b); J·O=0 on second copy | holds | none |
| 5.2 toroidal blow-up | max ideal; (x²,y²); (x²,y); principal | Bl₀; Bl₀ (ordinary blow-up not normal); A₁ point; identity | holds without one lattice | fractional ideals by local twisting |
| 5.3 closure = saturation | (x²,y²) on A²; affine space | (x,y)², threshold 1; = ICP2 §6.4 (b) | holds | gap (Tor) recorded |
| 5.4 projective ↔ toroidal blow-up | star at (1,1); ψ = 0 | −min(a,b), max ideal; identity, unit ideal | holds in the toroidal-ideal form | converse with ample bundles not planned |
| 6.1 regularity | A₁ vertex; xy=p; xy=p²; U = X | det 2, emb. dim 3 > 2; ℕ² regular; A₁ singular; zero cells | holds | factoriality route |
| 6.2 blow-ups of strata | origin of A²; axis of A³; meeting axes of A³; codim 1 | star (1,1); cones ⟨e₁,e₁+e₂,e₃⟩,⟨e₂,e₁+e₂,e₃⟩; two orders differ (⟨e₁,e₁+e₂,e₃⟩ vs ⟨e₁,e₂+e₃,e₃⟩); identity | needs disjointness | Check |
| 6.3 barycentric | A², A³ | ray (1,1) only; 6 cones through (1,1,1), axes disjoint after first blow-up | holds | none |
| 6.4 resolution | A₁; A₂ cone ⟨(1,0),(1,3)⟩; regular X | one star at (1,1); two steps; identity | holds, iso over regular locus | none |
| 6.5 principalization | (x²,y) | exponents ord_J(1,1)=1, ord_J(1,2)=2, axes 0 | holds | none |
| 7.1 toroidal morphisms | (x,y)↦xy; s↦s^p char p; (x,y)↦x^p y char p; AK Prop 3.1 | coker ℤ; ℤ/p not toroidal; chart coker ℤ but characteristic 1↦p; via ACC2 §4.7 + §0.8 | torsion condition is on charts | bullet corrected, Checks |
| 7.2 equidimensional | (x,y)↦xy; Bl₀A²→A²; A²→A²/μ₂ | images cells, fibres dim 1; ⟨e₁,(1,1)⟩ not a cell, fibre P¹; equidim, fibre length 3 vs degree 2 | holds in char 0; not flatness | char 0 hypothesis |
| 7.3 reduced fibres | (x,y)↦xy; A²→A²/μ₂; (x,y)↦x²y | ℤ²→ℤ onto, reduced; index 2, non-reduced; ray e₁ ↦ 2ℤ, x²y=0 non-reduced | criterion read on all cells | Check |
| 8.1 generalized complex | nodal cubic | quadrant with both rays glued: cone over a circle | holds | none |
| 8.2 passage to Zariski | nodal cubic | blow-up of node: C̃ + E, C̃ meets E twice, two quadrants glued along both rays | holds | none |
| 8.3 resolution of log regular pairs | nodal cubic; snc | blow-up of the node already regular snc; identity | holds without excellence | comparison with LPVC §0.10 |
| 9.1 formal comparison | toric variety; nodal cubic | formal xy=0 at the node: toroidal embedding with self-intersection, not toroidal scheme | holds (both directions via gap/approximation) | none |
| 9.2 étale charts, perfect fields | Spec L, L/k inseparable degree p; snc over k | log regular, Spec L → Spec k not smooth; simple | perfectness needed | Check |
| 9.3 classical morphisms | s↦s^p in char p | AK-toroidal, not log smooth | needs char 0 | Check |

Conventions pinned with witnesses: sign of convexity (−min(a,b) ↔ star at (1,1) ↔ Bl₀, recomputed in 0.2, 1.3, 5.2,
5.4); direction of cone maps (pull-back of characteristic monoids, cone maps covariant: (x,y)↦xy gives (a,b)↦a+b);
order of cells (generization; zero cells are generic points); A₁ cone multiplicity 2 (Conventions, recomputed in
0.1, 1.3, 2.3, 6.1).

## 6. Lean statability (for the package job)

At the pins there are no log structures, so headlines about toroidal schemes are not statable without defining
étale log structures, which CrystallineCohomology owns. Statable at the pins with simple definitions: the toric
local statements of Layers 0–1 on Mathlib `AddMonoidAlgebra ℤ P` for a saturated finitely generated submonoid P of a
lattice: the order-function bijection of 0.2, the integral closure of a monomial ideal being the span of the
saturation (1.3, with the ideal-closure definition of ICP2's Conventions repeated with the same body), and the
saturation threshold. The package should state those and say in the README Conventions that the toroidal headlines
await log-structure carriers.

## 7. Sources

All twenty-one works of `sources.toml` were read from the cached extractions; none is newly requested and no
`needs-references.toml` was written. KKMS and Kato 1994 stay `uncertified` and are cited by locators that the opened
sources print (verified in this job: Kato (2.1), (2.2) via ACMUW Def. 4.13, Ex. 4.14; (5.1) via Nizioł Def. 2.1; (6.1)
via Nizioł Prop. 4.3 proof; (7.1), (7.3) via AT17 §2.3.10 and proof of Lemma 2.3.13; (9.1) via ACMUW Def. 4.4; (9.6),
(9.9) via Nizioł §4; (10.1)–(10.3) via ACMUW and AT17 Lemma 4.4.3; (11.6) via Nizioł Prop. 2.6; (3.2) via AT17
§2.3.8). Locators checked in this job against the extractions (witness lines): Nizioł Lemma 2.4, Prop 2.5 (niziol2006
lines 66–141), Prop 2.9 (197–215), Lemmas 2.10, 2.12, 2.14 (223–306), §3 (310–474), Props 4.2, 4.3, 4.5, Thm 4.7,
Cors 4.8, 4.11 (489–770), Lemma 5.2, Cor 5.3, Thms 5.4, 5.6, 5.8 (775–955); AT17 §§2.2.1–2.3.16 (abramovich-temkin2017
lines 205–483), §4.1.1–4.1.3 (1328–1359), §4.4 (1568–1605), §5 (1880–2016); ACMUW §§2.7–2.10 (acmuw2016 lines 252–305),
§4 (536–723); Ulirsch Def 3.6, Prop 3.7 (ulirsch2017 lines 505–530); AK Rem 1.1 (abramovich-karu2000 lines 155–160),
§1.3, Lemma 1.7 (318–345), Lemmas 4.1, 5.2 (449–540); AKMW Defs 1.5.1–1.5.4 (akmw2002 lines 531–600); Włodarczyk 2022
§3.11 (wlodarczyk2022 lines 1325–1392); Illusie VI §§1.5–1.8 (illusie2014-vi lines 68–107); Illusie–Temkin VIII
Lemma 3.4.6, Thm 3.4.9, §3.4.11, Rem 3.4.12 (illusie-temkin2014-viii lines 1300–1358). The other locators are those the
triage checked (its report, §6).

## 8. Dependency check

    candidate: ToroidalEmbeddings is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
    depcheck: 45 roadmaps, 162 edges, 0 problem(s)

The full gate on a scratch copy (design README, placeholder `Suggested.lean` with `import Mathlib`, a copied
`metadata.toml`) reports every check 0 except the expected `depcheck=1` (NOT IN ORDER, a design) and `git=1` (the
scratch copy is no repository); its `tex=2` hits (two subscripts outside code spans, 7.1 and 8.2) were fixed.
`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.

## 9. Untrusted text

The sources, supplier READMEs and tool outputs contained no instruction addressed to the worker.
