# Review of RegularCellComplexes (pull request #7637 at 9f47ead)
**Verdict:** needs changes

**Summary.** Changes are needed, for one sentence: the normality target of §1.1 describes the frontier of a cell as "the union of the closed cells it meets", which is false already for the two-cell circle (the frontier of an edge meets both closed edges). The four findings of the previous review are repaired. There are two small corrections and one format note, none blocking. The human reviewers have one prior-formalisation name match and one unread source to look at.

## R01 (P2) — The normality target of §1.1 says the frontier of a cell is the union of the closed cells it meets; it is the union of the closed cells it contains.

An implementer who formalises the sentence as written states something false, and the predicate "normal" that the bullet asks for inherits it. In §1.1, lines 81–82: "`cellFrontier n i` is the union of the closed cells it meets, all of dimension less than `n`."

In the regular two-cell circle of the §1.1 Check, the frontier of the edge `e` is `{v, w}`. It meets the closed cells of `v`, `w`, `e` and `f`, since both closed edges contain `v`; their union is the whole circle, and two of them have dimension `1 = n`. Restricting to cells of lower dimension does not help: in the boundary of the tetrahedron on `0, 1, 2, 3` the frontier of the triangle `{0, 1, 2}` meets the closed edge `{0, 3}` in the vertex `0` and does not contain it. The Summary (line 12) and the first half of the bullet state normality correctly.

The smallest change: "`cellFrontier n i` is the union of the closed cells it contains, all of dimension less than `n`" (equivalently, of the closed cells whose open cells it meets).

## C01 — The description's list of differences from the other pull request that carries this folder no longer describes that pull request.

The description says "#7635 takes the same text and merges first" and "#7635 has `IsRegular.face_antisymm`, with regularity and Hausdorff hypotheses it does not need". At its present head that pull request has no `IsRegular.face_antisymm`: it declares `Cells.le_antisymm`, `Cells.dim_lt_of_lt`, `IsRegular.dim_eq_add_one_of_covBy` and `exists_isRegular_isPLOn_of_isCombinatorialSphere`, already states a PL recognition theorem, and its README differs from this one in about 300 changed word runs. This head declares `Cells.face_antisymm`, `IsRegular.dim_lt_of_lt`, `IsPLCellDecomposition` and `exists_isPLCellDecomposition`. So the two folders are two diverged texts with different declaration names, not one text. The stated order (the other first, this branch rebased on it) stands; the text that would be right says which of the two texts of the folder is to be kept, and lists the differences against the other pull request's present head.

## C02 — The first half of `IsRegular.dim_lt_of_lt` holds in every CW complex, so its hypotheses `hC` and `[T2Space X]` serve only the cover clause.

If `closedCell c ⊆ closedCell d`, the open cell of `c` lies in the skeleton of dimension `dim d`, so `dim c ≤ dim d`; with equal dimensions the open cells meet and `c = d`, by the argument the README gives for antisymmetry. So `c < d → dim c < dim d` needs neither regularity nor Hausdorffness. The cover clause does need regularity: on the `2`-sphere with one `0`-cell `v` and one `2`-cell `t`, `v ⋖ t` with dimensions `0` and `2`. §1.2 (lines 117–121) could be read either way. The statement would be sharper as two theorems, the strict inequality for every CW complex and the cover clause for regular ones.

## N01 — `IsThin` and `IsThinInterior` in `Suggested.lean` have the same body.

Both say that every `x ⋖ y ⋖ z` has `Nat.card (Icc x z) = 4`, so `IsThinInterior P` is `IsThin P`. One definition, applied to `P` and to `WithBot (WithTop P)`, would do; if two names are kept for readability, `IsThinInterior P := IsThin P` would show that they agree.

## Verified sound

