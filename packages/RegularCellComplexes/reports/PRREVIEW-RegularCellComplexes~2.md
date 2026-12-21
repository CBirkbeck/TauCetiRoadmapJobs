# Review of RegularCellComplexes (pull request #7637 at f06c2cf)
**Verdict:** needs changes

**Summary.** Changes are needed. The worked example on the cube claims a thin augmented face poset, which is false and would contradict the §3.2 criterion. A §1.1 Check says that every incidence number of a regular complex is a unit, which is also false. §3.1 asks for a decision procedure for shellability. And the PL form of the recognition theorem is a headline that can be stated at the pins but is missing from `Suggested.lean`. There are also five small corrections and three format notes. The human reviewers have one prior-formalisation name match to look at, and one source that could not be checked for wording and arrangement.

## R01 (P1) — The worked example on the cube claims that its face poset with 0̂ and 1̂ adjoined is thin, but every interval [facet, 1̂] has three elements.

Read literally, the example is a counterexample to §3.2. If the cube's P̂ were thin, Björner's criterion would make `|Δ(P)| ≅ [0, 1]ⁿ` a sphere. Lines 291–292 say that the cube "is a finite regular CW complex whose face poset with `0̂` and `1̂` adjoined is thin and whose order complex is shellable".

The face poset P of the cube has a greatest element, the top cell T, so 1̂ covers T alone. For a facet x, the interval `[x, 1̂]` is `{x, T, 1̂}`. For n = 1 this is `[v₀, 1̂] = {v₀, e, 1̂}`. `Δ(P)` is the cone on `Δ(P_<T)` with apex T, which is a ball. The statement is true of the boundary, and §3.2's own Check already uses the boundary.

A repair would read: "the boundary `∂[0, 1]ⁿ` is a finite regular CW complex whose face poset with `0̂` and `1̂` adjoined is thin and whose order complex is shellable; for the cube itself `P ⊔ {0̂}`, its face lattice, is thin, and `Δ(P)`, a cone, is a ball."

## R02 (P2) — The §1.1 Check that the incidence numbers of a regular CW complex are units is false for a cell outside the boundary of the other cell, where the number is 0.

A reader will apply the Check to every pair of cells. Lines 104–105 read: "The cellular incidence numbers of a regular CW complex are units, by the pinned `isUnit_cellularIncidence_of_injective`". The pinned lemma (`TauCeti/AlgebraicTopology/Cellular/Regular.lean`) assumes that the open `(n + 1)`-cell lies in the frontier of the `(n + 2)`-cell. In the boundary of the tetrahedron on vertices 0–3, the edge `{1, 2}` is not a face of the triangle `{0, 1, 3}`, so their incidence number is 0, which is not a unit over ℤ.

A repair would read: "In a regular CW complex the incidence number of an `(n + 1)`-cell lying in the boundary of an `(n + 2)`-cell is a unit, `±1` over ℤ, by the pinned `isUnit_cellularIncidence_of_injective`; for a cell outside that boundary it is `0`."

## R03 (P2) — §3.1 asks for a decision procedure for shellability (a checker, its correctness theorem and a search over all orders), which is an algorithm rather than mathematics.

The roadmaps plan mathematics; executable procedures and certificate checkers are outside them. This roadmap itself excludes decision procedures for spheres in its scope section. Lines 208–209 ask that shellability be "decidable for complexes on a finite vertex type, through a checker that tests a given facet order and its specification theorem, and searches all orders".

Nothing else in the README uses this bullet. It is not on §3.2's *Needs:* line, and no Check depends on it. The smallest repair is to delete the bullet.

## R04 (P2) — The PL conclusions of the roadmap can be stated at the pins but appear nowhere in `Suggested.lean`.

This covers the PL form of §2.2 and the PL characteristic maps of §3.2 and of the recognition headline in the Summary. The Douglas–Dorn application rests on the PL form, since it needs PL cellular posets. The Lean file states only the topological recognition. Its `isCombinatorialSphere_orderComplex` concludes only that some regular CW complex has face poset P. The module docstring (lines 32–34) lists the PL form as "not restated" without naming a missing carrier.

The carriers exist: `TauCeti.IsPLOn` on maps between real vector spaces, and the barycentric coordinates `P → ℝ` of a point of the realization, which the pinned `PLHomeomorphic` already uses. The following statement elaborates against the file's own definitions with `import TauCeti.Topology.PL.Map` added:

```lean
theorem recognition_PL (P : Type) [PartialOrder P] [Fintype P] [DecidableEq P]
    (hsph : ∀ x : P, IsMin x ∨
      ∃ k : ℕ, IsCombinatorialSphere (orderComplex ↥(Iio x)).toPreAbstractSimplicialComplex k) :
    ∃ _ : CWComplex (Set.univ : Set (Realization (orderComplex P))),
      IsRegular (Set.univ : Set (Realization (orderComplex P))) ∧
      Nonempty (Cells (Set.univ : Set (Realization (orderComplex P))) ≃o P) ∧
      ∀ c : Cells (Set.univ : Set (Realization (orderComplex P))),
        TauCeti.IsPLOn (fun v : Fin c.1 → ℝ =>
          (⇑((RelCWComplex.map (C := (Set.univ : Set (Realization (orderComplex P)))) c.1 c.2 v).val
            : P →₀ ℝ) : P → ℝ)) (closedBall 0 1) := by
  sorry
```

The repair is to state the PL form in this way, adding the closed cells `|Δ(P_≤x)|` and the PL inverse that §2.2 asks for. Then remove it from the docstring's list of what is not restated.

## C01 — `IsCompact.isClosedEmbedding` does not exist at the pins.

It is cited as a Mathlib declaration on §1.1's *Needs:* line (line 93) and under the Mathlib contracts (line 320). Neither pinned Mathlib nor pinned Tau Ceti declares it. The fact it stands for is Tau Ceti's `IsCompact.isClosedEmbedding_domRestrict` (`TauCeti/Topology/Compactness/Compact.lean`): a continuous injection on a compact set into a Hausdorff space restricts to a closed embedding. Mathlib's `Continuous.isClosedEmbedding` gives the compact-space form. Cite one of these.

## C02 — The docstring of `IsThinInterior` cites Douglas–Dorn by a line range of a TeX file no reader has.

Line 182 cites "DD `pq.tex:4603–4613`". In arXiv v1 of Douglas–Dorn the unaugmented thinness is Terminology 3.29, used through Proposition 3.28 (p. 147) in the proof of Lemma 3.27. Cite "Douglas–Dorn, Terminology 3.29 and Proposition 3.28" instead.

## C03 — `IsRegular.face_antisymm` holds in every CW complex, so its hypotheses `hC` and `[T2Space X]` are unused.

The argument needs no regularity. If `closedCell c ⊆ closedCell d`, then `openCell c ⊆ skeletonLT (dim d + 1)`, which is a union of open cells of dimension at most `dim d`, so `dim c ≤ dim d`. With both inclusions the dimensions agree. Then `openCell c ⊆ openCell d ∪ cellFrontier d` with `cellFrontier d ⊆ skeletonLT (dim d)`, so the open cells meet and `c = d` (Mathlib `RelCWComplex.eq_of_not_disjoint_openCell`). The same argument gives the first half of `IsRegular.dim_lt_of_lt`.

The repair would drop the two hypotheses from `face_antisymm`, and could make the face order a `PartialOrder` instance. The cover clause of `dim_lt_of_lt` does need regularity: on the sphere with one 0-cell and one 2-cell, the 2-cell covers the vertex. The docstring's "regularity makes this a partial order" (line 20) would change with it.

## C04 — Several targets carry no locator at the claim.

