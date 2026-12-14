# Review of VectorBundlesAndIsocrystals (pull request #5289 at a5f76ee)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `59bc19d`, in which the pull request's title and description were read in full against this head. The folder is unchanged; the title's count of 55 closed declarations, the description's file counts and every sentence it writes about this roadmap agree with the head. There is no finding. One small correction concerns the description (this README no longer merges mechanically with the open revision that numbers its sections) and two format notes are carried over; none blocks, and nothing is left for a human beyond the final approval.

## C01 — The description says the new units sit "away from existing text", but in this README the pull request and #4629 now conflict, and after #4629 the two new units need numbers

A reader of the description expects the second of the two pull requests to merge `main` in without work in this folder. A trial merge of this head with the head of #4629 conflicts in `TauCetiRoadmap/VectorBundlesAndIsocrystals/README.md`, in the *Needs:* line of Layer 5's Dependencies: this pull request appends "*Countable inverse systems of BC objects* also needs LocallyAnalyticDistributions §§0.0 and 0.2." to it, and #4629 rewrites "cohomology targets of Layer 6" as "local-system targets of §6.1" in the same line. #4629 also gives every section heading of this README a number (`### 0.1 …`, `### 2.4 …`), so the group *Countable limits and bounded period targets* and its two units, added here without ids, would be the only unnumbered ones in Layer 5 once both are merged, and the citations by title in CstConjectureForDaggerVarieties §§4.1 and 4.3 and VectorBundlesAndIsocrystalsPartII §§6.1 and 6.4 would then want those ids.

The order is stated ("whichever of the two merges second gets `main` merged in"), so nothing is undecided. The sentence would be right as: "The new units sit at the ends of layers or groups; in VectorBundlesAndIsocrystals the sentence appended to Layer 5's Dependencies is on a line #4629 also edits, and the two new units take ids in #4629's numbering if it merges first; whichever of the two merges second gets `main` merged in."

## N01 — In *Bounded period targets of BC maps* (line 1622), "the content is that one N serves every `Λ`" undersells the statement

Uniformity over the elements of a single `W(Λ)` is already the point at `Λ = C`, where the unit's third Check (a source that is not BC) fails. "one N serves every element of every `W(Λ)`" would say what is meant.

## N02 — The third bullet of *Countable inverse systems of BC objects* (line 1606) says "the left heart", while LocallyAnalyticDistributions §0.0 constructs two

§0.0 builds a nonseparated and a Hausdorff left heart. All terms here are Fréchet, so the statement holds in both; "in either left heart" would remove the choice.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `59bc19d`) had no finding (no R-numbered point). Its small correction and format notes at this head:

