# Review of FreeGroupsAndLimitGroups (pull request #2221 at 3afa773)

**Verdict:** accepted

**Summary.** An incremental re-review of the 74 lines changed since `6e4cfa5`, with the pull request's title and description read against this head. Accepted: the branch now contains main with #2205 merged, keeps every name of main's *In Tau Ceti* lines in §§2.10, 2.11 and 8.6 and adds its own, and every declaration the changed passages name exists at the pins with the hypotheses the text gives. There is one small correction (the description still presents the pull request as stacked on an open #2205) and one format note, neither blocking, and one question for the author carried over. The status of §10.9, the description's six questions and two points of licence remain for the human reviewers.

## C01 — The description still describes a pull request stacked on an open #2205, which is now on main

The description says the pull request "is stacked on #2205 as of #2205's commit `d31b59b`, which is merged into this branch, so the diff against main contains that revision and, on top of it, the corrections below", then sets out a three-way merge with #2205's head, "#2205 should merge first", and what happens "if this pull request merges first". A reader who takes this at its word expects the diff against main to carry #2205's revision and expects a merge still to be done. At this head #2205 is on main (its commit `b32aa5d` is an ancestor of the branch), the merge it describes has been made, and the folder differs from main by this pull request's own changes only: 73 hunks in the README and, in `Suggested.lean`, four theorems removed (`coordGroup_iso_iff_wordMap_iso`, `merzljakov` and the two orientation forms of the lift theorem), main's twelve file-local definitions removed and six theorems added.

Three further sentences follow from the same state. "From #2205 come, among others, the headline-only `Suggested.lean` …, §7.7 uniform in the rank, the Grushko headline and two changes of supplier" lists things main already has (main's README names ClassifyingSpaces nowhere and cites GraphConnectivityAndFlows Target 2.1), so they are no part of this change. Item 14's "five headlines of the file are library theorems … They leave the file" holds for two of the five against main's file, which never stated Howson's theorem, the Schreier formula or the centralizer-extension theorem. The summary block's "including Grushko existence and uniqueness, satisfiability uniformly in rank" names three statements that are on main in the same form.

Would the paragraph read: "This pull request revises `TauCetiRoadmap/FreeGroupsAndLimitGroups/` on top of main, which contains #2205. Where both changed a passage, this branch keeps main's text and re-applies its own corrections: in §§2.10, 2.11 and 8.6 main's *In Tau Ceti* lines with the names this branch adds, in §5.8 both declarations of ConjugateBasis.lean, in §11.5 the headline `hasCompleteLift_of_isRegular` with main's sentence on arbitrary rank", with the list "From #2205 come …" dropped, and item 14 saying that against main two theorems and twelve file-local definitions leave the file and six theorems are added?

## N01 — About thirty-eight names in code font are declared nowhere

Unchanged since the previous review: names such as `SerreGraph.graphPresentation_rank`, `LimitGroup.NTQ.finite_tower_cover` and `FreeGroup.GenEq.exists_bounded_solution` are neither among the twelve declarations of `Suggested.lean` nor in the pinned libraries, so a reader who searches for them finds nothing. The sentences this head takes from main in §§4.1, 4.3 and 6.1 ("Define `GraphOfGroups.Hom` …", "Define `GraphOfGroups.π₁` …", "Define `SurfaceGroup.peripheral` …") add to them. A sentence in the Conventions saying that such names are proposed names, or writing them in prose, would settle it.

## Questions for the author

- Carried over: is Makanin's bound (§7.6), which the overview states with its hypotheses, meant as a headline, and is it statable on the pin's `TauCeti.FreeGroup.GenEq`? I did not find which declaration of the pin is the size `‖Ω‖`, so I did not write the statement.

## Previous findings

- C01 — repaired: the description names "§§2.10, 2.11, 4.11, 5.8, 5.12, 8.6 and 11.5" and the two exceptions, and the head's lines carry main's names with this branch's. The paragraph is now overtaken by #2205 reaching main: C01 above.
- N01 — not repaired: the names in code font stand as before; written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.11 (2) record line and contract bullet: `Subgroup.rank_sub_one_eq_index_mul_rank_sub_one` (added) | `G` trivial, `H = ⊤`; `G = ℤ`, `H = nℤ`; index-2 kernel in `F(a,b)` | `0 − 1 = 1·(0 − 1)`; `1 − 1 = n·0`; `3 − 1 = 2·(2 − 1)`. Pin binders `[IsFreeGroup G] [Group.FG G] [H.FiniteIndex]`, integers | true; "for free groups" is right | none |
| §2.11 (1) record line: `finiteIndex_iff_finite_and_isComplete_subgroupGraph`, `index_eq_natCard_subgroupGraph` | `H = ⊤`; `H = nℤ ≤ ℤ`; `H = 1 ≤ ℤ` | one vertex, index 1; `n`-cycle, index `n`; `Γ(1)` a point, not complete, infinite index. Pin: iff with no finiteness of `α` | true; labelled "(statement (1))" correctly | none |
| §2.10 record line: `Subgroup.nonempty_iso_core_prod_subgroupGraph`, `exists_prod_subgroupGraph_subgroup_eq`, `range_lift_treeLoopWord_core_prod` | `H = ⟨a²⟩`, `K = ⟨a³⟩` in `F(a)` | product of 2-cycle and 3-cycle is a 6-cycle, `Γ(⟨a⁶⟩)`; other pairs give conjugates, here the same group | the three pin statements are the three clauses of §2.10 | none |
| §4.11 (3) on `TauCeti.GrushkoDecomposition` (README text, docstrings, contract bullet) | `G = 1`; `G = ℤ`; `ℤ/2 ∗ ℤ/3`; `S₃` | `p = q = 0` forced; `p = 0, q = 1` (ℤ factor excluded by `isEmpty_mulEquiv_int`); `p = 2, q = 0`; `p = 1`, factor `⊤`, conjugation fixes it | structure fields match the prose: nontrivial, indecomposable, not `ℤ`, bijective lift | none |
| Check of §4.11 on the trivial group (reworded) | `G = ℤ/2` without the nontriviality field | factors `(⊤)` and `(⊤, ⊥)` both give a bijective lift, `p = 1` and `p = 2`; pin `isFreelyIndecomposable_of_subsingleton` | true: nontriviality is what makes `p` unique | none |
| §8.6 record line and module docstring: `isFullyResiduallyFree_centralizerExt` | `G = ℤ`, `u ≠ 1`, `n = 1`; `G = F₂`, `u = 1`, `n = 1` | `ℤ²`, fully residually free; `F₂ × ℤ`, not commutative transitive (pin `not_isFullyResiduallyFree_centralizerExt_of_mem_center`) | pin hypotheses `IsFullyResiduallyFree G`, `u ≠ 1`: as the docstring says | none |
| §5.8 pointer: `FreeGroup.injective_lift_conj_zpow_iff_of_ne`, `TauCeti.injective_freeGroup_lift_conj_zpow_iff` | exponents `k = (0, 1)`; `k = (1, 1)` | `a, b a b⁻¹` free; equal exponents give one element twice, not injective | both in ConjugateBasis.lean, namespaces as written | none |
| Contract bullets moved to *From Mathlib*: Center.lean names; `HasUniqueRoots (FreeGroup α)` | `α` one letter; `b = 1` in `commute_trans` | centre of `ℤ` is `ℤ`: `[Nontrivial α]` needed and present; `b = 1` commutes with all: `hb : b ≠ 1` present | names, file and hypotheses exact; instance in CyclicallyReduced.lean | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `6e4cfa5`.

- Library declarations opened at the pins: 24 (Tau Ceti: Stallings/Intersection.lean 3, Stallings/Coset/FiniteIndex.lean 2, FreeGroup/Schreier.lean 3, Schreier.lean 1, FreeGroup/ConjugateBasis.lean 2, CentralizerExtension/Discrimination.lean 4, CentralizerExtension/Iterated.lean 2, GroupAlgGeom/FreeDiscrimination.lean 1, LimitGroup/ResiduallyFree.lean 1, Coprod/FreelyIndecomposable/Basic.lean 2, GroupAlgGeom/Linear.lean 1, FreeGroup/Howson.lean 1; Mathlib: FreeGroup/Center.lean 4, FreeGroup/CyclicallyReduced.lean 1). All exist under the names written.
- Source locators: the diff changes none; the seeded sample does not fall in the changed passages (the contract bullet on §§1.4–1.8 cites Mathlib only, checked above).
- Record against main at the merge base `cc01c42`: headings identical (11 layers, no section removed, renamed or added); every name on main's three *In Tau Ceti* lines is on the head's lines; the head has six such lines.
- Cross-roadmap citations: no changed section cites another roadmap in its *Needs* line, so there is no citation table; no cross-roadmap citation of the README is unresolved.
- Elaboration: `sorry` the only warning, twelve times (lines 58, 68, 75, 90, 110, 122, 134, 148, 156, 169, 183, 194); twelve theorems, no definition, no `set_option`. The diff changes two docstrings, the module docstring and a line break, no statement.
- Automatic checks: all passed. Dependency check: `depcheck: 31 roadmaps, 147 edges, 0 problem(s)`. No file changed outside the folder against the merge base.
- Overlap check: read SurfaceTopology, RandomGraphs, GraphsOfSpaces, AutomorphismsOfFreeGroups, SequentCalculusAndCutElimination as in the previous review; nothing shared. No cited id is dropped by an open pull request, and this pull request drops none that others cite; the eight tree-wide revisions are reported to merge cleanly with this head.

Source independence: changed passages only; 9 passages compared with 0 sources (the changed sentences are library citations and descriptions of pinned declarations, with no source locator), none shared; largest share IFT, 58 of 266 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Makanin's decidability of equations and of the positive theory of free groups (1982, 1984), Merzljakov's theorem, limit groups and Makanin–Razborov diagrams (Kharlampovich–Myasnikov 1998, Sela 2001), abelian JSJ decompositions (Guirardel–Levitt 2017) and the implicit function theorem of Kharlampovich–Myasnikov (2005), a prerequisite of their work on Tarski's problems; README overview and IFT §1.

## Not verifiable

- The description's statement that, against the eight tree-wide revisions, only the §2.1 API list conflicts: their heads were not among the materials of this review.
- The description's statements about open Tau Ceti pull requests and the Lean counterexamples compiled there, and that the lift predicates agree by `Iff.rfl`: not re-elaborated.
- Source locators as in the previous review (ALG, VAR-I, VAR-II, SUBGROUPS, MRS-REGULAR unread; TREES, CHISWELL, KM06, INFINITE-WORDS by locator only); the change touches none.

## Source issues

- none

## For the human reviewers

- **Scope.** README §10.9 says that no listed source proves its statements: JSJ Theorem 3.23 (p. 125) and KM06 Theorem 32 state decidability over a limit group without proof and attribute it to an unpublished 2002 preprint.
- **Open questions.** The description ends with six questions for the maintainers (§§6.5, 7.1, 7.2, 7.10, 10.9, 11.4) and lists five corrections to §§7.4, 7.5, 7.10 and 10.1a that it does not make.
- **Licence.** The references [ALG], [VAR-I], [VAR-II], [SUBGROUPS] and [MRS-REGULAR] link to copies on one author's institutional page whose status the sources service could not classify.
- **Licence.** The reference [DIESTEL] links to a copy of the book on another person's university page, not the author's or the publisher's.
