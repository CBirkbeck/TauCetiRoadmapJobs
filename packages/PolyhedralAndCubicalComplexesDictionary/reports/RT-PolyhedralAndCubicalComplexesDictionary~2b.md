<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34871#issuecomment-7727580528 -->
Red team round 2 pass b (claude) of f0c559a

Verdict: accepted

**Source independence:** 19 passages compared with 10 sources (HW08, Lea13, Mun25, LW24, Lin25, MN17, Zho20, LR24, Hat02, Cha07), none shared beyond what the mathematics forces (longest run 7 words, the clause "on an n-dimensional CAT(0) cube complex" with its neighbours, Mun25 Definition 1.1); largest share HW08, 22 of 91 locators in Layers 1–9; contents compared with HW08 (§§2–4 of its table of contents): independent. Bridson–Haefliger was not read (cited through LR24, Lea13 and HW08 only).

**Research link:** The dictionary fixes the vocabulary in which Lafont–Ruffoni (2024), Linton (2025), Louder–Wilton (2024), Jaikin-Zapirain–Linton (2025), Munro (2025), Marques–Neves (2017), Zhou (2020) and Okun–Schreve (2024) state their theorems, and proves none of them; rests on the README summary and consumer table, and on the definitions read in those sources.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; no small correction and one format note, not blocking. The whole README (1530 lines),
the whole `Suggested.lean` (42 lines, no declaration) and the supplier addition
`additions/two-cell-attachments.md` (64 lines) were read line by line. Every repair of round 1 is
in place and none introduced an error. The second full pass, with the values computed below, found
no false statement, no unowned input and no supplier citation that fails to state what is used.

Source independence: 19 passages compared with 10 sources (HW08, Lea13, Mun25, LW24, Lin25, MN17, Zho20, LR24, Hat02, Cha07), none shared beyond what the mathematics forces (longest run 7 words, the clause "on an n-dimensional CAT(0) cube complex" with its neighbours, Mun25 Definition 1.1); largest share HW08, 22 of 91 locators in Layers 1–9; contents compared with HW08 (§§2–4 of its table of contents): independent. Bridson–Haefliger was not read (cited through LR24, Lea13 and HW08 only).

Research link: The dictionary fixes the vocabulary in which Lafont–Ruffoni (2024), Linton (2025), Louder–Wilton (2024), Jaikin-Zapirain–Linton (2025), Munro (2025), Marques–Neves (2017), Zhou (2020) and Okun–Schreve (2024) state their theorems, and proves none of them; rests on the README summary and consumer table, and on the definitions read in those sources.

## Round 1: each earlier remark at this head

Neither pass of round 1 had a finding; the remarks were small corrections and format notes.

