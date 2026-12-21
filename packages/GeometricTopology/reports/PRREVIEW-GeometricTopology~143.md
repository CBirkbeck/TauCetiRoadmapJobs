# Review of GeometricTopology (pull request #7657 at 48c0e2a)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 30 changed lines since `8c9484b`. The review covers the new §1.6a, the §1.6 gluing sentence it restates, the dependency and section checks, and the elaboration of `Suggested.lean`. Changes are needed for one finding: the opening hypothesis of §1.6a lets `|K|` carry any PL atlas, under which the simplicial-neighbourhood construction gives no PL collar, and the section relies on §11.3 (the triangulation's PL structure and the boundary subcomplex) without citing it. There are also seven small corrections (among them a Check whose concentric square holds only for a special choice of derived points, and an undefined "standard half pair") and three format notes, none blocking. The humans decide whether the reserved smooth-collar project named in the description overlaps §1.6a's PL gluing.

## R01 (P2) — §1.6a does not say which PL structure `|K|` carries, and it rests on §11.3 for that structure and for the boundary subcomplex without citing it

The hypothesis at line 718 ("a finite simplicial complex whose realization is a compact PL `n`-manifold with boundary") is read under §1.6's definition, a charted space with some PL atlas. Under that reading an implementer formalises it with an arbitrary atlas on `|K|`. The route the paragraph gives then fails, and the theorem needs the triangulation of compact PL manifolds of §11.3 rather than the simplicial-neighbourhood argument. To see the failure, pull §11.3's atlas back along a homeomorphism of `|K|` that is the identity near `∂|K|` and bends one frontier edge of the second-derived simplicial neighbourhood `N` into a smooth curve. Every hypothesis of the paragraph still holds, but `N` is no longer a subpolyhedron for the new atlas, so it is the image of no PL collar. Second, "the boundary subcomplex" is defined only in §11.3 (line 10475: the faces whose links are combinatorial balls). That definition presupposes a combinatorial manifold, and that `∂|K|` is its realization is a §11.3 target. The *Needs:* line (line 733) cites §§1.6, 11.1 and 11.1a but not §11.3. At the pin the triangulation's PL structure exists only as an existential: `PreAbstractSimplicialComplex.IsCombinatorialManifold.exists_chartedSpace_euclideanHalfSpace_hasGroupoid_PLGroupoid` (`CombinatorialManifold/PL.lean`) gives `∃ C : ChartedSpace …`. So the README has to name the structure by a property.

Repair: "Let `K` be a finite combinatorial `n`-manifold, `n ≥ 1`, and give `|K|` the PL structure of §11.3, whose charts on closed vertex stars are PL in the coordinates of `ι → ℝ`; its boundary is the realization of the boundary subcomplex (§11.3)." Then add §11.3 to the *Needs:* line. This creates no cycle, since §11.3 needs only §1.6 and §11.1.

## C01 — The first Check's concentric square depends on the choice of derived points; with barycentres the inner frontier is not a square

Take the two-triangle square with its diagonal from `(0, 0)` to `(1, 1)`, and its barycentric second derived subdivision. The frontier of the simplicial neighbourhood of the boundary passes through `(1/4, 1/4)`, the barycentre of the half-diagonal at `(0, 0)`. It also passes through `(7/12, 1/6)`, the barycentre of the edge from the midpoint `(1/2, 0)` to the centroid `(2/3, 1/3)`. These points lie at distances `1/4` and `1/6` from the boundary, but every point of a concentric square lies at one distance. Derived points chosen on `∂[ε, 1 − ε]²` do give the square (lines 738–740). Either say "for a suitable choice of derived points", or replace the Check by one that tests the word "second". In the first derived subdivision every triangle has a vertex of `K`, and all four lie on the boundary. So the simplicial neighbourhood of the boundary there is the whole square, a disc and not a collar.

## C02 — The second Check follows from the defining condition and cannot fail

If `c⁻¹(|L|) = ∂|L| × [0, 1]`, then `c` maps `∂|L| × [0, 1]` into `|L|`, with image `c(∂|K| × [0, 1]) ∩ |L|`, a neighbourhood of `∂|L|` in `|L|`; that is the Check (lines 741–742). A negative control would test the hypothesis instead. Take the polygonal arc in the unit disc from `(−1/2, 0)` through `(0, −1)` to `(1/2, 0)`. It meets the boundary circle at `(0, −1)`, which is not an endpoint, and no collar has `c⁻¹(|L|) = ∂|L| × [0, 1]`, since `c((0, −1), 0) = (0, −1)` lies in `|L|`.

