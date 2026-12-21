# Review of CATZeroCubeComplexes (pull request #7208 at db8868a)
**Verdict:** needs changes

**Summary.** Changes are needed: the dimension formula counts a vacuous wall as a cubical direction, and the metric-convexity argument asserts a local-to-global statement without completeness. Layer 0 also schedules results already assigned to two other roadmaps. The three previous findings are repaired; this report has three findings, one small correction and one format note. Some primary texts could not be consulted, as listed below; no scope or licence decision is requested.

## R01 (P2) — The dimension and maximal-cube statements must count only nonvacuous walls

The second item of §6.2 in `TauCetiRoadmap/CATZeroCubeComplexes/README.md`, lines 990–994, gives the dimension using “finite families of pairwise transverse walls” and similarly describes maximal cubes. Both statements fail for an allowed wallspace: take a one-point set X and its single wall `{∅, X}`. There is exactly one coherent orientation, towards X, so the dual is a point of dimension 0. The singleton family of walls is pairwise transverse vacuously and maximal, of size 1; the formula predicts dimension 1 and its maximal-family description predicts an edge.

HW, Proposition 3.14, printed page 20, explicitly restricts the families to nonvacuous walls (HW lines 904–906). Corollary 3.13 asserts only the equivalence of finite dimensionality with a finite bound, which does not supply the stated numerical equality. Insert “nonvacuous” in both families, retaining vacuous walls in the general definition, and add this one-point example as a Check.

## R02 (P2) — Connectedness and a locally isometric inclusion do not imply convexity

The justification in §5.1, `TauCetiRoadmap/CATZeroCubeComplexes/README.md`, lines 800–802, says that “a connected subset whose inclusion is a local isometry into a CAT(0) space is convex”. This gives the implementer a false general input. The punctured Euclidean plane, with its intrinsic length metric, is connected and its inclusion into the plane is locally isometric; its intrinsic distance equals the restricted Euclidean distance. Nevertheless the segment joining `(-1,0)` and `(1,0)` misses its midpoint in the subset.

The cited supplier, `TauCetiRoadmap/CATZeroSpacesPartII/README.md` §7.1, line 749 at pull request #7160, requires complete connected NPC length spaces. Replace the quoted sentence by the applicable statement for a complete connected intrinsic length space. In this application completeness follows from §9.4 for finite-dimensional cube complexes, so the convex-subcomplex theorem itself needs no extra restriction.

## R03 (P2) — Layer 0 repeats work already assigned to the named suppliers

The same results would be implemented twice, while the prerequisite edges to their owners are absent. Layer 0 says that the theories belong elsewhere, but its sections ask to “Prove, or take from the sources cited” their results. For example, §0.3 in `TauCetiRoadmap/CATZeroCubeComplexes/README.md`, lines 255–270, repeats simplicity, products, local isometries into NPC complexes and CAT(0) universal covers. These are already targets of `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/README.md` §§7.1–7.2, lines 890–958, at pull request #6414. Its ownership section, line 1430 onwards, expressly owns them. Likewise §0.6, lines 371–380, repeats Švarc–Milnor and the Morse lemma from `TauCetiRoadmap/GromovHyperbolicGroups/README.md` §§1.2 and 3.2, lines 175–198 and 519–541, at pull request #7168.

Use those existing numbered targets as prerequisites and supplier contracts instead of scheduling them again in Layer 0, with their owners preceding this roadmap in the merge order. Keep any local statements that genuinely extend a supplier and identify the extension. The simple definitions needed to state the Lean headlines can remain; copying those definitions does not require duplicating the suppliers' theorem plans.

## Deferred findings

- D01 — stands.

## C01 — The convention for local isometries points to the wrong section

In `TauCetiRoadmap/CATZeroCubeComplexes/README.md`, line 77, “the combinatorial notion of that §6.3” has no named antecedent, and this roadmap's §6.3 is duality. Write “the combinatorial notion of §0.2”, or explicitly name `PolyhedralAndCubicalComplexesDictionary §6.3`.

## N01 — Two docstrings retain pull-request numbers

In `TauCetiRoadmap/CATZeroCubeComplexes/Suggested.lean`, lines 225 and 268, replace `mathlib4#43723` and `mathlib4#44339` with timeless descriptions of the hyperbolicity predicates; retain the ownership attribution.

## Previous findings

- R01 — repaired: §9.4, lines 1515–1517, now says “the stabilizer of each halfspace has codimension one” and restricts the hyperplane-stabilizer conclusion to elements preserving the sides. The dihedral Check computes the distinction.
- R02 — repaired: §7.4, lines 1116–1120, now requires “for every vertex x”. The star-times-line Check gives an empty intersection at a central vertex and two unbounded pieces at a leaf vertex.
- R03 — repaired: §5.2, lines 826–829, now says “extends to a cellular retraction” and explicitly collapses directions. The edge-to-endpoint Check distinguishes it from a combinatorial map.
- C01 — not repaired: deferred (D01).
- C02 — repaired: the description now includes SurfaceSubgroupsOfHyperbolicThreeManifolds among the consumers.
- N01 — repaired: §2.2, line 582, writes “Lyndon–Schupp”.
- Earlier question about superconvexity — resolved: `CubulatedHyperbolicGroupsAreVirtuallySpecial` §2.5, lines 306–313 at #7250, explicitly consumes the combinatorial version and supplies its enlargement for Euclidean geodesics.

## Verified sound

