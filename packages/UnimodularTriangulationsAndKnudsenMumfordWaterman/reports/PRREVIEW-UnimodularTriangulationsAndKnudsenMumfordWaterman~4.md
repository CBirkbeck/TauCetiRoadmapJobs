# Review of UnimodularTriangulationsAndKnudsenMumfordWaterman (pull request #4526 at bc2f1b6)

**Verdict:** accepted

**Summary.** Accepted: no finding. The passage to a full lattice `L` in a real vector space was checked statement by statement (all fifteen targets, the Conventions and every Check) by computation and against Haase–Paffenholz–Piechnik–Santos at its locators, and nothing false or unsupported was found; both small corrections of the previous review are repaired. There are four small corrections (two of the three copied Kuhn definitions are now declarations of the pinned Tau Ceti; 1.4 is a four-line consequence of the library; one sentence on box points lacks "lattice"; 1.2 and 3.3 do not use fullness) and one format note, none blocking. Three points are left for the human reviewers.

## C01 — `simplexGrid` and `kuhnVertex` are declarations of the pinned Tau Ceti, so they would be imported, not copied

The Conventions and the supplier contracts say the three Kuhn definitions are "copied verbatim from TopologicalCombinatorics §1.1", and `Suggested.lean` declares private copies. At the pin the library has two of them: `TauCeti.TopologicalCombinatorics.simplexGrid` and `TauCeti.TopologicalCombinatorics.kuhnVertex` (`TauCeti/Combinatorics/TopologicalCombinatorics/Basic.lean`), with `mem_simplexGrid`, `sum_kuhnVertex` and `kuhnVertex_injective`; `kuhnCells` is not there. The copies agree with the library's definitions by `rfl` (checked by elaboration), so no statement changes, but an implementer of 3.1 would prove it for the library's objects while the acceptance test is stated for duplicates.

The smallest change: import `TauCeti.Combinatorics.TopologicalCombinatorics.Basic`, state `kuhnCells`, `canonicalCells` and the theorems with the library's `simplexGrid` and `kuhnVertex`, keep only `kuhnCells` as a copied definition, and list the two declarations under "From Tau Ceti".

## C02 — Statement 1.4 follows from the library in four lines, so as a target it asks an implementer for almost nothing

`isFullLattice_range_of_isIntegralLattice` closes with `have := h.free; have := h.finite; rw [h.range_eq_span (Module.Free.chooseBasis ℤ N)]; infer_instance` (elaborated at the pin), which is the proof of Tau Ceti's `TauCeti.Toric.IsIntegralLattice.discreteTopology` with the instance `Submodule.IsFullLattice.span_range_basis` in place of the discreteness instance. Likewise `coe_latticePoints` (1.3) reduces under `simp` with `Module.Basis.mem_span_iff_repr_mem` to exchanging `∀ i, ∃ y` with `∃ y, ∀ i`. Both are what makes the theorems usable on the toric library's lattices and on `ℤ^d`; would you say in 1.3 and 1.4, and in the two docstrings, that they are compatibility statements with the library's notions and not headline targets? The module docstring already lists neither among the headlines.

## C03 — The sentence on non-degenerate box points in the Conventions needs `F` to consist of lattice points

"When `F` is affinely independent … a non-degenerate box point of `F` exists only when its index is at least `2`" (Conventions, line 100) is stated for "a finite set `F`", and the index bullet above it treats sets outside `L` explicitly. For `F = {1/2, 3/2}` in `ℝ` with `L = ℤ` the edge and direction lattices are both `ℤ`, so the index is `1`, and `1 = ½ · 1/2 + ½ · 3/2` is a non-degenerate box point. Every use (4.1–4.3) is for faces of a lattice triangulation, where the sentence holds. "When `F` is an affinely independent set of lattice points" makes it true as written.

## C04 — 1.2 and 3.3 do not use that `L` is a full lattice

In 1.2 the route's injection of `directionLattice t / edgeLattice t` into `directionLattice s / edgeLattice s` uses only `s ⊆ L` and affine independence; if the larger quotient is infinite its index is `0`, which every number divides, and otherwise Lagrange applies, so the statement holds for every `ℤ`-submodule `L`. In 3.3 the route uses only `relIndex = 1 ↔ directionLattice ≤ edgeLattice` and affine independence of a face. The binder `[L.IsFullLattice ℝ]` could be dropped from `latticeIndex_dvd_of_subset` and `exists_sum_eq_of_isUnimodular`, or the README could say that these two hold for any `ℤ`-submodule; the route of 1.2 ("Both quotients are finite (equal ranks)") would then treat the infinite case in a clause.

