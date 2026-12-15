<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34700#issuecomment-7718726206 -->
Review (claude) of 204585e

Verdict: needs_changes

**Source independence:** 12 passages compared with 8 sources (LR24 §§2.1.1–2.1.3, HW08 Definitions 2.1, 3.1, 3.2, Mun25 Definition 1.1 and §2.2, MN17 §2.1, LW24 Definitions 2.12–2.13, Lin25 Definition 2.5, Hat02 Exercise 23, Lea13 Appendix A), none shared beyond lists of conditions the mathematics forces; largest share HW08, 18 of 82 locators; contents compared with HW08 (§2 background, §3 special complexes, §4 Artin and Coxeter characterisations): independent, HW08's §2 being spread over Layers 4 to 9 and its hyperplanes placed after links, maps and curvature here.

**Research link:** The definitions are those in which Lafont–Ruffoni (2024, special cubulation of strict hyperbolization), Munro (2025, property FW_n of random groups), Linton (2025) and Louder–Wilton (2024, one-relator groups), and Marques–Neves (2017) and Zhou (2020, min–max) state their theorems; this rests on the README's consumers table and on the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The 2-skeleton of `S_Γ` cannot be shown homeomorphic to Tau Ceti's presentation complex, so the route to the headline `π₁(S_Γ, v) ≃* A_Γ` has an unowned step

   In 9.2, "Fundamental group" (lines 1058–1063), the 2-skeleton of `S_Γ` is said to be homeomorphic to `TauCeti.PresentationComplex` of the relators `⁅s, t⁆`, "matching … each square, read counterclockwise from `(0,0)`, with the attaching loop of its relator (`TauCeti.PresentationComplex.attachingLoop`)". An implementer who follows this is stuck at the first step.

   At the pin, `TauCeti.PresentationComplex.attachingLoop w` (file `TauCeti/AlgebraicTopology/ClassifyingSpace/PresentationComplex.lean`) is defined as `Quotient.out` of the homotopy class of loops that corresponds to `w` under `WedgeSum.circleFundamentalGroupMulEquiv`: an arbitrary, unspecified representative. `PresentationComplex R` is `TwoCellAttachment fun r : R => attachingLoop r.val`. Nothing can be proved about that representative beyond its class (it need not traverse the four circles monotonically, or be locally injective), so no homeomorphism from the square, glued along its actual boundary, onto that 2-cell can be constructed. The spaces are homotopy equivalent, not provably homeomorphic, and I found no pinned declaration that compares two-cell attachments along homotopic loops (I searched the two `TwoCellAttachment` files and the three files that use them).

   The smallest change: say that the 2-skeleton of `S_Γ` is homeomorphic to the two-cell attachment (`TauCeti.TwoCellAttachment`) of the wedge of circles along the boundary loops of the squares, loops whose classes are the relators; and add, as an API statement of 9.2 with its own needs, that for any family of loops `γ_r` at the wedge point with class `r` for each `r ∈ R`, `π₁(TwoCellAttachment γ) ≃* PresentedGroup R`, by the argument of `PresentationComplex.fundamentalGroupMulEquiv` (which uses only the classes: `TwoCellAttachment.map_incl_fromPath`, `TwoCellAttachment.surjective_map_incl`, and injectivity through the classifying space). Add `TauCeti.TwoCellAttachment` to the needs line and the supplier contracts. On the instance that refutes the present text (a representative of `⁅s, t⁆` that backtracks), the repaired route asks only for the class of the loop, which is still the relator.

