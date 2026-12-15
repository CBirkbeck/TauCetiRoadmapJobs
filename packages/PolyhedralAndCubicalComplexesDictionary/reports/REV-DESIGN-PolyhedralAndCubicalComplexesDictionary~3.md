<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34700#issuecomment-7722347810 -->
Review (claude) of f37f0da

Verdict: accepted

**Source independence:** 22 passages compared with 11 sources (LR24 §§2.1.1–2.1.4; HW08 Definitions 2.1, 2.9, 3.1, 3.2, Example 3.3, Theorem 4.2; Mun25 Definition 1.1 and §2.2; Lea13 Appendix A, Theorems A.6, B.11, C.9; Cha07 §2.6; MN17 §2.1; Zho20 Appendix A; Hat02 §2.1; Lin25 §2 and Definitions 2.4–2.5; OS24 p. 12; LW24 by the second round), none shared beyond statements the mathematics forces (the longest common run, eight words, is in the definition of FW_n); largest share HW08, 21 of 91 locators; contents compared with HW08: independent.

**Research link:** The definitions are those in which Lafont–Ruffoni (2024, special cubulation of strict hyperbolization), Munro (2025, FW_n for random groups), Linton (2025) and Louder–Wilton (2024, one-relator groups), Marques–Neves (2017) and Zhou (2020, min–max theory) state their theorems; this rests on the README's consumers table and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. The one finding and all four small corrections and two format notes of the second round are repaired, the repaired passages (the link of a face of a hyperbolic cell, Leary's Theorem C.9, the statement that Salvetti complexes are special) recompute correctly, and the fifteen sampled targets agree with their sources at the locators given. I found no false statement, no missing hypothesis and no unowned prerequisite. There are no findings and no small corrections; two format notes, neither blocking.

## N01 — A Check would show why direct self-osculation has to be read on oriented walls for one-sided hyperplanes

8.2 and the Conventions say that the roadmap uses the oriented-wall form of direct self-osculation for every hyperplane, where HW08, Definition 3.1, introduces it for two-sided ones. The choice is the right one, and one instance shows it: the two-sheeted cover of the Klein-bottle square on which the hyperplane of a becomes two-sided (vertices v₀, v₁; a₀ : v₀ → v₁, a₁ : v₁ → v₀; loops b₀, b₁) has oriented walls {a₀, ā₁} and {a₁, ā₀}, link at v₀ the 4-cycle a₀, b₀, ā₁, b̄₀, and so a direct self-osculation at (v₀; a₀, ā₁). Since covers of HW-special complexes are HW-special (HW08, Corollary 3.8, p. 13), the Klein-bottle square cannot be HW-special, which is what 9.3 says and what a definition restricted to two-sided hyperplanes would miss. The instance would fit as a Check of 8.2 or 9.3.

## N02 — Four lines run past the wrap

The Commutators item of the Conventions, two lines of 5.1 (the definition of Lk(σ, K) and the first API bullet) and the Dependencies paragraph of Layer 6 are 116 to 167 characters long where the rest of the text wraps near 100.

## Questions for the author

- 7.4 and 9.4 quantify over all cube complexes. In which universe will the complexes be taken, and is FW_n meant to be independent of it? This stands from the second round; without signatures nothing can be checked, and the package stage has to choose.
- 4.1 identifies strict cube complexes with Leary's cubical complexes, which he takes from Bridson–Haefliger, Example I.7.40 (3). That text is not readable here; is strictness of 2.1 exactly that definition? (Also from the second round.)

## Verified sound

**The second round, remark by remark.**

