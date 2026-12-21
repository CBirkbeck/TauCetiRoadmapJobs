# Review of GeometricTopology (pull request #7659 at a4ca558)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 94 changed lines since `8c9484b`. The change adds one section, §11.1b, on order complexes of finite posets. I checked every statement and Check in it by direct computation and against the pinned Tau Ceti declarations it names, and found no finding. The dual-cell partition, the closedness and openness of unions over upper and lower sets, naturality of the least vertex, the closure laws, the common-subdivision construction and the five Checks all hold as written. There are three small corrections and two format notes, none blocking: the route of *Common subdivisions* leaves two pinned inputs unnamed, the general-poset statements have no locator, and Wei's thesis is cited but cannot be located. The human reviewers have one point on that unpublished source.

## C01 — The route of *Common subdivisions* uses two pinned objects it does not name

In §11.1b, *Common subdivisions* (lines 10259–10263), the route subdivides "the coordinate complex of `Δ B`", a term the README does not define. It then identifies `|Δ R|` with `J` through `AbstractSimplicialComplex.barycentricSubdivisionRealizationHomeomorph`. An implementer who follows the route will not find the first object under that name and will be one step short at the second. At the pin, `barycentricSubdivisionRealizationHomeomorph` (`Subdivision/Homeomorph.lean`) is a homeomorphism between abstract realizations, from the realization of `sd K` to the realization of `K`. Getting into the coordinate image of `|Δ B|`, where `H` is affine, also needs `Geometry.SimplicialComplex.realizationHomeomorph` (`Realization/Geometric.lean`), which identifies the realization of `J.vertexScheme` with `J.space`. The coordinate complex is already pinned as `AbstractSimplicialComplex.imageComplex` (`Realization/ImageComplex.lean`), with each vertex sent to its coordinate vector in `B → ℝ`. `TauCeti.IsPLOn.exists_isSubdivision_eqOn` needs a geometric complex like this one, with finitely many faces, in a finite-dimensional normed space. Naming both in the route and on the *Needs:* line would close the gap. The construction itself is sound; see the table.

## C02 — The statements for a general poset carry no locator

In §11.1b, the paragraphs *Dual cells*, *Monotone maps* and *PL comparisons* (lines 10225–10253) cite a source only for the special case of a face poset (Rourke–Sanderson, Chapter 2). The partition into dual cells, the openness of unions over lower sets, naturality under monotone maps, and the fact that an injective PL map of a compact polyhedron has a PL inverse all go without a locator. The map that sends a point to the least vertex of its support is McCord's map from the realization of the order complex to the finite space (M. C. McCord, Duke Math. J. 33 (1966); I checked the venue through its DOI record). Its continuity for the topology of lower sets is exactly the openness statement here. Citing it, with the theorem number, would give the general statements a source. I could not open a legal copy, so the theorem number is for the author to supply. Rourke–Sanderson, Chapters 1–2, which the README already lists, would do for the PL inverse.

## C03 — Wei's transfer thesis is cited twice but cannot be located

In §11.1b, lines 10266–10267 attribute the common-subdivision step to "Y. Wei, *Framed combinatorial constructions of embedded manifolds*, transfer thesis, Lemma 3.10", and line 10276 cites it again (*loc. cit.*). A reader cannot find the text. `## References` has no entry for it, and a web search for the title finds neither the thesis nor a copy on arXiv or the author's page. Either a References entry giving the institution, year and where it can be read, or the two motivating remarks without the attribution, would fix this. The statements themselves do not rest on it.

## N01 — Two order-complex names lack the `TauCeti.` namespace

`AbstractSimplicialComplex.orderComplex` and `AbstractSimplicialComplex.orderComplexMap` (lines 10219, 10221, 10239 and the *Needs:* line) are `TauCeti.AbstractSimplicialComplex.orderComplex` and `TauCeti.AbstractSimplicialComplex.orderComplexMap` at the pin (`SimplicialComplex/OrderComplex.lean`). The other names in the section live in the root namespace. Writing the full names, as other roadmaps do, would make them searchable.

## N02 — `### From Tau Ceti` does not list what §11.1b consumes

The supplier contracts do not mention the order complex, `orderComplexMap`, `PreAbstractSimplicialComplex.PLHomeomorphic`, `TauCeti.IsPLOn.exists_isSubdivision_eqOn` or `AbstractSimplicialComplex.barycentricSubdivisionRealizationHomeomorph`. A "For Layer 11.1b" line in the *Simplicial complexes* bullet, as Layer 11.1a has under *From Mathlib*, would record them.

## Questions for the author