## C03 — "The standard half pair" is defined nowhere on this head

§2.1 defines only the sphere pair at interior points (line 1080). §2.1a of the open pull request #7658 defines a "half pair", but this text neither cites that section nor names it as a dependency. The pair at a point `x ∈ ∂|L|` is a proper ball pair `(D, E)`: `D` is the link of `x` in `|K|`, an `(n − 1)`-ball, and `E`, the link in `|L|`, satisfies `E ∩ ∂D = ∂E`. Would you define it in place, as PL homeomorphic to the link pair of `0` in `(ℝ^(n−1) × [0, ∞), ℝ^(k−1) × [0, ∞))` with `k = dim |L|`? Note that a proper face of a simplex lies in the simplex's boundary, so a face pair is not this pair.

## C04 — The marked form carries no locator

The collar itself carries Rourke–Sanderson locators (line 722). The marked version, with `c⁻¹(|L|) = ∂|L| × [0, 1]` (lines 723–725), has neither a locator nor a route. Give the locator for collars of proper pairs, or a route. One route would be: with `L` full, the second-derived neighbourhood of `∂K` meets `|L|` in the second-derived neighbourhood of `∂L`, and the standard link pairs along `∂|L|` give the product structure of the pair.

## C05 — §1.6 still lists the gluing as its own target, so it is now stated twice, and §1.6a needs it through §1.6

§1.6 (lines 653–655) still reads "Prove what it lacks: that gluing along a PL homeomorphism of boundaries with PL collars produces a PL manifold". §1.6a (lines 727–731) states the same theorem, and its *Needs:* line cites §1.6. The description says that the paragraph states §1.6's target in detail; the README does not say so. Someone scheduling from the *Needs:* lines therefore sees the gluing twice, the second copy waiting on the first. One fix is a sentence in §1.6a: "This is the gluing target of §1.6, stated in full." Another is "(stated in §1.6a)" after §1.6's sentence; that changes §1.6's fingerprint and needs an `editorial` record.

## C06 — "Existence of collars is the first paragraph" covers only realizations of finite combinatorial manifolds

The gluing paragraph takes arbitrary compact PL manifolds `M₁`, `M₂` (line 727). Collars of their boundaries follow from the first paragraph only through §11.3's converse, that every compact PL manifold is PL homeomorphic to the realization of a combinatorial manifold (lines 10476–10477). Would you add "transported along §11.3's triangulation of compact PL manifolds" to the sentence at lines 730–731?

## C07 — The gluing statement does not fix a common dimension

Take `B₁ = B₂ = ∅`, the empty union of boundary components, with `M₁ = [0, 1]` and `M₂ = [0, 1]²`. The pushout is the disjoint union, which is not a PL manifold on one model. Add "of the same dimension `n`" at line 727.

## N01 — The *Needs:* line names Tau Ceti files, not declarations, and the supplier contracts list neither

Name `TauCeti.IsCollar.glueHomeomorph` (the signed cylinder of the seam of a pushout of two collared maps), `TauCeti.hasGroupoid_PLGroupoid_boundary` and `TauCeti.isPLMap_subtypeVal_boundary`, and add the first to **Boundaries and collars** under `### From Tau Ceti`.

## N02 — The Layer 1 bullet of `## Scope and ownership` does not mention §1.6a

It lists "PL manifolds through charts (Layer 1.6)" (line 10768). Add PL collars, the marked collar and gluing with supplied collars (Layer 1.6a).

## N03 — The PL structure on `[0, 1]` has no provider at the pin

"PL embedding `c : ∂|K| × [0, 1] → |K|`" needs `[0, 1]` as a PL manifold, but Tau Ceti has no `PLGroupoid (𝓡∂ 1)` structure on Mathlib's `instIccChartedSpace`. Either add one line that Mathlib's interval charts are PL-compatible, or state the collar on `|orderedProd ∂K Δ¹|` with §11.1's `orderedProdRealizationHomeomorph`.