2. **F02** (P2) The sentence of 2.2 on completeness with infinitely many shapes is false for this roadmap's complexes of simplices, and is not what Leary's Theorem A.6 says

   In 2.2, "Cited, not proved here" (lines 274–277): "for complexes of cubes or simplices with infinitely many shapes, completeness holds exactly when there is no infinite ascending chain of cells (Lea13, Theorem A.6, p. 24)". A reader takes this as a criterion for the complexes of simplices of 3.1, whose simplices are arbitrary geodesic simplices.

   It fails there. Take the ray of edges `[v_n, v_(n+1)]` of lengths `2^(−n)`: a 1-dimensional simplicial M_0-complex with infinitely many shapes and no infinite ascending chain of cells (every chain has length at most 2), in which `(v_n)` is Cauchy with no limit. The criterion predicts completeness; the complex is not complete. The same instance is a Check of LengthSpacesAndPointedLimitsDictionary 4.2, whose pseudometric 3.1 here identifies with the string pseudometric. Leary's theorem is narrower: Appendix A (Lea13 lines 1068–1089, p. 24 and the page before) fixes cubical and simplicial complexes in the sense of Bridson–Haefliger I.7.40, every cube of side 1 and every simplex with the all-right spherical metric, and connected; Theorem A.6 is stated for those.

   The smallest change: "for a connected strict complex of unit cubes, or of all-right spherical simplices, of any dimension, d_K is a metric, and it is complete exactly when there is no infinite ascending chain of cells (Lea13, Theorem A.6, p. 24)". The ray above is then outside the statement (its edges are not unit cubes). The use in 7.2 (CAT(0) cube complexes, which are cubical by Lea13, Theorem C.4) is covered. In the same sentence the first clause, on finitely many shapes, needs "connected" as well: two isolated vertices have one shape and `d_K = ∞` between them, which is not a geodesic metric.

3. **F03** (P2) Two statements fail on degenerate complexes under the roadmap's own conventions

   Both are missing hypotheses that will surface as false statements when the signatures are written.

   *The headline `d₂ ≤ d₁ ≤ √n·d₂`* (Summary, line 26, and 7.3, line 863, "when X has dimension at most n"). Take `n = 0` and the cube complex of two 0-cubes `x ≠ y`. No string joins them, so `d₁(x, y) = d₂(x, y) = ∞` by 2.2. The right side is `√0·∞ = 0·∞`, which is `0` in `ℝ≥0∞`, the value type 2.2 chose (`PseudoEMetricSpace`). So the inequality reads `∞ ≤ 0`. For `n ≥ 1` the same pair gives `∞ ≤ √n·∞ = ∞`, true. The smallest change: "for n ≥ 1" in both places (a 0-dimensional complex has dimension at most 1, so nothing is lost).

   *The dimension of a product* (4.1, "Products", lines 505–506: "of dimension dim X + dim Y"). With the convention of 2.1 that the empty complex has dimension 0, take X empty and Y = `[0,1]`: X × Y is empty, of dimension 0, while dim X + dim Y = 0 + 1 = 1. The smallest change: "for nonempty X and Y". The one use, in 7.4 (X × `[0,1]^(n−m)` for a CAT(0), hence nonempty, X), is unaffected.

**Summary.** The design is careful and almost entirely sound: every sampled locator holds, every cited library declaration exists at the pins, the supplier direction is clean and the worked examples (torus, Klein-bottle square, Möbius band, grid complexes) all recompute correctly. Three points need a change before acceptance: the route to `π₁(S_Γ) ≃ A_Γ` in 9.2 asks for a homeomorphism with Tau Ceti's presentation complex that cannot be proved, because that complex is glued along an unspecified representative of each relator; a sentence of 2.2 misstates Leary's completeness theorem and is false for this roadmap's own complexes of simplices; and two statements fail on degenerate complexes under the roadmap's own conventions (the headline `d₁ ≤ √n·d₂` at `n = 0`, and the dimension of a product with an empty factor). There are 3 findings, 8 small corrections and 3 format notes.

## C01 — ClassifyingSpaces does not build classifying spaces of right-angled Artin groups

"Downstream consumers" (lines 1167–1168) says ClassifyingSpaces "builds classifying spaces of right-angled Artin groups from cube complexes". On main, `TauCetiRoadmap/ClassifyingSpaces/README.md` (its downstream-consumers list, line 911) names "a right-angled Artin group from a cube complex" as an example of a geometric `K(G, 1)` that is *not* one of its pinned models, whose user consumes its Layer 2. Reword: "a roadmap computing the homology of right-angled Artin groups from `S_Γ` would cite 9.1 and 9.2 here and ClassifyingSpaces Layer 2". The `consumers` entry of `design/plan.json` carries the same wording.

## C02 — Tau Ceti already has Artin–Tits groups, and 9.1 does not say how `A_Γ` relates to them