- Line 10234 calls the union of the open simplices whose least face is `σ` "its dual cell in the classical sense" (Rourke–Sanderson, Chapter 2). That union is the open dual block, Munkres' `D(σ)`, whose closure is the closed dual cell. Does Rourke–Sanderson's Chapter 2 define the open or the closed version? The section's own definition is unambiguous; the attribution is what I could not check, because Rourke–Sanderson is settled as uncertified and I could not read it.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Dual cells partition `\|Δ P\|`; vertex `p` in dual cell of `p` | `P = ∅`; point; antichain of 2; chain `0<1<2` | antichain: 2 cells, 2 points; chain: cell of 0 = simplex minus face {1,2} | each point has one least vertex; support `{p}` gives `p` | none |
| Union over upper `A` = `\|Δ A\|`, closed; over lower `A` open | `P = {0<1}`, `A = {1}`, `{0}`; `A = ∅` | `{1}` ↦ vertex 1 (closed); `{0}` ↦ edge minus vertex 1 (open); `∅` ↦ ∅ | least vertex in upper `A` forces support in `A`; complement of lower set is upper | none |
| Closure of dual cell of `p` = `\|Δ(Ici p)\|` | `P = {0<1}`, `p = 0`; support `τ ⊆ Ici p` | segment `(1−t)x + t·p`, `t>0`, lies in cell of `p` and tends to `x` | holds in the weak topology, inside one closed simplex | none |
| Face poset: cell of `σ` by inclusion is the dual block; by reverse inclusion, the open simplex | triangle `t`; edge `e`; vertex `v` | chains with least `σ` versus chains with top `σ` = open star of `b(σ)` in `sd σ` | both identifications hold | none (C02, question) |
| Realized monotone map sends least vertex to `f` of it | `f` collapsing `{0<1}`; `0↦a,1↦b` into antichain | `supp f_*x = f(supp x)`; `min f(S) = f(min S)` by monotonicity; antichain map is not simplicial | holds; Check 3 correct | none |
| Finite case: restriction of a linear map, hence PL; order isomorphism bi-PL | `P = Q = {0<1}`, identity | weights pushed forward = linear `(P→ℝ)→(Q→ℝ)`; `isPLOn_continuousAffineMap` | holds | none |
| Closure laws; forward PL implies bi-PL | V-poset `{a<b, a<c}` onto edge `{0<1}`: `f(a)=f(c)=0, f(b)=1` | homeomorphism carries cells along a non-injective `f` | inverse law correctly limited to bijective `f`; criterion's hypotheses met | none |
| Common subdivisions: `R`, monotone `r`, `A` along `r`, linear `a`, `d` | subdivided edge of Check 5; general `τ' ⊆ τ` | `r(τ) = min σ(τ)`; `τ ⊇ τ'` gives `r τ ≤ r τ'`; `A x ∈ relint τ₀` so least is `r τ₀` | monotone, carries cells, `H∘A = d` on each `sd J` simplex | C01 |
| Linear embeddings with one image are bi-PL | flip of an edge (Check 4) | `ψ⁻¹∘φ` = swap; inverse criterion with target `V` finite-dimensional | holds; composition by `IsPiecewiseAffineOn.comp` | none |
| Check 1, an edge | `P = {0<1}` | cell(1) = {1}, cell(0) = edge − {1}, closure = edge = `\|Δ(Ici 0)\|` | true | none |
| Check 2, a triangle | face poset of `t`, 7 elements | cell(`t`) = `b(t)`; cell(`e`) = `[b(e), b(t))`; cell(`v`) = 6 open simplices = open star | true; reverse order gives the open triangle | none |
| Check 4, flip without carrying cells | vertices and midpoint | `f0 = 1`, `f1 = 0` from vertices; midpoint forces `f0 = 0` | contradiction, as stated | none |
| Check 5, a non-linear comparison | `H(m)` = weight 1/3 on 0 | `r`: vertex 1 ↦ 1; vertices 0, `m`, edges `[0,m]` (3/4 on 0), `[m,1]` (1/4 on 0) ↦ 0 | five elements, `r` as stated, `H` affine on `[0,m]`, `[m,1]` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.1b | GeometricTopology §1.6 (this roadmap) | yes, README line 637 | yes: the pinned compact PL comparison and composition | own section |
| §11.1b | GeometricTopology §11.1 (this roadmap) | yes, README line 10027 | yes: realization, restriction closed embedding, `realizationMap` | own section; no other roadmap cited |

