# Review of RegularCellComplexes (pull request #7635 at 7c8172a)
**Verdict:** needs changes

**Summary.** Changes are needed. Two statements in the text are false. First, the cube example under Worked examples: its face poset with `0̂` and `1̂` adjoined is not thin, and if it were, §3.2 would turn a ball into a sphere. Second, the gloss on normality in §1.1. A Check in §1.1 says incidence numbers are units, which fails for cells that are not faces, and §3.1 plans a decision procedure. The PL form of the recognition theorem can be stated at the pins but is missing from `Suggested.lean`. The reconstruction and Danaraj–Klee theorems have no exact locator. There are also six small corrections, one format note and one question for the author; the human reviewers have one point to decide (the main sources could not be read).

## R01 (P1) — The cube example in Worked examples is false: the face poset of `[0, 1]ⁿ` with `0̂` and `1̂` adjoined is not thin, and if it were, §3.2 would make a ball a sphere

A reader who checks §3.2 against this example finds an apparent counterexample to the roadmap's own theorem. The example says (line 291) that the cube "is a finite regular CW complex whose face poset with `0̂` and `1̂` adjoined is thin and whose order complex is shellable." But the face poset `P` of the cube as a ball has the `n`-cell as its greatest element. So for a facet `F`, the interval `[F, 1̂]` of `P̂` is `{F, top cell, 1̂}`: rank two with three elements. For `n = 1` (`P = {v, w < e}`), `[v, 1̂] = {v, e, 1̂}`. Moreover `Δ(P)` is a cone with apex the top cell, so `|Δ(P)|` is contractible. A thin `P̂` with `Δ(P)` shellable would make it a combinatorial sphere by §3.2, and a combinatorial sphere is not contractible (Tau Ceti `IsCombinatorialSphere.not_contractibleSpace`).

The smallest repair is to say "the boundary of the cube `[0, 1]ⁿ`", whose face poset with `0̂` and `1̂` adjoined is the face lattice of the cube. Alternatively, say that the face poset of the cube with only `0̂` adjoined is thin.

## R02 (P1) — The normality target in §1.1 says that `cellFrontier n i` is the union of the closed cells it meets, which is false

An implementer who formalises the clause after the colon (line 82) gets a false target. The frontier of a cell always meets that cell's own closed cell, and it meets the closed cells of its neighbours. In the regular two-cell circle, `cellFrontier e = {v, w}`. The closed cells meeting it are those of `v`, `w`, `e` and `f`, so their union is the whole circle, and two of them have dimension `1 = n`, contradicting "all of dimension less than `n`". The headline in the summary and `IsRegular.exists_subcomplex_eq_closedCell` are stated correctly.

The repair is "`cellFrontier n i` is the union of the closed cells it contains", or equivalently "of the closed cells of the cells whose open cells it meets".

## R03 (P2) — The §1.1 Check "the cellular incidence numbers of a regular CW complex are units" is false for cells that are not faces

The Check (line 104) asserts this for every pair of cells. In the boundary of a tetrahedron with its simplicial cells, the edge `{1, 2}` is not a face of the triangle `{1, 3, 4}`, so their incidence number is `0`. The pinned `TauCeti.isUnit_cellularIncidence_of_injective` (`TauCeti/AlgebraicTopology/Cellular/Regular.lean`) has the hypothesis `openCell (n + 1) i ⊆ cellFrontier (n + 2) j`. That is, it covers only faces, and only faces of positive dimension.

The repair is to say: "the incidence number of a codimension-one face of positive dimension is a unit (`±1` over `ℤ`), by …; that of a cell which is not a face is `0`."

## R04 (P2) — §3.1 plans a decision procedure for shellability

The roadmap's principles exclude computational algorithms. The first bullet of §3.1 (line 208) asks for one: "shellability is decidable for complexes on a finite vertex type, through a checker that tests a given facet order and its specification theorem, and searches all orders".

The mathematics this rests on is missing from the README. The bullet would carry the right content if it were replaced by that statement: a linear order `F₁, …, F_t` of the facets is a shelling exactly when for all `i < j` there is `k < j` with `F_i ∩ F_j ⊆ F_k ∩ F_j` and `|F_k ∩ F_j| = d`. That is precisely the form `IsShelling` takes in `Suggested.lean`, while the README defines shellings through pure intersections. As things stand the equivalence of the two forms is stated nowhere.

## R05 (P2) — The PL form of the recognition theorem can be stated at the pins but is absent from `Suggested.lean`