The numerical tests below are finite enumerations or the displayed elementary computations, not proofs of the general statements. Names without a namespace refer to `TauCetiRoadmap.CATZeroCubeComplexes`. The first table covers all 64 named declarations, the word-metric instance, and additional README statements; rows marked R01–R03 record failures.

| statement | instances tried | value on the construction side | value required or compared | result / change |
|---|---|---|---|---|
| unitCube | dimensions 0, 1, 2 | one point; interval; square | 1, 2, 4 vertices | agree |
| cubeFace | square, first coordinate fixed at 0 | {0} × [0,1] | one edge; dimension 1 | agree |
| cubeFaceInterior | same face; endpoints and midpoint | endpoints excluded; (0,1/2) included | relative interior, not ambient interior | agree |
| CubeComplex | one square; one-square torus | interior injective; opposite faces identified | square and torus allowed | agree |
| CubeComplex.Space | one-edge loop | [0,1] with 0 identified with 1 | circle | agree |
| CubeComplex.proj | one-edge loop | proj(0) = proj(1) | endpoints identified, interior distinct | agree |
| CubeComplex.dimension | empty complex; point; square; unbounded cube dimensions | 0; 0; 2; ∞ | supremum in ℕ∞ | agree |
| CubeComplex.IsVertex | single square, corner and centre | true at (0,0); false at (1/2,1/2) | 4 vertices | agree |
| CubeComplex.oneSkeleton | square with centre retained as a point | 4-cycle plus isolated nonvertices | opposite vertex distance 2; centre has no neighbours | agree |
| CubeComplex.Corner | square corner (0,0), two free directions | one 1-simplex of the link | 2 germs | agree |
| Corner.face | dirs={0}, vertex=(false,true) | [0,1] × {1} | one free coordinate | agree |
| Corner.germ | square, directions 0 and 1 | two singleton direction sets | 2 distinct germs | agree |
| CornerRel | one-square torus | 4 distinct oriented edge germs | a, b, ā, b̄ | agree |
| SpansGerms | square at (0,0) | two adjacent germs span one link edge | one simplex with exactly those germs | agree |
| IsCombinatorialMap | edge identity; edge collapsed to vertex | true; false | interval isometry exists; point isometry impossible | agree |
| IsNonpositivelyCurved / §0.3 | torus; boundary of 3-cube | 4-cycle flag; triangle missing its 2-simplex | true; false | agree |
| IsCAT0 / §0.3 | point; circle; empty complex | NPC and π₁=1; π₁=ℤ; no point | true; false; false | agree |
| IsHyperbolicWith | real line at base 0 | Gromov products min(m,n) on positive rays | δ=0 satisfies the inequality | agree |
| ConvergesAtInfinity | xₙ=n; xₙ=0 in ℤ | min(m,n)→∞; product 0 | true; false | agree |
| BoundaryRel | n with 2n; n with −n | products n; products 0 | equivalent; inequivalent | agree |
| GromovBoundary | line; finite metric space | two classes; no escaping sequence | 2 points; empty | agree |
| GromovBoundary.mk | n and 2n in ℤ | both represent the positive end | same quotient point | agree |
| IsQuasiconvex | 2ℤ in ℤ, K=0,1 | prefix 1 of word 2 has distance 1 | false at 0; true at 1 | agree |
| WordMetric | ℤ with generator 1 | underlying group ℤ | d(0,3)=3 | agree |
| word-metric instance | ℤ with generator 1 | norm(−3)=3 | d(2,−1)=3 | agree |
| WordMetric.ofGroup | ℤ; element 3 | 3 maps to 3, inverse sends 3 to 3 | group identity equivalence | agree |
| IsHyperbolicWithGenerators | ℤ; standard generators of ℤ² | line δ=0; grid δ unbounded | true for ℤ; no fixed δ for grid | agree |
| WordBoundary | trivial group; ℤ | empty; two ends | 0; 2 | agree |
| interval | Q₂ opposite corners | all four vertices | d(00,z)+d(z,11)=2 | agree |
| IsMedianGraph | Q₀–Q₃; C₃; C₆ | triple intersections sizes {1}; 0 for chosen cycle triples | unique median; cycles rejected | agree |
| IsConvexSet | edge of Q₂; three consecutive C₆ vertices | intervals stay inside both | both convex; median ambient not part of definition | agree |
| graphHull | Q₂ opposite corners; empty set | 4 vertices; empty | least convex superset | agree |
| halfspace | edge 00→10 in Q₂ | {00,01} | closer to first endpoint | agree |
| isConvexSet_halfspace / §1.2 | Q₂, same edge | I(00,01)={00,01} | interval contained in halfspace | agree |
| dist_eq_ncard_halfspaces / §1.2 | opposite vertices of Q₀–Q₃ | distances 0,1,2,3 | separating halfspace counts 0,1,2,3 | agree |
| helly / §1.3 | empty family on Q₀; three convex paths in C₆ | intersection size 1; pair intersections {2},{0},{4}, total empty | median case succeeds; C₆ excluded | agree |
| exists_separating_halfspace / §1.3 | opposite edges of Q₂; empty set versus all vertices | x=0 / x=1 sides; no separating edge in latter case | nonempty hypotheses exclude latter | agree |
| vertexGraph | square; one-edge loop | Q₂; singleton graph | 4 vertices,4 edges; 1 vertex,0 edges | agree |
| isMedianGraph_vertexGraph / §3.3 | Q₀–Q₃ complexes | every triple has one median | intersection cardinality 1 | agree |
| contractibleSpace / §4.3 | point; cube; infinite star | constant contraction; radial contraction; radial contraction | πₙ=0 for n≥1; one component | agree |
| exists_dist_le_of_mem_graphHull / §5.4 | Q₃, Y={0,e₁,e₂,e₃}, R=1 | hull Q₃; farthest distance to Y is 2 | D R=3; 2≤3 | agree |
| exists_isCAT0 / §4.1 | Q₀,Q₁,Q₂,Q₃ | point, edge, square, cube | vertex counts 1,2,4,8 | agree |
| Wallspace / §6.1 | one overlapping wall; duplicate partitions | overlap allowed; duplicate partitions violate condition (3) | 1 valid wall; 2 copies rejected | agree |
| IsDualVertex | one vacuous wall; no walls | only orientation towards X; empty orientation | 1 vertex in both cases | agree |
| dualGraph | one overlapping wall; two duplicate partitions | 2 vertices joined; 2 vertices with no edge | edge; disconnected invalid-wallspace control | agree |
| isMedianGraph_dualGraph / §6.2 | one vacuous wall; one overlapping wall | point; edge | one median for every triple | agree |
| IsCubicalAction | edge flip; edge collapse | flip permutation is combinatorial; collapse not a permutation | valid action; rejected map | agree |
| IsProperCubicalAction | ℤ translations; trivial ℤ action | radius-r mover set has 2r+1 elements; infinitely many | proper; not proper | agree |
| IsCocompactCubicalAction | ℤ on line; trivial group on line | [0,1] translates cover; no compact set covers ℝ | true; false | agree |
| exists_fixedPoint_of_bounded / §7.2 | C₂ flips edge; ℤ translates line | bounded orbit {0,1}, fixed 1/2; unbounded orbit ℤ | fixed point; boundedness fails | agree |
| hasHaagerupProperty / §7.3 | ℤ on line | ψ(m,n)=distance; two-point matrix gives quadratic form −2 | ≤0; exp(−t distance) positive definite | agree |
| IsHFinite | H=2ℤ in ℤ; H=1 in ℤ | ℤ covered by 2 cosets; ℕ not finite | true; false | agree |
| IsCodimensionOne | (ℤ,1); finite group S₃ | A=ℕ, translates differ finitely; all subsets H-finite in S₃ | true; false | agree |
| exists_cubicalAction / §7.4 | H=1 in ℤ | dual line, translations | no common fixed point | agree |
| exists_isCodimensionOne_of_unbounded / §7.4 | ℤ on line; trivial group on point | d(0,n)=abs(n); d=0 | H=1 works; unboundedness fails | agree |
| cayleyFrontier | ℤ, U=ℕ, generator 1 | frontier={0} | one vertex | agree |
| IsHWall / §8.1 | D∞ reflection s(k)=1−k; H=⟨s⟩ | s swaps the sides at 1/2; side stabilizer trivial | frontiers {0},{1}; finite modulo trivial subgroup | agree |
| HasBoundedPacking | S₃, H=⟨(12)⟩; F=∅ | at most 3 left cosets; at most 1 pairwise-close coset | M=3; M=1 | agree |
| hasBoundedPacking_of_nilpotent_finiteIndex / §8.3 | S₃ with normal C₃ of index 2 | all H have ≤6 cosets | finite bound independent of the family | agree |
| IsQuasiconvex.hasBoundedPacking / §9.1 | 2ℤ in ℤ; H=G | at most 2 cosets; 1 coset | M=2; M=1 | agree |
| setLimitSet | ℕ; −ℕ; 2ℤ; finite subset of ℤ | {+∞}; {−∞}; both; empty | intersection for the two rays empty | agree |
| bergeronWise / §9.3 | finite S₃; ℤ with ray wall | empty boundary, point action; two boundary points, line action | finite stabilizer; proper cocompact translation action | agree |
| exists_isQuasiconvex_iff_exists_cocompact_convex / §9.4 | 2ℤ acting on ℝ; cyclic subgroup of free group | K=1, convex line with 2 vertex orbits; axis with 1 orbit | both directions true | agree |
| exists_superconvex_core / §9.4 | H=1; ⟨a⟩ in free group Cayley tree | point, no nearby bi-infinite line; axis | superconvex condition vacuous; line lies in axis | agree |
| hasHaagerupProperty_of_coxeterSystem / §10.3 | rank 0; S₃; D∞ | constant 1; constant 1; exp(−t length) | normalized, vanishing at infinity; proper wall length | agree |
| §0.1 CW structure and attaching 2-cells | circle with its generator killed by one 2-cell | π₁ before ℤ; normal closure ℤ | quotient π₁=1 | agree |
| §0.2 links, immersions, coverings | square boundary inclusion; torus universal cover | link 2 points→edge not full; four-germ links preserved | immersion not local isometry; covering | agree |
| §0.3 products and universal covers | circle × circle | links K₂,₂; universal cover square tiling | NPC, π₁=ℤ²; CAT(0) cover | true but duplicate: R03 |
| §0.4 hyperplane pathologies | square; one-square torus | two embedded midsegments; two embedded circles meeting once | no self-crossing in these examples | agree |
| §0.5 Salvetti and specialness | empty graph; one vertex; one edge | point; circle; torus | groups 1, ℤ, ℤ² | agree |
| §0.6 Cayley realization and Švarc–Milnor | ℤ; ℤ² acting on ℝ² | d₁(n,m)=abs(n−m); d₂(0,(n,n))=√2 n | d₁(0,(n,n))=2n; factor √2 | true but duplicate: R03 |
| §0.6 Morse lemma | tree geodesic; Euclidean right-angle detour | Hausdorff distance 0; n/√2 to diagonal | 0 in tree; unbounded outside hyperbolicity | true but duplicate: R03 |
| §0.7 boundary, height and torsion | ℤ; ⟨a⟩ in F₂; S₃ | 2 ends; height 1; all elements finite order | boundary 2; malnormal cyclic; finite torsion subgroup | agree |
| §1.1 median identities and bipartiteness | Q₂ with 00,01,11 | median 01; parity changes along each edge | majority coordinates; bipartite parity | agree |
| §1.2 Djoković–Winkler relation | opposite versus adjacent edges of square | distance sums 2≠4; 2=2 | opposite edges related; adjacent edges unrelated | agree |
| §1.3 gates and finite hulls | rectangle [0,2]×[0,1], x=(3,2) | gate=(2,1); distance 2; hull has 6 vertices | unique gate; finite hull | agree |
| §2.1 edge homotopy | square boundary; circle loop | square move contracts 4-edge loop; winding 1 survives | π₁(square)=1; π₁(circle)=ℤ | agree |
| §2.2 disc diagrams | square boundary; immediate backtrack | area 1; area 0 | one square; spur | agree |
| §2.3 dual-curve reductions | single square diagram | 2 dual arcs, 1 crossing, no closed curves | reduced diagram has no monogon or bigon | agree |
| §3.1 separation and carrier | square tiling, hyperplane x=1/2 | two components; carrier [0,1]×ℝ | H×edge | agree |
| §3.2 geodesics and crossing | 00→10→11 versus backtrack in Q₂ | 2 distinct hyperplanes; same hyperplane twice | length 2 minimal; backtrack nonminimal | agree |
| §3.3 cube recognition and specialness | three edges at corner of Q₃ | 3 pairwise squares; unique 3-cube | one cube, no osculation there | agree |
| §4.2 recovery and products | boundary of cube; product of two lines | vertex graph Q₃ fills 3-cell; product grid | boundary excluded by nonflag links; grid recovered | agree |
| §5.1 convex subcomplexes | staircase from (0,0) to (2,2) | 5 staircase vertices; hull has 9 | staircase not convex | agree |
| §5.1 metric comparison justification | punctured ℝ² | locally isometric, connected; midpoint 0 absent | convexity would contain 0 | R02 |
| §5.2 projections | edge→endpoint; strip projection of (3,2) | constant endpoint; (1,2) | distance drops 1→0; clamp first coordinate | agree; previous R03 repaired |
| §5.2 separating convex subcomplexes | x=0 and x=3 in grid | 3 intervening hyperplanes | set distance 3 | agree |
| §5.3 local isometries and π₁ | degree-2 covering of circle | π₁ map n↦2n; lifted map line→line | injective; convex entire line | agree |
| §5.4 infinite-dimensional control | finite-support cube, Y={0,eᵢ} | R=1; distance of sum of n basis vectors is n−1 | unbounded as n→∞ | dimension hypothesis necessary |
| §5.5 subdivision and splitting | square; one-edge loop | 4 small squares; two-edge interval maps onto circle | centre link C₄; map need not embed | agree |
| §5.5 union of hyperplanes | square midlines | link has 4 isolated points | ambient link C₄ has 4 edges | union not locally convex |
| §6.1 wall distance | one overlapping wall on {x,y,z} | #(x,y)=1, #(x,z)=#(z,y)=0 | 1>0+0 | triangle claim restricted to partitions |
| §6.2 dimension and maximal cubes | one vacuous wall on singleton | dual dimension 0; maximal cube a point | maximal transverse family size 1 | R01 |
| §6.2 canonical cubes and equivariance | one overlapping wall; point in overlap | canonical cube is edge; outer points are its endpoints | 0 betweenness walls outside; 1 inside | agree |
| §6.3 duality and median hull | Q₂ with coordinate walls; two points without walls | 4 principal orientations; both points map to sole vertex | square recovered; injectivity fails without separation | agree |
| §7.1 finiteness and quotients | ℤ² on grid; ℤ on point | one vertex orbit, valence 4; infinite point stabilizer | torus quotient; latter not proper | agree |
| §7.2 asphericity and dimensions | ℤⁿ on cubical ℝⁿ, n=0,1,2 | quotient point, circle, torus | gd=cdℤ=0,1,2 | agree |
| §7.3 kernel normalization | two vertices distance 1 | indicator difference squared norm 2 | 2d=2 | agree |
| §7.4 essential halfspaces | star×line example of the README | leaf orbit: both pieces unbounded; centre orbit: one piece empty | every-vertex test fails; e(G,Stab h)=1 | previous R02 repaired |
| §7.5 stable inversion condition | quarter-turn of square; edge flip | quarter-turn has no inversion, square does; flip exchanges ends | δ=1 with no vertex fixed; stable hypothesis fails | agree |
| §7.5 displacement and axes | translation n↦n+1; subdivided glide reflection | δ(gⁿ)=n; subdivision translation length 2 | nδ(g); axis y=1/2 | agree |
| §7.5 distorted cyclic subgroup | BS(1,2), a^(2ⁿ)=bⁿab^(−n) | word length ≤2n+1; exponent 2ⁿ | ratio→0, incompatible with positive cubical translation length | agree |
| §7.6 essential core | C₂×ℤ on strip | essential quotient line; bounded factor edge | no invariant boundary line subcomplex | corrected product formulation survives |
| §7.6 flips and double skewering | ℤ translations; end stabilizer of regular tree | translations preserve positive end; mixed nested sides cannot both be skewered | boundary-fixed-point hypothesis fails | agree |
| §7.6 rank rigidity | F₂ tree; D∞×D∞ grid | rank-one translations; two unbounded factors | tree axis projections bounded; grid product | agree |
| §8.1 codimension versus inversions | D∞ wall at 1/2 | side stabilizer 1, e=2; wall stabilizer C₂, e=1 | codimension conclusion only for sides | agree |
| §8.2 properness | ℤ translations; ℤ² with vertical walls only | #(0,n)=abs(n); #(0,(0,n))=0 | proper first action; second has infinite kernel | agree |
| §8.2 axis separation | ℤ on line, ray wall | translated walls distinct; same-side intersections nonempty | no fixed dual vertex | agree |
| §8.3 normal and subnormal packing | ℤ², H=ℤ×0; finite S₃ | quotient ℤ; index bounds ≤6 | bounded packing in both | agree |
| §8.3 local finiteness criterion | integer walls in ℝ; infinite star | degree 2 and compact-wall separation; infinite degree at centre | first satisfies criterion; second violates ball-wall finiteness | agree |
| §8.3 finite dimension and uniform valence | ℤ² coordinate walls | 2 wall orbits, crossing-family bound 2 | dimension 2; valence 4 | agree |
| §9.1 cocompactness | ℤ with ray wall | one edge orbit; dual dimension 1 | compact interval fundamental domain | agree |
| §9.2 walls at infinity | ℤ, closed ray wall | ΛU={+∞}, ΛV={−∞}, ΛH=∅ | union 2 points; intersection empty | agree |
| §9.4 hyperplane versus side stabilizers | D∞ at hyperplane 1/2 | C₂ versus 1; relative ends 1 versus 2 | side assertion true; extra hypothesis excludes flip | previous R01 repaired |
| §10.1 trees and splittings | F₂ as ℤ*ℤ and as a rose | Bass–Serre vertex valence infinite; Cayley valence 4 | both trees; trivial edge group has codimension one | agree |
| §10.2 products | ℤ⁰, ℤ, ℤ² | point, line, grid | dimensions 0,1,2; proper cocompact actions | agree |
| §10.3 reflection convention | S₃, w=s₁s₂ | left inversions s₁ and s₁s₂s₁ | 2 separating walls = length 2 | agree |
| §10.3 finite Coxeter dual | S₃ | 3 reflection walls pairwise transverse; 8 orientations | 3-cube; centre fixed | agree |
| §10.4 surface construction | genus 1 and 2 | 4 and 8 squares; links 4,4,4 and 8,4,8 | all link cycles flag | agree |
| §10.5 Davis complex | empty graph; edge; 4-cycle; 5-cycle | point; square; grid; links C₅ | dimensions 0,2,2,2 | agree |

