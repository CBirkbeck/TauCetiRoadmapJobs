# Review of UnimodularTriangulationsAndKnudsenMumfordWaterman (pull request #4526 at 70579c3)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review (the index of the simplices of the box-point refinement in the route of 4.1) is repaired, as are its four small corrections; all twelve statements were checked again against Haase–Paffenholz–Piechnik–Santos at their locators and by computation, and none was found false or unsupported. There are two small corrections and one format note, none blocking. Four points are left for the human reviewers: the outside Lean projects named in Scope, the fixed lattice `ℤ^d`, the place of this roadmap in the merge order relative to the open roadmap that consumes it, and a source that nobody read.

## C01 — The description's sentence that no lattice-polytope roadmap is among the open pull requests is out of date

The description says "No unimodular-triangulation or lattice-polytope roadmap was found on main, in the open pull requests or on the intentions board". The open roadmap ConeComplexesAndSubdivisions now states lattice polytopal complexes, index reduction on complexes and the Knudsen–Mumford–Waterman theorem for complexes, and names this roadmap as its supplier (its Scope, and its supplier contracts for Conventions, §3.1 and the route of §4.2). The division is consistent: one polytope in `ℝ^d` here, complexes with cellwise lattices there, and nothing is owned twice. The description would be right with: "ConeComplexesAndSubdivisions (open) states the form for complexes and consumes this roadmap's Conventions, 3.1 and the route of 4.2; no other lattice-polytope roadmap was found."

## C02 — In `latticeIndex_eq_one_of_card_le_three` the hypothesis `hs` follows from `hempty`

`hempty` says `convexHull ℝ s ∩ latticePoints d = s`, so every point of `s` is in `latticePoints d`, which is `hs` (1.1, `Suggested.lean` line 95). The statement is unchanged without `hs`; the README's sentence ("a set of at most three lattice points") can stay as it is. Would you drop the binder, or keep it and say in the docstring that it is redundant?

## N01 — A commit hash in Scope, and no address for the Resolution project

"PaperLib, commit `91adefe64`" dates the paragraph on prior formalization, and the Resolution Lean project is still named without an address, so its two declarations cannot be opened by a reader. A repository address for each, without the hash, would do.

## Verified sound

Earlier findings, at this head. R01 (index `V / ord(m)` in the route of 4.1): repaired; the route now reads "each full-dimensional simplex of `T_m` has index `m_p V` or `(1 − m_p) V`, both positive and below `V`", with the lattice over `G` named correctly. C01 (triangulation property of the Kuhn cells): repaired; 3.1 consumes TopologicalCombinatorics §1.1 and Scope says "used in 3.1". C02 (regular `K` assumed in 4.1–4.3): repaired; the three statements conclude `IsRegularTriangulation K → IsRegularTriangulation K'` and 4.2, 4.3 record the refinement. C03 (locator of 3.1): repaired; "the remark after Definition 4.9 and … Lemma 4.24 (1)". C04 (`q ≥ 2`): repaired. N01: partly (the date is gone, the hash and the missing address remain; N01 above). N02: a Check was added to 2.1 and is true (row below).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `latticeIndex` | `∅`; singleton; `{0,2}`, `{0,1,2}` in `ℝ` | `⊥` in `⊥` → 1; 1; `2ℤ` in `ℤ` → 2; `ℤ` in `ℤ` → 1 | agrees with text | none |
| Conventions: `IsNondegenerateBoxPoint` | `F = ∅`; index-1 simplex; `(0,0),(1,0),(2,3)`, `x = (2,2)` | empty sum `0 ≠ 1`; all `μ` integral; `μ = (−1/3, 2/3, 2/3)`, fractional sum 2 | the source's notion (§4.3) | none |
| Conventions: `IsRegularTriangulation` | `K = ⊥`; `≤` variant | true; `ω = g = 0` works for every `K` | strictness needed, stated | none |
| 1.1 | Reeve `q`; `(0,0),(2,0),(0,1)`; collinear triple | det `−q`; index 2, contains `(1,0)`; spacing primitive → 1 | true; Checks true | C02 |
| 1.2 | `{0,2} ⊂ {0,1,2}`; tetrahedron with `(1,1,2)` | 2 ∤ 1; det 2, edge `(1,1,2)` primitive, 1 ∣ 2 | true; Checks true | none |
| 2.1 | seven-triangle complex of the Check; `K` infinite | areas 1,4,1,4,1,4,1 sum 16; `g(4)=ω₁/4−ω₂/4+ω₅`, cyclic; sum of the three conditions `0 > 0` | true; Check true; `K` finite not needed | none |
| 2.2 | `P = ∅`; lift `|a|² + ε t(a)` | `K = ⊥`, vertices `∅`; gap `|x − a|² ≥ 1` | true; Lemma 2.1 (1), (2) | none |
| 2.3 | `[0,2]²`; Reeve `q ≥ 2` | 8 triangles of index 1; two of index 4; index `q` | true; Proposition 1.1 | none |
| 3.1 | `k = 0`; `k = 1, c = 0`; `(0,0),(1,0),(1,2)`, `c = 2` | one cell `{c v₀}`, edge lattice `⊥`; no cell vs `{0}`; four cells of index 2, sum 8 | true; Lemma 4.10, Lemma 4.24 (1) | none |
| 3.2 | tetrahedron `c = 2`, two orders; weight `Σ φ_I²` on `c s` | 8 cells; `e₀+e₂ − e₁−e₃ = (1,0,1)` in partial sums, the others `(1,2,1)`, `(1,0,−1)`; `φ_I² = 1 − 2S/c + S²/c²` | true; Theorem 4.11 (1)–(3) | none |
| 3.3 | `k = 0`; Reeve `q = 2`, `(1,1,1)` | `0 • P ⊆ {0}`, empty sum 0; half the vertex sum `(2,2,2)`; first coordinates of pair sums in `{0,2,4}` | true; Check true | none |
| 4.1 | `N = 0`; `d = 0`; nesting of `A_j`, `B_j`; last conclusion | canonical refinement; no box point (`μ = 1`); `x_p ≥ j`, `≥ j + m_p`, `≥ j + 1`; full-dimensional `s'` forces `F i ⊆ s` | true; Lemma 4.16, Corollary 4.18 | none |
| 4.2 | `V = 1`; all indices `< V`; order function on a canonical cell | index 0 impossible; `c = 1`, `K' = K`; step changes `Σ p_j x_j / c₀` by `(p_j − p_(j+1))/c₀ ≠ 0` | true; Theorem 4.19 | none |
| 4.3 | `(1,1,3)` tetrahedron; `(2,0,0)` tetrahedron; no simplex of index `V` | box point `(1/3,2/3,2/3,1/3)`, full support; midpoint of the long edge; canonical cells keep index `< V` | true; follows from 4.1 as stated | none |
| 4.4 | `P = ∅`; a point; Reeve `q ≥ 2`, `c = 1`; multiples | `⊥`; `r = 0`; index `q`; `(c m) • P = m • (c • P)` | true; Theorems 4.1 and 4.8 | none |

