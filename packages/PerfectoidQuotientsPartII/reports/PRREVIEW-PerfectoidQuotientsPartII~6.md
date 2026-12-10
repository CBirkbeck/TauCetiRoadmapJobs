# Review of PerfectoidQuotientsPartII (pull request #2272 at 769a74a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `78fa45e`, and a check of the pull request's title and description against this head. Both small corrections of the previous review are repaired: the consumer bullet and the matching clause of "Not owned here" now describe FlatCohomologyOfHenselianAndCompleteRings by Česnavičius–Scholze §§5.6–5.7 and by what it uses of this roadmap, and the description now says that the pull request revises this roadmap on main. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- C01 — repaired: "FlatCohomologyOfHenselianAndCompleteRings (flat cohomology of henselian and complete rings, Česnavičius–Scholze §§5.6–5.7) uses the ind-fppf ring maps and their stability (Q7.1–Q7.3) and the compatible-root cover of the Q9.6 proof route"; "Not owned here" now names §§5.6–5.7.
- C02 — repaired: the description says "It also revises two roadmaps on main", names the two passages changed in this README, and its validation paragraph lists the two READMEs changed outside the new folder.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Consumer bullet (README lines 1652–1654, changed) | consumer's `*Needs:*` (its line 333), scope (359), supplier contract (451–453); CS24 contents | consumer cites §§Q7.1–Q7.3 "ind-fppf maps and stability" and "§Q9.6 proof route (the compatible-root cover)"; CS24 §5.6 p. 71, §5.7 p. 78 | bullet agrees with the consumer on both sides | none |
| "Not owned here" clause (lines 1741–1744, changed) | CS24 section titles; the list under "Downstream consumers" | §5.6 "continuity formula for flat cohomology"; §5.7 "adically faithfully flat descent … with supports"; three subjects named, three consumers listed | each subject has a listed consumer | none |
| Compatible-root cover of the Q9.6 route (cited by the changed bullet; Q9.6 at line 1274) | `A = 𝔽_p`, `a = 0`; `A = 𝔽₂`, `a = 1`; `A = 0` | `𝔽_p[X^{1/p^∞}]/(X)`: colimit of free rank-`pⁿ` stages, Frobenius surjective, nonreduced (semiperfect, not perfect); `𝔽₂[T]/(T−1)²` free of rank 2; over `0` everything is `0` | faithfully flat, ind-fppf, as Q7.1 and the consumer's contract say | none |
| Description, paragraph on the two revised roadmaps | diff of the folder against main; main's README | main line 1652 names SchemeAndStackFoundationsPartII (1 occurrence; 4 in PurityForFlatCohomology); head: 0; 0 headings, layers or Lean declarations changed | description true of this head | none |

The rows for untouched statements stand as in the previous review, of `78fa45e`.

- Source locators checked against the text: 2 (CS24 §5.6 at CS24 line 2954, p. 71 by the contents at line 40; §5.7 at line 3256, p. 78 by line 41). The seeded sample of theorem locators does not fall in the changed passages, which cite no theorem.
- Cross-roadmap citations resolved: 1 (FlatCohomologyOfHenselianAndCompleteRings at this head, lines 333, 359, 451–453); section headings Q7.1, Q7.2, Q7.3 and Q9.6 exist at README lines 666, 701, 755 and 1274, and the Q9.6 proof route contains the compatible-root cover.
- Record: against the merge base, 0 headings, 0 layers and 0 Lean declarations removed, retitled or added; `Suggested.lean` is unchanged.
- Title and description read against this head: the title names the new roadmap the pull request adds; the prose states the revision of this roadmap, its two passages and that no layer, target or Lean declaration changes; nothing contradicted, nothing unstated for this folder.
- Automatic checks at this head: all passed. Dependency check output: `depcheck: 30 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: 16 warnings, each `declaration uses sorry`; no error.
- Files changed outside the three folders the pull request owns: none.
- Downstream-use check not repeated: an incremental re-review, and no statement changed.

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings (this head), PerfectoidQuotients, PerfectoidSpacesPartII, PerfectoidSpaces, DirectSummandsAndBigCohenMacaulay and PurityForFlatCohomology as in the previous review; the change moves no ownership. Ind-fppf and ind-syntomic maps (Q7) and the Q9.6 root cover: owner this roadmap, cited by FlatCohomologyOfHenselianAndCompleteRings and PurityForFlatCohomology; the pro-fppf site: owner PrismaticCohomologyPartIII §6.0. Nothing else shared. No other open pull request changes this roadmap, and no cited id is dropped.

Source independence: changed passages only; 2 passages compared with 1 source (CS24), none shared (the changed lines carry a roadmap name, section numbers and the two section subjects, which are standard names); largest share CS24, 59 of about 120 locators; contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layers Q5–Q9 are the structure theory of integral perfectoid rings and the ind-syntomic André lemma of Česnavičius–Scholze (2019, §§2.1–2.3), which that paper uses for purity for flat cohomology; Q10 connects to Bhatt (2016) and Heitmann–Ma (2017) on regular local rings. Rests on the README's overview and "Downstream consumers".

## Not verifiable

- none in the changed or affected text.

## Source issues

- none

## For the human reviewers

- none
