<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34871#issuecomment-7726698725 -->
Red team round 1 pass b (claude) of f538bf5

Verdict: accepted

**Source independence:** 61 locators and 9 further passages of prose (the definitions of 1.2, 2.1, 5.1, 6.2, 8.1 and 8.2, the proof route of the addition, the scope paragraph and the module docstring) compared with 12 sources, none shared beyond standard names; largest share HW08, 25 of 97 locators; contents compared with HW08 (its §2 background, §2.1 2-skeleton, §2.2 local isometries, §2.3 Artin and Coxeter groups, §3 special complexes, §4 Artin and Coxeter embeddings): independent, the roadmap's Layers 1 to 5 having no counterpart there and Layers 6 to 9 drawing on its Definitions 2.1, 2.9, 3.1 and 3.2 in another order.

**Research link:** the notions are those in which Lafont–Ruffoni (2024, strict hyperbolization is virtually compact special), Munro (2025, property FW_n of random groups), Louder–Wilton (2024) and Linton (2025, one-relator groups), Marques–Neves (2017) and Zhou (2020, min–max) state their theorems; README Summary and the sources' introductions as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Four small corrections and five format notes, none blocking. The whole
README (1512 lines), the whole `Suggested.lean` (42 lines, no declaration) and the supplier addition
`additions/two-cell-attachments.md` were read line by line; every Check was recomputed, every
cited library name was looked up at the pins, and every source locator except those into
Bridson–Haefliger (uncertified) was opened in the source text. The tables the pass requires follow
the remarks.

## C01 — The Conventions say that HW08 calls "nonpositively curved with the four hyperplane conditions" A-special, but HW08's A-special does not include nonpositive curvature

A reader who takes the Conventions entry "Special" (README line 82) at its word would identify the
roadmap's *special* with HW08's *A-special*, and the roadmap itself refutes that: 9.3 defines
A-special for simple cube complexes by the four hyperplane conditions alone, and its Check says
that `∂[0,1]³` is A-special and not special. HW08, Definition 3.2 (HW08 line 407), asks of an
A-special complex only that it be simple. The smallest change: "…no inter-osculation: the four
hyperplane conditions are what HW08 calls A-special, for a simple complex that need not be
nonpositively curved (9.3), and its own *special* omits two-sidedness". On `∂[0,1]³` the corrected
sentence gives A-special and not special, as 9.3 does.

## C02 — The refinement X(j) of 4.2 is indexed relative to the level of X, while the first source cited for it indexes it absolutely

A min–max roadmap that reads X(j) and n(i, j) in MN17 and then cites 4.2 would be off by the level
k of X. In 4.2 (README line 569) X is a subcomplex of I(m, k) and X(j) is a subcomplex of
I(m, k + j). In MN17, §2.1, X(j) is the union of the cells of I(m, j) whose support lies in a cell
of X (MN17 lines 226–227), so it is a subcomplex of I(m, j); Zho20, Appendix A, has both forms: the
absolute X(k) and, for a subcomplex Y of I(m, k), the relative Y(l) inside I(m, k + l) (Zho20, the
paragraph before the definition of n(k, l), p. 37). The mathematics of 4.2 is right for the
relative form (recomputed: n(1, 0) and n(2, 0) = n(1, 0) ∘ n(2, 1) at 4/9 and 5/9, with k = 0,
where the two conventions agree). The smallest change is one sentence in 4.2: "MN17 indexes the
refinement absolutely: for X a subcomplex of I(m, k), its X(j) with j ≥ k is our X(j − k); the
relative form is Zho20's Y(l)".

## C03 — The one statement of the package that is statable at the pins, the kernel theorem of the supplier addition, has no formal signature anywhere

`Suggested.lean` says (lines 35–37) that the theorem on attaching 2-cells "is stated in
AlgebraicTopology §1.7, not here", and the addition states it in prose only. Every carrier of its
first statement exists at the pins: `TauCeti.TwoCellAttachment`, `TauCeti.TwoCellAttachment.incl`
(TauCeti/AlgebraicTopology/FundamentalGroup/TwoCellAttachment.lean), `FundamentalGroup.map` (a
monoid homomorphism), `FundamentalGroup.fromPath` and `Subgroup.normalClosure` (Mathlib). The
supplier's `Suggested.lean` carries no signature for its Layer 1, so the addition is not obliged to
bring one, and this does not block. It would nevertheless be the natural acceptance test of the
addition: a file `additions/two-cell-attachments.lean` stating, for `γ : ι → Path x x`, that the
kernel of `FundamentalGroup.map (TauCeti.TwoCellAttachment.incl γ) x` equals
`Subgroup.normalClosure (Set.range fun i => FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk (γ i)))`,
with `sorry`. I did not elaborate such a statement (no Lean is run in this pass); the form of the
left side is taken from `TauCeti.TwoCellAttachment.surjective_map_incl` and that of the generators
from `TauCeti.TwoCellAttachment.map_incl_fromPath`. If the author prefers to leave the supplier's
Lean file untouched, the docstring sentence stays true as it is.

