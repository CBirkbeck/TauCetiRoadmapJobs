# Review of ChernoffBoundsForBoundedSums (pull request #8092 at b5dc50e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `10aee75`. The change sharpens clause (2) of 5.3 and its Lean statement from `t²|I|(b − a)²/8` to `t²|z_k|(b − a)²/8`, as the previous review's one small correction offered; the sharper statement is true, its route proves it, the Check is recomputed correctly, the consumer's use of the `|I|` form still follows, and the file elaborates with `sorry` as its only warning. The title and description agree with this folder's change. No findings; no small corrections; four format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## N01 — The paragraphs of 5.3 are single unwrapped lines

Lines 436–449 are one line per paragraph (the route is one line of over a thousand characters); the rest of the README wraps at 100 characters.

## N02 — Layer 5's Dependencies and the supplier contracts do not record what 5.3 needs

The Dependencies paragraph of Layer 5 (line 459) ends at "5.2: 5.1, 1.1.", and the supplier contracts name neither `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` nor `ProbabilityTheory.iIndepFun.mgf_sum`. A sentence "5.3: 5.1." at the end of line 459 and the two entries would complete them.

## N03 — 5.3(1) in Lean carries `[MeasurableSpace κ] [MeasurableSingletonClass κ]`, which the README statement does not mention

5.1 and 5.2 are the same; one clause in the Sampling convention would cover all three.

## N04 — The two `Nonempty` hypotheses are needed by the prose mean, not by the Lean statements

With `I` empty the Lean form of (2) reads `0 ≤ v`, which `|K| ≤ eᵛ` gives when `K` is nonempty; with `κ` empty that of (1) reads `1 ≤ 1`. They could be dropped from the two signatures; keeping them, to match the README, is fine.

## Previous findings

- The previous report (of `10aee75`, accepted) had no finding (no R01). Its small correction C01 — repaired: "`≤ v + t²|z_k|(b - a)²/8` for every `k`; as `|z_k| ≤ |I|`, the same `σ` satisfies the bound with `|I|` in place of `|z_k|`", and `(z k).card` in Lean. Its format notes N01–N04 are not taken up and stand above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.3(2) README, `|z_k|` form | first-moment argument, any sign of `t`, `c = (b−a)²` | by (1) at size `|z_k|`: mean over `σ` of `exp(tD_k − t²|z_k|c/8) ≤ 1`; sum over `k` `≤ |K| ≤ eᵛ`; each positive term `≤ eᵛ` | holds | none |
| 5.3(2), `|I|` consequence | `|z_k| ≤ |I|`, `t² c/8 ≥ 0` | `v + t²|z_k|c/8 ≤ v + t²|I|c/8` | holds | none |
| 5.3(2) Lean, degenerate | `K = ∅`; `z_k = ∅`; `z_k = I`; `t = 0`; `a > b` | vacuous (identity serves); `0 ≤ v` as `1 ≤ |K| ≤ eᵛ`; `D_k = 0 ≤ v + t²|I|c/8`; `0 ≤ v`; `hx` unsatisfiable for `K`, `I` nonempty | holds | N04 |
| 5.3(2) Lean vs README | elaborated type | right side `v + t ^ 2 * ↑(z k).card * (b - a) ^ 2 / 8`, mean `(∑ i, x k i) / ↑(Fintype.card I)`, `∃ σ, ∀ k` | agree | none |
| 5.3 route (2) | the changed sentences | normalised exponential has mean `≤ 1` by (1) with `|ι| = |z_k|`; no step uses `|I|` | proves the statement | none |
| 5.3 Check 3 | `I = {0,1}`, `x = 1_{0}`, `z = {0}`, `a = 0`, `b = 1`, `v = 0`, `t = 1` | identity: `1·(1 − 1/2) = 1/2 > 0 + 1·1·1/8 = 1/8`; transposition: `0 − 1/2 = −1/2 ≤ 1/8`; `|K| = 1 ≤ e⁰` | true, tests "some" | none |
| Consumer, ArithmeticTensorProductFormulaPartVIII 7.2(b⁺) | (2) at `a = 0`, `b = 1`, indicators | bound `v + t²|z_k|/8 ≤ v + t²|I|/8`, the form its contract line quotes | fits, by the stated consequence | none |

The rows for the untouched statements (5.3(1), its route constant, Checks 1 and 2) stand as in the previous review, of `10aee75`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | no other roadmap (5.1 of this roadmap, Tau Ceti, Mathlib) | — | — | derived in its route |
| ArithmeticTensorProductFormulaPartVIII 7.2 | ChernoffBoundsForBoundedSums §5.3 | yes, at this head | yes: clause (2) at `a = 0`, `b = 1`, in its `|I|` form, which 5.3(2) states as a consequence | the consumer's citation of the addition |

- Changed passages: 3 README lines (clause (2), the route, Check 3) and 3 Lean lines (docstring and right-hand side); no section, target, source or supplier added; 5.3 remains a pure addition against the merge base (47 insertions, 0 deletions).
- Automatic checks: `depcheck: 122 roadmaps, 552 edges, 0 problem(s)`; `sections: 0 finding(s) against d8f7601b0c11 (CYCLE, UNRESOLVED and HELD block)`; no unit of this folder changes fingerprint.
- Elaboration: `Suggested.lean` elaborates, 14 `sorry` warnings and nothing else. Padding: the changed theorem is stronger than the one the previous one-tactic probe failed to close; decided by reading.
- Source locators checked: 0 in the change (5.3 cites no source; the seeded sample falls in the change only at 5.3).
- The pull request's text: the title and description name this folder as a supplier addition ("new sections at the end of a layer … with their declarations appended to each supplier's `Suggested.lean`"), which is what the folder's change is; no sentence about this folder is contradicted by the head.
- Outside the folder: nothing beyond the pull request's own two other roadmap folders and its fingerprint-change record.
- Filed text: none found.

Overlap check: read FiniteSamplingDiscrepancy, PACBayesBounds, BallsIntoBinsAndTwoChoices (previous review; the change adds no object); nothing shared. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 3 passages (clause (2), the route's second half, the docstring) compared with 1 source (Bardenet–Maillard, Lemma 1.1, Proposition 1.2, as read in the previous review), none shared; largest share of the README's locators Mitzenmacher–Upfal, untouched; no layer added, removed or reordered, so contents not compared.

Research link: 5.3(1) is the moment-generating-function step of Hoeffding's inequality for sampling without replacement (Hoeffding 1963, Theorem 4, as Bardenet–Maillard 2015 restate it in Lemma 1.1 and Proposition 1.2), on which Bardenet–Maillard build their Hoeffding–Serfling and Bernstein–Serfling bounds. Rests on Bardenet–Maillard as read and on the README's citation of Hoeffding (1963).

Scope: mainstream mathematics — 5.3(1) is Hoeffding's inequality without replacement in moment-generating-function form. Sources: Bardenet–Maillard, Bernoulli 21(3) (2015), Propositions 1.2, 2.2 (venue read on its reprint), and from its references Hoeffding, J. Amer. Statist. Assoc. 58 (1963) and Serfling, Ann. Statist. 2 (1974). 5.3(2) is its union-bound corollary, proved in the route.

## Not verifiable

- Hoeffding (1963), Theorem 4: no legal copy was opened; its content was read as Bardenet–Maillard restate it (previous review).

Automatic checks set aside as false positives: the check that nothing changes outside the roadmap folder flagged the rewriting of §3.2 of ExpanderGraphsPartII in Unicode; that folder is one of the pull request's own, with a review of its own, and the description and the fingerprint-change record state the edit, so it is no change outside this folder.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