| round-1 remark | status | witness at this head |
|---|---|---|
| a/C01, b/N05: LR24's definition of special is for cubical complexes | repaired | 9.3 (line 1227) now reads "LR24, p. 2, takes this as its definition, for cubical complexes"; 9.4 (lines 1264–1269) says LR24 "defines virtual compact specialness through compact special cubical complexes, the strict cube complexes of 4.1" and that the comparison "passes through cubical subdivision, which this roadmap does not treat". LR24 line 88–91 says exactly this. |
| a/C02: the compression theorem gives a loop in the 1-skeleton, not an edge loop | repaired | 3.3 (line 450): "every loop at x is homotopic to a loop in the 1-skeleton". `TauCeti.exists_path_homotopic_skeletonLT` (in `TauCeti/Topology/CWComplex/Classical/Skeleton/Compression.lean`) has `0 < n` and returns a path in `skeletonLT C (n + 1)`; n = 1 is the use. |
| a/N01: two Checks looked ahead to 9.2 | repaired (applied differently, soundly) | 7.2 Check (lines 924–928) now derives "not simply connected" from the 4.1 product homeomorphism (Y finite) and `TauCeti.simplyConnectedSpace_prod_iff`, whose statement at the pin is the iff used; 4.1 Check says "(9.2, below)" and the Layer 4 Dependencies (lines 612–614) say the Check alone looks ahead. No cycle: 9.2 needs 4.1, 4.1 does not need 9.2. |
| a/N02: `Dilation` missing from the Needs of 1.1 (and three siblings) | repaired | 1.1 Needs (line 110) lists `Dilation`; 6.2 lists `TauCeti.SerreGraph.Hom` (line 782); 5.2 lists 2.1 (line 684); 9.4 lists 4.1 (line 1270). |
| a/N03: wording on Bridson–Haefliger in the references | repaired | line 1529: "cited only for statements that remain remarks, through LR24, Lea13 and HW08". |
| a/N04, b/C03: no Lean declaration for the addition | settled (disputed, reason holds) | The supplier's `Suggested.lean` has section comments for Layers 4–8 only and no declaration of its Layer 1 (§§1.1–1.6), so the rule "add the declaration when the supplier's sections carry signatures" does not apply. Not re-raised. |
| b/C01: A-special in HW08 does not include nonpositive curvature | repaired | Conventions (lines 81–84): "HW08 calls the four hyperplane conditions A-special, for a simple complex that need not be nonpositively curved (9.3)". HW08 Definition 3.2 (HW08 line 408) asks "any simple cube complex". |
| b/C02: indexing of X(j) against MN17 and Zho20 | repaired (applied differently, correctly) | 4.2 (lines 575–578). MN17 line 183 takes X in I^m and line 390 writes Y(l) ⊂ I(m, k + l) for Y ⊂ I(m, k); Zho20 lines 1670 and 1674 do the same. The sentence says this. |
| b/C04: Tau Ceti's finite polyhedral complexes may have unbounded cells | repaired | Scope (lines 1375–1377). The structure's docstring at the pin says "allowing unbounded cells and lineality". |
| b/N01–N04: four locators and one wording | repaired | 3.4 "pp. 4 and 6–7" (HW08 line 255 is on its p. 7); 4.1 locator moved to the definition and Lemma 3.5 cited for products (HW08 line 459); 1.1 "LR24, §2.1, p. 12" (LR24 lines 552–558 precede the heading 2.1.1); 2.1 "two-to-one away from its midpoint" (t ↦ 1 − t fixes 1/2). |
| questions of round 1 | answered | the route of the addition for non-path-connected X is now written out (last sentences of its first paragraph) and is correct: both groups at x are those of the path components of x, and the open cover is traced on that component. |

No repair introduced a new error: each changed sentence was recomputed (rows marked † in the table of the pass).

## N01 — In 9.2 the square of an edge is written "{s, t}, s < t" although 9.2 chooses no order on the vertices

In the bullet on the fundamental group of 9.2 (line 1157) the squares are indexed by edges
"{s, t}, s < t". A linear order on V appears only in one bullet of 9.1; a reader of 9.2 alone does
not know which of the two vertices is horizontal. Nothing depends on it (the two readings give
conjugate-inverse classes with the same normal closure), so a clause such as "for a chosen linear
order on V, as in 9.1" would do.

## Supplier citations of the roadmap

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes, at its open head | yes | `Rescaled c X` with metric c·d, the identification a dilation of ratio c |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 3.1 | yes | yes | `AngleSphere n`, unit sphere of ℝⁿ with the angle metric, a metric space for every n, S⁰ two points at distance π |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes, on main | yes | `hyperboloid`, `hyperbolicDist`, "in particular d is a metric on ℍⁿ", comparison with the Riemannian distance |
| 3.1 | LengthSpacesAndPointedLimitsDictionary 4.1, 4.2 | yes | yes | flat piecewise Riemannian metrics by edge lengths; length pseudometric d_g, a length space, finite exactly along edge paths |
| 2.2 (Checks) | LengthSpacesAndPointedLimitsDictionary 4.2 | yes | yes | its Checks have the two-edge version of the 1/n example and the same ray of lengths 2^(−n) |
| 9.2 | AlgebraicTopology §1.7 | the addition of this package | yes | kernel = normal closure, any X; presentation for a wedge of circles; 1.7 is the next free id of its Layer 1 (last unit 1.6; no "§1.7" in the supplier) |
| addition §1.7 | AlgebraicTopology §1.3, §1.4, §1.5 | yes, on main | yes | §1.3 based presentation of a cover with path-connected pairwise and triple intersections; §1.4 two-open theorem with `TauCeti.ker_vanKampenLift`; §1.5 wedge-of-circles free-group equivalence |
| scope (compared) | ConeComplexesAndSubdivisions 9.1; CombinatorialHeegaardFloer 4.1; ReductiveGroups Layer 11; GeometricTopology 7.4; ClassifyingSpaces Layer 2; CATZeroSpaces; CoarseGeometryOfGroupsDictionary | yes (main; the last at its open head) | yes, as comparisons | lattice polytopal complexes; sublevel cube complex S_n; Salvetti model of a reflection arrangement; Agol's theorems; CW K(G, 1); "Not treated here: CAT(κ) for κ ≠ 0"; Layers 2–3 on geometric actions and hyperbolicity. None is a Needs edge. |

