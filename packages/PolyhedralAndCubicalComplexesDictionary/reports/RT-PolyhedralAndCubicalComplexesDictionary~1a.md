<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34871#issuecomment-7726638705 -->
Red team round 1 pass a (claude) of f538bf5

Verdict: accepted

**Source independence:** 26 passages compared with 11 sources, none shared beyond phrases the mathematics forces (longest run 8 words, the clause on actions on an n-dimensional CAT(0) cube complex, Mun25 line 62–63); largest share HW08, 25 of 97 locators; contents compared with HW08 (and with LR24 §2.1): independent, Layers 6–9 do not follow HW08 §§2–4 and the order cells, complexes, links is forced by the Needs lines of 2.1 and 5.1; Bridson–Haefliger could not be read.

**Research link:** The dictionary fixes the vocabulary in which Lafont–Ruffoni (2024), Linton (2025), Louder–Wilton (2024), Jaikin-Zapirain–Linton (2025), Munro (2025), Marques–Neves (2017), Zhou (2020) and Okun–Schreve (2024) state theorems; it proves none of them. Rests on the README summary and consumer table, and on the definitions read in those sources.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; two small corrections, four format notes and one question, none blocking. The whole
README (1512 lines), the whole `Suggested.lean` (42 lines) and the supplier addition
`additions/two-cell-attachments.md` (63 lines) were read line by line. No statement, Check, proof
sketch or remark was found false on the instances computed below; every supplier citation resolves
to a section that states what is used; every library name resolves at the pins and says what the
README says it says; the locators opened agree with the sources.

## Findings

None.

## C01 — The definition of special attributed to LR24 is stated there for cubical (strict) complexes, and 9.3 and 9.4 cite it for cube complexes without saying so

In 9.3 (line 1215) the characterisation by local isometries to a Salvetti complex is called "LR24's
definition, p. 2", and 9.4 (lines 1251–1252) cites the same page for special and virtually compact
special groups. LR24 at that place (LR24 line 88–91) defines a *cubical* complex to be special, and a
group to be virtually compact special through a compact special *cubical* complex; in the
vocabulary of 4.1 that is a strict cube complex, and S_Γ itself is not one (4.1, Checks). A reader
matching the dictionary to LR24 would take the two group notions to be the same by definition,
whereas their agreement needs that specialness survives cubical subdivision, which the scope section
lists as not treated. The smallest change is a clause in 9.4, as 4.1 already has for the word
"cubical": LR24 states the definition for cubical complexes, and the comparison with the cube-complex
form here passes through cubical subdivision, which is outside this roadmap.

## C02 — The declaration cited in 3.3 for "every loop is homotopic to an edge loop" gives a loop in the 1-skeleton, not an edge loop

In the bullet on fundamental groups of 3.3 (line 448) the sentence cites
`TauCeti.exists_path_homotopic_skeletonLT`. That theorem (in
`TauCeti/Topology/CWComplex/Classical/Skeleton/Compression.lean`) produces, for a path between two
points of the n-skeleton, a homotopic path inside the n-skeleton; it says nothing about the path
being a concatenation of edges. The conclusion drawn (the inclusion of the 2-skeleton is an
isomorphism on π₁) needs only the weaker statement, so nothing downstream changes. Write "homotopic
to a loop in the 1-skeleton", or keep "edge loop" and say that the reduction of a loop in a graph to
an edge loop is proved here.

## N01 — Two Checks refer forward to 9.2 without the Needs line saying so

The Check of 4.1 on the Salvetti complex (line 557) and the last Check of 7.2 (line 916) use 9.2,
which itself needs 4.1 and 7.1. Mark them "used by the Check only" on the two Needs lines.

## N02 — The Needs line of 1.1 omits Mathlib `Dilation`, which its second API bullet uses (line 119); the supplier contracts list it

## N03 — "not read" in the entry for Bridson–Haefliger in the References (line 1511) describes how the text was written; "cited through LR24, Lea13 and HW08" says the same as a fact about the roadmap

## N04 — The kernel statement of the addition is statable at the pins; a signature could accompany it

