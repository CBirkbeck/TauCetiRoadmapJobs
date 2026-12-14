# Review of AInfCohomology (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 57 lines changed since `f4a0a3a`, together with the pull request's title and description. All 57 lines are in the generated files `STATUS.md` and `PROGRESS.md`, which reached the branch by merging main and are identical to main's; `README.md` and `Suggested.lean` are unchanged, and the description still agrees with the folder's change at this head. Accepted: there is no finding and no small correction; two format notes on untouched text are carried over, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, References (line 4437) and §AI.3.4 (line 1942): the key `SCH18` is in capitals while Scholze's other paper is `Sch13`; `Sch18` would match.

## N02 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, §AI.3.4 (line 1942): the valuative strict containment is cited as "(SCH18, Lemma 3.5, p. 12)". In SCH18 (arXiv v1) the notion is Definition 3.4 on that page and Lemma 3.5 only uses it; "Definition 3.4 and Lemma 3.5" would send the reader to the definition.

## Previous findings

The previous review (of `f4a0a3a`) had no finding and no small correction. Its other remarks:

- N01 — not repaired (untouched text): N01 above.
- N02 — not repaired (untouched text): N02 above.

<details><summary>What was checked</summary>

- The change since `f4a0a3a`: 5 lines added to `TauCetiRoadmap/AInfCohomology/PROGRESS.md` and 52 lines changed in `TauCetiRoadmap/AInfCohomology/STATUS.md`. Both files at this head equal main's; against main the folder differs only in the 22 lines of `README.md` that the previous reviews read (11 citations of EnhancedDerivedSheaves' layer E5:spectra-comparison that now name a section). No heading, layer, anchor or Lean declaration is removed, added or restated.
- Suppliers of the changed README lines: since `f4a0a3a` EnhancedDerivedSheaves gained a section E5:abstract.6 through the merge of main; §§E5:spectra-comparison.1 and .2, E5:abstract.2, E5:presentability.2 and E2.1, which this roadmap cites, are untouched. BordismFormalGroups and TangentialBordism did not change.
- Automatic checks on this head: all passed, the targeted build included. The check of the merge order and of citation cycles reports 24 roadmaps, 108 edges and 0 problems: no upward citation and no cycle. Elaborating `TauCetiRoadmap/AInfCohomology/Suggested.lean` gives six `sorry` warnings and nothing else.
- Files outside the folder: against main the pull request changes 92 files, each a `README.md` or `Suggested.lean` of one of its own 87 roadmap folders; nothing else.
- Title and description, read in full at the live pull request: "EnhancedDerivedSheaves: E5:spectra-comparison → 2", "Citations elsewhere that name a single section's title or object now name that section", "against `main` it changes 87 READMEs" (87 counted) and the line for this folder in the shared-folder list (also changed by #5417, which merges cleanly with this head) agree with the head. The two contract sentences that keep the layer citation (lines 158 and 4305) name objects of both sections.
- Seeded sample: none of the fifteen seeded targets lies in the changed lines; they stand as in the earlier reviews.
- Not verifiable: see below.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Layer AI.1 Examples (line 1229), which the new progress text cites as "the roadmap's own check": `η_f [R --f²--> R] = [R --f--> R]` | `R` a domain, `f` regular; then `R = ℤ`, `f = p` | `(η_f C)⁰ = {x : f²x ∈ fR} = R`, `(η_f C)¹ = fR ≅ R`, differential `f²/f = f`. `H¹`: `R/f²` modulo its `f`-torsion `fR/f²R` is `R/f` = `H¹[R --f--> R]` | agrees, and agrees with the general form `η_f[X₀ --fψ--> X₁] = [X₀ --ψ--> X₁]` (`ψ = f`) | none |
| Same Examples: `Lη_p(ℤ/p) = 0`, `Lη_p(ℤ/p²) = ℤ/p` | models `[ℤ --p--> ℤ]`, `[ℤ --p²--> ℤ]` in degrees −1, 0 | `η_p` gives `[ℤ --1--> ℤ]` (acyclic) and `[ℤ --p--> ℤ]` (`H⁰ = ℤ/p`); cohomology formula: `(ℤ/p)/(ℤ/p)[p] = 0`, `(ℤ/p²)/(pℤ/p²) = ℤ/p` | agrees | none |

The rows for untouched statements stand as in the previous review, of `f4a0a3a`.

No section of the README changed since `f4a0a3a`, so no changed section cites another roadmap and the table of supplier citations has no row; the six citations of the needs line at line 3549 stand as tabulated in the previous review, and the sections they cite are untouched (above).

- Source locators checked against the text: none new; the change touches no locator.
- Cross-roadmap citations resolved: the sections of EnhancedDerivedSheaves named by the 11 changed README lines exist at this head (headings E5:spectra-comparison.1 and .2).
- Library declarations opened: none; no Lean statement changes and no library claim is added to the README.
- Record: against the merge base, 0 headings, 0 layers and 0 declarations removed or retitled; no anchor touched.
- Overlaps: #5417 also changes this folder and merges cleanly with this head; no id this README cites is dropped by an open pull request.
- Supplier order: the dependency check reports `depcheck: 24 roadmaps, 108 edges, 0 problem(s)`.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed; none set aside.
- Pull request text: title and description checked against the 22-line change of the folder and the head; no sentence contradicted, no change of this folder left unstated.

Overlap check: read CrystallineCohomology, CohomologyComparisons, PrismaticCohomology, PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; nothing shared. The change touches no statement and no ownership.

Source independence: changed passages only: the 57 changed lines are generated status and progress text identical to main's, with no source locator of the roadmap; no passage of the README or of `Suggested.lean` changed, so nothing was compared and nothing is shared. Largest share of locators: CK, as in the folder on main (not recounted). Contents not compared: no layer is added, removed or reordered.

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017); Layer AI.7 is the Breuil–Kisin cohomology of Bhatt–Morrow–Scholze (2018), resting on Nikolaus–Scholze's Tate constructions. Rests on the README summary and bms2 §§1.2, 2.3.

## Not verifiable

- The Nikolaus–Scholze page numbers at line 3549 (unchanged by this head): the copy read in an earlier review is arXiv v2, where each cited statement stands one page later than the README's pages; the edition the README pages refer to was not read.
- The BMS2 Publ. IHÉS page for §2.3 (p. 216): the copy read is the arXiv version.
- The fifteen seeded targets lie in untouched text the change does not affect and were not read again.
- The claims of the generated status and progress text about the Tau Ceti library at a commit later than the pin: they are main's text, not this pull request's, and were not checked.

## Source issues

- none

## For the human reviewers

- none
