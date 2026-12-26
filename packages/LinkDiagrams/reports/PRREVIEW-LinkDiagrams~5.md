# Review of LinkDiagrams (pull request #7229 at 5df2edb)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental review of the unchanged folder and updated pull-request description. The description now records the Foams relabelling requested previously; there are no small corrections and one carried-over format note. The previously unread paywalled sources remain for human consideration.

## N01 — Several *Needs:* lines still cite a whole supplier layer where one section is used

A whole-layer citation schedules the section behind everything in that layer. In `TauCetiRoadmap/LinkDiagrams/README.md`, the references could be narrowed to GeometricTopology §1.5 in §§2.1, 2.5 and 3.2 (lines 427, 558, 762), GeometricTopology §§1.1 and 1.3 in §3.1 (line 725), GeometricTopology §4.2 in §2.9 (line 639), and ConformalMapping §5.3 in §2.2 (line 461).

## Previous findings

The previous report had no P1 or P2 findings. Its two nonblocking remarks are accounted for below.

- C01 — repaired: the description now says “the former labels K2 and K3 for KhovanovHomology's formal surface category and closed evaluation become KhovanovHomology §§2.5–2.8 and §3.7”, and names the README and Lean docstring.
- N01 — not repaired: “*Needs:* §§1.9, 2.1–2.3; GeometricTopology Layer 4 (the diagram relation).” The whole-layer references remain unchanged and are carried above as a format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.9, agreement of move relations, cited in the description | `D = D' = unlink o`, with 0, 1 and 2 crossing-free circles | Each: graph Euler characteristic 0 = 2·0; planar relation = true; Reidemeister equivalence = true, by their reflexive constructors | agrees; crossing-free circles do not change graph planarity | none |

The rows for untouched statements stand as in the previous review, of `5df2edb`.

- Folder comparison: 0 changed lines since the preceding review; title and description checked against the added folder, its three layers, transferred section ids, supplier contracts and Lean statement. The Foams relabelling matches `TauCetiRoadmap/Foams/README.md` §7.4 and contracts, and `TauCetiRoadmap/Foams/Suggested.lean` line 27.
- Source locators newly checked: 0; no changed roadmap passage intersects the seeded sample. No layer or source changed.
- Pinned definitions opened: `TauCeti/KnotTheory/PDCode/Basic.lean:1094` (`unlink`), `Planar.lean:350` (`IsPlanar`) and line 378 (`isPlanar_of_zero`), and `Oriented/Reidemeister/Equivalence.lean:130` (`ReidemeisterEquiv`), all within Tau Ceti's source tree.
- Cross-roadmap references revisited for the description and N01: GeometricTopology §§1.1, 1.3, 1.5, 3.3 and 4.2; ConformalMapping §5.3; the KhovanovHomology cross-reference units retain the owner ids named in the description. No supplier citation changed.
- The targeted build passed; it emitted the admitted-theorem warning and module-system import advice. Direct elaboration passed with `sorry` the only warning. Both elaborated signatures were checked again: the theorem retains `D.IsPlanar`; the scratch reflexivity and zero-crossing planarity proofs also elaborate.
- Dependency check output: `depcheck: 139 roadmaps, 683 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- The worker's automatic checks passed. The independent gate rerun has 0 supplier gaps and no other failures except its 13 outside-folder reports, set aside below; the explicitly scoped outside-change diff is empty. No unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: the previous comparisons of KhovanovHomology, KnottedSurfaceMovies, SurfacesInFourManifolds, OddKhovanovHomology, AnnularKhovanovHomology and EquivariantKhovanovHomology stand; no object changed. This round reread the KhovanovHomology owner pointers and Foams relabelling. Link-diagram theory: owner LinkDiagrams; planarity under moves: owner GeometricTopology §4.2, cited here.

Source independence: changed passages only: 0 roadmap passages and 0 sources newly compared; the description's added Foams sentence reports citation changes. No layer was added, removed or reordered, so the previous arrangement comparison stands.

Research link: Layer 3's collared link cobordisms and movies are the setting of functoriality of Khovanov homology under link cobordisms (Jacobsson 2004, Definition 5 and Theorem 2, read in the arXiv text); §2.6 is a relative, labelled form of Reidemeister's theorem (Lickorish 1997, Ch. 1, per the README).

Scope: mainstream mathematics — knot diagrams, Reidemeister's theorem and link cobordisms: Lickorish, An Introduction to Knot Theory (Springer GTM 175, 1997); Hirsch (Springer GTM 33, 1976); Golubitsky–Guillemin (Springer GTM 14, 1973); Jacobsson, Algebr. Geom. Topol. 4 (2004). Springer DOI prefixes resolved; AGT read from the article's running head. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Lickorish Ch. 1, Hirsch Ch. 8 §1 and Golubitsky–Guillemin §II.4: paywalled Springer books, as previously recorded; no changed roadmap passage cites them, and they were not sought again.

Automatic checks set aside as false positives: the rule against changes beyond the pull request's declared scope prevents unrelated edits; all 13 reported changes belong to the other roadmap folders and fingerprint record explicitly included in that scope, leaving no unrelated change.

## Source issues

- none

## For the human reviewers

- Not tested: three of the four cited texts (Lickorish Ch. 1, Hirsch Ch. 8, Golubitsky–Guillemin §II.4) are paywalled Springer books; their locators, wording and tables of contents were not compared with the README.