- Source sample: all 15 seeded sections examined; 12 directly against source statements or proofs, and §§4.3, 5.1, 7.1 against their written derivations and pinned/supplier inputs; unavailable corroborating texts are listed below.
- Wording: 26 passages compared across 12 sources, including the sampled statements and additional passages in §§5.5, 7.3, 7.6, 9.3, 9.4 and the Lean docstrings.
- Pinned declarations opened: 20 principal definitions/theorems, including `Mathlib/Combinatorics/SimpleGraph/Metric.lean:210`, `Mathlib/AlgebraicTopology/FundamentalGroupoid/SimplyConnected.lean:41`, `Mathlib/Topology/Homotopy/Contractible.lean:52`, `Mathlib/GroupTheory/Coxeter/Inversion.lean:66`, and the Tau Ceti declarations detailed below.
- Signature test: `#check @name` for all 64 named declarations elaborated; comparison with the README found no lost section hypothesis; the word-metric instance explicitly retains its generating family.
- Padding test: all 19 admitted theorems tested with `rfl`, `infer_instance`, and `simp`; none closed; native declaration searches supplied no single-lemma proof of a headline.
- Automatic checks: every supplied check passed, including the targeted build, dependency, section and supplier-gap checks; direct `lake env lean` elaboration succeeded with exactly 19 `sorry` warnings.
- Scope of change: new folder at the merge base; no removed main-branch items and no changes outside this roadmap folder; title, prose and generated summary describe the present addition and Layer 0.
- Ownership: eight closest-roadmap scopes read, plus the named suppliers and consumer interfaces; overlap data showed no second copy, dropped citation or conflicting revision.

