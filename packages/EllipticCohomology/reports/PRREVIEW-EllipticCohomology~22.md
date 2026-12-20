# Review of EllipticCohomology (pull request #4629 at 7bbc75a)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason that arose outside the folder: #5314 merged into `main` on 2026-12-17, so this pull request is now the second of the two to merge, and `main` already uses the ids E2.6 and E5.1–E5.3 for other units than the sections this pull request gives those ids. The folder itself is unchanged since the review of `161049f` (0 lines) and nothing else in it is in question. There is one finding, one small correction (the description still speaks of #5314 as open) and no format note; one licence question stays with the human reviewers.

## R01 (P2) — After the merge with `main`, E2.6 and E5.1–E5.3 each name two different units, and the citations of them on `main` land on the wrong one

A reader who follows "E2.6" from `main`'s text would reach the Landweber-exact homology theories, where the Morava E-theories of every finite height with their automorphism actions are meant; one who follows "E5.1–E5.3" would reach MString, the orientation and its image, where R-lines and Thom R-modules are meant. The merge raises no conflict in this README, so nothing would show it.

How I know. `main` (at `9063bdb`) has, since #5314, a Layer 2 item 6 (Goerss–Hopkins–Miller at every height) and Layer 5 items 1–3 (R-lines, Thom R-modules, multiplicative Thom R-modules), and cites them by those ids: "the realization of E2.6", "E2.6's comparison of coherent actions" in Layer 3 item 1 and Layer 6 item 1 (lines 881–911, 2096–2124 of `TauCetiRoadmap/EllipticCohomology/README.md` on `main`), "ChromaticHomotopyTheory §4.2 consumes E2.6's Morava E-theories", "E5.1–E5.3 in §§4.31 and 4.32" (lines 2167–2170), "This roadmap's E5.1–E5.3 use them for R-lines and Thom R-modules" (line 2326); ChromaticHomotopyTheory on `main` cites "EllipticCohomology E2, including E2.6" (its lines 351 and 436). This head has `### 2.6 Landweber-exact elliptic homology theories (E2.6)` (line 700) and `### 5.1`–`### 5.3` for MString, the orientation and the image of σ (lines 1505, 1560, 1648), and the pull request's StringOrientation cites "EllipticCohomology E5.1's MString" (its lines 382–398, 1272). In a trial merge of this head with `main`, which is clean in this README, item 6 falls under the heading `2.7 … (E2.7)` and the three Thom items under `5.3 … (E5.3)`, while every sentence quoted above still says E2.6 and E5.1–E5.3.

The smallest change: merge `main` into the branch and leave the ids `main` has published to `main`'s units. One way would be to give Layer 2 item 6 the heading 2.6 (E2.6) and Layer 5 items 1–3 the headings 5.1–5.3, and to number this pull request's new sections after them (Landweber exactness and the local E∞ realization as 2.7 and 2.8; MString, the orientation and its image as 5.4–5.6), with the citations this pull request wrote following: "E2.6's represented theories" (line 745), "E5.1's MString and units" (line 1612), "E5.1's bstring, E5.2's orientation σ" (line 1710), "E5.1's spherical fibration" (line 1727), "E5.2's orientation and genus comparison" (line 1931), and StringOrientation's four citations of E5.1. Each new section for `main`'s units needs its *Needs:* paragraph, which `main` already gives per item.

## C01 — The description still treats #5314 as an open pull request that may merge second

The entry for this roadmap says "#5314 also adds units to this README (Layer 2 item 6 and Layer 5 items 1–3) … whichever of the two merges second renumbers its new units and the citations of them." #5314 merged on 2026-12-17, after the merge of `main` the description dates to 2026-12-16 (merge base `05dde72`), so the sentence describes a choice that is no longer open. Text that would be right: "#5314, merged into `main` on 2026-12-17, added Layer 2 item 6 and Layer 5 items 1–3 to this README, cited as E2.6 and E5.1–E5.3; this pull request numbers its sections around them", once R01 is done. The entry for HermitianKTheoryOfPoincareCategories speaks of #5314 the same way.

## Deferred findings