## Questions for the author

- The description says that Dorn–Douglas, *Framed combinatorial topology* (arXiv:2112.14700), uses these results when it compares its constructions with PL geometry. Which statement of that text uses them? A search of the arXiv v1 text finds no collar, regular or simplicial neighbourhood, or derived subdivision. Its PL comparison goes through shellability (Corollary 3.36), and its one collar-like gluing, the critical regions of Construction 4.90 (printed p. 175), is topological. The scope of §1.6a rests on Rourke–Sanderson either way.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.6a collar of `∂\|K\|` | n = 0; Δ¹; two-triangle square | n = 0: `∂ = ∅`, empty collar; Δ¹: neighbourhood `[0, 1/4]` of `0`; square: second-derived neighbourhood an annulus | true for the triangulation's structure | R01 |
| §1.6a collar, arbitrary PL atlas on `\|K\|` | atlas pulled back along a homeomorphism bending a frontier edge | `N` not a subpolyhedron for the new atlas; no PL collar has image `N` | route fails | R01 |
| §1.6a marked collar | `L = ∅`; `L = K`; closed `L` in interior; disc and diameter; V-arc touching `∂D` | ∅ and `K`: trivial; interior: thin collar avoids `L`; diameter: two end collars; V-arc: `(0,−1) ∈ \|L\| ∩ ∂D`, not in `∂\|L\|` | true; neatness needed | C03, C04 |
| §1.6a gluing | `[0,1] ∪_{1} [0,1]`; two discs along `S¹`; disc and annulus; `B = ∅` with dims 1 and 2 | `[0,2]`; `S²`; disc; disjoint union of different dimensions | last case false | C07 |
| Check 1 (square) | barycentric second derived; first derived | frontier through `(1/4,1/4)` and `(7/12,1/6)`, distances 1/4 ≠ 1/6; first derived: whole square | not a square for barycentres | C01 |
| Check 2 (disc, diameter) | any marked collar | image `c(∂\|K\|×[0,1]) ∩ \|L\|` is a neighbourhood of `∂\|L\|` | holds by definition | C02 |
| Check 3 (two intervals) | `M₁ = M₂ = [0,1]`, `φ = id` on `{1}` | inclusions `t ↦ t`, `t ↦ 2 − t`, images `[0,1]`, `[1,2]` | true | none |
| §1.6 gluing sentence (untouched, affected) | compared with §1.6a paragraph 2 | same theorem; §1.6a needs §1.6 | stated twice | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6a | §1.6 | yes (line 637) | yes: PL groupoid, PL maps, boundary structure | also holds the gluing target (C05) |
| 1.6a | §11.1 | yes (line 10057) | yes: realization, stellar subdivision, ordered product | none |
| 1.6a | §11.1a | yes (line 10189) | partly: derived subdivisions of cell complexes | none |
| 1.6a | §11.3 (not cited) | yes (line 10420) | PL structure of `\|K\|`, boundary subcomplex | missing edge (R01) |
| 1.6a | Tau Ceti `Boundary/Collar/Pushout.lean` | yes | topological seam glue, smooth boundary pushout | N01 |
| 1.6a | Tau Ceti `PLGroupoid/Boundary.lean` | yes | PL boundary structure and inclusion | N01 |