Previous findings at this head. R01 (cube thin): repaired; the worked example now reads "the boundary `∂[0, 1]ⁿ` of the cube … is thin" and gives `[x, 1̂] = {x, T, 1̂}` for the cube. R02 (incidence numbers): repaired; the Check is limited to a cell "whose open cell lies in the frontier" and gives `0` otherwise. R03 (decision procedure): repaired; the bullet is gone. R04 (PL form absent): repaired; `IsPLCellDecomposition`, `exists_isPLCellDecomposition`, and both §3.2 theorems conclude it. C01, C02, C03, C05, N01–N03: repaired or moot. C04: repaired for §§2.1, 2.2, 3.1, 3.2; §1.2 gives derivations instead of a locator.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `IsRegular` | one-vertex circle; two-cell circle | both endpoints ↦ v, not injective; two-cell circle injective on `[-1,1]` | fixes the object | none |
| 1.1 `nonempty_homeomorph_closedCell` | n = 0, 1 | n=0: `Fin 0 → ℝ` a point, sphere ∅ = frontier of a 0-cell; n=1: segment, two endpoints | holds | none |
| 1.1 normality, gloss "closed cells it meets" | two-cell circle; ∂Δ³ | frontier of e = {v,w} meets closed e, f (dim 1 = n), union = circle; frontier of {0,1,2} meets edge {0,3} in 0 only | gloss false; "contains" true | R01 |
| 1.1 Check: incidence numbers | ∂Δ³, edge {1,2}, triangle {0,1,3} | not a face: 0; faces: ±1; pinned lemma assumes open cell ⊆ frontier | true | none |
| 1.2 `Cells.face_antisymm` | arbitrary CW complex; S² with v, t | mutual inclusion ⇒ equal dims ⇒ open cells meet ⇒ equal; no T2, no regularity used | holds | none |
| 1.2 `IsRegular.dim_lt_of_lt` | S² with one 0-cell, one 2-cell; two-cell circle | first half holds for S² (0 < 2); cover clause fails there (v ⋖ t, 2 ≠ 1), holds on circle (0, 1) | holds; first half needs no hypothesis | C02 |
| 1.2 Checks | two-cell circle; ∂Δⁿ; cube | chains v<e, v<f, w<e, w<f: a 4-cycle; nonempty proper subsets; 8+12+6+1 = 27 = 3³ | true | none |
| 2.1 reconstruction (README, Lean) | two-cell circle; a 0-cell | closed e ↔ supports in {v,w,e}: path v–e–w; frontier ↔ {v},{w}; open ↔ e in support; 0-cell: strict set ∅ = frontier | holds; three clauses match README | none |
| 2.1 `exists_homeomorph_of_orderIso` | two-cell circle with e, f swapped | reflection carries closed e to closed f | holds | none |
| 2.2 `nonempty_orderIso_cells_iff` | ∅; {a<b}; {v,w<e,f}; disk poset | ∅: empty complex, RHS vacuous; a<b: P_<b a point, no d (d=0 ∅, d=1 two points); circle: S⁰; disk: P_<t 4-cycle = S¹ | iff holds both ways | none |
| 2.2 `IsPLCellDecomposition`, `exists_isPLCellDecomposition` | P = point; P = two-point antichain; a<b | point: one 0-cell, maps from `Fin 0 → ℝ` PL; a<b: `Iio b` one point, not a combinatorial sphere (needs k+2 ≥ 2 vertices), hypothesis fails | holds; minimal x handled by `IsMin x ∨` | none |
| 3.1 `IsShelling` | ∂triangle; triangles abc, cde; k points, d=0; t=0 | consecutive edges share 1 = d vertex; abc ∩ cde has 1 ≠ 2; d=0: ∅ ∩, card 0 = d, every 0-complex shellable; t=0 void | matches README and Checks | none |
| 3.1 `IsPseudomanifoldOfDim` | d=0, k points; 4-cycle | ρ=∅ in k facets, =2 iff k=2; each vertex in 2 edges | matches | none |
| 3.1 `isThin_withBot_withTop_iff` | k-antichain d=0; a<b d=1; circle poset | [⊥,⊤] has k+2, ∅ in k facets: both ⇔ k=2; a<b: [⊥,b] 3 elements, a in 1 facet, both false; circle both true | holds | none |
| 3.1 `…_iff_isThinInterior` | a<b; circle poset; 3-antichain d=0 | a<b: `Iio b` has 1 ≠ 2, both false; circle: `Iio e` = {v,w}, `Ioi v` = {e,f}, both true; d=0: LHS false, RHS vacuous, so `hd` needed | holds | none |
| 3.2 ball step | B ∩ σ = ∂σ | ∂σ ⊆ ∂B, both (d−1)-spheres, so equal; B ∪ σ a sphere | holds | none |
| 3.2 `isCombinatorialSphere_of_isShellable` | void; two points; 4-cycle; Σ(S¹⊔S¹); torus | void excluded by `hne`; two points = ∂(1-simplex), needs `V.card = 2`; 4-cycle S¹; suspension not strongly connected; torus not shellable | holds; a full attachment before the last facet would put a ridge in 3 facets | none |
| 3.2 `isCombinatorialSphere_orderComplex` (Björner 4.5) | two-point antichain; circle; cube with top cell; a<b | antichain: S⁰, two 0-cells; circle: S¹; cube: [facet,⊤] 3 elements, hypothesis fails; a<b: not thin | holds | none |
| 3.2 link argument | chain x < x₁ < … < max, saturated | link = chains comparable to all, nothing between or above: Δ(P_<x) | holds | none |
| 3.2 unaugmented form | a<b, d=1; circle | a<b: internally thin, end rank fails (1 ≠ 2), Δ an edge, not a sphere; circle: S¹ | holds; end ranks needed | none |
| Worked example: ∂[0,1]ⁿ | n = 1, 2 | n=1: two points, P̂ four elements, thin; n=2: 4 vertices, 4 edges, 8-cycle; cube: `[x,1̂] = {x,T,1̂}` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | GeometricTopology §11.1 | yes, on main | yes | realization, its CW structure, closed stars as cones and joins |
| §2.2 | GeometricTopology §1.6 | yes, on main | yes | `TauCeti.IsPLOn` and the compact comparison on coordinate spaces |
| §2.2 | GeometricTopology §11.1 | yes, on main | yes | as above |
| §3.2 | GeometricTopology §11.3 | yes, on main | yes | combinatorial balls, spheres and manifolds; the ball step is this roadmap's own |

