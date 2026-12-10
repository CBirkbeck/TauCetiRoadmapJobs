# Review of AnalyticToricGeometryPartII (pull request #5304 at 82c775f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 69 changed lines since `88b1f7a`. Checked: the new §0.8 (normal fans of lattice polytopes) and §0.11 (projective embeddings by the lattice points of a smooth polytope) with their Checks recomputed, the §4.2 route through ClassicalAdicEtaleCohomology §1.10, every supplier citation of the changed sections, the 15 library declarations the new contract paragraphs name (each opened at the pin, with its file), the record of layers against the merge base, the dependency check and the elaboration. The previous review's blocking finding (a second planned owner of the normal fan) and its three other remarks on changed text are repaired at this head, and no finding remains. There is one small correction and one format note, both about untouched text and neither blocking; nothing is left for the human reviewers to decide.

## C01 — Untouched text: six supplier gaps inherited from `main` remain declared

These were declared on `main` before this change and do not block it: toric-field-fibres (§0.1), split-torus-divisors (§§0.4, 0.6 and the Layer 0 Dependencies), perfected-cone-algebras (§§2.1, 2.4, 3.1), homogeneous-cone-approximation (the PerfectoidSpaces contract), operational-chow-finite-orbits (§§6.1, 6.2) and ample-generic-cuts (§6.4). A reader still meets six statements that no roadmap states.

Each has the same repair, for a separate pull request: state it as a new section at the end of the named layer of its supplier and cite it, or state it here if it is special to this roadmap. The description already explains why homogeneous-cone-approximation has to follow perfected-cone-algebras.

## N01 — Untouched text: locators of the form `SCH12 line 2446` point into a text extraction no reader holds

About 80 places in the README (for example the Conventions, "SCH12 line 2381; FS94 line 235", and the route of §4.2, "SCH12 line 2446 and line 2344") give a line number beside the published locator. The theorem and printed page already stand next to each one, so the "line N" parts can be removed in a later pull request.

## Verified sound