`TauCeti.ArtinGroup M` (file `TauCeti/GroupTheory/Coxeter/Artin.lean`) is `PresentedGroup (artinRelationsSet M)` for a Coxeter matrix `M` on any index type; its relator for an entry 2 is `s t (t s)⁻¹`, which is `⁅s, t⁆` or its inverse, and it is trivial for the entry 0. So `A_Γ` is the Artin–Tits group of the matrix with entry 2 on the edges of Γ and 0 elsewhere off the diagonal. 9.1 defines `A_Γ` afresh without mentioning it. Keeping the commutator presentation is reasonable (it matches the sources and the squares of `S_Γ`); add the agreement as an API bullet or a Check and list `TauCeti.ArtinGroup` under "Compared, not consumed", so a reader does not find two unrelated definitions.

## C03 — Coverings of graphs in 6.1 are not compared with Mathlib's coverings of quivers

Mathlib has `Prefunctor.IsCovering` (file `Mathlib/Combinatorics/Quiver/Covering.lean`): a prefunctor bijective on stars and costars. A covering of Serre graphs in the sense of 6.1 is a morphism whose map of darts is bijective on stars (costars follow by reversal). Add the comparison as an API bullet or a Check, so the definition is seen to agree with the library's notion; I found no named notion of immersion of Serre graphs at the pin, so that definition is this roadmap's.

## C04 — `Lk(σ, K)` as defined in 5.1 has an empty "cell" for each `C_λ` that is itself mapped onto σ

5.1 (lines 585–586) takes "one cell `Lk(F, C_λ)` for each pair (λ, F) with F a face of C_λ and p(F) = σ", and the API then notes that `Lk(C, C)` is empty. The cells of a complex (1.2, 2.1) are nonempty, so the pairs with `F = C_λ` must be left out: "for each pair (λ, F) with F a proper face of C_λ". For a 0-cube that is an isolated vertex, the present text gives a complex with one empty cell rather than the empty complex.

## C05 — The carrier of 8.1 is not the carrier of the two sources cited for it

8.1 defines `N(H)` as the union of the cubes having a midcube in H and cites HW08, Definitions 2.2–2.3 and 3.1, and Mun25, §2.2. In HW08 (Definition 3.1, p. 9; HW08 line 367) `N(S)` is the open cubical neighbourhood, the union of the open cubes meeting S; in Mun25 (§2.2, p. 8; Mun25 lines 330–333) the carrier is the immersion `H × [−1,1] → X`, which is an embedding only for CAT(0) X. Say in one clause that the carrier here is the image of Munro's immersion, the closure of Haglund–Wise's neighbourhood.

## C06 — "The 1-dimensional cube complexes are the Serre graphs" and the 2-dimensional analogue need "at most", and the second is not a bijection

4.1, "Low dimensions" (lines 510–513). A graph without edges is a cube complex of dimension 0, and a polygonal complex without faces has dimension at most 1, so both sentences should read "of dimension at most 1" and "at most 2". The passage from a square to a face chooses a starting corner and a direction, and the text fixes them ("counterclockwise from the corner `(0,0)`"), so each cube complex gives one polygonal complex while a polygonal complex with 4-sided faces is one of eight per face giving the same cube complex: say "correspond to", not "are".

## C07 — The first API statement of 9.3 holds by unfolding the definitions

"Special is nonpositively curved and A-special, and special implies HW-special" (line 1091) restates the definitions of the paragraph above, so as a target it asks an implementer for nothing. Mark it as a sanity check of the three definitions, or replace it by a statement with content, for example that a nonpositively curved complex all of whose hyperplanes are two-sided is special exactly when it is HW-special.

## C08 — The metric theory is assigned to "a second part of this roadmap", which exists nowhere

The Summary (line 35) and "Not treated here" (lines 1224–1228) leave Bridson's theorem, the link condition and Sageev's construction to a second part; no such roadmap is on main, in an open pull request or on the board. Say that these are outside this roadmap and that no roadmap owns them at present, and name what such a roadmap would need that nobody states yet (the CAT(0) property of the ℓ² metric rests on CATZeroSpaces, which has no polyhedral complexes).

## N01 — Lea13 locators for "cubical" against "cube" complexes

4.1 cites "Lea13, introduction" for Leary's cubical complexes. The comparison is announced in the introduction (p. 4) but made in Appendix C (p. 29), and the definition is deferred, in Appendix A, to Bridson–Haefliger I.7.40. Cite Appendix C, and say that the definition is Bridson–Haefliger's as Leary uses it.

## N02 — LR24, Lemma 2.2 is cited in 7.2 for the definition of a CAT(0) cube complex

