# Review of SchemeAndStackFoundationsPartII (pull request #2272 at d3f806f)

**Verdict:** accepted

**Summary.** Accepted: no finding. The 58 changed lines retitle the roadmap, move the file-and-line column of the two library supplier tables to the pins of the content repository's main branch, and restate the slice-comparison row without an exactness hypothesis; all 33 rows and the four inline line numbers were opened at main's pins and are right there, and the restated row matches the declaration. One small correction (the branch's own manifest is older than main's, so the tables do not describe the libraries this head builds against) and two format notes carried from the previous review, none blocking. Left to the humans who approve: the items of the previous review, and the title, which no longer names the base roadmap.

## C01 — The supplier tables describe main's pins, while this head still builds against older ones

A reader who checks the tables against the libraries this branch pins finds 23 of the 33 rows on another line, and one row that says something the pinned declaration does not. The tables are introduced by "At the pinned Mathlib of the content repository's manifest" and "At the pinned Tau Ceti of the content repository's manifest" (lines 375 and 394). At the manifest on main (Mathlib `9a422c5`, Tau Ceti `f98bd9c`) every row is right. The branch's own `lake-manifest.json` is main's older one (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): there, for example, `HenselianRing` is at line 81, `TauCeti.CommAlgCat.fppfTopology` at 61, and `CategoryTheory.Sheaf.cohomologyPresheafObjIsoOverH` (TauCeti/CategoryTheory/Sites/SheafCohomology/Over.lean, line 141 there) still takes three instance hypotheses, `IsRightAdjoint` and `PreservesFiniteColimits` of the restriction and `PreservesFiniteLimits` of its left adjoint, which the row at line 418 says are "proved there and not assumed". At main's pin they are indeed gone (the left adjoint's exactness is an instance of TauCeti/CategoryTheory/Sites/Over/Extension.lean).

