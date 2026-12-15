<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34871#issuecomment-7726083665 -->
Review (claude) of f538bf5

Verdict: accepted

**Source independence:** 15 passages compared with 9 sources (LR24 §§2.1.1–2.1.4, HW08 Definitions 2.1, 2.2–2.3, 3.1 and 3.2, Mun25 Definition 1.1 and §2.2, Lea13 Appendix A and Definition B.2, LW24 Definitions 2.12–2.13, Lin25 Definition 2.5, MN17 §2.1, Zho20 Appendix A, Hat02 Proposition 1.26 with its proof against the route of the new unit), none shared beyond phrases the mathematics forces (at most 8 consecutive words); largest share HW08, 28 of 127 source mentions; contents compared with HW08 (§2 background with 2.1 the 2-skeleton, 2.2 local isometries, 2.3 Artin and Coxeter groups; §3 special complexes; §4 onwards the characterisation and separability): independent, the nine layers do not map onto its sections.

**Research link:** The dictionary supplies the vocabulary in which Lafont–Ruffoni (2024, special cubulation of strict hyperbolization), Munro (2025, FW_n for random groups), Linton (2025) and Louder–Wilton (2024, one-relator groups) and Haglund–Wise (2008, special cube complexes) state their theorems; README Summary and consumers table, and the texts read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: both findings of the first round are repaired, and the repaired passages, the new unit for AlgebraicTopology and the sampled sections recompute without an error. The definition of a combinatorial map of cube complexes and the gluing of vertex links now go through faces of model cubes, and the theorem on attaching 2-cells along loops has moved to a supplier addition, AlgebraicTopology §1.7, which is sound and placed where its subject is. Two small corrections and three format notes, none blocking.

## C01 — Two Checks of 9.2 speak of "the kernel" of a map that 9.2 no longer states

After the two-cell theorem moved to AlgebraicTopology §1.7, the sixth and seventh Checks of 9.2 (the wedge of two circles with a cell along a, and the attachment with no loops) still say "The kernel is the normal closure of a" and "the kernel is trivial". The fifth Check introduces them as Checks of the cited statement, but a reader who lands on the sixth has no map in 9.2 whose kernel is meant. Say "the kernel of π₁(X, x) → π₁(Y, x)" once in each, or open both with the words the fifth and eighth already use ("for the statement of AlgebraicTopology §1.7"). The values are right: I recomputed them (table below).

## C02 — The model spaces are introduced in the opening paragraph of LR24, §2.1, not in §2.1.1

1.1 cites "LR24, §2.1.1, p. 12" for the model spaces M_κⁿ and their planes. In the text, M_kⁿ and d-planes are defined in the paragraph that opens §2.1 (LR24 lines 553–558, printed p. 12); §2.1.1, "Cells", starts after it (line 559) and is the right locator for 1.2. The page is correct. Cite "LR24, §2.1, p. 12" in 1.1.

## N01 — The definition of a full subcomplex in HW08 is on p. 7

3.4 cites "HW08, Definitions 2.1 and 2.9, pp. 4 and 6". Definition 2.9 begins on p. 6, and its sentence defining a full subcomplex is at the top of p. 7 (HW08 lines 255–256). "pp. 4 and 6–7" finds it.

## N02 — The manifest records a work the README does not cite

`sources.toml` has an entry `LW25` (Li–Wang) with `cited_for = []` and a version note that tells how the paper was searched and why it is not cited. It misleads nobody, but a manifest of cited works reads more cleanly without the narrative; the note could shrink to "not cited".

## N03 — The route of the new unit needs a word on the case of no loops

In the unit for AlgebraicTopology §1.7, the route applies the two-open theorem to the complement of the centres and the complement of X. With an empty index type there are no cells, the second set is empty and the theorem does not apply; the statement is then the homeomorphism `TauCeti.TwoCellAttachment.inclHomeomorphOfIsEmpty` (kernel trivial, the normal closure of the empty set), as the seventh Check of 9.2 computes. One clause in the route would save an implementer the detour.