`TauCeti.TwoCellAttachment`, `TauCeti.TwoCellAttachment.incl`, `FundamentalGroup.map`,
`FundamentalGroup.fromPath` and `Subgroup.normalClosure` all exist at the pins, so "the kernel of
`FundamentalGroup.map (incl γ) x` is the normal closure of the classes of the γ_i" is a one-line
signature. AlgebraicTopology's `Suggested.lean` states only that roadmap's headline theorems and has
none for its Layer 1, so the package is right not to be obliged to add one; it would be the one
formal statement behind 9.2 and could be offered as `additions/two-cell-attachments.lean`.

## Questions for the author

- In the addition (line 26–29 of `additions/two-cell-attachments.md`), the reduction for a space X
  that is not path connected says that a path from x "stays in the attachment to the path component
  of x", and then applies the route to that attachment. The image in Y of the path component X₀
  together with the cells carries the subspace topology of Y, which I could not show equal to the
  quotient topology of the attachment built on X₀ when ι is infinite (the quotient map onto Y need
  not be closed). The statement does not need the identification: the two-open theorem can be
  applied to the path component of x in Y, with the traces of the two open sets, and the
  deformation retraction restricts to it. Is that what is meant? I did not find a counterexample to
  the sentence as written, so this is a question, not a correction.

## The pass: declarations and targets

`Suggested.lean` declares nothing (a module docstring and an empty namespace), so there is no
declaration row, no binder to compare and no elaborated signature to compare. Its claim that no
headline is statable was tested against each headline:

| headline (README summary) | carrier it needs | at the pins? | verdict |
|---|---|---|---|
| length structure of the string pseudometric (2.2) | M_κ-polyhedral complex with (a), (b) | no (`TauCeti.FinitePolyhedralComplex`: `cells : Finset (Set V)` in one space, read at the pin; no self-gluing) | not statable; docstring says so |
| subdivision, Hausdorff, CW structure (3.2, 3.3) | same | no | not statable; said |
| Salvetti complex nonpositively curved, special, π₁ = A_Γ (9.2, 9.3) | cube complexes, vertex links, hyperplanes | no (search of both libraries for cube and cubical complexes, right-angled Artin groups, Salvetti: only the signed cube of Khovanov homology and flag-complex cohomology of graphs) | not statable; said |
| d₂ ≤ d₁ ≤ √n·d₂ and d₁ = combinatorial distance (7.3) | cube complexes with both string pseudometrics | no | not statable; said |
| FW_(n+1) ⇒ FW_n (7.4) | CAT(0) cube complexes, automorphism groups | no | not statable; said |

A definition of cube complex "simple" enough to state these would have to carry faces, relative
interiors and the canonical isometries of 2.1, which is Layers 2 and 4 themselves; I agree it is not
a simple definition. No padding (nothing is declared). The docstring's three library claims were
opened: Mathlib's `Metric.sphere` carries the induced (chordal) metric; `TauCeti.hyperboloid` in
`TauCeti/Geometry/Hyperbolic/Hyperboloid/Basic.lean` is a `Set (ℝ × E)` with no distance (the folder
has no `arcosh` and no metric instance); `TauCeti.FinitePolyhedralComplex` as above.

## The adversarial pass (values computed)

