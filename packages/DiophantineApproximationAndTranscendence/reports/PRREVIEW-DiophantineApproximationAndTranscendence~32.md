# Review of DiophantineApproximationAndTranscendence (pull request #6706 at 27aa4b1)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `750d48d` and the pull request's title and description were read against this head. Every sentence of the description about this roadmap agrees with the head and with the folder's difference from #3027, so the earlier correction on the description is repaired. There is no finding; one small correction in untouched text is carried over, and there is no format note. The earlier finding on ownership is deferred (D01) and is not counted. Nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: README §2.5, line 1067, names a Tau Ceti lemma that the pin does not have

`TauCeti.linearIndependent_coordForms` is in neither the pinned Mathlib nor the pinned Tau Ceti, so a reader who searches for it finds nothing. `TauCeti/NumberTheory/Height/Twisted/Basic.lean` has `TauCeti.coordForms_apply` and `TauCeti.coordForms_eq_one` (the coefficient matrix of the coordinate forms is the identity), from which independence follows. Name those, or state the fact in prose. This is for a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 (the description did not say that this folder leaves out §1.3a of #3027): repaired. The list of repairs now has "DiophantineApproximationAndTranscendence: §1.3a (spherical heights of multihomogeneous forms) is left out with the lines that go with it …", and both lists of what stays in #3027 name §1.3a.
- C02 (untouched text, `TauCeti.linearIndependent_coordForms`): not repaired; README line 1067 still names it. Repeated as C01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §2.5a whole space, `adelicSubspaceHeight_top` (cited by the description's "(3): adelic subspace heights") | ι empty; ℚ, n = 1, A_∞ = 2, A_p = 1 | empty minor 1, Plücker 1, height 1 = (idele norm 1)^1; 2·1 = 2 = (idele norm 2)^(1/1) | holds |

The rows for the other statements stand as in the previous review, of `750d48d`: the folder has not changed since.

No changed section cites another roadmap (the folder's change is empty), so the table of supplier citations has no row; the two citations of §2.5a (GlobalNumberFields Layers 8 and 0) stand as in the previous review.

- The folder: 0 changed lines since `750d48d`; no section, target or source added.
- The description against the head, 9 statements about this roadmap checked: "(3): adelic subspace heights (elementary properties, submodularity, Northcott)" against the three added headings §§2.5a–2.5c; 31+3+3+2+2+2+1+1 = 45 sections in 8 roadmaps; 19 files change against `main`, 7 of them `Suggested.lean`; 18 of the 19 are among the 145 files of #3027 (all but `TauCetiRoadmap/BanachSpaceTheory/Suggested.lean`), which leaves 127; the difference of this folder from #3027's head is the README alone (6 insertions, 29 deletions): §1.3a, its sentence in the Layer 1 Dependencies, its clause and id in the scope, the BanachSpaceTheory contract, the references Philippon 1991, BGS94 and Bost 2001, the *Needs:* line of §2.5a (GlobalNumberFields Layers 8 and 0) and "p. 53" in §2.5c, as the description lists them; SlopesOfHermitianVectorBundles §6.6 on `main` is "Spherical heights of multiforms"; the conflict with #3027 in this README is covered by the shared-folders paragraph (no fixed order, the second to merge is rebased).
- Library declarations opened at the pin: `TauCeti.coordForms_apply`, `TauCeti.coordForms_eq_one` (`TauCeti/NumberTheory/Height/Twisted/Basic.lean`); `linearIndependent_coordForms` occurs in neither pinned library.
- Elaboration: `Suggested.lean` elaborates with 48 warnings, all `declaration uses sorry`; no error, no `set_option`.
- Dependency check: `depcheck: 42 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. Nothing outside the pull request's own roadmap folders changes.
- Seeded sample: none of the fifteen targets falls in a changed passage (there is none).
- Overlap facts: no id cited here is dropped by an open pull request and none is defined only by an open revision; §§2.5a and 2.5c are added by #3027 as well, the same text of the same author, so the second to merge renumbers nothing new: it is rebased, as the description says.

Overlap check: read SubspaceTheorem, HeightsAndUnits, LinearFormsInLogarithms, AdelicHeightsAndSuccessiveMinima (on main), and SlopesOfHermitianVectorBundles (on main, found by object). SubspaceTheorem and HeightsAndUnits hand twisted heights and subspace heights to this roadmap; LinearFormsInLogarithms shares nothing. The elementary properties, submodularity and Northcott property of `H_A` are shared with AdelicHeightsAndSuccessiveMinima §2.5a and SlopesOfHermitianVectorBundles §§1.5, 1.6: deferred (D01).

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared in this round, and the comparison of the previous review stands (6 passages with Roy–Thunder and Gaudron, nothing shared beyond formulas and short definitional clauses; largest share of the changed locators Roy–Thunder, 5 of 8). Contents not compared: no layer is added, removed or reordered.

Research link: §§2.5a–2.5c are the twisted heights of Roy–Thunder 1996 (absolute Siegel lemma) with the submodularity and finiteness of Gaudron 2008, the inputs of slope theory for adelic vector bundles. This rests on the README and the two sources read.

Scope: mainstream mathematics — the pull request revises a roadmap on `main` and adds §§2.5a–2.5c, stated in Roy–Thunder, J. reine angew. Math. 476 (1996), 1–26 (venue verified in the Crossref record of the article) and Gaudron, Rend. Sem. Mat. Univ. Padova 119 (2008) (verified on the article's first page); number theory; neither author is the pull request's.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation resolver reports `Baker.schneiderLang` and `Baker.linearIndependent_cons_one_of_linearIndependent_rat` as found nowhere, but this roadmap's `Suggested.lean` declares both; it searched only the pinned libraries.

## Source issues

- none

## For the human reviewers

- none