- D01 — resolved: raised as R01 (#5314 merged first; the renumbering is now a change of this README)

## Previous findings

- The review of `161049f` raised no finding, small correction or format note of its own.
- C01 (of an earlier review, listed there) — not repaired: it was deferred (D01) while it was open which pull request would merge second; #5314 has merged, and the point is R01 of this report.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Ids E2.6, E5.1–E5.3 at this head against `main` | trial merge of `7bbc75a` with `9063bdb` | 0 conflict markers in this README; headings 2.6 = Landweber, 2.7 holds item 6 (all heights); 5.3 holds Thom items 1–3; `main` says E2.6 in 9 lines, E5.1–E5.3 in 2 | clash | R01 |
| Description: "E2.6 is the Landweber-exact theories and E5.1–E5.3 are MString, the orientation and its image" | headings at lines 700, 1505, 1560, 1648 | as stated | holds | none |
| Description: "#5314 also adds units … whichever of the two merges second renumbers" | state of #5314; `main` log for this folder | merged 2026-12-17 (`ba84cfd`); merge base of this head `05dde72` precedes it | out of date | C01 |
| Description: "1 → 6, 2 → 7, 5 → 3"; merge base `05dde72` | headings added against the merge base | 6+7+3 = 16 added, 0 removed; 245 lines, README only; 0 Lean declarations changed | holds | none |
| E2.5, E3.1, E6.1 as `main` uses them | item 5 of Layer 2; Layers 3 and 6 at this head | item 5 (supersingular model) lies under 2.5 (E2.5); Layers 3 and 6 have no numbered headings here | no clash | none |
| `ker_aeval_c₄_c₆_Δ` (headline; relation X₀³−X₁²−1728X₂) | y²=x³+x: a₄=1, others 0 | c₄=−48, c₆=0, Δ=−64; (−48)³−0 = −110592 = 1728·(−64) | holds | none |
| `isIntegralModularForm_iff` (headline; weights a_i ↦ i) | Δ = −b₂²b₈−8b₄³−27b₆²+9b₂b₄b₆ | term weights 2·2+8, 3·4, 2·6, 2+4+6 = 12 each; c₄ weight 4, c₆ weight 6 | holds | none |

The rows for the other statements of the folder stand as in the previous review, of `161049f`: no statement changed.

- No section of the folder changed since `161049f`, so the table of supplier citations of changed sections has no row.
- Source locators checked this round: none new (no passage changed; the seeded sample falls in no changed passage).
- Cross-roadmap citations resolved: the citations of E2.6, E5.1–E5.3 and Layer 2 item 6 in ChromaticHomotopyTheory, GeneralAlgebraicKTheoryPartII and StringOrientation, on `main` and at this head.
- Dependency check: `depcheck: 53 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 05dde72c24b2`.
- Automatic checks: all passed at this head. `Suggested.lean` elaborates with two `sorry` warnings (lines 52 and 63) and nothing else; the four elaborated types are those of the previous review.
- Record: against the merge base no layer, item or Lean declaration is removed and Layers 1–6 keep ids and subjects.
- Overlaps: no open pull request changes this README now; no id it cites is dropped by one.
- Overlap check: read BordismFormalGroups, StringOrientation, ChromaticHomotopyTheory; nothing shared.

Source independence: 0 passages compared (changed passages only: none changed since `161049f`); largest share Carrick–Davies–van Nigtevecht, 32 of about 120 source mentions, as in the earlier reviews; contents not compared (no layer added, removed or reordered).

Research link: Layer 1 is Deligne's computation of integral modular forms (Bauer 2008 §3; Goerss 2009 §1.3) with the Serre-type duality of Goerss §4.6; Layer 2 realizes Goerss–Hopkins–Miller; Layer 4 is the Carrick–Davies–van Nigtevecht Gap Theorem (2024); Layer 5 is the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

Scope: mainstream mathematics — algebraic topology; Douglas–Francis–Henriques–Hill, Topological Modular Forms (AMS Surveys 201, 2014) and Bauer (Geometry & Topology Monographs 13, 2008) state the headline targets; Goerss and Carrick–Davies–van Nigtevecht read as arXiv texts; venues as the README and arXiv headers give them, publisher pages not opened; no author is the pull request's author.

## Not verifiable

- DFHH Chapters 6–8 and 12 (locators of 2.1, 2.3, 2.4, 2.5, 2.7): no readable legal copy, as in the earlier reviews; the text is unchanged.
- The description's tree-wide counts of the section checker (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED, SLUG lines over all READMEs) are outside this folder and were not recomputed.
- The description is longer than the part read; what follows its entry for KloostermanMomentsAndPotentialAutomorphy was not read, and none of it is this roadmap's entry.

## Source issues

- none

## For the human reviewers

- The References entry for Douglas–Francis–Henriques–Hill links an AMS volume with many chapter authors to a copy on one editor's university page; the sources service classes that host in no licence class (`TauCetiRoadmap/EllipticCohomology/README.md`, References).
- The Ando–Hopkins–Rezk orientation of Layer 5 is cited to a 2010 preprint on an author's page; the refereed texts beside it are the AMS volume and Ando–Blumberg–Gepner–Hopkins–Rezk (`TauCetiRoadmap/EllipticCohomology/README.md`, References).
