# Review of AnalyticToricGeometryPartII (pull request #5304 at bcc3230)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 61 changed lines since `88b1f7a`. Checked: the new §0.8 (normal fans of lattice polytopes) and §0.11 (projective embeddings by the lattice points of a smooth polytope), with their Checks recomputed; the replacement of the Layer 4 geometric-morphism gap by ClassicalAdicEtaleCohomology §1.10, which was read in full; every supplier citation of the changed sections; the 15 Tau Ceti declarations they name, at the pin; the record of layers and items against the merge base (nothing removed or renumbered); the dependency check; and the elaboration. The mathematics of §§0.8 and 0.11 is correct as stated. The one blocking finding is about ownership: the normal fan of a full-dimensional lattice polytope, its support function and the polytope's description by the rays of a regular refinement now have a second planned owner, ConeComplexesAndSubdivisions (open pull request #4702), which claims the same two consumers. There are also three small corrections and two format notes, none of them blocking. Nothing is left for the human reviewers to decide.

## R01 (P2) — §0.8 and ConeComplexesAndSubdivisions §§7.1, 7.2, 7.4 and 8.3 both plan the normal fan of a full-dimensional lattice polytope, and both claim the same consumers

As things stand, two roadmaps plan the same statements, and each says it is the supplier of MixedHodgeModulesAndIrregularHodgeTheory's normal-fan gap. An implementer would build the normal fan twice, and whichever pull request merges second leaves the repository with two owners.

Here is the overlap, item by item:

- §0.8 (a) is the normal fan of a full-dimensional lattice polytope: its cones, the face bijection and completeness.
- §0.8 (b) is the integrality and linearity of h_Δ.
- The first sentence of §0.8 (c) is that Δ is cut out by the rays of any subdivision.
- §0.8 (d) is the existence of a regular refinement.

At the head of #4702 (`TauCetiRoadmap/ConeComplexesAndSubdivisions/README.md`), 7.1 (line 884) states the normal fan of every full-dimensional rational-normal polyhedron, lattice polytopes included. 7.2 (line 931) states the support function and its integrality when the vertices are lattice points. 7.4 (line 992) states "P = {u : ⟨u, v_ρ⟩ ≥ h_P(v_ρ) for every ray ρ of Σ'}" for every subdivision Σ′. The second bullet of 8.3 (line 1059) restates (d) and (c) together for a full-dimensional lattice polytope. Its Downstream consumers entries (lines 1508–1512) give 7.1, 7.4 and 8.3 as the supply for MixedHodgeModulesAndIrregularHodgeTheory's toric-normal-fan gap, and 7.1–7.2 as the supply for KloostermanMomentsAndPotentialAutomorphy. In this pull request both consumers cite §§0.8 and 0.11 instead (MixedHodgeModulesAndIrregularHodgeTheory line 1200, KloostermanMomentsAndPotentialAutomorphy line 2938). §0.8's ownership sentence (line 189) marks off HeightsRationalPointsAndObstructions §3.15 but does not mention this second plan.

The owner has to be this roadmap. It is on `main` and stands at 177 in the merge order, against 460 for ConeComplexesAndSubdivisions. Both consumers (284 and 337) also come before ConeComplexesAndSubdivisions, so they could not cite it.

The repair has two parts. In this pull request, add one clause to `## Scope and ownership` (after "to nonarchimedean and perfectoid geometry", line 742). It should say that §§0.8 and 0.11 own the normal fan of a full-dimensional lattice polytope, its support function, the description of the polytope by the rays of any subdivision, and the lattice-point embedding of a smooth one, with the regular subdivision taken from WeilConjectures §6.3. The description should then say that ConeComplexesAndSubdivisions is rebased on this change. In #4702, which is the change that removes the second owner: 7.1, 7.2, 7.4 and the second bullet of 8.3 cite AnalyticToricGeometryPartII §0.8 for lattice polytopes and say in one clause that they extend it to rational-normal polyhedra with real offsets. Its two consumer entries at lines 1508–1512 are then withdrawn.

## C01 — §0.11 (c) sends the reader to ShimuraCompactifications §0.3, which is about the face projection, not coefficient change

The statement says "under the coefficient-change identifications of ShimuraCompactifications §0.16 and §0.3" (line 209). ShimuraCompactifications §0.3 is "A section of the face projection". The identification B⊗_A S_A(D)≅S_B(D) that (c) needs is §0.3 of this roadmap, which the *Needs:* line lists separately. Write "of ShimuraCompactifications §0.16 and of §0.3 above".

## C02 — The scope paragraph still counts the geometric-morphism extension among the open supplier contracts

