Triage (claude) of REPORT-FloatingPointArithmetic~1 at 2959c83
Verdict: confirmed

## Evidence

**What the roadmap asserts.** At `2959c83` the item "Kahan's compensated summation" of §6.3 of
`TauCetiRoadmap/FloatingPointArithmetic/README.md` is unchanged from the revision the reporter
read. It asserts an absolute constant `C`, quantified before the format and the data, such that
for every format, every round-to-nearest function (any tie rule: the "Tie rule" paragraph of
§6.3 says so explicitly), terms in `numbers`, no overflow and `n u ≤ 1/2`, the computed sum is
`∑ (1 + μᵢ) xᵢ` with `|μᵢ| ≤ 2u + C n u²`, hence `|Ŝ - S| ≤ (2u + C n u²) ∑ |xᵢ|`.
`TauCetiRoadmap/FloatingPointArithmetic/Suggested.lean` pins exactly this as
`exists_kahanSum_eq_sum_mul`: `∃ C, ∀ F rnd xs, F.IsRoundToNearest rnd → …`, where
`IsRoundToNearest rnd` only says that `rnd x` is a number of the format at least as close to `x`
as any other, so the value at a midpoint is free, and `kahanStep` is
`y = rnd (x + e)`, `t = rnd (s + y)`, `e' = rnd (rnd (s - t) + y)`.

**The statement is false; checked by hand.** Radix 2, precision `p ≥ 4`, exponent range wide
enough that nothing overflows or underflows, `P = 2^(p-1)`, `u = 2^(-p) = 1/(2P)`. Terms
`P + 1, 2P + 2, 4P, P - 4` (all numbers of the format; all positive). Kahan's recursion from
`s = e = 0`:

1. `x = P + 1`: every operation exact; `s = P + 1`, `e = 0`.
2. `x = 2P + 2`: `y = 2P + 2`; `s + y = 3P + 3` is a midpoint (spacing 2 on `[2P, 4P)`), take
   `t = 3P + 2`; `s - t = -(2P + 1)` is a midpoint, take `-2P`; `e = -2P + (2P + 2) = 2`.
3. `x = 4P`: `x + e = 4P + 2` is a midpoint (spacing 4 on `[4P, 8P)`), take `y = 4P + 4`;
   `s + y = 7P + 6` is a midpoint, take `t = 7P + 4`; `s - t = -(4P + 2)` is a midpoint, take
   `-4P`; `e = -4P + (4P + 4) = 4`.
4. `x = P - 4`: `y = P`; `s + y = 8P + 4` is a midpoint (spacing 8 on `[8P, 16P)`), take
   `t = 8P + 8`.

The six midpoints `3P + 3`, `-(2P + 1)`, `4P + 2`, `7P + 6`, `-(4P + 2)`, `8P + 4` are distinct
reals, so one round-to-nearest function makes all six choices. The result is `8P + 8`, the exact
sum is `8P - 1`, the error is `9`, and `u ∑ |xᵢ| = (8P - 1)/(2P) < 4`. So the error exceeds
`2u ∑ |xᵢ|` by more than `1`, while `C n u² ∑ |xᵢ| < 16 C u → 0` as `p → ∞` with `n = 4` fixed
(and `n u ≤ 1/2`). Hence no absolute `C` satisfies the second conjunct of the pin, and since the
first conjunct implies the second, neither holds. The first-order loss is the rounding of
`s - t` in steps 2 and 3, which the item's proof route treats as exact.

**Checked by exact computation.** A script of mine (exact rationals, radix 2, every choice at
every midpoint explored) confirms the reporter's instance: `p = 12`, terms
`2049, 4098, 8192, 16384, 32768, 2032`, sum `65523`, worst reachable result `65568`, error `45`
against `2u ∑ |xᵢ| = 31.99…`. For the family `P + 1, 2P + 2, 4P, …, 2^k · 2P, P - 2^(k+1)`
(`k + 3` terms) it gives worst error `3 (2^(k+1) - 1)` for `k = 1, …, 4` and
`p = 8, 12, 16, 24, 53`, with ratio to `u ∑ |xᵢ|` equal to `2.25, 2.625, 2.8125, 2.906`
independently of `p`; the constant `C` that the stated bound would need grows like `2^p`
(`256`, `4096`, `1.0e6`, `5.6e14` for `k = 1`). The family is my reconstruction from the one
instance in the report; it reproduces the reporter's formula.

**Parts of §6.3 that the counterexample also contradicts.**
- The summary line of the README ("Kahan's compensated summation (`2u + O(nu²)`)").
- The "Tie rule" paragraph: "The three statements here take any tie rule" is false for Kahan's
  with the constant `2`.
- Checks, first bullet: the largest ratio `1.65` to `u ∑ |xᵢ|` "with the tie rules even, away,
  toward zero, down, up and an arbitrary one" is what a random sample found, not a bound; the
  four-term instance above scaled to `(2, 6)` (`33, 66, 128, 28`) has ratio `2.25` under a
  round-to-nearest function with a data-dependent tie rule.
- Checks, negative control: "The rounding of `s - t`, exact under correct rounding in the cases
  that matter, carries the extra `u`" — `s - t` is not exact under correct rounding in steps 2
  and 3 above, and that is where the extra `u` comes from.
