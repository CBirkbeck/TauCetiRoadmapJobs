# Review of WeakFactorizationSystems (pull request #7683 at 258dcda)
Folder: `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/`
**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `ced9f0a`: accepted, with no finding, no small correction and no format note. The module docstring now ends at the name of the roadmap AlgebraicWeakFactorizationSystems, which is the repair the previous review offered, and the description has been rewritten to say what the receiving `Suggested.lean` holds at this head; both small corrections of the previous review are closed. Layers 1–4, their ids and the four Lean statements are unchanged. One line is left for the human reviewers, recording that their decision on Layer 5 was applied.

## Previous findings

- C01 — repaired: the docstring of `Suggested.lean` (lines 11–12) now reads "Algebraic weak factorization systems are in the roadmap `TauCetiRoadmap/AlgebraicWeakFactorizationSystems`." The clause on the import is gone.
- C02 — repaired: the description now says "Its Suggested.lean states AlgebraicWFS, AlgebraicWFS.IsAccessible and isAccessibleWFS_iff_exists_algebraicWFS, with the definitions of WeakFactorizationSystems §3.1.1 and §3.2.1 restated in its own namespace"; the head does that.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Module docstring, last sentence (the changed line) | the receiving roadmap's folder and Lean file at this head | folder present with README and a 146-line `Suggested.lean`; it declares `AlgebraicWFS`, `AlgebraicWFS.IsAccessible`, `isAccessibleWFS_iff_exists_algebraicWFS`; 0 imports of this file | sentence true; says nothing of an import | none |
| Module docstring, "the roadmap's two headline theorems" (the sentence the changed line continues) | README "Headline theorems" against the sorried theorems | README: 2 bullets (§2.1 with §3.2; §4.2); Lean: 4 theorems, 2 per bullet (lines 29, 43; 87, 94) | agree | none |
| Description, "restated in its own namespace" | the five definitions in both files | `lFun`, `rFun`, `copoint`, `point`, `IsAccessibleWFS`: bodies identical; namespaces `…ModelCategoryTheory.WeakFactorizationSystems` and `…AlgebraicWeakFactorizationSystems` differ, so 0 shared fully qualified names | true; no name declared twice | none |
| Description, "depends on WeakFactorizationSystems Layers 3 and 4 only"; Downstream consumers sentence of this README | ids of this roadmap cited in the receiving README | cited: §3.1.1, §3.1.2, §3.2.1, §3.3.1, §3.3.2, §4.2.3, "Layers 3 and 4"; this README lists the same six sections | equal | none |

The diff changes no statement; the rows of the previous review for untouched statements stand as in that review, of `ced9f0a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Module docstring of `Suggested.lean` (the changed passage) | AlgebraicWeakFactorizationSystems (the roadmap, no section) | yes, on main and at this head | yes: §§2.1.2–2.1.4 and §7.4.1 state algebraic weak factorization systems | a pointer, not a need; no `*Needs:*` line changed |

- The change since `ced9f0a` in this folder: one docstring line of `Suggested.lean`; the README is byte-identical. Outside it, in the pull request's own folders: the receiving `Suggested.lean` only (146 lines added), which has a review of its own.
- What the decision names against the head: Layer 5 with §§5.1.1–5.3.2 and its three Lean declarations are absent from this folder; Layers 1–4 keep their numbers and text; the three declarations stand in `TauCetiRoadmap/AlgebraicWeakFactorizationSystems/Suggested.lean`. Nothing beyond the decision was removed here.
- Library: no declaration opened anew; no Lean statement changed. The four theorems and five definitions elaborate as before.
- Fingerprints: the 37 units of this folder are recorded `editorial` and read so; the README did not change since the previous review, which checked the kinds. 0 problems with the record on the merge with `main`.
- Automatic checks: all pass. Dependency check: `depcheck: 96 roadmaps, 413 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f240b5a782cc (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` elaborates with four `sorry` warnings, one per theorem, and nothing else.
- Changes outside the folder, the pull request's own folders and record aside: none.
- The seeded sample (1.1–4.2) lies in text the change does not touch; no source locator was added or changed.
- Filed text: none found.

Overlap check: read AlgebraicWeakFactorizationSystems (at this head) and the ModelCategoryTheory family index; algebraic weak factorization systems, Garner's small object argument and the comparison with accessible weak factorization systems are owned by AlgebraicWeakFactorizationSystems, by the human reviewers' decision, and this roadmap states none of them. The ids of Layer 5 that the roadmap on main cites are cited by that roadmap alone, which states them itself at this head.

Source independence: changed passages only; the change shortens one docstring sentence and adds no passage, so 0 passages compared; largest share GKR; no layer added, removed or reordered since `ced9f0a`.

Research link: Layer 4 is the lifting theorem of Garner–Kędziorek–Riehl (2020) for accessible weak factorization systems, the input to induced model structures (Hess–Kędziorek–Riehl–Shipley 2017); Layers 2–3 give Rosický's accessible weak factorization systems (2017). Rests on the README's sources and on GKR §2.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines are GKR Thm 2.6 (J. Topol. 13 (2020), 59–76, verified in Crossref, DOI 10.1112/topo.12123) and the small object argument (Lurie, Higher Topos Theory, as the README cites it); the pull request's author is a co-author of the refereed GKR.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- The decision on the transfer of Layer 5 was applied: its removal from this roadmap raises no remark, this folder removes nothing beyond what the decision names, and the three Lean declarations are stated in `TauCetiRoadmap/AlgebraicWeakFactorizationSystems/Suggested.lean` at this head.