Dependency check (command of the brief):

```
depcheck: 29 roadmaps, 119 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. CoarseGeometryOfGroupsDictionary, later in the merge order, is
named only as the place of topics not treated here; it supplies nothing.

## Suggested.lean

| declaration | context | result |
|---|---|---|
| none | `module`, two Mathlib imports, one docstring, an empty namespace | nothing to elaborate, so there is no `#check @name` comparison to make |

Headline theorems of the README (summary, lines 15–30): the length structure of the string
pseudometric (2.2); subdivision, Hausdorffness and CW structure (3.2, 3.3); the Salvetti complex
is nonpositively curved, special, with fundamental group A_Γ (9.2, 9.3); the cubical metric
comparison (7.3); FW_(n+1) ⇒ FW_n (7.4). Each has an M_κ-polyhedral complex or a cube complex in
its statement. At the pins neither library has such a carrier: `TauCeti.FinitePolyhedralComplex` is
a finite set of polyhedra in one normed space (no self-gluing), `TauCeti.PolygonalComplex` is
combinatorial and 2-dimensional, and the construction with its quotient and canonical isometries is
Layers 2 and 4. The docstring names each headline and what it lacks. No statable headline is
absent, nothing is padding, no stand-in is used. The one statement of the package that is statable
at the pins, the kernel of π₁ under a two-cell attachment, belongs to AlgebraicTopology and is
stated there as §1.7.

