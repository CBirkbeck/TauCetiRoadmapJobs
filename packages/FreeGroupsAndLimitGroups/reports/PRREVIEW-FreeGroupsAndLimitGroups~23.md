# Review of FreeGroupsAndLimitGroups (pull request #2221 at 6e4cfa5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `af19785`, with the pull request's title and description read against this head. Accepted: the two sentences that presented the exact Schreier formula as only asked for now say that the pin proves §2.11 (2), with the right declaration and file, and the description now states the two supplier changes. There is one small correction (the description's list of conflicts with #2205 is short of #2205's present head) and one format note, neither blocking, and one question for the author carried over. The status of §10.9, the description's six questions and two points of licence remain for the human reviewers.

## C01 — The description's list of conflicts with #2205 no longer matches #2205's head

The description says that a three-way merge of #2205's README with this one on `d31b59b` "conflicts in the opening overview …, in §§5.12 and 11.5, in the free-group bullet of `## Scope and ownership` and in the lists of `## Exact supplier contracts`". Whoever does that merge after #2205 lands will meet more than this. #2205's head is now `4c55b09`, and the same merge of its README with this head on `d31b59b` has sixteen conflict hunks: besides the places named, the *In Tau Ceti* lines of §§2.10, 2.11 and 8.6 (#2205 now names more declarations there, for example `Subgroup.finiteIndex_iff_finite_and_isComplete_subgroupGraph` in §2.11, and puts the line of §8.6 before the standing assumptions), the statement and the Check on the trivial group in §4.11, and the library pointer of §5.8 (#2205 names `FreeGroup.injective_lift_conj_zpow_iff_of_ne`, this head `TauCeti.injective_freeGroup_lift_conj_zpow_iff`).

The rule the description gives ("keeps its own side in every conflict") would then drop #2205's fuller *In Tau Ceti* lines, which are part of the record, and keep one of two names in §5.8 without saying which the pin has. Would the sentence read: "… conflicts in the opening overview, in §§2.10, 2.11, 4.11, 5.8, 5.12, 8.6 and 11.5, in `## Scope and ownership` and in `## Exact supplier contracts`; in §§2.10, 2.11 and 8.6 this branch takes #2205's longer *In Tau Ceti* lines", with the §5.8 name settled at the pin?

## N01 — About thirty-eight names in code font are declared nowhere

Unchanged since the previous review: names such as `SerreGraph.graphPresentation_rank`, `LimitGroup.NTQ.finite_tower_cover` and `FreeGroup.GenEq.exists_bounded_solution` are neither among the twelve declarations of `Suggested.lean` nor in the pinned libraries, so a reader who searches for them finds nothing. A sentence in the Conventions saying that such names are proposed names, or writing them in prose, would settle it.

## Questions for the author

- Carried over: is Makanin's bound (§7.6), which the overview states with its hypotheses, meant as a headline, and is it statable on the pin's `TauCeti.FreeGroup.GenEq`? I did not find which declaration of the pin is the size `‖Ω‖`, so I did not write the statement.

## Previous findings

- C01 — repaired: the description now says "§2.2a also consumes GraphConnectivityAndFlows Target 2.1 (multigraph forests) … §10.1a, the scope and the supplier contracts cite the pinned `TauCeti.PresentationComplex` … in place of ClassifyingSpaces Stage 2 item 7".
- C02 — repaired: "The equality for finite-index free subgroups is §2.11 (2), which the pin proves" (scope) and "The exact integer equality for free groups is §2.11 (2), which the pin proves (`Subgroup.rank_sub_one_eq_index_mul_natCard_sub_one`, …)" (contracts).
- N01 — not repaired: the names in code font stand as before; written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.11 (2), cited by both changed sentences; pin `Subgroup.rank_sub_one_eq_index_mul_natCard_sub_one` | `α = ∅`; `α` one letter, `H = nℤ`; index-2 kernel in `F(a,b)` | `0 − 1 = 1·(0 − 1)`; `1 − 1 = n·0`; `3 − 1 = 2·(2 − 1)`. Pin binders `[Finite α] [H.FiniteIndex]`, integers: as §2.11 (2) | true, same hypotheses | none |
| Scope bullet (changed): "§2.11 (2), which the pin proves" | natural-number form at the pin, index-2 kernel | `rank_add_index_eq_index_mul_natCard_add_one`: `3 + 2 = 2·2 + 1`; both names on §2.11's *In Tau Ceti* line | true | none |
| Contract bullet (changed): `Subgroup.rank_le_one_add_index_mul_rank_sub_one` | `G` trivial; `G = ℤ`, `H = nℤ`; `F(a,b)`, index 2 | ℕ subtraction: `0 ≤ 1 + 1·0`; `1 ≤ 1 + n·0`; `3 ≤ 1 + 2·1`, equality. Pin binders `[Group.FG G] [H.FiniteIndex]` | true; file names exact | none |

