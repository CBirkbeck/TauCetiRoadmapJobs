Triage (claude) of REPORT-SpecialFunctionsGamma~1 at ad6fdf3
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/SpecialFunctionsGamma/README.md` §3.1 (Layer 3, first
bullet) states DLMF 5.9.1: for real `μ > 0`, `Re ν > 0`, `Re z > 0`,
`∫₀^∞ exp(−z t^μ) t^{ν−1} dt = μ⁻¹ Γ(ν/μ) z^{−ν/μ}`, and pins the library name
`Complex.integral_exp_neg_mul_rpow` for it. `TauCetiRoadmap/SpecialFunctionsGamma/Suggested.lean`
states the same theorem under that name (the "README 3.1; DLMF 5.9.1" declaration of its Layer 3
section), over `Ioi (0 : ℝ)` with integrand `exp (-z * (t : ℂ) ^ (μ : ℂ)) * (t : ℂ) ^ (ν - 1)`.

Checked myself.

- The pinned Mathlib already declares the root-level name `Complex.integral_exp_neg_mul_rpow` in
  `Mathlib/MeasureTheory/Integral/Gamma.lean`: for real `p ≥ 1`, `b > 0`,
  `∫ x : ℂ, rexp (-b * ‖x‖ ^ p) = π * b ^ (-2 / p) * Real.Gamma (2 / p + 1)`. That is an area
  integral over the complex plane, a different theorem from DLMF 5.9.1 (a half-line integral with
  complex `ν`, `z`). It is in use at the pin (`Mathlib/NumberTheory/NumberField/CanonicalEmbedding/ConvexBody.lean`),
  and several pinned Tau Ceti files import that Mathlib module, so the two could not coexist.
- `Suggested.lean` does not expose the clash: its declarations sit inside
  `namespace TauCetiRoadmap.SpecialFunctionsGamma`, so the pinned statement elaborates as
  `TauCetiRoadmap.SpecialFunctionsGamma.Complex.integral_exp_neg_mul_rpow`, although the file
  imports all of Mathlib. The file's header says the library names are the un-prefixed ones, so the
  name a Tau Ceti worker must use is exactly the one Mathlib owns. The pin is therefore not
  provable under its name; the mathematics of the statement is not in question.
- The replacement name `Complex.integral_Ioi_exp_neg_mul_rpow` occurs nowhere in the pinned Mathlib
  or pinned Tau Ceti (source grep), so it is free.
- In the diff of TauCeti#59641 (read as data), the new file
  `TauCeti/Analysis/SpecialFunctions/Gamma/EulerIntegralForms.lean` declares
  `Complex.integral_Ioi_exp_neg_mul_rpow` with binders, hypotheses and conclusion identical to the
  roadmap's pinned statement (`{μ : ℝ} (hμ : 0 < μ) {ν z : ℂ} (hν : 0 < ν.re) (hz : 0 < z.re)`,
  same integral, same right-hand side), proved from `mellin_comp_rpow` and the complex-rate Gamma
  integral. Only the name differs.
- `TauCetiRoadmap/SpecialFunctionsGamma/PROGRESS.md` on main already links the scaled Euler integral
  under the name `Complex.integral_Ioi_exp_neg_mul_rpow`; only `README.md` and `Suggested.lean`
  still carry the old name.

Taken from the reporter: only that the PR was merged (the board gives the commit `17b168c`); the
name clash and the identity of the statements I verified as above.

## Correction

A rename only; the statement of DLMF 5.9.1 and its hypotheses are unchanged and the item stays.

- `TauCetiRoadmap/SpecialFunctionsGamma/README.md`, Layer 3, §3.1, first bullet: pin
  `Complex.integral_Ioi_exp_neg_mul_rpow` in place of `Complex.integral_exp_neg_mul_rpow`.
- `TauCetiRoadmap/SpecialFunctionsGamma/Suggested.lean`, Layer 3, the "README 3.1; DLMF 5.9.1"
  theorem: rename it to `Complex.integral_Ioi_exp_neg_mul_rpow`, statement unchanged, so the
  acceptance test matches the name the library can carry.

The next bullet's name `Complex.integral_abs_cpow_mul_exp_neg_sq` (DLMF 5.9.3) is not affected: it
has no counterpart in the pinned Mathlib and the PR uses it as pinned.
