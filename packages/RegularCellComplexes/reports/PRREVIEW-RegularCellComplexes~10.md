# Review of RegularCellComplexes (pull request #7635 at 8b5ff4a)
**Verdict:** accepted

**Summary.** Accepted: the replacement arXiv v1 locators support the changed passages, and the two-element-chain counterexample remains correct. No finding or small correction remains; one previous format note remains. The earlier licence question is retained for human review.

## N01 — Some library declarations still omit their namespaces

In `TauCetiRoadmap/RegularCellComplexes/README.md`, lines 53 and 94, the full names are `TauCeti.AbstractSimplicialComplex.orderComplex` and `AbstractSimplicialComplex.RealizationCell.injOn_characteristicMap_closedBall`. Giving them in full would save a reader a search.

## Previous findings

The previous report had no blocking findings or small corrections.

- N01 — not repaired: README lines 53 and 94 still abbreviate the library namespaces; retained as N01 above.
- N02 — repaired: README lines 418–421 explicitly cite arXiv:2112.14700v1 and its verified item numbers; the README and Lean docstrings use those numbers consistently.

The previous questions about book numbering, “fundamental poset”, and the book's thinness hypothesis no longer apply: the book citations and that attribution have been replaced.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Thinness convention; `IsThinInterior` docstrings | Two-element chain a<b | Internal rank-two intervals: 0; augmented intervals [bottom,b], [a,top]: 3 elements each, not 4. Order-complex f-vector (2,1): interval, not S¹. | Counterexample holds; internal thinness is weaker. | ArXiv terminology restored. |
| §2.1 reconstruction | Closed edge with cells a,b,e | Order complex a–e–b: 3 vertices, 2 edges; strict lower interval at e: 2 points; closed edge and boundary have these homeomorphism types. | Cell and boundary correspondence agrees. | Proposition 1.206(3). |
| §2.2 recognition, both directions | Empty poset; singleton; a<b | Empty: both conditions true. Singleton: lower realization empty=S⁻¹; one 0-cell. Chain: lower realization at b has 1 point, not S⁰'s 2. | Source upper intervals become lower intervals under order duality. | Definition 1.204; Proposition 1.206(1)–(2). |
| §2.2 PL recognition | v,w<e,f<t | Lower interval at t: f=(4,4), S¹. Cone: f=(5,8,4), a disk; PL coning gives its characteristic map. | PL condition agrees with the cited definition. | Definition 1.219; Remark 1.220. |
| `isCombinatorialSphere_orderComplex_of_isThinInterior` | Chain a<b; circle v,w<e,f, d=1 | Chain end counts: 1≠2. Circle end counts: 2; augmented intervals: 4; Δ has f=(4,4), S¹. | End hypotheses exclude the counterexample and admit the circle. | Proposition 3.28 in docstring. |

Rows for untouched statements stand as in the previous review, of `6ee6ae4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | GeometricTopology §11.1 | yes, main | yes | Realization, CW structure, finite subcomplexes and cone geometry; README line 10027. |
| §2.2 | GeometricTopology §1.6 | yes, main | yes | Compact PL comparison and inverse criterion; README line 637. |
| §2.2 | GeometricTopology §11.1 | yes, main | yes | Realization and CW structure; README line 10027. |
| §3.2, changed theorem docstring | GeometricTopology §11.3 | yes, main | yes | Combinatorial balls, spheres and their PL structures; README line 10484. |

- Sources: seven DouglasDorn2021 items checked in arXiv v1: Definition 1.204, Proposition 1.206, Definition 1.219, Remark 1.220, Lemma 3.27, Proposition 3.28 and Terminology 3.29; the last three are on printed p. 147.
- Seeded sample: changed citations in §§2.1–2.2 and thinness citations affecting §§3.1–3.2 checked; §§1.1–1.2 have no changed passage. No target, source work or layer was added.
- Library: reopened `TauCeti/AlgebraicTopology/SimplicialComplex/OrderComplex.lean:67` and `TauCeti/AlgebraicTopology/SimplicialComplex/Realization/CWComplex/Basic.lean:75`; the two namespaces in N01 are confirmed.
- Lean: direct elaboration exits 0 with 14 `sorry` warnings only. All 21 supplied elaborated signatures were compared with the text; none changed. The omitted `DecidableEq` binder of the ridge predicate is unnecessary, not a missing mathematical hypothesis.
- Automatic checks: all passed, including the targeted build and supplier-gap check. Independent reruns: `depcheck: 136 roadmaps, 675 edges, 0 problem(s)`; `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Scope of changes: no file outside this folder differs from the merge base; no fingerprint transition is due; `core = true` is present. The pull request title and description match this head, including the source version and the order before #7637.
- Filed text: none found.

Overlap check: read GeometricTopology, FiniteStratifications, CombinatorialConvexPolytopes, PlanarTopology, Trusses, IncidenceAlgebrasAndBinomialPosets, LabelledPosetsAndRankSelection and InverseGaloisAndArithmeticFundamentalGroupsPartII. Order complexes are supplied by Tau Ceti; GeometricTopology owns their realization geometry; RegularCellComplexes owns regular-CW reconstruction and recognition; FiniteStratifications owns stratifications; CombinatorialConvexPolytopes owns polytopal shellings. No new ownership is introduced. The description orders the conflicting RegularCellComplexes copy in #7637 after this pull request.

Source independence: changed passages only — eight passages compared with one source, DouglasDorn2021 arXiv v1; no copied expression found. DouglasDorn2021 retains the largest share, seven of 21 distinct result/section locators. No layer changed; the arrangement comparison was not repeated. The cited version's text and contents are available, so the previous book-access limitation is removed.

Research link: Layer 2 is Björner's (1984) characterization of CW posets; Layer 3 is the thin-and-shellable criterion that Dorn–Douglas (2021) use to show that face posets of closed trusses are PL cellular (arXiv v1 Proposition 3.28 in the proof of Lemma 3.27). Rests on the README's summary and on DouglasDorn2021, arXiv v1, printed p. 147.

Scope: mainstream mathematics — headline targets are in Björner, European J. Combin. 5 (1984), Danaraj–Klee, Duke Math. J. 41 (1974), Lundell–Weingram, Van Nostrand Reinhold (1969) (venues as cited, not re-opened this round); Lickorish, Geom. Topol. Monogr. 2 (1999), read from the article's own pages; no source author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Prior limitations stand: Björner 1984 is settled as uncertified; Lundell–Weingram and Danaraj–Klee were not read. No changed passage adds a locator into them.

## Source issues

- **Error** in DouglasDorn2021 at Proposition 3.28 with Terminology 3.29, printed p. 147 (arXiv v1): the source says purity, shellability and internal thinness imply a PL sphere; it should be thinness of the augmented poset, including both end ranks; the two-element chain satisfies the printed hypotheses but realizes to an interval; affects a stated result.
- **Misprint** in DouglasDorn2021 at Terminology 3.29, printed p. 147 (arXiv v1): the source says purity of dimension m means that all facets have dimension d; it should be dimension m; affects nothing.

## For the human reviewers

- Licence: CombinatorialConvexPolytopes (open pull request #4859) records that google-deepmind/formal-papers (Apache-2.0) defines `PreAbstractSimplicialComplex.IsShellingOrder`; `IsShelling` in `TauCetiRoadmap/RegularCellComplexes/Suggested.lean`, line 171, was not compared with it.