The summary lists it as part of the recognition headline: "the complex can be chosen with piecewise-linear characteristic maps". §3.2 relies on it for "a regular CW decomposition of `|Δ(P)|` with PL characteristic maps". `isCombinatorialSphere_orderComplex` asserts only that some finite regular CW complex has face poset `P`. The module docstring says this form "needs PL characteristic maps read in the barycentric coordinates of `|Δ(P)|`". That reading is just the coercion of a point's weights to `P → ℝ`.

The following statement elaborates against the file's own imports plus `TauCeti.Topology.PL.Map`, with no new definitions:

```lean
theorem isPL_recognition (P : Type) [PartialOrder P] [Fintype P] [DecidableEq P]
    (h : ∀ x : P, IsMin x ∨ ∃ d : ℕ, IsCombinatorialSphere (orderComplex ↥(Iio x)).1 d) :
    ∃ cw : CWComplex (Set.univ : Set (Realization (orderComplex P))),
      letI := cw
      IsRegular (Set.univ : Set (Realization (orderComplex P))) ∧
      (∀ (n : ℕ) (i : RelCWComplex.cell (Set.univ : Set (Realization (orderComplex P))) n),
        TauCeti.IsPLOn (fun v : Fin n → ℝ =>
          ⇑((RelCWComplex.map (C := (Set.univ : Set (Realization (orderComplex P)))) n i v).val))
          (closedBall 0 1)) ∧
      ∃ e : Cells (Set.univ : Set (Realization (orderComplex P))) ≃o P, ∀ c,
        RelCWComplex.closedCell (C := (Set.univ : Set (Realization (orderComplex P)))) c.1 c.2 =
          {x | ∀ p ∈ x.val.support, p ≤ e c} := by
  sorry
```

Add this statement, or one of the author's choosing, as a target, and drop the "not restated" sentence for it. It also states the `|Δ(P)|` and PL clauses of §3.2 once it is combined with `isCombinatorialSphere_orderComplex`.

## R06 (P2) — Two headline theorems and several of the results they rest on carry no exact locator

An implementer or referee cannot check these results against any stated theorem:
- The reconstruction homeomorphism of §2.1 cites no source in the section, and the reference list gives only "Lundell–Weingram, Chapter III".
- The Danaraj–Klee theorem of §3.2 cites none; the reference list gives the paper with no theorem number.
- The ball step cites "Rourke–Sanderson, Chapter 3, unions of balls" (line 254).
- The link and join closure of shellability in §3.1 cites nothing; the reference list attaches Björner 1980 with no locator.
- The PL form of recognition in §2.2 cites nothing.

The repair is a theorem, proposition or corollary number (or a page) at each claim. For §2.1, Douglas–Dorn (Proposition 1.206) attribute the reconstruction to Björner 1984, §3, which may be the place to look.

## C01 — Several hypotheses in `Suggested.lean` are not needed

**Antisymmetry and the dimension drop hold for every CW complex.** Neither regularity nor Hausdorffness is used for:
- the antisymmetry of the face preorder (`IsRegular.face_antisymm`);
- the first clause of `IsRegular.dim_lt_of_lt`.

The argument: if `closedCell c ⊆ closedCell d` and `c ≠ d`, then `openCell c` misses `openCell d`, so it lies in `cellFrontier d`. That frontier lies in finitely many open cells of lower dimension (Mathlib `CWComplex.cellFrontier_subset_finite_openCell`, `RelCWComplex.disjoint_openCell_of_ne`, `RelCWComplex.openCell_nonempty`). The module docstring's "regularity makes this a partial order" (line 20) therefore suggests a restriction that does not exist. Regularity is needed only for the cover clause: the sphere with one `0`-cell and one `2`-cell has a cover raising dimension by two.

**`hpure` is implied by `hsh`.** In `isCombinatorialSphere_orderComplex` and `isCombinatorialSphere_orderComplex_of_isThinInterior`, a shelling lists facets with `d + 1` vertices that contain every face.

Dropping these hypotheses would state each result at its true generality.

## C02 — Three statements in `Suggested.lean` ask an implementer for nothing

- `isRegular_realizationCWComplex` closes in four lines from the pinned `AbstractSimplicialComplex.map_realizationCellEquiv_symm` and `AbstractSimplicialComplex.RealizationCell.injOn_characteristicMap_closedBall`. Tau Ceti already states the attaching-map form as `TauCeti.cellAttachingMap_realization_injective`.
- `isThinInterior_fin_two` closes by `rintro x z ⟨y, h1, h2⟩; have := h1.lt; have := h2.lt; omega`.
- `not_isThin_fin_two` closes by `simp [IsThin]` followed by the witness `⊥, 1, 0` and `decide`.