- Source locators checked against the text: 22 in Haase–Paffenholz–Piechnik–Santos (§1.1 with (1.1)–(1.2), Proposition 1.1 and the paragraph before it, Example 1.2, §1.2.2, Lemma 2.1, Theorem 2.4, Theorems 4.1, 4.5, 4.8, Definition 4.9 and the remark after it, Lemma 4.10, Theorem 4.11, §4.3 on box points, Lemmas 4.15, 4.16, Corollary 4.18, Theorem 4.19, Lemma 4.21, Corollaries 4.22, 4.23, Lemmas 4.24, 4.25); each supports the statement as written.
- Library declarations opened at the pin: `AddSubgroup.relIndex_eq_one` (`Mathlib/GroupTheory/Index.lean`), `AddSubgroup.index_eq_natAbs_det` (`Mathlib/LinearAlgebra/FreeModule/Finite/CardQuotient.lean`), `Geometry.SimplicialComplex.convexHull_inter_convexHull` (`Mathlib/Analysis/Convex/SimplicialComplex/Basic.lean`), `Geometry.SimplicialComplex.map`, `space_map`, `vertices_map` (`TauCeti/Analysis/Convex/SimplicialComplex/Map.lean`); all as described. Neither library has lattice polytopes, Kuhn cells or regular triangulations at the pin.
- Cross-roadmap citations resolved on main: TopologicalCombinatorics §1.1 (the three definitions agree with its `Suggested.lean`; it states the triangulation property and the hyperplane description), GroebnerGeometry §2.7, IntegerPolyhedraAndTotalUnimodularity.
- Dependency check: `depcheck: 53 roadmaps, 234 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 12 `sorry` warnings, nothing else. The file has no `variable` line, so no binder can be lost; each signature was compared with its README statement and agrees.
- One-tactic probe (`rfl`, `trivial`, `simp`, `infer_instance`) on a copy: none of the 12 theorems closes; no padding.
- Downstream use: Knudsen–Mumford–Waterman (4.4, first headline of the README), 6 clauses: lattice polytope → `IsLatticePolytope`; dilate → Mathlib pointwise scalar action; triangulation → Mathlib `Geometry.SimplicialComplex` with `IsLatticeTriangulation`; regular → `IsRegularTriangulation`; unimodular → `IsUnimodular` via `latticeIndex`; `∃ c ≥ 1 ∀ m ≥ 1` → `exists_dilate_regular_unimodular`. Stated in `Suggested.lean`; elaborates.
- Downstream use: canonical triangulation of a dilated simplex (3.1, the statement ConeComplexesAndSubdivisions imports), 5 clauses: affinely independent lattice points → `AffineIndependent`, `latticePoints`; `c ≥ 1` → stated; faces → `canonicalFaces`; regular lattice triangulation of `c • conv` → stated; equal edge lattice and index → `edgeLattice`, `latticeIndex`. Stated; elaborates.

Overlap check: read ConeComplexesAndSubdivisions, ConnectedLayerFamilies, IntegerHullsAndChvatalGomoryCuts, TopologicalCombinatorics; the Kuhn cells are shared with TopologicalCombinatorics, which owns them (§1.1; the copies here carry this roadmap's namespace); the index, canonical triangulations and index reduction for one polytope are shared with ConeComplexesAndSubdivisions, which names this roadmap as their owner and states only the forms for complexes; nothing else shared.

Source independence: 22 locators and 6 further passages (Conventions on regularity, routes of 1.1, 2.2, 3.2, 4.1, 4.2) compared with 1 source, none shared beyond forced terms; largest share Haase–Paffenholz–Piechnik–Santos, 37 of 40 locators; contents compared with it: independent (Layers 1 and 2 correspond to no section; Layer 3 draws on §4.2 and Layer 4 on §§4.3–4.5 regrouped, in the order the `*Needs:*` lines 3.1 → 3.2 → 4.1 → 4.2 → 4.4 force). Kempf–Knudsen–Mumford–Saint-Donat and Reeve could not be read.

Research link: 4.4 is the polytope form of the Knudsen–Mumford–Waterman theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973), proved for semistable reduction; Layers 3–4 are the proof of Haase–Paffenholz–Piechnik–Santos (2021), whose Theorem 4.5 is the effective bound. Rests on the README's Summary and on that source, §4.

## Not verifiable

- Kempf–Knudsen–Mumford–Saint-Donat, Chapter III: not read (paywalled); cited for attribution only.
- Reeve 1957: not read; the tetrahedra were checked through Example 1.2 of Haase–Paffenholz–Piechnik–Santos and by computation.
- The Resolution Lean project and the PaperLib declarations named in Scope: not opened in this round (no address for the first).

## Source issues

- **Error** in HPPS at §4.3, the paragraph defining box points (printed p. 73): the source says the height of a box point is an integer between one and `V − 1`; it should be between one and the number of nonzero coordinates minus one (the half-sum of the vertices of `(0,0,0),(1,1,0),(1,0,1),(0,1,1)` has `V = 2`, height 2); affects nothing.
- **Misprint** in HPPS at Lemma 4.16, statement and first paragraph of the proof (printed p. 75): the source says the box point lies in the vertex lattice minus the ambient one, and that `c` is a multiple of `k`; it should be the ambient lattice minus the vertex lattice, and a multiple of `k + 1`; affects nothing.
- **Error** in HPPS at Lemma 4.17, proof (printed p. 76): the source says that with equal nonzero coordinates `c₀/d₀` all simplices have volume `c₀/d₀` times that of `Δ`; those between a translated copy and the next concentric copy have `1 − c₀/d₀` times (for `d = 2`, `c = 3`, `c₀ = 2` the count would be `27/2`); affects the proof.
- **Misprint** in HPPS at Lemma 4.10 (printed p. 69): the source says the canonical triangulation of `Δ`; it should be of `c Δ`; affects nothing.
- **Error** in HPPS at the definition of A-equivalence before Lemma 4.24 and at Corollary 4.18 (1) (printed pp. 79 and 77): the source says the affine lattices spanned by the vertices agree; it should be the linear lattices of their differences (for `Δ = [1, 3]`, `c = 2`, the cells `[2, 4]`, `[4, 6]` span `2ℤ`, not `1 + 2ℤ`); affects nothing.

## For the human reviewers

- Licence: Scope (README lines 504–533) names two outside Lean projects, the Resolution project without an address and google-deepmind/formal-papers; no declaration here was found to share name, binders and statement with either, and the Resolution project was not opened.
- Scope: every statement is for the lattice `ℤ^d` in `Fin d → ℝ`, not for a lattice in a real vector space; the route of 4.4 transports along lattice-preserving affine maps by hand, and ConeComplexesAndSubdivisions §9.3 plans the transport to cellwise lattices.
- Merge order: the open roadmap ConeComplexesAndSubdivisions consumes this roadmap (Conventions, §3.1, the route of §4.2) and is listed immediately before it; this roadmap cites nothing of it, so the order of the two would have to be exchanged.
- Not tested: Kempf–Knudsen–Mumford–Saint-Donat, Chapter III, was read neither by the author nor by this review; no statement rests on it.