`## Scope and ownership` (line 744) says: "The field-fibre, cone-algebra, homogeneous-cone, split-torus, operational-Chow, ample-cut and geometric-morphism extensions have the exact required supplier contracts below". This change has removed the geometric-morphism contract: Layer 4 now cites ClassicalAdicEtaleCohomology §1.10, and the contracts list it as a supplied section. Drop "and geometric-morphism" from the list and add "the geometric-morphism extension is ClassicalAdicEtaleCohomology §1.10".

## C03 — Untouched text: six supplier gaps inherited from `main` remain declared

These gaps were on `main` before this change, so they do not block it:

- toric-field-fibres (§0.1, line 59);
- split-torus-divisors (§§0.4, 0.6);
- perfected-cone-algebras (§§2.1, 2.4, 3.1);
- homogeneous-cone-approximation (contracts, line 792);
- operational-chow-finite-orbits (§§6.1, 6.2);
- ample-generic-cuts (§6.4).

Each has the same repair, for a separate pull request: state it as a new section at the end of the named layer of its supplier and cite it, or state it here if it is special to this roadmap. The description explains why homogeneous-cone-approximation has to wait for perfected-cone-algebras.

## N01 — The supplier contracts and the Layer 0 Dependencies do not list the library declarations the new sections use

`### From Tau Ceti` and `### From Mathlib` do not name what §§0.8 and 0.11 use. That is the Delzant normal-fan, edge-basis and edge-end declarations, `TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`, `TauCeti.Toric.Fan.IsSubdivision`, `TauCeti.Toric.Fan.divisorWeights` and the `TauCeti.AlgebraicGeometry.InvertibleSheaf.projectiveMap` family on the Tau Ceti side, and `convexHull`, `affineSpan` and `PointedCone.dual` from Mathlib. The Layer 0 Dependencies paragraph (line 230) mentions "Tau Ceti toric and Weil-divisor modules" but not the line-bundle projective-map module. One sentence in each place would do.

## N02 — Untouched text: locators of the form `SCH12 line 2446` throughout the README point into a text extraction that no reader holds

Examples are line 21 ("SCH12 line 2381; FS94 line 235"), line 25, and the route of §4.2 (line 562). These positions belong to a private extraction. The published theorem and page already stand beside each one, so the "line N" parts can be removed in a later pull request.

## Verified sound