- C01 (untouched *VS Hom vanishing from torsion period modules* cites no bounded-image lemma) — not repaired: deferred (D01).
- N01 ("one N serves every `Λ`") — not repaired: the sentence stands at line 1622; written again as N01.
- N02 ("the left heart") — not repaired: the bullet stands at line 1606; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| *Countable inverse systems of BC objects* (cited by the description's table of new units; unchanged) | constant tower `W_n=ℚ_p`, identities; section `a_0=0`, `a_n=−Σ_{k<n}b_k` | `a_n−a_{n+1}=−Σ_{k<n}b_k+Σ_{k≤n}b_k=b_n`, so δ onto; `ker δ` = constant sequences = `ℚ_p` | holds; first Check true | none |
| *Bounded period targets of BC maps* (same table; unchanged) | `W=ℚ_p`, `f_C(1)=t^{−3}`; `W=0` | image `ℚ_p·t^{−3}`: inside `t^{−3}B_dR⁺`, not inside `t^{−2}B_dR⁺`; `W=0`: `N=0` | holds; N depends on f | N01 |
| Description: "Close 55 declared supplier gaps" | sum of its own bullets | 35 citations + 2 + 4 + 6 + 4 + 1 + 2 + 1 settled in consumers = 55 | agrees | none |
| Description: "Files changed: 24 README files" and six `Suggested.lean` files | diff against the merge base `66d1f26` | 30 files: 24 `README.md`, 6 `Suggested.lean` (AutomorphicCongruences, BreuilKisinModules, CstConjectureForDaggerVarieties, EnriquesSurfacesAndIntegralNonexistence, ModpRepresentationsOfGL2OverLocalFields, ProetaleCohomologyOfPAdicCurvesAndTowers) | agrees | none |
| Description: this roadmap's row of *New units* | folder diff against the merge base | 42 insertions, 2 lines extended by one sentence each; one group heading and two unit headings at the end of Layer 5, before Examples; consumers named as in Downstream consumers | agrees | none |
| Description: LocallyAnalyticDistributions "cited for the first time", not citing back | LocallyAnalyticDistributions README at this head | §0.0 at its line 44 with *Left hearts and strict exactness* (line 92); §0.2 at line 287 with *Fréchet open mapping* (line 313); 0 occurrences of this roadmap's name | agrees; no cycle | none |
| Description: "#4629 … edits five of them … away from existing text" | trial merge of this head with the head of #4629 | conflict in 2 READMEs, this one in one hunk (Layer 5 Dependencies line) | order stated; wording inexact | C01 |

The rows for the untouched statements stand as in the previous review, of `59bc19d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| *Countable inverse systems of BC objects* (unchanged since `59bc19d`) | LocallyAnalyticDistributions §0.0 | yes, at this head | yes: left hearts, classical embedding, left cohomology of a two-term complex | no citation back |
| same unit | LocallyAnalyticDistributions §0.2 | yes | yes: a continuous linear surjection of Fréchet spaces over a complete nontrivially valued field is open | — |

- Source locators checked against the text: 0 new (no passage changed); the locators of the two units stand as checked in the reviews of `95512ee` and `59bc19d`.
- Library declarations opened at the Tau Ceti pin: 1, `TauCeti.ModuleTower.shift_surjective_of_isMittagLeffler` in `TauCeti/Algebra/Category/ModuleCat/Tower/MittagLeffler/Basic.lean`.
- Cross-roadmap citations resolved at this head: 6 (LocallyAnalyticDistributions §§0.0, 0.2; CstConjectureForDaggerVarieties §§4.1, 4.3 and VectorBundlesAndIsocrystalsPartII §§6.1, 6.4 citing the two units by title).
- Title and description: read in full, including the notes after the table of open declarations; no summary block. No sentence about this folder contradicted by the head, no change of this folder left unstated; one inexact sentence (C01).
- Changes outside the folder: against the merge base, only the 23 other roadmap folders that are the pull request's own (30 files in all).
- Automatic checks: the worker's all passed. Rerun here without the list of the pull request's other folders, the only reports are the changes in those sibling folders. Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. The file is unchanged since the merge base, so the one-tactic probe and the `#check` comparison were not rerun; the elaborated signatures of its 4 declarations show no lost binder.
- Layers: 7 at the merge base, 7 at the head; no layer or item removed, retitled or renumbered.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory as in the previous reviews; nothing shared. No id this README cites is dropped by an open pull request and this pull request drops none. #4629 conflicts with this head in this README and the description states the order (C01); #5417 merges cleanly.

Source independence: changed passages only; 0 passages compared, since the folder did not change since `59bc19d`; largest share FS, as in the previous review (43 of 159 locators); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5's classical Banach–Colmez category is that of Colmez–Nizioł, *On the cohomology of p-adic analytic spaces II: the C_st-conjecture*; the two new statements serve its `R¹lim` vanishing along exhaustions and its height functor `h(W)` (§3.3). Rests on the README's references and on CN pp. 18–19.

## Not verifiable

- The fifteen seeded sample labels all read "API" and identify no target; the folder has no changed passage, so none could be matched.

## Source issues

- none

## For the human reviewers

- none