- F01 (P1, the link of a face of a hyperbolic cell): repaired. 5.1 now reads "Let ⟨·, ·⟩_N be the restriction to N of the Euclidean inner product (κ ≥ 0), respectively of the negative −[·, ·] of the Lorentz form (κ < 0); it is positive definite, since for κ < 0 the span of F contains a point x of ℍⁿ, with [x, x] = 1 > 0, and the Lorentz form is negative definite on the orthogonal complement of x. The *link* Lk(F, C) is the set of vectors v of T ∩ N with ⟨v, v⟩_N = 1, with the angle metric arccos ⟨u, v⟩_N". The Conventions carry the same sign with a witness, the API bullet says "the unit sphere of (N, ⟨·, ·⟩_N)", 5.1 has the hyperbolic segment and a hyperbolic triangle as a Check, and the statement of 5.1 in `design/plan.json` names the form. Recomputed below.
- C01: repaired. 1.1: "For κ < 0 and n ≥ 1 this is the statement of SpecialFunctionsRankOneSymmetricSpaces 2.1 … ; M_κ⁰ is one point"; the Agreement bullet and the supplier contract carry the same restriction.
- C02: repaired. The locators of 9.3 end "… and Theorem 1.1, p. 2)"; Lin25 §2 is cited only in 6.1, where it applies (Lin25 line 205, p. 5: an immersion is a locally injective combinatorial map).
- C03: repaired. 9.3 has the API bullet "*Salvetti complexes.* For every simple graph Γ, finite or not, S_Γ is special (HW08, Example 3.3, pp. 10–11)" with its argument; the Check keeps the indirect self-osculation.
- C04: repaired. 7.1: "Leary proves it for cube complexes of any dimension: a cube complex is locally CAT(0) exactly when its vertex links are flag simplicial complexes (Lea13, Theorem C.9, p. 33)"; 7.2 and 7.4 cite C.9 with C.4. Read at Lea13 lines 1469–1474 (C.9 and its proof), 1377 (C.4), 1404 (C.6), 1260 (B.8), 1490 (C.11).
- N01: repaired ("Mun25, §2.2, pp. 8–9"; the graph metric is at Mun25 line 361, p. 9). N02: repaired (the ray Check of 2.2 points to LengthSpacesAndPointedLimitsDictionary 4.2, which has that ray among its Checks).

**Principles.** No route-specific shortcut; no roadmap re-planned; no upward or cyclic supply; no gap, no "must provide" line, no supplier addition; no algorithm; no machine path, pull-request number or process narrative in the README, the plan or the manifest. Dependency check:

    candidate: PolyhedralAndCubicalComplexesDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 27 roadmaps, 114 edges, 0 problem(s)

**Elaboration.** Not available: this lane does not elaborate, and a design has no `Suggested.lean`. Headline theorems, from the Summary: the length structure of the string pseudometric; subdivision, Hausdorffness and the CW structure; Salvetti complexes (nonpositively curved, special, fundamental group A_Γ); the cubical metrics; FW_(n+1) ⇒ FW_n. Their carriers (polyhedral and cube complexes) do not exist at the pins. For the package stage: the statement of 9.2 on two-cell attachments along arbitrary loops has all its carriers at the pin (`TauCeti.TwoCellAttachment`, `TauCeti.WedgeSum.circleFundamentalGroupMulEquiv`, Mathlib `PresentedGroup`) and is statable now.

**Sources: the seeded sample (15 targets), each read at its locator this round.**