## The adversarial pass (values computed)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, commutators | loop s t s⁻¹ t⁻¹; `FundamentalGroup.mul_def` (p * q = q then p) | class t⁻¹s⁻¹ts; ⁅t⁻¹, s⁻¹⁆ = t⁻¹s⁻¹ts; (ts)⁻¹·(t s t⁻¹ s⁻¹)·(ts) = t⁻¹s⁻¹ts | all three agree | none |
| 1.1 model spaces | n = 0, κ > 0, = 0, < 0; κ, κ′ = 1, 4 | two points at π/√κ; one point; one point; ratio of identity √(κ/κ′) = 1/2 and d(e₁, e₂) = π/2, π/4 | agree with Checks | none |
| 1.2 cells | octant; e₁, −e₁; three collinear points on a great arc; one point | 3 + 3 + 1 = 7 faces; d(c, e₁) + d(c, −e₁) = π so no ball of radius π/2; arc with 2 vertices; one face | agree | none |
| 2.1 (a), (b), generated relations | one-square torus; folded edge; cyclic triangle; two triangles on two edges | (a) holds (no open edge self-glued); flip pairs t with 1 − t; generators e₀₁ → e₁₂ → e₂₀ form a tree, trivial isotropy, so (a) holds; regular, intersection two edges, not a face | agree | none |
| 2.1 uniqueness of canonical isometry | g = h′⁻¹h on F | p∘g = p, (a) gives g = id on the relative interior, hence on F | holds | none |
| 2.2 Checks | torus; edges 1/n; fan; ray 2^(−n) | √2/2 and 1/2 (nearest lattice point in ℝ²); inf 1/n = 0; U misses the ball of radius r once 1/(i+1) < r; Σ_{k=m}^{n−1} 2^(−k) = 2^(1−m) − 2^(1−n), distance ≥ 2^(−k−1) | agree | none |
| 3.1 simplicial ⇔ strict | one-vertex circle; two edges on two vertices; common-vertex argument with the canonical isometry G → G′ | not injective on vertices; same vertex set, two cells; h(F) = F′ because p is injective on the vertices of G′ | iff holds both ways | none |
| 3.1 cyclic triangle | orders under the two gluings | v₀<v₁ ⇔ v₁<v₂ ⇔ v₂<v₀ | no Δ-structure | none |
| 3.2 L′ simplicial when simplices of L have distinct vertices | one-vertex circle K, K′, K″; chain argument | K′: 2 vertices, 2 edges, same ends; K″: 4-cycle; distinct vertices ⇒ p injective on each simplex ⇒ a chain of cells of L determines the chain of faces | holds | none |
| 3.2 count | one triangle | 7, 12, 6; χ = 1 | agrees | none |
| 3.3 † fundamental groups | n = 1 and the square (finrank 2 ≤ 2) in the two compression theorems | path into `skeletonLT C 2`; homotopy rel the boundary into `skeletonLT C 3` | iso on π₁ of the 2-skeleton | none |
| 3.4 flag, Rips | boundary of 2-simplex; 4-cycle; `TauCeti.ripsComplex x r` for r ≥ 0 and r < 0 | triangle missing; no 3-clique; faces = nonempty σ with all d ≤ 2r, and for r < 0 even d(x a, x a) = 0 ≤ 2r fails | agree; Mathlib's `AbstractSimplicialComplex` has `singleton_mem`, so "clique complex of its 1-skeleton graph" is on all of V | none |
| 4.1 products | Y finite; Y not locally finite | p_X × id on ⊔C_λ × Y is a quotient map as Y is compact Hausdorff, id × p_Y as ⊔C_λ is locally compact; only continuity claimed otherwise | as stated | none |
| 4.1 low dimensions | 4-sided faces of a `TauCeti.PolygonalComplex` with words a b a⁻¹ b⁻¹ and e ē f f̄ | generators side → edge form stars, no nontrivial self-isometry, so (a) holds for every 4-sided face; 8 rootings per square | correspondence holds | none |
| 4.2 † counts, nearest vertex, indexing | I(2, 1); ties; n(2, 0) at 4/9, 5/9; k = 0 against MN17 | 16, 24, 9, χ = 1; 2a = (2b + 1)3^(i−j) parity; 4/9 ↦ 1/3 ↦ 0 and ↦ 0; 5/9 ↦ 2/3 ↦ 1 and ↦ 1; X(j) ⊂ I(m, j) | agree | none |
| 5.1 links | polygon corner; edge of the tiling; arc π/4; hyperbolic segment and triangle | arc α; two points at distance ∞; cone ∩ ℝe₂ = 0 but T ∋ e₂; [(0,1),(0,1)] = −1, link one point; arc θ | agree | none |
| 5.2 vertex links | torus; ∂[0,1]³; two squares on two consecutive edges; two squares on one edge indexed by squares | 4-cycle a, b, ā, b̄; empty triangle; bigon; path of two edges | agree | none |
| 6.1, 6.2 | 2-cycle over the one-petal rose; face of length 2 over face of length 1; wedge of two one-face loops; two faces on one boundary | covering of degree 2; one side per edge, germs 2 → 2, corners 1 → 1, d = 2; four germs onto two; two sides along each edge onto one | the four notions are separated as the Checks say | none |
| 6.2 branched immersion ⇒ branched map | two sides of one face over one side | one direction per face forces the same traversal, so equal corners give equal sides | holds | none |
| 6.3 local isometry | boundary of a square in the square; tiling over torus | germs span an edge in the target link, none in the source: not full; links isomorphic | agree with HW08 Definition 2.9 (HW08 line 249–255) | none |
| 7.1 | two squares on two edges; product of graphs | bigon, not simplicial; join of two discrete sets, no triangle | agree | none |
| 7.2 † | [0,1]⁰; fan; one-edge loop; torus as loop × loop | empty link; contractible; π₁ = ℤ; product of two circles, iff gives not simply connected | agree | none |
| 7.3 | n = 0 with two points; k-cube; vertex function z ↦ min_v (comb(x, v) + ℓ¹(z, v)) | ∞ ≤ √0·∞ = 0 false; ‖v‖₂ ≤ ‖v‖₁ ≤ √k‖v‖₂; projection to a face does not raise the minimand, value comb(x, w) at a vertex w | bound needs n ≥ 1 as stated; d₁ = combinatorial distance on vertices | none |
| 7.4 | X of dimension m < n; ℤ on the line; trivial group; ℤ/2 on [0,1] | X × [0,1]^(n−m) of dimension n, CAT(0) by 7.2 (finite factor); no fixed point; a point; midpoint fixed, no vertex | FW_(n+1) ⇒ FW_n holds, within one universe | none |
| 8.1, 8.2 | torus; Klein-bottle square a b a b⁻¹; Möbius band; ∂[0,1]³ | walls {a}, {b}, indirect self-osculation at (v; a, ā); corners give link a–b–ā–b̄, a ∥ ā (one-sided, direct), b ∥ b (indirect only); u = (0,0) ~ (1,1), links b–s–t̄ and b̄–s̄–t, s ∥ s̄, walls {b, t}, {b̄, t̄}, indirect at (u; b, t̄); any two germs span a corner | every Check recomputed, agree | none |
| 9.1 | `TauCeti.artinRelation` for entries 2, 0, 1 (braid word of length m) | s t (t s)⁻¹ = ⁅s, t⁆; 1; s s⁻¹ = 1 | same normal closure as the relators of A_Γ | none |
| 9.2 | one edge; three vertices complete; empty graph; link flagness for infinite Γ | torus, class t⁻¹s⁻¹ts; octahedron boundary; a point; pairwise joined s^± have distinct pairwise adjacent underlying vertices, a finite clique | nonpositively curved; π₁ ≅ A_Γ through §1.7 and 3.3 | none |
| 9.3 | S_Γ; two-sheeted cover of the Klein-bottle square; 3-torus 2-skeleton; graphs | every hyperplane indirectly self-osculates, none directly; squares a₀b₁a₁b₀⁻¹ and a₁b₀a₀b₁⁻¹ give walls {a₀, ā₁}, {a₁, ā₀}, {b₀, b₁}, link at v₀ a₀–b₀–ā₁–b̄₀, direct self-osculation at (v₀; a₀, ā₁); K₂,₂,₂ with empty triangle; loop gives only indirect self-osculation | agree; the oriented-wall convention is the one consistent with HW08 Corollary 3.8 | none |
| 9.3, 9.4 † LR24 | LR24 line 88–91 | "cubical complex is special", "compact special cubical complex" | as now worded | none |
| 9.4 | Klein bottle group | bab⁻¹ = a⁻¹, b² commutes with a, ⟨a, b²⟩ ≅ ℤ² of index 2 | virtually compact special | none |
| addition §1.7, statement | torus word; RP²; no loops; X = point ⊔ circle; X = {x, y} | w = b⁻¹a⁻¹ba cyclically reduced, |wⁿ| = 4|n|, a w a⁻¹ = a b⁻¹ a⁻¹ b ∉ {w, w⁻¹}; kernel 2ℤ; trivial; both groups trivial; both trivial | kernel is the normal closure, not the generated subgroup; path-connectedness not needed | none |
| addition §1.7, route | the cell of `TauCeti.TwoCellAttachment` (square with `{0} × I` on γ, three sides collapsed); `incl` a closed embedding; `radialPush` | the complement of X is the disjoint union of open cells, so strips to x are needed, as the route says; the punctured space retracts onto X | route sound; every named declaration exists at the pin | none |