## C04 — The scope list calls Tau Ceti's finite polyhedral complexes "finite strict M_0-complexes" without the boundedness that the Check of 2.1 requires

Under "Compared, not consumed" (README line 1358) the complexes `TauCeti.FinitePolyhedralComplex`
are said to be finite strict M_0-complexes. The library's cells may be unbounded and may contain
lines (the module docstring of TauCeti/Geometry/Convex/PolyhedralComplex/Basic.lean says so), and an
unbounded polyhedron is not a cell of 1.2, which is the hull of a finite set. The Check of 2.1
states the comparison correctly ("all of whose cells are bounded"). Add "those with bounded cells
are" to the scope bullet. Instance: the complex `univ`, whose only cell is the whole space, is a
`FinitePolyhedralComplex` and no M_0-complex.

## N01 — Full subcomplexes in HW08 are on p. 7

In 3.4 (line 468) "HW08, Definitions 2.1 and 2.9, pp. 4 and 6": the sentence of Definition 2.9 that
defines a full subcomplex is on p. 7, after the page break (HW08 lines 253–256). Write "pp. 4 and
6–7".

## N02 — The locators closing the definition of products in 4.1 do not define products

The parenthesis "(HW08, Definition 2.1, p. 4; Mun25, §2.2, p. 7)" (line 524) follows the sentence
defining X × Y. Neither passage defines a product (HW08 uses products from Lemma 3.5, p. 11, on).
Move the parenthesis to the definition of a cube complex, or cite HW08, Lemma 3.5, for products.

## N03 — The model spaces are in the opening paragraph of LR24 §2.1, not in §2.1.1

Line 97 cites "LR24, §2.1.1, p. 12" for M_κⁿ; the spaces are introduced in the paragraph that opens
§2.1 (LR24 lines 553–558, p. 12), and §2.1.1 starts with cells. Write "§2.1, p. 12".

## N04 — The folded edge maps two-to-one away from its midpoint

In the Check of 2.1 (line 258), "the open edge maps two-to-one": the midpoint is fixed by the flip.
"Two-to-one away from its midpoint" is exact, and the violation of (a) is unchanged.

## N05 — The locators of 9.4 support only the virtual forms

"(LR24, p. 2; Lin25, Theorem 7.2, …)" (line 1252) closes the definitions of special, compact
special, virtually special and virtually compact special groups. LR24, p. 2, defines virtually
compact special (LR24 lines 89–91) and Lin25, Theorem 7.2, uses virtually special (Lin25 line 52);
neither defines a special group with a possibly infinite complex. Say that the non-virtual forms
are the roadmap's own names for the two cases the virtual forms quantify over.

## Tables of the pass

### Suggested.lean

| declaration | section and context | README statement | result |
|---|---|---|---|
| (none) | `namespace TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary`, empty | the module docstring names the four groups of headline theorems as not statable and what each lacks | agreed: no library at the pins has a polyhedral or cube complex with self-gluing (checked: `TauCeti.FinitePolyhedralComplex` is a finite set of subsets of one normed space; no `CubeComplex`, clique complex, flag predicate, right-angled Artin group or Salvetti complex in either library); no `sorry`, no `set_option`, no `lemma`, nothing to probe for padding |

Headline theorems of the README (Summary) and their statability: length structure (2.2), not
statable; subdivision, Hausdorffness and CW structure (3.2, 3.3), not statable; Salvetti complexes
(9.2, 9.3), not statable at the README's generality; cubical metrics (7.3), not statable; FW_(n+1)
implies FW_n (7.4), not statable. Each is named in the module docstring with the missing carrier.
The supporting theorem of AlgebraicTopology §1.7 is statable: C03.

### README targets, with the instances computed

