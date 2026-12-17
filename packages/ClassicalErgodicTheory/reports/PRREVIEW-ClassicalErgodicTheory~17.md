# Review of ClassicalErgodicTheory (pull request #6543 at 092563e)

**Verdict:** accepted

**Summary.** An incremental re-review of the four lines added to §5.3 since `5d4a5d8`: a paragraph saying what the hypotheses `0 < p` and `0 < b` of the escape bound exclude. Accepted: the paragraph is true in each of its three cases and repairs the small correction of the previous review; there is no finding. No small correction remains; four format notes are carried over, none blocking. Two bullets at the end are for the human reviewers (the item of §5.3 has no refereed source; its name and statement are those of a declaration in a personal fork of Mathlib).

## N01 — `AddCircle.exists_le_norm_pow_nsmul_of_le` is in code font but declared nowhere

In §5.3 (line 1544) the name is neither in `Suggested.lean` nor in the pinned Mathlib or Tau Ceti, so a reader cannot tell a proposed name from an existing one. Say that it is a proposed name, or declare it in `Suggested.lean`.

## N02 — The paragraph of §5.3 ends with a pull-request number and two links to work in progress

"Left to Solve research #251064" (lines 1549–1551) names an open pull request, and the second link pins a line range of a fork. The credit can stay as an entry under `## References` (author, repository, commit, the theorem's name instead of `#L256-L268`), cited from §5.3 by its key.

## N03 — The route's nearest representative is already a Tau Ceti declaration

The needs line of §5.3 (line 1573) lists Mathlib's `AddCircle.norm_eq`; the pinned Tau Ceti has the form the sketch uses, `AddCircle.exists_coe_eq_and_abs_eq_norm` (`TauCeti/Analysis/Normed/Group/AddCircle.lean`), as the pull request's description itself says. Naming it in the needs line would save the implementer the step.

## N04 — Untouched text: `Suggested.lean`, lines 112–118, uses a deprecated name

`measurable_subtype_coe` is deprecated at the pin in favour of `measurable_subtypeVal` (three uses), so the file elaborates with three warnings besides `sorry`. This pull request did not write those lines; a remark for a separate change.

## Previous findings

- None: the previous report had no finding (no R-numbered remark). Its small correction C01 is repaired: "If `p ≤ 0`, `(b + 1) * r ≤ p` gives `r ≤ 0`. If `b = 0`, … In each of these cases `j = 0` gives the conclusion." (lines 1553–1555). Its format notes N01–N04 are not repaired and are written again above.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §5.3 new paragraph, case `p ≤ 0` | `b : ℕ`, so `b + 1 ≥ 1`; `p = 0`, `p = -1`, `b = 2` | `(b+1)r ≤ p ≤ 0` ⇒ `r ≤ 0 ≤ ‖x‖ = ‖b^0 • x‖`; e.g. `3r ≤ -1` ⇒ `r ≤ -1/3` | true, `j = 0 ≤ k` |
| §5.3 new paragraph, case `b = 0`, `k = 0` | `b^0 = 1` (also `0^0 = 1` in ℕ and ℝ) | hypothesis reads `r ≤ 1 · ‖x‖`; conclusion at `j = 0` is `r ≤ ‖1 • x‖ = ‖x‖` | true |
| §5.3 new paragraph, case `b = 0`, `k > 0` | `k = 1, 2` | `0^k = 0`, so `r ≤ 0 · ‖x‖ = 0 ≤ ‖x‖`; `j = 0 ≤ k` | true |
| §5.3 escape bound, which the paragraph comments on (statement unchanged) | Check values `p=1, b=2, r=1/3, x=1/12, k=2`; negative control `r=2/5, x=1/3, k=1` | `3·(1/3) = 1 ≤ 1`, `4/12 = 1/3 ≥ r`, norms `1/12, 1/6, 1/3`: first `j = 2`. Control: `3·(2/5) > 1`, norms `1/3, 1/3 < 2/5` | holds; both Checks true |

The rows for the statements the diff does not touch stand as in the previous review, of `5d4a5d8`.

- **Changed passage.** 4 inserted lines, one paragraph of commentary in §5.3; no statement, heading, Check, needs line or Lean declaration changes; the paragraph agrees with the statement above it (it weakens nothing: the hypotheses stay) and with the description's own paragraph on the same cases.
- **Pull request text.** Title and description read against this head: "Adds one quantitative circle example to ClassicalErgodicTheory §5.3" is true (21 insertions, 1 deletion against the base, all in §5.3; no heading, layer, declaration or supplier added or removed); the description's paragraph on `p ≤ 0` and `b = 0` now matches the README. No sentence is contradicted.
- **Cross-roadmap citations in the change: 0** (the needs line of §5.3 cites §5.2 of this roadmap and Mathlib), so there is no table of supplier citations. Library declarations opened this round: 0 new (the three of the previous review are unchanged at the pin).
- **Source locators checked: 0** this round: the paragraph cites no source; none of the sampled sections lies in or cites the changed passage.
- **Record.** No layer, heading or item of the README at the merge base is removed or retitled; no file changes outside the folder.
- **Elaboration and automatic checks.** `lake env lean` on `Suggested.lean`: 39 `sorry` warnings and the three deprecation warnings of N04, no error. Dependency check: `depcheck: 40 roadmaps, 154 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Overlap check: read HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards, DimerModelsAndLozengeTilings; nothing shared (as in the previous review; one other open pull request changes this folder and merges cleanly with this one; no id dropped or added twice).
- Source independence: changed passages only: 1 passage (the new paragraph of §5.3) compared with 1 source (the description of the linked Lean file as read in the previous review); the paragraph is the README's own reduction, none shared; largest share Sarig2023, as on `main`; no layer added, removed or reordered, so the contents were not compared.
- Research link: Layers 7–8 carry the variational principle and uniqueness of equilibrium states (Walters 1982; Bowen 1972 for entropy-expansive maps), used by HyperbolicDynamicsAndThermodynamicFormalism; the added bound is, by the pull request's description, a lemma from work on the Lonely Runner problem. Rests on the README and the description.

## Not verifiable

- The description's account of a closed Mathlib pull request and its maintainer note: not read; nothing in the folder depends on it.
- The description's replay claim (toolchain, Mathlib commit, the axioms listed): not reproduced; the fork is not at the pins. The statement was proved by hand in an earlier review and recomputed on instances here.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** The item added to §5.3 cites no refereed source: its two references are an open pull request of `lefttosolve2/open-math-agents` and a personal fork of Mathlib (README lines 1549–1551). The statement is elementary and was verified by hand.
- **Licence.** The README's name `AddCircle.exists_le_norm_pow_nsmul_of_le` and its statement agree with the declaration of that name in `ilakkmanoharan/mathlib4` at commit `3eae74e`, `Mathlib/Analysis/Normed/Group/AddCircle.lean` (header: Apache 2.0); the other linked repository's licence was not established.