Nothing in the text needs to change: merging main into the branch brings the manifest the tables describe, and lets `Suggested.lean` be built against it (it was elaborated here only at the branch's pins; the declarations it uses have the same signatures at both).

## N01 — Three locators name the wrong kind of item or one page too many

"CS24 §4.1.2, p.36" (Conventions, line 35) is Example 4.1.2; "§§4.1.5–4.1.6" in the References (line 511) is §4.1.5 and Lemma 4.1.6; BC22 Proposition 2.1.4 with its proof is on p.7 alone, not pp.7–8 (line 428; the same range on line 430 is right for Theorem 2.1.6).

## N02 — Four rows of the Tau Ceti supplier table are consumed by no *Needs:* line

`TauCeti.AffineGroupSchemeCat.algebraPointsFunctorIsoCoordinatePointsFunctor`, `TauCeti.smoothAffineGroupSchemeProperty_inverseImage`, `TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.cartierDual` and `…cartierDualBaseChangeNatIso` (lines 403, 404, 407, 408) appear only in the table. Naming them in the *Needs:* line of the contract that speaks of "the pinned point comparison" and the "native Cartier dual" (line 438) would say where the rows are used.

## Previous findings

The previous report (of `7fca6d3`) had no finding; its two format notes are accounted for here.

- N01 — not repaired: lines 35, 511 and 428 are unchanged; written again as N01.
- N02 — not repaired: the four table rows keep their text (two of them a new line number); written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Row `CategoryTheory.Sheaf.cohomologyPresheafObjIsoOverH` (line 418): no exactness hypothesis, sheafification and `Ext` on site and slice | The declaration at main's pin and at the branch's pin | main's pin, Over.lean:243: binders `HasSheafify J`, `HasExt` on `J` and on `J.over U` only; branch's pin, line 141: three further exactness instances | true at main's pin, false at the branch's | C01 |
| File-and-line column of the Mathlib table (12 rows) and Tau Ceti table (21 rows) | Each declaration looked up at both pins | main's pin: 33 of 33 on the stated line; branch's pin: 10 of 33 | right for the manifest on main | C01 |
| Inline line numbers: `hasExt_of_hasDerivedCategory` 87, `UniformSpace.Completion.algebra` 201, `Unitization.instCommRing` 551, `AlgHom.convCommGroupOfSemiring` 322, `multiplicativeGroupPoints_naturality` 111 | main's pin | all five on the stated line; `homEquiv_comp_baseChangeAlgEquiv` is in namespace `TauCeti.Algebra.WeilRestriction` (Basic.lean) | true | none |
| Title "flat cohomology of henselian and complete rings"; "This roadmap owns …" (line 357) | README searched for "Part II"/"second part"; other roadmaps searched for the old title | no leftover in the README; no roadmap on main or open cites the old title; `Suggested.lean` docstring carries the new title | consistent | none |
| `flatCohomology_henselian_invariance`, `flatCohomology_algebraization` (cited by §§2.2–2.3; unchanged) | Elaboration at the branch's pins; signatures of the Tau Ceti declarations used at main's pins | elaborates, `sorry` at lines 102 and 130 the only warnings; `coordinateHopfAlgebra`, `AlgHom.mapValue`, `fppfTopology` have identical signatures at both pins | unchanged | none |

The rows for untouched statements stand as in the previous review, of `7fca6d3`; `Suggested.lean` differs from that head only in the title line of its docstring.

- Source locators checked against the text this round: 0 new (the diff changes no source locator and no statement of §§1.1–3.2, so the seeded sample falls in none of the changed passages); the three of N01 stand as read in the previous review.
- Library declarations opened: 33 table rows and 5 inline names, each at both pins (Mathlib `9a422c5` and `1b1ccf4`, Tau Ceti `f98bd9c` and `2fd255d`).
- Cross-roadmap citations in the changed passages: SchemeAndStackFoundations §§2.7, 2.9, 2.9a in the Scope sentence, unchanged apart from "This roadmap owns".
- Automatic checks: all pass at this head. Dependency check: `depcheck: 33 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates at the branch's pins with `sorry` on the two theorems as the only warnings.
- Pull request text: title and prose read against this head; no sentence is contradicted ("as a Part II of SchemeAndStackFoundations" still describes the folder; the description quotes neither the README's title nor a line number).
- Overlap check: read PurityForFlatCohomology, ArcTopologyAndDescent, PrismaticCohomologyPartIII; nothing shared (as in the previous review: supports on schemes are owned by SchemeAndStackFoundations §2.9a, supports on animated algebras by PurityForFlatCohomology §3.2, and this roadmap cites both).

Source independence: changed passages only; 3 passages compared (the title, the Summary sentence and the restated table row) with 2 sources (CS24, BC22), none shared; largest share CS24, as in the previous review; contents not compared again, the change adding, removing or reordering no layer.

Research link: Layers 1–3 state the continuity formula, henselian invariance and adic descent of Česnavičius–Scholze (2023), §§5.6–5.7, with the algebraization criterion of Bouthier–Česnavičius (2022), §2.1, used for torsors over complete and henselian rings and for flat cohomology of perfectoid rings; rests on the README's Summary and on CS24 lines 2954–3260.

## Not verifiable

- Elaboration of `Suggested.lean` at main's pins: the branch's manifest is older, and Lean was run only at the branch's pins; the signatures of the Tau Ceti declarations the file uses were compared by reading.
- The published numbering of Y18 (2.8, 4.3, 6.9), which the README gives beside the preprint numbering: only the preprint was read.
- The claim of the description that four review rounds and two red-team rounds preceded the port: not a matter of the folder.

## Source issues

- none

## For the human reviewers

- Title: the README is now titled "flat cohomology of henselian and complete rings" and no longer says "part II"; the folder is still `SchemeAndStackFoundationsPartII`, and the Scope section (line 357) says where SchemeAndStackFoundations stops.
- Arrangement: the README's sections correspond in order to CS24 5.6.2–5.6.13 and 5.7.1–5.7.2; the order is forced by the *Needs:* lines, and line 3 does not say the roadmap follows that article.
- Conditional acceptance: twenty declared contracts ask SchemeAndStackFoundations, PrismaticCohomologyPartIII and DerivedModuleAlgebra, all on main, for statements they do not yet make; §2.9a exists only at the head of #2531.
- Wording: a 17-word run is shared with BC22 Lemma 2.1.3 (README line 215, BC22 line 258).
- Licence: DJ is an undated author note read from the author's page; it is cited once, for a convention (line 33).
