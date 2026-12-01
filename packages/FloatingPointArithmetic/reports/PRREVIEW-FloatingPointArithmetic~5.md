# Review of FloatingPointArithmetic (pull request #3382 at 34f2bef)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `b8a3244`. Accepted: the one changed passage, the Check of 6.3 on Priest's example, now names the order of the terms and the tie rule, and every value in it recomputes in exact arithmetic (Kahan `3` with ties to even and upward, `0` with ties away from zero, `2` with ties toward zero, downward and to odd; Priest `2` under all six), which repairs the small correction of the previous review. There are no findings, no small corrections and no format notes; the points for the human reviewers are those of the previous review.

## Previous findings

- C01 of the previous review (Priest's example gives `3` for Kahan's algorithm only under some tie rules) — repaired: "with ties to even Kahan's algorithm returns `3` (also with ties upward; `0` with ties away from zero, `2` with ties toward zero, downward or to odd)" (README line 513). The three questions of that review concern untouched text and are not raised again.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 6.3 Check, Priest's example: the sum | `p = 3, 4, 5, 6, 10, 24, 53` | `2^(p+1) + (2^(p+1) - 2) - 4(2^p - 1) = 2`; all six terms are `p`-bit numbers | true |
| 6.3 Check: Kahan (`kahanSum` as in `Suggested.lean`), stated order | same `p`, six tie rules | even `3`, up `3`, away `0`, zero `2`, down `2`, odd `2`, for every `p`; the same with the opposite sign of the correction | true as written |
| 6.3 Check: "in this order" | `p = 6`, ties to even, all 30 distinct orders | results `0, 1, 2, 3, 4` occur; the stated order gives `3` | the qualifier is needed and correct |
| 6.3 Check: Priest (`priestSum`) on the sorted terms | same `p`, six tie rules | `2` in all 42 cases; sorted by decreasing magnitude is the stated order | true |
| 6.3 `abs_priestSum_sub_sum_le` against the Check | `n = 6`, `p = 6, 10, 24` | `2^(p-3) = 8, 128, 2^21 ≥ 6`; error `0 ≤ 2u·2` | hypotheses met, consistent |
| 6.3 `exists_kahanSum_eq_sum_mul` against the Check | `p = 6`, worst rule (away) | error `2`; `2u ∑\|xᵢ\| = 2^(-6)·(2^9 - 6) ≈ 7.91` | consistent |
| 6.3 tie-rule paragraph ("the Checks test … six tie rules") | read against the changed Check | Check now lists six rules for both algorithms | agrees |

- Source locators checked against the text: 0 (the changed passage cites [M, p. 180] only; see Not verifiable).
- Library declarations opened at the pin: none; the changed passage uses only `kahanStep`, `kahanSum`, `priestStep`, `priestSum` of `TauCetiRoadmap/FloatingPointArithmetic/Suggested.lean` (lines 580–632), which I transcribed for the computation.
- Cross-roadmap citations resolved: none in the changed passage. IntervalArithmeticAndVerifiedEnclosures cites §§1.1–3.2 and BackwardErrorAnalysisOfMatrixAlgorithms §§1.1, 2.1, 6.1 of this roadmap; neither cites 6.3, and no section id changes.
- Record: the README at the merge base and the head have the same 6 layers and the same headings; no item removed.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`. Nothing changed outside the folder.
- Elaboration: `Suggested.lean` (unchanged) elaborates with 36 `sorry` warnings and no error; no declaration was added or changed, so no one-tactic probe was due.
- Pull request text: "edits only its README", "No target, Lean name, locator or section number changes", and the six values of the description agree with the head and with my computation.
- Overlap check: read IntervalArithmeticAndVerifiedEnclosures, BackwardErrorAnalysisOfMatrixAlgorithms; nothing shared (both cite this roadmap as owner of formats, rounding and §6.1; no other roadmap, open or on main, mentions Kahan's or Priest's summation).

Source independence: changed passages only; 1 changed passage read, not comparable with a readable source (its locator goes to M, which could not be read; its content is a list of computed values); largest share M (about 60 of 104 locators); the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 4 and 6 state the error-free transformations and summation bounds of Ogita, Rump and Oishi (2005), Jeannerod and Rump (2013) and Rump (2010, §§2–3), the basis of verified numerical computation; rests on the README's references and on R §§2–3.

## Not verifiable

- [M, p. 180] (Priest's example) and the description's sentence that [M] states it for round-to-nearest without a tie rule: paywalled, cited by locator only.
- The description's account of the earlier pull request (a last commit `405ba4b` that did not reach `main`, and that this change equals it): that commit is not in the repository as fetched; the diff against `main` is the 6 lines reviewed whatever its history.

## Source issues

- none

## For the human reviewers

- **Not tested.** [M] holds about 60 of 104 locators and [H] about 35; neither text nor table of contents could be read, so wording and arrangement were not compared with them (unchanged from the previous review).
- **Licence.** The README's section on prior formalization says the Lean statements share their model with the author's repository lean-NASC (Apache-2.0); not opened. Untouched by this change.