## Verified sound

- Read: README 1530 lines, `Suggested.lean` 42 lines (0 declarations), the addition 64 lines,
  `additions.json` (one record: AlgebraicTopology, Layer 1, id 1.7).
- Targets read: 25 sections (1.1–9.4) with all their API bullets and 112 Checks, and the 2 Checks of the addition; every Check was
  recomputed, the ones with content are in the table above.
- Library names: 49 pinned declarations opened or located at the pins, among them
  `FundamentalGroup.mul_def`, `TauCeti.IsLengthSpace` (on `PseudoEMetricSpace`, so (K, d_K) with
  infinite distances is admissible), `TauCeti.SerreGraph` (`rev_ne`), `TauCeti.SerreGraph.dist`
  (0 when unjoined), `TauCeti.StallingsGraph.IsFolded`, `TauCeti.ripsComplex`,
  `TauCeti.ArtinGroup`, `TauCeti.PolygonalComplex` and its `vertexLink`,
  `TauCeti.FinitePolyhedralComplex`, `TauCeti.TwoCellAttachment` with `incl`,
  `map_incl_fromPath`, `surjective_map_incl`, `exists_comp_incl_eq_iff`,
  `inclHomeomorphOfIsEmpty`, `TauCeti.WedgeSum.circleFundamentalGroupMulEquiv_expLoop`,
  `TauCeti.riemannianEDist_sphere` (`n ≠ 0`), `TauCeti.simplyConnectedSpace_prod_iff`,
  `AddCircle.fundamentalGroupMulEquiv`, Mathlib's `AbstractSimplicialComplex` (`singleton_mem`),
  `Topology.CWComplex` (no Hausdorff field), `Prefunctor.IsCovering`,
  `Topology.IsQuotientMap.continuous_lift_prod_left`. Each says what the README says it says.
