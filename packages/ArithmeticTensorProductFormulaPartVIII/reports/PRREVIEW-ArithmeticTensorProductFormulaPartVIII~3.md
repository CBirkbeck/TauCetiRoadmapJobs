# Review of ArithmeticTensorProductFormulaPartVIII (pull request #8092 at b5dc50e)
**Verdict:** accepted

**Summary.** Accepted: no findings. This is an incremental re-review of the one sentence of the README that changed since 10aee75, and of the pull request's title and description. The opening now says that the speed class is proved given the stamp class and the orientation class, as 14.2(c) states it, and the description now reports the Lean side and the supplier folders correctly. One small correction, not blocking: the description's list of what changes outside the roadmap's folder leaves out the fingerprint-change record. One fact is left for the human reviewers.

## C01 — The description's account of the changes outside the folder omits the fingerprint-change record

The "Validation" paragraph says "outside the roadmap's folder, the README and `Suggested.lean` of each supplier change by the supplier additions, and the README of ExpanderGraphsPartII also by the notation of §3.2". The pull request also adds `goals/fingerprint-changes/ExpanderGraphsPartII-c14431f6.toml`, which classifies the rewriting of ExpanderGraphsPartII §3.2 and its milestone M1 as editorial. A reader of the description does not learn that an existing section of a roadmap on main changes fingerprint and how the change is classified. Suggested addition at the end of that sentence: "; `goals/fingerprint-changes/ExpanderGraphsPartII-c14431f6.toml` records the two fingerprint changes this makes (§3.2 and M1) as editorial".

## Previous findings

The previous report (of 10aee75) had no finding. Its two small corrections:

- C01 — repaired: README line 3 now reads "this eighth part of ten proves, given the stamp class and the orientation class, one input of that induction step, the speed class"; the description's summary block says the same.
- C02 — repaired: the description now says "`Suggested.lean` states no theorem, and its docstring names the carrier each headline lacks", names the declarations appended to each supplier's `Suggested.lean`, and lists the supplier files changed; what it still omits is C01 above.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| Summary, last clause of its second sentence (README line 3) | against 14.2(c), 0.8, Conventions "Classes", the fourth headline (line 11) | 14.2(c): Speed at large scales for k ≥ 2 if (F_(k+1)) fails, "given the stamp class and the orientation class"; 0.8 line 219 and line 35 say the same | agrees; no sentence of the README now states the speed class unconditionally |
| 14.2(c) hypotheses, as the Summary names them | stamp class; orientation class | stamp class: proved in ArithmeticTensorProductFormulaPartIV §10.4 (line 1011); orientation class: stated in 0.7, "no route here" (line 206) | both are hypotheses here, as the new clause says |
| Description, summary block, first paragraph | against lines 3 and 11 | "given the stamp and orientation classes, it proves the speed class"; k ≥ 1 extension is 14.2(e) | agrees |
| Description, supplier paragraph | diff against the merge base | ChernoffBoundsForBoundedSums: README +19, Lean +28 (2 theorems), 0 lines removed; ExpanderGraphsPartII: Lean +68 (3 definitions, 4 theorems), README 24 old lines rewritten, all in §3.2 and M1 | agrees |
| Description, validation paragraph | checks run again at this head | build: no message; dependency check 0 problems; no `set_option`, no declaration; outside files: 4 supplier files and one record file | agrees except the record file (C01) |

The rows of the previous review for the untouched statements stand as in the previous review, of 10aee75.

The changed sentence stands in the opening overview, which has no *Needs:* line; no changed section cites another roadmap on a *Needs:* line, so no citation table is owed. The two roadmaps the sentence names (ArithmeticTensorProductFormulaPartIX, ArithmeticTensorProductFormulaPartIII) are named as before.

- Changed passages: 1 sentence of the README (2 changed lines), compared with 14.2(c), 14.2(e), 0.7, 0.8, Conventions and the Downstream consumers and Scope bullets that speak of the two classes (lines 11, 35, 206, 219, 959, 989, 1011).
- Automatic checks at this head: the dependency check, `depcheck: 121 roadmaps, 551 edges, 0 problem(s)`; the section check, `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED), citations of roadmaps not on main read at the heads of the pull requests that add them; the check of sign forms on *Needs:* lines, 0 problems. No unit of this folder changes fingerprint.
- Elaboration: `Suggested.lean` elaborates with no message; it declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Seeded sample: none of the fifteen sampled targets lies in the changed sentence; 14.2 was read again where the sentence cites it.
- Supplier side: ArithmeticTensorProductFormulaPartV, now an open pull request, cites this roadmap's §0.7 for frames, validity for prices and the statement of the orientation class (its 7.2, 7.3 and supplier contracts) and proves that class in its 7.3(iii); it restates none of them, so 0.7 keeps a single owner.
- `metadata.toml`: `topic = "math.CO"`, `core = true`.
- Filed text: one sentence compared (the end goal and the status of the speed class, board issue 40870); departures: none.

Overlap check: read ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartV, ArithmeticTensorProductFormulaPartVII (open) and ArithmeticTensorPrices (main). Shared: the induction's objects and the statement (S), owned by ArithmeticTensorProductFormulaPartIV and recalled here; frames and the statement of the orientation class, owned here (0.7) and cited by ArithmeticTensorProductFormulaPartV.

Source independence: changed passages only: 1 passage compared with 2 sources (OAI26lib, ATG), none shared; the diff adds, removes or reorders no layer, so the arrangement was not compared again (previous result: independent; largest share OAI26lib, about 38 of 55 locators).
Research link: The speed class is one of the four inputs of the induction on the dimension in OpenAI's formal development (OAI26lib Goal.lean; ATG Theorem 9.1, 2026) that gives flats over ℚ, which ArithmeticTensorProductFormulaPartIII turns into arithmetic input for order ≤ rank; rests on the README and the library text.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and importance tests: OAI26lib carries the four headlines (PairAPI, RadixAPI, speed, SpeedAPI, read at commit 25d68c0) and the central notions. Field: mathematics (combinatorics, circuit bounds, serving number theory). No author match (OpenAI against CBirkbeck).

## Not verifiable

- Nothing in the changed sentence or the description needed a text that could not be read. The items the previous review listed (the outlines of 10.2(b), 12.1, 7.3 and 7.4 against library files not opened) concern untouched text and stand as there.

Automatic checks set aside as false positives: the check that nothing outside the roadmap's folder changes reported the README and `Suggested.lean` of ExpanderGraphsPartII (an old line of its §3.2 rewritten from TeX to Unicode, so the change is not a pure addition); that folder is one this pull request carries as its own, with a review of its own and a fingerprint-change record for the rewriting, so it is no change outside the folders under review.

## Source issues

- none

## For the human reviewers

- ChernoffBoundsForBoundedSums's STATUS.md on main reports all its layers done. This pull request adds §5.3 to its Layer 5 and two theorems to its `Suggested.lean`, which reopens that roadmap.
- 0.7 states frames, their validity and the orientation class, which the filed text (board issue 40870, §9) places in ArithmeticTensorProductFormulaPartV. That roadmap's open pull request now cites this roadmap's §0.7 for them and proves the class, so the two must merge in that order.
