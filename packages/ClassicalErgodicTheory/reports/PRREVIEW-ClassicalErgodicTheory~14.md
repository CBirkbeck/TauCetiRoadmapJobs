# Review of ClassicalErgodicTheory (pull request #6543 at 5d4a5d8)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `b2acf25`. Accepted: the one statement the change adds to §5.3 (the finite escape bound for `x ↦ b • x` on `AddCircle p`), its proof sketch, its two Checks and its needs line were recomputed and hold, the statement agrees with the linked Lean source, and nothing at the pins or in another roadmap already states it. There is no finding; one small correction (two hypotheses the statement does not need) and four format notes, none blocking. Two bullets at the end are for the human reviewers: the new item rests on no refereed source, and its name and statement are those of a declaration in a personal fork of Mathlib.

## C01 — The escape bound holds without `0 < p` and without `0 < b`

An implementer who carries both hypotheses states less than is true, and a reader takes them for the conditions under which the bound can fail; the only condition that matters is `(b + 1) * r ≤ p`, as the second new Check shows. In the statement of §5.3 (line 1543): if `p ≤ 0`, then `(b + 1) * r ≤ p` gives `r ≤ 0 ≤ ‖x‖`, so `j = 0` works; if `b = 0` and `k = 0`, the hypothesis is `r ≤ ‖x‖` and `j = 0` works; if `b = 0` and `k ≥ 1`, then `r ≤ 0^k * ‖x‖ = 0` and `j = 0` works again. (The same reduction gives `r ≤ 0` trivial for every `p`, so the content is the case `0 < r ≤ p/(b + 1)`.) Would the author either drop the two hypotheses, or keep them and say in a clause that they only exclude the trivial cases?

## N01 — `AddCircle.exists_le_norm_pow_nsmul_of_le` is in code font but declared nowhere

In §5.3 (line 1544) the name is neither in `Suggested.lean` nor in the pinned Mathlib or Tau Ceti, so a reader who searches for it finds nothing and cannot tell a proposed name from an existing one. Say that it is a proposed name ("a statement we propose to call …"), or declare it in `Suggested.lean`.

## N02 — The paragraph ends with a pull-request number and two links to GitHub work in progress

