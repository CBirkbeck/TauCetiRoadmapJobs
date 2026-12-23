Triage (claude) of REPORT-LaguerreJacobi~2 at 612ea58
Verdict: confirmed

## Evidence

What the roadmap asserts. In `TauCetiRoadmap/LaguerreJacobi/Suggested.lean` (unchanged between the
commit the reporter read and main: the file has a single commit), Layer 6 pins

- `Polynomial.integral_shiftedLegendre_mul_shiftedLegendre (m n : ℕ)` (the anchor), with right-hand
  side `if m = n then 1 / (2 * n + 1) else 0`;
- `Polynomial.integral_jacobi_zero_zero_mul_jacobi_zero_zero (m n : ℕ)`, with right-hand side
  `if m = n then 2 / (2 * n + 1) else 0`.

In both, the left-hand side is a real interval integral and `n : ℕ`.

Checked myself.

- Elaboration. The `if … then … else …` is not an arithmetic node of the `=` elaboration tree: it is
  a leaf, elaborated without the expected type `ℝ`. Its branches contain only numerals and `n : ℕ`,
  so they are elaborated in `ℕ`, and the coercion to `ℝ` is inserted around the whole conditional.
  The pinned statements therefore read `((if m = n then 1 / (2 * n + 1) else 0 : ℕ) : ℝ)` and
  `((if m = n then 2 / (2 * n + 1) else 0 : ℕ) : ℝ)`, with truncating natural division. I did not
  run Lean (this brief gives no Lean command); this is the standard behaviour of the binary-relation
  elaborator, and it agrees with the reporter's account and with the merged Tau Ceti statements,
  which had to write `(n : ℝ)`.
- Counterexample by hand, `m = n = 1`. Mathlib's definition
  (`Mathlib/RingTheory/Polynomial/ShiftedLegendre.lean`, `Polynomial.shiftedLegendre`) gives
  `shiftedLegendre 1 = 1 - 2X` (terms `k = 0`: `1`; `k = 1`: `(-1)·1·2`). Then
  `∫₀¹ (1 - 2x)² dx = 1 - 2 + 4/3 = 1/3`, while the pinned right-hand side is `((1 / 3 : ℕ) : ℝ) = 0`.
  For the other pin, `jacobi 0 0 1 = X` (the README's own check in §6 at `n = 1`, and
  `jacobiNormSq 0 0 1 = 2/3` in its Layer 4 checks), `∫₋₁¹ x² dx = 2/3`, while the pinned right-hand
  side is `((2 / 3 : ℕ) : ℝ) = 0`. More generally the shifted pin is false for every `m = n ≥ 1`
  (`1 / (2n+1) = 0` in `ℕ`) and the unshifted pin for every `m = n ≥ 1` (`2 / (2n+1) = 0` in `ℕ`);
  both happen to be true at `n = 0`.
- The mathematics intended is right. The README states `∫₋₁¹ Pₘ Pₙ = δₘₙ 2/(2n+1)` and
  `∫₀¹ P̃ₘ P̃ₙ = δₘₙ/(2n+1)` (Layer 6, with DLMF Table 18.3.1 and 14.17.6), and the docstrings of both
  pins say the same. Only the Lean right-hand sides are wrong; the README needs no change.
- The other orthogonality pins of the file are not affected: in
  `integral_laguerre_mul_laguerre_laguerreMeasure` and `integral_gegenbauer_mul_gegenbauer` the
  branch contains a real leaf (`Real.Gamma …`, `Real.pi`), which forces the casts onto `n` and
  `n.factorial`; `integral_jacobi_mul_jacobi_jacobiMeasure` uses `jacobiNormSq α β n`.

Taken from the reporter (read as data). The merged Tau Ceti commit `98a03ec` (pull request 64932)
adds, in `TauCeti/Analysis/SpecialFunctions/Legendre/Orthogonality.lean`, both theorems under the
roadmap's names with the diagonal branches `2 / (2 * (n : ℝ) + 1)` and `1 / (2 * (n : ℝ) + 1)` and
complete proofs; I read the two statements in the commit's diff. They are newer than the pinned
Tau Ceti, which has neither name. The report's anchor names only the shifted theorem, but its
account covers both pins, and both are wrong in the same way.

## Correction

`TauCetiRoadmap/LaguerreJacobi/Suggested.lean`, Layer 6, two items restated (names, hypotheses,
left-hand sides and docstrings unchanged):

- `Polynomial.integral_jacobi_zero_zero_mul_jacobi_zero_zero`: the right-hand side becomes
  `if m = n then 2 / (2 * (n : ℝ) + 1) else 0`.
- `Polynomial.integral_shiftedLegendre_mul_shiftedLegendre`: the right-hand side becomes
  `if m = n then 1 / (2 * (n : ℝ) + 1) else 0`.

With the explicit cast the division is real and the statements say what the README's Layer 6
(Legendre orthogonality and its shifted form) already says in prose; `README.md` is unchanged. These
are the statements Tau Ceti merged under the same names, so the corrected pins match the library.