That lemma (p. 14) is the link condition for cubical complexes: it supports the remark of 7.1, not the definition of 7.2, for which HW08, Definition 2.1 and Mun25, §2.2 suffice.

## N03 — The manifest records a work the README does not cite

`sources.toml` has an entry `LW25` (Li–Wang), with the note that it was read only to test a census claim. It is harmless; a reader of the manifest may wonder where it is used.

## Questions for the author

- 4.1 says a strict cube complex is a cubical complex "in Leary's sense". Leary takes the definition from Bridson–Haefliger I.7.40 (3), which I could not read (uncertified). Is strictness as defined in 2.1 (regular, and two cells meet in one common face or not at all) exactly that definition, including for two cubes sharing all their vertices?
- 6.2 allows a combinatorial map to reverse the direction of a face; LW24's morphisms of complexes preserve the orientation of the cycles of faces. Is the degree of LW24, Definition 2.13 meant to be compared only for direction-preserving maps?

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no gap token or "must provide" line, no algorithm, no machine path, no pull-request number. The plan declares no supplier addition and none is needed. Dependency check output:

    candidate: PolyhedralAndCubicalComplexesDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 27 roadmaps, 113 edges, 0 problem(s)

**Elaboration.** Not available: this lane does not elaborate, and a design has no `Suggested.lean`. Headline theorems (Summary): length structure; subdivision, Hausdorffness and CW structure; Salvetti complexes; cubical metrics; FW_(n+1) ⇒ FW_n. None of their carriers (polyhedral complexes, cube complexes) exists at the pins, so each needs this roadmap's own definitions; the package stage decides what is statable.

**Sources: the seeded sample, read at the locators (15 targets, 12 sources).**