| statement | instances tried | values on each side | result |
|---|---|---|---|
| Conventions, model spaces | e₁, e₂ in M_1, M_4; (1,0),(0,1) in ℍ¹ | arccos 0 = π/2; (1/2)(π/2) = π/4; [(0,1),(0,1)] = −1, length 1 for −[·,·] | holds |
| Conventions, commutators | boundary of the {s,t} square | word s t s⁻¹ t⁻¹; with `FundamentalGroup.mul_def` (p * q = q then p, read at the pin) class t⁻¹s⁻¹ts = ⁅t⁻¹,s⁻¹⁆; (ts)⁻¹(t s t⁻¹ s⁻¹)(ts) = t⁻¹s⁻¹ts | holds |
| 1.1 dilation ratio | κ = 1, κ′ = 4 | d₄/d₁ = (1/2)/1 = √(1/4) | holds |
| 1.1 diameter and n = 0 | M_4ⁿ, M_1⁰, M_0⁰, M_(−1)⁰ | π/2; {±1} at π = D_1; one point, diameter 0 ≠ D_0 = ∞; {x : x² = 1, x > 0} one point | holds; the n = 0 exceptions are stated |
| 1.1 hyperbolic check | (cosh t, sinh t) vs (1,0), κ = −1, −4 | arcosh(cosh t) = \|t\|; \|t\|/2 | holds |
| 1.2 cell condition | {e₁, −e₁}; octant; three points on a great circle | no u with ⟨u,±e₁⟩ > 0; 3 + 3 + 1 = 7 faces, edges π/2; arc of length 2θ < π with 2 vertices | holds |
| 1.2 isometries determined by vertices | right triangle (0,0),(1,0),(0,1) | permutations preserving lengths 1,1,√2: identity and one swap | holds |
| 2.1 generated relation gives (b) | chain of generators through the minimal face of a point | each generator restricts to the face whose relative interior holds the point; composite is the isometry | holds |
| 2.1 (a) excludes folding | folded-edge triangle; one-square torus | open edge 2-to-1; torus: no open edge glued to itself, 1/2/1 cells | holds |
| 2.1 regular not strict | two triangles on two edges | intersection = two edges, not a face | holds |
| 2.1 comparison with `TauCeti.FinitePolyhedralComplex` | fields `face_closed`, `inter_face` read at the pin | `inter_face : (P ∩ Q).Nonempty → IsExposed ℝ P (P ∩ Q)`, which is strictness | holds |
| 2.2 d_K | 1/n edges; square boundary; one-square torus; ray 2^(−n) | inf 1/n = 0; 1 + 1 = 2 ≠ √2; √2/2 and 1/2 in ℝ²/ℤ²; Σ_{k=m}^{n−1} 2^(−k) = 2^(1−m) − 2^(1−n), distance ≥ 2^(−k−1) to v_n, n ≥ k + 2 | holds |
| 2.2 topologies differ | infinite fan, U = ⋃ [0, 1/(i+1)) | U weakly open; ball of radius r contains points at distance r/2 on segment i > 2/r outside U | holds |
| 3.1 simplicial ⇔ strict | one-vertex circle; 2-vertex circle; both directions of the argument | not injective on vertices; two edges with one vertex set; forward and converse checked through the canonical isometry and the common face | holds |
| 3.1 Δ-structures | two-triangle torus; cyclic triangle | χ = 1 − 3 + 2 = 0; v₀ < v₁ < v₂ < v₀ | holds |
| 3.2 L′ simplicial when simplices of L have distinct vertices | L = K′ of the one-vertex circle | L has 2 vertices, 2 parallel edges; L′ = 4-cycle; general argument rechecked for complexes of simplices that are not Δ-complexes | holds |
| 3.2 counts | one triangle | 7 − 12 + 6 = 1 | holds |
| 3.4 Rips comparison | r < 0, r ≥ 0 against the pinned `ripsComplex` | faces = {σ nonempty, pairwise dist ≤ 2r}: none for r < 0 (0 ≤ 2r fails), clique faces for r ≥ 0; a `PreAbstractSimplicialComplex`, as the Check's wording allows | holds |
| 4.1 products | Y finite | p_X × id and id × p_Y quotient maps (locally compact factor) | holds |
| 4.1 low dimensions | square with sides e, ē, f, g; e e e e; pinned `SerreGraph.rev_ne`, `PolygonalComplex.tgt_side` | (a) holds in both; `rev e ≠ e` matches (a) on open edges | holds |
| 4.2 counts and nearest vertices | I(2,1); n(1,0), n(2,0) = n(1,0) ∘ n(2,1) at 4/9, 5/9 | 16 − 24 + 9 = 1; 0,1/3 ↦ 0 and 2/3,1 ↦ 1; 4/9 ↦ 1/3 ↦ 0, 5/9 ↦ 2/3 ↦ 1; tie 2a = (2b+1)3^(i−j) parity | holds |
| 5.1 link | arc of length π/4 at e₁; hyperbolic segment; cube corner and edge | T = {y ≥ 0}, T ∩ N = ℝ≥0·e₂ (cone alone meets N in 0); [(0,1),(0,1)] = −1; octant triangle, arc π/2 | holds |
| 5.2 vertex links | one-square torus; ∂[0,1]³; two squares on two consecutive edges | 4-cycle a, b, ā, b̄; empty triangle; bigon | holds |
| 6.1 | 2-cycle labelled a over the rose; segment over the rose | 2 darts at each vertex onto {a, a⁻¹}; ends have 1 dart | holds |
| 6.2 branched immersion ⇒ branched map | two sides along e with one image, faces equal or not, either direction | corners at the start vertex have one image, hence equal, hence sides equal | holds |
| 6.2 Checks | two faces on one boundary; 2-gon over 1-gon; wedge of two discs | 2 sides ↦ 1; d = 2, corners at distinct vertices; 4 germs ↦ 2 | holds |
| 7.1 products | graphs with loops | link = join of discrete sets, simplicial and triangle-free | holds |
| 7.3 norms | n = 0 with two points; [0,1]^n; chain of cubes | ∞ ≤ √0·∞ = 0 fails, so n ≥ 1 is needed; n and √n; n/√n unbounded | holds |
| 7.3 d₁ on vertices and `SerreGraph.dist` | unjoined vertices | pinned `dist` is `sInf` of an empty range = 0; README uses it only between joined vertices and ∞ otherwise | holds |
| 7.4 | X of dimension m ≤ n; empty complex; ℤ on the line; ℤ/2 on [0,1] | X × [0,1]^(n−m) finite second factor; empty space is not `SimplyConnectedSpace` (equivalence with `Discrete Unit`); no fixed point; midpoint only | holds |
| 8.2 torus, Klein bottle, Möbius band | corners and oriented edges of each square written out | torus: a ∥ a, link a,b,ā,b̄, (v; a, ā) indirect; Klein a b a b⁻¹: one vertex, a ∥ ā one-sided, b ∥ b; Möbius: links b,s,t̄ and b̄,s̄,t, s ∥ s̄, walls {b,t},{b̄,t̄} | holds |
| 9.1 Artin–Tits comparison | entries 2, 1, 0 against the pinned `artinRelation` | [s,t]·[t,s]⁻¹ = s t (t s)⁻¹ = ⁅s,t⁆; [s]·[s]⁻¹ = 1; empty word | holds |
| 9.2 link and class | edge {s,t}; K₃; empty graph | 4-cycle s⁺,t⁺,s⁻,t⁻; octahedron boundary; one 0-cube; class t⁻¹s⁻¹ts conjugate to ⁅s,t⁆⁻¹ | holds |
| 9.3 double cover of the Klein-bottle square | lifts a₀ b₁ a₁ b₀⁻¹, a₁ b₀ a₀ b₁⁻¹ | walls {a₀,ā₁},{a₁,ā₀},{b₀,b₁},{b̄₀,b̄₁}; link at v₀: a₀–b₀–ā₁–b̄₀; (v₀; a₀, ā₁) direct | holds |
| 9.3 2-skeleton of the 3-torus | link of the 2-skeleton | complete tripartite graph, triangle s⁺t⁺u⁺ unfilled: A-special, not flag | holds |
| 9.4 | finite group; Klein bottle group | trivial subgroup = π₁(point); b a b⁻¹ = a⁻¹, ⟨a, b²⟩ ≅ ℤ² of index 2 | holds |
| addition §1.7, kernel | torus loop; loop a on a ∨ b; ℝP²; no loops; {x, y} discrete | b⁻¹a⁻¹ba, a·w·a⁻¹ = a b⁻¹a⁻¹b ∉ ⟨w⟩ (powers have length 4\|n\|); b a b⁻¹ ∉ ⟨a⟩; 2ℤ ⊂ ℤ; trivial; both groups trivial | holds |
| addition §1.7, hypotheses at the pin | `surjective_map_incl`, `map_incl_fromPath`, `exists_comp_incl_eq_iff` | section variables are `{X} [TopologicalSpace X] {x} {ι}` only: no connectedness or separation | holds |

