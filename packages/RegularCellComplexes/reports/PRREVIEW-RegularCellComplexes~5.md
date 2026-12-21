# Review of RegularCellComplexes (pull request #7635 at 958401a)
**Verdict:** accepted

**Summary.** Accepted: the eight-line update repairs the zero-dimensional shelling convention and explains the PL inverse clause without changing the Lean signatures. The PR description now records the conflicting copy and its merge order; no finding or small correction remains. One existing namespace format note remains, and the earlier formalisation comparison remains for human reviewers.

## N01 — Some library declarations still omit their namespaces

In `TauCetiRoadmap/RegularCellComplexes/README.md`, lines 53 and 92, the full names are `TauCeti.AbstractSimplicialComplex.orderComplex` and `AbstractSimplicialComplex.RealizationCell.injOn_characteristicMap_closedBall`. Giving the full names would save readers a search (the previous N01).

## Previous findings

The previous report accepted the mathematics; its earlier R01–R06 repairs remain unchanged.

- R01 — repaired: the worked example still distinguishes the boundary of the cube from the cube itself.
- R02 — repaired: §1.1 still identifies the frontier as the union of the closed cells it contains.
- R03 — repaired: the incidence Check still distinguishes units for faces from zero for nonfaces.
- R04 — repaired: §3.1 still states the equivalence of shelling definitions, not a decision procedure.
- R05 — repaired: the PL recognition theorem remains in `Suggested.lean`; its docstring now explains the inverse clause.
- R06 — repaired: the corrected source locators remain unchanged.
- C01 — repaired: the description explicitly puts #7635 first and requires #7637 to rebase and drop its competing copy.
- C02 — repaired: `Suggested.lean`, lines 146–148, derives the PL inverse from injectivity on the compact ball and GeometricTopology §1.6.
- C03 — repaired: README lines 231–233 count the empty face in dimension −1 and make every vertex ordering a shelling in dimension zero.
- N01 — not repaired: abbreviated library names remain; retained above as a nonblocking format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.1 zero-dimensional shelling | Three distinct vertices, any ordering | Distinct singleton facets intersect in ∅; cardinality 0 = d; generated intersection {∅} has dimension −1 = d−1. | Agrees with `IsShelling` | C03 repaired |
| §3.1 boundary case | One vertex | No pair i < j; no attachment condition in either definition. | Both true | none |
| §2.2 PL inverse clause | Edge with endpoints a,b; t ∈ [−1,1] | f(t)=((1−t)/2,(1+t)/2); g(u,v)=v−u; g(f(t))=t; endpoint values −1,1. | Forward and inverse affine | C02 repaired |
| §2.2 zero-dimensional characteristic map | A minimal element | Ball in ℝ⁰ has one point; closed cell one point; both maps constant, inverse composites identity. | Both PL | none |

Rows for untouched statements stand as in the previous review of `0a9493d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | GeometricTopology §1.6 | yes, main | yes | Compact PL comparison and finite-simplex inverse criterion, lines 641–653. |
| §2.2 | GeometricTopology §11.1 | yes, main | yes | Realization, CW structure, barycentric coordinates and cones, lines 10027–10061. |

- Changed passages: 2; unchanged Lean signatures: 21; no new target, source, layer or outside-folder change; `core = true` present.
- Source comparison: Wachs §3.1, definition preceding Exercise 3.1.1; the empty-face convention gives the computed dimension −1. Other seeded targets are untouched.
- Pinned inputs opened: `TauCeti/Topology/PL/Compact.lean:41`, `Inverse.lean:48`, `Simplicial.lean:78`, `Map.lean:186,194`; finite subdivisions plus injectivity give the inverse criterion's independent image vertices.
- PR title and description match the addition of this folder, its targets and suppliers; the conflicting #7637 copy has an explicit merge order.
- Automatic gate passed every check, including supplier gaps; the worker's targeted build passed; direct `lake env lean` elaboration exited 0 with only 14 `sorry` warnings.
- Dependency output: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 1871f3adfe78 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Filed text: none found.

Overlap check: the previous audit of FiniteStratifications, CombinatorialConvexPolytopes, IncidenceAlgebrasAndBinomialPosets, PlanarTopology, Trusses, InverseGaloisAndArithmeticFundamentalGroupsPartII, ConnectedLayerFamilies and TeichmullerGeometry stands; the changes introduce no ownership claim. The existing FiniteStratifications conflict is now expressly ordered in the description.

Source independence: changed passages only — the shelling paragraph compared with Wachs §3.1, and the inverse docstring with the pinned PL inputs (2 passages, 1 literature source plus library statements); no copied expression or reused material found. Largest locator share remains DouglasDorn2021, 7 of 21. No layer changed; the previous independent-arrangement assessment stands.

Research link: Layer 2 is Björner's (1984) characterization of CW posets; Layer 3 is the thin-and-shellable criterion that Douglas–Dorn (2021, Proposition 3.28 in the proof of Lemma 3.27) use to show that face posets of closed trusses are PL cellular. Rests on the README's summary and on DouglasDorn2021, p. 147.

Scope: mainstream mathematics — headline targets are in Björner, European J. Combin. 5 (1984), Danaraj–Klee, Duke Math. J. 41 (1974), Lundell–Weingram, Van Nostrand Reinhold (1969) (venues as cited, not re-opened this round); Lickorish, Geom. Topol. Monogr. 2 (1999), read from the article's own pages; no source author matches the pull request's author.

## Not verifiable

- Prior limitations stand: Björner 1984 is settled as uncertified; Lundell–Weingram and Danaraj–Klee were not directly read. No changed passage introduces a locator into them.

## Source issues

- none

## For the human reviewers

- Licence: CombinatorialConvexPolytopes (open pull request #4859) records that google-deepmind/formal-papers (Apache-2.0) defines `PreAbstractSimplicialComplex.IsShellingOrder`; `IsShelling` in `TauCetiRoadmap/RegularCellComplexes/Suggested.lean`, line 171, was not compared with it.
