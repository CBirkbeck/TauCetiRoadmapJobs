# Review of AInfCohomology (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review: `TauCetiRoadmap/AInfCohomology/` did not change since `37ab830` (0 lines), so this round checked the pull request's title and its whole description as it stands now (61,307 characters) against the head, the consumers of this roadmap that the pull request changes, the automatic checks and the elaboration. Accepted: there is no finding and no small correction; two format notes on untouched text are carried over, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, References (line 4437) and §AI.3.4 (line 1942): the key `SCH18` is in capitals while Scholze's other paper is `Sch13`; `Sch18` would match.

## N02 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, §AI.3.4 (line 1942): the valuative strict containment is cited as "(SCH18, Lemma 3.5, p. 12)". In SCH18 (arXiv v1) the notion is Definition 3.4 on that page and Lemma 3.5 only uses it; "Definition 3.4 and Lemma 3.5" would send the reader to the definition.

## Previous findings

The previous review (of `37ab830`) had no finding and no small correction. Its other remarks:

- N01 — not repaired (untouched text): N01 above.
- N02 — not repaired (untouched text): N02 above.

<details><summary>What was checked</summary>

- The change since `37ab830`: none in the folder. Against main the folder still differs only in 22 lines of `README.md` (11 citations of EnhancedDerivedSheaves' layer E5:spectra-comparison that now name §E5:spectra-comparison.1 or .2). No heading, layer, anchor or Lean declaration is removed, added or restated.
- Title and description, read in full as they stand now. The passages that concern this folder, and the head agrees with each:
  - "EnhancedDerivedSheaves: E5:spectra-comparison → 2", with the general sentence that citations naming one section's object now name that section and the rest stay layer citations. Of the 15 mentions of that layer in this README, 11 name §E5:spectra-comparison.1 or .2; the four that stay layer citations (lines 158, 3619 and 4305, which name objects of both sections, and the Dependencies list at line 3950) are as the sentence says. No layer of this roadmap is divided, and the description claims none.
  - RelativeFarguesFontaine: "three units of AInfCohomology §AI.2.3 are cited in words or by their titles". The three titles it cites are bold units of §AI.2.3 at this head (README lines 1446, 1466, 1516).
  - RefinedTraceMethods: "Eleven lines that cited AInfCohomology §AI.7.2 through four Lean names …", "six of them also naming in words the results they use". The diff of that README against main removes 11 lines with those names and adds 11 that cite the unit "Circle actions, homotopy fixed points and Tate constructions" (README line 3529), six of them naming the Tate orbit lemma or the Tate comparison; this folder declares none of the four names.
  - AdmissiblePairsAndPadicHodgeStructures: §2.7 has "a route from AInfCohomology §§AI.2.1–AI.2.3, which has no slope classification to state it". True of this README, as in the previous review; the one line of that README changed since `37ab830` does not cite this roadmap.
  - The merge-order paragraph says this folder is also changed by #5417: so it is, #5417 is open, and the two heads merge cleanly.
- No change of this folder is left unstated: the 22 lines are citation refinements of the kind the description's opening paragraph describes.
- Other consumers the pull request changes on lines that cite this roadmap: PrismaticCohomology (4 lines) now cites §AI.7.2 by the unit titles "Circle actions, homotopy fixed points and Tate constructions" and "Spectral Tate diagonal" in place of two Lean-style names; both units stand in §AI.7.2 (lines 3529, 3561) and state what is used (rows below). The description has no entry for that README; whether it needs one belongs to that folder's review. GeneralAlgebraicKTheoryPartII and HeckeStacksAndLocalShtukas change such lines only in their citations of other roadmaps.
- Files outside the folder: against main the pull request changes only files of its own roadmap folders; nothing outside `TauCetiRoadmap/`.
- Automatic checks on this head: all passed, the targeted build included; none set aside. The check of the merge order and of citation cycles reports 41 roadmaps, 156 edges and no problem: no supplier later in the order, no cycle. Elaborating `TauCetiRoadmap/AInfCohomology/Suggested.lean` gives six `sorry` warnings and nothing else.
- Seeded sample: none of the fifteen seeded targets lies in changed text; they stand as in the earlier reviews.
- Not verifiable: see below.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §AI.7.2, Circle actions (line 3529), cited by the changed lines of RefinedTraceMethods and PrismaticCohomology: `X^{t𝕋} = cofib(Σ X_{h𝕋} → X^{h𝕋})` | `X = Hℤ`, trivial action; `X = 0` | `π_*Hℤ^{h𝕋} = ℤ[t]`, `|t| = −2`; `π_*ΣHℤ_{h𝕋} = H_{*−1}(ℂP^∞)`: ℤ in odd degrees ≥ 1; cofibre `ℤ[t^{±1}]`. Without Σ the orbit classes sit in even degrees ≥ 0 and periodicity fails | agrees: the shift Σ is the one that gives 2-periodic `π_*` | none |
| §AI.7.2, Spectral Tate diagonal (line 3561), cited by the changed PrismaticCohomology lines: `X → (X^{⊗p})^{tC_p}` natural, exact target | `p = 2`, `X = A ⊕ B`; `X = 0` | `(A⊕B)^{⊗2} = A² ⊕ B² ⊕ (AB ⊕ BA)`; the mixed term is induced from the trivial subgroup, Tate 0; so target is `(A²)^{tC₂} ⊕ (B²)^{tC₂}`, additive though `X^{⊗2}` is not | agrees with the route at line 3563 (mixed terms induced) | none |
| §AI.7.2 citation of EnhancedDerivedSheaves §E5:spectra-comparison.1: `Mod_{HR}(Sp) ≃ D(R)` | `R = ℤ`, `M = N = ℤ/p` | `π₀(M ∧_{Hℤ} N) = ℤ/p`, `π₁ = Tor₁^ℤ(ℤ/p, ℤ/p) = ℤ/p`, zero above; equals `H_*((ℤ/p) ⊗ᴸ (ℤ/p))` | agrees: relative smash is the derived tensor, as the cited section states | none |

The rows for untouched statements stand as in the previous review, of `37ab830`.

No section of the README changed since `37ab830`. The supplier citations of the lines changed against main, and the citations of this roadmap by consumer passages the pull request changes:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §AI.7.2 units (lines 3549, 3563, 3585, 3605, 3676, 3768) | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, heading at this head | yes: `HR ∈ CAlg(Sp)` and symmetric monoidal `Mod_{HR}(Sp) ≃ D(R)` | supplier README untouched since `37ab830` |
| §AI.7.2 units (lines 3529, 3549, 3628, 3630) and lines 4126, 4313 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, heading at this head | yes: symmetric monoidal comparison of symmetric spectra with `Sp`, carrying concrete `HR` to the abstract one | supplier README untouched since `37ab830` |
| PrismaticCohomology §2.24 needs line and contract row | AInfCohomology §AI.7.2, "Circle actions, homotopy fixed points and Tate constructions" | yes, unit at line 3529 | yes: finite-group Tate functor in (Sp), the `C_p` case with residual circle action | consumer row |
| PrismaticCohomology §2.24 needs line and contract row | AInfCohomology §AI.7.2, "Spectral Tate diagonal" | yes, unit at line 3561 | yes: natural lax symmetric monoidal `X → (X^{⊗p})^{tC_p}` | consumer row |
| RefinedTraceMethods, 11 lines | AInfCohomology §AI.7.2, "Circle actions, homotopy fixed points and Tate constructions" | yes, unit at line 3529 | yes: homotopy orbits, fixed points, Tate constructions and their comparison maps | consumer row |
| RelativeFarguesFontaine §6 lines | AInfCohomology §AI.2.3, three unit titles | yes, units at lines 1446, 1466, 1516 | yes, as in the previous review | consumer row |
| AdmissiblePairsAndPadicHodgeStructures §2.7 | AInfCohomology §§AI.2.1, AI.2.2 (with "Operations in valid BKF subcategories", line 1375), AI.2.3 | yes | yes, as in the previous review | consumer row |

- Source locators checked against the text: none new; nothing in the folder changed.
- Cross-roadmap citations resolved: 2 supplier sections of the 11 changed lines; 3 sections and 6 unit titles of this roadmap that changed consumer lines cite.
- Library declarations opened: none; no Lean statement changes and no library claim is added.
- Record: against the merge base, 0 headings, 0 layers and 0 declarations removed or retitled; no anchor touched.
- Overlaps: #5417 also changes this folder and merges cleanly with this head; no id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids.
- Supplier order: `depcheck: 41 roadmaps, 156 edges, 0 problem(s)`; no upward citation, no cycle.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed; none set aside.
- Pull request text: title and the full description checked against the 22-line change of the folder and the head; nothing contradicted, nothing about this folder left unstated.

Overlap check: read CrystallineCohomology, CohomologyComparisons, PrismaticCohomology, PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; nothing shared. Their scopes stand as read in the earlier reviews; this head changes no statement and no ownership of this roadmap.

Source independence: changed passages only: no passage of the README or of `Suggested.lean` changed since `37ab830`, so nothing was compared and nothing is shared. Largest share of locators: CK, as in the folder on main (not recounted). Contents not compared: no layer is added, removed or reordered.

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017); Layer AI.7 is the Breuil–Kisin cohomology of Bhatt–Morrow–Scholze (2018), resting on Nikolaus–Scholze's Tate constructions. Rests on the README summary and bms2 §§1.2, 2.3.

## Not verifiable

- The Nikolaus–Scholze page numbers at line 3549 (unchanged): the copy read in an earlier review is arXiv v2, where each cited statement stands one page later than the README's pages; the edition the README pages refer to was not read.
- The BMS2 Publ. IHÉS page for §2.3 (p. 216): the copy read is the arXiv version.
- The fifteen seeded targets lie in untouched text and were not read again.

## Source issues

- none

## For the human reviewers

- none