- 1.1, 1.2, 2.1, 2.2, 3.2, 5.1: LR24 §2.1.1 (p. 12, line 559), §2.1.2 (p. 13, lines 569–593), §2.1.3 (pp. 13–14, lines 603–626), §2.1.4 and Lemma 2.2 (p. 14, lines 627–653); the definition of special and virtually compact special (p. 2, lines 88–91). All hold; the README says correctly that LR24's cell complexes are the strict ones.
- 3.1, 3.2, 3.3: Hat02 §2.1, pp. 103–104 (Δ-complexes; the cyclic identification, line 4486, p. 104); Exercise 23, p. 133 (line 5779). Mun25 §2.2, p. 7 (simplicial complexes among simplex complexes, lines 303–304).
- 4.1, 5.2, 7.2: HW08 Definition 2.1, p. 4 (lines 153–169); Mun25 §2.2, pp. 7–8 (lines 291–322).
- 4.2: MN17 §2.1, pp. 5–6 (lines 216–232); Zho20 Appendix A, p. 37 (lines 1660–1675), including the distance `3^k Σ|xᵢ − yᵢ|` used in 7.3.
- 6.1: Lin25 §2, p. 5 (line 205); LW24 Definition 2.3, p. 7 (line 263). 6.2 (read because 6.3 depends on its vocabulary): LW24 Definitions 2.6, 2.8, 2.10, 2.12, 2.13 and Remark 2.14 (pp. 8–10); Lin25 Definitions 2.4–2.5, p. 7; JZL25 §2.4, p. 9.
- 6.3: HW08 Definition 2.9 (p. 6) and Remark 2.10 (p. 7); LR24 §2.1.2 (combinatorial maps).
- 7.4: Mun25 Definition 1.1, p. 2 (lines 62–66) and FW_1 = FA (line 69); Lea13 Theorem B.11, p. 29 (line 1314) and Theorem C.4, p. 31 (line 1377).
- 9.2: Cha07 §2.6 and footnote, p. 9 (lines 334–354), Theorem 2.6, p. 10 (line 358); HW08 Definition 2.12, pp. 7–8, with "Γ need not be finite" (line 303).
- 9.3: HW08 Definition 3.1 (pp. 9–10, lines 352–407), Definition 3.2 (p. 10, lines 408–422: A-special, C-special and special exactly as the README's A-special, C-special and HW-special), Example 3.3 (pp. 10–11), Theorem 4.2 (p. 16, line 667: A-special ⇔ immersion to the Artin complex that is a local isometry on 2-skeleta), Theorem 1.1 (p. 2).
- 9.4: LR24 p. 2; Lin25 Theorem 7.2, stated on p. 2 (line 52).
- Also read: Lea13 Theorem A.6 (p. 24), Definition B.2 (p. 25), Theorem B.8 (p. 28), Corollary C.11 (p. 33); Cha07 §2.1 (p. 4), §2.4 (pp. 7–8); OS24 p. 12 (graph products) and the introduction (`A_L`).
- Author-flagged as unverified: only `bridson-haefliger` (uncertified, settled); every use of it is a remark, as the manifest says.

**Library declarations opened at the pins (file; all exist under the names the README gives).** Tau Ceti: `riemannianEDist_sphere` with `hn : n ≠ 0` (`Geometry/Manifold/Riemannian/Sphere/Distance.lean`); `IsLengthSpace` on a `PseudoEMetricSpace`, `IsLengthSpace.of_exists_eVariationOn_lt` (`Topology/MetricSpace/Length.lean`); `IsPolyhedralFace` (nonempty and exposed) and `FinitePolyhedralComplex` with its `inter_face` field (`Geometry/Convex/PolyhedralComplex/Basic.lean`); `Set.Finite.isConvexPolyhedron_convexHull`, `isConvexPolyhedron_and_isBounded_iff_convexHull` (`Analysis/Convex/Polyhedron/MinkowskiWeyl.lean`); `IsExposed.trans_of_isConvexPolyhedron`, `IsConvexPolyhedron.finite_setOf_isExposed` (`…/Polyhedron/Face.lean`); `AbstractSimplicialComplex.Realization`, `faceInclusion`, `isQuotientMap_sigma_faceInclusion`, `standardGeometricComplex`, `instT2SpaceRealization` (`AlgebraicTopology/SimplicialComplex/Realization/Basic.lean`); `realizationCWComplex`, under `[LinearOrder ι]` (`…/Realization/CWComplex/Basic.lean`); `AbstractSimplicialComplex.restrict`, `AbstractSimplicialComplex.join`, `PreAbstractSimplicialComplex.link`, `TauCeti.PreAbstractSimplicialComplex.barycentricSubdivision`; `TauCeti.ripsComplex` (a `PreAbstractSimplicialComplex`; faces nonempty with pairwise distances `≤ 2r`, hence none for `r < 0`, as the Check of 3.4 says); `exists_path_homotopic_skeletonLT`, `exists_homotopicRel_skeletonLT_finrank` (`Topology/CWComplex/Classical/Skeleton/Compression.lean`); `simplyConnectedSpace_prod_iff`; `AddCircle.fundamentalGroupMulEquiv`; `PresentationComplex`, `attachingLoop`, `fundamentalGroupMulEquiv` (see R01); `SerreGraph` (with `rev_ne`), `SerreGraph.Hom`, `Iso`, `rose`, `segment`, `dist` (ℕ-valued, 0 with no path, as the contract says), `Path.IsCyclicallyReduced`; `StallingsGraph`, `IsFolded`, `toRose`; `PolygonalComplex` (faces with at least one side), `Corner`, `cornerEnds`, `facePath`, `vertexLink`; `TauCeti.hyperboloid` in `ℝ × E`, with no distance in its file. Mathlib: `AbstractSimplicialComplex` (every singleton a face), `Topology.CWComplex` (no `T2Space` field; the closedness lemmas assume it), `gaugeRescaleHomeomorph`, `Topology.IsQuotientMap.continuous_lift_prod_left/right`, `SimplyConnectedSpace` (nonempty), `FundamentalGroup.fundamentalGroupMulEquivOfPath`, `PresentedGroup.toGroup`, `Subgroup.normalClosure`, `Monoid.Coprod`, `Subgroup.FiniteIndex`, `SimpleGraph.IsClique`, `PointedCone`, `IsExposed`, `intrinsicInterior`, `Dilation`, `Real.arcosh`, `eVariationOn`, `round`, `connectedComponent`, `commutatorElement_def` (`⁅g₁, g₂⁆ = g₁ g₂ g₁⁻¹ g₂⁻¹`, as in Conventions).

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open new-roadmap pull request, earlier in the order) | yes: `Rescaled c X`, metric `c·d`, dilation of ratio c | used for κ ≠ 0 |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 3.1 | yes | yes: `AngleSphere n` a metric space for every n, S⁰ of diameter π | an API bullet of 3.1 there |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes (main) | yes: `hyperboloid n` in `Fin (n+1) → ℝ`, `hyperbolicDist`, "d is a metric on ℍⁿ", comparison with the Riemannian model | n = 0 gives one point, as 1.1 says |
| 2.2 (Check) | LengthSpacesAndPointedLimitsDictionary 4.2 | yes | yes: two vertices joined by paths of length `2/n` at distance 0 | Check only |
| 3.1 | LengthSpacesAndPointedLimitsDictionary 4.1, 4.2 | yes | yes: flat metrics given by edge lengths; `d_g` as infimum of simplexwise C¹ lengths | comparison |
| 7.2 (remark) | CATZeroSpaces | yes (main) | names the CAT(0) notion only | not consumed |
| Scope | ConeComplexesAndSubdivisions 9.1 | yes (main) | yes: lattice polytopal complexes | compared |
| Scope | CombinatorialHeegaardFloer 4.1 | yes (main) | yes: sublevel complexes of lattice cubes | compared |
| Scope | ReductiveGroups Layer 11 | yes (main) | yes: Salvetti complex of an arrangement | compared |
| Consumers | GeometricTopology 7.4 | yes (main) | yes: Agol's theorems stated, special cube complexes left to later roadmaps | |
| Consumers | ClassifyingSpaces | yes (main) | no: see C01 | |
| Scope | CoarseGeometryOfGroupsDictionary | yes (board package, accepted design, earlier in the order) | yes: Gromov hyperbolic spaces (3.1), geometric actions (2.2) | not consumed |