Source locators read for the seeded sample (page numbers below are printed numbers in the cited versions):

| section | source and locator | comparison |
|---|---|---|
| 0.2 | HW08, Definition 2.9 and Lemma 2.11, pp. 6–7 | Full-link definition and first NPC implication checked; covering lifts also checked at the pin. |
| 0.3 | HW08, Definition 2.1, p. 4; Lemma 2.11(1), p. 7 | NPC plus simple connectivity; no finite-dimension assumption added to the combinatorial definition. |
| 0.6 | DK18, Theorem 8.37, p. 264; Theorem 11.40; Lemma 11.105 | Proper geodesic geometric action; uniform Morse constant; properness for rays and lines. |
| 1.2 | Roller, Theorems 2.7–2.8, pp. 18–19; §10, pp. 82–84 | Halfspace separation, distance counts and the identification with edge cuts. |
| 4.1 | Roller, Propositions 10.1–10.2 and Theorem 10.3, pp. 81–82; Nica §4 | Finite cubical nerve, flag links, contractibility; Chepoi independently inaccessible. |
| 4.3 | Roller, Proposition 10.2, pp. 81–82; pinned compact-support and Whitehead theorems | Weak topology and arbitrary dimension retained. |
| 5.1 | Roller §2 and §10; CATZeroSpacesPartII §§7.1, 9.4 | Median convexity derivation checked; metric justification loses completeness, R02. |
| 6.2 | HW, Construction 3.2 through Propositions 3.8–3.10, pp. 15–19; Corollary 3.13 and Proposition 3.14, p. 20 | Condition (3), forced orientation of vacuous walls, nonvacuous maximal-family restriction checked. |
| 6.3 | Nica, Propositions 4.8–4.9 and Corollary 4.10, pp. 305–307; Roller §10 | Principal orientations, separation/injectivity and median generation. |
| 7.1 | Written proof; pinned CW compact-support theorem; CoarseGeometryOfGroupsDictionary §2.2 | Cube orbit counts, finite stabilizers, graph properness and quotient route. |
| 7.2 | Roller, Theorem 11.9, p. 90 | Invariant finite cube, without dimension restriction; asphericity uses §4.3. |
| 7.4 | Roller, §11, pp. 85–90; Theorems 11.5–11.6; Proposition 11.18, p. 94 | Right-coset convention; universal orbit quantifier; finite-generation distinction. |
| 7.5 | Haglund, Theorems 1.4–1.5, p. 3; Definition 4.1, Lemma 4.2, Proposition 5.1, Corollary 5.2, Lemma 6.1, pp. 10–14 | Stable absence of inversions and the reflected-geodesic proof checked. |
| 8.2 | HW, Theorems 5.2 and 5.5, pp. 30–31 | Properness and the conclusion for a cut element; source's unjustified group-wide conclusion is not copied. |
| 8.3 | HW09, Definition 2.1 through Corollary 2.15, pp. 6–10; HW, Theorems 3.30–3.32, p. 26, and 5.7, p. 32 | Countable proper metrics, virtually nilpotent induction, uniform local finiteness and nonvacuous-wall condition. |

