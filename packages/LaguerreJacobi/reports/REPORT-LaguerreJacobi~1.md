Triage (claude) of REPORT-LaguerreJacobi~1 at 52e73cb
Verdict: confirmed

## Evidence

**The statement in place.** `TauCetiRoadmap/LaguerreJacobi/Suggested.lean`, Layer 6, lines 385–388:

```lean
theorem integral_jacobi_zero_zero_mul_jacobi_zero_zero (m n : ℕ) :
    ∫ x in (-1 : ℝ)..1, (jacobi (0 : ℝ) 0 m).eval x * (jacobi (0 : ℝ) 0 n).eval x =
      if m = n then 2 / (2 * n + 1) else 0 :=
```

The file is unchanged between the commit the reporter read (`1268013354e3`) and main (`52e73cb`);
only `metadata.toml` of the roadmap differs.

**What the Lean statement asserts (my own reading of the elaboration; I did not run Lean, since
this brief gives no Lean command).** The right-hand side is an `if … then … else`, which is an
ordinary application and not part of the arithmetic-operator tree of the `=`. It is therefore
elaborated on its own, before the type `ℝ` of the left-hand side reaches it. Inside the `then`
branch the only typed atom is `n : ℕ`, the numerals `2`, `2`, `1` have no type of their own, so the
branch is `2 / (2 * n + 1) : ℕ` with truncating natural division, and the whole `if` is a natural
number that is then cast to `ℝ`. The statement is thus
`∫ … = ((if m = n then 2 / (2 * n + 1) else 0 : ℕ) : ℝ)`.

**Counterexample, worked by hand.** For every `n ≥ 1`, `2 < 2n + 1`, so the natural quotient is `0`
and the statement asserts `∫₋₁¹ Pₙ² = 0`. At `m = n = 1`: `jacobi 0 0 1 = X` (consistent with the
check of README §6.1, `(jacobi 0 0 1).comp (1 - 2X) = 1 - 2X`), and `∫₋₁¹ x² dx = 2/3 ≠ 0`. The
statement is false at `(1, 1)`, and at every `m = n ≥ 1`, since the integral of the square of a
nonzero polynomial is positive. Only `m = n = 0` (`2 / 1 = 2`) and `m ≠ n` are right.

**The roadmap's own intent is the real quotient.** The docstring of the theorem, the Summary of
`TauCetiRoadmap/LaguerreJacobi/README.md` (line 33), §4.3 (`jacobiNormSq 0 0 n = 2/(2n+1)`, values
`2, 2/3, 2/5, 2/7`) and §6.1 all state `2/(2n+1)` as a real number. The README is right; only the
Lean pin is wrong. This is a false statement, not a convention the roadmap may choose.

**The same defect in the next theorem of the file.** Lines 400–403,
`integral_shiftedLegendre_mul_shiftedLegendre`, have `if m = n then 1 / (2 * n + 1) else 0` with the
same natural division: for `n ≥ 1` the pin asserts `0`, whereas `shiftedLegendre 1 = 1 - 2X` and
`∫₀¹ (1 - 2x)² dx = 1/3` (the README §6.1 check itself). The reporter's account names both; the
job's anchor names only the first. Both need the correction.

**Other pins of the file that I checked and that are not affected.** In
`integral_laguerre_mul_laguerre_laguerreMeasure` (`Real.Gamma (n + α + 1) / n.factorial`),
`jacobiNormSq` (`2 ^ (α + β + 1) / (2 * n + α + β + 1) * …`), `integral_gegenbauer_mul_gegenbauer`
and the Hilbert-basis pins, each quotient contains a real atom (`Real.Gamma …`, `α`, `lam`,
`Real.pi`), so the division is real.

**From the reporter (data, read in the merged commit `98a03ec` of `TauCetiProject/TauCeti`, pull
request 64932).** `TauCeti/Analysis/SpecialFunctions/Legendre/Orthogonality.lean` there states both
theorems under the roadmap's names with diagonal branches `2 / (2 * (n : ℝ) + 1)` and
`1 / (2 * (n : ℝ) + 1)`, and the examples file uses the values `1, 1/3, 1/5, 1/7`. These
declarations are newer than the pinned Tau Ceti (the pin has neither name). I take from it only
that the corrected statements were accepted there; the verdict rests on the counterexample above.

## Correction

Layer 6, `TauCetiRoadmap/LaguerreJacobi/Suggested.lean`, two items restated (names, hypotheses and
left-hand sides unchanged; only the degree is cast to `ℝ` before the division):

- `Polynomial.integral_jacobi_zero_zero_mul_jacobi_zero_zero (m n : ℕ)`: the right-hand side
  becomes `if m = n then 2 / (2 * (n : ℝ) + 1) else 0`.
- `Polynomial.integral_shiftedLegendre_mul_shiftedLegendre (m n : ℕ)`: the right-hand side becomes
  `if m = n then 1 / (2 * (n : ℝ) + 1) else 0`.

`TauCetiRoadmap/LaguerreJacobi/README.md` (Summary, §4.3, §6.1) already states the real values
`2/(2n+1)` and `1/(2n+1)` and needs no change; a clause in §6.1 that the quotient is taken in `ℝ`
would prevent a recurrence.