**Adversarial pass (computed values).**

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 dilation ratio `√(κ/κ′)` | κ = 1, κ′ = 4, `e₁, e₂` | `d₁ = π/2`, `d₄ = π/4 = (1/2)·π/2`; `√(1/4) = 1/2` | holds | none |
| 1.1 n = 0 | κ = 1, 0, −1 | two points at π; one point; `{x₀² = 1, x₀ > 0}` one point | holds | none |
| 1.1 hyperbolic Check | `(cosh t, sinh t)`, κ = −1, −4 | `arcosh(cosh t) = |t|`; `|t|/2` | holds | none |
| 1.2 cell of three collinear points on S² | θ < π/2 | hull a chordal triangle; normalisation the arc of length 2θ, 2 vertices | holds | none |
| 1.2 octant | `e₁, e₂, e₃` | 3 + 3 + 1 = 7 faces, edges π/2 | holds | none |
| 2.1 conditions (a), (b) | one-square torus; folded-edge triangle; one-vertex circle | (a) holds; (a) fails (open edge 2-to-1), (b) holds; (a) holds | as stated | none |
| 2.1 uniqueness of h | two candidates h₁, h₂ | `h₂⁻¹h₁` fixes p, identity on relint by (a) | holds | none |
| 2.2 string pseudometric | square boundary; torus; edges 1/n; fan | 2 (not √2); √2/2 and 1/2; 0 between distinct points; U open, contains no ball | holds | none |
| 2.2 cited completeness | ray with edges `2^(−n)` | no ascending chain; `(v_n)` Cauchy, no limit | **fails** | R02 |
| 3.1 simplicial ⇔ strict | one-vertex circle; two edges on two vertices; boundary of triangle | not regular and not simplicial; same vertex set and meet in two points; both hold | holds | none |
| 3.1 cyclic triangle | orders on `v₀, v₁, v₂` | `v₀<v₁ ⇒ v₁<v₂ ⇒ v₂<v₀` | no Δ-structure, as stated | none |
| 3.2 K″ simplicial | one-vertex circle | K′: 2 vertices, 2 edges, same ends (not simplicial); K″: 4-cycle | holds | none |
| 3.2 counts | triangle | 7 − 12 + 6 = 1 | holds | none |
| 3.4 Rips | r < 0, singleton | `0 ≤ 2r` false: no faces | holds | none |
| 4.1 product dimension | X = ∅, Y = `[0,1]` | 0 against 0 + 1 | **fails** | R03 |
| 4.1 product topology | Y finite | `p_X × id` quotient as Y is compact Hausdorff; `id × p_Y` quotient as `⊔C_λ` is locally compact | holds | none |
| 4.2 counts | I(2, 1) | 16, 24, 9; χ = 1; formula `C(2,1)·3·4 = 24` | holds | none |
| 4.2 nearest vertex | 4/9, 5/9; tie equation | 4/9 → 1/3 → 0 and → 0; 5/9 → 2/3 → 1 and → 1; `2a = (2b+1)3^(i−j)` even = odd | holds | none |
| 5.1 link with κ > 0 | arc `e₁`–`(e₁+e₂)/√2`, F = `{e₁}` | T = half-plane `x₂ ≥ 0`, N = `ℝe₂`, link `{e₂}`; cone over arc meets N in 0 | holds | none |
| 5.1 `Lk(C, C)` | isolated vertex | empty set listed as a cell | slip | C04 |
| 5.2 links | torus; two squares on two edges; `∂[0,1]³` | 4-cycle a, b, ā, b̄; bigon; empty triangle | holds | none |
| 6.2 branched immersion not immersion | 2-cycle with a 2-gon over a loop with a 1-gon | germs 2 → 2 injective, corners 1 → 1, degree 2 | holds | none |
| 7.3 `d₁ ≤ √n·d₂` | n = 0, two 0-cubes; n = 1, same | `∞ ≤ 0·∞ = 0`; `∞ ≤ ∞` | **fails at n = 0** | R03 |
| 7.3 no uniform constant | corners of `[0,1]^n` in the chain | `d₁ = n`, `d₂ = √n` | holds | none |
| 7.4 FW_(n+1) ⇒ FW_n | X of dimension m ≤ n | `X × [0,1]^(n−m)` of dimension n (X nonempty), fixed point projects | holds | none |
| 7.4 FW_0 | 0-dimensional CAT(0) | connected, so one point | holds | none |
| 8.2 Klein-bottle square `a b a b⁻¹` | corners | link edges a–b, b–ā, ā–b̄, b̄–a; `a ∥ ā` (one-sided), `b ∥ b` (two-sided); a, ā not adjacent | holds | none |
| 8.2 Möbius band | corners | links b, s, t̄ and b̄, s̄, t; `s ∥ s̄`; walls `{b, t}`, `{b̄, t̄}`; osculation at (u; b, t̄) indirect | holds | none |
| 9.1 one relator per edge | `⁅t, s⁆` | `(s t s⁻¹ t⁻¹)⁻¹ = t s t⁻¹ s⁻¹` | holds | none |
| 9.2 link of `S_Γ` | one edge; triangle | 4-cycle `s⁺, t⁺, s⁻, t⁻`; octahedron boundary | holds | none |
| 9.2 route to π₁ | a backtracking representative of `⁅s, t⁆` | same class, different loop; no homeomorphism derivable | **unowned step** | R01 |
| 9.3 graphs special | one edge e | oriented wall `{e}`, `e ≠ ē`; no two distinct edges in one oriented wall | holds | none |
| 9.4 Klein bottle group | `⟨a, b² ⟩` | `b a b⁻¹ = a⁻¹`, `b²` central, index 2, `≅ ℤ²` | holds | none |