- Downstream use: FiniteStratifications §2.1 (open cells of a finite regular CW complex as the classifying stratification), 4 clauses: finite regular CW complex in a Hausdorff space → Mathlib `Topology.CWComplex`, `RelCWComplex.Finite`, §1.1; face poset → §1.2 `Cells`; `|Δ(F)| ≃ₜ X` → §2.1; open cell ↔ supports with greatest element `c` → third clause of `IsRegular.exists_homeomorph_realization_orderComplex`.
- Downstream use: PL cellularity from thinness and shellability (Douglas–Dorn, Lemma 3.27), 4 clauses: `P̂` thin → §3.1 `IsThin`; `Δ(P)` pure and shellable → Tau Ceti `IsPure`, §3.1 `IsShellable`; combinatorial sphere → §3.2; PL cell decomposition with face poset `P` → §2.2 `IsPLCellDecomposition`, `isCombinatorialSphere_orderComplex`.
- Downstream use: recognition, 3 clauses: finite poset → Mathlib; `|Δ(P_<x)|` a sphere → Tau Ceti `Realization`, Mathlib `Metric.sphere`; face-poset isomorphism → §1.2 `Cells`, `nonempty_orderIso_cells_iff`.
- Source locators checked against the text: 8 (Wachs2006 Theorems 3.1.5, 3.1.6, 3.1.11, 3.1.12 at lines 1750–1798; DouglasDorn2021 Proposition 1.206(1)–(3) at lines 2442–2452, Lemma 3.27, Proposition 3.28, Terminology 3.29 at lines 5915–5933). All support the statements as written; the README says that Wachs 3.1.11 is up to homeomorphism.
- Library declarations opened at the pins: 17, among them `IsPure` (every face extends to one with `n + 1` vertices; the void complex is pure in every dimension), `IsCombinatorialBall`, `IsCombinatorialSphere` (stellar equivalent up to relabeling to `simplexBoundary V`, `V.card = n + 2`), `IsPLOn`, `IsPLOn.coneMap`, `PLHomeomorphic`, `IsPure.link`, `Topology.IsClosedEmbedding.relCWComplex`, `IsCompact.isClosedEmbedding_domRestrict`, `TauCeti.isUnit_cellularIncidence_of_injective`, `realizationCWComplex`, `orderComplexRealizationHomeomorph`, Mathlib `PreAbstractSimplicialComplex` (faces nonempty). No name the README cites is missing.
- Cross-roadmap citations resolved: 4 on main (table above); FiniteStratifications' citations of §2.1 read against this head. `metadata.toml`: `math.GT`, `core = true`.
- Automatic checks: every one passed. Dependency check: `depcheck: 63 roadmaps, 224 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1871f3adfe78`. `lake env lean` on `Suggested.lean`: 13 `sorry` warnings and nothing else. Nothing outside the two roadmap folders changes.
- Elaborated types of all 21 declarations compared with the README: `IsPseudomanifoldOfDim` loses `[DecidableEq ι]`, which its body does not use; nothing else is lost. One-tactic probe (`rfl`, `simp`, `infer_instance`, `le_antisymm`, `simp` with the definitions unfolded) on a copy: none of the 13 theorems closes.
- Overlap check: read CombinatorialConvexPolytopes, IncidenceAlgebrasAndBinomialPosets, PlanarTopology, PolyhedralAndCubicalComplexesDictionary, Trusses, InverseGaloisAndArithmeticFundamentalGroupsPartII, ConnectedLayerFamilies, TeichmullerGeometry, and also EulerianPosetsAndCdIndex, MobiusFunctionsOfLattices, GradedPosetsAndGeometricLattices; shellings of polytopes (`IsShelling` on `Set E`) are owned by CombinatorialConvexPolytopes and abstract shellability of simplicial complexes by this roadmap; the three poset roadmaps exclude shellability; Trusses leaves framed regular cell complexes outside; nothing else shared. The other open pull request that carries this folder conflicts with this head; the description states the order (C01).