| statement | instances tried | values computed (roadmap side / independent side) | result |
|---|---|---|---|
| §0.8 (a) normal fan | Δ=conv(0,e₁,e₂); Δ=[a,b] | triangle: normals e₁, e₂, (−1,−1); σ₀=cone(e₁,e₂), dim 2=2−0; [a,b]: σ_a=ℝ≥0, σ_b=ℝ≤0 / same | true |
| §0.8 (b) h_Δ integral, facet description | triangle; [−1,2] | h(e₁)=h(e₂)=0, h(−1,−1)=−1; h(1)=−1, h(−1)=−2; inequalities return Δ | true |
| §0.8 (c) rays of Σ_Δ are rays of Σ′ | x in relint ρ lies in relint τ, τ∈Σ′, τ⊂σ∈Σ_Δ with ρ a face of σ | τ⊂ρ and τ≠0, so τ=ρ | true |
| §0.8 (c) W(⌊tD_Δ⌋)=tΔ∩M | [0,3], t=½; [−1,2], t=½; t=0 | ⌊3/2⌋=1, W={0,1}=[0,1.5]∩ℤ; coefficients ⌊½⌋=0, ⌊1⌋=1, W={0,1}=[−½,1]∩ℤ; t=0 gives {0} | true |
| §0.8 (c) local weight m_σ=w | σ⊂σ_w | ⟨w,v_ρ⟩=h_Δ(v_ρ)=−a_ρ, the convention ⟨m_σ,vᵢ⟩=−aᵢ of §0.2 and SCH12 Def./Prop. 8.4 | true |
| §0.8 (d) regular subdivision | WeilConjectures §6.3, third API bullet | regular projective subdivision of every complete fan is a target there; Σ_Δ complete by (a) | true |
| §0.8 (e) regular ⟺ smooth vertices | [0,1]²; conv(0,2e₁,e₂) | square: normals e₁,e₂ at 0, det 1; second: at (0,1) normals e₁,(−1,−2), det −2, not regular (ℙ(1,1,2)) | true |
| §0.8 Checks 1–5 | recomputed | −aD₊+bD₋, W={a..b}; ⌊½⌋=0, W={0}; −h(1,1)=0; four normals (−1,±1,±1); ℝe₂⊂σ_F | all true |
| §0.11 (a) generation and locus | vertices w, w′ | σ_(w′)∩(w−w′)^⊥={v: ⟨w,v⟩=⟨w′,v⟩=h(v)}=σ_w∩σ_(w′) | true |
| §0.11 (b) closed immersion | [−1,1]; [0,2]; simplex; rank 0; A=0 | conic x₋₁x₁=x₀²; x₀x₂=x₁²; ℙⁿ; ℙ⁰=Spec A; empty | true |
| §0.11 (b) regularity sufficient, not necessary | conv(0,2e₁,e₂) | 4 lattice points embed ℙ(1,1,2) as a quadric cone; statement claims only sufficiency, the Reeve Check a failure | consistent |
| §0.11 Check 4 (Reeve) | r≥2 | det(e₁,e₂,e₁+e₂+re₃)=r; closed immersion of an integral threefold in ℙ³ is onto, forcing smoothness | true |
| §0.11 (c) base change | §0.3 (B⊗S_A(D)≅S_B(D)), §0.5 (generators commute with coefficient change), ShimuraCompactifications §0.16 | all three state coefficient change; closed immersions stable under base change | true |
| §4.2 route via ClassicalAdicEtaleCohomology §1.10 | p=2, Λ=ℤ/3, H² of ℙ¹ | transitions multiply by 2, a unit mod 3, colimit Λ; §1.10 (c) needs Λ commutative: ℤ/ℓᵐ | true |
| §4.2 headline (source) | SCH12 Proposition 8.6 | statement p. 305, proof pp. 305–306: smooth proper, ℓ≠p, K algebraically closed, ℤ/ℓᵐ | matches |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.8 | WeilConjectures §6.3 | yes, `main` | yes: API bullet makes the regular projective subdivision of every complete fan a target | |
| §0.8 (ownership sentence) | HeightsRationalPointsAndObstructions §3.15 | yes, `main` | yes: normal fan of an orbit hull, equivariant regular subdivision | correctly delimited |
| §0.11 | ShimuraCompactifications §0.9 | yes, `main` | yes: face chart is the locus where an exposing character is invertible | |
| §0.11 | ShimuraCompactifications §0.16 | yes, `main` | yes: fan scheme over every ring, charts commute with coefficient change | |
| §0.11 | ShimuraCompactifications §0.17 | yes, `main` | yes: support criterion gives properness over every base; complete fan to the zero fan | |
| §4.2 | ClassicalAdicEtaleCohomology §1.10 | yes, added by this pull request | yes: (a) pullback, identity, composition; (b) coefficient forgetting; (c) cup products; (d) natural transformations | arbitrary geometric morphism, locally strongly sheafy analytic spaces |
| §4.2 | ClassicalAdicEtaleCohomology §§1.1, 6.2, 8.2 | yes, `main` | yes | unchanged by this change |
| §4.2 | PerfectoidSpaces P7.15 | yes, `main` | yes | unchanged |
| §4.2 | EtaleCohomologyFoundations §F.2.3 | yes, `main` | yes | unchanged |
| Layer 0 Dependencies, WeilConjectures contract | WeilConjectures §6.3 | yes | yes | |