## N01 — A commit hash in Scope

"at commit `91adefe64`, where the files below are" dates the paragraph on prior formalization; the repository address and the file paths suffice.

## Verified sound

Earlier remarks, at this head. C01 (the description's sentence on open lattice-polytope roadmaps): repaired; the description now reads "ConeComplexesAndSubdivisions (open) states the form for complexes and consumes this roadmap's Conventions, 3.1 and the route of 4.2". C02 (`hs` redundant in 1.1): repaired; `latticeIndex_eq_one_of_card_le_three` has only `hcard` and `hempty`, and the README says "(so the points of `s` are lattice points)". N01: partly; the Resolution project now has its address, the hash remains (N01 above).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `latticeIndex` for general `L` | `∅`; `{x}`, `x ∉ L`; `{0, 1/2}`, `L = ℤ`; `{0,2}` | `⊥` in `⊥` → 1; `s −ᵥ s = {0}` → 1; edge `⊥`, direction `ℤ` → 0; `2ℤ` in `ℤ` → 2 | agrees with text | none |
| Conventions: `IsNondegenerateBoxPoint` | `F = ∅`; index-1 lattice simplex; `{1/2, 3/2}`, `L = ℤ` | empty sum `0 ≠ 1`; all `μ` integral; index 1 with box point `1`, `μ = (½, ½)` | true for lattice `F` only | C03 |
| Conventions: `IsRegularTriangulation` | `K = ⊥`; `≤` variant | true; `ω = g = 0` works for all `K` | strictness needed, stated | none |
| 1.1 | `s = ∅`; `E = 0`, `s = {0}`; three collinear; Reeve `q`; `(0,0),(2,0),(0,1)` | 1; 1; `a, a+u, a+2u`, `u` primitive → 1; det `−q`; index 2, contains `(1,0)` | true; Checks true | none |
| 1.2 | `{0,2} ⊂ {0,1,2}`; tetrahedron with `(1,1,2)`; `L` not full | 2 ∤ 1; det 2, edge primitive, 1 ∣ 2; injection of quotients, `n ∣ 0` | true, also without fullness | C04 |
| 1.3 | `{(0,0),(2,0)}`; `{0, 1/2}` | `⟨(2,0)⟩` in `ℤ×0` → 2 both sides; `⊥` in `ℤ` → 0 both sides; map/comap along injective `intCoe` | true; Checks true | C02 |
| 1.4 | `intCoe d`; `(a,b) ↦ a + b√2` | range = span of standard basis; `1, √2` ℤ-independent, ℝ-dependent, `dim ℝ⊗ℤ² = 2 ≠ 1` | true; four-line proof elaborates | C02 |
| 2.1 | seven-triangle complex of the Check; `K` infinite | conditions sum to `0 > 0`; `δ` is a minimum over finitely many vertices of `K'` | true; Check true | none |
| 2.2 | `P = ∅`; lift `|a|² + ε t(a)` | `K = ⊥`, vertices `∅ = P ∩ L`; gap `|x − a|²` | true; Lemma 2.1 (1), (2) | none |
| 2.3 | `P = ∅`; `[0,2]²`; Reeve `q ≥ 2` | `vectorSpan ∅ = ⊥`; 8 triangles of index 1, two of index 4; index `q` | true; Proposition 1.1 | none |
| 3.1 | `k = 0`; `k = 1, c = 0`; `(0,0),(1,0),(1,2)`, `c = 2` | one cell `{c v₀}`; grid `{(0,0)}`, step gives `(1,−1)`, no cell; four cells of index 2, sum 8 | true; Lemma 4.10, Lemma 4.24 (1) | C01 |
| 3.2 | `K = ⊥`; tetrahedron `c = 2`, two orders | `K' = ⊥`, `c • ∅ = ∅`; diagonals `v0+v2 — v1+v3` and `v0+v1 — v2+v3` | true; Theorem 4.11 (1)–(3) | none |
| 3.3 | `k = 0`, `P = ∅` and `P ≠ ∅`; Reeve `q = 2`, `(1,1,1)` | `∅`; `{0}`, empty sum 0; pair sums have first coordinate in `{0,2,4}` | true; Check true | C04 |
| 4.1 | `d = 0`; `[0,2] ⊂ ℝ`, `m = 1`, `c = 2`; `F i = F j` | no box point (`μ = 1`), `N = 0`; `[0,4] ⊇ [1,3] ⊇ {2}`, four segments of index `1 = ½ · 2`; excluded by `hdisj` | true; Lemma 4.16, Corollary 4.18 | none |
| 4.2 | `V = 1`; all indices `< V` | index 0 impossible; `c = 1`, `K' = K` | true; Theorem 4.19 | none |
| 4.3 | `(1,1,3)` tetrahedron; `(2,0,0)` tetrahedron; no simplex of index `V`; derivation from 4.1 | box point `(1/3,2/3,2/3,1/3)`; midpoint of long edge; canonical cells keep index `< V`; a full-dimensional simplex of `K'` in `c s`, `s` outside the stars, is a canonical cell | true; follows from 4.1 as stated | none |
| 4.4 | `P = ∅`; a point; Reeve `q ≥ 2`, `c = 1`; `L_W` for `P` a segment in `ℝ²` | `⊥`; one vertex; index `q`; `L ∩ W` of rank 1 spans `W` | true; Theorems 4.1 and 4.8 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.1 | TopologicalCombinatorics §1.1 (definitions) | yes, on main | yes | the three copies agree with its `Suggested.lean` line for line; C01 |
| 3.1 | TopologicalCombinatorics §1.1 (the cells triangulate the scaled simplex; Freudenthal description) | yes, on main | yes | third bullet of its §1.1 |
| Scope | GroebnerGeometry §2.7 | yes, on main | yes (ownership only) | "Ehrhart counts, degree and projective dimension" |
| Scope | IntegerPolyhedraAndTotalUnimodularity | yes, on main | ownership only | no section used |

- Source locators checked against the text: 21 in Haase–Paffenholz–Piechnik–Santos (§1.1 with (1.1)–(1.2), Proposition 1.1 and the paragraph before it, Example 1.2, §1.2.2, Lemma 2.1, Theorem 2.4 with its proof, Theorems 4.1, 4.8, Definition 4.9 and the remark after it, Lemma 4.10, Theorem 4.11, §4.3, Lemmas 4.15, 4.16, Corollary 4.18, Theorem 4.19, Lemma 4.21, Corollaries 4.22, 4.23, Lemmas 4.24, 4.25); each supports the statement as written (`haase-paffenholz-piechnik-santos` lines 146–181, 243–249, 597–620, 712–733, 2756, 2963–2968, 2985–3046, 3047–3078, 3128–3149, 3254–3302, 3330–3378, 3412–3440, 3456–3490).
- Library declarations opened at the pin: `Submodule.IsFullLattice`, `Module.Basis.extendOfIsFullLattice`, `extendOfIsFullLattice_apply`, `Submodule.IsFullLattice.finiteDimensional`, `span_range_basis` (`Mathlib/Algebra/Module/Lattice/Full.lean`), `Submodule.IsLattice.free`, `finite` (`Mathlib/Algebra/Module/Lattice/Basic.lean`), `AddSubgroup.relIndex_eq_natAbs_det` (`Mathlib/LinearAlgebra/FreeModule/Finite/CardQuotient.lean`), `relIndex_eq_one`, `relIndex_map_map_of_injective` (`Mathlib/GroupTheory/Index.lean`), `AddMonoidHom.map_closure`, `Module.Basis.mem_span_iff_repr_mem`, `Convex.interior_nonempty_iff_affineSpan_eq_top`, `TauCeti.Toric.IsIntegralLattice`, `range_eq_span`, `isIntegralLattice_of_basis`, `isIntegralLattice_intCast` (`TauCeti/Geometry/Toric/Algebraic/Lattice/Basic.lean`), `Geometry.SimplicialComplex.map`, `space_map`, `vertices_map` (`TauCeti/Analysis/Convex/SimplicialComplex/Map.lean`); all as the README describes. Neither library has lattice polytopes, regular triangulations or Kuhn cells; Tau Ceti has `simplexGrid` and `kuhnVertex` (C01).
- Outside credits opened: the two Resolution declarations and the six PaperLib declarations named in Scope exist at the stated paths.
- Dependency check: `depcheck: 29 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 15 `sorry` warnings, nothing else. Each of the 33 elaborated signatures was compared with its README statement; the two binders reported as dropped (`[Module ℝ E]` on `edgeLattice`, both on `sortedVertices`) are not used by those definitions, and nothing is lost.
- One-tactic probe (`rfl`, `simp`, `trivial`, `infer_instance`, `aesop`) on a copy: none of the 15 theorems closes; 1.4 closes in four lines (C02).
- Downstream use: Knudsen–Mumford–Waterman (4.4, first headline), 6 clauses: full lattice → Mathlib `Submodule.IsFullLattice`; lattice polytope → `IsLatticePolytope`; dilate → pointwise scalar action; triangulation → Mathlib `Geometry.SimplicialComplex` with `IsLatticeTriangulation`; regular, unimodular → `IsRegularTriangulation`, `IsUnimodular`; `∃ c ≥ 1 ∀ m ≥ 1` → `exists_dilate_regular_unimodular`. Stated; elaborates.
- Downstream use: canonical triangulation of a dilated simplex (3.1, imported by ConeComplexesAndSubdivisions §10.1), 5 clauses: affinely independent lattice points → `AffineIndependent`, membership in `L`; `c ≥ 1` → stated; faces → `canonicalFaces`; regular lattice triangulation of `c • conv` → stated; equal edge lattice and index → `edgeLattice`, `latticeIndex`. Stated; elaborates.

Overlap check: read ConeComplexesAndSubdivisions, DelaunayTriangulations, CombinatorialConvexPolytopes, ToroidalSemistableReduction, BernsteinKushnirenkoRootCounts, OrderAndChainPolytopes, TopologicalCombinatorics; the Kuhn cells are shared with TopologicalCombinatorics, which owns them (§1.1); the index, canonical triangulations and index reduction for one polytope are shared with ConeComplexesAndSubdivisions, which names this roadmap as their owner, states only the forms for complexes, cites ids this head has (Conventions, §§3.1, 3.2, 4.1–4.4) and is later in the merge order; OrderAndChainPolytopes leaves lattice triangulations and index reduction to this roadmap; nothing else shared.

Source independence: 21 locators and 6 further passages (Conventions on regularity, routes of 2.2, 3.1, 3.2, 4.1, 4.2) compared with 1 source, none shared beyond forced terms (longest common run 6 words, in the parenthesis of 2.2); largest share Haase–Paffenholz–Piechnik–Santos, about 38 of 41 source locators; contents compared with it: independent (Layers 1 and 2 correspond to no section; Layer 3 draws on §4.2 and Layer 4 on §§4.3–4.5 regrouped, in the order the `*Needs:*` lines 3.1 → 3.2 → 4.1 → 4.2 → 4.4 force). Kempf–Knudsen–Mumford–Saint-Donat and Reeve could not be read.

Research link: 4.4 is the polytope form of the Knudsen–Mumford–Waterman theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973), proved for semistable reduction; Layers 3–4 are the proof of Haase–Paffenholz–Piechnik–Santos (2021), whose Theorem 4.5 is the effective bound. Rests on the README's Summary and on that source, §4.

## Not verifiable

- Kempf–Knudsen–Mumford–Saint-Donat, Chapter III: not read (paywalled); cited for attribution only.
- Reeve 1957: not read; the tetrahedra were checked through Example 1.2 of Haase–Paffenholz–Piechnik–Santos and by computation.

## Source issues

- **Misprint** in HPPS at Lemma 4.16, statement and first paragraph of the proof (printed p. 75): the source says the box point lies in the vertex lattice minus the ambient one, and that `c` is a multiple of `k`; it should be the ambient lattice minus the vertex lattice, and a multiple of `k + 1`; affects nothing.
- **Misprint** in HPPS at Lemma 4.10 (printed p. 69): the source says the canonical triangulation of `Δ`; it should be of `c Δ`; affects nothing.
- **Error** in HPPS at the definition of A-equivalence before Lemma 4.24 (printed p. 79): the source says the affine lattices spanned by the vertices agree; it should be the linear lattices of their differences (for `Δ = [1, 3]`, `c = 2`, the cells `[2, 4]`, `[4, 6]` span `2ℤ`, not `1 + 2ℤ`); affects nothing.

## For the human reviewers

- Licence: Scope (README lines 589–620) names two outside Lean projects, github.com/CBirkbeck/resolutionOfSingularities and google-deepmind/formal-papers. `IsLatticePolytope` shares its name with PaperLib's `LatticePolytope.IsLatticePolytope`; the definitions differ (a submodule `L` here, the image of `ι → ℤ` there).
- Not tested: Kempf–Knudsen–Mumford–Saint-Donat, Chapter III, was read neither by the author nor by this review; no statement rests on it.
- Scope: the headline theorem is already proved, in cone-complex form, in the outside Resolution project (README Summary and Scope); the roadmap's own content is the polytope theory of Layers 1–4.