| target | instances tried | values computed | result |
|---|---|---|---|
| Conventions, model spaces | e₁, e₂ in M_1¹, M_4¹; (0,1) at (1,0) ∈ ℍ¹ | π/2, π/4; [v,v] = −1, length 1 | agree |
| Conventions, commutators | loop s t s⁻¹ t⁻¹ under `FundamentalGroup.mul_def` (p * q is q then p, opened at the pin) | class t⁻¹s⁻¹ts = ⁅t⁻¹,s⁻¹⁆ = (ts)⁻¹(t s t⁻¹ s⁻¹)(ts) | agree |
| 1.1 model spaces | n = 0 for κ > 0, = 0, < 0; dilation M_1 → M_4; (cosh t, sinh t) in M_(−1)¹, M_(−4)¹ | two points at π/√κ, one point, one point; ratio √(1/4) = 1/2 sends π/2 to π/4; \|t\|, \|t\|/2 | agree |
| 1.2 convex cells | octant; e₁, −e₁; three points on an arc, 0 < θ < π/2; one point; right triangle | 3 + 3 + 1 = 7 faces, edges π/2; no hemisphere; arc with 2 vertices; 1 face; 2 isometries | agree |
| 2.1 polyhedral complexes | one-square torus; `∂[0,1]³`; folded edge; two triangles on two edges; chain Δ⁰ ⊂ Δ¹ ⊂ ⋯; empty complex | 1, 2, 1 cells, (a) holds; 6, 12, 8, strict; (b) holds and (a) fails; regular, intersection not a face; vertex in infinitely many cells; dimension 0 | agree (N04, C04) |
| 2.1 generated relations, uniqueness of h | a chain of generators restricted to supp(x); two candidates h, h′ | isometries carry faces to faces, so the composite is an isometry supp(x) → supp(x′); h′⁻¹h is the identity on the relative interior by (a) | sound |
| 2.2 string pseudometric | 1/n edges; square boundary; torus; infinite fan; ray of lengths 2^(−n) | 0; 2; √2/2 and 1/2; U open and contains no ball; d(v_m,v_n) = 2^(1−m) − 2^(1−n), distance ≥ 2^(−k) − 2^(1−n) ≥ 2^(−k−1) for n ≥ k + 2 | agree |
| 2.2 length space | `TauCeti.IsLengthSpace` opened: stated for `PseudoEMetricSpace`, infimum over joining curves, ∞ when none | strings give curves of variation at most their length; infinite distance is the empty infimum | sound |
| 3.1 simplicial iff strict | both directions, with two faces of one cell and of two cells | simplicial: canonical isometries fix vertices, so p is injective on C_λ; strict: the intersection p(G) = p(G′) carries a canonical isometry G → G′, which matches faces with equal vertex sets | sound |
| 3.1 Checks | one-vertex circle; 2-vertex circle; two-triangle torus; cyclic triangle; collapsed 2-simplex | not simplicial; two edges with one vertex set; 1 − 3 + 2 = 0; orders force v₀ < v₁ < v₂ < v₀; edges not 1-cells | agree |
| 3.2 subdivision | one-vertex circle; triangle; cyclic triangle (not a Δ-complex) for "distinct vertices ⇒ L′ simplicial" | K′ two vertices, two parallel edges, K″ a 4-cycle; 7 − 12 + 6 = 1; the argument uses only that a face of a simplex is determined by its vertex set in L, so no order is needed | agree |
| 3.3 CW structure | torus; `∂[0,1]³`; fan; 0-cells | 1, 2, 1; 8 − 12 + 6 = 2; not compact; closed ball of ℝ⁰ | agree; `Topology.CWComplex` has no Hausdorff field (opened) |
| 3.4 flag complexes | 3-cycle; 4-cycle; a, c and ab ∪ c in the 4-cycle; `TauCeti.ripsComplex` for r ≥ 0 and r < 0 | not flag; flag; full, not full (misses bc); singletons are faces since 0 ≤ 2r, no face when r < 0 (definition opened) | agree |
| 4.1 cube complexes | product with a finite Y; face boundary e ē e ē of a polygonal complex; rose on two petals | ⊔C_λ × Y → X × Y is a quotient map since Y is compact Hausdorff; a valid weak cube complex whose corner simplex is a loop of the link, as in the library's `vertexLink`; 1 vertex, 4 darts (`rev_ne` holds for loops) | sound (N02) |
| 4.2 grid complexes | I(2,1); I(1,0); I(0,j); tie for nearest vertex; n(1,0), n(2,0) | 16 − 24 + 9 = 1; 2 vertices, 1 edge; 1 cell; 2a = (2b+1)·3^(i−j) has no solution; 0, 0, 1, 1 and 4/9 ↦ 0, 5/9 ↦ 1 both ways | agree (C02) |
| 5.1 links | polygon corner; edge of the square tiling; spherical arc at e₁; hyperbolic segment and triangle; cube corner and edge | α; two points at distance ∞; T = {b ≥ 0}, T ∩ N = ℝ≥0 e₂; (0,1) with −[v,v] = 1, projections at angle θ; octant, π/2 | agree |
| 5.2 vertex links | tiling; torus; rose; `∂[0,1]³`; two squares on two edges; two squares on one edge | 4-cycle of length 2π; 4-cycle a, b, ā, b̄; 2n points; empty triangle; bigon; path of two edges | agree |
| 6.1 graph immersions | 2-cycle over the 1-rose; two equal labels at a vertex; segment | bijective on 2 darts; not injective; 1 dart against 2 | agree; `IsFolded` opened: injectivity of labels on darts from a vertex |
| 6.2 polygonal maps | two faces on one boundary; 2-gon over 1-gon; wedge of two 1-gons | weak immersion, two sides to one; germs 2 → 2, corners 1 → 1, d = 2; 4 germs → 2 | agree with LW24 2.12–2.13 and Lin25 2.5 as read |
| 6.3 cube maps | tiling over torus; 4-cycle in a square; one square | links isomorphic; image misses the corner edge; 8 automorphisms | agree |
| 7.1 nonpositive curvature | graphs; torus; `∂[0,1]³`; bigon; product of graphs | discrete; 4-cycle; empty triangle; not simplicial; complete bipartite, triangle-free | agree |
| 7.2 CAT(0) | cube; fan; loop; empty complex | simply connected; contractible; π₁ = ℤ; not simply connected (`SimplyConnectedSpace` needs a point) | agree |
| 7.3 metrics | (0,0), (1,1); `[0,1]^n`; n = 0 with two points; well-definedness of the vertex function on a face | √2, 2; n, √n; ∞ ≤ √0·∞ = 0 fails in `ℝ≥0∞`; comb(x,v′) ≤ comb(x,v) + ‖v − v′‖₁ and ‖z − v‖₁ = ‖z − v′‖₁ + ‖v′ − v‖₁ | agree |
| 7.4 property FW | ℤ on the line; trivial group; ℤ/2 on `[0,1]`; X × `[0,1]^(n−m)`; n = 0 | no fixed point; fixed; midpoint only; dimension m + (n − m), CAT(0) since the second factor is finite; one point | agree with Mun25, Definition 1.1 |
| 8.1 hyperplanes | tiling; one square; torus; cube; dim X = 0 | lines and strips; 2 hyperplanes; two circles crossing once, carrier the torus; 3; Υ empty | agree |
| 8.2 pathologies | torus a b a⁻¹ b⁻¹; Klein square a b a b⁻¹; Möbius square; `∂[0,1]³` | walls {a}, {b}, link a–b–ā–b̄, indirect at (v; a, ā); a ∥ ā one-sided, direct at (v; a, ā), b ∥ b indirect; links b–s–t̄ and b̄–s̄–t, s ∥ s̄, walls {b,t}, {b̄,t̄}, indirect at (u; b, t̄); no osculation | agree, corner by corner |
| 9.1 right-angled Artin groups | edgeless; complete; edge plus vertex; `TauCeti.ArtinGroup` relators at entries 0, 1, 2 | free; ℤⁿ; ℤ² ∗ ℤ; trivial, trivial, s t (t s)⁻¹ (definition `artinRelation` opened) | agree |
| 9.2 Salvetti complexes | one edge; n vertices; triangle; empty graph; ℝP²; loop a on a ∨ b; no loops; {x, y} | torus, link s⁺ t⁺ s⁻ t⁻; rose; 3-torus, octahedron; point; kernel 2ℤ; b a b⁻¹ in the normal closure and not in ⟨a⟩; `inclHomeomorphOfIsEmpty`; both groups trivial | agree |
| 9.3 special complexes | S_Γ; Klein square and its double cover; Möbius square; `∂[0,1]³`; 2-skeleton of the 3-torus; graphs | special, indirect at (v; s⁺, s⁻); cover: walls {a₀, ā₁}, {a₁, ā₀}, {b₀, b₁}, {b̄₀, b̄₁}, link a₀–b₀–ā₁–b̄₀, direct at (v₀; a₀, ā₁); HW-special, one-sided core; A-special, not nonpositively curved; K_{2,2,2} not flag; special | agree (C01) |
| 9.4 special groups | ℤⁿ, Fₙ; finite groups; Klein bottle group; empty complex | compact special; trivial subgroup; ⟨a, b²⟩ ≅ ℤ² of index 2; excluded by "nonempty" | agree (N05) |
| AlgebraicTopology §1.7 (addition) | commutator loop on a ∨ b; point ⊔ circle; route for X not path connected | w = b⁻¹a⁻¹ba, a w a⁻¹ = a b⁻¹ a⁻¹ b ∉ {w, w⁻¹}, the length-4 elements of ⟨w⟩; both groups trivial; the path component of x in Y carries the cover used by §1.4, and X is closed in Y (`isClosedEmbedding_incl`), so the route applies to it | agree |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes, at its open head | yes: `Rescaled c X` with the metric c·d, the identification a dilation of ratio c | earlier in the merge order |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 3.1 | yes, at its open head | yes: `AngleSphere n` a metric space for every n, S⁰ two points at distance π | used with n + 1 |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes, on main | yes: `hyperboloid`, `hyperbolicDist`, "d is a metric on ℍⁿ", the Riemannian comparison, n ≥ 1 by its Conventions | time coordinate 0, as here |
| 3.1 | LengthSpacesAndPointedLimitsDictionary 4.1 and 4.2 | yes, at its open head | yes: flat piecewise Riemannian metrics by edge lengths, d_g an extended pseudometric and length space | its Checks have the 1/n edges and the 2^(−n) ray, as 2.2 says |
| 9.2 | AlgebraicTopology §1.7 | added by this package at the end of Layer 1; the supplier on main ends that layer at 1.6 and cites no "§1.7" | yes: the kernel statement for any X and the presentation for a wedge of circles | the id 1.7 is free on main |
| AlgebraicTopology §1.7 (addition) | AlgebraicTopology §1.3, §1.4, §1.5 | yes, on main | yes: surjectivity from the free product for covers with path-connected pairwise intersections; the two-open theorem with path-connected pieces; the free group of a wedge of circles | same roadmap |