| statement | instances tried | values computed (roadmap side / independent side) | result |
|---|---|---|---|
| §0.8 (a) normal fan | Δ=[a,b]; Δ=[0,1]²; octahedron; rank 0 | [a,b]: σ_a=ℝ≥0, σ_b=ℝ≤0, σ_Δ={0}=dim 1−1; octahedron σ_e₁ has rays (−1,±1,±1), 4 rays in ℝ³ / same | true |
| §0.8 (a) σ_F∩σ_G=σ_H | v∈σ_F∩σ_G ⟺ face_v(Δ)⊇F∪G ⟺ face_v(Δ)⊇H | both sides equal | true |
| §0.8 (b) h_Δ integral, facet description | [a,b]: h(1)=a, h(−1)=−b; simplex: h(e_i)=0, h(−Σe_i)=−1 | integer at lattice vertices; facet inequalities give Δ | true |
| §0.8 (c) rays of Σ_Δ lie in Σ′ | point x∈relint ρ lies in relint τ⊂σ′; τ⊂ρ∩σ′⊂ρ, so τ=ρ | ρ∈Σ′ | true |
| §0.8 (c) W(⌊tD_Δ⌋)=tΔ∩M | Δ=[0,2], t=1/2, 1/3; Δ=[1,2], t=1/2; t=0 | {0,1}, {0}; coefficients −1, 1 give {1}=[½,1]∩ℤ; t=0 gives {0} / same | true |
| §0.8 (c) local weight m_σ=w | ⟨w,v_ρ⟩=h_Δ(v_ρ) on σ⊂σ_w; −a_ρ=h_Δ(v_ρ) | matches §0.2 convention ⟨m_σ,v_i⟩=−a_i | true |
| §0.8 (e) regular ⟺ smooth vertices; Delzant | Tau Ceti `IsDelzant` fields: bounded, smooth vertices, irredundant | each holds for a full-dimensional Δ with unimodular vertex normals | true |
| §0.8 Checks 1–5 | [a,b]; [0,1], t=½; [0,1]² with ray (1,1); octahedron; segment in ℝ² | −aD₊+bD₋, W={a..b}; ⌊½⌋=0, W={0}, ⌈½⌉ gives {0,1}; −h(1,1)=0; 4 rays; ℝe₂⊂every σ_F | all true |
| §0.11 (a) generation and locus | P=[−1,1], w=−1 | on the other chart χ^{−1}/χ^{1}=s², a unit exactly on the torus = U_{σ_{−1}}∩U_{σ_1} | true |
| §0.11 (b) closed immersion | P=[−1,1]; simplex; [0,1]²; n=0 | conic x₋₁x₁=x₀²; ℙⁿ isomorphism; Segre x₀₀x₁₁=x₁₀x₀₁; ℙ⁰=Spec A | true |
| §0.11 (b) surjectivity of the chart map | smooth vertex: σ_w^∨∩M=ℕm₁+…+ℕm_n, w+m_i∈P∩M | generators hit, so surjective | true |
| §0.11 Check 4 (Reeve tetrahedron) | r=2,3; det(e₁,e₂,e₁+e₂+re₃)=r | 4 lattice points ↦ ℙ³; image of torus is dense, closed immersion would force X≅ℙ³ | true |
| §0.11 (c) base change, projective | A=ℤ (Kloosterman §6.1); A=0 | closed immersions are stable under base change; A=0 is empty | true; pointer in (c) wrong (C01) |
| §4.2 headline, route via ClassicalAdicEtaleCohomology §1.10 | p=2, Λ=ℤ/3, ℙ¹ | H² transitions 1↦2↦1, colimit Λ; 1∪c=c; §1.10 (c) gives graded ring maps | true |
| §3.3 headline (untouched) | rank 0 | both sides one point | true |
| §5.3 headline (untouched) | ℙ¹, Y a K-point | Z a K♭-point with x♯ in U | true |
| §6.4 headline (untouched) | ℙ¹×ℙ¹, two fibres of a ruling | c=1, dim 1, degree 2 against O(1,1) | true |
| R01 overlap | ConeComplexesAndSubdivisions 7.1, 7.2, 7.4, 8.3 at 18c4af8 against §0.8 (a)–(d) | 7.4 = first sentence of (c); 8.3 second bullet = (c)+(d) for lattice polytopes | duplicate owner |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.8 | WeilConjectures §6.3 | yes, `main` | yes: its API bullet makes the regular projective subdivision of every complete fan a target | merge order 136, earlier |
| §0.8 (ownership sentence) | HeightsRationalPointsAndObstructions §3.15 | yes, `main` | yes: invariant normal fan of an orbit hull, equivariant regular subdivision | correctly delimited |
| §0.11 | ShimuraCompactifications §0.9 | yes, `main` | yes: face chart is the locus where an exposing character is a unit | |
| §0.11 | ShimuraCompactifications §0.16 | yes, `main` | yes: fan scheme and coefficient change over every ring | |
| §0.11 | ShimuraCompactifications §0.17 | yes, `main` | yes: complete fan gives a structure morphism that is proper over every base | |
| §0.11 (c) | ShimuraCompactifications §0.3 | yes | no: face-projection section; this roadmap's §0.3 is meant | C01 |
| §4.2 | ClassicalAdicEtaleCohomology §1.10 | yes, added by this pull request | yes: (a) pullback, identity, composition; (b) coefficient forgetting; (c) cup products; (d) field extension | X, Y strongly sheafy analytic: covers the toric analytifications |
| §4.2 | ClassicalAdicEtaleCohomology §1.1 | yes, `main` | yes | unchanged |
| §4.2 | PerfectoidSpaces P7.15 | yes, `main` | yes: (ii) a perfectoid tilde-limit's étale topos is the limit topos; (iii) finite-stage H^n of pulled-back abelian sheaves has colimit H^n, all n≥0 | unchanged; qcqs locally noetherian analytic stages cover the proper toric analytifications of the φ_p tower |
| §4.2 | EtaleCohomologyFoundations §F.2.3 | yes, `main` | yes: ULA is defined by the fibre comparison maps after every base change and is stated stable under base change, which covers field extension | unchanged; cited with ClassicalAdicEtaleCohomology §§6.2, 8.2 for field naturality |
| Layer 0 Dependencies | WeilConjectures §6.3 | yes | yes | |

