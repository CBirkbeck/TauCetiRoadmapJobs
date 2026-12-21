# Review of RegularCellComplexes (pull request #7635 at 0a9493d)
**Verdict:** accepted

**Summary.** Accepted: no finding. The six findings of the previous review are repaired at this head (the cube example, the normality gloss, the incidence Check, the decision procedure, the PL form of recognition in `Suggested.lean`, the locators), and the full pass over every statement found nothing false. There are three small corrections and one format note, none blocking. For the human reviewers there is one point: a public formalisation with an abstract shelling definition that was not compared with this file.

## C01 — The FiniteStratifications pull request (#7637) carries an earlier copy of this folder, and the two heads conflict; neither text says which is rebased

#7637 adds `TauCetiRoadmap/RegularCellComplexes/` as well, in the text this pull request had before its repairs: its Conventions still read "A graded poset is *thin* if every interval `[x, z]` of rank `2`…" and cite "Douglas–Dorn, Lemma 3.27", and its `README.md` differs from this head in 329 lines. The two cannot both merge as they stand, and whichever merges second would restore or lose the repairs. The description here says only "No open pull request must merge before this one".

Add a sentence to the description: this pull request merges first, and #7637 is rebased on it and drops its copy of the folder (FiniteStratifications then cites RegularCellComplexes §2.1 as it is on main).

## C02 — §2.2 asks for characteristic maps "piecewise linear on the closed ball with piecewise-linear inverse on the closed cell"; `exists_isRegular_isPLOn_of_isCombinatorialSphere` states only the first half

A reader matching the PL form (README line 199) to its Lean statement finds `TauCeti.IsPLOn` asserted for the map on `closedBall 0 1` and nothing for the inverse. The two agree: the map is injective on the compact ball (regularity is in the conclusion), and an injective PL map of a compact polyhedron has a PL inverse on its image (the inverse criterion consumed from GeometricTopology §1.6), so no stated result changes.

Either say so in the docstring ("the inverse on the closed cell is then PL, by regularity and the inverse criterion"), or add the clause for the inverse to the statement.

## C03 — The definition of a shelling in §3.1 does not say what it means in dimension `0`, where §3.2 uses it

The definition (line 221) asks that the intersection be "pure of dimension `d − 1`, that is, a nonempty union of facets of the boundary of `F_j`". For `d = 0` the facet `F_j` is a vertex and its intersection with the earlier vertices is empty as a set of points, so a reader may conclude that two points are not shellable. The next bullet's form, `|F_k ∩ F_j| = d = 0`, makes every `0`-dimensional complex shellable, which is what `IsShelling` says and what §3.2 ("In dimension `0` the complex is two points") and the rank-zero Check need.

One clause repairs it: "for `d = 0` the boundary of a vertex is the complex whose only face is the empty one, so the condition holds for every order".

## N01 — Several pinned declarations are named without their namespaces

For example `AbstractSimplicialComplex.orderComplex` (Conventions; it is `TauCeti.AbstractSimplicialComplex.orderComplex`), `injOn_characteristicMap_closedBall` (`AbstractSimplicialComplex.RealizationCell.…`), `IsCombinatorialSphere`, `PLHomeomorphic`, `link`, `join` (`PreAbstractSimplicialComplex.…`) and `isUnit_cellularIncidence_of_injective` (`TauCeti.…`). The supplier contracts give the files, so each can be found; the full names would save the search.

## Earlier findings

