# Review of BallsIntoBinsAndTwoChoices (pull request #3370 at 72dbc25)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (the inequality `ν_i(t) ≤ μ_i(t)` is now stated for `i ≥ 1`, where it holds), and the repairs introduce no false statement in the stated results. This was an incremental re-review of the 10 changed lines. There are two small corrections, neither blocking: the new scope item on Bennett's inequality does not hold literally at `p = 0`, and the description does not mention the roadmap the scope section now names. The two questions left to the human reviewers by the previous review stand.

## C01 — With `v = N p`, Bennett's bound does not give the upper tail of 1.1 when `p = 0`

The new item of Scope and ownership (README lines 490–493) says that EntropyMethodAndProductConcentration 1.2 "contains the upper tail of 1.1 for a sum of `N` independent indicators of mean `p` (take `b = 1` and `v = N p`)". For `p > 0` this is right: with `μ = N p` and `t = μ + ε`, `exp(−μ h(ε/μ)) = (μ/t)^t e^(t − μ)` (at `N = 4`, `p = 1/2`, `t = 4` both are `e²/16 = 0.4618`). For `p = 0` and `t > 0` the choice `v = 0` gives the bound `1`, as 1.2 of that roadmap says itself ("For `v = 0` the bound reads `1`"), while 1.1 gives `(0/t)^t e^t = 0`. The case is the trivial one (`B = 0` almost surely), so nothing depends on it; "of mean `p > 0`" would make the sentence exact.

## C02 — The description does not mention EntropyMethodAndProductConcentration, which the scope section now names

The description lists the neighbouring roadmaps on main that the scope section names (PoissonApproximation, MeansMajorizationAndDiscreteInequalities, MarkovChainMixing, RandomWalksOnFiniteGroups). At this head the scope section also names EntropyMethodAndProductConcentration 1.2. One line under "Builds on" would be right: "EntropyMethodAndProductConcentration, on main: its Bennett inequality (1.2) contains the upper tail of 1.1 for sums of independent indicators; named in the scope section, and no route here rests on it."

## Previous findings

- R01 — repaired: "for `i ≥ 1`, `ν_i(t) ≤ μ_i(t)` (a bin of load at least `i` holds a ball of height `i`), and both are nondecreasing in `t`" (README lines 60–61).
- C01 (previous) — repaired, with the edge case of C01 above: "EntropyMethodAndProductConcentration 1.2 (Bennett's inequality) contains the upper tail of 1.1 … the lower tail is not a case of Bennett's inequality" (README lines 490–493).
- N01 (previous) — repaired: "4.1 Copy of `maxSubsetSum` of MeansMajorizationAndDiscreteInequalities, Layer 4.1: the largest sum of `i` coordinates of `a`" (`Suggested.lean` lines 115–116); no pull-request number remains in the folder.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, `ν_i(t) ≤ μ_i(t)` for `i ≥ 1` | `n=2`, balls into bins A, A, B (heights 1, 2, 1); `t = 0`; `i = 0, t = 0` (excluded) | `ν_1=2 ≤ μ_1=3`; `ν_2=1 ≤ μ_2=1`; `ν_3=0=μ_3`; `t=0`: `0 ≤ 0`; `i=0`: `ν_0=2 > μ_0=0` | holds for `i ≥ 1`; the restriction is needed | none |
| Conventions, the parenthesis | bin of load `L ≥ i ≥ 1` | its `i`-th ball has height exactly `i`; distinct bins give distinct balls, an injection | holds | none |
| Conventions, monotone in `t` | all `i`, including `i = 0` | `ν_0(t) = n` constant, `μ_0(t) = μ_1(t) = t`; loads and the set of placed balls only grow | holds | none |
| Routes using the convention (4.3, 4.4) | 4.3 line 392; 4.4 `F_0` | 4.3 uses `ν_{i+1}(n) ≤ μ_{i+1}(n)` with `i + 1 ≥ 7`; 4.4 uses `ν_0(0) = n = γ_0` only, not the inequality | consistent with `i ≥ 1` | none |
| Scope item, upper tail from Bennett | `b=1`, `v=μ=Np`, `t=μ+ε`; `N=4,p=1/2,t=4`; `p=0,t>0` | `∑ E Xᵢ² = Np`; `μ h(ε/μ) = t log(t/μ) − (t−μ)`; `e²/16 = 0.4618` both (true value `1/16`); `p=0`: Bennett `1`, 1.1 `0` | holds for `p > 0` | C01 |
| Scope item, lower tail not from Bennett | `−Xᵢ ≤ b`, `b → 0`; `μ=2, t=1` | best Bennett bound `exp(−ε²/(2μ)) = e^(−1/4) = 0.7788`; 1.1 gives `2/e = 0.7358`; true value `5/16` | 1.1 is strictly stronger; sentence holds | none |
| `maxSubsetSum` docstring | definition against main's MeansMajorizationAndDiscreteInequalities `Suggested.lean` lines 261–264 | the four lines of the body are identical; `WeaklyMajorizes` unchanged | "copy" is accurate | none |

The rows for the untouched statements stand as in the previous review, of `b83b315`.

- Source locators checked against the text: 0 this round (the changed passages add or change no locator; the sampled targets 1.1–4.4 are untouched and stand as verified at `b83b315`).
- Library declarations opened at the pins: 0 new; no changed passage names a library declaration.
- Cross-roadmap citations resolved on main: 2 (EntropyMethodAndProductConcentration 1.2, README lines 147–165 there: hypotheses `Xᵢ ≤ b`, `b > 0`, `∑ E Xᵢ² ≤ v`, tail `exp(−(v/b²) h(b ε / v))` for `ε ≥ 0`; MeansMajorizationAndDiscreteInequalities Layer 4.1, README line 518 and `Suggested.lean` line 261 there).
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (10 warnings, one per theorem); the diff changes one docstring and no statement, so the elaborated signatures and the one-tactic probe stand as in the previous review.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no file changed outside the folder.
- Pull request's text: read against this head; one omission (C02), no sentence contradicted.

Overlap check: read ApproximationGuarantees, MeansMajorizationAndDiscreteInequalities, PoissonApproximation (and EntropyMethodAndProductConcentration 1.2); weak majorization is owned by MeansMajorizationAndDiscreteInequalities and copied; the upper tail of 1.1 for `p > 0` is a case of EntropyMethodAndProductConcentration 1.2, now named in the scope section; 3.1 is owned here.

Source independence: changed passages only: 3 changed passages (the convention, the scope item, one docstring), none of which cites or paraphrases a source text; no source was reopened this round; largest share Azar–Broder–Karlin–Upfal, 9 of 19 locators; no layer added, removed or reordered, so the comparison of contents stands as in the previous review: independent.

Research link: Layer 4 is the theorem of Azar, Broder, Karlin and Upfal (1999) on greedy `d`-choice allocation, the base of the later work on asymmetric and heavily loaded allocation the README's scope names; Layer 3 is Erdős–Rényi (1961); 2.3 is Raab–Steger (1998). Rests on the README and the sources read.

## Not verifiable

- The paragraph "Prior formalization" of the README and the description's statements about public Lean repositories at given commits: the repositories were not read (unchanged since the previous review).

## Source issues

- none

(No source was read this round; the three issues recorded by the previous review stand.)

## For the human reviewers

- Scope: the headline results are algorithm-analysis probability (SIAM J. Comput. 1999; RANDOM 1998; a 1961 note of Erdős and Rényi). Whether this is within the project's research mathematics is yours to decide.
- Licence: the README's claims about public Lean repositories (the paragraph "Prior formalization"), and that nothing is taken from them, were not checked against those repositories.