- Tau Ceti does not prove the kernel statement of the addition: the two-cell attachment file has
  surjectivity and the vanishing of the classes, no kernel; no roadmap on main or open states it.
- Locators verified against the texts: 40 (HW08 Definitions 2.9, 3.1, 3.2, Example 3.3, Remark 3.4,
  Lemma 3.5, Corollary 3.8, Theorem 4.2, Remark 2.10; Lea13 Appendix A, Theorems A.6, B.8, B.11,
  C.4, C.9, Proposition C.6, Corollary C.11, Definition B.2, Appendix C; Mun25 Definition 1.1 and
  p. 2; LW24 Definitions 2.3, 2.12, 2.13, Remark 2.14; Lin25 Definitions 2.4, 2.5, Theorem 7.2;
  MN17 §2.1, §2.12; Zho20 Appendix A; LR24 p. 2, §2.1, §2.1.1; Hat02 Proposition 1.26, Corollary
  1.28, Exercise 23, p. 104; Cha07 §2.6, Theorem 2.6).
- Sibling citations checked: 14 (table above). Ownership: no roadmap on main or open states cube
  complexes, M_κ-polyhedral complexes, flag complexes, right-angled Artin groups, Salvetti
  complexes of graphs or property FW as its own; LengthSpacesAndPointedLimitsDictionary and
  CoarseGeometryOfGroupsDictionary both name this roadmap as their owner.
- Policy: no machine path, no pull-request number, no `lemma`, no `set_option`, no gap wording in
  the README, the Lean file or the addition; the pull request changes only the package folder.
- Arrangement: Layers 4–9 against HW08 §§2, 2.1, 2.2, 2.3, 3, 4: HW08 has no counterpart of
  Layers 1–3, 4.2, 5.1, 6.1, 6.2, 7.3, 7.4; local isometries (6.3) precede nonpositive curvature
  (7.1) here because 7.1 needs 6.3, and hyperplanes (Layer 8) precede Salvetti complexes (9.2, 9.3)
  because 9.3 needs 8.2; no run of sections maps one to one.

## Not verifiable

- Bridson–Haefliger (Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20): the text is
  not held; every use is a remark attributed through LR24, Lea13 or HW08, and those attributions
  were read there.
- OS24 p. 12, JZL25 §2.4, Cha07 §2.1 and §2.4: located by earlier passes; not reopened this round.
- Elaboration of `Suggested.lean` and of the kernel statement of the addition: no Lean was run in
  this pass; the file declares nothing.
- The homeomorphism of the 2-skeleton of S_Γ with `TauCeti.TwoCellAttachment` for an infinite graph
  (9.2) was checked only as far as both sides being quotients of the same disjoint union.

## Source issues

- **Gap** in HW08 at Definitions 3.1–3.2, pp. 9–10: the source defines direct self-osculation only for two-sided hyperplanes, yet its "special" drops two-sidedness; it should use the oriented-wall form for every hyperplane, as Corollary 3.8 requires (Klein-bottle square and its double cover); affects a stated result.
- **Misprint** in HW08 at Definition 3.1, p. 10: the source says two edges at a vertex osculate when they are not consecutive in some square; it should be in no square containing the vertex; affects nothing.
- **Gap** in LR24 at §2.1, p. 12: the source calls the model space the simply connected manifold of constant curvature and identifies it with the round sphere, which fails in dimension 1; it should say the round sphere in every dimension; affects nothing.

## For the human reviewers

- Scope: the roadmap is a dictionary; its README (lines 8–10) says it proves no theorem of the cited papers, and its five headline statements are elementary facts about the definitions.
- Scope: `Suggested.lean` declares nothing; its docstring says no headline is statable at the pins for lack of polyhedral and cube complexes.
- Licence: HW08 is cited by the numbering of the authors' corrected preprint (README line 1511), not of the GAFA version; the two numberings were not compared.
- Not tested: Bridson–Haefliger is recorded as uncertified and was not read; it is cited only through LR24, Lea13 and HW08.
- Supplier addition: the package adds §1.7 to AlgebraicTopology on main without a Lean declaration; the supplier's Layer 1 has none either.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f0c559a5fc85f99d6aae702dc787231ecb9339f2", "job": "RT-PolyhedralAndCubicalComplexesDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