- R01 (cube example): repaired. The example now reads "The boundary of the cube `[0, 1]ⁿ`, `n ≥ 1` … is thin", and adds that for the cube itself "the interval `[F, 1̂]` has three elements". Checked for `n = 1`: boundary = two points, `P̂` has `[0̂, 1̂]` with four elements.
- R02 (normality gloss): repaired. "`cellFrontier n i` is the union of the closed cells it contains, all of dimension less than `n`."
- R03 (incidence Check): repaired. Units for faces by the two pinned lemmas (`n ≥ 1` and `n = 0`), `0` for a cell that is not a face by `cellularIncidence_eq_zero_of_not_mem_cellFrontier`; the three declarations and their hypotheses were opened at the pin.
- R04 (decision procedure): repaired. The bullet now states the equivalence of the two forms of a shelling and nothing computational.
- R05 (PL form absent from Lean): repaired. `exists_isRegular_isPLOn_of_isCombinatorialSphere` is stated and elaborates (see C02 for its inverse clause).
- R06 (locators): repaired. §2.1 cites Björner 1984, §3, through Douglas–Dorn, Proposition 1.206(3); §3.2 cites Wachs, Theorem 3.1.11, and Lickorish, Definitions 3.1, 3.3, Theorems 3.6, 3.8, 3.9 and Lemma 3.7; §3.1 cites Wachs, Theorems 3.1.5 and 3.1.6; the PL form says that it is derived from pinned inputs. All but Björner's were read at their locators.
- C01–C06, N01 and the question on the ball step: all taken up (general antisymmetry as `Cells.le_antisymm`, `hpure` dropped, the three padding statements removed, the three pointers corrected, Douglas–Dorn locators corrected, "§§1.6, 11.1, 11.3", the ridge condition named as such, the declarations named in the README, the stellar route through Lickorish stated).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `IsRegular`, closed cell ≅ ball, frontier ≅ sphere | one-vertex circle; two-cell circle; `n = 0` | `±1 ↦ v`, not injective; injective; `Fin 0 → ℝ`: ball `{0}`, sphere `∅`, frontier `∅` | sound | none |
| 1.1 normality (`exists_subcomplex_eq_closedCell`) | two-cell circle, `e`; `S²` with cells of dim 0, 2 | frontier `{v, w}` = union of closed cells `v`, `w` it contains; frontier `{v}` a subcomplex though not regular | sound | none |
| 1.1 Check, incidence | `∂Δ³`: edge `{1,2}` in `{1,2,3}`; edge `{1,2}` and `{1,3,4}` | face: `±1`, pinned lemma hypotheses met; open edge misses frontier, incidence `0` | sound | none |
| 1.2 `Cells.le_antisymm`, `Cells.dim_lt_of_lt` | one-vertex circle (not regular, no T2 used) | `v < e`, dims `0 < 1`; Mathlib frontier lemma needs no `T2Space` | sound in stated generality | none |
| 1.2 `dim_eq_add_one_of_covBy` | `S²` with cells of dim 0, 2; two-cell circle | cover `v ⋖ t` with dims `0, 2` (not regular); covers raise dim by 1 | regularity needed and present | none |
| 1.2 Checks | cube `[0,1]³`; `∂Δⁿ`; two-cell circle | `8+12+6+1 = 27`; `2ⁿ⁺¹ − 2` subsets; 4 chains of length 2, a 4-cycle | sound | none |
| 2.1 reconstruction | two-cell circle; a `0`-cell `c` | `|Δ(P_≤e)|` two segments = closed `e`; `{support < c} = ∅` = frontier | sound | none |
| 2.1 `exists_homeomorph_of_orderIso` | `C = D`, `e = id` | `h = id` satisfies it | sound | none |
| 2.2 `nonempty_orderIso_cells_iff` | chain `a < b`; disk poset; `P = ∅`; `d = 0` | `P_<b` a point, no sphere; `P_<t` 4-cycle ≅ `S¹`; both sides true; unit sphere of `Fin 0` is `∅` | sound both directions | none |
| 2.2 PL form (`exists_isRegular_isPLOn_…`) | minimal `x`; disk poset | disjunct `IsMin x` covers the void complex (no `−1` in `ℕ`); `Δ(P_<t)` the 4-cycle, a combinatorial 1-sphere (one weld gives `∂Δ²`) | sound; inverse clause only in prose | C02 |
| 3.1 `IsShelling` vs. the definition | `d = 0`, two points; `∂` triangle; two triangles at a vertex | `|F_k ∩ F_j| = 0 = d`; `|ab ∩ bc| = 1 = d`; `|F₁ ∩ F₂| = 1 ≠ 2` | agree for `d ≥ 1`; `d = 0` unstated in prose | C03 |
| 3.1 `isThin_withBot_withTop_iff` | antichain of `k`; chain `a < b`; two-cell circle | `[0̂,1̂]` has `k+2`, empty ridge in `k` facets; intervals of 3, ridges in 1 facet; intervals of 4, ridges in 2 | sound both directions | none |
| 3.1 `…_iff_isThinInterior` (`d ≥ 1`) | chain `a < b`; two-cell circle | internally thin, `card (Iio b) = 1 ≠ 2`, `P̂` not thin; `card (Iio e) = 2`, `card (Ioi v) = 2`, thin | sound | none |
| 3.2 ball step | `d = 2`, `k = 2` facets of `∂σ`; whole `∂σ` | union = `∂Δ¹ ∗ Δ⁰`, a 1-ball; `a∗∂σ ∪ b∗∂σ = ∂Δ¹ ∗ ∂Δ²`, pinned join sphere | sound; Lickorish 3.6, 3.9 hypotheses met | none |
| 3.2 `isCombinatorialSphere_of_isShellable` | `∂Δ⁴`; void `K`, `d ≥ 1`; `d = 0`; one facet; suspension of two circles | last facet meets 4 ridges; hypotheses vacuous, so `hne` needed; two points = `∂Δ¹`; ridges in 1 facet, excluded; not strongly connected, not shellable | sound | none |
| 3.2 `isCombinatorialSphere_orderComplex` | `P` = faces of `∂Δ²`; antichain of 2; one point; rank-one `x` | thin, hexagon; thin, `S⁰`, both minimal; `[0̂,1̂]` has 3, not thin; `P_<x` two points, `S⁰` | sound | none |
| 3.2 `…_of_isThinInterior` | chain `a < b` | end-rank hypothesis fails (`1 ≠ 2`), so the path is excluded | sound | none |
| Worked example, cube boundary | `n = 1`; `n = 2` | two points, `P̂` thin; square boundary, 8-cycle, thin | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | GeometricTopology §11.1 | yes (main) | yes | realization, its CW structure, closed stars as cones and joins |
| §2.2 | GeometricTopology §1.6 | yes (main) | yes | `TauCeti.IsPLOn`, compact comparison, inverse criterion |
| §2.2 | GeometricTopology §11.1 | yes (main) | yes | polyhedron API |
| §3.2 | GeometricTopology §11.3 | yes (main) | yes | `IsCombinatorialBall`, `IsCombinatorialSphere`, `IsCombinatorialManifold`, boundaries |