## Verified sound

**Repairs of the first round, finding by finding.**

- **F01 (combinatorial maps through model cubes): repaired.** 6.3 now reads "there are a cube C_μ of Y, a face G of C_μ of the dimension of C_λ and an isometry g : C_λ → G with f ∘ p_X = p_Y ∘ g on C_λ; G need not be a model cube of Y", and 5.2 glues "the corner simplices of G at c and of G′ at c′ … through the linear part of the canonical isometry h : G → G′ of 2.1 whenever it exists and h(c) = c′". On the instance that refuted the old text (the boundary 4-cycle in the square indexed by itself) each edge now goes onto an edge face and the Check holds; for two squares on one edge indexed by the squares the link is a path of two edges, as the new Check of 5.2 says. I looked for the same slip elsewhere (2.1 strictness, 4.1 products, 7.3 the min-function, 8.1 the midcube complex, 8.2, 9.3): each is stated through faces or is equivalent to the all-cells form (rows below).
- **F02 (the two-cell theorem owned here): repaired.** The scope now lists it under "Stated elsewhere and used here": "the kernel of the map of fundamental groups induced by attaching 2-cells to any space along loops at a point … : AlgebraicTopology §1.7"; 9.2 cites "AlgebraicTopology §1.7; Hat02, §1.2, Proposition 1.26 (a), p. 50, and Corollary 1.28, p. 52"; the unit is `additions/two-cell-attachments.md`, recorded in `additions.json`; `Suggested.lean` declares nothing and its docstring says why. The unit is reviewed below.
- **C01 (locator of the Salvetti complex): repaired.** 9.2 cites "HW08, §2.3, p. 8, where it is ART(Γ)"; read at HW08 line 317 (printed p. 8). The manifest's HW08 locator carries the same addition.
- **C02 (correspondences of 4.1): repaired.** "Up to the choice of the index family (complexes with the same space and the same cells, …), the cube complexes of dimension at most 1 correspond to the Serre graphs".
- **Question on immersions of Serre graphs:** unchanged, and nothing to change: FreeGroupsAndLimitGroups on main defines neither immersions nor coverings of Serre graphs (searched its README for "immersion", "locally injective", "covering").

**Principles.** No route-specific shortcut, no re-planned roadmap, no gap or "must provide" line, no algorithm, no `set_option`, no sorry'd data, no machine path, no pull-request number in the six files. Each supplier is on main (AlgebraicTopology, SpecialFunctionsRankOneSymmetricSpaces) or earlier in the merge order (LengthSpacesAndPointedLimitsDictionary, the line directly before this roadmap). Dependency check output:

    depcheck: 29 roadmaps, 119 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Elaboration.** `lake env lean` on `packages/PolyhedralAndCubicalComplexesDictionary/Suggested.lean` from the content repository: exit 0, no message (the file has two Mathlib imports, one module docstring and an empty namespace; no `sorry`, so not even that warning). There is no declaration, so the `#check` comparison and the one-tactic probe have nothing to run on: no padding is possible.

**Headline theorems** (from the Summary): the length structure of the string pseudometric (2.2); subdivision, Hausdorffness and the CW structure (3.2, 3.3); Salvetti complexes are nonpositively curved, special, with π₁ = A_Γ (9.2, 9.3); d₂ ≤ d₁ ≤ √n·d₂ and d₁ = combinatorial distance on vertices (7.3); FW_(n+1) ⇒ FW_n (7.4). Each needs M_κ-polyhedral or cube complexes with their quotient, faces, canonical isometries and (for three of them) links or string pseudometrics. Neither library has them: I searched the pinned Tau Ceti for cube complexes, clique and flag complexes and right-angled Artin groups (only chain-level "cube complexes" of Khovanov homology and `TauCeti.FinitePolyhedralComplex`, whose `inter_face` field forbids self-gluing). The module docstring names each headline with the missing carrier, and no stand-in is stated. The carrier is a layer of this roadmap, not a few simple definitions, so I agree that nothing is statable.

