# Review of HyperbolicDynamicsAndThermodynamicFormalism (pull request #7019 at 2d49d2d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since the head the previous review read (`9d49247`); the two commits since then change only the PCurvature folder. This round reads the pull request's title and description, as they stand now, against the head. Every sentence that bears on this roadmap agrees with the head: the folder's one change against `main` is the sentence closing the route of §8.16, which says the section follows no source, as §§8.10, 8.14 and 8.15 say of theirs. There are no findings, no small corrections and no format notes, and nothing is left for the human reviewers.

## Previous findings

- The previous review, of `9d49247`, had no finding, small correction or format note, so there is nothing to account for. The folder's files are byte-identical at this head (0 changed lines).

<details><summary>What was checked</summary>

All the automatic checks passed at this head, including the targeted build; their one note, on the `import Mathlib` header, is not a remark. `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else. The supply-direction check reported 0 problems and the section check 0 findings. The title and the description were read sentence by sentence against the head and against the folder's change from the merge base (one line of the README; no heading, layer, item or Lean declaration removed, retitled or added). The description's general statements were compared with the pull request's list of changed files: fifteen READMEs and three `Suggested.lean` files. The Lean edits are as the description now says: docstrings only in GraphDirectedSystemsAndSchiefsTheorem and PolynomialsOverFiniteFields; in PCurvature eleven declarations removed and three added (`horizontalSections`, `cartier_descent`, `pCurvature_eq_zero_iff_span`). Nothing outside the fifteen roadmap folders the description lists is changed. No source locator was read: the folder did not change, the changed sentence cites no source, and no locator is flagged as unverified.

</details>

## Verified sound

The diff since `9d49247` changes no statement of this folder. The rows cover §8.16, which the description's row for this roadmap cites, and the claims of the title and description.

| Target | Instances tried | Statement side | Computed on the instance | Result |
|---|---|---|---|---|
| §8.16 inclination lemma, first Check | f(u,v) = (2u, v/2), D = {(s, 1+as) : abs(s) ≤ 1} | f^n(D) contains the graph of g_n(u) = 2^(−n) + a4^(−n)u | f^n(s, 1+as) = (2^n s, 2^(−n)(1+as)); u = 2^n s gives v = 2^(−n) + a4^(−n)u; slope a4^(−n) → 0 | holds |
| §8.16, case E^u_p = 0 | f(x) = x/2 on ℝ, p = 0, z = 1 | f^(kn)(z) → p | 2^(−n) → 0 | holds |
| Description row: "§8.16 says that it follows no source, as §§8.10, 8.14 and 8.15 say of theirs" | README lines 817, 883, 895, 910 | four such sentences, one new | "follows no source" occurs on exactly those four lines; line 910 (§8.16) is the only line the pull request changes here | holds |
| Description: "Nothing here changes what a target states" (this folder) | diff from merge base `cb36662` | statements unchanged | 1 insertion, 1 deletion, one sentence appended to the route paragraph; 0 Lean lines | holds |
| Title: "fifteen roadmaps"; description: "15 changed READMEs" | diff stat against `main` | 15 folders | 18 files: 15 READMEs, 3 `Suggested.lean` | holds |
| Description: PCurvature's Lean edit "removes declarations, adds the three of 2.0–2.2" | the Lean diff of PCurvature against `main` | removals, three additions | 11 declarations removed (7 theorems, 2 defs, 1 class, 1 instance); added: `horizontalSections`, `cartier_descent`, `pCurvature_eq_zero_iff_span` | holds |
| Description: Lean edits of GraphDirectedSystemsAndSchiefsTheorem and PolynomialsOverFiniteFields inside docstrings | the two Lean diffs | docstring prose only | 4 hunks and 1 hunk, every changed line docstring prose | holds |
| Description: SolvingPolynomialEquationsByRadicals left out | diff stat against `main` | folder not changed | absent from the 18 files | holds |

The rows of the previous review for untouched statements stand as in the previous review, of `9d49247`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.16 (the section the description names; no section changed since `9d49247`) | no other roadmap; Mathlib `Equivalence.eqvGen_eq`; Tau Ceti `TauCeti.exists_graph_mem_image_iterate_lipschitzOnWith_tendstoUniformlyOn` | yes, as the earlier reviews opened them at the pin | yes | not reopened: the folder and the pins are unchanged |

- Source locators checked against the text: 0 (nothing changed; no seeded target lies in a changed passage; no locator flagged unverified).
- Library declarations opened at the pin: 0 this round (no changed passage).
- Record: merge base and head compared; 0 headings, layers or items removed or retitled, 0 Lean declarations changed; nothing changed outside the pull request's own folders.
- Automatic checks: all passed. Elaboration: 16 `sorry` warnings, nothing else. Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against cb366628780b (CYCLE, UNRESOLVED and HELD block)`.
- Signatures: `Suggested.lean` is unchanged since the merge base; elaborated types not compared again.
- Overlap check: read ClassicalErgodicTheory, PeriodicPointsOfHyperbolicToralAutomorphisms, PoincareBendixson; nothing shared (as established by the earlier reviews; the folder is unchanged, no id is dropped, and no other open pull request changes this folder).
- Downstream use: not re-run; an incremental re-review, and no statement changes.

Source independence: changed passages only; 0 passages changed since `9d49247`, the one sentence changed against `main` cites no source, nothing shared; largest share BowenRuelle1975; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layers 10–11 are the Bowen–Ruelle theory of equilibrium states and SRB measures on basic sets of Axiom A flows (Bowen–Ruelle 1975); Layer 5 is the uniqueness criterion of Climenhaga–Thompson (2016); the README's downstream consumers name Tsujii–Zhang (2023). Rests on the README and on BowenRuelle1975 as read.

Scope: mainstream mathematics — headline targets are stated in Bowen–Ruelle, Invent. Math. 29 (1975), Springer (venue read on the first page of the cached text), and, as the README gives them and unverified here, Bowen, LNM 470 (Springer), and Climenhaga–Thompson, Adv. Math. 303 (2016).

## Not verifiable

- KatokHasselblatt1995, Bowen1975, FH2019, Walters1982, Newhouse1989, BowenWalters1972 and HirschPalisPughShub1970 are recorded as uncertified and were not read; the change alters no locator into them.
- The description's statements about the other fourteen roadmaps were not checked beyond the list of files changed and the kind of each Lean edit; each folder has a review of its own. The counts the description gives for the section check were rerun for this roadmap only.

## Source issues

- none

## For the human reviewers

- none
