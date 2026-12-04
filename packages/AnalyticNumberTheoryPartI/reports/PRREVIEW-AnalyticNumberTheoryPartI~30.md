# Review of AnalyticNumberTheoryPartI (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `f11fdd6`, made to read the pull request's title and description against this head. The folder is unchanged, and the description now agrees with the head: it states the three `Suggested.lean` files changed, the 21 files of the diff, and, for this folder, the Hadamard sentence of §0.34c and the Landau–Siegel proof-route note as they stand. Accepted with no finding and no small correction; two format notes carried from the previous review, none blocking. One licence fact is left for the human reviewers.

## N01 — The Tau Ceti input of §0.34c appears neither under Exact supplier contracts nor in Layer 0's Dependencies

`Matrix.det_gram_le_prod_norm_sq` is on the *Needs:* line of §0.34c (line 792) and in the proof-route note (line 812), but the subsection "From Tau Ceti, Multiquadratic and ContourIntegration" (line 3500) does not list it, and Layer 0's Dependencies (line 820) do not name it. One clause in each would complete the record.

## N02 — Untouched text: §§0.6 and 0.18 cite Iwaniec–Kowalski by name and the References have no entry for the book

Lines 150 and 481 of `TauCetiRoadmap/AnalyticNumberTheoryPartI/README.md` cite "Iwaniec–Kowalski Theorem 5.26" and "Theorem 5.27"; the References contain no entry for the book. For a separate pull request.

## Previous findings

The previous review, of `f11fdd6`, had no finding (no R-numbered point). Its other remarks:

- C01 — repaired: the description now says "It changes three `Suggested.lean` files", names each with what changed, gives "the diff (21 files)", and its E1 row says "`Suggested.lean` no longer states §3.1". The head has 21 files, 3 of them Lean.
- N01 — not repaired: `Matrix.det_gram_le_prod_norm_sq` is still absent from the supplier contracts and from Layer 0's Dependencies. Kept as N01.
- N02 — not repaired (untouched text): kept as N02.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §0.34c, as the description's B3 row cites it: Hadamard for a Gram matrix, `det G≤∏G_ii` | `v=(3,4),(4,3)`; orthogonal `v=(1,2),(2,−1)`; dependent `v=(1,1),(2,2)` | `G=[[25,24],[24,25]]`, `49≤625`; `G=5·I₂`, `25=25` (equality); `G=[[2,4],[4,8]]`, `0≤16` | holds; equality in the orthogonal instance, strict in the other two |
| B | Description, B3 paragraph: the positive semidefinite form follows from the Gram form through the square root | `A=[[5,4],[4,5]]` (eigenvalues 9, 1) | `A^(1/2)=[[2,1],[1,2]]`, columns of squared norm `5=A_ii`; `det A=9≤25` | holds; description and README line 792 say the same |

The diff since `f11fdd6` changes no statement of this folder; the rows of earlier reviews for its statements stand as in the previous review, of `f11fdd6`.

- Change since `f11fdd6`: none in the folder (0 lines); against the merge base `e4921d5` the folder differs by the same 4 README lines (792 and 812); no heading, layer or declaration removed, added or renamed.
- Source locators checked this round: none; no passage changed, and none of the fifteen seeded targets lies in a changed passage.
- Library declarations opened at the pin: `Matrix.det_gram_le_prod_norm_sq` (`TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean`), still present with the statement the README cites.
- Cross-roadmap citations resolved: SuccessiveMinima §0.1, target 0.1.2 (`hermitian_gram_hadamard`), on `main`; the worker's resolver lists no cross-roadmap citation found nowhere.
- Pull request text, read against the head: 21 files changed, 18 READMEs and 3 `Suggested.lean` files (LinearFormsInLogarithms, ExpanderGraphs, LocalVariationalFieldTheory), as the description says; 26 audit findings in its table (A1–A2, B1–B3, E1–E4, S1–S17); 20 links repointed to `Completed/`, as the S7 row says; headings removed are "Downstream consumers" of LinearFormsInLogarithms and the reference entry 91 of ArithmeticStatisticsPartV, both stated; the one heading added (the AdelicAlgebraicGroups supplier contract of ClassicalArithmeticCompletion) is stated; Lean declarations removed are `NumberField.one_le_norm_embedding_mul_house_pow`, `realField_descent` and `realField_finrank`, all stated; no `STATUS.md`, `PROGRESS.md`, `umbrellas/` or `.github/` file changed. The B3 row and the B3 paragraph describe §0.34c and the proof-route note as the head has them. The quoted description is cut after the S4 item; what follows was not read.
- Files changed outside this folder: all lie in the 17 other roadmap folders the pull request names as its own; nothing outside `TauCetiRoadmap/`.
- Automatic checks: all passed. Dependency check output: `depcheck: 22 roadmaps, 100 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnalyticNumberTheoryPartI/Suggested.lean` exits 0 with 62 warnings, all `declaration uses sorry`. Signatures not rechecked with `#check` (file unchanged; none reported as having lost a binder). Overlaps: the other open revision of this folder merges cleanly with this one; no cited id dropped, no id of this roadmap dropped.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions, ExplicitNumberFields, AnalyticNumberTheoryPartIII, RiemannHypothesisStatementsAndConsequences and SieveMethodsAndPrimePatterns (as read in the previous rounds; no passage of this folder changed) for the object of the pull request's change here, Hadamard's inequality for Gram and positive semidefinite determinants; none states it; its owner is SuccessiveMinima §0.1 (0.1.2), realised in Tau Ceti; nothing shared.

Source independence: changed passages only; 0 passages changed since `f11fdd6`, so none compared this round (the previous round compared the 2 passages of the pull request's change with 2 sources, `green2026` and `openai2026lspdf`, sharing only the name "Hadamard's inequality"); largest share `bennettsiksek2020` ([47]), 20 of 237 bracketed locators (count of an earlier round, locators unchanged); contents not compared, since no layer is added, removed or reordered.

Research link: §0.34 is the uniform exclusion of Landau–Siegel zeros of the OpenAI preprint (2026) [109]; §0.34c is the Gram-determinant variant of Green (2026) [110], whose archimedean step is the Hadamard inequality now cited. Rests on the README and on `green2026`.

## Not verifiable

- The part of the pull request's description after the cut of the quoted text (from the S4 item on) was not read.
- Tao's exposition [111] and Davenport [112], cited by untouched parts of §0.34, were not reopened.

## Source issues

- none

## For the human reviewers

- Licence: `green2026` ([110], cited by the paragraph of §0.34c this pull request changes) was read from the preprint host `hexagonmath.org` (2610.00311v2), which names no author and which this review could not classify.
