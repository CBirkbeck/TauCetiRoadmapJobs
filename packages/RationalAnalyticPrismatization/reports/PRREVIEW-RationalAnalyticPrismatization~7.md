# Review of RationalAnalyticPrismatization (pull request #4880 at c6b0513)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `e0cd262`, and its whole change against `main` is still one section number in the scope paragraph (NoncommutativeAndEquivariantIwasawa §F.6 → §F.6.3), which resolves at this head to the subsection that proves "de Rham implies potentially semistable". This round read the pull request's title and description against the head: no sentence is contradicted as far as this folder is concerned, but the description does not say that this roadmap is touched. Accepted: no finding, one small correction (the description) and one format note on untouched text, neither blocking. Nothing is left for a human beyond the standing scope remark.

## C01 — The description does not say that this roadmap is revised, nor that §F.6 of NoncommutativeAndEquivariantIwasawa is divided into subsections

A reader of the description cannot tell why `TauCetiRoadmap/RationalAnalyticPrismatization/README.md` is in the diff. The description lists the constructions moved to the general base and the consumers that cite them ("The finite-flat, deformation and Néron comparisons cite the general period constructions …"), and refers to "NoncommutativeAndEquivariantIwasawa §F.6" as a whole. At this head §F.6 carries four new subsection headings, F.6.1–F.6.4, and this roadmap's only change is the repointing of its scope sentence (line 2058) from §F.6 to §F.6.3.

One sentence would do, for example: "§F.6 of NoncommutativeAndEquivariantIwasawa is divided into §§F.6.1–F.6.4; RationalAnalyticPrismatization is revised in one line, its scope paragraph now citing §F.6.3 for 'de Rham implies potentially semistable'; no statement of that roadmap changes."

## N01 — Untouched text: the README cites sources by line numbers of a text extraction

Throughout `TauCetiRoadmap/RationalAnalyticPrismatization/README.md` (for example in 10.2, "ALBM Proposition 4.3.9 (p. 33, ALBM line 1437)") locators carry a second reference of the form "<source> line N", on 173 lines. A reader holding the paper cannot resolve a line number of a private extraction; the theorem number and printed page beside each already suffice. For a separate pull request: drop the "line N" parts. This pull request did not write them and need not touch them.

## Previous findings

- The previous review of this folder (of `e0cd262`) was an acceptance with no finding. Its one format note (line numbers of an extraction, untouched text) is not repaired and is carried above as N01; the folder has not changed since.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Scope sentence (line 2058): "de Rham implies potentially semistable, NoncommutativeAndEquivariantIwasawa §F.6.3" | heading and text of §F.6.3 at `c6b0513`; the hunks of that README changed since `e0cd262` | heading "F.6.3 Embedded differential lattice and semistabilization" present; text proves de Rham ⇔ potentially semistable for every finite-dimensional continuous representation, p = 2 included; four hunks changed since `e0cd262`, the statement kept | citation resolves to the subsection that states the result |
| Same sentence, direction and strength | ℚ_p(r); a ramified finite-order character | ℚ_p(r): de Rham and semistable over K. Ramified finite-order character: de Rham, semistable only over its splitting field, so "potentially" is needed; §F.6.3 says "potentially" | README wording matches the cited statement |
| Same sentence, neighbouring subsections as wrong owners | §F.6.2, §F.6.4 | F.6.2: slopes and local monodromy of Robba modules. F.6.4 assumes potential semistability; its Needs line cites "§F.6.3 for the de Rham composite" | §F.6.3 is the owner |
| Supplier sections of the same roadmap cited in Layer 10 (§0.1, §0.2, §0.6, §0.7, §0.11) | headings at this head; the pull request's hunks in that README | all five headings present; every hunk of the pull request in that README lies in Sections F.6 and later | supplier citations unaffected by the pull request |

The rows for the untouched statements stand as in the previous review, of `e0cd262`.

- Source locators checked against the text: none new; the folder's diff since `e0cd262` is empty, so no sampled target (1.7, 3.1, 3.3, 3.6, 4.6, 4.8, 6.3, 8.1, 8.4, 9.9, 10.3, 10.4, 10.7, 11.1, 11.3) lies in a changed passage. The README flags no locator as unverified.
- Library declarations opened: none; the changed text names none. `Huber.GelfandSpectrum` in 1.1 (untouched) is cited as another roadmap's declaration, as in the previous review.
- Cross-roadmap citations resolved: 6 of 6 at this head (NoncommutativeAndEquivariantIwasawa §F.6.3 and §§0.1, 0.2, 0.6, 0.7, 0.11).
- Record: 13 layers at the merge base, 13 at the head; no heading removed, retitled or added; `Suggested.lean` unchanged (it declares nothing, so the signature comparison and the one-tactic probe have nothing to test).
- Automatic checks: all pass on this head. Dependency check: `depcheck: 34 roadmaps, 178 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: exit 0, no message.
- Other changes of the pull request: 23 further files, all in roadmap folders the pull request owns; none elsewhere.
- Pull-request text: title and description read against the head for what concerns this folder; no sentence contradicted; one omission, C01.
- Declared gaps: unchanged by the diff and not re-examined.

Overlap check: read AnalyticStacks, MotivesAndAlgebraicCyclesPartII, PrismaticCohomologyPartIII; nothing shared in the changed passage. The theorem the changed text names is owned by NoncommutativeAndEquivariantIwasawa §F.6.3 and is excluded here, not restated.

Source independence: changed passages only; the folder's diff since `e0cd262` is empty, so 0 passages compared; against main the change is one section number of another roadmap, none shared; largest share ALRS, as on main; contents not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap plans the rational analytic prismatization of Anschütz–Le Bras–Rodríguez Camargo–Scholze (2026), built on analytic de Rham stacks of Fargues–Fontaine curves (Anschütz–Bosco–Le Bras–Rodríguez Camargo–Scholze, 2025); its headline targets recover Tate's and Sen's theory and Scholze's (2013) de Rham comparison; from the README's summary and sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope, unchanged from main: the main sources (ALRS, Gest) are 2026 texts on author pages, and ABLB, RCSolid and Hauck are arXiv preprints; the manifest records no published versions.
