# Review of RationalAnalyticPrismatization (pull request #4880 at e0cd262)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `a7c9b7b`. The change sharpens one citation in the scope paragraph, from NoncommutativeAndEquivariantIwasawa §F.6 to §F.6.3; that subsection exists at this head and is where "de Rham implies potentially semistable" is proved, so the citation resolves and says what the sentence claims. Accepted: no finding, no small correction, one format note on untouched text, not blocking. Nothing is left for a human beyond the standing scope remark.

## N01 — Untouched text: the README cites sources by line numbers of a text extraction

Throughout `TauCetiRoadmap/RationalAnalyticPrismatization/README.md` (for example in 10.2, "ALBM Proposition 4.3.9 (p. 33, ALBM line 1437)") locators carry a second reference of the form "<source> line N", on 173 lines. A reader holding the paper cannot resolve a line number of a private extraction; the theorem number and printed page beside each already suffice. For a separate pull request: drop the "line N" parts. This pull request did not write them and need not touch them.

## Previous findings

- The previous review of this folder was an acceptance with no finding. Its one format note (line numbers of an extraction, untouched text) is not repaired and is carried above as N01; it lies in text this change does not affect.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Scope sentence: p-adic monodromy theorem out of scope; "de Rham implies potentially semistable, NoncommutativeAndEquivariantIwasawa §F.6.3" | the heading and statement of §F.6.3 at this head; §F.6 at the merge base | head: "F.6.3 Embedded differential lattice and semistabilization" proves de Rham ⇔ potentially semistable for every finite-dimensional continuous representation, all p; merge base: same text as stage 3 of §F.6 | citation resolves, to the subsection that states the result |
| Same sentence, direction and generality | V = ℚ_p(r) (de Rham, semistable over K); a potentially semistable, not semistable V (finite-order ramified character) | ℚ_p(r): both sides hold with E = K. Ramified finite-order character: de Rham, semistable only over the splitting field; "potentially" is needed, and §F.6.3 states "potentially" | the README's wording matches §F.6.3; it does not claim semistability over K |
| Same sentence, neighbouring subsections | §F.6.2, §F.6.4 as wrong candidates | §F.6.2: slopes and local monodromy of Robba modules, no Galois-representation statement; §F.6.4 assumes potential semistability and cites §F.6.3 "for the de Rham composite" | §F.6.3 is the right owner, not F.6.2 or F.6.4 |
| Unchanged part of the same sentence: ABLB Theorem 7.1.1 | the theorem at its locator | ABLB line 5523: Theorem 7.1.1 is titled the p-adic monodromy theorem (pullback along Ψ) | locator correct |
| Use of the cited result elsewhere in the README | every mention of "monodromy" and of §F.6 | one mention each, both in this scope sentence; no layer, *Needs:* line or supplier contract uses §F.6 | an exclusion, not a supplier edge; no other passage is affected |

- Source locators checked against the text: 1 (ABLB Theorem 7.1.1, in the changed sentence). The diff adds or changes no source locator; none of the fifteen sampled targets (1.6, 2.2, 2.3, 2.6, 4.6, 7.2, 8.6, 9.3, 10.2, 10.3, 10.5, 11.6, 11.9, 11.10, 12.6) lies in a changed or affected passage. The README flags no locator as unverified.
- Library declarations opened: none; the changed text names none. The name `Huber.GelfandSpectrum` in 1.1 (untouched) is a declaration of AdicSpacesPartIII's `Suggested.lean` on main, cited as that roadmap's, not a pinned-library name.
- Cross-roadmap citations resolved: 1 of 1 (NoncommutativeAndEquivariantIwasawa §F.6.3, at this head, where this pull request introduces the subsection heading; the content is on main as stage 3 of §F.6).
- Record: 13 layers at the merge base, 13 at the head; no heading removed, retitled or added; `Suggested.lean` unchanged (it declares nothing, so the signature comparison and the one-tactic probe have nothing to test).
- Automatic checks: all pass on this head. Dependency check: `depcheck: 37 roadmaps, 192 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: exit 0, no message.
- Other changes of the pull request: all in roadmap folders the pull request owns; none elsewhere.
- Pull-request text: the description says §F.6 of NoncommutativeAndEquivariantIwasawa keeps the period constructions and that consumers cite them; it does not mention this folder, whose only change is the one section number. No sentence is contradicted.
- Declared gaps: unchanged by the diff and not re-examined.

Overlap check: read AnalyticStacks, MotivesAndAlgebraicCyclesPartII, PrismaticCohomologyPartIII; nothing shared in the changed passage. The object the changed text names, the theorem that de Rham representations are potentially semistable, is owned by NoncommutativeAndEquivariantIwasawa §F.6.3 and is excluded here, not restated; none of the three states it.

Source independence: changed passages only; 1 passage compared with 1 source (ABLB), none shared (the change is a section number of another roadmap); largest share ALRS, as on main; contents not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap plans the rational analytic prismatization of Anschütz–Le Bras–Rodríguez Camargo–Scholze (2026), built on analytic de Rham stacks of Fargues–Fontaine curves (Anschütz–Bosco–Le Bras–Rodríguez Camargo–Scholze, 2025); its headline targets recover Tate's and Sen's theory and Scholze's (2013) de Rham comparison; from the README's summary and sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope, unchanged from main: the main sources (ALRS, Gest) are 2026 texts on author pages, and ABLB, RCSolid and Hauck are arXiv preprints; the manifest records no published versions.
