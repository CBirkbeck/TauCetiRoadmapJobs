# Review of LinkDiagrams (pull request #7229 at 5df2edb)
**Verdict:** accepted

**Summary.** Accepted: the two changes to this roadmap since the last review are correct, and no finding remains. The module docstring now says what the Lean headline is worth, and EquivariantGlNLinkHomology's use of §2.6 is recorded as that roadmap states it. There is one small correction (the description leaves out a relabelling in Foams) and one format note carried over from the previous review; neither blocks. For a human there is only the fact that three of the four cited texts are paywalled and were not read.

## C01 — The description does not say that Foams' old labels for KhovanovHomology's formal surfaces are replaced

A reader comparing the description with the diff finds changes in Foams that it does not explain. It says only that citations of the units moved to LinkDiagrams are repointed there. Foams 7.4, its closing contracts and its `Suggested.lean` docstring also replace the labels "K2" and "K3", which concern units that stay in KhovanovHomology, by KhovanovHomology §§2.5–2.8 and §3.7. The pull request's own fingerprint record states this; the description does not.

One sentence after the list of repointed roadmaps would do: "In Foams, the former labels K2 and K3 for KhovanovHomology's formal surface category and closed evaluation become KhovanovHomology §§2.5–2.8 and §3.7, in the README and in the docstring of `Suggested.lean`."

## N01 — Several *Needs:* lines still cite a whole supplier layer where one section is used

A whole-layer citation schedules the section behind everything in that layer. The sections meant are GeometricTopology §1.5 in §§2.1, 2.5 and 3.2 (lines 427, 558, 762), GeometricTopology §§1.1 and 1.3 in §3.1 (line 725), GeometricTopology §4.2 in §2.9 (line 639), and ConformalMapping §5.3 in §2.2 (line 461).

## Previous findings

The previous review had no finding (P1 or P2); its two remarks are accounted for here.

- C01 — repaired: the docstring now reads "It is a consistency test of the definition `PlanarReidemeisterEquiv` and follows from Tau Ceti's planarity lemmas", and "The roadmap's deep results are the four headlines below".
- N01 — not repaired: "*Needs:* §§1.9, 2.1–2.3; GeometricTopology Layer 4 (the diagram relation)." It stays a format note.

## Verified sound

**Adversarial table (statements the change touches or cites).**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Headline §1.9, planar `D` | crossing-free circle, first move | `V − E + F` = 1 − 2 + 3 = 2 after the kink; both relations hold | true | none |
| Headline §1.9, `hD` dropped | one crossing, opposite slots joined | 1 − 2 + 1 = 0, nonplanar; planar relation reaches only `D`; Reidemeister equivalence also reaches its two-crossing kink | iff fails, so `hD` is needed | none |
| Docstring: "one direction is monotonicity" | relation with planarity conditions against relation without | `Relation.EqvGen.mono` applied to the first projection closes it | true | none |
| Docstring: "the other one induction" | all 8 generators; `refl`, `symm`, `trans` | each generator gives planar ↔ planar; the induction closes with axioms `propext`, `Classical.choice`, `Quot.sound` only | true | none |
| §2.6, as the new consumer line uses it | one-crossing kink diagram and round circle | crossings 1 → 0, components 1 = 1, writhe ±1 → 0; a word of one first move | consistent | none |

The rows for untouched statements stand as in the previous review, of `fbaf19e`.

**Supplier citations of the changed passages.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.9 (Lean docstring) | GeometricTopology §4.2 | yes | yes: planarity is preserved by every Reidemeister move and its inverse | no *Needs:* line changed |

- Consumer line checked at this head: EquivariantGlNLinkHomology cites LinkDiagrams §2.6 in Convention 7, §3.2 (text and *Needs:*), its Layer 3 Dependencies and its supplier contract, for generic presentations and the move words comparing them; §2.6 constructs both.
- Lean headline: a complete proof from the pinned planarity lemmas elaborates without `sorry`, which confirms the changed docstring.
- Library declarations opened: `IsReidemeisterMove` (8 constructors) and `ReidemeisterEquiv` in `KnotTheory/PDCode/Oriented/Reidemeister/Equivalence.lean` (lines 95 and 130); four planarity modules imported by the proof. Source locators: none in the changed passages, so none of the seeded sample falls there.
- Elaboration of `Suggested.lean`: `sorry` the only warning; `#check` gives the statement of §1.9 with `D.IsPlanar` in place, no binder lost.
- Dependency check: `depcheck: 73 roadmaps, 261 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Supplier gaps: 0. No change outside the pull request's own folders and record.
- Description read against this head, and the same as the live text: its statements about this folder hold; C01 is the one omission found. No unit of this folder changes fingerprint.
- Downstream use: the lines of the previous review stand; the change alters no statement.
- Filed text: none found.

Overlap check: read EquivariantGlNLinkHomology, KnottedSurfaceMovies, Foams, DiagrammaticCoherence and SurfacesInFourManifolds where they cite this roadmap at this head; the closest roadmaps (KhovanovHomology, KnottedSurfaceMovies, SurfacesInFourManifolds, OddKhovanovHomology, AnnularKhovanovHomology, EquivariantKhovanovHomology) were compared in the previous review and the change adds no object. Planarity under the moves: owner GeometricTopology §4.2, cited here. Link-diagram theory shared with KhovanovHomology: owner LinkDiagrams.

Source independence: changed passages only: 2 passages, neither citing or resting on a source text; the docstring was compared with the module docstring of Tau Ceti's `Equivalence.lean`, no sentence shared. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3's collared link cobordisms and movies are the setting of functoriality of Khovanov homology under link cobordisms (Jacobsson 2004, Definition 5 and Theorem 2, read in the arXiv text); §2.6 is a relative, labelled form of Reidemeister's theorem (Lickorish 1997, Ch. 1, per the README).

Scope: mainstream mathematics — knot diagrams, Reidemeister's theorem and link cobordisms: Lickorish, An Introduction to Knot Theory (Springer GTM 175, 1997); Hirsch (Springer GTM 33, 1976); Golubitsky–Guillemin (Springer GTM 14, 1973); Jacobsson, Algebr. Geom. Topol. 4 (2004). Springer DOI prefixes resolved; AGT read from the article's running head. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Lickorish Ch. 1 (§2.6), Hirsch Ch. 8 §1 (§2.5) and Golubitsky–Guillemin §II.4 (§2.4): paywalled Springer books, as the previous review recorded; no changed passage cites them, and they were not looked for again.

## Source issues

- none

## For the human reviewers

- Not tested: three of the four cited texts (Lickorish Ch. 1, Hirsch Ch. 8, Golubitsky–Guillemin §II.4) are paywalled Springer books; their locators, wording and tables of contents were not compared with the README.