- 1.1, 5.1: LR24 §2.1.1, p. 12 (lines 559–566: cells, the ball of radius π/(2√k), faces); §2.1.2, p. 13 (569–577, the strict definition and the remark on Bridson–Haefliger I.7.37; 592–595, B(X)); §2.1.3, pp. 13–14 (607–628); §2.1.4 and Lemma 2.2, p. 14 (638–657).
- 2.2: LR24 §2.1.4; Lea13 Appendix A, p. 23 (lines 1025–1042: unit cubes, all-right simplices, connected, the pseudometric "turns out to be a metric"); Theorem A.6, p. 24 (line 1088, an equivalence).
- 3.1: Hat02 §2.1, printed pp. 103–104 (lines 4448–4491: Δ-complexes; the identification "preserving a cyclic orientation" at 4486); Exercise 23, printed p. 133 (line 5779); Mun25 §2.2, p. 7 (lines 303–307). Hat02 Proposition 1.26 and Corollary 1.28 are on printed pp. 50 and 52 (lines 2266, 2353).
- 3.4, 6.3: HW08 Definition 2.1, p. 4 (lines 153–169: cube complex, combinatorial map, simple, flag, nonpositively curved, CAT(0)); Definition 2.9 and Remark 2.10, pp. 6–7 (249–266: immersion, local isometry as "full subcomplex"); Lea13 Definition B.2, p. 25 (line 1149); LR24 §2.1.2 (589–591).
- 4.2, 7.3: MN17 §2.1, pp. 5–6 (lines 216–232), with X a subcomplex of I^m = I(m, 0) (line 183) and the relative indexing Y(l) ⊂ I(m, k + l) for Y ⊂ I(m, k) (lines 389–391), which is the README's; Zho20 Appendix A, p. 37 (1660–1677); Cha07 §2.4, p. 7 (283–285, side length 1); Mun25 pp. 8–9 (322–324, 361–364).
- 7.2, 7.4: Mun25 Definition 1.1, p. 2 (lines 62–66) and FW_1 = FA (69–73); Mun25 §2.2, p. 8 (318–324); Lea13 Theorems B.11 (p. 29, line 1314), C.4, C.9.
- 8.2, 9.3: HW08 Definitions 2.2–2.3, p. 5 (187–203); Definition 3.1, pp. 9–10 (352–407); Definition 3.2, p. 10 (408–422); Example 3.3, pp. 10–11 (423–440); Remark 3.4, p. 11 (454); Theorem 1.1, p. 2 (48–56); Theorem 4.2, p. 16 (667–669: A-special exactly when there is an immersion to the Artin complex that is a local isometry on 2-skeleta, which for nonpositively curved X is a local isometry by Remark 2.10, as 9.3 says); Lemma 3.7 and Corollary 3.8, p. 13 (516–544); LR24 p. 2 (88–91).
- 9.1, 9.2: HW08 Definition 2.12, pp. 7–8 (291–303, "we do not require that Γ be finite"; 317–321 the Artin complex); Cha07 §2.1, p. 4 (151–158); §2.6, p. 9 (334–342) and its footnote (351–354); Theorem 2.6, p. 10 (358–364, the link with s⁺, s⁻); OS24 p. 12 (521–526).
- 9.4: LR24 p. 2 (89–91); Lin25 Theorem 7.2 in the introduction, p. 2 (line 52).
- Author-flagged as unverified: only `bridson-haefliger` (uncertified, settled); every use is a remark attributed through LR24 or Lea13.

