# Review of RegularCellComplexes (pull request #7635 at 6ee6ae4)
**Verdict:** accepted

**Summary.** Accepted: the update only renumbers the Dorn–Douglas citations to the book version and adds the two-element chain as the reason the unaugmented thinness condition needs the end-rank conditions; that sentence is true and no Lean signature changed. The cited statements were confirmed in arXiv v1 at the corresponding items, but the book's own numbers could not be read, so they are unverified. No finding and no small correction; two format notes, one question for the author, and the earlier licence note for the human reviewers.

## N01 — Some library declarations still omit their namespaces

In `TauCetiRoadmap/RegularCellComplexes/README.md`, lines 53 and 92, the full names are `TauCeti.AbstractSimplicialComplex.orderComplex` and `AbstractSimplicialComplex.RealizationCell.injOn_characteristicMap_closedBall`. Giving them in full would save a reader a search (carried from the previous review).

## N02 — The Dorn–Douglas items can no longer be found from the open version

The References entry (README lines 419–424) says that arXiv:2112.14700 is numbered differently but does not give its numbers, and the book is not openly readable, so a reader holding only the arXiv text cannot locate the items. The arXiv v1 numbers, each checked against that text, could stand beside the book's: Definition 1.204 and Proposition 1.206 (cellular posets), Definition 1.219 and Remark 1.220 (PL cellular posets), Lemma 3.27, Proposition 3.28 and Terminology 3.29 (thin shellable posets). One parenthesis in the References entry would do.

## Questions for the author

- Do the book's items carry the numbers now cited (Definition 1.3.13, Proposition 1.3.15, Definition 1.3.18, Remark 1.3.19, Proposition 3.3.19, Terminologies 3.3.20–3.3.22, Lemma 3.3.23), and does the book say "fundamental poset" where §§2.1 and 2.2 (README lines 162 and 192) now attribute that term to it? The arXiv version says "entrance path poset" throughout and never "fundamental poset", and no legal copy of the book could be opened: the arXiv record has v1 only, and the book's page on the first author's site lists the final version as published by the AMS without a file.
- Does the book's Proposition 3.3.19 still state the sphere conclusion under purity, shellability and the unaugmented thinness alone? The README's sentence that it "fails for the two-element chain" was checked against the arXiv statement (Proposition 3.28 with Terminology 3.29); if the book added a hypothesis, the sentence should say which version it speaks of.

## Previous findings

The previous report had no finding and no small correction; its one format note is accounted for.

- N01 — not repaired: README lines 53 and 92 still write `AbstractSimplicialComplex.orderComplex P` and the characteristic-map injectivity lemma without their full namespaces; kept above as a format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, thinness: "that proposition fails for the two-element chain" (against arXiv v1 Prop. 3.28) | chain a<b, m=1 | Order complex: one edge, pure of dimension 1, one facet so shellable; no chain x<y<z, thin vacuously. Realization an interval, not S¹. | sentence true for the v1 statement | new sentence |
| `IsThinInterior` vs thinness of `P̂` | chain a<b | Internal: no x⋖y⋖z, true. `P̂` = 0̂<a<b<1̂: [0̂,b] has 3 ≠ 4 elements, not thin. | strictly weaker, as the docstring says | docstring locator only |
| `isCombinatorialSphere_orderComplex_of_isThinInterior` | chain a<b (d=1); circle poset v,w<e,f (d=1) | Chain: `hbot` at b gives card Iio b = 1 ≠ 2, hypothesis fails. Circle: Iio e = 2, Ioi v = 2, 4-cycle shellable, is a 1-sphere. | end-rank hypotheses exclude the chain | docstring locator only |
| §2.2, items 1⇔2, against v1 Def. 1.204 and Prop. 1.206(1)–(2) | point; chain a<b in face order | Point: P_<x empty, sphere of dimension −1; a 0-cell. Chain: P_<b = {a}, one point, not S⁰; README's own non-example agrees. | source's strict upper closure in the entrance order is P_<x here | locator only |
| §2.1 reconstruction, against v1 Prop. 1.206(3) | two-cell circle | Source: X ≅ CStr Entr X as stratified spaces, proof by Björner §3; README: 4-cycle v–e–w–f onto the circle, closed cells to closed cells. | source supports the citation as "recorded in" | locator only |