The roadmaps named only for comparison were opened too: CATZeroSpaces (no polyhedral complex, no
link condition, CAT(κ) for κ ≠ 0 excluded), GeometricTopology 7.4, ClassifyingSpaces Layer 2,
ConeComplexesAndSubdivisions 9.1, CombinatorialHeegaardFloer 4.1, ReductiveGroups Layer 11, and
CoarseGeometryOfGroupsDictionary at its open head, which names this roadmap as the owner of cube
complexes. Each section exists and says what the README attributes to it.

### Ownership and duplication

Searched by object in the roadmaps on main, the open roadmap heads and both pinned libraries: cube
complex, polyhedral complex, flag and clique complex, right-angled Artin group, Salvetti complex,
property FW, immersions of Serre graphs, and the 2-cell attachment theorem (Hatcher's Proposition
1.26). No second owner. FreeGroupsAndLimitGroups 6.0c cites Proposition 1.26 for a purely
combinatorial presented-group statement and says it needs no topological comparison, so it does
not state §1.7. Tau Ceti proves surjectivity and the vanishing of the loops for
`TauCeti.TwoCellAttachment` and the presentation only for `TauCeti.PresentationComplex`, whose
`attachingLoop` is chosen by `Quotient.out` (opened); the kernel statement is new.

### Dependency check

