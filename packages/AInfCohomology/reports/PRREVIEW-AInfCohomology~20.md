# Review of AInfCohomology (pull request #4629 at 37ab830)

**Verdict:** accepted

**Summary.** An incremental re-review: `TauCetiRoadmap/AInfCohomology/` did not change since `58e8cbd` (0 lines), so this round checked the pull request's title and its whole description as it stands now against the head, the consumers that changed around the folder, the automatic checks and the elaboration. Accepted: there is no finding and no small correction; two format notes on untouched text are carried over, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, References (line 4437) and §AI.3.4 (line 1942): the key `SCH18` is in capitals while Scholze's other paper is `Sch13`; `Sch18` would match.

## N02 — Untouched text: `TauCetiRoadmap/AInfCohomology/README.md`, §AI.3.4 (line 1942): the valuative strict containment is cited as "(SCH18, Lemma 3.5, p. 12)". In SCH18 (arXiv v1) the notion is Definition 3.4 on that page and Lemma 3.5 only uses it; "Definition 3.4 and Lemma 3.5" would send the reader to the definition.

## Previous findings

The previous review (of `58e8cbd`) had no finding and no small correction. Its other remarks:

- N01 — not repaired (untouched text): N01 above.
- N02 — not repaired (untouched text): N02 above.

<details><summary>What was checked</summary>