All three are already labelled as Checks and are in the README (§1.1, and the end-rank Check of §3.1). They can stay as labelled sanity checks, or leave the Lean file since the README carries them.

## C03 — Three supplier pointers do not name what they are cited for

- `IsCompact.isClosedEmbedding` (§1.1 needs line 93, and the Mathlib list at line 320) does not exist at the pinned Mathlib. The fact is Tau Ceti's `IsCompact.isClosedEmbedding_domRestrict` (or Mathlib's `Continuous.isClosedEmbedding`).
- "The closed gluing of homeomorphisms on finite closed covers" (§2.1, line 156) is attributed to Tau Ceti with no name. Mathlib's `LocallyFinite.continuous` together with `Continuous.homeoOfEquivCompactToT2` provides it.
- `AbstractSimplicialComplex.coneContraction`, cited for "the cone on a realization", is a contracting homotopy, not the cone coordinates the coning in §2.1 uses. Those are `AbstractSimplicialComplex.starToCone` (`Realization/Star/Cone.lean`).

## C04 — The Douglas–Dorn locators point to the wrong place

The Conventions (line 63) and the reference list place the unaugmented thinness condition at Douglas–Dorn, Lemma 3.27. In the paper it is defined in Terminology 3.29 and used in Proposition 3.28 (p. 147), which the proof of Lemma 3.27 invokes. The docstring of `IsThinInterior` cites "DD `pq.tex:4603–4613`", a line range of the TeX source that a reader of the paper cannot find; "DD" is not expanded anywhere in the Lean file. The repair is "Douglas–Dorn, Terminology 3.29 and Proposition 3.28" in both places.

## C05 — The scope section calls GeometricTopology's sections "Layers 1.6, 11.1, 11.3" (line 304)

GeometricTopology's layers are 1 and 11; §§1.6, 11.1 and 11.3 are sections, as the needs lines of this README correctly cite them. Write "§§1.6, 11.1, 11.3".

## C06 — The definition `IsPseudomanifoldOfDim` and the Check "Pseudomanifolds that are not spheres" (line 282) use "pseudomanifold" for the ridge condition alone

In Danaraj–Klee and in the standard usage, a pseudomanifold is also pure and strongly connected. In that sense the triangulated suspension of two circles is not a pseudomanifold. Say in the docstring and the Check that only the ridge condition is meant, or name the predicate for it.

## N01 — The README names none of `Suggested.lean`'s declarations

The README never names `IsRegular`, `IsShelling`, `IsThin`, `nonempty_orderIso_cells_iff` and the rest, so a reader can match a prose target to its Lean form only through the section numbers in the docstrings. Naming them at their targets would close the gap.

## Questions for the author