Plausible wrong models tried: the subgroup generated by the classes instead of the normal closure
(excluded by the torus and a ∨ b Checks); the boundary word instead of Mathlib's reversed class
(excluded by the Convention and the Check of 9.2); HW08's literal two-sided-only reading of direct
self-osculation (excluded by the double-cover Check of 9.3); links without the negatives of F
(excluded by the π/4 arc); the Lorentz form instead of its negative on N (excluded by the hyperbolic
segment); corner simplices glued only through model cubes (excluded by the last Check of 5.2); cubes
of side 2 (Conventions and the diagonal Check); FW with fixed vertices (the flip of an edge).

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes, at its open head | yes | `Rescaled c X`, metric c·d, dilation of ratio c |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 3.1 | yes, at its open head | yes | `AngleSphere n` a metric space for every n, S⁰ two points at distance π (API bullet of 3.1) |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes, on main | yes | `hyperboloid`, `hyperbolicDist`, "d is a metric on ℍⁿ" and the comparison with the Riemannian distance; time coordinate x₀, as here |
| 2.2 (Checks) | LengthSpacesAndPointedLimitsDictionary 4.2 | yes | yes | the 1/n family (there with two-edge paths) and the 2^(−n) ray are Checks of 4.2 |
| 3.1 | LengthSpacesAndPointedLimitsDictionary 4.1, 4.2 | yes | yes | flat piecewise Riemannian metrics by edge lengths; d_g as infimum over simplexwise C¹ paths |
| 9.2 | AlgebraicTopology §1.7 | the package's addition | yes | kernel = normal closure for arbitrary X; presentation for a wedge of circles |
| addition §1.7 | AlgebraicTopology §1.3, §1.4, §1.5 | yes, on main | yes | generation by a cover with path-connected pairwise intersections; two-open theorem with path-connected pieces; wedge-of-circles free-group equivalence |