For HW Theorem 3.30, its finite-generation hypothesis can be relaxed here to countability: its proof uses only a proper left-invariant metric, a finite bound on representative coset distances, and bounded packing. Those inputs are stated in §8.3. Further source comparisons included NR97 §3's Technical Lemma, Nica Proposition 4.11, CS11 Proposition 3.5 and Theorem 4.1, AGM Definition 5.12 and Lemma 5.13, Agol §6, HW09 Theorem 4.8 and BW Theorem 1.4 with its §2 proof.

The pinned native definitions do not silently provide the new theory. `SimpleGraph.dist` is `(edist).toNat`, hence is zero on unreachable pairs; the median predicate explicitly requires connectedness. `SimplyConnectedSpace` is an equivalence of the fundamental groupoid with `Discrete Unit`, so includes nonemptiness. `ContractibleSpace` is a homotopy equivalence with `Unit`, not merely vanishing homotopy groups. The proof route supplies CW type before using Whitehead.

Additional pinned witnesses: `TauCeti/Combinatorics/Graph/Serre/Between.lean:516` and `:542` prove medians for acyclic graphs/trees, not general median graphs; `TauCeti/Topology/CWComplex/Classical/CompactSupport.lean:71` supplies finite cell support; `TauCeti/AlgebraicTopology/Homotopy/Whitehead.lean:265` supplies the homotopy equivalence; `TauCeti/AlgebraicTopology/EilenbergMacLane/Basic.lean:63` defines asphericity. `TauCeti/Analysis/PositiveDefinite/Kernel/Schoenberg.lean:63` and `:135` supply the two kernel results; `TauCeti/GroupTheory/HaagerupProperty/Basic.lean:54` is the discrete-group definition used here; `TauCeti/GroupTheory/PropertyT/SpecialLinear.lean:835` supplies the negative control. The cellular compression, two-cell attachment and covering-lift declarations named in Layer 0 were opened at their pins as well.