- Downstream use: reconstruction (§2.1; FiniteStratifications at its open head cites it in its §§2 and 3), 7 clauses: CW complex → Mathlib `Topology.CWComplex`; finite → `RelCWComplex.Finite`; Hausdorff → `T2Space`; regular → `IsRegular` (§1.1); face poset → `Cells` (§1.2); order complex → Tau Ceti `orderComplex`; realization and supports → Tau Ceti `Realization`, `x.val.support`. Stated in Lean.
- Downstream use: recognition (§2.2, the README's second headline), 5 clauses: finite poset → `Finite`; strict lower interval → `Set.Iio`; sphere → `Metric.sphere` in `EuclideanSpace ℝ (Fin d)`; face poset of a finite regular CW complex → §§1.1–1.2; PL characteristic maps → `TauCeti.IsPLOn`. Stated in Lean, both forms.
- Downstream use: thin and shellable ⇒ sphere (§3.2; the form Douglas–Dorn, Proposition 3.28, use), 5 clauses: thin → `IsThin` on `WithBot (WithTop P)`; shellable → `IsShellable`; combinatorial sphere → Tau Ceti `IsCombinatorialSphere`; lower intervals → `Set.Iio`; regular CW decomposition → §2.2. Stated in Lean.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (14 declarations). The elaborated types of all 21 declarations were compared with the README; the one section binder not kept (`[DecidableEq ι]` of `IsPseudomanifoldOfDim`) is not used by that definition. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `exact?`) on a copy of the file: none of the 14 theorems closes.
- Dependency check: `depcheck: 63 roadmaps, 224 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1871f3adfe78`. No change outside the folder.
- Source locators read at the text: 17 (Lickorish, Definitions 3.1, 3.3, Lemma 3.7, Theorems 3.6, 3.8, 3.9 with their printed pages 304–308; Wachs, Theorems 3.1.5, 3.1.6, 3.1.11, 3.1.12; Douglas–Dorn, Definitions 1.204, 1.219, Proposition 1.206(1)–(3), Remark 1.220, Proposition 3.28, Terminology 3.29, p. 147).
- Library declarations opened at the pin: Mathlib `CWComplex.cellFrontier_subset_finite_openCell`, `RelCWComplex.disjoint_openCell_of_ne`, `RelCWComplex.openCell_nonempty`, `LocallyFinite.continuous`, `Continuous.homeoOfEquivCompactToT2`, `PreAbstractSimplicialComplex`; Tau Ceti `isUnit_cellularIncidence_of_injective`, `isUnit_cellularIncidence_zero_of_injective`, `cellularIncidence_eq_zero_of_not_mem_cellFrontier`, `realizationCWComplex`, `injOn_characteristicMap_closedBall`, `IsCompact.isClosedEmbedding_domRestrict`, `Topology.IsClosedEmbedding.relCWComplex`, `starToCone`, `orderComplex`, `orderComplexMap`, `orderComplexRealizationHomeomorph`, `IsPure`, `IsPure.link`, `link`, `join`, `simplex`, `simplexBoundary`, `IsCombinatorialBall`, `IsCombinatorialSphere`, `StellarEquivalentUpToRelabeling`, `plHomeomorphic_standardSimplexBoundary`, `PLHomeomorphic`, `IsPLOn`, `IsPLOn.coneMap`, `isCombinatorialSphere_manifoldBoundary`, the two join lemmas. No shelling, thinness, regularity of CW complexes, starring, Newman or Alexander theorem exists at either pin.
- Cross-roadmap citations resolved: GeometricTopology §§1.6, 11.1, 11.3 (main); MobiusFunctionsOfLattices scope (main, excludes shellability); EulerianPosetsAndCdIndex (main); FiniteStratifications (open head, consumer of §2.1).

