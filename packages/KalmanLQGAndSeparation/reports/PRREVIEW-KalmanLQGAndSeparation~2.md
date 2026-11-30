# Review of KalmanLQGAndSeparation (pull request #3303 at 10b16af)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since the Check of 2.2 on the sign of `Qc` now states the pathwise cost for the zero policy, for which the formula and the value `3` are correct, and the repair introduced no new problem. The other three changes (the range `j ≤ N` in the duality convention, the institution of the Le Ny course, the removal of an uncited reference) are correct. There is one small correction (the description still places the course at Polytechnique Montréal) and one format note, neither blocking; the questions for the human reviewers on the weight of unpublished course notes stand.

## C01 — The description still places Le Ny's course at Polytechnique Montréal, which the README no longer does

The description's "Prior work" paragraph reads "J. Le Ny's lecture notes *Dynamic programming and stochastic control* (Polytechnique Montréal, 2009)". The References of the README at this head (line 697) give "University of Pennsylvania, fall 2009 … posted on the author's teaching page at Polytechnique Montréal". A reader of the description looks for the course at the wrong institution. Would read correctly as "(University of Pennsylvania, 2009; posted on the author's page at Polytechnique Montréal)".

## N01 — Two route steps re-derive what a supplier or the library states

Carried from the previous review, unchanged at this head: the route of 3.2 (line 498) obtains the iterate formula for `valueMatrix` "by induction from the definitions", which LinearQuadraticControl 1.1 proves and could be cited for; the route of 1.4 derives the translate of a Gaussian, for which Tau Ceti has `TauCeti.Probability.map_affine_multivariateGaussian`, and citing it would change "Nothing from Tau Ceti is used" (line 663).

## Previous findings

- R01 — repaired: "the mean of the pathwise cost `−x(0)² + 2 (x(0) + w(0))²` of the zero policy `u(0) = 0`" (README line 357); the following sentence on `S` reads correctly for the same policy.

Earlier small corrections and format notes: C01 (institution of the course) repaired in the README, not in the description (C01 above); N01 (`j ≤ N` in the duality convention) repaired; N02 (uncited Anderson–Moore entry) repaired by removing the entry, and no other line of the README cites it; N03 not taken up (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.2 Check on `Qc` (changed) | `B=0`, `A=C=1`, `Qc=−1`, `Rc=1`, `S=2`, `N=1`, zero policy | `P(1)=2`, `P(0)=1`, `M(0)=1`, `K(0)=0`; value `1+2+0=3`; mean cost `−1+2·2=3`; simulated mean of positive part `3.19`, `P(cost<0)=0.24` | holds; 2.2 fails without `Qc ≥ 0` as claimed | none |
| 2.2 Check on `S` (same sentence) | `Qc=1`, `S=−1/2`, zero policy | `P(0)=1/2`, value `1/2−1/2=0`; mean cost `1−1=0`; simulated mean of positive part `0.45 > 0` | holds | none |
| 2.2 `lqgCost_eq` against the changed Check | a policy with `u(0) ≠ 0` in the `Qc` example | pathwise cost gains `u(0)²`, mean `3+E[u(0)²]`; the new wording no longer asserts `3` for it | consistent | none |
| Duality convention (changed) | `j=0`, `j=1`, `j=N`, `j=N+1` | `j=0`: `P(N)=S`; `j=1`: `P(N−1)` is one Riccati step with data of time `N−1`; `j=N`: uses indices `N−1−i`, `i<N`, all valid; `j=N+1`: `N−j` truncates to `0` | holds for `j ≤ N` only, as now stated | none |

The rows for the untouched statements stand as in the previous review, of `39fd190`.

- Changed passages read at this head: 4 (README lines 63–64, 357–358, 696–700, and the removed reference entry); no layer, heading, target, locator, supplier citation or Lean statement changed; `Suggested.lean` is unchanged since `39fd190`.
- Source locators: none added or changed; the seeded sample falls in the changed text only at the Check of 2.2, which carries no locator. The locators of 1.1–3.2 stand as read in the previous review.
- Cross-roadmap citations: none added or changed; none found unresolved on main or at the open heads; no open pull request drops an id cited here.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 8 warnings, all `sorry`; single `import Mathlib`; no `set_option`.
- Automatic checks: all passed. No file outside the roadmap folder is changed.
- Pull request text read against the head: title correct; description correct except C01.

Overlap check: read LinearQuadraticControl (open), KalmanFiltering, LinearSystemsAndControl, MarkovDecisionProcesses (main); nothing shared. Unchanged from the previous review: the change touches no object, and no open pull request changes this roadmap.

Source independence: changed passages only; 3 passages compared with 1 source (Le Ny 2009), none shared (a Check with the roadmap's own numbers, a convention on the roadmap's own definitions, a bibliographic entry); largest share Le Ny 2009, 12 of 14 locators; arrangement not compared again, since no layer was added, removed or reordered (previous result: independent).

Research link: the finite-horizon LQG separation theorem and the steady-state LQG controller, as in Bertsekas, *Dynamic Programming and Optimal Control* Vol. I (through Le Ny 2009, §5.2) and Sontag 1998, Theorem 32; rests on the README's references and the two texts read.

## Not verifiable

- The course page of the Le Ny notes was not opened again in this round; the institution now in the References is the one the previous review read there.
- Bertsekas, *Dynamic Programming and Optimal Control*, Vol. I: cited through Le Ny only; no legal copy; no locator of the README depends on it.
- The "Related formal work" repositories of the description other than ArviFoxy/Unisono: not opened (as in the previous review).

## Source issues

- none

## For the human reviewers

- **Scope.** 12 of the 14 source locators are to unpublished course notes (Le Ny 2009, on the author's page); the refereed text they follow (Bertsekas) was not read by the author or by the reviews. Sontag 1998 supports only the block structure in 3.1.
- **Licence.** The Le Ny notes carry no stated licence; the README uses locators and its own wording only.
- **Not tested.** Reuse against the public Lean repositories named in the description's "Prior work" was checked for one file only (ArviFoxy/Unisono), in the previous review; no declaration name or statement here matches it.