**The supplier addition (AlgebraicTopology §1.7, "Attaching 2-cells along loops").**
- Place and id: Layer 1 "van Kampen through the fundamental groupoid" on main ends with §1.6; the only tokens "1.7" in that README are "Theorems 1.7 and 1.8" of a source (lines 3688, 5689), so §1.7 is free. The two open pull requests that carry AlgebraicTopology have the same six units in Layer 1. Its form (a `###` heading, a `*Needs:*` line, "Hatcher, …, p.50") is the layer's; it carries no record line and no gap.
- Not stated elsewhere: the pinned Tau Ceti has `surjective_map_incl`, `map_incl_fromPath` and `exists_comp_incl_eq_iff` in `TauCeti/AlgebraicTopology/FundamentalGroup/TwoCellAttachment.lean` and no kernel statement; FreeGroupsAndLimitGroups cites Hatcher's Proposition 1.26 only for a combinatorial presentation of polygonal complexes, with "no topological fundamental-group comparison"; no other roadmap on main or at an open head states it.
- Sources: Hatcher, Proposition 1.26 (a) is on printed p. 50 (Hat02 line 2266, running head "50 Chapter 1") for a path-connected X with loops joined to the base point by paths, as the unit says; Corollary 1.28 is on p. 52 (line 2353). Both locators are given in 9.2 of this README.
- Truth for an arbitrary X: I checked the reduction to the path component X₀ of x. The attachment of X₀ carries the subspace topology of Y, because every attaching loop lands in X₀ and so a saturated open set of X₀ ⊔ cells extends to one of X ⊔ cells. A path σ from x stays there: the set of times with σ(t) in X₀ ∪ cells is open and closed, since near a time off the centres (a closed set) the radial push gives a path in X, and a point of an open cell is pushed onto the image of a loop, which lies in X₀. Hatcher's argument then applies to X₀.
- The second route: the homomorphism from the presented group G to π₁(Y) is surjective because π₁ of the wedge is; composed with the map induced by the extension Y → `TauCeti.classifyingSpace G` and `TauCeti.classifyingSpaceFundamentalGroupMulEquiv` it is the identity on the generators, hence injective. `exists_comp_incl_eq_iff` (opened: maps extend exactly when every `(γ i).map f` is homotopic to the constant path) gives the extension.
- Its uses of §1.3, §1.4, §1.5 are in the citation table.

