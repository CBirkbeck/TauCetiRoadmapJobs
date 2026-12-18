# Review of HyperbolicDynamicsAndThermodynamicFormalism (pull request #7019 at 2793730)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since the head the previous review read (`635f4b1`), and this round reads the pull request's title and description against the head. Every sentence of them that bears on this roadmap agrees with the head: the folder's one change against `main` is the sentence closing the route of §8.16, which says the section follows no source, as §§8.10, 8.14 and 8.15 say of theirs. There are no findings, no small corrections and no format notes, and nothing is left for the human reviewers.

## Previous findings

- The previous review, of `635f4b1`, had no finding, small correction or format note, so there is nothing to account for. The folder's files are byte-identical at this head (0 changed lines).

<details><summary>What was checked</summary>

All the automatic checks passed at this head, including the targeted build; their one note, on the `import Mathlib` header, is not a remark. `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else. The supply-direction check reported 0 problems. The title and the description were read sentence by sentence against the head and against the folder's change from the merge base (one line of the README, no heading, layer, item or Lean declaration removed, retitled or added). The changes the pull request makes outside this folder all lie in the other roadmap folders its description lists. No source locator was read: the folder did not change, the changed sentence cites no source, and no locator is flagged as unverified.

</details>

## Verified sound

The diff since `635f4b1` changes no statement. The rows cover §8.16, which the description's row for this roadmap cites, and the claims of the title and description.

| Target | Instances tried | Statement side | Computed on the instance | Result |
|---|---|---|---|---|
| §8.16 inclination lemma, first Check | f(u,v) = (2u, v/2), D = {(s, 1+as) : abs(s) ≤ 1} | f^n(D) contains the graph of g_n(u) = 2^(−n) + a4^(−n)u over abs(u) ≤ r | f^n(s, 1+as) = (2^n s, 2^(−n)(1+as)); with u = 2^n s, v = 2^(−n) + a4^(−n)u; g_n′ = a4^(−n) → 0 | holds |
| §8.16, case E^u_p = 0 | f(x) = x/2 on ℝ, p = 0, z = 1 | f^(kn)(z) → p | 2^(−n) → 0 | holds |
| §8.16 transitivity, second Check | field (sin x, −y(y+cos x)/(1+y²)) | derivatives diag(1,−1), diag(−1,1), diag(−1,−1/2) | cos 0 = 1, cos π = −1; ∂_y at y = 0 is −cos x: −1, +1; at (π,1): (1−2y)/(1+y²) = −1/2 | holds |
| Description row: "§8.16 says that it follows no source, as §§8.10, 8.14 and 8.15 say of theirs" | README lines 817, 883, 895, 910 | four such sentences, one new | §8.10 (808–825) line 817; §8.14 line 883; §8.15 line 895; §8.16 line 910, the only line the pull request changes here | holds |
| Changed sentence: §8.16 "follows no source" | README lines 904–917 | no source key in the section | 0 source keys; 2 Mathlib names, 3 Tau Ceti names, Layers 7.1, 7.6, 8.2, 8.8, 8.11 | true |
| Description: "Nothing here changes what a target states" (this folder) | diff from merge base `cb36662` | statements unchanged | 1 insertion, 1 deletion, one sentence appended to the route paragraph; 0 Lean lines | holds |
| Title: "fifteen roadmaps"; description: "15 changed READMEs", "two `Suggested.lean` edits are inside docstrings" | diff stat against `main` | 15 folders, 2 Lean files | 17 files: 15 READMEs, 2 `Suggested.lean`; both Lean hunks lie inside `/-- … -/` docstrings | holds |
| Description: SolvingPolynomialEquationsByRadicals left out | diff stat against `main` | folder not changed | absent from the 17 files | holds |

The rows of the previous review for untouched statements stand as in the previous review, of `635f4b1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.16 (the section the description names; no section changed since `635f4b1`) | no other roadmap; Mathlib `Equivalence.eqvGen_eq`; Tau Ceti `TauCeti.exists_graph_mem_image_iterate_lipschitzOnWith_tendstoUniformlyOn`, `TauCeti.exists_contDiffAt_graph_of_isInvertible` | yes: `Mathlib/Logic/Relation.lean`, `TauCeti/Dynamics/LambdaLemma/Nonlinear.lean`, `TauCeti/Analysis/Calculus/InverseFunctionTheorem.lean` | yes | `EqvGen r = r` for an equivalence r |

- Source locators checked against the text: 0 (nothing changed; no seeded target lies in a changed passage; no locator flagged unverified).
- Library declarations opened at the pin: 3 (file and declaration located).
- Record: merge base and head compared; 0 headings, layers or items removed or retitled, 0 Lean declarations changed; nothing changed outside the pull request's own folders.
- Automatic checks: all passed. Elaboration: 16 `sorry` warnings, nothing else. Dependency check: `depcheck: 42 roadmaps, 140 edges, 0 problem(s)`.
- Signatures: `Suggested.lean` is unchanged since the merge base; elaborated types not compared again.
- Overlap check: read ClassicalErgodicTheory, PeriodicPointsOfHyperbolicToralAutomorphisms, PoincareBendixson; nothing shared (as established by the previous review; the folder and the overlap facts are unchanged: no dropped id, and the one other open pull request on this folder is computed to merge cleanly).
- Downstream use: not re-run; an incremental re-review, and no statement changes.

Source independence: changed passages only; 0 passages changed since `635f4b1`, the one sentence changed against `main` cites no source, nothing shared; largest share BowenRuelle1975; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layers 10–11 are the Bowen–Ruelle theory of equilibrium states and SRB measures on basic sets of Axiom A flows (Bowen–Ruelle 1975); Layer 5 is the uniqueness criterion of Climenhaga–Thompson (2016); the README's downstream consumers name Tsujii–Zhang (2023). Rests on the README and on BowenRuelle1975 as read.

Scope: mainstream mathematics — headline targets are stated in Bowen–Ruelle, Invent. Math. 29 (1975), Springer (venue read on the first page of the cached text), and, as the README gives them and unverified here, Bowen, LNM 470 (Springer), and Climenhaga–Thompson, Adv. Math. 303 (2016).

## Not verifiable

- KatokHasselblatt1995, Bowen1975, FH2019, Walters1982, Newhouse1989, BowenWalters1972 and HirschPalisPughShub1970 are recorded as uncertified and were not read; the change alters no locator into them.
- The description's statements about the other fourteen roadmaps were not checked beyond the list of files changed; each folder has a review of its own.
- The content of the other open pull request on this folder was not read; only the computed fact that the two merge cleanly was used.

## Source issues

- none

## For the human reviewers

- none
