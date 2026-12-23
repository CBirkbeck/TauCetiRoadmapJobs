Triage (claude) of REPORT-FirstOrderOptimization~1 at 9c95e31
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the second item of the **Checks** list of §6.2
(AdaGrad-Norm, Layer 6) in `TauCetiRoadmap/FirstOrderOptimization/README.md` (line 663 at
`9c95e31`; the text of §6.2 is unchanged from the commit the reporter read):

> `b₀` tiny: the first step `η/b₁ = η/√(b₀² + ‖∇f x₀‖²)` is still at most `η/‖∇f x₀‖`.

The standing hypotheses of §6.2 are: `f` is `K`-smooth with `K : ℝ≥0` (Conventions), bounded
below by `m`, `η > 0`, `b₀ > 0`. Nothing in §6.2 or in the Conventions excludes `∇f x₀ = 0` or
`K = 0`, and the Conventions say step sizes are real numbers, so the quotients are real
quotients. `Suggested.lean` pins only `adaGradNorm_summable` for §6.2; it has no division by
`‖∇f x₀‖` or by `K` and is not affected.

**Checked by hand.**

- Second check (the anchor). With `g = ‖∇f x₀‖`: `b₁ = √(b₀² + g²) ≥ g ≥ 0`. If `g > 0` and
  `η ≥ 0` then `η/b₁ ≤ η/g`: true. If `g = 0` (for instance `x₀` a critical point, or `f = 0`,
  which the third check of the same list uses), then `b₁ = b₀` and the left side is
  `η/b₀ > 0`, while the right side is `η/0`: undefined as a real number, and `0` in Lean's
  real division, where the inequality `η/b₀ ≤ 0` is false. The check is true only with
  `∇f x₀ ≠ 0` added, or with the quotient read as `+∞`, which the roadmap's conventions do not
  say. So a hypothesis is missing, as reported. The reporter's second added hypothesis
  `0 ≤ η` is already implied by the standing `η > 0` of §6.2 and is not missing.
- First check (same list, named in the reporter's account, not the anchor). "Steps at most
  `1/K`" with `b₀ ≥ ηK`: for `K > 0`, `b_{k+1} ≥ b_k ≥ b₀ ≥ ηK` gives `η/b_{k+1} ≤ 1/K`: true.
  For `K = 0`, which `K : ℝ≥0` allows (`f x = K/2 x² = 0`), the step `η/b_{k+1}` is positive
  and `1/K` is undefined (`0` in Lean): the same defect. The division-free form
  `(η/b_{k+1}) · K ≤ 1` holds for all `K ≥ 0`, since `ηK ≤ b_k ≤ b_{k+1}` and `b_{k+1} > 0`.
  The sentence "After `k₀` the step is at most `1/K`" in the proof sketch of §6.2 has the same
  reading.

**Taken from the reporter, read as data.** The diff of TauCeti pull request #66599 adds
`adaGradNorm_div_mul_le_one` (`η * c ≤ b k → η / b (k + 1) * c ≤ 1`, no positivity of `c`),
`adaGradNorm_norm_le_succ` (`‖g k‖ ≤ b (k + 1)`) and `adaGradNorm_norm_sub_le`
(`0 ≤ η → ‖x (k + 1) - x k‖ ≤ η`). These are division-free forms of the two checks and agree
with the hand computation above. The quotient form with the hypothesis `∇f x₀ ≠ 0` that the
account mentions is not among the statements I found in that diff; the verdict does not depend
on it.

The defect is one of precision in two test items; the target `adaGradNorm_summable` and the
explicit bounds on `b_k` in §6.2 are unaffected (the bound `b_k ≤ max (ηK) (…)` contains no
division by `K` or by a gradient norm).

## Correction

Layer 6, §6.2 (AdaGrad-Norm), **Checks**, in
`TauCetiRoadmap/FirstOrderOptimization/README.md`. No item is deleted; two are restated.

- Second check (the anchor): state it without a division by the gradient norm, or with the
  hypothesis. Either: "`b₀` tiny: `‖∇f x₀‖ ≤ b₁ = √(b₀² + ‖∇f x₀‖²)`, so the first
  displacement satisfies `‖x₁ − x₀‖ = (η/b₁) ‖∇f x₀‖ ≤ η` whatever `b₀ > 0` is"; or: "`b₀`
  tiny and `∇f x₀ ≠ 0`: the first step `η/b₁` is still at most `η/‖∇f x₀‖`". The first form
  is preferable: it holds for every `x₀` and holds in general for step `k`
  (`‖x_{k+1} − x_k‖ ≤ η`).
- First check: "`f x = K/2 x²` with `b₀ ≥ ηK`: `k₀ = 0` and the iteration is gradient descent
  with steps `s_k = η/b_{k+1}` satisfying `s_k K ≤ 1`" (equivalently `s_k ≤ 1/K` when
  `K > 0`).
- Proof sketch of §6.2, same reading: "After `k₀` the step `η/b_{k+1}` satisfies
  `(η/b_{k+1}) K ≤ 1`" in place of "is at most `1/K`".

`Suggested.lean` needs no change.