```
depcheck: 29 roadmaps, 119 edges, 0 problem(s)
```

No UPWARD or CYCLE line. In the merge order the roadmap stands directly after
LengthSpacesAndPointedLimitsDictionary, its last supplier.

## Verified sound

- Declarations read: 0 (the file declares nothing); module docstring read against the README.
- Targets read: 25 sections (1.1 to 9.4) and the added AlgebraicTopology §1.7, with the Conventions,
  the scope lists and the supplier contracts.
- Checks tested: 112 in the README and 2 in the addition, recomputed; none false, none vacuous in
  the sense that the wrong object passes (the negative controls, such as the folded edge, the
  bigon, the Klein-bottle square and the subgroup generated by a class, each fail the property they
  are meant to fail).
- Locators verified in the source texts: 61 (Hat02 6, LR24 6, HW08 13, Mun25 6, Lea13 10, Cha07 5,
  LW24 7, Lin25 4, JZL25 1, OS24 1, MN17 1, Zho20 1), with the printed page read from the running
  head. Three are slightly off (N01, N02, N03); none supports less than the claim made.
- Library names: about 80 of the 111 distinct names in code font opened at the pins, among them
  every Tau Ceti name and every Mathlib name on which a statement relies; all exist under the
  namespace written, with the properties the supplier contracts note (reversed multiplication,
  junk value 0 of `TauCeti.SerreGraph.dist`, `rev_ne` for loops, singletons in
  `AbstractSimplicialComplex`, positive dimension in `TauCeti.riemannianEDist_sphere`).
