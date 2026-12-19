# Review of MinimalRealizationsOfLinearSystems (pull request #7019 at 2d49d2d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `9d49247`, and this round reads the pull request's title and description, which changed since, against the head. Accepted with no finding: the description's row for this roadmap matches the folder's 4-line change (recomputed), its sentences on PCurvature's `Suggested.lean` and supplier contracts agree with the head, and the fifteen rows agree with the fifteen folders changed. No small correction; one format note on untouched text is carried over, which does not block, and nothing is left for a human to decide.

## N01 — Untouched text: `Suggested.lean`, module docstring: nothing says where the proofs of the two proved theorems are to go

Carried over from the previous reviews, outside the change. `existsUnique_similarity` and `eq_of_forall_lt_add` carry full proofs in a file of `sorry` targets; the docstring and the README (2.3, 3.1, Scope and ownership) call them "not targets" but do not say whether the proofs are meant to move into the library. One sentence would tell an implementer what to do with them. The description records this as a maintainer's call, which is a fair place for it.

## Previous findings

The previous review (of `9d49247`) had no finding and no small correction; its one remark:

- N01 — not repaired: untouched text ("The second theorem is a consequence of Tau Ceti and not a target", 2.3); written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| First Check of 2.2, which the description's row cites ("`O A R = 0 ≠ H⁺`, so no `A` exists") | `A = [[0,1],[0,0]]`, `B = (0,1)ᵀ`, `C = (1,0)`; `N = 1` | `CB = 0`, `AB = (1,0)ᵀ`, `CAB = 1`, `A² = 0`: sequence `0,1,0,…`; `H = [0]`, rank `0`; `H⁺ = [1]`; `O` is `1×0`, `R` is `0×1`: `O A R = [0] ≠ [1]` | true; the README's Check and the description's row say the same | none |

The rows for the untouched statements stand as in the previous review, of `9d49247`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 (the Check the pull request changes) | no other roadmap | — | — | its *Needs* line cites 1.1, 2.1, Tau Ceti and Mathlib only |

- **Folder since `9d49247`:** no line changed (the diff between the two heads touches only PCurvature's README and `Suggested.lean`); against the merge base `cb36662` the folder changes by 4 lines, all in the first Check of 2.2 of the README. No heading, layer or Lean declaration added, removed or restated.
- **Pull request text against the head:** the title's "fifteen roadmaps" and the table's fifteen rows agree with the fifteen roadmap folders (18 files: 15 READMEs and 3 `Suggested.lean`) the head changes against the merge base; nothing outside those folders changes. The row for this roadmap describes its diff exactly. The sentences that changed since the last review hold at the head: PCurvature's `Suggested.lean` removes eleven declarations (the seven theorems, `jacobsonLie`, `RestrictedLieAlgebra`, `pPow` and the restricted instance on derivations, as the row lists) and two layer comments and adds exactly `horizontalSections`, `cartier_descent` and `pCurvature_eq_zero_iff_span`; its README names the pins `9a422c5b` and `f98bd9c3`, which are those of `lake-manifest.json`; 2.0 and the contract cite *finrank_relativeFrobenius_of_smooth*, the label SchemeAndStackFoundations §0.29 carries, and the old name occurs nowhere in it; Downstream consumers names K3Surfaces §0.2 and DiophantineApproximationAndTranscendence §5.8. "Nothing here changes what a target states" holds for this folder. The README calls the two proved theorems "not a target" (2.3, 3.1, Scope and ownership), as the last "Left out" bullet says.
- **Record:** 3 layers and 10 sections at the merge base and at the head, ids and subjects unchanged.
- **Elaboration:** `Suggested.lean` gives 8 `sorry` warnings, one per target (lines 63, 75, 89, 101, 116, 246, 256, 269), and nothing else. The file is unchanged, so the earlier comparison of the 14 elaborated types with the README stands, and the one-tactic probe was not rerun.
- **Dependency check:** `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. **Section check:** `sections: 0 finding(s) against cb366628780b`.
- **Automatic checks:** all passed at this head.
- **Overlaps:** no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.

Overlap check: read LinearSystemsAndControl (main), LinearQuadraticControl (main), ParametricApproximationAndModelReduction (main) in the earlier rounds; the folder is unchanged and adds no object; nothing shared has two owners.

Source independence: changed passages only. No passage of the folder changed since `9d49247`; 0 passages compared this round. Largest share Sontag1998, 22 of 24 locators (unchanged). Contents not compared: no layer is added, removed or reordered.

Research link: the headline targets are Kalman's algebraic realization theory: Ho and Kalman's Hankel-matrix construction (1966), Tether and Kalman's partial realization (around 1970) and Kronecker's finite-Hankel-rank theorem, as recorded by De Schutter (2000) and Sontag (1998, §6.9). This rests on the README's references.

Scope: mainstream mathematics — Sontag, *Mathematical Control Theory*, 2nd ed., Springer, Texts in Applied Mathematics 6 (1998), §§6.5–6.7 (venue read from the author's copy in an earlier round); De Schutter, J. Comput. Appl. Math. 121 (2000) 331–354 (an earlier round, the DOI resolved to the publisher's page).

## Not verifiable

- The seeded sample's locators (Sontag1998 §§6.5–6.7, DeSchutter2000 §3.3) were not re-read this round: the folder is unchanged since the last review, none lies in a changed passage, and an earlier round verified them.
- The description's sentence on the checks run on the branch (`check_sections.py`, `gen_goals.py`, `check_roadmap_topics.py`, `roadmap_ids.py`) was not rerun as such; the dependency check, the section check and the elaboration above were. The description's rows for the other fourteen folders were read against the diffstat only, apart from the PCurvature sentences listed above; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