**Downstream use.**

- Downstream use: "G is virtually compact special" (LR24, p. 2, the conclusion of its main theorem; README consumers table), 6 clauses: finite-index subgroup → Mathlib `Subgroup.FiniteIndex`; isomorphic to a fundamental group → Mathlib `FundamentalGroup`, weak topology of 2.2; of a finite complex → 2.1; cube complex → 4.1; special → 9.3 (through 7.1, 8.1, 8.2); nonempty and connected → 9.4. LR24 defines special by a local isometry to a Salvetti complex; the README's hyperplane definition agrees with it only through HW08, Theorem 4.2, which 9.3 cites and does not prove, and says so.
- Downstream use: "G has property FW_n" (Mun25, Definition 1.1), 5 clauses: group → Mathlib; cubical action → 7.4 (homomorphism to the automorphism group of 6.3); dimension n → 2.1; CAT(0) cube complex → 7.2; fixed point of the space → 7.4.
- Downstream use: "G acts cocompactly on a CAT(0) cubical complex by cubical isometries" (LR24, Theorem 1.1), 4 clauses: cubical complex → strict cube complex, 4.1 and 2.1; CAT(0) → 7.2; action by automorphisms → 7.4; cocompact → CoarseGeometryOfGroupsDictionary 2.1, stated there for actions on topological spaces, which fits the weak topology.