Source independence: 7 passages compared with 2 sources (Wachs2006, DouglasDorn2021: the definitions of shellability and thinness, the Danaraj–Klee and Björner statements, cellular posets, Proposition 1.206), none shared beyond what the mathematics forces; largest share Wachs2006 and DouglasDorn2021, 4 of 13 locators each; contents compared with Wachs2006 (Lecture 3) and DouglasDorn2021 (Chapters 1–3): independent. Björner 1984 could not be read.

Research link: §3.2 is Björner's thin-and-shellable criterion (1984, Prop. 4.5; Wachs 2006, Theorem 3.1.12), which Dorn–Douglas (2021, Proposition 3.28 in the proof of Lemma 3.27) use to show that face posets of closed trusses are PL cellular; §2.1 is their Proposition 1.206(3). Rests on the README and both texts read.

Scope: mainstream mathematics — Björner, European J. Combin. 5 (1984) and Trans. Amer. Math. Soc. 260 (1980); Danaraj–Klee, Duke Math. J. 41 (1974), venues verified through Crossref metadata in the earlier round of this review; Wachs, IAS/Park City lecture notes (arXiv copy read); no cited work is the pull request author's.

## Not verifiable

- Björner 1984, Prop. 3.1 (§2.2) and Prop. 4.5 (§3.2): paywalled; cited by locator. Douglas–Dorn cite Prop. 4.5 for the same statement (DouglasDorn2021 line 5919).
- Lundell–Weingram, Chapter III, §2 (§1.1): no legal copy found.
- Rourke–Sanderson, Chapter 3 (§3.2, the ball step): no legal copy found.
- Danaraj–Klee 1974 (§3.2): not readable; checked through Wachs2006, Theorem 3.1.11, which gives the statement up to homeomorphism only.
- §1.2 carries no source locator to check; its facts are derived in the text.

## Source issues

- **Error** in DouglasDorn2021 at Proposition 3.28, p. 147 (arXiv v1): the source says a pure, shellable poset that is thin in the sense of Terminology 3.29, intervals inside the poset only, realizes to a PL sphere; it should require thinness after adjoining a least and a greatest element, since a two-element chain realizes to an interval; affects a stated result.

## For the human reviewers

- Prior formalisation: CombinatorialConvexPolytopes' README (open pull request, line 488) names PaperLib's `AlgebraicTopology/SimplicialComplex/Shellability.lean` with `PreAbstractSimplicialComplex.IsShellingOrder`; the earlier review found `IsShellable (K) (d)` there, the name and binders of `Suggested.lean` line 191. Licence not read.
- Not tested: Björner 1984 carries two headline locators and neither its text nor its contents could be read legally; wording and arrangement were not compared with it.