Overlap check: read FiniteStratifications, CombinatorialConvexPolytopes, IncidenceAlgebrasAndBinomialPosets, PlanarTopology, Trusses (open) and InverseGaloisAndArithmeticFundamentalGroupsPartII, ConnectedLayerFamilies, TeichmullerGeometry (main); nothing shared. CombinatorialConvexPolytopes owns shellings of simplicial polytopes (its §3.4, its own `IsShelling` on facets of a polytope, another namespace), this roadmap shellings of abstract complexes; IncidenceAlgebrasAndBinomialPosets and GradedPosetsAndGeometricLattices exclude shellability; FiniteStratifications owns the open-cell stratification and consumes §2.1 (its pull request's copy of this folder: C01).

Source independence: 17 passages compared with 3 sources (Lickorish, Wachs, Douglas–Dorn), none shared beyond statements of a dozen words that can be written one way (at most 6 consecutive words, the link theorem); largest share DouglasDorn2021, 7 of 21 locators; contents compared with DouglasDorn2021: independent (its locators come from its §1.3 and §3.2.1 only). Björner 1984 and Lundell–Weingram were not read.

Research link: Layer 2 is Björner's (1984) characterization of CW posets; Layer 3 is the thin-and-shellable criterion that Douglas–Dorn (2021, Proposition 3.28 in the proof of Lemma 3.27) use to show that face posets of closed trusses are PL cellular. Rests on the README's summary and on DouglasDorn2021, p. 147.

Scope: mainstream mathematics — headline targets are in Björner, European J. Combin. 5 (1984), Danaraj–Klee, Duke Math. J. 41 (1974), Lundell–Weingram, Van Nostrand Reinhold (1969) (venues as cited, not re-opened this round); Lickorish, Geom. Topol. Monogr. 2 (1999), read from the article's own pages; no source author matches the pull request's author.

## Not verifiable

- Björner 1984, §3, Propositions 3.1 and 4.5: paywalled, cited by locator only; the statements were checked against Douglas–Dorn, Propositions 1.206 and 3.28, and Wachs, Theorem 3.1.12, which attribute them to it.
- Lundell–Weingram (1969), Chapter III, §2 (regular complexes are normal): a book with no legal copy in the sources cache; the statement was checked by its proof route only.
- Danaraj–Klee 1974: not read; the theorem was checked as Wachs, Theorem 3.1.11, which the README cites for it.

## Source issues

- **Error** in DouglasDorn2021 at Proposition 3.28 with Terminology 3.29, p. 147: the source says a pure, shellable poset that is thin in its sense (length-two chains inside the poset only) realizes to a PL sphere; it should require thinness of the poset with a least and a greatest element adjoined (Björner's condition), since the two-element chain is a counterexample; affects a stated result.
- **Misprint** in DouglasDorn2021 at Terminology 3.29, p. 147: the source says a complex is pure of dimension `m` when its facets all have one dimension `d`; it should read dimension `m`; affects nothing.

## For the human reviewers

- Licence: the README of CombinatorialConvexPolytopes (open pull request #4859) records that google-deepmind/formal-papers (Apache-2.0) defines `PreAbstractSimplicialComplex.IsShellingOrder`; `IsShelling` in `TauCetiRoadmap/RegularCellComplexes/Suggested.lean` (line 169) was not compared with it.