"Left to Solve research #251064" (lines 1549–1551) is a pull request that is still open, and the second link pins a line range of a fork; the README is otherwise timeless and cites sources under `## References`. The credit can stay: an entry under `## References` naming the author, the repository, the commit and the declaration (the theorem's name rather than `#L256-L268`), cited from §5.3 by its key, says the same without the number.

## N03 — The route's "nearest representative" is already a Tau Ceti declaration

The needs line of §5.3 (line 1569) lists Mathlib's `AddCircle.norm_eq` for the nearest representative; the pinned Tau Ceti has it in the form the sketch uses, `AddCircle.exists_coe_eq_and_abs_eq_norm` (`TauCeti/Analysis/Normed/Group/AddCircle.lean`). Naming it would save the implementer the step.

## N04 — Untouched text: `Suggested.lean`, lines 112–118, uses a deprecated name

`measurable_subtype_coe` is deprecated at the pin in favour of `measurable_subtypeVal` (three uses in the proof of the natural-extension equivalence), so the file elaborates with three warnings besides `sorry`. This pull request did not write those lines; it is a remark for a separate change.

## Previous findings

- None for this pull request: the earlier report held for this folder was written for another pull request's change to it, and had no finding.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §5.3 escape bound: `(b+1)r ≤ p`, `r ≤ b^k‖x‖` ⇒ `∃ j ≤ k, r ≤ ‖b^j • x‖` | general proof; `r ≤ 0`; `k = 0`; `b = 1` | if all `‖b^j x‖ < r`: `‖b^k x‖ = b^k‖x‖ ≥ r`, contradiction; `r ≤ 0`: `j = 0`; `k = 0`: `r ≤ ‖x‖`; `b = 1`: `r ≤ ‖x‖` | holds |
| §5.3 one-step equality in the sketch | `‖y‖ < r`, `‖b y‖ < r`, representatives `y₀`, `z` | `b y₀ − z = m p`, `|m p| < b r + r ≤ p`, so `m = 0`, `‖b y‖ = b‖y‖` | holds; strictness as stated |
| §5.3 hypotheses `0 < p`, `0 < b` | `p ≤ 0`; `b = 0, k = 0`; `b = 0, k = 1` | `r ≤ 0`; `r ≤ ‖x‖`; `r ≤ 0`: `j = 0` each time | not needed (C01) |
| §5.3 new Check 1 | `p = 1, b = 2, r = 1/3, x = 1/12, k = 2` | `(b+1)r = 1 ≤ 1`; `4·(1/12) = 1/3`; norms `1/12, 1/6, 1/3` | true: first crossing at `j = 2` |
| §5.3 new Check 2 (negative control) | `p = 1, b = 2, r = 2/5, x = 1/3, k = 1` | `(b+1)r = 6/5 > 1`; `2‖x‖ = 2/3 ≥ 2/5`; norms `1/3, 1/3 < 2/5` | true: conclusion fails |
| §5.3 "companion to positive expansivity" | `b ≥ 2`, `x ≠ y`, `r = p/(b+1)` | some `k` has `b^k‖x−y‖ ≥ r`, so some `j ≤ k` has `‖b^j(x−y)‖ ≥ r`: constant any `δ < p/(b+1)` | consistent with the toral statement of §5.3 |
| Against pinned Tau Ceti `AddCircle.norm_nsmul_of_mul_norm_le` | `b‖y‖ < b r ≤ b p/(b+1)` | pin needs `n‖x‖ ≤ |p|/2`; `b/(b+1) ≥ 1/2`, so the pin lemma does not give the step | not a duplicate |
| Against pinned `AddCircle.exists_le_norm_two_pow_nsmul` | `b = 2` | pin: `x ≠ 0`, `2^n • x = 0` ⇒ some `k < n`, `|p|/4 ≤ ‖2^k x‖`; new: no torsion, radius `p/3` | different statement |

- Downstream use: not repeated (a review of a change); the changed text is an example in §5.3 and no other roadmap cites it. HyperbolicDynamicsAndThermodynamicFormalism §1.2 cites §5.3 for expansive homeomorphisms, which the change leaves as it was.
- **Source locators checked: 2 links.** The fork file at the pinned commit states `exists_le_norm_pow_nsmul_of_le` with hypotheses `0 < p`, `0 < b`, `(b + 1) * r ≤ p`, `r ≤ b^k * ‖x‖` and conclusion `∃ j ≤ k, r ≤ ‖b^j • x‖`, as the README does, with a private one-step lemma matching the sketch; the linked pull request exists and is open. The diff adds no locator into the manifest's sources; no sampled section lies in the change (§5.3 is not in the sample) and none of them cites §5.3.
- **Library declarations opened at the pins: 6.** Mathlib `AddCircle.norm_eq` (`Mathlib/Analysis/Normed/Group/AddCircle.lean`, no positivity hypothesis), `AddCircle.coe_nsmul` (`Mathlib/Topology/Instances/AddCircle/Defs.lean`), `mul_nsmul` (used in the Tau Ceti file); Tau Ceti `AddCircle.exists_coe_eq_and_abs_eq_norm`, `AddCircle.norm_nsmul_of_mul_norm_le`, `AddCircle.exists_le_norm_two_pow_nsmul` (`TauCeti/Analysis/Normed/Group/AddCircle.lean`) and `exists_isPositivelyExpansive_toralEndomorphism` (`TauCeti/Dynamics/Expansive/Toral.lean`, existential `δ`).
- **Cross-roadmap citations in the change: 0** (the needs line cites §5.2 of this roadmap and Mathlib only, so there is no table of supplier citations).
- **Record.** No layer, heading or item of the README at the merge base is removed or retitled; the old needs line `§5.2` is kept and extended. No Lean declaration added, removed or restated.
- **Elaboration and automatic checks.** `lake env lean` on `Suggested.lean`: `sorry` warnings and the three deprecation warnings of N04, no error. Dependency check: `depcheck: 35 roadmaps, 137 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file changes outside the folder.
- **Pull request text.** Title and description agree with the head: one example added to §5.3; the pinned toral theorem has an existential constant; the pinned doubling estimate is for points killed by `2^n`. The description's links name a later Tau Ceti commit than the pin; both declarations are at the pin too.
- Overlap check: read HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards, DimerModelsAndLozengeTilings; nothing shared (none states an escape bound for multiplication on the circle; a search of the open heads and of main for the name, "lonely runner" and "escape radius" finds this pull request only). The two other open pull requests that change this folder merge cleanly with this one.
- Source independence: changed passages only: 1 passage (the new paragraph of §5.3) compared with 1 source (the linked Lean file); the statement's hypotheses and conclusion coincide as a formula, the prose sketch is the README's own; largest share Sarig2023, as on `main`; the diff adds, removes and reorders no layer, so the contents were not compared.
- Research link: Layers 7–8 carry the variational principle and uniqueness of equilibrium states (Walters 1982; Bowen 1972 for entropy-expansive maps), used by HyperbolicDynamicsAndThermodynamicFormalism; the added bound is, by the pull request's description, a lemma from work on the Lonely Runner problem. Rests on the README and the description.

## Not verifiable

- The description's account of a closed Mathlib pull request and its maintainer note was not read; nothing in the folder depends on it.
- That the linked Lean proof compiles was not checked (the file is in a fork, not at the pins); the statement was proved by hand above.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** The item added to §5.3 cites no refereed source: its two references are an open pull request of `lefttosolve2/open-math-agents` and a personal fork of Mathlib (README lines 1549–1551). The statement is elementary and was verified by hand.
- **Licence.** The README's name `AddCircle.exists_le_norm_pow_nsmul_of_le` and its statement agree with the declaration of that name in `ilakkmanoharan/mathlib4` at commit `3eae74e`, `Mathlib/Analysis/Normed/Group/AddCircle.lean` (file header: Apache 2.0); the page of the other linked repository shows no licence.