**Duplication audit.** Searched the roadmaps on main and at the open heads, and the pinned libraries, by object: polyhedral complexes of constant curvature, the string pseudometric, Δ-complex structures, flag and clique complexes, cube complexes, midcubes and hyperplanes, immersions of graphs and of 2-complexes, property FW, right-angled Artin groups, Salvetti complexes of graphs, special cube complexes. No roadmap states any of them (the hits are the lattice polytopal complexes, the Khovanov cube of resolutions, the Salvetti complex of an arrangement and the flag complex of a generalized map, all different objects, and the first three are listed under "Compared, not consumed"). LengthSpacesAndPointedLimitsDictionary says in its own scope that M_κ-polyhedral complexes and cube complexes are not treated there. In the libraries: `TauCeti.ArtinGroup` (C02) and Mathlib `Prefunctor.IsCovering` (C03) are the two overlaps. The overlap report lists no other pull request changing this roadmap, no dropped id and no revision-only id.

Overlap check: read FreeGroupsAndLimitGroups, GraphsOfSpaces, TeichmullerGeometry, LengthSpacesAndPointedLimitsDictionary and PlanarTopology; Serre and Stallings graphs are owned by FreeGroupsAndLimitGroups Layer 2 and used here through Tau Ceti, with immersions and coverings of them owned here; piecewise Riemannian simplicial complexes are owned by LengthSpacesAndPointedLimitsDictionary Layer 4 and compared in 3.1; nothing else shared.

**Organisation.** Nine layers named by their mathematics; no sentence says the roadmap follows a source. The order is forced by the dependency lines (2 needs 1; 3 needs 2; 4 needs 2 and 3.3; 5 needs 4 and 3.1; 6.3 needs 5.2; 7 needs 5, 6.3; 8 needs 4, 5.2; 9 needs 7, 8).

Source independence: 12 passages compared with 8 sources (LR24 §§2.1.1–2.1.3, HW08 Definitions 2.1, 3.1, 3.2, Mun25 Definition 1.1 and §2.2, MN17 §2.1, LW24 Definitions 2.12–2.13, Lin25 Definition 2.5, Hat02 Exercise 23, Lea13 Appendix A), none shared beyond lists of conditions the mathematics forces; largest share HW08, 18 of 82 locators; contents compared with HW08 (§2 background, §3 special complexes, §4 Artin and Coxeter characterisations): independent, HW08's §2 being spread over Layers 4 to 9 and its hyperplanes placed after links, maps and curvature here.

Research link: The definitions are those in which Lafont–Ruffoni (2024, special cubulation of strict hyperbolization), Munro (2025, property FW_n of random groups), Linton (2025) and Louder–Wilton (2024, one-relator groups), and Marques–Neves (2017) and Zhou (2020, min–max) state their theorems; this rests on the README's consumers table and on the sources read.

## Not verifiable

- Bridson–Haefliger, Definition I.7.37, Theorems I.7.50 and II.5.20: paywalled and recorded as uncertified; every use is a remark, and each was checked only against the open source that quotes it (LR24 §2.1.2 and §2.1.4, Lea13 Theorem B.8).
- The published versions of the journal articles: locators are those of the arXiv versions and of the authors' preprint of HW08, as the manifest states; numbering was not compared with the journals.
- Ownership against open pull requests was checked through the search over their heads and by reading LengthSpacesAndPointedLimitsDictionary; the other open folders were not read in full.

## Source issues

- **Misprint** in Zho20 at Appendix A, p. 37: the source says the distance on the vertices of I(m, k) is `3^k` times a sum of coordinate differences over i from 1 to k; it should be over i from 1 to m; affects nothing.
- **Misprint** in Zho20 at Appendix A, p. 37: the source says the nearest-vertex map is named with indices k, l and then evaluated under the name with indices i, j; it should be one pair of indices; affects nothing.

## For the human reviewers

- Licence: HW08 is read from the first author's page as a corrected preprint (manifest, `HW08`); its numbering, not the journal's, is what the README cites.
- Not tested: the wording and arrangement were not compared with Bridson–Haefliger (5 of 82 locators, uncertified), the standard text for Layers 1, 2 and 5.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "204585e4c2f5f0e6ede7dba979d8a891add2e9f4", "job": "REV-DESIGN-PolyhedralAndCubicalComplexesDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
