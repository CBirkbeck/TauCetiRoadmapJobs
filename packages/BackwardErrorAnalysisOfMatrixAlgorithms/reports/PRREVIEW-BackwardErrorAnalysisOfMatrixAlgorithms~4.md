# Review of BackwardErrorAnalysisOfMatrixAlgorithms (pull request #3319 at 9290f84)

**Verdict:** accepted

**Summary.** Accepted: incremental re-review of the 70 lines changed since `866510d`, and no finding remains. The one earlier finding, the false sentence in the Cholesky Check of §3.2, is repaired, and the three values the new sentences state (14.99u with independent divisions, 5.00u when divisions are a function of their arguments, 14.99u under either model with the factor 1.7) were recomputed and agree. There is one format note and no small correction. The questions for the humans who approve are unchanged; the journal numbering of Higham–Mary, which the README now says it uses, could not be read and is listed as not verifiable.

## N01 — The open copy of Higham–Mary numbers theorems and algorithms in one sequence

The reference entry (README line 848) now says the numbers are those of the journal version. A reader with the authors' open manuscript on HAL (hal-03537373v2) finds the same results on the same pages under other numbers: Theorem 6.2 for the README's Theorem 6.1 (HM line 949), Theorems 4.2–4.3 for 4.1–4.2 (HM lines 653, 692), Algorithm 7.3 and Theorem 7.4 for Algorithm 7.2 and Theorem 7.2 (HM lines 1122, 1176). The entry would be more useful with one clause saying so.

## Previous findings

- R01 — repaired: "with b = Ae₅ at n = 6 the quotients r̂₀₅ = ∘(a₀₅/r̂₀₀) and ŷ₀ = ∘(b₀/r̂₀₀) are divisions, rounded independently … the backward error is again 14.99u"; recomputed, row below.
- C01 — repaired by naming the version cited: "Theorem, algorithm and equation numbers are those of the journal version, which numbers theorems and algorithms in separate sequences"; pages agree with the open copy, the journal numbering itself was not readable (N01).
- C02 — repaired: FloatingPointArithmetic is under "Suppliers, on main" in the description, and a paragraph "Revisions after review" states what the later heads changed.

## Verified sound

| Statement or passage | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.2 Check, `b = Ae₅`, `n = 6`, independent divisions | hill climbing over signs, `u = 10⁻⁹`, one `rnd` for products and sums | `14.9918u`; README "again 14.99u" | true | none |
| 3.2 Check, `b = Ae₅`, divisions a function of their arguments | same, quotients keyed by `(a, b)` | `5.0000u`; README "stay at 5.00u" | true | none |
| 3.2 Check, `b = 1.7·Ae₅`, "under either model" | `n = 6` both models; `n = 7` functional divisions | `14.9918u`, `14.9918u`; `17.989u` | true | none |
| 3.2 solve bound `3γ_(n+1) + γ²_(n+1)` against the Check | `n = 6, 7`, `u = 10⁻⁹` | `2γ₇ = 14.0000u < 14.99u < 21.0000u`; `2γ₈ = 16.0000u < 17.99u < 24.0000u` | consistent | none |
| HM locators of §5.2 and Beyond | pages of the open copy shifted by 346 | Algorithm 6.1 and the limiting-accuracy theorem: p. 369; block FMA theorems: 362–363; §7.2 GMRES-IR: 373–375 | pages agree; numbers differ in the open copy | N01 |
| Links to FloatingPointArithmetic (7 places) | README of that roadmap on main | §§1.1, 2.1, 3.2, 6.1 and Layers 3, 5 are headings there; relative path resolves on main | resolved | none |

The rows for the untouched statements stand as in the previous review, of `866510d`.

- Source locators checked against the text: 6 into HM (lines 631, 653, 692, 925, 949, 1122–1176, with their pages); 0 into H and M (no legal copy).
- Library declarations opened: none new; the diff touches no Lean statement (the Lean file is identical to the one read at `866510d`).
- Cross-roadmap citations resolved: FloatingPointArithmetic §§1.1, 2.1, 3.2, 6.1, Layers 3 and 5 on main; none unresolved.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: exit 0, 44 `sorry` warnings and the output of the `#check` lines, nothing else. Signature comparison and one-tactic probe stand as before, the file being unchanged.
- Automatic checks: all pass except one about form, set aside below. No change outside the folder; no machine path or pull-request number in the files.
- Pull request text against the head: the supplier lists, the 43 headlines, 44 `sorry` and three proved Checks, and the paragraph on revisions agree with the head.
- Overlap check: read FloatingPointArithmetic, ConditioningAndPerturbation, MatrixFactorizationsAndSparseElimination, DenseEigenvalueAlgorithms, MatrixFunctionsAndMatrixEquations, IntervalArithmeticAndVerifiedEnclosures (scopes as read in the previous review; the change adds no object); nothing shared.

Source independence: changed passages only; 2 passages (the reference note and the GMRES locator) compared with 1 source, HM, none shared; the new sentences of the §3.2 Check are the roadmap's own computation. Largest share H, 58 of 84 citation groups, text and table of contents not read; no layer added, removed or reordered.

Research link: Layer 5 is the residual-and-solver model behind the limiting accuracy of mixed precision refinement (Carson and Higham 2018, as stated by Higham and Mary 2022); §2.2 states the Jeannerod–Rump bound `nu`; Layer 1 states Wedin's two theorems. Rests on the README and HM lines 947–956.

## Not verifiable

- The numbering of the journal version of HM (Theorem 6.1, Theorems 4.1–4.2, Algorithm 7.2 and Theorem 7.2): the publisher's page could not be read through the sources service; the open HAL manuscript has the same results on the same pages under joint numbering.
- Every locator into H, D, TB, SS and M, as in the previous review: no legal copy.

Automatic checks set aside as false positives: a section comment with no declaration under it, where the comment heads the `#check` lines that pin the library names cited in the README, which the form rules allow.

## Source issues

- none

## For the human reviewers

- Not tested: H carries 58 of 84 citation groups and neither its text nor its table of contents could be read; wording and arrangement were not compared with it.
- Licence: the README says `Suggested.lean` shares names with the author's own repository lean-NASC (Apache-2.0 per the README's section on prior formalization), for example `limsup_norm_le_of_refinement_bound`; the repository was not opened.
- Scope: the README corrects four statements of H's first edition and says its induction for Theorem 10.7 is incomplete (README, §§3.1–3.2); the mathematics was recomputed, the book was not seen.