- The paragraph on the related Lean library that withholds credit because "its Kahan bound
  assumes only the standard model, which the negative control of 6.3 refutes": the negative
  control shows the coefficient `2` fails under the standard model alone; it reaches `3` there
  (the roadmap's own `x = (1, 1, 0)` example), which is the coefficient that is in fact true.
  Whether that library's bound has coefficient `2` or `3` I did not check; the sentence needs
  re-reading by whoever corrects the roadmap.

**What I take from the reporter, read as data.** The merged Tau Ceti commit
`9f95db1aacb61840f4eecef3a452099329488ac4` (newer than the pin; the pinned Tau Ceti has no
`kahanSum`). I read the statements, not the proofs, in
`TauCeti/NumericalAnalysis/FloatingPoint/KahanSum/ErrorBound.lean` and `…/KahanSum/Sharpness.lean`
at that commit; neither file contains `sorry`:
- `abs_kahanSum_sub_sum_le` and `exists_kahanSum_eq_sum_mul`: under the roadmap's hypotheses
  (`IsRoundToNearest`, terms in `numbers`, the four exact results of every step bounded by
  `maxFinite`, `n u ≤ 1/2`), error at most `(3u + 36 n u²) ∑ |xᵢ|`, and `|μᵢ| ≤ 3u + 36 n u²`.
- `abs_kahanSum_sub_sum_le_of_sub_mem_numbers`: the coefficient `2` (with `36 n u²`) when every
  `s - t` is a number of the format.
- `exists_lt_abs_kahanSum_sub_sum`: for every `c < 3` and every `C` a binary format, a
  round-to-nearest function and nonnegative terms with error above `(c u + C n u²) ∑ |xᵢ|`.

That the constant `3` with `C = 36` is true rests on that merged, CI-checked proof; I did not
re-derive it. It is consistent with the family above (ratios increase to `3` and stay below it)
and with a sample of mine (binary, `p = 4, 5, 6`, 40000 random lists of 2 to 6 terms each, every
midpoint choice explored): no ratio to `u ∑ |xᵢ|` above `3`; random data alone reached only
`1.89` at `p = 6` (`1.52` with ties to even), which is why the roadmap's Checks missed the
failure.

**Not settled by anything I read.** Whether `2u + C n u²` holds for a fixed tie rule such as
ties to even. The counterexample's choices are not ties to even (`3P + 3 ↦ 3P + 2` has an odd
integral significand), the commit proves nothing either way, and [H, (4.8), p. 93] and
[M, (5.14), p. 180] state `2u + O(nu²)` without a proof that covers the roadmap's setting. The
correction below therefore does not assert it.

## Correction

Layer 6, §6.3, in `TauCetiRoadmap/FloatingPointArithmetic/README.md` and
`TauCetiRoadmap/FloatingPointArithmetic/Suggested.lean`:

1. **Item "Kahan's compensated summation" (`exists_kahanSum_eq_sum_mul`), README and pin.**
   Restate with first-order coefficient `3`: there is an absolute constant `C` (quantified
   before the format and the data, as now; `C = 36` works) such that, with correct rounding to
   nearest in any format under any tie rule, terms in `numbers`, no overflow and `n u ≤ 1/2`,
   the computed sum is `∑ (1 + μᵢ) xᵢ` with `|μᵢ| ≤ 3u + C n u²`, hence
   `|Ŝ - S| ≤ (3u + C n u²) ∑ |xᵢ|`. In `Suggested.lean` replace both occurrences of
   `2 * F.unitRoundoff .nearest` in the statement, and the docstring, accordingly. The citations
   [H, (4.8), (4.9)] and [M, (5.14)] should be kept as the source of the analysis with a remark
   that they state the coefficient `2`, which holds when every subtraction `s - t` is exact and
   fails in general for an arbitrary tie rule.
2. **Add the two statements that make the item precise** (same section):
   the coefficient `2` under the extra hypothesis that `s - t` is a number of the format at
   every step; and sharpness of `3`: for every `c < 3` and every `C` there are a binary format,
   a round-to-nearest function and nonnegative terms of the format, with `n u ≤ 1/2` and no
   overflow, whose error exceeds `(c u + C n u²) ∑ |xᵢ|`. State explicitly that the optimal
   coefficient for a fixed tie rule (ties to even, ties away) is not claimed.
3. **Summary line of the README**: "Kahan's compensated summation (`3u + O(nu²)`)".
4. **"Tie rule" paragraph**: keep "any tie rule" for the three statements, but say that for
   Kahan's algorithm this costs the coefficient `3` in place of the sources' `2`.
5. **Checks of §6.3**: restate the first bullet so that the sampled ratios are not read as
   support for `2u` under every tie rule, and add the negative control
   `P + 1, 2P + 2, 4P, P - 4` (`P = 2^(p-1)`, binary, tie choices as in the Evidence: error `9`
   against `u ∑ |xᵢ| < 4`; in `(2, 6)`: `33, 66, 128, 28`, result `264` for the sum `255`).
   In the standard-model negative control, replace "exact under correct rounding in the cases
   that matter" by the fact: `s - t` need not be exact under correct rounding, and its rounding
   is the source of the third `u`.
6. **Paragraph on the related Lean library's Kahan bound**: re-check the reason given for not
   crediting it against the corrected coefficient; the standard-model negative control refutes
   the coefficient `2` only.

No other item of Layer 6 is affected: the cascaded and Priest statements do not use the Kahan
bound.