These are §1.2; §2.1 (reconstruction); §2.2 (recognition: the References give Björner's Prop. 3.1, but §2.2 does not); §3.1 (strong connectivity, and links and joins: Björner 1980 is listed without a locator); and the main theorem of §3.2 (Danaraj–Klee, with no proposition number). Put the locator in parentheses at each claim, for example "(Björner 1984, Prop. 3.1)" in §2.2.

## C05 — The pull request's title and opening line describe only FiniteStratifications, though it also adds RegularCellComplexes.

The title is "New roadmap: finite stratifications and entrance paths", and the opening line is "Roadmap: FiniteStratifications (new)". The prose says that the branch contains the RegularCellComplexes commit, but a reader of the title cannot tell that merging this pull request adds both roadmaps. The RegularCellComplexes folder here is identical to the one in the other pull request. A fix would be an opening line such as: "Roadmaps: FiniteStratifications (new); RegularCellComplexes (new, identical to its own pull request, which should merge first)".

## N01 — `isRegular_realizationCWComplex` (line 98) puts a `letI` in its statement.

`@IsRegular _ _ Set.univ (AbstractSimplicialComplex.realizationCWComplex K)` states the same thing without a `let`.

## N02 — Several Tau Ceti names in the README lack their namespace.

`AbstractSimplicialComplex.orderComplex` (line 53) is `TauCeti.AbstractSimplicialComplex.orderComplex`. `orderComplexRealizationHomeomorph` (line 152) and `isUnit_cellularIncidence_of_injective` (line 105) are in `TauCeti`.

## N03 — Three declarations in `Suggested.lean` are sanity checks, which the module docstring does not mention.

The docstring describes the file as headline theorems. `isRegular_realizationCWComplex` closes with the one term `fun _ c => c.injOn_characteristicMap_closedBall`, and `isThinInterior_fin_two` closes by `omega` after introducing the chain. Each is labelled "Check" in its own docstring. One sentence in the module docstring would say that these sanity checks are there too.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `IsRegular` (def) | one-vertex circle; two-cell circle; variant "injective on the open ball" | one-vertex circle: both endpoints go to v; two-cell circle injective; open-ball injectivity holds in every CW complex | fixes the object | none |
| 1.1 `nonempty_homeomorph_closedCell` | n = 0, 1 | n=0: ball of `Fin 0 → ℝ` a point, sphere ∅ = `cellFrontier`; n=1: segment, two endpoints | holds | none |
| 1.1 normality | S² with one 0-cell, one 2-cell; two-cell circle | closed 2-cell = S², a subcomplex (normal, not regular); closed edge = {v, w} ∪ e | holds | none |
| 1.1 Check: incidence numbers are units | ∂Δ³, edge {1,2}, triangle {0,1,3} | incidence 0, not a unit; pinned lemma assumes open cell ⊆ frontier | false as written | R02 |
| 1.2 `face_antisymm` | arbitrary CW complex | equal closed cells ⇒ equal dimensions (open cells avoid lower skeleta) ⇒ open cells meet ⇒ c = d | holds without `hC`, T2 | C03 |
| 1.2 `dim_lt_of_lt`, cover clause | S² with v, t; two-cell circle | v ⋖ t with dims 0, 2 without regularity; regular circle: v ⋖ e, dims 0, 1 | needs `hC`; holds | none |
| 1.2 Check: cube face poset | [0,1]³ | 8 + 12 + 6 + 1 = 27 = 3³ | true | none |
| 2.1 reconstruction | two-cell circle {v,w,e,f}; 0-cell v | closed e ↔ support ⊆ {v,w,e}, the path v–e–w; frontier ↔ {v}, {w}; for v the frontier set is ∅ | holds | none |
| 2.2 `nonempty_orderIso_cells_iff` | {a<b}; {v,w,e,f}; ∅ | {a<b}: P_<b a point, no sphere (d=0 empty, d=1 two points), LHS fails too; circle: P_<e = S⁰; ∅: both vacuous | iff holds | none |
| 2.2 PL form | scratch statement | elaborates in 12 lines with `TauCeti.IsPLOn` on coordinates `P → ℝ` | statable, absent | R04 |
| 3.1 `IsShelling` | ∂triangle in any order; triangles {abc}, {cde} | ∂triangle: consecutive edges meet in 1 = d vertex; {abc}∩{cde} has 1 ≠ 2 vertices in both orders | matches Checks | none |
| 3.1 decidability bullet | none | a checker, its specification and an exhaustive search: an executable procedure | algorithm | R03 |
| 3.1 `isThin_withBot_withTop_iff` | k-antichain, d=0; {a<b}, d=1; circle | k: [⊥,⊤] has k+2, ∅ lies in k facets, both ⇔ k=2; {a<b}: [⊥,b] has 3, a in one facet, both false; circle both true | holds | none |
| 3.1 `…_iff_isThinInterior` | {a<b}, d=1; 3-antichain, d=0 | {a<b}: \|Iio b\| = 1 ≠ 2, both false; d=0: LHS false, RHS vacuous, so `hd` is needed | holds | none |
| 3.1 Checks (end ranks, rank zero, circle) | {a<b}; k-antichain; circle | [0̂,b], [a,1̂] have 3; [0̂,1̂] has k+2; circle intervals have 4, each vertex in 2 edges | true | none |
| 3.2 `isCombinatorialSphere_of_isShellable` | void, d ≥ 1; two points; 4-cycle; suspension of two circles | void: shellable (t=0), pm vacuous, excluded by `hne`; two points S⁰; 4-cycle circle; suspension: pm holds, not strongly connected | holds; `hne` needed | none |
| 3.2 Björner Prop 4.5 `isCombinatorialSphere_orderComplex` | circle; cube with its top cell | circle: thin, 4-cycle shellable, S¹, face poset of the circle; cube: [facet,1̂] has 3, hypothesis fails | holds | none |
| 3.2 unaugmented form | {a<b}, d=1; circle | {a<b} internally thin, end rank fails (\|Iio b\| = 1); circle: all hold, S¹ | holds | none |
| 3.2 Checks (∂Δ⁴, torus, suspension) | ∂Δ⁴; torus; Σ(S¹⊔S¹) | any two facets of ∂Δ⁴ share a ridge; torus pm, not a sphere; suspension pm, not strongly connected | true | none |
| Worked example: cube thin and shellable | n = 1, 2 | n=1: [v₀,1̂] = {v₀,e,1̂}, 3 elements; Δ(P) a cone ≅ [0,1], a ball | false; contradicts 3.2 | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | GeometricTopology §11.1 | yes, on main | yes | realization, its CW structure (pinned `realizationCWComplex`), cones and joins |
| §2.2 | GeometricTopology §1.6 | yes, on main | yes | PL maps on coordinate spaces, compact comparison, inverse criterion on finite simplex covers |
| §2.2 | GeometricTopology §11.1 | yes, on main | yes | as above |
| §3.2 | GeometricTopology §11.3 | yes, on main | yes | combinatorial balls and spheres, boundaries of combinatorial manifolds; the ball step itself is stated in §3.2 |

- Downstream use: FiniteStratifications §2.1, the open-cell stratification as the classifying one, 5 clauses: finite regular CW complex in a Hausdorff space → Mathlib `Topology.CWComplex`, `RelCWComplex.Finite`, §1.1 `IsRegular`; face poset → §1.2 `Cells`; `|Δ(F)| ≃ₜ X` → §2.1 `IsRegular.exists_homeomorph_realization_orderComplex`; open cell ↔ support with greatest element c → its third clause; `Δ(Fᵒᵈ) = Δ(F)` → Tau Ceti `orderComplex` (FiniteStratifications' own).
- Downstream use: Douglas–Dorn's PL cellularity from thinness and shellability, 5 clauses: finite poset → Mathlib; P̂ thin → §3.1 `IsThin`; Δ(P) pure and shellable → Tau Ceti `IsPure`, §3.1 `IsShellable`; Δ(P_<x) a combinatorial sphere → §3.2 (README); PL characteristic maps → §2.2 PL form (README; absent from Lean, R04).
- Downstream use: recognition, 4 clauses: finite poset → Mathlib `Finite`; realization of `P_<x` ≃ₜ a sphere → Tau Ceti `Realization`, Mathlib `Metric.sphere` on `EuclideanSpace ℝ (Fin d)`; finite regular CW complex → Mathlib with §1.1; face-poset isomorphism → §1.2 `Cells` (`nonempty_orderIso_cells_iff`).
- Source locators checked against the text: 1 of 10 (Douglas–Dorn, Lemma 3.27 with Proposition 3.28 and Terminology 3.29, DouglasDorn2021 lines 5915–5933). The other 9 are under Not verifiable. Venues of the three journal articles were verified through Crossref metadata.
- Library declarations opened at the pins: about 20. They include `IsPure`, `IsPure.link` (SimplicialComplex/Pure.lean), `IsCombinatorialBall`/`Sphere` (CombinatorialManifold/Basic.lean), `orderComplex`, `orderComplexMap`, `realizationCWComplex`, `injOn_characteristicMap_closedBall`, `isUnit_cellularIncidence_of_injective`, `Topology.IsClosedEmbedding.relCWComplex` (Topology/CWComplex/Classical/Image.lean), `IsPLOn`, `IsPLOn.coneMap`, `PLHomeomorphic`, `plHomeomorphic_standardSimplexBoundary`, `orderComplexRealizationHomeomorph`, `IsCompact.isClosedEmbedding_domRestrict`, and Mathlib's `PreAbstractSimplicialComplex`, `Continuous.isClosedEmbedding`, `LocallyFinite.continuous` and the classical CW lemmas. Neither library has shellability, thinness, face posets of CW complexes or regularity.
- Cross-roadmap citations resolved: 4 (GeometricTopology §§1.6, 11.1, 11.3 on main), plus FiniteStratifications' citation of §2.1 against this head. `metadata.toml`: `math.GT`, `core = true`, which is right for topology.
- Automatic checks: dependency check `depcheck: 55 roadmaps, 186 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 1871f3adfe78`; `lake env lean` on `Suggested.lean`: 15 `sorry` warnings and nothing else.
- `#check @name` run on all 22 declarations in a scratch copy and compared with the README. `IsPseudomanifoldOfDim` drops `[DecidableEq ι]`, which its body does not use; nothing else is lost.
- Probes: `isRegular_realizationCWComplex` closes by one term; `isThinInterior_fin_two` by `omega`; `not_isThin_fin_two` does not close by `decide`; the PL statement of R04 elaborates.
- Overlap check: read CombinatorialConvexPolytopes, IncidenceAlgebrasAndBinomialPosets, PlanarTopology, PolyhedralAndCubicalComplexesDictionary, SphereSystemsInThreeManifolds, InverseGaloisAndArithmeticFundamentalGroupsPartII, ConnectedLayerFamilies, TeichmullerGeometry, EulerianPosetsAndCdIndex, MobiusFunctionsOfLattices, GradedPosetsAndGeometricLattices, Trusses, GeometricTopology and FiniteStratifications.
  - Shellings: CombinatorialConvexPolytopes owns the shelling of a simplicial polytope, a geometric carrier on `Set E`. This roadmap owns abstract shellability of simplicial complexes, which that roadmap could cite.
  - Trusses assigns the realization of trusses as framed regular cell complexes to this roadmap and FiniteStratifications. Neither states it; that is a defect of Trusses' own text.
  - Graded posets and Möbius functions exclude regular cell complexes and shellability.
  - The other open pull request with this folder has a byte-identical README and `Suggested.lean`.
  - Nothing else is shared.

Source independence: 7 passages compared with 2 sources (Douglas–Dorn, and Hersh's survey arXiv 1411.1296 for the standard definitions of thinness, shellability and CW posets). Nothing is shared beyond the definitional dozen words the mathematics forces. The largest share is Björner 1984 and Douglas–Dorn, 3 of 10 locators each. Compared with Douglas–Dorn's contents (Chapters 1–3, framed simplices, trusses, framed cells), the roadmap is independent. Björner 1984's contents could not be read. The layer order (§3.2 needs §2.2) is forced by the *Needs:* lines.

Research link: Björner's thin-and-shellable criterion (1984, Prop. 4.5), §3.2 here, is what Dorn–Douglas (arXiv 2112.14700, Prop. 3.28 in the proof of Lemma 3.27) use to show that face posets of closed trusses are PL cellular. Björner–Wachs's Bruhat-order CW posets, cited by Hersh (arXiv 1411.1296, §1), apply the same criterion. This rests on the README and texts read.

Scope: mainstream mathematics — Björner, European J. Combin. 5 (1984) and Trans. Amer. Math. Soc. 260 (1980); Danaraj–Klee, Duke Math. J. 41 (1974), venues verified through Crossref metadata; textbooks of Lundell–Weingram (1969) and Rourke–Sanderson (Springer 1972) not verified; no cited work is the author's.

## Not verifiable

- Björner 1984, Prop. 3.1 (§2.2) and Prop. 4.5 (§3.2): the text is paywalled at the publisher. Douglas–Dorn cite "[Bjö84, Prop. 4.5 ff.]" for the same statement (DouglasDorn2021 line 5919), which supports that number.
- Lundell–Weingram, Chapter III §2 (§1.1): no legal copy of the book was found.
- Rourke–Sanderson, Chapter 3, unions of balls (§3.2): no legal copy of the book was found.
- Danaraj–Klee 1974 (§3.2, no proposition number given): Project Euclid gives no PDF.
- Björner 1980 (§3.1, links and joins): the AMS archive refused the sources service (HTTP 403).
- §§1.2 and 2.1 carry no locator to check (C04).

## Source issues

- **Error** in DouglasDorn2021 at Proposition 3.28, p. 147 (arXiv v1): the source says that a pure, shellable poset which is thin, in the sense of intervals inside the poset only (Terminology 3.29), realizes to a PL sphere. It should require thinness after adjoining a bottom and a top, since a two-element chain realizes to an interval. This affects a stated result.

## For the human reviewers

- Prior formalisation: PaperLib (google-deepmind/formal-papers, commit `91adefe`, `PaperLib/AlgebraicTopology/SimplicialComplex/Shellability.lean`) declares `PreAbstractSimplicialComplex.IsShellable (K) (d)`. That is the name and binders of `Suggested.lean`'s `IsShellable` (line 156); the bodies differ in form. Its licence was not read; CombinatorialConvexPolytopes' README records Apache-2.0.
- Not tested: Björner 1984 shares the largest share of the locators, and neither its text nor its table of contents could be read legally. Wording and arrangement were not checked against it.