- Which route proves the ball step of §3.2 for combinatorial balls in Tau Ceti's stellar sense (`IsCombinatorialBall`)? Rourke–Sanderson, Chapter 3, works with PL balls. The comparison from PL homeomorphism to stellar equivalence (Newman–Alexander) is explicitly not proved at the pin (module docstring of `Subdivision/Stellar/Equivalence.lean`), and neither this roadmap nor GeometricTopology §11.3 states it. If the intended route is a direct stellar one (for example Lickorish's), cite it. If it goes through Rourke–Sanderson, the comparison needs an owner. I could not settle this without the texts.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `IsRegular` | one-vertex circle; two-vertex circle; `n = 0` | `±1 ↦ v`, not injective; injective; ball `{0}`, sphere `∅` in `Fin 0 → ℝ` | sound | none |
| 1.1 closed cell ≅ ball, frontier ≅ sphere | `n = 0` | closed cell a point ≅ `{0}`; frontier `∅` ≅ `∅` | sound | none |
| 1.1 normality gloss | two-cell circle, `e` | frontier `{v,w}`; closed cells meeting it: `v,w,e,f`; union = circle | false | R02 |
| 1.1 Check, incidence units | `∂Δ³`, edge `{1,2}`, triangle `{1,3,4}` | incidence `0`; pinned lemma needs face hypothesis | false | R03 |
| 1.2 face poset Checks | cube `[0,1]³`; `∂Δⁿ`; two-cell circle | `8+12+6+1 = 27 = 3³`; `2ⁿ⁺¹ − 2` subsets; 4 vertices, 4 edges = 4-cycle | sound | none |
| 1.2 `face_antisymm`, `dim_lt_of_lt` | one-vertex circle (not regular); `S²` with one `0`-cell, one `2`-cell | `v < e`, dims `0 < 1`, antisymmetric; `v ⋖ t` with dims `0, 2` | antisymmetry general; cover needs regularity | C01 |
| 2.1 reconstruction | two-cell circle; minimal cell | `|Δ(P)|` 4-cycle ≅ `S¹`, `|Δ(P_≤e)|` = two segments = closed `e`; `|Δ(P_<v)| = ∅` = frontier | sound | R06 (locator) |
| 2.1 `exists_homeomorph_of_orderIso` | `C = D`, `e = id` | `h = id` works | sound | none |
| 2.2 recognition (`nonempty_orderIso_cells_iff`) | chain `a < b`; disk poset; empty `P` | `P_<b` a point, not `S⁻¹ = ∅` nor `S⁰`; `P_<t` = 4-cycle ≅ `S¹`, `P_<e` ≅ `S⁰`; both sides true | sound both directions | none |
| 2.2 PL form | Lean probe | 14-line statement elaborates | statable, absent | R05 |
| 3.1 `IsShelling` | `d = 0`; `∂` triangle; two triangles at a vertex | `|F_k ∩ F_j| = 0 = d`; `|ab ∩ bc| = 1 = d`; `|F₁ ∩ F₂| = 1 ≠ 2` | agrees with README Checks | R04 (equivalence unstated) |
| 3.1 thin ↔ ridges in two facets | antichain of `k`; chain `a < b`; two-cell circle | `[0̂,1̂]` has `k+2` / empty ridge in `k` facets; ridges in 1 facet / intervals of 3; all intervals 4 / ridges in 2 | sound both directions | none |
| 3.1 thin ↔ internal + end ranks (`d ≥ 1`) | chain `a < b` | internally thin; `b` covers 1 minimal; `P̂` not thin | sound | none |
| 3.2 Danaraj–Klee (`isCombinatorialSphere_of_isShellable`) | `∂Δ⁴`; suspension of two circles; void `K`, `d ≥ 1`; `d = 0` | any order, last facet meets 4 triangles; not strongly connected, so not shellable; vacuous hypotheses, so `hne` needed; two points = `∂Δ¹` | sound | R06 (locator) |
| 3.2 thin + shellable ⇒ sphere and CW poset | `P = ∂Δ²` faces; empty `P` | thin face lattice, hexagon `S¹`; thin and shellable but void, so `[Nonempty P]` needed | sound | C01 (`hpure`) |
| Worked example, cube | `n = 1`, `P = {v,w < e}` | `[v, 1̂] = {v, e, 1̂}`, 3 elements; `Δ(P)` a path (ball) | false | R01 |
| `isRegular_realizationCWComplex` | probe | closes in 4 lines | padding | C02 |
| `isThinInterior_fin_two`, `not_isThin_fin_two` | probe | one line each | padding | C02 |

- Downstream use: reconstruction (§2.1; consumed by FiniteStratifications at its head), 7 clauses: CW complex → Mathlib `Topology.CWComplex`; finite → `RelCWComplex.Finite`; Hausdorff → `T2Space`; regular → `IsRegular` (§1.1); face poset → `Cells` with the face preorder (§1.2); order complex → Tau Ceti `orderComplex` (preorders); realization and supports → Tau Ceti `Realization`, `x.val.support`.
- Downstream use: recognition (§2.2), 5 clauses: finite poset → Mathlib `Finite`; strict lower interval → `Set.Iio`; sphere → `Metric.sphere` in `EuclideanSpace ℝ (Fin d)`; face poset of a finite regular CW complex → §§1.1–1.2; PL characteristic maps → Tau Ceti `TauCeti.IsPLOn` (statable, absent: R05).
- Downstream use: thin and shellable ⇒ sphere (§3.2), 6 clauses: thin → `IsThin` on `WithBot (WithTop P)`; shellable → `IsShellable`; pure → Tau Ceti `IsPure`; combinatorial sphere → Tau Ceti `IsCombinatorialSphere`; regular CW decomposition → §2.2 and §2.1; PL characteristic maps → as above (R05).
- Elaboration: the file elaborates with only `sorry` warnings. `#check @name` of all 22 declarations was compared with the README. The one binder the elaboration drops (`[DecidableEq ι]` of `IsPseudomanifoldOfDim`) is not used by that definition.
- Dependency check: `depcheck: 55 roadmaps, 186 edges, 0 problem(s)`; section check: `sections: 0 finding(s) against 1871f3adfe78`.
- Library declarations opened at the pin: Mathlib `RelCWComplex` class, `Subcomplex`, `CWComplex.cellFrontier_subset_finite_openCell`, `disjoint_openCell_of_ne`, `openCell_nonempty`, `LocallyFinite.continuous`, `Continuous.isClosedEmbedding`, `PreAbstractSimplicialComplex`. Tau Ceti `orderComplex`, `IsPure`, `IsCombinatorialBall/Sphere`, `StellarEquivalentUpToRelabeling`, `realizationCWComplex`, `realizationCellEquiv`, `cellAttachingMap_realization_injective`, `isUnit_cellularIncidence_of_injective`, `IsPLOn`, `coneContraction`, `starToCone`, `IsCompact.isClosedEmbedding_domRestrict`.
- Cross-roadmap citations resolved: GeometricTopology §§1.6, 11.1, 11.3 (main); MobiusFunctionsOfLattices scope (main); EulerianPosetsAndCdIndex scope (main); FiniteStratifications at its head (consumer of §2.1).
- Source locators checked: Douglas–Dorn Lemma 3.27, Proposition 3.28, Terminology 3.29, Definition 1.204, Proposition 1.206, §1.3 (6). Björner 1984, Danaraj–Klee, Björner 1980, Lundell–Weingram and Rourke–Sanderson were not readable.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | GeometricTopology §11.1 | yes (main) | yes | realization, its CW structure, cones and joins |
| §2.2 | GeometricTopology §1.6 | yes (main) | yes | PL maps on compact sets, inverse criterion |
| §2.2 | GeometricTopology §11.1 | yes (main) | yes | polyhedron API |
| §3.2 | GeometricTopology §11.3 | yes (main) | partly | combinatorial balls, spheres and boundaries; unions of balls are §3.2's own (question) |

