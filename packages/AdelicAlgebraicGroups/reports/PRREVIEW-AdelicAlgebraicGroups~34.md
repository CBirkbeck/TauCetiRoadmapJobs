# Review of AdelicAlgebraicGroups (pull request #3391 at 95402ac)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `f11fdd6`, and a check of the title and description against this head. The one changed line, the "Downstream consumers" row for ClassicalArithmeticCompletion, now says truthfully that §7.26 of that roadmap constructs `SL₁(C)` itself, and the description now names the three changed `Suggested.lean` files and the 21 changed files; there are no findings, so the folder is accepted. There is one small correction, not blocking: the same pull request makes ClassicalArithmeticCompletion §7.26 a consumer of AA.3.4 (for the comparison of the two `SL₁(D)`), and the row does not record it. There are no format notes and nothing is left for a human to decide.

## C01 — The ClassicalArithmeticCompletion row omits the one supply §7.26 takes from AA.3.4 at this head

A reader who revises AA.3.4 (its characteristic-zero hypothesis, or the Hopf-ideal description of `SL₁(D)`) looks in "Downstream consumers" for who depends on it and does not find ClassicalArithmeticCompletion. In `README.md`, the row (line 5249) names "ClassicalArithmeticCompletion, §7.44" only, lists AA.1.2 and AA.4.2 as supplied, and says "§7.26 constructs the norm-one groups `SL₁(C)` of the simple components itself". That sentence is true, but at this head ClassicalArithmeticCompletion §7.26 also has an API bullet identifying its `SL₁(D)`, for a central division algebra `D`, with "the norm-one group SL₁(D) of AdelicAlgebraicGroups AA.3.4" (its README line 14268), puts AA.3.4 on the section's *Needs:* line (line 14283) and heads its supplier contract "AA.1.2, AA.3.4 and AA.4.2" (line 16889). The description says the omission is deliberate ("the consumer row, which names §7.44 only, does not list this comparison"), so the two READMEs agree on the mathematics and differ only in what the table records.

The smallest change: name "§§7.26, 7.44" in the first cell, add "AA.3.4 the norm-one group `SL₁(D)` of a central division algebra" to the supplied targets, and extend the §7.26 clause by "and identifies its `SL₁(D)` with AA.3.4's for a central division algebra `D`".

## Previous findings

The review of `f11fdd6` raised no finding (no R-numbered point). Its two small corrections:

- C01 (description says no Lean file changes; diff size out of date) — repaired: "It changes three `Suggested.lean` files: `LinearFormsInLogarithms` … `ExpanderGraphs` … and `LocalVariationalFieldTheory`"; "a human should read the diff (21 files)". The head changes 21 files, 3 of them Lean.
- C02 (the §7.26 clause records a supply not taken) — repaired: "§7.26 constructs the norm-one groups `SL₁(C)` of the simple components itself, for every central simple `C`, as the kernel of the reduced norm". The repair, with the bullet added to ClassicalArithmeticCompletion §7.26, leaves the row short of one supply (C01 above).

## Verified sound

| Statement | Instances tried | Values on each side | Result; change |
|---|---|---|---|
| Changed cell: "§7.26 constructs `SL₁(C)` itself, for every central simple `C`, as the kernel of the reduced norm" | ClassicalArithmeticCompletion §7.26 at this head (line 14262); `C=F`; `C=M₂(F)` | consumer: `T`-points `ker((C⊗T)×→T×)` under `Nrd`, "including division algebras and matrix algebras"; `C=F`: trivial group; `M₂(F)`: `diag(a,a⁻¹)` in it | true; none |
| Changed cell: supplied targets AA.1.2, AA.4.2 with §7.44 as consumer | ClassicalArithmeticCompletion lines 14699, 14701, 14730, 16891, 16915 | each cites AA.1.2 *restricted product* and AA.4.2 with `Approximation.hasStrongApproximation_of_simplyConnected`; names as in this README and `Suggested.lean` (unchanged from `main`) | resolves; none |
| AA.3.4 `SL₁(D)` against the comparison §7.26 now cites (README lines 3044–3055) | `D=F` (`d=1`); `D=ℍ_ℚ` (`d=2`, `n=4`); split `M_d` | AA.3.4: Hopf-ideal quotient of left regular `GL_n`, geometric points left multiplications of determinant one in `M_d`; §7.26: `Nrd=1` units, same `F̄`-points; `d=1`: both trivial; `ℍ`: both `SU(2)` at `ℝ` | the two agree in characteristic zero; row omits the edge, C01 |
| Removed cell text: "§7.26 builds the norm-one groups … on `SL₁(D)`" and AA.3.4 in supplied targets | `C=M₂(ℚ)` | not a division algebra, so not buildable on AA.3.4's `SL₁(D)`; consumer constructs it directly | removal correct; none |
| Description against the head | `git diff --stat` against `main` | description: 18 READMEs, 3 Lean files, 21 files; head: 18 READMEs, 3 Lean files, 21 files, 139 insertions, 153 deletions; folder: 1 row | agree; none |