The rows of the previous review for the untouched statements stand as in that review, of `af19785`.

- Library declarations opened at the pin: 4 (`Subgroup.rank_sub_one_eq_index_mul_natCard_sub_one` and `Subgroup.rank_add_index_eq_index_mul_natCard_add_one` in TauCeti/GroupTheory/FreeGroup/Schreier.lean; `Subgroup.rank_le_one_add_index_mul_rank_sub_one` in TauCeti/GroupTheory/Schreier.lean; `FreeGroup.instResiduallyFinite` in TauCeti/GroupTheory/FreeGroup/ResiduallyP.lean). The changed sentences cite no source locator; the seeded sample does not fall in them.
- Description against the head, confirmed: `d31b59b` is an ancestor; pins Mathlib `9a422c5`, Tau Ceti `f98bd9c` in the manifest and the contract headings; twelve theorems, no definition, no `set_option`; seven paragraphs before `## How to read the build`; scope and contracts after Layer 11; ClassifyingSpaces named nowhere in the README; the five library theorems of item 14 and `GrushkoDecomposition`, `LyndonLength`, `Lift.HasCompleteLift` exist at the pin; `MRDiagram.modular` is data (TauCeti/GroupTheory/LimitGroup/MRDiagram/Basic.lean); eight tree-wide pull requests besides #2205, the eight named; 11 layers, none removed, retitled or added.
- #2205 at `4c55b09`: contains `29845f9` and `d31b59b`; its `Suggested.lean` has ten theorems and twelve file-local definitions, as the description says. Three-way merge of the READMEs on `d31b59b`: 16 hunks (C01).
- Elaboration: `sorry` the only warning, twelve times (lines 57, 65, 72, 86, 106, 118, 130, 144, 152, 165, 179, 190).
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 161 edges, 0 problem(s)`. No file changed outside the folder.
- Overlap check: read SurfaceTopology, RandomGraphs, GraphsOfSpaces, AutomorphismsOfFreeGroups, SequentCalculusAndCutElimination as in the previous review; nothing shared. No cited id is dropped by an open pull request, and this pull request drops none that others cite.

Source independence: changed passages only; 2 passages compared with 0 sources (both changed sentences are library citations with no source locator), none shared; largest share IFT, 58 of 266 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Makanin's decidability of equations and of the positive theory of free groups (1982, 1984), Merzljakov's theorem, limit groups and Makanin–Razborov diagrams (Kharlampovich–Myasnikov 1998, Sela 2001), abelian JSJ decompositions (Guirardel–Levitt 2017) and the implicit function theorem of Kharlampovich–Myasnikov (2005), a prerequisite of their work on Tarski's problems; README overview and IFT §1.

## Not verifiable

- The description's statement that, against the eight tree-wide revisions, only the §2.1 API list conflicts: their heads were not among the materials of this review.
- The description's statements about open Tau Ceti pull requests and the Lean counterexamples compiled there, and that the five library theorems close the former headlines and the lift predicates agree by `Iff.rfl`: not re-elaborated; names and files confirmed by search.
- Source locators as in the previous review (ALG, VAR-I, VAR-II, SUBGROUPS, MRS-REGULAR unread; TREES, CHISWELL, KM06, INFINITE-WORDS by locator only); the change touches none.

## Source issues

- none

## For the human reviewers

- **Scope.** README §10.9 says that no listed source proves its statements: JSJ Theorem 3.23 (p. 125) and KM06 Theorem 32 state decidability over a limit group without proof and attribute it to an unpublished 2002 preprint.
- **Open questions.** The description ends with six questions for the maintainers (§§6.5, 7.1, 7.2, 7.10, 10.9, 11.4) and lists five corrections to §§7.4, 7.5, 7.10 and 10.1a that it does not make.
- **Licence.** The references [ALG], [VAR-I], [VAR-II], [SUBGROUPS] and [MRS-REGULAR] link to copies on one author's institutional page whose status the sources service could not classify.
- **Licence.** The reference [DIESTEL] links to a copy of the book on another person's university page, not the author's or the publisher's.