- Downstream use: MixedHodgeModulesAndIrregularHodgeTheory §10.4 (span of x^m with h(m)≤a equals H⁰(X_Σ,O(⌊aP⌋)) on a smooth complete refinement), 4 clauses: normal fan → §0.8 (a); smooth complete refinement → §0.8 (d), WeilConjectures §6.3; W(⌊aD_Δ⌋)=aΔ∩M → §0.8 (c); sections as characters → §0.3 (with 0∈Δ, h(m)≤a ⟺ m∈aΔ by the consumer's definition).
- Downstream use: KloostermanMomentsAndPotentialAutomorphy §6.1 (X_k projective over ℤ), 4 clauses: Σ_k normal fan of P_k, regular → the consumer's own §6.1 bullets; D_{P_k} and its sections → §§0.3, 0.8 (c); closed immersion → §0.11 (b) with A=ℤ; base change → §0.11 (c).
- Record against the merge base: 7 layers, none removed, renumbered or retitled; items 0.1–0.7 and every later item unchanged; two items added at the end of Layer 0 before its Examples.
- Source locators checked against the text: 2 (SCH12 Proposition 8.6, statement p. 305 and proof pp. 305–306, which carry §§4.1–4.2). §§0.8 and 0.11 cite no source, and their derivations were checked by hand.
- Library declarations opened at the pin, 15: `TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull` (TauCeti/Analysis/Convex/Polyhedron/MinkowskiWeyl.lean:124), `PointedCone.fg_iff_dualFG` (TauCeti/Geometry/Convex/Cone/MinkowskiWeyl.lean:59), `TauCeti.Toric.normalCone_inf_normalCone`, `IsDelzant.normalFan`, `IsDelzant.mem_normalFan_cones_iff` (TauCeti/Geometry/Toric/Delzant/NormalFan/Basic.lean:191, 367, 380), `TauCeti.Toric.IsDelzant` (Delzant/Basic.lean:171), `IsSmoothVertex.edgeBasis` (Delzant/TangentCone.lean:58), `IsDelzant.edgeEnd` (Delzant/Edge.lean:259), `Fan.IsSubdivision` (Algebraic/Fan/Subdivision.lean:51), `Fan.divisorWeights` (Algebraic/Fan/Divisor/Weights.lean:83), `InvertibleSheaf.projectiveMap`, `existsUnique_projectiveMap`, `isImmersion_projectiveMap_of_surjective`, `isClosedImmersion_projectiveMap` (AlgebraicGeometry/LineBundle/ProjectiveMap/Basic.lean:291, UniversalProperty.lean:108, Immersion.lean:122, 140), `CategoryTheory.Sheaf.H.pullback` (CategoryTheory/Sites/SheafCohomology/Pullback.lean:111). All exist under the cited names, with the hypotheses the routes use.
- Cross-roadmap citations resolved: 11, the table above. Also read: ConeComplexesAndSubdivisions at its open head (7.1–7.4, 8.3, consumers, scope), DeligneWeightsAndPurityPartII §4.7, MixedHodgeModulesAndIrregularHodgeTheory §§10.4, 10.7 and contracts, KloostermanMomentsAndPotentialAutomorphy §6.1 and contracts.
- Automatic checks: all passed. The header's bare Mathlib import is noted and is not a finding. Six inherited gaps are listed as C03. Dependency check: `depcheck: 30 roadmaps, 146 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Elaboration of `Suggested.lean` (unchanged by this pull request): the only warning is the `sorry` of `orbit_eq_of_subset_closure_of_subset_closure`. Its elaborated type matches §0.7 and has no dropped binder.
- Overlap check: read DeligneWeightsAndPurityPartII (on `main` and at its open heads), AnalyticToricGeometry and PerfectoidShimuraVarieties, and by object ConeComplexesAndSubdivisions, HeightsRationalPointsAndObstructions, WeilConjectures and ToricIdealsAndMarkovBases. Shared objects and their owners:
  - The normal fan of a lattice polytope, its support function and its rays-of-refinement description are shared with ConeComplexesAndSubdivisions. The owner should be AnalyticToricGeometryPartII (R01).
  - The standard-simplex and Segre identifications over fields are owned by DeligneWeightsAndPurityPartII §4.7; §0.11 has them only as Checks of its general theorem.
  - The regular projective subdivision is owned by WeilConjectures §6.3, which this roadmap cites.
  - The equivariant normal fan is owned by HeightsRationalPointsAndObstructions §3.15, and §0.8 marks it off.

Source independence: changed passages only; 6 passages compared (§0.8 statement and route, §0.11 statement and route, the §4.2 route sentence, the two new consumer entries) with 2 sources (SCH12 §8, FS94 §§1–3). None is shared: §§0.8 and 0.11 cite no source, and the §4.2 change is one section number. Largest share SCH12, 71 of 93 locators. Contents not compared, because no layer was added, removed or reordered.

Research link: Layers 3–6 are Scholze's toric comparison and approximation theorems (Scholze 2012, Theorem 8.5, Propositions 8.6–8.7, Corollary 8.8), the inputs to his weight–monodromy theorem for toric complete intersections (Theorem 9.6), which DeligneWeightsAndPurityPartII consumes. The new §§0.8 and 0.11 serve Newton-polytope Hodge filtrations and Kloosterman-moment compactifications. This rests on the README overview and SCH12 §§8–9.

## Not verifiable

- None of the passages this change adds or alters carries a locator that could not be read. §§0.8 and 0.11 cite no source, and the one locator in a changed passage (SCH12 Proposition 8.6) was read. The other targets of the seeded sample (0.1, 0.2, 0.5, 0.7, 1.1–1.3, 2.1, 3.2–3.4, 4.1, 5.1, 5.3) are untouched by the change and unaffected by it, so they are outside this review.

## Source issues

- none

## For the human reviewers

- none
