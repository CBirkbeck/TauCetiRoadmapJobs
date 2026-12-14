# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `a7e3662`: the opening sentence of "From Mathlib and Tau Ceti" and the module docstring of `Suggested.lean` now refer to the pins of `lake-manifest.json` without the two commit hashes that were not those pins, which settles the previous small correction and changes no statement. The title and the description were read against this head and agree with it for this folder (§§5.13–5.15 added, the pin sentence and the docstring corrected, no heading or declaration removed, 24 README files and eight Lean files). No finding; one carried format note, not blocking. Nothing is left for a human to decide.

## N01 — EP 2.16 is a definition, not a lemma

In §5.13 (the statement, line 2445, and the source line, line 2454), "the rationality Lemmas 2.14–2.17" and "2.14–2.17" include EP Definition 2.16. "Lemmas 2.14, 2.15 and 2.17, with Definition 2.16" would be exact.

## Previous findings

The previous review (of `a7e3662`) had no finding. Its two remarks:

- C01 — repaired: "Use Mathlib and Tau Ceti at the pins of `lake-manifest.json`" (`README.md` line 2845); "No headline theorem is statable against Mathlib and Tau Ceti at the pins of `lake-manifest.json`" (`Suggested.lean` lines 12–13). Neither hash remains in the folder.
- N01 — not repaired: "the rationality Lemmas 2.14–2.17" stands in §5.13, and its source line reads "2.9 and 2.14–2.17"; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Supplier contracts, "Use Mathlib and Tau Ceti at the pins of `lake-manifest.json`" with the list of declarations under it | the manifest at this head; the 30 library file paths the list names | Manifest: Mathlib `9a422c5b…`, Tau Ceti `f98bd9c3…`. Paths in the list: 30 distinct; present at those pins: 30; missing: 0 | the sentence is true and names no commit | none |
| The same sentence and the docstring: any remaining mention of the old hashes | search of both files for `1b1ccf4b` and `2fd255d9` | README: 0 occurrences; `Suggested.lean`: 0 occurrences (previous head: 1 pair each) | repaired in both places | none |
| `Suggested.lean` docstring: "No headline theorem is statable against Mathlib and Tau Ceti at the pins" | the file at this head; elaboration at the manifest's pins | 118 lines, 0 declarations, 0 `sorry`, 0 `set_option`; elaboration exit 0 with no output; against the merge base 3 lines added, 5 removed, all in the docstring | the docstring's bullets (which carriers are missing) are untouched | none |
| Description: "README files (24) and eight Lean files" | files changed against the merge base `72435ad` | 32 files: 24 `README.md`, 8 `Suggested.lean`, 0 others, all under `TauCetiRoadmap/` in the 24 folders the pull request names | agree | none |
| Description: "35 new units in 16 supplier roadmaps"; title "Close 45 declared supplier gaps" | the New units table; the description's own breakdown | Table: 16 rows, 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35. Citations: 25+2+1+17 = 45. Corrected sentences: 6+1+1+6 = 14 | agree | none |
| Description, this folder: units §§5.13–5.15; "one because it named as the pins of `lake-manifest.json` two commits that are not those pins"; the docstring sentence "which states no declaration" | headings and diff of the folder against the merge base | Headings added: 5.13, 5.14, 5.15 and two "for §5.15" contract subsections; removed: 0. README 72 added, 7 removed; Lean 3 added, 5 removed; declarations removed or added: 0 | agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `a7e3662`.

No changed passage cites another roadmap (the changed sentence names only the two libraries), so there is no supplier-citation table this round.

- Source locators checked against the text: 0. The changed lines carry no locator, none of the fifteen sampled targets lies in them, and the README flags no locator as unverified.
- Library declarations opened: none; the 30 library file paths named under the changed sentence were tested for existence at the manifest's pins (all present).
- Cross-roadmap citations resolved: none in the changed passages.
- Record: 7 layers at the merge base and at the head; no layer or heading removed or retitled.
- Dependency check: `depcheck: 25 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head as the worker ran them. Elaboration of `Suggested.lean`: exit 0, no output.
- Pull request text: the title and the description's prose as quoted (cut inside "Notes for review"; what follows the cut was not read this round) against this head; it has no summary block.
- Changes outside the folder against the merge base lie only in the 23 other folders the pull request names as its own; each has its own review.

Overlap check: the scopes of GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp and HilbertModularVarietiesAndShimuraCurvesPartII were read in the earlier reviews and the change touches no statement; nothing shared. #5417 also changes this folder and merges with this head without conflict. The second §SR.5.4, of #4856, concerns SmoothRepresentationsOfLocalGroups: the second to merge renumbers its addition and its citations.

Source independence: changed passages only: the changed sentence of the supplier contracts and the docstring sentence cite no source, so 0 passages were compared with sources this round and no new locator gives a share to report; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 4–6 are Emerton's local–global compatibility (2011) and the patched-module support theorems of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016) and Emerton–Paškūnas (2020); §§5.14–5.15 are inputs of Böckle–Iyengar–Paškūnas's density of crystalline points (2023). Rests on the README's summary and on EP §§1–2, BIPD §§3–4.

## Not verifiable

- The description's claims about folders other than this one were not checked here beyond the counts above; each folder has its own review.
- The part of the description after the cut of the quoted text (inside "Notes for review") was not read this round.

## Source issues

- none

## For the human reviewers

- none