- Filed text: none found.
- Library declarations opened at the pin: `TauCeti.AbstractSimplicialComplex.orderComplex` (OrderComplex.lean:67), `orderComplexMap` (:126); `PreAbstractSimplicialComplex.PLHomeomorphic` (Realization/PL.lean:36); `TauCeti.IsPLOn` (Topology/PL/Map.lean:186), `isPLOn_continuousAffineMap` (:198), `IsPiecewiseAffineOn.comp` (:165); `TauCeti.IsPLOn.exists_isSubdivision_eqOn` (Topology/PL/Simplicial.lean:77); `TauCeti.isPiecewiseAffineOn_inverse_of_finite_simplex_cover` (Topology/PL/Inverse.lean:48); `AbstractSimplicialComplex.barycentricSubdivisionRealizationHomeomorph` (Subdivision/Homeomorph.lean:213); `TauCeti.PreAbstractSimplicialComplex.barycentricSubdivision` (Subdivision/Basic.lean:75); `isClosedEmbedding_restrictInclusion_realizationMap` (Realization/Restriction.lean:96); `SimplicialMap.realizationMap`, `realizationMap_val` (Realization/Map.lean:155, 175); `Geometry.SimplicialComplex.realizationHomeomorph` (Realization/Geometric.lean:313); `AbstractSimplicialComplex.imageComplex` (Realization/ImageComplex.lean:73); `standardGeometricComplex` (Realization/Basic.lean:76).
- Source locators checked against the text: 0 of 2 in the change (Rourke–Sanderson uncertified; Wei not found). Seeded sample: none of the 15 targets is in, or affected by, the change.
- Record: no layer, heading or item of the README at `8c9484b` removed or renamed; 94 insertions, 0 deletions; no fingerprint change; no file outside the folder changed; `metadata.toml` has `core = true`.
- Dependency check: `depcheck: 66 roadmaps, 243 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c9484b1fba1`. All of the worker's automatic checks passed.
- Elaboration of `Suggested.lean` (unchanged): exit 0, 40 `sorry` warnings, no errors. No declaration added, so no binder check was needed.
- Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations, SurfacesInFourManifolds (open and main), DehnSurgeryIntersectionGraphs, GraphManifolds. Also searched all roadmaps by object (order complex, dual cell, least vertex, face poset, `PLHomeomorphic`, the barycentric homeomorphism) and read Trusses, RegularCellComplexes and PolyhedralAndCubicalComplexesDictionary at their heads. Nothing is shared: Trusses leaves realization out, and RegularCellComplexes states the cell homeomorphism of a regular CW complex, citing GeometricTopology §11.1. No pinned dual-cell or McCord-map declaration exists. Other open PRs changing this roadmap (§1.6a, §2.1a, §1.7.1a) merge cleanly and add other ids.
- Downstream use: common subdivisions, 6 clauses: finite posets → Mathlib `PartialOrder`, `Finite`; `|Δ B|` → `TauCeti.AbstractSimplicialComplex.orderComplex` with `Realization`; bi-PL → `PLHomeomorphic` witnesses, `TauCeti.IsPLOn`; carrying cells → §11.1b dual cells; `J` → `IsPLOn.exists_isSubdivision_eqOn` on `imageComplex`; `|Δ R| ≅ J` → `barycentricSubdivisionRealizationHomeomorph` with `Geometry.SimplicialComplex.realizationHomeomorph` (C01).

Source independence: changed passages only; the 6 passages of §11.1b (opening, five paragraphs, Checks) read for textbook wording, but no source text was readable to set beside them (Rourke–Sanderson uncertified, Wei not found). They are written around pinned Tau Ceti names and the change's own constructions. Largest share of the change's locators: Rourke–Sanderson and Wei, one each (plus one *loc. cit.*). Arrangement not compared: no layer added, removed or reordered.

Research link: §11.1b's dual cells are those of a derived subdivision (Rourke–Sanderson 1972, Ch. 2) and McCord's least-vertex map (1966). Its PL comparisons are motivated by the truss realizations of Dorn–Douglas (arXiv 2112.14700, 2021) and Wei's thesis. Rests on the README and the pull request's description; McCord's venue is from the DOI record.

Scope: mainstream mathematics — the additions are classical PL topology: dual cells and PL inverses (Rourke–Sanderson, *Introduction to Piecewise-Linear Topology*, Springer Ergebnisse 69, 1972, checked on Springer's listing) and the least-vertex map of order complexes (McCord, Duke Math. J. 33, 1966, checked on its DOI record). No cited source is by the pull request's author.

## Not verifiable

- Rourke–Sanderson, Chapter 2, derived subdivisions and dual cells (line 10236): settled as uncertified; no legal text read.
- Y. Wei, *Framed combinatorial constructions of embedded manifolds*, transfer thesis, Lemma 3.10 (lines 10266, 10276): no copy found on arXiv, the open web or an author's page; not in the sources manifest.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Licence: §11.1b (README lines 10266, 10276) cites Y. Wei's transfer thesis, Lemma 3.10, an unpublished text not found anywhere. The thesis motivates two remarks; no statement rests on it.
- Not tested: the wording of §11.1b was not compared with Rourke–Sanderson, Chapter 2, or Wei's thesis, because neither text could be read.
