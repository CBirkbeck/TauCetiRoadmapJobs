# Review of ClassicalErgodicTheory (pull request #6543 at 5d4a5d8)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `5d4a5d8`, and this round read the pull request's title and description against the head. Accepted: every sentence of the title and description that can be checked against the folder and the pinned libraries is true, and the escape bound of §5.3 was recomputed and holds. There is no finding; one small correction and four format notes are carried over from the previous review, none blocking. Two bullets at the end are for the human reviewers (the new item has no refereed source; its name and statement are those of a declaration in a personal fork of Mathlib).

## C01 — The escape bound holds without `0 < p` and without `0 < b`, and the README does not say so

A reader of §5.3 (line 1543) takes the two positivity hypotheses for conditions under which the bound can fail; they are not. If `p ≤ 0`, then `(b + 1) * r ≤ p` gives `r ≤ 0 ≤ ‖x‖` and `j = 0` works; if `b = 0` and `k = 0`, the hypothesis is `r ≤ ‖x‖`; if `b = 0` and `k ≥ 1`, then `r ≤ 0^k * ‖x‖ = 0`. The pull request's description now gives exactly this reduction ("If `p ≤ 0`, the radius inequality gives `r ≤ 0` and `j = 0` works …"), but the README statement is unchanged. Would the author either drop the two hypotheses, or add to the statement the clause the description already has: that they only exclude the cases where `j = 0` works at once?

## N01 — `AddCircle.exists_le_norm_pow_nsmul_of_le` is in code font but declared nowhere

In §5.3 (line 1544) the name is neither in `Suggested.lean` nor in the pinned Mathlib or Tau Ceti, so a reader cannot tell a proposed name from an existing one. Say that it is a proposed name, or declare it in `Suggested.lean`.

## N02 — The paragraph of §5.3 ends with a pull-request number and two links to work in progress

