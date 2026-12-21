# Review of RegularCellComplexes (pull request #7637 at d317311)
**Verdict:** accepted

**Summary.** Accepted: the normality correction repairs the remaining finding, and the dimension split and thinness abbreviation introduce no new defect. There are no small corrections or format notes. The earlier licence and unread-source notes remain for human reviewers.

## Previous findings

- R01 — repaired: §1.1, line 82, now says the frontier is the union of the closed cells it contains, all of smaller dimension.
- C01 — repaired: the description identifies the diverged copies, specifies that #7635's text is kept, and accurately compares the present declarations and routes.
- C02 — repaired: §1.2 separates strict dimension increase for arbitrary CW complexes from the cover formula for regular complexes; Suggested.lean, lines 101 and 108, states both with the corresponding hypotheses.
- N01 — repaired: Suggested.lean, line 229, defines `IsThinInterior P` as `IsThin P`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 frontier as union of contained closed cells | two-edge circle; vertex | Edge frontier = {v,w}; contained closed cells = {v}, {w}; union = {v,w}. Vertex frontier = ∅ = empty union. | equality holds | R01 repaired |
| §1.1 exclusion of merely intersecting cells | triangle 012 in ∂Δ³ | Frontier contains edges 01, 02, 12; their union equals frontier. Edge 03 intersects at 0 but is not contained. | previous counterexample excluded | R01 repaired |
| §1.2 partial order and strict dimension increase; `Cells.dim_lt_of_lt` | minimal CW structure on S²; equal cells | v<t gives 0<2; mutual inclusion only for equal cells, dimensions equal; c<c is false. | no regularity or separation needed | split correct |
| §1.2 cover formula; `IsRegular.dim_eq_add_one_of_covBy` | regular interval; minimal S² | Interval v⋖e: 1=0+1. S² v⋖t: 2≠0+1; characteristic map collapses boundary, so regularity fails. | hypothesis excludes counterexample | split correct |
| §1.2 faces in every lower dimension | closed 2-simplex | Top dimension 2; proper face dimensions {0,1}; covers have dimensions (0,1) and (1,2). | retained consequence holds | none |
| §3.1 `IsThinInterior` | chain a<b; three-element chain a<b<c; diamond | a<b: both predicates true vacuously; a<b<c: interval card 3≠4, both false; diamond: card 4=4, both true. | definitionally unchanged | abbreviation correct |
| §3.1 dependent augmented-thinness comparison | a<b; circle face poset | a<b: internal true, end counts 1≠2, augmented false. Circle: end counts 2=2, augmented intervals card 4=4. | dependent statements unchanged | none |

Untouched adversarial rows stand as in the previous review of 9f47ead.

- Source locators: rechecked DouglasDorn2021 Terminology 3.29 and Proposition 3.28, printed p. 147; changed §1.1 locator remains unread, and §1.2 supplies a derivation. No new source or layer.
- Pinned library: opened Mathlib/Topology/CWComplex/Classical/Basic.lean, lines 270, 278, 295, 914, 929, 1025 and 1039: open cells are nonempty, closed cells lie in their skeleton, frontiers in lower skeletons, and higher open cells are disjoint from lower skeletons. These support the changed dimension argument without Hausdorffness.
- Elaborated types: compared all 22 supplied signatures with the README and reran `#check @` for the three changed declarations. The cover theorem retains regularity and Hausdorffness; strict increase needs neither. The unchanged dropped `DecidableEq` binder of `IsPseudomanifoldOfDim` is unused by its body.
- Lean: independent `lake env lean` of Suggested.lean succeeds, with 14 `sorry` warnings only; neither changed dimension theorem closes with `rfl`, `simp` or `infer_instance` on a scratch copy. No new library duplicate found in the pinned CW files.
- Automatic checks: all worker checks passed, including the targeted build and supplier-gap check. Independent dependency output: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 1871f3adfe78 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Cross-roadmap impact: changed §§1.1–1.2 have no cross-roadmap Needs citation; the definition change in §3.1 is transparent. FiniteStratifications §2.1 still consumes the unchanged three-clause reconstruction theorem. No changes outside the two declared folders; metadata retains `core = true`; no fingerprint classification is required.
- Overlap check: prior scope readings of CombinatorialConvexPolytopes, IncidenceAlgebrasAndBinomialPosets, PlanarTopology, PolyhedralAndCubicalComplexesDictionary, InverseGaloisAndArithmeticFundamentalGroupsPartII, ConnectedLayerFamilies and TeichmullerGeometry stand; additionally read LabelledPosetsAndRankSelection, which owns labelled partitions and flag enumeration, not CW face dimensions or shellability. Abstract shellability remains here, polytope shellings in CombinatorialConvexPolytopes. Read #7635's declarations and relevant README passages: the description now accurately states the differences and merge order.
- Filed text: none found.

Source independence: changed passages only; one changed thinness docstring compared with DouglasDorn2021 Terminology 3.29, no borrowed expression beyond standard terminology. The dimension prose was compared with the pinned CW definitions and lemmas; the normality source remains unread. Largest locator shares remain Wachs2006 and DouglasDorn2021, 4 of 13 each, as counted previously. No layer was added, removed or reordered; the earlier independent-arrangement assessment stands. Björner 1984 remains unread.

Research link: §3.2 is Björner's thin-and-shellable criterion (1984, Prop. 4.5; Wachs 2006, Theorem 3.1.12), which Dorn–Douglas (2021, Proposition 3.28 in the proof of Lemma 3.27) use to show that face posets of closed trusses are PL cellular; §2.1 is their Proposition 1.206(3). Rests on the README and both texts read.

Scope: mainstream mathematics — Björner, European J. Combin. 5 (1984) and Trans. Amer. Math. Soc. 260 (1980); Danaraj–Klee, Duke Math. J. 41 (1974), venues verified through Crossref metadata in the earlier round of this review; Wachs, IAS/Park City lecture notes (arXiv copy read); no cited work is the pull request author's.

## Not verifiable

- Lundell–Weingram, Chapter III, §2: no legal copy available for the changed normality sentence; checked the corrected equality and previous counterexamples directly.
- Björner 1984, Propositions 3.1 and 4.5: settled as uncertified; no renewed request. Earlier limitations for Rourke–Sanderson Chapter 3 and Danaraj–Klee 1974 concern unchanged passages and stand.

## Source issues

- **Error** in DouglasDorn2021 at Proposition 3.28, p. 147 (arXiv v1): the source says a pure shellable internally thin poset realizes to a PL sphere; it should require thinness after adjoining least and greatest elements; affects a stated result.

## For the human reviewers

- Prior formalisation: CombinatorialConvexPolytopes' README names PaperLib's `AlgebraicTopology/SimplicialComplex/Shellability.lean`. The earlier review found `IsShellable (K) (d)` there, matching the name and binders in TauCetiRoadmap/RegularCellComplexes/Suggested.lean, now line 201. Licence not read.
- Not tested: Björner 1984 carries two headline locators and neither its text nor its contents could be read legally; wording and arrangement were not compared with it.