Cross-roadmap prerequisites were resolved at main, or at the supplied open heads for new suppliers. Each entry below is a separate `Needs` citation; ranges are expanded.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.6 | CoarseGeometryOfGroupsDictionary §1.2 | yes | yes | quasi-isometries |
| 0.6 | CoarseGeometryOfGroupsDictionary §1.3 | yes | yes | quasi-geodesics |
| 0.6 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | word metrics |
| 0.6 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | geometric actions |
| 0.6 | CoarseGeometryOfGroupsDictionary §3.1 | yes | yes | hyperbolicity |
| 0.6 | CoarseGeometryOfGroupsDictionary §4.2 | yes | yes | word quasiconvexity |
| 0.7 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | sequential boundary |
| 0.7 | CoarseGeometryOfGroupsDictionary §4.1 | yes | yes | hyperbolic groups |
| 0.7 | CoarseGeometryOfGroupsDictionary §4.2 | yes | yes | finite generation and undistortedness |
| 0.7 | CoarseGeometryOfGroupsDictionary §4.3 | yes | yes | group boundary action |
| 0.7 | CoarseGeometryOfGroupsDictionary §5.1 | yes | yes | convergence action and limit sets |
| 5.1 | CATZeroSpacesPartII §7.1 | yes | only with its completeness hypotheses | complete connected length-space hypotheses; R02 |
| 5.1 | CATZeroSpacesPartII §9.4 | yes | yes | cubical metric comparison and completeness |
| 7.1 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | geometric action definition |
| 7.2 | ClassifyingSpaces Layer 2 | yes | yes | CW K(G,1) and group homology |
| 7.2 | FinitenessAndDualityOfGroups §5.1 | yes | yes | geometric dimension |
| 7.2 | FinitenessAndDualityOfGroups §5.2 | yes | yes | cohomological dimension bound |
| 7.6 | CATZeroSpacesPartII §9.4 | yes | yes | complete finite-dimensional cubical metric |
| 7.6 | CATZeroSpacesPartII §10.1 | yes | yes | translation length and isometry types |
| 7.6 | CATZeroSpacesPartII §10.2 | yes | yes | axes and product decomposition |
| 7.6 | CATZeroSpacesPartII §12.1 | yes | yes | visual boundary via rays |
| 7.6 | CATZeroSpaces §3.3 | yes | yes | nearest-point projection |
| 8.1 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | word metric and Cayley graph |
| 9.1 | CoarseGeometryOfGroupsDictionary §4.2 | yes | yes | quasiconvex subgroup definition |
| 9.2 | CoarseGeometryOfGroupsDictionary §3.2 | yes | yes | boundary and bordification |
| 10.1 | FreeGroupsAndLimitGroups §4.6 | yes | yes | trees and group actions |
| 10.1 | FreeGroupsAndLimitGroups §4.7 | yes | yes | Bass–Serre tree and stabilizers |

