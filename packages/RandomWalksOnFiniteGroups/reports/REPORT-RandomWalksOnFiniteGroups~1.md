Triage (claude) of REPORT-RandomWalksOnFiniteGroups~1 at 8addeac
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/RandomWalksOnFiniteGroups/README.md`, Layer 3, §3.3
(*The lower bound*), first bullet of "two inputs proved here" (lines 300–302; the file is unchanged
between `71a3330c7179` and `8addeac`):

> for probability measures `μ`, `ν` on a finite set, a real function `f`, `r > 0` and
> `σ⋆² = max(Var_μ f, Var_ν f)`, if `|E_μ f − E_ν f| ≥ r σ⋆` then `‖μ − ν‖ ≥ 1 − 8/r²`

By the Conventions of the same README, `‖μ − ν‖` is `tvDist μ ν / 2`, with values in `[0, 1]`.
The item is an intermediate result that §3.3 says is proved in the roadmap. It is not pinned in
`TauCetiRoadmap/RandomWalksOnFiniteGroups/Suggested.lean` (no statement there mentions a variance
or the constant `8/r²`).

**Counterexample, checked by hand.** Take any nonempty finite set, `μ = ν` any probability
measure, `f` constant and `r = 4`. Then `Var_μ f = Var_ν f = 0`, so `σ⋆ = 0`; the hypothesis is
`|E_μ f − E_ν f| = 0 ≥ 4 · 0 = 0`, true; `r > 0` holds; the conclusion is
`‖μ − ν‖ = 0 ≥ 1 − 8/16 = 1/2`, false. Any `r > √8` works. Every hypothesis the item lists is
satisfied, so the item is false as written.

**Extent of the failure.** With `r > 0`, equal means force `σ⋆ = 0` in the hypothesis, and then
the hypothesis is vacuous while the conclusion is not. That is the only failing case:

- If the means differ and `σ⋆ = 0`, `f` is almost surely equal to `E_μ f` under `μ` and to
  `E_ν f` under `ν`; the set `{f = E_μ f}` has `μ`-mass 1 and `ν`-mass 0, so `‖μ − ν‖ = 1`.
- If `σ⋆ > 0`, let `B = {|f − E_μ f| < r σ⋆/2}`. Chebyshev gives `μ(B) ≥ 1 − 4/r²`. On `B`,
  `|f − E_ν f| > r σ⋆/2`, so Chebyshev gives `ν(B) ≤ 4/r²`. Hence
  `‖μ − ν‖ ≥ μ(B) − ν(B) ≥ 1 − 8/r²`. (Here the means differ automatically.)

So the statement is true exactly after adding `E_μ f ≠ E_ν f`.

**The use in §3.3 is unaffected.** The bound is applied to the Hamming weight with
`E_π W = n/2`, `E W(X_t) = (n/2)(1 + (1 − 1/n)^t)`, in the case `n ≥ 2` (the README reduces to
that case), where `(1 − 1/n)^t > 0` and the means differ; also `Var_π W = n/4 > 0`. The target
`le_tvToStationary_hypercubeWalk` and its statement in `Suggested.lean` need no change. §4.3
cites Markov's and Chebyshev's inequalities directly, not this item.

**From the reporter (read as data).** The commit `05a051a2` linked in the issue adds
`MeasureTheory.one_sub_four_mul_variance_add_div_sq_le_tvDist_div_two`, whose statement I read in
the diff: for probability measures `μ`, `ν`, `f` square-integrable under both and
`μ[f] ≠ ν[f]`, `1 − 4 (Var[f; μ] + Var[f; ν]) / (μ[f] − ν[f])² ≤ tvDist μ ν / 2`. It carries the
hypothesis that the means differ, consistent with the analysis above, and implies the corrected
item below (`Var_μ f + Var_ν f ≤ 2σ⋆²` and `(E_μ f − E_ν f)² ≥ r² σ⋆²`; when `σ⋆ = 0` its left
side is `1`). I did not elaborate it; the verdict rests on the hand counterexample and proof.

**Not checked.** Levin–Peres, Proposition 7.9, p. 93 was not reread (no extraction of it is in
the checkout). The verdict does not depend on it: the roadmap's own statement is false whether or
not the source words it the same way, and the corrected statement is proved above without it.

## Correction

`TauCetiRoadmap/RandomWalksOnFiniteGroups/README.md`, Layer 3, §3.3, first input (the
distinguishing-statistic bound): add the hypothesis that the two means differ. The item should
read, in substance:

- the distinguishing-statistic bound: for probability measures `μ`, `ν` on a finite set, a real
  function `f` with `E_μ f ≠ E_ν f`, `r > 0` and `σ⋆² = max(Var_μ f, Var_ν f)`, if
  `|E_μ f − E_ν f| ≥ r σ⋆` then `‖μ − ν‖ ≥ 1 − 8/r²` (same locator), with a note that the
  hypothesis on the means is needed: for `μ = ν`, `f` constant and `r = 4` the inequality on the
  means reads `0 ≥ 0` and the conclusion `0 ≥ 1/2`.

An equivalent form without `r`, which is the one now proved in Tau Ceti, may be stated instead or
alongside: if `E_μ f ≠ E_ν f` then
`‖μ − ν‖ ≥ 1 − 4 (Var_μ f + Var_ν f) / (E_μ f − E_ν f)²`.

Nothing else changes: the second input of §3.3, the application to the Hamming weight, the
checks, the target `le_tvToStationary_hypercubeWalk`, §4.3, and `Suggested.lean` stay as they
are. The line in `TauCetiRoadmap/RandomWalksOnFiniteGroups/STATUS.md` that names the bound
(`‖μ − ν‖ ≥ 1 − 8/r²`) gives no hypotheses and needs no correction on this account.
