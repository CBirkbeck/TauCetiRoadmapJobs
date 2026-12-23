Triage (claude) of REPORT-MatrixFunctionsAndMatrixEquations~1 at 570f774
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/MatrixFunctionsAndMatrixEquations/README.md` §4.2
(line 441, unchanged between `c73f8cfa7464` and `570f774`: only `PROGRESS.md` and `STATUS.md`
differ) lists `logOneAdd` among the names the layer is to define, and describes it as "the series
log(1 + G) = Σ_(k≥1) (−1)^(k+1) Gᵏ/k". `TauCetiRoadmap/MatrixFunctionsAndMatrixEquations/Suggested.lean`
line 389 defines it in a complex Banach algebra 𝔸 as
`∑' k : ℕ, ((-1 : ℂ) ^ k / (k + 1 : ℂ)) • G ^ (k + 1)`, and the two §4.2 pins
`padeApprox_pow_eq_exp` (lines 410, 412) and `norm_padeBackwardError_le` (line 424) apply it to
`NormedSpace.exp (-X) * padeApprox m X - 1`. The §4.2 *Needs* line names `NormedSpace.exp`,
`spectralRadius`, `Ring.inverse` and the Gelfand formula, and no logarithm.

**What the pinned Mathlib has (read by me).** `Mathlib/Analysis/Normed/Algebra/Logarithm.lean` of
the pinned Mathlib defines `NormedSpace.log x` as the sum of `NormedSpace.logSeries ℚ 𝔸` at `x - 1`
(junk `0` without a ℚ-algebra structure), and proves
`NormedSpace.log_eq_tsum (𝕂) [CharZero 𝕂] : log = fun x ↦ ∑' n, ((-1) ^ (n + 1) / n : 𝕂) • (x - 1) ^ n`.
The same file has `Commute.log_right`/`log_left`, `log_one`, and the file's header lists
`exp (log x) = x` for `‖x - 1‖ < 1` and the power-series statement. `Suggested.lean` imports all of
Mathlib, so this declaration is in scope where `logOneAdd` is defined.

**The two are equal, unconditionally (checked by hand).** Take 𝕂 = ℂ and x = 1 + G. By
`log_eq_tsum ℂ`, `NormedSpace.log (1 + G) = ∑' n, f n` with `f n = ((-1)^(n+1) / n) • Gⁿ`.
- `f 0 = ((-1) / 0) • 1 = 0`, since division by zero is `0` in ℂ.
- `f (k + 1) = ((-1)^(k+2) / (k+1)) • G^(k+1) = ((-1)^k / (k+1)) • G^(k+1)`, which is the k-th term
  of `logOneAdd G` (the cast of `k + 1` is `(k : ℂ) + 1`).
- In a Hausdorff topological additive group, `f` is summable iff `k ↦ f (k + 1)` is. If both are
  summable, `∑' n, f n = f 0 + ∑' k, f (k + 1) = ∑' k, f (k + 1)`. If neither is, both `tsum`s are
  the junk `0`.
So `logOneAdd G = NormedSpace.log (1 + G)` for every `G`, with no convergence hypothesis, and
`logOneAdd (E - 1) = NormedSpace.log E` for `E = exp (-X) * padeApprox m X`. The pinned statements
are therefore equivalent to the ones with `NormedSpace.log`; nothing in them is false. The defect is
that the roadmap plans, under a new name, an object Mathlib already owns, and its pins and *Needs*
line do not name the Mathlib declaration. A roadmap builds on the pinned libraries and does not
re-plan what they have; the Lean file is to carry only the definitions the headline statements need,
and this one is not needed.

**No other owner of the name.** `logOneAdd` occurs nowhere in the pinned Tau Ceti (only the
unrelated `logOneAddExpGrad`/`logOneAddExpHess`); in the roadmap it occurs only at the five places
above.

**Taken from the reporter, read as data.** The merged commit linked in the issue adds
`TauCeti/Analysis/Normed/Algebra/Exponential/ScalingSquaring.lean`, where
`TauCeti.padeApprox_pow_eq_exp` has the hypothesis of the pin verbatim and the conclusion with
`log (exp (-X) * padeApprox m X)` (Mathlib's `NormedSpace.log`) in place of
`logOneAdd (exp (-X) * padeApprox m X - 1)`, and
`TauCeti/Analysis/Normed/Algebra/Logarithm/SpectralRadius.lean` with
`NormedSpace.exp_log_of_spectralRadius_sub_one_lt_one`. It defines no `logOneAdd`.
`TauCetiRoadmap/MatrixFunctionsAndMatrixEquations/STATUS.md` at `570f774` already records both
declarations as done, so the library and the pin now differ in exactly this name. I did not
elaborate the diff; the verdict rests on the Mathlib declaration and the hand computation above.

## Correction

Layer 4, §4.2 "Scaling and squaring", in both files. No item is deleted; the mathematics, the
hypotheses and the source locators stay as they are.

`TauCetiRoadmap/MatrixFunctionsAndMatrixEquations/README.md`:
- Item "The approximant in a Banach algebra": the list of names to define becomes `padeRadius`,
  `padeApprox`, `padeResidualCoeff`. The logarithm sentence should say that log is Mathlib's
  `NormedSpace.log`, whose value at 1 + G is the series Σ_(k≥1) (−1)^(k+1) Gᵏ/k
  [H08, (1.1), p. 2] (`NormedSpace.log_eq_tsum`), with junk value 0 where the series diverges; so
  log(1 + G) for G = e^(−X) r_m(X) − 1 is written `NormedSpace.log` of e^(−X) r_m(X).
- Items "Exactness for a perturbed argument" and "The backward error bound": unchanged in
  content; ΔA = 2ˢ log(1 + G) is read with that logarithm.
- *Needs* line of §4.2: add Mathlib `NormedSpace.log` (with `NormedSpace.log_eq_tsum`).

`TauCetiRoadmap/MatrixFunctionsAndMatrixEquations/Suggested.lean`:
- Remove the definition `logOneAdd` (line 389).
- `padeApprox_pow_eq_exp`: same hypothesis; in both conjuncts replace
  `logOneAdd (NormedSpace.exp (-((2 : ℂ) ^ s)⁻¹ • A) * padeApprox m (((2 : ℂ) ^ s)⁻¹ • A) - 1)` by
  `NormedSpace.log (NormedSpace.exp (-((2 : ℂ) ^ s)⁻¹ • A) * padeApprox m (((2 : ℂ) ^ s)⁻¹ • A))`.
  This is the statement the library now proves.
- `norm_padeBackwardError_le`: same hypothesis and first two conjuncts; in the third, the same
  replacement inside the norm, so that ΔA is
  `(2 : ℂ) ^ s • NormedSpace.log (NormedSpace.exp (-X) * padeApprox m X)` with X = 2⁻ˢ A.