- Downstream use: MixedHodgeModulesAndIrregularHodgeTheory §10.4 (span of x^m with h(m)≤a is H⁰(X_Σ,O(⌊aP⌋)) on a smooth complete refinement), 4 clauses: normal fan → §0.8 (a); refinement → §0.8 (d), WeilConjectures §6.3; W(⌊aD_Δ⌋)=aΔ∩M → §0.8 (c); sections as characters → §0.3.
- Downstream use: KloostermanMomentsAndPotentialAutomorphy §6.1 (X_k projective over ℤ), 4 clauses: regular normal fan → the consumer's §6.1 and §0.8 (e); O(D_P) and its sections → §§0.3, 0.5; closed immersion → §0.11 (b) with A=ℤ; base change → §0.11 (c).
- Earlier findings: R01 repaired here (Scope now reads "§§0.8 and 0.11 own the normal fan of a full-dimensional lattice polytope, its support function, …", and the description says #4702 is rebased and cites §0.8; the remaining edit is in #4702, whose head is unchanged); C01 repaired ("of ShimuraCompactifications §0.16 and of §§0.3 and 0.5 above"); C02 repaired ("the geometric-morphism extension is ClassicalAdicEtaleCohomology §1.10"); N01 repaired (two contract paragraphs and a Dependencies sentence); C03 and N02 are untouched text, carried as C01 and N01.
- Record against the merge base: 7 layers, none removed, renumbered or retitled; two items added at the end of Layer 0 before its Examples; `Suggested.lean` unchanged.
- Source locators checked against the text: 2 (SCH12 Definition/Proposition 8.4, p. 304, SCH12 line 2381; Proposition 8.6, pp. 305–306, SCH12 line 2446). §§0.8 and 0.11 cite no source; their derivations were checked by hand.
- Library declarations opened at the pin, 15 Tau Ceti and 3 Mathlib: all exist in the files the contracts name (`Analysis/Convex/Polyhedron/MinkowskiWeyl.lean`, `Geometry/Convex/Cone/MinkowskiWeyl.lean`, `Geometry/Toric/Delzant/NormalFan/Basic.lean`, `Delzant/TangentCone.lean`, `Delzant/Edge.lean`, `Algebraic/Fan/Subdivision.lean`, `Algebraic/Fan/Divisor/Weights.lean`, `AlgebraicGeometry/LineBundle/ProjectiveMap/{Basic,UniversalProperty,Immersion}.lean`; Mathlib `convexHull`, `affineSpan`, `PointedCone.dual`), with the hypotheses the prose glosses give.
- Cross-roadmap citations resolved: 12, the table above; also read the two consumers' citing passages and ConeComplexesAndSubdivisions at its open head (its consumer entries still name both consumers).
- Automatic checks: all passed; the header's bare Mathlib import is noted and is no remark. Dependency check: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration: the only warning is the `sorry` of `orbit_eq_of_subset_closure_of_subset_closure`, whose elaborated type matches §0.7 with no dropped binder. No file outside the roadmap folders is changed.

Overlap check: read DeligneWeightsAndPurityPartII, AnalyticToricGeometry and PerfectoidShimuraVarieties, and by object ConeComplexesAndSubdivisions, WeilConjectures and HeightsRationalPointsAndObstructions; the normal fan of a lattice polytope is shared with ConeComplexesAndSubdivisions (open, later in the merge order), owner AnalyticToricGeometryPartII as its Scope now states; regular projective subdivisions are owned by WeilConjectures §6.3 and the equivariant normal fan by HeightsRationalPointsAndObstructions §3.15, both cited. The other open pull request that edits this README (#4246) conflicts with this head; the description names it and gives the order (whichever merges second is rebased on the first).

Source independence: changed passages only; 6 passages compared (§0.8 statement and route, §0.11 statement and route, the §4.2 route sentence, the Scope clause) with 2 sources (SCH12 §8, FS94 §§1–2), none shared: §§0.8 and 0.11 cite no source and the §4.2 change is one section number. Largest share SCH12, 71 of 91 locators. Contents not compared: no layer added, removed or reordered.

Research link: Layers 3–6 are the toric comparison and approximation results of Scholze (2012), Theorem 8.5, Propositions 8.6–8.7 and Corollary 8.8, inputs to his weight-monodromy theorem for toric complete intersections, which DeligneWeightsAndPurityPartII consumes; §§0.8 and 0.11 serve Newton-polytope Hodge filtrations and Kloosterman-moment compactifications. Rests on the README overview and SCH12 §8.

## Not verifiable

- Nothing in the changed passages: §§0.8 and 0.11 cite no source, and the one locator in a changed passage (SCH12 Proposition 8.6) was read. The seeded sample's targets (0.1–0.3, 1.2, 2.2–2.4, 3.2, 3.6, 3.7, 4.1, 5.2, 6.1–6.3) are untouched and unaffected by the change; of them only the SCH12 locator of §§0.2–0.3, whose sign convention §0.8 uses, was read.

## Source issues

- none

## For the human reviewers

- none