- Sibling citations checked: 6 supplier citations (table) and 7 comparisons.
- The addition: placed at the end of Layer 1 of AlgebraicTopology under the next free id, in the
  form of the layer's units (a `###` heading, a `*Needs:*` line first), with no record line, no
  gap, and Hatcher cited by locators the README gives (Proposition 1.26 (a), p. 50; Corollary 1.28,
  p. 52; both read). Its second route for the wedge (through `TauCeti.classifyingSpace`) is sound:
  the composite from the presented group to itself is the identity on generators.
- Policy: no pull-request number, process word, `lemma`, `set_option` or machine path in the README,
  the Lean file or the addition; every target has a locator or is derived from cited sections.

## Not verifiable

- Bridson–Haefliger (Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20): the text is
  not held. Each number agrees with how LR24 (§2.1.2, §2.1.4) and Lea13 (Appendix A, Remark C.10)
  cite it, and the README uses them only for statements it does not prove.
- Page numbers of the published versions of the works cited from arXiv: the README gives the arXiv
  versions, which are what was read.
- Elaboration: no Lean was run; there is no declaration to elaborate.

## Questions for the author

- For a finite graph the space of S_Γ is the subspace of the torus `V → Circle` of the points whose
  set of coordinates different from 1 is a clique, and the right-angled Artin group is a
  `PresentedGroup`; so π₁(S_Γ) ≅ A_Γ is statable at the pins for finite Γ. Was this left out
  because a statement for finite graphs only would be a stand-in for the README's "finite or not"?
  I did not check that the subspace topology is the weak one beyond the finite case, where both
  are compact Hausdorff.

## Source issues

- **Gap** in HW08 at Definitions 3.1–3.2, pp. 9–10: the source defines direct self-osculation only for a two-sided hyperplane, yet its "special" complexes may have one-sided hyperplanes; it should define it by parallel oriented edges for every hyperplane, as its Lemma 3.7 uses it; affects a stated result.
- **Misprint** in Zho20 at Appendix A, p. 37: the source sums the coordinate differences in the distance on the vertices of I(m, k) up to the index k; it should sum up to m, the dimension of the cube; affects nothing.
- **Misprint** in Zho20 at Appendix A, p. 37: the source defines the map n(k, l) and then writes its value with the letters i, j; it should use k, l; affects nothing.

Source independence: 61 locators and 9 further passages of prose (the definitions of 1.2, 2.1, 5.1, 6.2, 8.1 and 8.2, the proof route of the addition, the scope paragraph and the module docstring) compared with 12 sources, none shared beyond standard names; largest share HW08, 25 of 97 locators; contents compared with HW08 (its §2 background, §2.1 2-skeleton, §2.2 local isometries, §2.3 Artin and Coxeter groups, §3 special complexes, §4 Artin and Coxeter embeddings): independent, the roadmap's Layers 1 to 5 having no counterpart there and Layers 6 to 9 drawing on its Definitions 2.1, 2.9, 3.1 and 3.2 in another order.

Research link: the notions are those in which Lafont–Ruffoni (2024, strict hyperbolization is virtually compact special), Munro (2025, property FW_n of random groups), Louder–Wilton (2024) and Linton (2025, one-relator groups), Marques–Neves (2017) and Zhou (2020, min–max) state their theorems; README Summary and the sources' introductions as read.

## For the human reviewers

- **Scope.** The roadmap is a dictionary: it proves no theorem of the twelve refereed papers it serves, and its five headline statements are standard background (README Summary); whether a definitional roadmap is wanted is yours to decide.
- **Licence.** HW08 is read from the first author's page in a corrected preprint whose numbering the README uses (README References); the published GAFA numbering was not compared.
- **Licence.** Hat02 is read in the author's online edition (README References); its redistribution terms were not examined.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f538bf503c9981a105e50c47ad463067543f39b4", "job": "RT-PolyhedralAndCubicalComplexesDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