Rows for untouched statements stand as in the previous review, of `958401a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | GeometricTopology §11.1 | yes, main | yes | The realization and its CW structure; unchanged heading on main after the merge. |
| §2.2 | GeometricTopology §1.6 | yes, main | yes | PL manifolds through charts, with the compact PL comparison used for the inverse clause. |
| §2.2 | GeometricTopology §11.1 | yes, main | yes | As for §2.1. |

- Source locators: 7 items of DouglasDorn2021 (arXiv v1) read at the text for the changed citations: Definition 1.204 (line 2430), Proposition 1.206 (line 2442), Definition 1.219 and Remark 1.220 (lines 2544–2550), Lemma 3.27, Proposition 3.28 and Terminology 3.29 (lines 5915–5933). The book's numbers: none read.
- Seeded sample: §§2.1 and 2.2 fall in the changed passages and were checked as above; §§1.1, 1.2, 3.1 and 3.2 have no changed statement (in Layer 3 only three docstring locators changed).
- Lean: the diff changes docstrings only; the 21 elaborated signatures are those of the previous review. Direct elaboration of `TauCetiRoadmap/RegularCellComplexes/Suggested.lean` exits 0 with 14 `sorry` warnings and nothing else.
- Automatic checks: every check passed, the targeted build and the supplier-gap check included. Dependency check: `depcheck: 79 roadmaps, 287 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Outside the folder: nothing against the merge base (`git diff --stat origin/main...HEAD` outside the folder is empty); the files listed as changed since the previous head come from merging main. `core = true` present.
- Pull request text: the title and description match this head; the paragraph on the book version states the renumbering, the dropped arXiv pages, the kept caveat with the two-element chain, and the merge of main.
- Fingerprints: no unit of this folder changes fingerprint against main; no record is due.
- Filed text: none found.

Overlap check: read GeometricTopology §11.1b (added on main by the merge; dual cells of order complexes and PL comparisons of their realizations, no CW regularity or face-poset statement), FiniteStratifications and Trusses; nothing shared beyond the FiniteStratifications copy of this folder, whose order the description states (this pull request first). The previous audit of the other closest roadmaps stands.

Source independence: changed passages only — 4 passages (the thinness convention, the two citations of §§2.1–2.2, the References entry) compared with 1 source, DouglasDorn2021 arXiv v1; none shared, the added sentence on the two-element chain is the roadmap's own. Largest share still DouglasDorn2021 (7 of 21 at the previous count; the change adds one locator). No layer changed; the book version's text and contents were not read.

Research link: Layer 2 is Björner's (1984) characterization of CW posets; Layer 3 is the thin-and-shellable criterion that Dorn–Douglas (2021) use to show that face posets of closed trusses are PL cellular (arXiv v1 Proposition 3.28 in the proof of Lemma 3.27). Rests on the README's summary and on DouglasDorn2021, arXiv v1, printed p. 147.

Scope: mainstream mathematics — headline targets are in Björner, European J. Combin. 5 (1984), Danaraj–Klee, Duke Math. J. 41 (1974), Lundell–Weingram, Van Nostrand Reinhold (1969) (venues as cited, not re-opened this round); Lickorish, Geom. Topol. Monogr. 2 (1999), read from the article's own pages; no source author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The book version of Dorn–Douglas, *Framed combinatorial topology*: every Dorn–Douglas number the README and the docstrings now cite is the book's, and no legal copy was found (arXiv has v1 only; the first author's page gives no file; draft links on that site return "not found"). The statements were checked in arXiv v1 at the corresponding items only.
- Prior limitations stand: Björner 1984 is settled as uncertified; Lundell–Weingram and Danaraj–Klee were not read. No changed passage adds a locator into them.

## Source issues

- **Error** in DouglasDorn2021 at Proposition 3.28 with Terminology 3.29, printed p. 147 (arXiv v1): the source says a poset that is pure of dimension m, shellable and thin, thinness asking only for internal diamonds, realizes to a PL m-sphere; it should be that thinness is asked of the poset with a least and a greatest element adjoined, as in Björner (the two-element chain satisfies the stated hypotheses with m = 1 and realizes to an interval); affects a stated result.

## For the human reviewers

- Licence: CombinatorialConvexPolytopes (open pull request #4859) records that google-deepmind/formal-papers (Apache-2.0) defines `PreAbstractSimplicialComplex.IsShellingOrder`; `IsShelling` in `TauCetiRoadmap/RegularCellComplexes/Suggested.lean`, line 171, was not compared with it.
- Not tested: the source with the largest share of the locators, Dorn–Douglas, is now cited by its book version (AMS, 2026 per the first author's page), which could not be read; wording and locators were compared with arXiv v1 only.
