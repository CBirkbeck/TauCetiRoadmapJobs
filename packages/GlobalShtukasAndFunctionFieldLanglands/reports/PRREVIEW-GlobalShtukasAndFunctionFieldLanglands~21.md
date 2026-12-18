# Review of GlobalShtukasAndFunctionFieldLanglands (pull request #7026 at f86d71a)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `4bedce6` and the object of the check is the pull request's title and description as they stand now. Every sentence of the description that bears on this folder, and every sentence about the five part pull requests that I could recompute, agrees with this head. There are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- none: the review of `4bedce6` had no finding, small correction or format note.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.25 Check 3, the one line this pull request changes in the folder and the description's row "§1.25, third Check" | families `(ℓ^{1/n})`, `(ℓ^{−n})`, ℓ = 2 | `(∏O_E)[1/λ]` = families in E with `v_λ ≥ −N` for one N; `v(ℓ^{−n}) = −n` unbounded; `ℓ^{1/n} ∈ E` forces `n ≤ [E:Q_ℓ]` | both excluded, as stated | none |
| Description: "The twelve repair commits … cherry-picked" plus the "further change" paragraphs | the 18 commits of the branch | first 12 commits are the part repairs; the 6 later ones (ArithmeticGaloisRepresentations, ClassFieldTheory, FactorRigidity twice, NeronModels, AnalyticNumberTheoryPartI) each have a paragraph | true | none |
| Description: "Four of the five parts conflict with `main`" | merge of each part head with `main` | #6682: 5 conflicts, #6711: 1, #6712: 2, #6714: 2, #6719: 0 | true | none |
| Description: "Once this is merged, … #6711 … add[s] nothing", for this folder | folder at the head of #6711 against this head | 0 lines differ; the merge of #6711 into this head is clean | true | none |
| Description: the two `Suggested.lean` files equal those of #6682 except FactorRigidity's | diff of both files against the head of #6682 | EigenvalueAndSingularValueInequalities: 0 lines; FactorRigidity: 27 insertions, 5 deletions | true | none |
| Description: conflicts of #6712, #6714, #6719, #6682 with this pull request | merge of each part head into this head | ArithmeticGaloisRepresentations README; ClassFieldTheory README; NeronModels README; FactorRigidity README and `Suggested.lean` | true, as each paragraph says | none |
| Description: `check_sections.py` counts | rerun at this head against the merge base `3102341` | 10 changed READMEs: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG | true | none |

The rows of the untouched statements stand as in the previous review, of `4bedce6`.

- Source locators checked against the text: 0 new (the folder is unchanged; the two of the previous review, LO-II Remark 3.21 and Sun §2.3, stand).
- Library declarations opened: 0 new; `Suggested.lean` declares nothing.
- Cross-roadmap citations resolved: the changes made since `4bedce6` in the pull request's other folders fall in ArithmeticGaloisRepresentations §§1.19 and 5.13a, ClassFieldTheory §7.2, AnalyticNumberTheoryPartI §2.31d, FactorRigidity and NeronModelsAndSemistableAbelianVarieties; this README cites only ArithmeticGaloisRepresentations Layer 2 among them, so no citation of this roadmap is touched. No citation and no Lean name of the README is found nowhere.
- The record: 8 layers at the merge base and at this head; no heading, item or declaration removed; the folder's change against `main` is the one line of §1.25.
- Pull request text: the title, the table row for this roadmap and the sentences on #6711 describe this folder's change exactly; it adds a revision of a roadmap on `main`, removes or renumbers no section, removes no declaration and changes no supplier here. No file outside the pull request's own ten folders is changed.
- Other open pull requests that change this roadmap: #6711 (folder identical to this head) and #5417 merge cleanly with this head.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GlobalShtukasAndFunctionFieldLanglands/Suggested.lean` exits 0 with no message; the file has no declaration to `#check` or probe.

Overlap check: read HeckeStacksAndLocalShtukas, GlobalShtukasAndFunctionFieldLanglandsPartII, EndoscopicTransferAndUnitaryTraceComparison; nothing shared.

Source independence: changed passages only; the folder has no changed passage since `4bedce6`, so 0 passages compared; the previous comparison (1 passage with 2 sources, LO-II Remark 3.21 and Sun §2.3, none shared) stands. Largest share VL, 54 of 99 bracketed locators; contents not compared, since no layer is added, removed or reordered.

Research link: the headline targets are V. Lafforgue's global parameterization (2018), Genestier–Lafforgue's local parameterization (2017), L. Lafforgue's correspondence for GL_r (2002), Xue's finiteness and smoothness theorems and Yun–Zhang's Eisenstein decomposition (2017, 2019); §1.25 supplies the Q̄_ℓ-coefficients for compactly supported cohomology of non-quasi-compact shtuka stacks. Rests on the README and on LO-II and Sun.

Scope: mainstream mathematics — V. Lafforgue, J. Amer. Math. Soc. 31(3) (2018) 719–891; L. Lafforgue, Invent. Math. 147(1) (2002) 1–241; Yun–Zhang, Ann. of Math. 186(3) (2017) 767–911; each venue verified from its Crossref record. The change is a correction of a Check and adds no section, target or source.

## Not verifiable

- The description's counts "115 lines" added by the five parts and lacking on `main`, "113 are on this branch", and "Eleven commits applied without conflict": not recomputed; they describe how the branch was assembled, and none concerns this folder beyond its one line, which is on the branch.

## Source issues

- none

## For the human reviewers

- none