Other prose citations resolved: PolyhedralAndCubicalComplexesDictionary §§2.1, 4.1, 5.2, 6.3, 7.1–7.4, 8.1, 9.2; GromovHyperbolicGroups' named layers; RelativelyHyperbolicGroupsAndDehnFilling §12.2; GeometricTopology §7.4; and the five downstream consumer scopes. These do not replace the missing prerequisite edges identified in R03.

Dependency output:

```text
depcheck: 59 roadmaps, 207 edges, 0 problem(s)
```

Section output:

```text
sections: 0 finding(s) against 1089c0262fd1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline coverage: the opening's six groups are hyperplane separation/specialness, median correspondence/contractibility, convexity/local isometries/bounded hulls, wallspace duality, group-action theorems, and hyperbolic cubulation/convex cores. The 19 Lean theorems state the available graph, cube, action, packing and boundary conclusions. The module docstring explicitly identifies the missing hyperplane, local-isometry/universal-cover and constructed dual-complex carriers; it distinguishes the existential Bergeron–Wise conclusion from identification of the dual construction. The general theorems were compared with the elaborated signatures, not just their names.

Downstream use: Sageev cubulation, 6 clauses: nonempty wallspace and finiteness conditions → §6.1; coherent orientations → §6.2 and `Wallspace.IsDualVertex`; median graph → `Wallspace.isMedianGraph_dualGraph`; CAT(0) completion → §4.1; induced action → §6.2; hyperplane/dimension description → §6.2, with R01 required for the numerical dimension clause.

Downstream use: Bergeron–Wise proper cocompact action, 7 clauses: finite generating family and hyperbolicity → CoarseGeometryOfGroupsDictionary §§1.4, 4.1 and §0.7; quasiconvex subgroups → its §4.2; actual walls → §8.1; boundary separation → §9.2; finite choice → §9.3; cocompactness/finite dimension → §9.1; properness → §§8.2, 7.1. `bergeronWise` elaborates with explicit finite generating family, hyperbolicity and wall-separation hypotheses; no additional typeclass hypothesis appeared.

Downstream use: superconvex cores for the virtually-special consumer, 7 clauses: proper cocompact CAT(0) action → §7.1; hyperbolicity and quasiconvexity → §§0.6–0.7; nonempty invariant convex vertex set → §§5.1, 9.4; finitely many subgroup vertex orbits → §§5.4, 9.4; every nearby bi-infinite combinatorial geodesic contained → §9.4; local-isometry quotient for free action → §5.3; Euclidean-geodesic enlargement → CubulatedHyperbolicGroupsAreVirtuallySpecial §2.5 at #7250. The signature of `IsQuasiconvex.exists_superconvex_core` retains all three action hypotheses and quantifies the distance bound after the line, as the statement requires.

Overlap check: read RightAngledArtinGroupsAndSpecialCubeComplexes, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial, PolyhedralAndCubicalComplexesDictionary, RelativelyHyperbolicGroupsAndDehnFilling, CoarseGeometryOfGroupsDictionary, GraphsOfSpaces, FreeGroupsAndLimitGroups; cube carriers/links/NPC theory belong to PolyhedralAndCubicalComplexesDictionary (R03); coarse and boundary vocabulary to CoarseGeometryOfGroupsDictionary; Bass–Serre trees to FreeGroupsAndLimitGroups; graphs-of-spaces gluing to GraphsOfSpaces. CATZeroCubeComplexes owns combinatorial hyperplanes, medians, dual cubulation and convex cores; the other four open roadmaps consume these for specialness, hierarchies, virtual specialness and relative cubulation. GromovHyperbolicGroups owns the repeated Milnor/Morse results (R03).

Source independence: 26 passages compared with 12 sources; no copied expressive passage found. Largest explicit citation share is HW, 34 of 177 source-name citation occurrences in the layer text (grouped locators counted at their named citation). Its contents were compared: the roadmap's median/diagram/hyperplane/completion/convexity layers do not reproduce HW's wallspace/dual/relative-cubulation sequence. The later order is forced by §6.2 needing §4.1 and §8.2 needing §6.2.

Research link: Sageev cubulation and convex cores are inputs to Agol's virtual-specialness theorem (2013) and Agol–Groves–Manning's malnormal special quotient theorem (2016); their introductions and AGM Lemma 5.13 supply this connection. Bergeron–Wise (2012), Theorems 1.4 and 5.3, connect the boundary criterion to hyperbolic 3-manifold groups.

Scope: mainstream mathematics — geometric group theory; Nica, AGT 4 (2004); Niblo–Reeves, GT 1 (1997); Hruska–Wise, GT 13 (2009), Compositio 150 (2014); Bergeron–Wise, AJM 134 (2012); Agol–Groves–Manning, Forum Math. Pi 4 (2016). Venues verified from mastheads and publisher/archive records.

Scope evidence: the targets concern graphs, topology and group actions, not another field's models. Central cubical notions are published in Haglund–Wise, GAFA 17 (2008), verified on the [publisher's article page](https://link.springer.com/article/10.1007/s00039-007-0629-4); rank rigidity is Caprace–Sageev, GAFA 21 (2011), with the journal reference on the [author-deposited record](https://arxiv.org/abs/1005.5687). Bounded packing's venue is confirmed by the [GT masthead](https://msp.org/gt/2009/13-4/gt-v13-n4-p03-p.pdf), and the boundary criterion by the [AJM volume contents](https://www.jstor.org/stable/i23240480). Roller and Haglund's semisimplicity preprint are used alongside this refereed cubical literature, not for contributor-specific notions. None of the cited authors or repository owners matches `kim-em`; no personal mathematics was identified. The lowest layer meets pinned Euclidean, graph, CW, covering and group APIs directly. The research uses are those named above.

## Not verifiable

- Sageev 1995, original hyperplane proofs: DOI landing page returned 403; the expressly cited secondary account in Roller §10 was read.
- Chepoi, main median/cubulation theorem: publisher text was paywalled; Roller and Nica were checked for the route used here.
- Bandelt–Chepoi, §2: AMS DOI landing page returned 403; Roller supplied the checked median-algebra statements.
- Lyndon–Schupp, Chapter V §1, and Wise, disc-diagram reductions: no legal text returned for the former; AMS returned 403 for the latter. The diagram assertions were tested but their primary proofs were not certified.
- Haglund, finite-index graph-product paper, Theorem H/2.28, and Sageev–Wise, convex cores: publisher access unavailable (paywall/403); AGM's quoted uses and the README's separate bounded-hull proof were read.
- Niblo–Reeves 2003, reflection-wall cubulation, and Bożejko–Januszkiewicz–Spatzier 1988: the source service supplied no readable classified text. The Coxeter conventions and inversion declarations were checked at the pins; these primary proofs remain uncertified.
- Published versions were not collated line by line with all preprints; theorem numbering was checked in the versions the README expressly fixes.
- Automated semantic library searches returned service errors; direct object searches and the pinned declarations described above were used instead.

## Source issues

- **Error** in Roller at §11, condition (i) before Proposition 11.1, printed p. 85: the source says proper cutting on one vertex orbit implies it on every orbit; it should be required on every orbit, as the star-times-line example demonstrates; affects nothing.
- **Error** in HW at Remarks 2.2–2.3, printed pp. 7–8: the source says duplicate vacuous walls are allowed in Remark 2.2, whereas condition (3) of Remark 2.3 excludes them; it should reconcile these conventions, either excluding duplicate vacuous walls throughout or exempting them from condition (3); affects nothing.
- **Error** in HW at Remark 5.4, printed p. 31: the source says positivity of wall separation on distinct points makes it a metric; it should also require the triangle inequality, which fails for overlapping walls even with distances 3, 1, 1; affects nothing.
- **Error** in HW at Theorem 5.5, final sentence, printed p. 31: the source says all stabilizers are torsion after imposing a condition on one infinite-order element; it should impose that condition on every infinite-order element; affects nothing.
- **Error** in CS11 at Proposition 3.5, printed p. 14, and Proposition 3.12(iii), p. 17: the source says the essential core embeds equivariantly as a convex cubical subcomplex; it should retain the bounded product factor when that factor has no fixed vertex; affects nothing.
- **Gap** in AGM at Lemma 5.13 and its proof, printed p. 27: the source says the group and universal-cover boundaries agree and obtains a compact orbit core without a compactness hypothesis; it should assume the proper cocompact action needed by that proof; affects nothing.
- **Error** in Agol at §6, opening paragraph, printed p. 8: the source says the union of hyperplanes is locally convex after subdivision; it should use the disjoint union mapping locally isometrically, or individual embedded hyperplanes; affects nothing.
- **Error** in HW09 at Theorem 3.2(1), printed p. 13: the source says local finiteness suffices for bounded packing of hyperplane stabilizers; it should require uniform local finiteness; affects nothing; corrected in print at HW, Theorem 3.32 and the preceding paragraph, printed p. 26 of the cited version.

- **Gap** in BW at the proof of Theorem 1.4, printed p. 4: the source says a boundary-separating subgroup yields a deep complementary Cayley component and open boundary regions; it should justify this passage to an H-wall and its open regions; the roadmap explicitly assumes that wall data; affects nothing.

## For the human reviewers

- none.