- The change since `58e8cbd`: none in the folder. Against main the folder still differs only in 22 lines of `README.md` (11 citations of EnhancedDerivedSheaves' layer E5:spectra-comparison that now name §E5:spectra-comparison.1 or .2). No heading, layer, anchor or Lean declaration is removed, added or restated.
- Title and description, read in full as they stand now. Four passages concern this folder, and the head agrees with each:
  - "EnhancedDerivedSheaves: E5:spectra-comparison → 2", with the general sentence that citations naming one section's object now name that section and the rest stay layer citations. Of the 15 mentions of that layer in this README, 11 name §E5:spectra-comparison.1 or .2 (one of them twice); the four that stay layer citations (lines 158, 3619 and 4305, which name objects of both sections, and the Dependencies list at line 3950) are as the sentence says. No layer of this roadmap is divided, and the description claims none.
  - RelativeFarguesFontaine: "three units of AInfCohomology §AI.2.3 are cited in words or by their titles". Its README cites exactly three: "Boundary neighbourhoods and section rings of Y^an", "Integral Robba Frobenius descent and no-leg shtukas" and "Analytic reconstruction of a finite free BKF module"; each is a bold unit of §AI.2.3 at this head (README lines 1446, 1466, 1516).
  - RefinedTraceMethods: "Eleven lines that cited AInfCohomology §AI.7.2 through four Lean names …" now cite the unit "Circle actions, homotopy fixed points and Tate constructions". The diff of that README against main removes 11 lines with those names and adds 11 citing §AI.7.2; none of the four names remains there, and this folder declares none of them. The unit is at README line 3529.
  - AdmissiblePairsAndPadicHodgeStructures (changed since `58e8cbd`): §2.7 has "a route from AInfCohomology §§AI.2.1–AI.2.3, which has no slope classification to state it". True of this README: §AI.2.1 has the structure theorem, §AI.2.2 the crystalline-rigidified BKF modules and their operations, §AI.2.3 the Fargues classification, and no unit of this roadmap classifies bundles by slopes (slopes occur only inside the proof route of one §AI.2.3 unit and in one Check of Layer AI.6). The three sections state what §2.7's needs line takes from them (rows below).
  - The merge-order paragraph says this folder is also changed by #5417: so it is, #5417 is open, and the two heads merge cleanly.
- No change of this folder is left unstated: the 22 lines are citation refinements of the kind the description's opening paragraph describes.
- Files outside the folder: against main the pull request changes only `README.md` and `Suggested.lean` files of its own roadmap folders; nothing else. Since `58e8cbd`: AdmissiblePairsAndPadicHodgeStructures (both files), PadicHodgeTheory and ReductiveGroups (README each); EnhancedDerivedSheaves, RelativeFarguesFontaine, RefinedTraceMethods and TangentialBordism did not change.
- Automatic checks on this head: all passed, the targeted build included; none set aside. The check of the merge order and of citation cycles reports 29 roadmaps, 126 edges and 0 problems. Elaborating `TauCetiRoadmap/AInfCohomology/Suggested.lean` gives six `sorry` warnings and nothing else.
- Seeded sample: none of the fifteen seeded targets lies in changed text; they stand as in the earlier reviews.
- Not verifiable: see below.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §AI.2.1, A_inf module structure theorem (line 1313), cited by the changed §2.7 of AdmissiblePairsAndPadicHodgeStructures: `0→M_tor→M→M_free→M_bar→0` | `M = (p,ξ) ⊂ A_inf`; `M = A_inf/p`; `M = A_inf^n`, `n = 0` | `(p,ξ)`: `M_tor = 0`, `M_free = A_inf`, `M_bar = A_inf/(p,ξ) = O_C/p`, killed by `p`. `A_inf/p`: `M_tor = M`, `M_free = 0`. Free: both outer terms 0 | agrees; in each case `M[1/p] = M_free[1/p]`, the isogeny the consumer uses | none |
| Same theorem, freeness criterion: `M⊗O_C` p-torsion-free ⇒ free | `M = (p,ξ)`; `M = A_inf/p` | `(p,ξ)/ξ(p,ξ)`: class of `ξ` is nonzero (`ξ ∉ (pξ,ξ²)`) and `p·ξ = ξ·p ∈ ξM`, so p-torsion; `A_inf/(p,ξ) = O_C/p` is p-torsion | agrees: neither non-free module passes the criterion | none |
| §AI.2.3, Fargues classification (line 1535), cited by the same §2.7: finite free BKF ↔ `(T,Ξ)`, preserving Tate twists | `M = A_inf{1}`, rank 1 | `T = ℤ_p(1)`, `Ξ = ξ^{-1}·(T⊗B_dR⁺)` up to the fixed sign convention: one lattice step from `T⊗B_dR⁺`, as a twist by one requires; `T = 0` gives `M = 0` | agrees; statement restricted to finite free objects, as the text says | none |

The rows for untouched statements stand as in the previous review, of `58e8cbd`.

No section of the README changed since `58e8cbd`. The supplier citations of the lines changed against main, and the citations of this roadmap by the consumer passage the description newly describes:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §AI.7.2 units (lines 3549, 3563, 3585, 3605, 3676, 3768) | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, heading at this head | yes: `HR ∈ CAlg(Sp)` and `Mod_{HR}(Sp) ≃ D(R)` | supplier untouched since `58e8cbd` |
| §AI.7.2 units (lines 3529, 3549, 3628, 3630) and lines 4126, 4313 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, heading at this head | yes: symmetric monoidal comparison of symmetric spectra with `Sp`, carrying concrete `HR` to the abstract one | supplier untouched since `58e8cbd` |
| AdmissiblePairsAndPadicHodgeStructures §2.7 | AInfCohomology §AI.2.1 | yes, heading and the unit at line 1313 | yes: finitely presented `M` with `M[1/p]` projective maps to finite free `M_free` with p-power-torsion kernel and cokernel killed by a power of the maximal ideal | consumer row, for the description's sentence |
| AdmissiblePairsAndPadicHodgeStructures §2.7 | AInfCohomology §AI.2.2 | yes, units at lines 1363 and 1375 | yes: crystalline-rigidified BKF modules with a fixed section `W(k)→A_inf`; tensor, duals, internal Hom on finite free objects | consumer row |
| AdmissiblePairsAndPadicHodgeStructures §2.7 | AInfCohomology §AI.2.3 | yes, unit at line 1535 | yes: tensor equivalence of finite free BKF modules with pairs `(T,Ξ)` over algebraically closed `C` | consumer row |

- Source locators checked against the text: none new; nothing in the folder changed.
- Cross-roadmap citations resolved: 2 supplier sections of the 11 changed lines; 3 sections and 5 unit titles of this roadmap that consumers named in the description cite.
- Library declarations opened: none; no Lean statement changes and no library claim is added.
- Record: against the merge base, 0 headings, 0 layers and 0 declarations removed or retitled; no anchor touched.
- Overlaps: #5417 also changes this folder and merges cleanly with this head; no id this README cites is dropped by an open pull request, and this pull request drops none.
- Supplier order: `depcheck: 29 roadmaps, 126 edges, 0 problem(s)`; no upward citation, no cycle.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed; none set aside.
- Pull request text: title and the full description (45,977 characters) checked against the 22-line change of the folder and the head; nothing contradicted, nothing about this folder left unstated.

Overlap check: read CrystallineCohomology, CohomologyComparisons, PrismaticCohomology, PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; nothing shared. Their scopes stand as read in the earlier reviews; this head changes no statement and no ownership of this roadmap.

Source independence: changed passages only: no passage of the README or of `Suggested.lean` changed since `58e8cbd`, so nothing was compared and nothing is shared. Largest share of locators: CK, as in the folder on main (not recounted). Contents not compared: no layer is added, removed or reordered.

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017); Layer AI.7 is the Breuil–Kisin cohomology of Bhatt–Morrow–Scholze (2018), resting on Nikolaus–Scholze's Tate constructions. Rests on the README summary and bms2 §§1.2, 2.3.

## Not verifiable

- The Nikolaus–Scholze page numbers at line 3549 (unchanged): the copy read in an earlier review is arXiv v2, where each cited statement stands one page later than the README's pages; the edition the README pages refer to was not read.
- The BMS2 Publ. IHÉS page for §2.3 (p. 216): the copy read is the arXiv version.
- The fifteen seeded targets lie in untouched text and were not read again.

## Source issues

- none

## For the human reviewers

- none