The other roadmaps the README names are comparisons or consumers, not suppliers, and each was
opened: GeometricTopology 7.4 and its scope section (special cube complexes left out of scope),
ClassifyingSpaces Layer 2 and its downstream paragraph, CATZeroSpaces (its "not treated" line names
CAT(κ) for κ ≠ 0), ConeComplexesAndSubdivisions 9.1, CombinatorialHeegaardFloer 4.1, ReductiveGroups
Layer 11 (the Salvetti model of an arrangement), CoarseGeometryOfGroupsDictionary (which names this
roadmap as the owner of cube complexes).

The addition: `### 1.7` is the next free id of Layer 1 of AlgebraicTopology (units `### 1.1`–`### 1.6`
on main; the README has no "§1.7" of its own, only "Theorems 1.7 and 1.8" of a source), its form is
that of 1.6 (heading, `*Needs:*`, statement, Checks), it carries no record line and no gap, and its
two Hatcher locators are those this README gives in 9.2. The statement is not in AlgebraicTopology
(§1.4 only says "group-presentation corollaries"), not in any other roadmap (search for two-cell
attachments and for the normal-closure statement: none), and not in Tau Ceti, whose
`TauCeti.PresentationComplex.fundamentalGroupMulEquiv` covers only `attachingLoop`, defined by
`Quotient.out` (read at the pin).

Dependency check output: `depcheck: 29 roadmaps, 119 edges, 0 problem(s)` (no UPWARD, no CYCLE).

Ownership against open work: searched, by object, the roadmaps on main and the open heads for cube
and cubical complexes, right-angled Artin groups, Salvetti complexes, flag and clique complexes,
M_κ-polyhedral complexes, property FW, immersions of graphs and two-cell attachments. No second
owner: the hits are the comparisons the README already lists, and CoarseGeometryOfGroupsDictionary,
which cites this roadmap. No declaration name can clash, the Lean file declaring none.

## Verified sound

- Declarations read: 0 of 0 (the file declares nothing); its docstring's five non-statability claims
  and three library claims checked as above.
- Targets read: 25 sections in 9 layers, the Conventions, the scope and contract sections, and the
  one addition; every API bullet and every Check bullet read, and recomputed where it has a value
  (the rows of the table above, each covering the Checks of its section); none failed.
- Locators verified in the texts: 55 (HW08 13, Lea13 10, LW24 7, LR24 6, Cha07 5, Mun25 4, Hat02 4,
  Lin25 3, OS24 1, MN17 1, Zho20 1). Printed page numbers agree where the extraction shows them
  (HW08, Lea13, Mun25, LR24, LW24, Hat02).