**Library declarations opened at the pin** (each of the 97 Mathlib and Tau Ceti names of the supplier contracts has a declaration of that name at the pins; those the changed or sampled passages lean on were read). Mathlib: `FundamentalGroup.mul_def : p * q = .of (q.asHom.trans p.asHom)` (`Mathlib/AlgebraicTopology/FundamentalGroupoid/FundamentalGroup.lean`); `Topology.CWComplex`, a class over `[TopologicalSpace X]` with no Hausdorff argument (`Mathlib/Topology/CWComplex/Classical/Basic.lean`); `PreAbstractSimplicialComplex` and `AbstractSimplicialComplex` (`Mathlib/AlgebraicTopology/SimplicialComplex/Basic.lean`); `Prefunctor.IsCovering` (`Mathlib/Combinatorics/Quiver/Covering.lean`); `Topology.IsQuotientMap.continuous_lift_prod_left` and `_right` (`Mathlib/Topology/CompactOpen.lean`); `SimplyConnectedSpace`, `CoxeterMatrix`, `gaugeRescaleHomeomorph`, `Real.arcosh`, `PresentedGroup.toGroup`, `Subgroup.FiniteIndex`. Tau Ceti: `TauCeti.ripsComplex` (faces: nonempty with `dist (x a) (x b) ≤ 2 * r`, so none for r < 0; `TauCeti/AlgebraicTopology/SimplicialComplex/CechRips/Basic.lean`); `TauCeti.SerreGraph.dist` (an `sInf` in ℕ, 0 when no path; `TauCeti/Combinatorics/Graph/Serre/Dist.lean`); `TauCeti.riemannianEDist_sphere (hn : n ≠ 0)` (`TauCeti/Geometry/Manifold/Riemannian/Sphere/Distance.lean`); `TauCeti.FinitePolyhedralComplex.inter_face` (`TauCeti/Geometry/Convex/PolyhedralComplex/Basic.lean`); `AbstractSimplicialComplex.realizationCWComplex` under `[LinearOrder ι]`; `TauCeti.exists_homotopicRel_skeletonLT_finrank` (compact K in E with `finrank ℝ E ≤ n`, under `[T2Space X]`; `TauCeti/Topology/CWComplex/Classical/Skeleton/Compression.lean`); `PreAbstractSimplicialComplex.link` (no `TauCeti` namespace, as written), `TauCeti.PreAbstractSimplicialComplex.barycentricSubdivision`, `AbstractSimplicialComplex.restrict`, `AbstractSimplicialComplex.join`, `TauCeti.WedgeSum.lift`, `TauCeti.TwoCellAttachment`, `TauCeti.PresentationComplex.fundamentalGroupMulEquiv`, `AddCircle.fundamentalGroupMulEquiv`. No pinned declaration states a cube complex, a right-angled Artin group, a clique or flag complex, or an immersion of Serre graphs.

**Supplier and cross-roadmap citations, resolved now.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes (main) | yes, for n ≥ 1: `hyperboloid`, `hyperbolicDist`, "d is a metric on ℍⁿ", the tangent metric `−[·, ·]` | Conventions there: ℍⁿ with n ≥ 1; the README now says so |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open new roadmap, earlier in the order) | yes: `Rescaled c X`, metric c·d, dilation of ratio c | |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 3.1 | yes | yes: `AngleSphere n` a metric space; S⁰ two points of diameter π | an API bullet there |
| 2.2 (Checks) | LengthSpacesAndPointedLimitsDictionary 4.2 | yes | yes: two vertices at distance 0; the ray with edges `2^(−n)` | pointers only |
| 3.1 | LengthSpacesAndPointedLimitsDictionary 4.1, 4.2 | yes | yes: flat piecewise Riemannian metrics by edge lengths; d_g as infimum of simplexwise C¹ lengths | comparison |
| Summary, 7.2, Scope | CATZeroSpaces | yes (main) | yes: CAT(κ), κ ≠ 0, not treated there | not consumed |
| Consumers | GeometricTopology 7.4 | yes (main) | yes: virtual fibering and virtual Haken; special cube complexes left out | |
| Consumers | ClassifyingSpaces Layer 2 | yes (main) | yes: homology of a CW `K(G, 1)` | |
| Scope | ConeComplexesAndSubdivisions 9.1; CombinatorialHeegaardFloer 4.1; ReductiveGroups Layer 11 | yes (main) | yes: lattice polytopal complexes; the native complex of lattice cubes; the Salvetti model of an arrangement | compared, different objects |
| Scope | CoarseGeometryOfGroupsDictionary | yes (a design on the board, earlier in the order) | yes: Gromov hyperbolicity and geometric actions; its own scope leaves cube complexes to this dictionary | not consumed |

