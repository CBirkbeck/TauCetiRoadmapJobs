# Review of WeakFactorizationSystems (pull request #7683 at ced9f0a)
Folder: `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/`
**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed since `39f634f`: accepted, with no finding. The human reviewers' decision settles the removal of Layer 5, and the Mathlib contract entry that only that layer used is now gone, so both remarks of the previous review are closed; Layers 1–4, their ids and the four remaining Lean statements are unchanged. There are two small corrections, neither blocking, both caused by a change in the receiving roadmap: its `Suggested.lean` is an empty file at this head, so a clause of this roadmap's module docstring and a sentence of the description are no longer true. One fact is left for the human reviewers.

## C01 — The module docstring says the `Suggested.lean` of AlgebraicWeakFactorizationSystems imports this file; at this head that file is empty

The docstring of `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/Suggested.lean` (lines 11–12) ends "Algebraic weak factorization systems are in the roadmap `TauCetiRoadmap/AlgebraicWeakFactorizationSystems`, whose `Suggested.lean` imports this file." A reader who follows the pointer to find `AlgebraicWFS` or the comparison theorem finds nothing: at this head `TauCetiRoadmap/AlgebraicWeakFactorizationSystems/Suggested.lean` is a file of zero bytes (it had 98 lines, with the three declarations and the import, at the head the previous review read; the commit "AWFS: keep §2.1.1 and §7.2.2 on their published statements" removes all of them). The clause was true when it was written and the later change made it false.

The smallest change: end the sentence after the roadmap's name ("… are in the roadmap `TauCetiRoadmap/AlgebraicWeakFactorizationSystems`."), which stays true whatever that file holds.

## C02 — The description says the receiving `Suggested.lean` takes the three declarations and imports the supplier's file; the head has neither

The description's sentence "Its Suggested.lean takes AlgebraicWFS, AlgebraicWFS.IsAccessible and isAccessibleWFS_iff_exists_algebraicWFS and imports the supplier's file" describes an earlier head. At `ced9f0a` the three declarations that leave this roadmap are declared in no file of the repository (the receiving file is empty, as in C01), while the README of AlgebraicWeakFactorizationSystems still names `AlgebraicWFS L R` and `AlgebraicWFS.IsAccessible` as being "in `Suggested.lean`" (its §2.1.2 and §2.1.4). Either the description says what the head does ("its `Suggested.lean` states nothing at this head"), or the declarations return to that file and the sentence is kept without the clause on the import; which of the two is a matter for that roadmap's own review.

## Previous findings

- R01 — repaired: settled by a decision of the human reviewers. The head has Layers 1–4 under their numbers, no Layer 5, and the nine items stand in AlgebraicWeakFactorizationSystems at §§2.1.2, 2.1.3, 3.1.2, 3.2.2, 2.1.4, 6.2.3, 7.4.1, 7.2.3, 7.4.2.
- C01 — repaired: "From Mathlib" no longer has the `CategoryTheory/Monad/` entry; no section of Layers 1–4 names a monad, a comonad or their algebras.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| "From Mathlib", removed `CategoryTheory/Monad/` entry | uses of `Monad`, `Comonad`, `Monad.Algebra`, `Comonad.Coalgebra` in Layers 1–4 and in the Lean file | README: 0 occurrences in the layers (one in the title of AccessibleLimits §§5.1.2–5.1.3 in the contracts); Lean file: 0 | nothing used the entry | none |
| §3.3.1, cloven maps (the section the removed entry could have served) | identity factorization `f = 𝟙 ≫ f`; `f = f ≫ 𝟙` | first: `Z f` is the domain, `s` with `f ≫ s = 𝟙`, `s ≫ f = 𝟙`, so `Clov(L)` = isomorphisms with chosen inverse; second: `s = 𝟙`, every map cloven | algebras for a pointed endofunctor only (AccessibleLimits §5.1.2), no monad law used | none |
| Downstream consumers, AlgebraicWeakFactorizationSystems sentence | ids that roadmap cites of this one at this head | cited set: §3.1.1, §3.1.2, §3.2.1, §3.3.1, §3.3.2, §4.2.3 and "Layers 3 and 4"; README lists the same six | equal | none |
| Module docstring, last clause | the receiving Lean file at this head | 0 bytes, 0 imports, 0 declarations; 98 lines and 3 declarations at `39f634f` | clause false at this head | C01 |

The rows of the previous review for untouched statements stand as in that review, of `39f634f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From Mathlib (the changed list) | Part AccessibleLimits (the `CategoryTheory/Presentable/` entry, unchanged) | yes | yes | accessibility of `Arrow C`; the removed entry cited no roadmap |

- What the decision names against the head: Layer 5 with §§5.1.1–5.3.2, its Checks, Dependencies, Summary line, headline, sentence in "How to read the build", references, Mathlib contract entry and three Lean declarations are absent from this folder; Layers 1–4 keep their numbers and text; the family index and the consumer lists follow. Nothing beyond it was removed from this folder.
- The nine receiving labels and the heading `### 7.4` were opened in the README of AlgebraicWeakFactorizationSystems at this head; all present.
- Library: no declaration opened anew; the removed entry named four Mathlib declarations that no remaining statement uses.
- Fingerprints: 37 units of Layers 1–4 and the two reference entries are recorded `editorial` and read so; the deleted contract line states nothing a unit rests on, so the kind is right. The record reads without problems on the merge with `main`.
- Automatic checks: all pass. Dependency check: `depcheck: 88 roadmaps, 366 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9283149f72fa (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` elaborates with four `sorry` warnings, one per theorem, and nothing else.
- Changes outside the folder, the pull request's own folders and record aside: none.
- The seeded sample (1.1–4.2) lies in text the change does not touch; no source locator was added or changed.
- Filed text: none found.

Overlap check: read AlgebraicWeakFactorizationSystems (at this head) and the ModelCategoryTheory family index; algebraic weak factorization systems, Garner's small object argument and the comparison with accessible weak factorization systems are owned by AlgebraicWeakFactorizationSystems, by the human reviewers' decision, and this roadmap states none of them.

Source independence: changed passages only; the change deletes one line and adds no passage, so 0 passages compared; largest share GKR; no layer added, removed or reordered since `39f634f`.

Research link: Layer 4 is the lifting theorem of Garner–Kędziorek–Riehl (2020) for accessible weak factorization systems, the input to induced model structures (Hess–Kędziorek–Riehl–Shipley 2017); Layers 2–3 give Rosický's accessible weak factorization systems (2017). Rests on the README's sources and on GKR §2.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines are GKR Thm 2.6 (J. Topol. 13 (2020), 59–76, verified in Crossref, DOI 10.1112/topo.12123) and the small object argument (Lurie, Higher Topos Theory, as the README cites it); the pull request's author is a co-author of the refereed GKR.

## Filed text

Filed text: none found.

## Not verifiable

- Why the receiving `Suggested.lean` was emptied (deliberately, or by accident in a commit that otherwise edits that roadmap's README) cannot be read from the files.

## Source issues

- none

## For the human reviewers

- The decision on the transfer of Layer 5 was applied: its removal from this roadmap raises no remark, and this folder removes nothing beyond what the decision names.
- The decision has the three Lean declarations stated in AlgebraicWeakFactorizationSystems. At this head `TauCetiRoadmap/AlgebraicWeakFactorizationSystems/Suggested.lean` is empty, so `AlgebraicWFS`, `AlgebraicWFS.IsAccessible` and `isAccessibleWFS_iff_exists_algebraicWFS` are declared nowhere (C01, C02).