"Left to Solve research #251064" (lines 1549–1551) names an open pull request, and the second link pins a line range of a fork. The credit can stay as an entry under `## References` (author, repository, commit, the theorem's name instead of `#L256-L268`), cited from §5.3 by its key.

## N03 — The route's nearest representative is already a Tau Ceti declaration

The needs line of §5.3 (line 1569) lists Mathlib's `AddCircle.norm_eq`; the pinned Tau Ceti has the form the sketch uses, `AddCircle.exists_coe_eq_and_abs_eq_norm` (`TauCeti/Analysis/Normed/Group/AddCircle.lean`), as the pull request's description itself says. Naming it in the needs line would save the implementer the step.

## N04 — Untouched text: `Suggested.lean`, lines 112–118, uses a deprecated name

`measurable_subtype_coe` is deprecated at the pin in favour of `measurable_subtypeVal` (three uses), so the file elaborates with three warnings besides `sorry`. This pull request did not write those lines; a remark for a separate change.

## Previous findings

- None: the previous report (of this same head) had no finding. Its small correction C01 and format notes N01–N04 are not repaired, since the folder is unchanged, and are written again above.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §5.3 escape bound: `(b+1)r ≤ p`, `r ≤ b^k‖x‖` ⇒ `∃ j ≤ k, r ≤ ‖b^j • x‖` (cited by the title and description) | `p=1, b=3, r=1/4, x=1/30, k=2`; sharpness `b=3, r=0.26, x=1/4, k=1` | `(b+1)r = 1 ≤ 1`, `9/30 ≥ 1/4`, norms `1/30, 1/10, 3/10`: `j = 2`. Sharpness: `4·0.26 > 1`, norms `1/4, 1/4 < 0.26`, fails | holds; radius condition is sharp |
| Description: "If `p ≤ 0` … `j = 0` works"; "For `b = 0` …" | `p ≤ 0`; `b=0,k=0`; `b=0,k≥1` | `(b+1)r ≤ p ≤ 0`, `b+1 > 0` ⇒ `r ≤ 0 ≤ ‖x‖`; `r ≤ ‖x‖`; `r ≤ 0·‖x‖ = 0` | true (and is C01) |
| Description: "existing toral theorem proves positive expansivity with an existential constant" | pinned `TauCeti.exists_isPositivelyExpansive_toralEndomorphism` | conclusion `∃ δ > 0, IsPositivelyExpansive (toralEndomorphism A) δ`; at the linked commit it is at line 97 | true |
| Description: "`exists_le_norm_two_pow_nsmul` … concerns torsion points for doubling" | pinned and linked `AddCircle.exists_le_norm_two_pow_nsmul` | hypotheses `x ≠ 0`, `2^n • x = 0`; conclusion `∃ k < n, |p|/4 ≤ ‖2^k • x‖`; line 103 at the linked commit | true |
| Description: "whenever `(b + 1) * r ≤ p` and `r ≤ b^k * ‖x‖`"; "The current checked source states the positive case" | fork file at commit `3eae74e` | signature has `0 < p`, `0 < b`, `((b:ℝ)+1) * r ≤ p`, `r ≤ (b:ℝ)^k * ‖x‖`, conclusion `∃ j ≤ k, r ≤ ‖b^j • x‖` | agrees with README line 1543 |

The rows of the previous review for the other statements (the one-step equality, the two new Checks, the comparison with `norm_nsmul_of_mul_norm_le`) stand as in the previous review, of `5d4a5d8`.

- **Pull request text.** Title: true (one finite escape bound for `x ↦ b • x` on `AddCircle p`). Description: adds one example to §5.3 (diff: 17 insertions, 1 deletion, all in §5.3; no heading, layer or Lean declaration added or removed; no roadmap supplier added). No sentence is contradicted by the head, and no change a reader must know of is left out.
- **Library declarations opened: 3 at the pin and at the linked commit** (`TauCeti/Dynamics/Expansive/Toral.lean`: `exists_isPositivelyExpansive_toralEndomorphism`; `TauCeti/Analysis/Normed/Group/AddCircle.lean`: `exists_le_norm_two_pow_nsmul`, `exists_coe_eq_and_abs_eq_norm`). The description links a later Tau Ceti commit than the pin; the three statements are the same at both.
- **Source locators checked: 1 link** (the fork file at the pinned commit, statement and Apache 2.0 header as described). The sampled sections were not re-read: the folder is unchanged and none lies in or cites the changed passage of §5.3.
- **Cross-roadmap citations in the change: 0** (the needs line cites §5.2 of this roadmap and Mathlib), so there is no table of supplier citations.
- **Record.** No layer, heading or item of the README at the merge base is removed or retitled; no file changes outside the folder.
- **Elaboration and automatic checks.** `lake env lean` on `Suggested.lean`: 39 `sorry` warnings and the three deprecation warnings of N04, no error. Dependency check: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Overlap check: read HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards, DimerModelsAndLozengeTilings; nothing shared (as in the previous review; the overlap facts are unchanged: two other open pull requests change this folder and merge cleanly with this one, no id dropped or added twice).
- Source independence: changed passages only: 1 passage (the new paragraph of §5.3) compared with 1 source (the linked Lean file); the hypotheses and conclusion coincide as a formula, the prose sketch is the README's own; largest share Sarig2023, as on `main`; no layer added, removed or reordered, so the contents were not compared.
- Research link: Layers 7–8 carry the variational principle and uniqueness of equilibrium states (Walters 1982; Bowen 1972 for entropy-expansive maps), used by HyperbolicDynamicsAndThermodynamicFormalism; the added bound is, by the pull request's description, a lemma from work on the Lonely Runner problem. Rests on the README and the description.

## Not verifiable

- The description's account of a closed Mathlib pull request and its maintainer note: not read; nothing in the folder depends on it.
- The description's replay claim (toolchain, Mathlib commit, the axioms listed): not reproduced; the fork is not at the pins. The statement was proved by hand in the previous review and recomputed on instances here.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** The item added to §5.3 cites no refereed source: its two references are an open pull request of `lefttosolve2/open-math-agents` and a personal fork of Mathlib (README lines 1549–1551). The statement is elementary and was verified by hand.
- **Licence.** The README's name `AddCircle.exists_le_norm_pow_nsmul_of_le` and its statement agree with the declaration of that name in `ilakkmanoharan/mathlib4` at commit `3eae74e`, `Mathlib/Analysis/Normed/Group/AddCircle.lean` (header: Apache 2.0); the other linked repository's licence was not established.