**Adversarial pass (values computed this round; the second round's rows with values are relied on for the text no repair touched and outside the sample).**

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 5.1 link, κ < 0 (repaired) | segment (1,0)–(cosh 1, sinh 1), F = {(1,0)} | N = ℝ(0,1); projection of the far vertex y − [x,y]x = (0, sinh 1); −[(0,1),(0,1)] = 1; link {(0,1)}, dimension 1 − 0 − 1 = 0 | holds | none |
| 5.1 link angle, κ < 0 | triangle (1,0,0), (cosh 1, sinh 1, 0), (cosh 1, sinh 1 cos θ, sinh 1 sin θ) | N = {x₀ = 0}; projections normalise to (0,1,0), (0,cos θ, sin θ); arccos gives θ; at θ = π the vertex (1,0,0) lies inside a segment, so 0 < θ < π is needed and stated | holds | none |
| 5.1, T ∩ N as a projection | κ < 0 | form of signature (1, dim F) on span F, nondegenerate, so span C = span F ⊕ N; lineality of T is span F; dim(T ∩ N) = (dim C + 1) − (dim F + 1) | pointed cone, link of dimension dim C − dim F − 1 | none |
| Conventions, Lorentz sign | (0,1) at (1,0) ∈ ℍ¹; 1.2 normalisation v/√[v,v] | [v,v] = −1 on x^⊥; [v,v] > 0 on the future cone | both uses correct | none |
| 1.1 | κ = 1, 4 at e₁, e₂; n = 0 | π/2, π/4, ratio √(1/4) = 1/2; S⁰ two points at D_κ; ℍ⁰ = {1} | holds | none |
| 2.2 length structure and Checks | ray with edges `2^(−n)`; boundary of the unit square; one-square torus | Σ_{k=m}^{n−1} 2^(−k) = 2^(1−m) − 2^(1−n); 2 against √2; √2/2 and 1/2 | holds | none |
| 3.1 simplicial ⇔ strict | triangle with an edge-cell glued on; two triangles sharing two vertices and no edge; cyclic triangle | simplicial and strict; two edges on {a,b}: neither, the cells meet in two points; v₀ < v₁ < v₂ < v₀ | holds | none |
| 3.2 second subdivision | one-vertex circle; a simplex with distinct vertices and two faces | K′: 2 vertices, 2 parallel edges; K″ a 4-cycle; faces with one image have one vertex set, hence are equal | holds beyond Δ-complexes | none |
| 3.4 | Rips complex at r < 0 and r = 0; 4-cycle; ∂Δ² | singleton needs 0 ≤ 2r: no faces; singletons and coincident points; flag; not flag | holds | none |
| 4.2 | I(2,1); tie; 4/9, 5/9, 13/27 | 16, 24, 9; 2a = (2b+1)·3^(i−j) even = odd; 13/27 → 4/9 → 1/3 → 0 and → 0 directly | holds | none |
| 4.1 low dimensions | 4-gon with boundary a ā b b̄ | bottom and right glued fixing the corner (1,0), no edge flipped: (a) holds; the link there has a loop, so not simple | a cube complex, as claimed | none |
| 6.3 local isometry | ∂[0,1]³ → [0,1]³; boundary of a square → square | image link an empty triangle in a full one: not full, though every adjacent pair of images is adjacent in the source; edge missing | "full subcomplex" is HW08 Definition 2.9, the stronger and correct form | none |
| 7.3 | n = 0, 1, 2; vertex function at a vertex w and under projection v ↦ v′ to a face | `∞ ≤ √0·∞ = 0` false; `√2 ≤ 2 ≤ √2·√2`; min_v = dist(x,w); dist(x,v′) ≤ dist(x,v) + ℓ¹(v,v′) | holds with n ≥ 1 | none |
| 7.4 FW_(n+1) ⇒ FW_n | X of dimension m ≤ n; ℤ on the line; ℤ/2 on [0,1] | X × [0,1]^(n−m) of dimension n, CAT(0) by 7.2 (finite factor); no fixed point; fixes 1/2 only | holds | none |
| 8.2 Klein-bottle square a b a b⁻¹ | four corners | link edges a–b, ā–b, b̄–a, ā–b̄; a ∥ ā; b ∥ b | one-sided, direct self-osculation at (v; a, ā); b indirect | none |
| 8.2 Möbius band | corners at u and w | links b, s, t̄ and b̄, s̄, t; s ∥ s̄; b ∥ t | core one-sided, no self-osculation; {b,t} indirect only | none |
| 8.2, 9.3 the oriented-wall convention | two-sheeted cover of the Klein-bottle square | oriented walls {a₀, ā₁}, {a₁, ā₀}; link at v₀: a₀, b₀, ā₁, b̄₀; direct self-osculation at (v₀; a₀, ā₁) | with HW08 Corollary 3.8 the base is not HW-special: the README's reading is HW08's | N01 |
| 9.1 | entry 2; edge plus isolated vertex | s t (t s)⁻¹ = ⁅s,t⁆; ℤ² ∗ ℤ | holds | none |
| 9.2 | square of {s,t}; triangle | path s·t·s̄·t̄ has class t⁻¹s⁻¹ts = (ts)⁻¹·⁅s,t⁆⁻¹·(ts); link the octahedron boundary | holds | none |
| 9.3 S_Γ special (new API) | empty graph; one vertex; edge; two isolated vertices; triangle | point; oriented walls {s}, {s̄}, germs s⁺, s⁻ non-adjacent: indirect; four corners pair every s^±, t^±; no square: osculate, do not cross; cube edges with three labels | special in each case | none |
| 9.3 Checks | ∂[0,1]³; a graph with a loop; Möbius band | links empty triangles: A-special, not nonpositively curved; darts e ≠ ē in walls {e}, {ē}; core one-sided | as stated | none |
| 9.4 | finite group; ⟨a, b ∣ a b a b⁻¹⟩ | trivial subgroup, a point; b a b⁻¹ = a⁻¹, ⟨a, b²⟩ ≅ ℤ² of index 2 | virtually compact special | none |

**Downstream use.**

- Downstream use: "G is virtually compact special" (LR24, p. 2; the consumers table), 6 clauses: finite-index subgroup → Mathlib `Subgroup.FiniteIndex`; fundamental group → Mathlib `FundamentalGroup` with the weak topology of 2.2; finite complex → 2.1; cube complex → 4.1; special → 9.3 (7.1, 8.1, 8.2); nonempty and connected → 9.4. LR24's own definition (a local isometry to a Salvetti complex) agrees through HW08, Theorem 4.2, cited and not proved in 9.3.
- Downstream use: "G has property FW_n" (Mun25, Definition 1.1), 5 clauses: group → Mathlib; cubical action → 7.4 with 6.3; dimension n → 2.1; CAT(0) cube complex → 7.2; fixed point of the space → 7.4. The universe is the first question above.
- Downstream use: "the link of a cell of an M_κ-complex" (LR24, §2.1.3), 4 clauses: cell and face → 1.2, 2.1; tangent cone T → 5.1; normal space N with a positive definite form → 5.1, now with −[·, ·] for κ < 0; gluing by canonical isometries → 2.1.

**Duplication audit.** Searched the roadmaps on main and at the open heads by object (cube complexes, right-angled Artin groups, property FW, flag complexes, polyhedral complexes, special cube complexes, the string pseudometric, M_κ-complexes). The hits are different objects: the cube of resolutions (KhovanovHomology), lattice cubes (CombinatorialHeegaardFloer), exact cubes (ColemanIntegration), rational polyhedral complexes embedded in a vector space (ScatteringDiagrams, TropicalAndBerkovichArithmetic, ConeComplexesAndSubdivisions), flag complexes of subspaces; or mentions that leave the subject to later roadmaps (GeometricTopology, ClassifyingSpaces, LengthSpacesAndPointedLimitsDictionary, whose scope names M_κ-polyhedral and cube complexes as not treated). No other open pull request changes this roadmap, drops an id it cites, or defines one it cites. Ownership against the open pull requests was checked through that search over their heads.

Overlap check: read LengthSpacesAndPointedLimitsDictionary, GraphsOfSpaces, FreeGroupsAndLimitGroups, FinitenessAndDualityOfGroups and PlanarTopology (and the board design CoarseGeometryOfGroupsDictionary); piecewise Riemannian simplicial complexes are owned by LengthSpacesAndPointedLimitsDictionary Layer 4 and compared in 3.1; Serre graphs, Stallings graphs and polygonal complexes are FreeGroupsAndLimitGroups' and used through Tau Ceti, their immersions and coverings owned here; nothing else shared.

**Organisation.** Nine layers named by their mathematics; no sentence says the roadmap follows a source. The order is forced by the dependency lines: 2 needs 1; 3 needs 2; 4 needs 2 and 3.3; 5 needs 4 and 3.1; 6.3 needs 5.2 and 3.4; 7.1 needs 6.3; 8 needs 4 and 5.2; 9 needs 7 and 8. Set beside HW08 (§2.1 cube complexes and completions, §2.2 local isometries, §2.3 right-angled Artin and Coxeter groups, §3 special cube complexes, §4 the characterisations), the layers do not map one to one: HW08's §2 is spread over Layers 4 to 9, and maps of complexes come before curvature and hyperplanes here.

Source independence: 22 passages compared with 11 sources (LR24 §§2.1.1–2.1.4; HW08 Definitions 2.1, 2.9, 3.1, 3.2, Example 3.3, Theorem 4.2; Mun25 Definition 1.1 and §2.2; Lea13 Appendix A, Theorems A.6, B.11, C.9; Cha07 §2.6; MN17 §2.1; Zho20 Appendix A; Hat02 §2.1; Lin25 §2 and Definitions 2.4–2.5; OS24 p. 12; LW24 by the second round), none shared beyond statements the mathematics forces (the longest common run, eight words, is in the definition of FW_n); largest share HW08, 21 of 91 locators; contents compared with HW08: independent.

Research link: The definitions are those in which Lafont–Ruffoni (2024, special cubulation of strict hyperbolization), Munro (2025, FW_n for random groups), Linton (2025) and Louder–Wilton (2024, one-relator groups), Marques–Neves (2017) and Zhou (2020, min–max theory) state their theorems; this rests on the README's consumers table and the sources read.

## Not verifiable

- Bridson–Haefliger, Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20: uncertified; each use is a remark, checked only against the open source that quotes it (LR24 §§2.1.2 and 2.1.4; Lea13 Appendices A to C).
- The published versions of the journal articles: the locators are those of the arXiv versions and of the authors' corrected preprint of HW08, as the manifest says.
- LW24 (Definitions 2.3 to 2.13) and JZL25 (§2.4), cited in 6.1 and 6.2, are outside the sample and were not reopened this round; the second round read them.
- Elaboration: not available in this lane.

## Source issues

- **Gap** in HW08 at Definition 3.1, p. 10: the source says direct self-osculation is defined for a two-sided hyperplane; it should be defined on oriented walls for every hyperplane, as its Lemma 3.7 uses it; affects a stated result.
- **Misprint** in Zho20 at Appendix A, p. 37: the source says the distance on the vertices of I(m, k) sums coordinate differences over i from 1 to k; it should be over i from 1 to m; affects nothing.
- **Misprint** in Zho20 at Appendix A, p. 37: the source says the nearest-vertex map is introduced with indices k, l and then evaluated with indices i, j; it should be one pair of indices; affects nothing.

## For the human reviewers

- Licence: HW08 is read from the first author's page as a corrected preprint (manifest, `HW08`); its numbering, not the journal's, is what the README cites.
- Not tested: wording and arrangement were not compared with Bridson–Haefliger (6 of 91 locators, uncertified), the standard text for Layers 1, 2 and 5.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f37f0da10a236aff37fe9f9ca9ad7c094f874ccb", "job": "REV-DESIGN-PolyhedralAndCubicalComplexesDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
