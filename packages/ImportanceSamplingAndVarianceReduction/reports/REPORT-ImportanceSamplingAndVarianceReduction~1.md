Triage (claude) of REPORT-ImportanceSamplingAndVarianceReduction~1 at e868949
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/ImportanceSamplingAndVarianceReduction/README.md`
is unchanged between `a94bb031c460` and `e868949`. In section 5.3, `sq_sum_le_variance_stratifiedEstimator`
assumes `∑_h n h = N` and "every `n h ≥ 1`", and the second item of **Checks** reads
"`n h ≥ 1` is needed", with the example `ω = (1/2, 1/2)`, `σ = (1, 1)`, `n = (0, N)`.
`TauCetiRoadmap/ImportanceSamplingAndVarianceReduction/Suggested.lean` pins the same hypothesis as
`hn : ∀ h, 1 ≤ n h` in `integral_variance_stratifiedEstimator` and in
`sq_sum_le_variance_stratifiedEstimator`.

**The theorems are true as stated; the remark is imprecise.** No theorem of 5.1–5.3 is false, and
the example in the check is correct: the variance is `(1/4)·1/N = 1/(4N)` and the bound is
`(1/2 + 1/2)²/N = 1/N`, so the hypothesis cannot simply be deleted. What is wrong is the
claim that the hypothesis `n h ≥ 1` (for every `h`) is the one needed. A strictly weaker
condition suffices, and the example only shows failure for a stratum with `ω_h σ_h ≠ 0`. This is
the "right in substance but imprecise" case, and the stronger hypothesis also runs against the
generality principle (it excludes allocations that leave a zero-variance stratum empty, which
Neyman's own allocation `n_h ∝ ω_h σ_h` does).

**Checked by hand.** Write `a_h = ω_h σ_h ≥ 0`, `N = ∑_h n h`, and use the variance formula of 5.1,
`V = ∑_h a_h²/n_h`, where a term with `n h = 0` is `0` (real division by zero; it is also the true
value, since the estimator's summand for an empty stratum is `0`).

- *Bound under `a_h ≠ 0 → n h ≠ 0`.* Let `S = {h : n h ≠ 0}`. Then `∑_S a_h = ∑_h a_h` and
  `∑_S n h = N`. If `S` is empty every `a_h = 0` and both sides are `0`. Otherwise Cauchy–Schwarz
  with positive weights on `S` gives `(∑_h a_h)²/N ≤ ∑_S a_h²/n_h = V`.
- *Equality case under the same condition.* Equality in Cauchy–Schwarz on `S` holds iff
  `a_h = c · n h` on `S`; off `S` both sides are `0`, so `a_h = c · n h` for all `h`, with
  `c N = ∑_k a_k`, that is `n_h ∑_k a_k = N a_h` for every `h`. So equality holds iff the
  allocation is Neyman's.
- *The condition cannot be dropped, and is not pointwise necessary.* `a = (1/2, 1/2)`, `n = (0, N)`
  violates the bound (above). With `a = (1, 2, 2)`, `n = (0, 1, 4)`: `V = 4 + 1 = 5` and the bound
  is `25/5 = 5`, so equality holds for an allocation that is not Neyman's (`0 · 5 ≠ 5 · 1`); the
  "iff" needs the condition.
- *The one-directional equality in the roadmap needs no condition on `n`.* If
  `n_h ∑_k a_k = N a_h` for all `h` and `N ≠ 0`, then `n h = 0` forces `a_h = 0`; if `N = 0` both
  sides are `0`.
- *5.1, mean.* The summand of stratum `h` has mean `ω_h μ_h` if `n h ≠ 0` and `0` if `n h = 0`, so
  the mean is `∫ f dQ = ∑_h ω_h μ_h` as soon as `ω_h ≠ 0 → n h ≠ 0`.
- *5.1, variance.* For `n h = 0` the summand is `0` and the term `ω_h² σ_h²/n_h` is `0`; no
  condition on `n` is needed.
- *5.1, laws.* `hX : ∀ k, HasLaw (X k) (Q[|s ⁻¹' {k.1}]) P` in `Suggested.lean` ranges over all
  of `ι × ℕ`, so it forces every stratum to have positive probability (the README says so). Only
  the points with `j < n h` enter `stratifiedEstimator`, so the laws and the independence are
  needed only there; the variance of a sum needs only pairwise independence of the points used.

**Declarations read (as data).** The names in the report are not in the pinned Tau Ceti (no
`stratifiedEstimator` there). I read `TauCeti/Probability/MonteCarlo/Stratified.lean` at the
merge commit `5f72604` of TauCetiProject/TauCeti#69040. There
`MeasureTheory.Measure.sq_sum_le_variance_stratifiedEstimator` and
`MeasureTheory.Measure.variance_stratifiedEstimator_eq_sq_sum_iff` are stated under a section
hypothesis `hn` used as "`ω_h σ_h ≠ 0 → n h ≠ 0`", with `hX` restricted to `k.2 < n k.1`, pairwise
independence on `{k | k.2 < n k.1}`, and `N` replaced by `∑ h, n h`; the second is an "iff".
`integral_stratifiedEstimator` assumes `stratumWeight ≠ 0 → n h ≠ 0`, and
`variance_stratifiedEstimator` has no hypothesis on `n`. These agree with the hand computations
above. From the reporter I take only the pointer to these declarations; the mathematics is
checked independently.

## Correction

All in Layer 5 of `TauCetiRoadmap/ImportanceSamplingAndVarianceReduction/README.md`, with the
matching hypotheses in `TauCetiRoadmap/ImportanceSamplingAndVarianceReduction/Suggested.lean`.
No item is deleted; each is restated.

- **5.3, statement of `sq_sum_le_variance_stratifiedEstimator`.** Replace "every `n h ≥ 1`" by:
  every stratum with `ω_h σ_h ≠ 0` has `n h ≠ 0`. Under this hypothesis the variance is at least
  `(∑_h ω_h σ_h)²/N`, with equality if and only if `n_h ∑_k ω_k σ_k = N ω_h σ_h` for every `h`
  (the "if" direction holds with no condition on `n`). In `Suggested.lean`, `hn : ∀ h, 1 ≤ n h`
  becomes `hn : ∀ h, stratumWeight Q s h * √(variance f (Q[|s ⁻¹' {h}])) ≠ 0 → n h ≠ 0`.
- **5.3, Checks, second item.** Restate as: a stratum with `ω_h σ_h ≠ 0` must receive a point: two
  strata with `ω = (1/2, 1/2)`, `σ = (1, 1)` and `n = (0, N)` give variance `1/(4N)` against the
  bound `1/N`; a stratum with `ω_h σ_h = 0` contributes `0` to both sides and may be left empty.
  A further check for the equality case: `ω_h σ_h = (1, 2, 2)`, `n = (0, 1, 4)` attains the bound
  `5` without being Neyman's allocation, so the "only if" needs the hypothesis.
- **5.1, statement of `integral_variance_stratifiedEstimator`.** The mean `∫ f dQ` needs only
  `ω_h ≠ 0 → n h ≠ 0`; the variance formula `∑_h ω_h² σ_h²/n_h` holds for every `n`, a stratum
  with `n h = 0` contributing `0`. In `Suggested.lean`, `hn : ∀ h, 1 ≤ n h` becomes
  `hn : ∀ h, stratumWeight Q s h ≠ 0 → n h ≠ 0` (needed for the first conjunct only).
- **5.1, setup paragraph and `hX`, `hindep` (also used in 5.2 and 5.3).** Ask for the conditional
  law of stratum `h` only for the points used, `X (h, j)` with `j < n h`, and for independence only
  among those points (pairwise suffices for 5.1–5.3). The sentence that the hypotheses force every
  stratum to have positive probability then becomes: a stratum of probability `0` has the zero
  measure as conditional law, so it can receive no point, and it need not, since its weight is `0`.
- **5.1, Checks, third item.** Restate as: `n h = 0` for a stratum with `ω_h ≠ 0` drops the stratum
  and biases the estimate by `ω_h μ_h`.