- Downstream use: §1.6a collar, 9 clauses: finite `K` → Mathlib `AbstractSimplicialComplex`; `|K|` → §11.1; PL structure of `|K|` tied to `K` → §11.3, not cited (R01); boundary subcomplex → §11.3, not cited (R01); PL structure on `∂|K|` → `TauCeti.hasGroupoid_PLGroupoid_boundary`; PL structure on `[0,1]` → none at the pin (N03); product → `TauCeti.hasGroupoid_PLGroupoid_prod`; PL embedding → `TauCeti.IsPLMap`, `Topology.IsEmbedding`; neighbourhood → Mathlib `nhdsSet`.
- Downstream use: §1.6a gluing, 6 clauses: compact PL manifolds → §1.6; unions of boundary components → Mathlib `ModelWithCorners.boundary`, connected components; PL homeomorphism `φ` → `TauCeti.IsPLMap` with `TauCeti.hasGroupoid_PLGroupoid_boundary`; PL collars → §1.6a paragraph 1; topological pushout and seam → `TauCeti.IsCollar.glueHomeomorph`; PL atlas on the pushout → the target itself. I did not elaborate the collar statement, because the object file of `CombinatorialManifold/PL.lean` is not built. I read the pinned declarations instead; they show the structure is existential (R01).
- Library declarations opened at Tau Ceti f98bd9c3: `TauCeti.IsCollar.glue` and `glueHomeomorph` (`Boundary/Collar/Pushout.lean` l.163, 261), `TauCeti.SmoothCollar.glueHomeomorph` (same file l.365), `TauCeti.IsCollar` (`Collar/Global.lean` l.51), `TauCeti.hasGroupoid_PLGroupoid_boundary` and `isPLMap_subtypeVal_boundary` (`PLGroupoid/Boundary.lean` l.83, 98), `TauCeti.hasGroupoid_PLGroupoid_prod` (`PLGroupoid/Product.lean` l.57), `TauCeti.hasGroupoid_PLGroupoid_of_coordinateFormulas` (`PLGroupoid/Transition.lean` l.117), `IsCombinatorialManifold.exists_chartedSpace_hasGroupoid_PLGroupoid` (`CombinatorialManifold/PL.lean` l.98) and its `𝓡∂` form; Mathlib `instIccChartedSpace` (`Instances/Real.lean` l.489).
- Sources: 0 of 2 changed-section locators checked against text (Rourke–Sanderson uncertified). Dorn–Douglas arXiv v1 was searched for collar, regular or simplicial neighbourhood and derived subdivision: no hits. None of the fifteen seeded-sample targets lies in the changed or affected passages, so none was checked.
- Automatic checks: every worker check passed. Dependency check: "depcheck: 66 roadmaps, 243 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against 8c9484b1fba1". No file changed outside the folder; no unit's fingerprint changes; `metadata.toml` has `core = true`.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) gives 40 `sorry` warnings and no errors.
- Filed text: none found.
- Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, PolyhedralAndCubicalComplexesDictionary (open), and DehnSurgeryIntersectionGraphs, GraphManifolds, SurfacesInFourManifolds, GraphsOfSpaces (main), and the sibling GeometricTopology heads that add §§2.1a, 11.1b and 1.7.1a. None owns PL collars or PL gluing. GraphsOfSpaces §6.2 owns the topological glued space and seam bicollar, a different object; §1.6a cites the pinned seam API for that. The sibling head adding §2.1a defines the "half pair" (C03).

Source independence: changed passages only; 4 passages (collar, marked form, gluing, Checks). The only source cited, Rourke–Sanderson (2 of 2 locators), is uncertified and could not be read, so the wording was not compared with it. No layer was added, removed or reordered, so the contents were not compared. No reused tables or data.

Research link: PL collars of boundaries and gluing along collared boundaries are basic tools of PL topology (Rourke–Sanderson 1972, Chapters 2–3), used by this roadmap's PL and triangulation comparisons (§§1.6, 11.3). The description's claimed consumer, Dorn–Douglas FCT, is not confirmed by its text. This rests on the README and the texts read.

Scope: mainstream mathematics — the collar theorem, its pair form and the gluing of PL manifolds are textbook PL topology: Rourke–Sanderson, *Introduction to Piecewise-Linear Topology*, Springer Berlin Heidelberg 1972 (book, DOI 10.1007/978-3-642-81735-9, venue verified through Crossref). The change adds no new source.

## Not verifiable

- Rourke–Sanderson, Chapter 2, Corollary 2.26, and Chapter 3, Corollary 3.17 (line 722): the book is paywalled at Springer and recorded as uncertified; it is not in the sources cache.
- Ownership against the open SuturedManifoldsAndTautFoliations and the open SurfacesInFourManifolds heads: no checkout was provided, so these were not read.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- The description names an open project intention that reserves smooth collar neighbourhoods and any gluing API subsuming smooth boundary gluing. §1.6a is PL only, and it cites the pinned `Boundary/Collar/Pushout.lean`. Whether the two overlap is for the humans to decide.
- Rourke–Sanderson, the only source of §1.6a, could not be read (paywalled, uncertified). Neither the locators nor the wording were checked against it.