The rows of the previous review for untouched statements stand as in that review, of `f11fdd6`.

- Change since `f11fdd6` in the folder: one table row of `README.md` (1 insertion, 1 deletion); against the merge base the same single row; no heading, layer, item or Lean declaration removed, added or retitled; `Suggested.lean` identical to `main`'s.
- Source locators checked against the text: 0 new. The changed cell adds no locator; the sampled sections lie in untouched text read by the earlier reviews; the README flags no unverified locator.
- Roadmap passages opened: this README lines 3005, 3044–3055, 5228–5249, 5512; ClassicalArithmeticCompletion README at this head, lines 14260–14283, 14699–14730, 16693, 16889–16891, 16915.
- Cross-roadmap citations resolved: ClassicalArithmeticCompletion §§7.26, 7.30, 7.44 exist at this head (headings at 14260, 14695); its citations of this roadmap are AA.1.2, AA.3.4, AA.4.2 only.
- Files outside the folder: the 20 other changed files all lie in the 17 other roadmap folders the pull request names as its own; nothing else changes.
- Dependency check: `depcheck: 22 roadmaps, 102 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0 with 19 warnings, all ``declaration uses `sorry` ``, no error. The file is unchanged, so the one-tactic probe and the signature comparison had nothing new to test.
- Description: the title, the opening paragraphs, the A1 and S17 rows, the count of files and "All 26 findings were checked again against `origin/main` at `e4921d58`" (the merge base; seven commits after the audit commit, adding four roadmaps) agree with the head. The quoted description is cut after S5; what follows was not checked.

Overlap check: read ReductiveGroupsPartII, ArithmeticLocallySymmetricSpaces, ReductiveGroupsPartIII (on `main`) as in the previous reviews, whose result the change does not touch; the results-and-headings list is empty. Shared objects: the strong approximation predicate and the semisimple theorem, owner AdelicAlgebraicGroups AA.4.2, cited so by ClassicalArithmeticCompletion §7.44; `SL₁(D)` of a central division algebra, owner AdelicAlgebraicGroups AA.3.4, with ClassicalArithmeticCompletion §7.26 constructing `SL₁(C)` for every central simple `C` and identifying the division-algebra case with AA.3.4's. The other open pull request that changes this folder, #3027, merges cleanly with this one.

Source independence: changed passages only: 1 changed passage compared with 1 source (the Platonov–Rapinchuk–Rapinchuk locators of AA.3.4, not read; the passage is a cross-reference to another roadmap and restates no source), none shared. Largest share borel, 48 of 298 bracketed locators, as in the previous review. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: AA.4.2 is the Kneser–Platonov strong approximation theorem as stated by Rapinchuk (2012, Theorem 2.3) and Arthur (2005, Theorem 2.1); the adelic reduction theory of Layer 3 is Borel (1963) and feeds Bakker–Klingler–Tsimerman (2018) and Orr (2016). Rests on the README's sources and on rapinchuk, arthur and borel as read by the previous reviews.

## Not verifiable

- The part of the description after the cut in the quoted text (from S5 on): not read, so not checked against the head.

## Source issues

- none

## For the human reviewers

- none