- Library names: of the 111 backticked names, 109 resolve at the pins; the other two are `Rescaled`, a
  declaration of LengthSpacesAndPointedLimitsDictionary 2.1 cited as such, and `inter_face`, a field of
  `TauCeti.FinitePolyhedralComplex`. The definitions the README
  characterises were opened: `FinitePolyhedralComplex`, `SerreGraph` (`rev_ne`), `SerreGraph.dist`,
  `ripsComplex`, `PolygonalComplex`, `cornerEnds`, `vertexLink`, `facePath`, `artinRelation`,
  `FundamentalGroup.mul_def`, `circleFundamentalGroupMulEquiv_expLoop`, `attachingLoop`,
  `IsLengthSpace` and `of_exists_eVariationOn_lt`, `exists_path_homotopic_skeletonLT`,
  `exists_homotopicRel_skeletonLT_finrank`, `simplyConnectedSpace_prod_iff`,
  `riemannianEDist_sphere` (hypothesis n ≠ 0), `Hom.isReduced_mapPath_iff` (hypothesis: injective on
  darts from each vertex), `StallingsGraph.IsFolded`, `SimpleGraph.Hom.IsCovering` (surjective),
  `isConvexPolyhedron_and_isBounded_iff_convexHull`, `realizationCWComplex`, Mathlib's `IsExposed`,
  `AbstractSimplicialComplex`, `SimplyConnectedSpace`, `RelCWComplex`.
- Sibling citations checked: 7 supplier rows and 7 comparison roadmaps.
- Policy: no pull-request number, process narrative, machine path, gap, `lemma` or `set_option`; the
  pull request changes only this folder (README, Lean file, manifest, metadata, the addition and the
  reports).

## Not verifiable

- Bridson–Haefliger (Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20): settled as
  uncertified; the README cites them only for remarks and through LR24, Lea13 and HW08, whose
  quotations of them were read.
- JZL25, §2.4, and Lin25, §2, p. 5: not opened in this pass beyond a search (Lin25's "locally
  injective" appears on its p. 5); each supports one clause of a definition that LW24 and Lin25,
  Definitions 2.4–2.5, also support.
- MN17, §2.1, Zho20, Appendix A, and Cha07, §2.4: the locators were found and the notions are there;
  the formulas were not compared symbol by symbol (the Lin25 and MN17 extractions are partly
  garbled).
- That the README's weak complexes are exactly those of Bridson–Haefliger I.7.37 rests on LR24's
  description of that definition.
- HW08 is cited by the numbering of the authors' corrected preprint; agreement with the published
  numbering was not checked (the manifest says so).
- No Lean was elaborated: there is no declaration.

## Source issues

- **Gap** in HW08 at Definition 3.1 (direct self-osculation) and Definition 3.2, pp. 9–10: the source defines direct self-osculation only for two-sided hyperplanes, so the one-square Klein bottle counts as special while its double cover does not; it should use the oriented-wall form for every hyperplane; affects a stated result.

Source independence: 26 passages compared with 11 sources, none shared beyond phrases the mathematics forces (longest run 8 words, the clause on actions on an n-dimensional CAT(0) cube complex, Mun25 line 62–63); largest share HW08, 25 of 97 locators; contents compared with HW08 (and with LR24 §2.1): independent, Layers 6–9 do not follow HW08 §§2–4 and the order cells, complexes, links is forced by the Needs lines of 2.1 and 5.1; Bridson–Haefliger could not be read.

Research link: The dictionary fixes the vocabulary in which Lafont–Ruffoni (2024), Linton (2025), Louder–Wilton (2024), Jaikin-Zapirain–Linton (2025), Munro (2025), Marques–Neves (2017), Zhou (2020) and Okun–Schreve (2024) state theorems; it proves none of them. Rests on the README summary and consumer table, and on the definitions read in those sources.

## For the human reviewers

- **Scope.** The roadmap is a dictionary: its summary says it "proves no theorem of the papers", its headline statements are standard facts, and `Suggested.lean` declares nothing. Its definitions are those of refereed sources (HW08, LR24, Mun25, LW24).
- **Scope.** The package adds a section (§1.7, attaching 2-cells along loops) to AlgebraicTopology, a roadmap on main; see `additions/two-cell-attachments.md`.
- **Licence.** HW08 is read from the first author's page as a corrected preprint (manifest: author-page) and cited by that preprint's numbering, not the published one.
- **Licence.** Bridson–Haefliger is cited by locator only (uncertified, not read); every use is a remark relayed from LR24, Lea13 or HW08.
- **Not tested.** Nothing of this kind: the source with the largest share (HW08) was read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f538bf503c9981a105e50c47ad463067543f39b4", "job": "RT-PolyhedralAndCubicalComplexesDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