**Sampled sources, read at their locators** (all 15 sampled targets; every locator found, hypotheses compared).
- HW08 (the first author's corrected preprint): Theorem 1.1 p. 2 (line 48); Definition 2.1 p. 4 (cube complex as a CW complex, combinatorial map as "a k-cell of Y precomposed by an isometry", simple, flag, nonpositively curved, CAT(0); line 153); Definitions 2.2–2.3 p. 5; Definition 2.9 pp. 6–7 and Remark 2.10 p. 7; Definition 2.12 pp. 7–8 with "we do not require that Γ be finite" (line 303); §2.3 p. 8, ART(Γ); Definition 3.1 pp. 9–10 (the five pathologies, the open cubical neighbourhood N(S), two-sidedness with the wall form stated as equivalent, osculation, direct and indirect self-osculation introduced for 2-sided H); Definition 3.2 p. 10 (the three lists are those of 9.3); Example 3.3 pp. 10–11; Remark 3.4 p. 11; Corollary 3.8 p. 13; Theorem 4.2 p. 16.
- LR24: p. 2 (special, virtually compact special; line 88); §2.1.1 p. 12 (cells, the ball of radius π/(2√k), faces); §2.1.2 p. 13 (cell complexes, the report on Bridson–Haefliger I.7.37, cubical complexes, B(X), cubical subdivision); §2.1.3 pp. 13–14; §2.1.4 and Lemma 2.2 p. 14. One slip: C02.
- Mun25: Definition 1.1 p. 2 and FW₁ = FA; §2.2 pp. 7–9 (cubes `[−1,1]^n`, simplicial, flag, Link(x), nonpositive curvature, Υ(X), the carrier H × `[−1,1]`, the graph metric); Theorem 2.1 p. 8.
- Lea13: Appendix A p. 23 (strings, the pseudometric is a metric); Theorem A.6 p. 24; Definition B.2 p. 25; Theorem B.8 p. 28; Theorem B.11 p. 29 (its proof shows the fixed set nonempty for CAT(0) cubical complexes); Appendix C p. 29; Theorem C.4 and Proposition C.6 p. 31; Theorem C.9 and Corollary C.11 p. 33.
- LW24: Definition 2.3 p. 7; 2.6 p. 8; 2.8 and 2.10 p. 9; 2.12, 2.13 and Remark 2.14 p. 10. Lin25: §2 p. 5; Definitions 2.4–2.5 p. 7; Theorem 7.2 p. 2. JZL25 §2.4 p. 9. MN17 §2.1 pp. 5–6. Zho20 Appendix A p. 37. Cha07 §2.1 p. 4; §2.4 p. 7; §2.6 and its footnote p. 9; Theorem 2.6 p. 10. Hat02: Proposition 1.26 p. 50; Corollary 1.28 p. 52; §2.1 p. 104 (CW structure of a Δ-complex, the cyclic identification); Exercise 23 p. 133. OS24 p. 12 (graph products over a flag complex).

**Adversarial table** (values computed by me; the repaired and added passages, the sampled targets and the headlines).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.2 Link(x), gluing through faces | one-square torus; two squares on one edge indexed by the squares; Klein-bottle square | corners (0,0): a–b, (1,0): ā–b, (1,1): ā–b̄, (0,1): a–b̄, a 4-cycle; the common edge is a face of both squares, its germ is one vertex, a path of 2 edges; corners a–b, ā–b, a–b̄, ā–b̄, the 4-cycle a, b, ā, b̄ | holds | none |
| 6.3 combinatorial map | ∂square → square indexed by itself; point → interior point of an edge; square → edge | each edge onto an edge face, 2 germs ↦ 2 germs, not joined in the source, joined in the target: immersion, image not full; no 0-dimensional face through an interior point; dimension 2 ≠ 1 | holds | none |
| 6.3 well-definedness, composites of local isometries | g, g′ onto faces G, G′; f, h local isometries | g′ ∘ g⁻¹ commutes with p_Y, canonical by uniqueness in 2.1; an injective map onto a full image is an isomorphism onto it (an edge between images is the image of an edge), so h(f(Link)) is full in a full subcomplex | holds | none |
| 2.1 strict, top cells only | faces F ⊆ C_λ, F′ ⊆ C_μ in a strict complex | p(F) ∩ p(F′) ⊆ p(G) = p(G′); by injectivity on C_μ it is p(h(F ∩ G) ∩ F′ ∩ G′), a face or empty | equivalent to the all-cells form | none |
| 4.1 cubical = strict | cell p(F) inside an embedded p(C_λ) | a point of relint F equals a point of relint F′ ⊆ C_λ, (b) gives h : F → F′ with p ∘ h = p, so p(F) = p(F′) | holds | none |
| 4.1 products | Y finite | (⊔C_λ) × (⊔C_μ) → (⊔C_λ) × Y quotient (first factor locally compact), then → X × Y quotient (Y compact Hausdorff by 3.3) | holds | none |
| 1.1 model spaces | κ = 1, 4, −1, −4; n = 0 | d(e₁, e₂) = π/2, π/4; d((1,0), (cosh t, sinh t)) = \|t\|, \|t\|/2; M_κ⁰: 2 points at π/√κ, or 1 point | holds | C02 (locator) |
| 2.2 string pseudometric (headline) | edges 1/n; ∂square; torus; ray 2^(−n) | inf 1/n = 0; 2, not √2; √2/2 and 1/2; Σ_{k=m}^{n−1} 2^(−k) = 2^(1−m) − 2^(1−n) | holds | none |
| 3.2 L′ simplicial when simplices have distinct vertices (headline) | two faces F, F′ of one simplex with p(F) = p(F′); one-vertex circle | canonical h : F → F′ fixes images of vertices, vertices distinct in K, so F = F′ and a chain sits in the top simplex in one way; K′ has 2 vertices and 2 parallel edges, K″ a 4-cycle | holds | none |
| 3.3 CW structure (headline) | torus; ∂cube; folded edge | 1, 2, 1 cells; 8 − 12 + 6 = 2; open edge 2-to-1, so (a) is needed | holds | none |
| 3.4 flag, clique, full, Rips | ∂Δ²; 4-cycle; r ≥ 0, r < 0 | 3 pairwise joined vertices, no face; {a, c} no edge, full; `ripsComplex` faces are nonempty with dist ≤ 2r, singletons iff 0 ≤ 2r | holds | none |
| 4.2 grids | I(2, 1); n(2, 0) at 4/9, 5/9 | 16, 2·3·4 = 24, 9, χ = 1; 4/9 ↦ 1/3 ↦ 0 and ↦ 0; 5/9 ↦ 2/3 ↦ 1 and ↦ 1 | holds | none |
| 5.1 links | arc e₁ to (e₁+e₂)/√2; hyperbolic triangle | (e₁+e₂)/√2 − e₁/√2 = e₂/√2 ∈ T ∩ N; projections (0,1,0), (0, cos θ, sin θ), angle θ | holds | none |
| 6.1 immersions, coverings | 2-cycle over the 1-rose; segment | 2 darts ↦ 2 darts at each vertex; ends have 1 of 2 | holds | none |
| 6.2 branched immersion ⇒ branched map | two sides with one image, in one face and in two faces, same and opposite directions | same face: one direction, the two start corners are distinct, at one vertex, with one image; two faces: corners (prev s₁, s₁) and (s₂, next s₂) at one vertex with one image | holds | none |
| 6.2 Checks | 2-gon over 1-gon; wedge of two 1-gons | links: one edge e₁–ē₂ onto a–ā, d = 2; 4 germs ↦ 2, one side per edge | holds | none |
| 7.1 nonpositive curvature | product of graphs; two squares on two edges; ∂cube | K_{m,n}, no triangle; bigon; empty triangle | holds | none |
| 7.3 metrics (headline) | n = 0; v, w vertices; z in a face G | √0·∞ = 0 < ∞; c_w ≤ c_v + ℓ¹(v, w); ℓ¹(z, v) = ℓ¹(z, v′) + ℓ¹(v′, v) and c_{v′} ≤ c_v + ℓ¹(v, v′) for the projection v′ | holds | none |
| 7.4 FW (headline) | n = 0; ℤ on the line; ℤ/2 on an edge; X × `[0,1]^(n−m)` | discrete and connected, a point; no fixed point; midpoint only; dimension m + (n − m), simply connected by the product homeomorphism, fixed point projects | holds | none |
| 8.1 hyperplanes | torus | hyperplane of the bottom edge a is {x = 1/2}; H × `[−1,1]` sends both boundary circles onto b | holds | none |
| 8.2 pathologies | Klein square `a b a b⁻¹`; Möbius band | bottom a and top ā parallel, one-sided, a and ā not joined in the link: direct; b ∥ b, indirect only; links b, s, t̄ at u and b̄, s̄, t at w, s ∥ s̄, walls {b, t}, {b̄, t̄}, (u; b, t̄) indirect | holds | none |
| 9.1 right-angled Artin groups | Artin–Tits relators at entries 2, 1, 0 | `artinRelation` = (i i′)(i′ i)⁻¹ = ⁅i, i′⁆; i·i⁻¹ = 1; empty words | holds | none |
| 9.2 π₁(S_Γ) (headline) | the loop s, t, s⁻¹, t⁻¹; link of the 3-torus | class t⁻¹s⁻¹ts by `mul_def`, = (ts)⁻¹(t s t⁻¹ s⁻¹)(ts); 8 triangles s^± t^± u^±, the octahedron | holds | C01 (wording) |
| 9.3 special | two-sheeted cover of the Klein square; S_Γ | corners of square 1: a₀–b₀, ā₀–b₁, a₁–b̄₁, ā₁–b̄₀; of square 2: a₁–b₁, ā₁–b₀, a₀–b̄₀, ā₀–b̄₁; link at v₀ the 4-cycle a₀, b₀, ā₁, b̄₀; a₀ ∥ ā₁: direct; in S_Γ the oriented wall of s is {s}, s⁺ and s⁻ in different oriented walls: indirect | holds | none |
| §1.7 kernel (addition) | ι empty; S¹ with the double loop; wedge a, b with loop a; point ⊔ circle with the constant loop | ⊥ = normalClosure ∅; 2ℤ, quotient ℤ/2; b a b⁻¹ in the normal closure and not in ⟨a⟩; both groups trivial, Y = sphere ⊔ circle | holds | N03 |
| §1.7 Check, w = b⁻¹a⁻¹ba | conjugate by a; powers of w | a w a⁻¹ = a b⁻¹ a⁻¹ b, reduced, length 4; w cyclically reduced, so \|wⁿ\| = 4\|n\| and the length-4 elements of ⟨w⟩ are w and w⁻¹ = a⁻¹b⁻¹ab | holds | none |
| §1.7 wedge presentation, second route | G = ⟨S ∣ w_i⟩ | G → π₁(Y) → π₁(BG) ≃ G is the identity on S | holds | none |

**Library declarations opened at the pins.** Every backticked library name of the README and of the unit (111 names) has a declaration of that name at the pins. Opened and read: Mathlib `FundamentalGroup.mul_def : p * q = .of (q.asHom.trans p.asHom)`, `FundamentalGroup.map`, `FundamentalGroup.fromPath` (`Mathlib/AlgebraicTopology/FundamentalGroupoid/FundamentalGroup.lean`); `Topology.CWComplex` (no Hausdorff field; the lemmas take `[T2Space X]`); `Prefunctor.IsCovering`. Tau Ceti `TwoCellAttachment` (the square with `{0} × I` glued along the loop, three edges collapsed), `incl`, `map_incl_fromPath`, `exists_comp_incl_eq_iff`, `inclHomeomorphOfIsEmpty`, `surjective_map_incl`; `WedgeSum.lift` (`TauCeti/Topology/WedgeSum.lean`), `WedgeSum.circleFundamentalGroupMulEquiv` and `…_expLoop` (the loop `Circle.expLoop` on the i-th circle goes to `FreeGroup.of i`); `classifyingSpace`, `classifyingSpaceFundamentalGroupMulEquiv`; `PresentationComplex`, `attachingLoop`; `ripsComplex`; `FinitePolyhedralComplex` with `inter_face`; `SerreGraph.dist` (0 when no path), `Hom`, `Iso`, `rose`, `segment`, `toQuiver`, `Hom.toPrefunctor`; `artinRelation`; `IsLengthSpace` and `IsLengthSpace.of_exists_eVariationOn_lt` (for a `PseudoEMetricSpace`); `simplyConnectedSpace_prod_iff`; `exists_path_homotopic_skeletonLT`, `exists_homotopicRel_skeletonLT_finrank`; `riemannianEDist_sphere` (with `n ≠ 0`); `AbstractSimplicialComplex.restrict`, `.join`, `PreAbstractSimplicialComplex.link`, `PreAbstractSimplicialComplex.barycentricSubdivision`; `PolygonalComplex.Corner`.

**Cross-roadmap citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.2 | AlgebraicTopology §1.7 | added by this package (`additions/two-cell-attachments.md`) | yes: the kernel for any space and based loops, and the wedge presentation with s ↦ the loop around the s-th circle | supplier on main, Layer 1, id free |
| Scope, contracts | AlgebraicTopology §1.7 | as above | yes | — |
| §1.7 (addition) | AlgebraicTopology §1.3 | yes, on main | yes: sets through the base point whose interiors cover, pairwise intersections path connected, the free product maps onto π₁ | used for generation of π₁ of the punctured cells |
| §1.7 (addition) | AlgebraicTopology §1.4 | yes, on main | yes: the based two-open theorem with both sets and the intersection path connected | — |
| §1.7 (addition) | AlgebraicTopology §1.5 | yes, on main | yes: the wedge-of-circles free-group equivalence | — |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 2.1, 3.1 | yes, at its open head | yes: `Rescaled c X` for c > 0, a dilation of ratio c; `AngleSphere n` a metric space, S⁰ two points at π | new roadmap, directly before this one in the merge order |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes, on main | yes: `hyperboloid`, `hyperbolicDist`, a metric equal to the Riemannian distance, n ≥ 1 | n = 0 treated here |
| 3.1, 2.2 Checks | LengthSpacesAndPointedLimitsDictionary 4.1, 4.2 | yes | yes: piecewise Riemannian metrics, d_g, the ray of edges 2^(−n) | comparison |

**Duplication audit.** By object, on main, at the open heads and on the board: cube complexes, M_κ-polyhedral complexes, clique and flag complexes of graphs, right-angled Artin groups, Salvetti complexes of graphs, special cube complexes, property FW, immersions of Serre graphs. No other roadmap states any of them. GeometricTopology names special cube complexes as outside its scope, ClassifyingSpaces mentions a right-angled Artin group "from a cube complex" as a consumer's model, the Salvetti model of ReductiveGroups is that of a reflection arrangement, and CoarseGeometryOfGroupsDictionary says that this roadmap owns cube complexes. The pull requests that change AlgebraicTopology add no unit to its Layer 1.

Overlap check: read LengthSpacesAndPointedLimitsDictionary, FreeGroupsAndLimitGroups, GraphsOfSpaces, CoarseGeometryOfGroupsDictionary, TeichmullerGeometry (the scope of each); rescaling, the angle sphere and piecewise Riemannian metrics: LengthSpacesAndPointedLimitsDictionary (cited); Serre graphs, Stallings graphs and polygonal complexes: FreeGroupsAndLimitGroups and Tau Ceti (cited); cube complexes: this roadmap (CoarseGeometryOfGroupsDictionary cites it); nothing else shared.

**Completeness.** Every layer has its dependencies; every definition and statement a locator or "proved here" with its route; the organisation is the roadmap's own (9.3 needs 8.2, 7.1, 9.2, 6.3; 7.1 needs 5.2, 3.4; 5.2 needs 5.1, 4.1; 3.3 needs 3.2: the order is forced). No process words, no pull-request numbers.

Downstream use: "G is virtually compact special" (LR24, p. 2; README 9.4), 7 clauses: group → Mathlib; finite-index subgroup → `Subgroup.FiniteIndex`; fundamental group → Mathlib `FundamentalGroup` on the weak topology (2.2); nonempty connected finite cube complex → 4.1, 2.1; nonpositively curved → 7.1; hyperplane conditions → 8.1, 8.2, 9.3; LR24's form by a local isometry to a Salvetti complex → 6.3 (now through faces), 9.2, the equivalence cited to HW08, Theorem 4.2, not proved.
Downstream use: "G has property FW_n" (Mun25, Definition 1.1; README 7.4), 4 clauses: action by automorphisms → 6.3, 7.4; dimension n → 2.1; CAT(0) cube complex → 7.2; fixed point of the space → 7.4.
Downstream use: "an immersion of combinatorial 2-complexes" (Lin25, Definition 2.5; LW24, Definition 2.13; README 6.2), 3 clauses: combinatorial 2-complex → 6.2 over `TauCeti.PolygonalComplex` with cyclically reduced `facePath`; combinatorial map with degrees → 6.2; weak or strong immersion → 6.2, 6.1.
In Lean none of the three is statable at the pins (no cube complex, no map of polygonal complexes); the docstring says so for the cubical ones, and the suppliers as they are now do not change that.

Source independence: 15 passages compared with 9 sources (LR24 §§2.1.1–2.1.4, HW08 Definitions 2.1, 2.2–2.3, 3.1 and 3.2, Mun25 Definition 1.1 and §2.2, Lea13 Appendix A and Definition B.2, LW24 Definitions 2.12–2.13, Lin25 Definition 2.5, MN17 §2.1, Zho20 Appendix A, Hat02 Proposition 1.26 with its proof against the route of the new unit), none shared beyond phrases the mathematics forces (at most 8 consecutive words); largest share HW08, 28 of 127 source mentions; contents compared with HW08 (§2 background with 2.1 the 2-skeleton, 2.2 local isometries, 2.3 Artin and Coxeter groups; §3 special complexes; §4 onwards the characterisation and separability): independent, the nine layers do not map onto its sections.

Research link: The dictionary supplies the vocabulary in which Lafont–Ruffoni (2024, special cubulation of strict hyperbolization), Munro (2025, FW_n for random groups), Linton (2025) and Louder–Wilton (2024, one-relator groups) and Haglund–Wise (2008, special cube complexes) state their theorems; README Summary and consumers table, and the texts read.

## Not verifiable

- Bridson–Haefliger (Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20): not read, recorded as uncertified; the README cites it only through LR24 and Lea13, whose quotations I read, and only in remarks marked "cited, not proved here".
- Page numbers are those of the arXiv versions, of the HW08 preprint and of Hatcher's online edition, as the manifest's version notes say; the journal paginations were not compared.
- Where exactly the new unit lands relative to the paragraph on the proof spine that closes §1.6 of AlgebraicTopology is settled when the unit is applied; I checked its id, layer and form by reading the supplier on main.

## Source issues

- **Gap** in HW08 at Definition 3.1, p. 10: the source introduces direct self-osculation only for two-sided hyperplanes; it should use the oriented-wall form for every hyperplane, else the square `a b a b⁻¹` is special while its double cover is not, against Corollary 3.8; affects a stated result.
- **Misprint** in HW08 at Definition 3.1, p. 10: the source asks that the first oriented edge and the reverse of the second be not consecutive in some square; it should ask that the two edges be consecutive in no square at v; affects nothing.
- **Misprint** in Zho20 at Appendix A, p. 37: the source writes the vertex distance of I(m, k) as a sum over i from 1 to k; it should be a sum over the m coordinates; affects nothing.

## For the human reviewers

- Scope: the roadmap is a dictionary of definitions with elementary facts and proves no theorem of the papers it serves (README Summary); its sources are refereed articles and two textbooks.
- Scope: `Suggested.lean` declares nothing; every headline needs polyhedral or cube complexes, which neither library has (module docstring).
- Licence: HW08 was read as the corrected preprint on the first author's page, Hat02 as the author's online edition; page numbers are those of these versions (`sources.toml` version notes).
- Not tested: Bridson–Haefliger is paywalled and unread; four remarks cite it through LR24 and Lea13. It is not the source with the largest share.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f538bf503c9981a105e50c47ad463067543f39b4", "job": "REV-PKG-PolyhedralAndCubicalComplexesDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
