Triage (claude) of REPORT-PDE~8 at c8e6d01
Verdict: confirmed

## Evidence

**The statement in place.** `TauCetiRoadmap/PDE/README.md`, Layer 8, §8.1 "Dispersive kernels and
the time-pairing engine (X1.1)", first bullet of **Checks** (unchanged on main, line 3326). The
Conventions ("Signs and normalizations") fix Mathlib's Fourier transform, with the `2π` in the
exponent, so `Δ ↔ −4π²|ξ|²`. The check says that `exp(itΔ) ↔ exp(−4π²it|ξ|²)`, that the kernel
`(4πit)^{−d/2}exp(i|x|²/(4t))` has modulus `(4π|t|)^{−d/2}`, the dispersive constant, and then:
"a model without the `4π²` gives `(4π t)^{−d/2}` with the wrong kernel". The grammatical subject
of "gives" is the model without the `4π²`, i.e. the multiplier `exp(−it|ξ|²)` in the roadmap's
convention, and what it is said to give is the constant `(4π t)^{−d/2}`. The sister check in the
heat-semigroup section (line 2806, "a model with `exp(−t|ξ|²)` has generator `(2π)^{−2}Δ`") states
what the defective model actually is; this one states a value the defective model does not have.
A charitable reading ("such a model, if it kept the claimed constant, would pair it with a kernel
that is not its own") is possible, but the clause does not say that, and it gives a formaliser
nothing to prove: no kernel and no constant of the defective model are named.

**Checked by hand.**

- Kernel of the defective model. `exp(−it|ξ|²) = exp(−4π²is|ξ|²)` with `s = t/(4π²)`, so the
  operator is `exp(isΔ) = S(s)` and its kernel is the stated one at time `s`:
  `(4πis)^{−d/2}exp(i|x|²/(4s)) = (it/π)^{−d/2}exp(iπ²|x|²/t)`, of constant modulus
  `(π/|t|)^{d/2}`.
- The constants differ by a `t`-independent factor:
  `(π/|t|)^{d/2} / (4π|t|)^{−d/2} = (4π²)^{d/2} = (2π)^d > 1` for `d ≥ 1`. Since the `L¹ → L^∞`
  norm of a convolution operator with a bounded continuous kernel is the supremum of the kernel's
  modulus (test on an approximate identity), the defective model satisfies
  `‖·‖_∞ ≤ (π/|t|)^{d/2}‖·‖₁` sharply and violates the bound with `(4π|t|)^{−d/2}` at every
  `t ≠ 0` in every positive dimension (and at `t = 0` the right side is not finite data: the
  identity is not bounded `L¹ → L^∞`).
- Concrete instance, `d = 1`, `f = exp(−πx²)` (the datum of the roadmap's next check, `‖f‖₁ = 1`):
  under `exp(−itξ²)` the transform is `exp(−π(1 + it/π)ξ²)`, so the evolution has sup norm
  `(1 + t²/π²)^{−1/4}`. This is `≤ (4π|t|)^{−1/2}` iff `(16π² − π^{−2})t² ≤ 1`, i.e. only for
  `|t| ≤ 0.0797…`; for larger `|t|` this single datum already breaks the bound. (For the correct
  multiplier the same computation gives `(1 + 16π²t²)^{−1/4} ≤ (4π|t|)^{−1/2}` for all `t ≠ 0`,
  agreeing with the roadmap's second check.)
- The only setting in which "no `4π²`" does give `(4π|t|)^{−d/2}` is the other Fourier convention
  (`e^{−ix·ξ}`), where `exp(−it|ξ|²)` is `exp(itΔ)` itself and the kernel is the right one, not a
  wrong one. So under neither convention is the clause true as written.

**From the reporter, read as data.** The merged commit `91b7e59` of `TauCetiProject/TauCeti` adds
`TauCeti/Analysis/PDE/Schrodinger/TimeRescaling.lean`. I read the two statements:
`phasePropagator_inv_four_mul_pi_sq_smul_laplacianSymbol_ae_eq_integral` (for `t ≠ 0` and
integrable `f ∈ L²`, the propagator of the phase `(4π²)⁻¹ • laplacianSymbol` is a.e. the integral
against `((t/π)·i)^{−d/2} exp(iπ²‖x − y‖²/t)`) and
`not_forall_eLpNorm_phasePropagator_inv_four_mul_pi_sq_smul_laplacianSymbol_le` (for nontrivial
`E` and every real `t`, the bound with `(4π|t|)^{−d/2}` is not valid for all integrable `f ∈ L²`).
Both are newer than the pin; their statements agree with the hand computation above, which is
what the verdict rests on. The roadmap's main statement of §8.1 (multiplier `exp(−4π²it|ξ|²)`,
kernel, constant `(4π|t|)^{−d/2}`) and the first half of the check are correct and are not
affected.

## Correction

`TauCetiRoadmap/PDE/README.md`, Layer 8, §8.1 (X1.1), **Checks**, first bullet: keep the first
half (the multiplier `exp(−4π²it|ξ|²)`, the kernel `(4πit)^{−d/2}exp(i|x|²/(4t))`, its modulus
`(4π|t|)^{−d/2}` as the dispersive constant) and restate the final clause so that it says what the
defective model is and why it is refuted:

> a model without the `4π²`, the multiplier `exp(−it|ξ|²)`, is `exp(i(t/(4π²))Δ) = S(t/(4π²))`:
> its kernel is `(it/π)^{−d/2}exp(iπ²|x|²/t)` with modulus `(π/|t|)^{d/2}`, larger than
> `(4π|t|)^{−d/2}` by the factor `(2π)^d`, so for `d ≥ 1` it fails the estimate with
> `(4π|t|)^{−d/2}` at every `t ≠ 0`; this is the `2π` error the Conventions warn about.

No other item changes: the section statement, the remaining checks, `Suggested.lean` and the
other layers stand as written.