Overlap check: read FiniteStratifications, CombinatorialConvexPolytopes, IncidenceAlgebrasAndBinomialPosets, PlanarTopology, PolyhedralAndCubicalComplexesDictionary (open), and InverseGaloisAndArithmeticFundamentalGroupsPartII, ConnectedLayerFamilies, TeichmullerGeometry, EulerianPosetsAndCdIndex, MobiusFunctionsOfLattices (main). Nothing is shared. CombinatorialConvexPolytopes owns shellings of polytopes (its §3.4), this roadmap shellings of abstract simplicial complexes. FiniteStratifications, whose pull request carries an identical copy of this folder, consumes §2.1. Ownership against the open pull requests was checked by searching all open heads.

Source independence: 6 passages compared with 1 source (Douglas–Dorn), none shared beyond forced terms (at most 4 consecutive words, in the definition of a shelling); largest share Bjorner1984 and DouglasDorn2021, 3 of 10 README locators each; contents compared with DouglasDorn2021: independent; Björner 1984's text and contents could not be read.

Research link: Layer 2 is Björner's (1984) characterization of CW posets, and Layer 3 is the thin-and-shellable criterion that Douglas–Dorn (2021, Proposition 3.28 in the proof of Lemma 3.27) use to show that face posets of closed trusses are PL cellular; README summary and DouglasDorn2021 p. 147.

Scope: mainstream mathematics — headline targets are in Björner, European J. Combin. 5 (1984) (Crossref record for the DOI); Danaraj–Klee, Duke Math. J. 41 (1974) (Project Euclid landing page); Lundell–Weingram, Van Nostrand Reinhold (1969) and Rourke–Sanderson, Springer (1972) (as cited, not verified); no source author matches the pull request's author.

## Not verifiable

- Björner 1984, Propositions 3.1 and 4.5: no legal copy (the publisher's page is paywalled); cited by locator only.
- Danaraj–Klee 1974: the Project Euclid landing page has no PDF; no other legal copy found.
- Björner 1980 (Trans. Amer. Math. Soc. 260): the publisher refused the request; no legal copy found.
- Lundell–Weingram (1969), Chapter III, and Rourke–Sanderson (1972), Chapter 3: books with no legal copy.

Automatic checks set aside as false positives: the `letI` in the statement of `isRegular_realizationCWComplex`. At the pin the simplicial CW structure is a definition, not an instance, and the pinned library states its own lemmas about it in the same way.

## Source issues

- **Error** in DouglasDorn2021 at Proposition 3.28 with Terminology 3.29, p. 147: the source says a pure, shellable poset that is thin in its sense (length-two chains inside the poset only) realizes to a PL sphere; it should require thinness of the poset with a least and a greatest element adjoined (Björner's condition), since the two-element chain is a counterexample; affects a stated result.
- **Misprint** in DouglasDorn2021 at Terminology 3.29, p. 147: the source says a complex is pure of dimension `m` when its facets all have one dimension `d`; it should read dimension `m`; affects nothing.

## For the human reviewers

- Not tested: Björner 1984, the source with the largest share of locators (tied with Douglas–Dorn), is paywalled. Its text and table of contents were not read, so wording and arrangement were checked against Douglas–Dorn only.
