Triage (claude) of REPORT-PDE~1 at f2b2dc9
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the third Check of §8.3 (Wave Strichartz estimates,
X1.3) of `TauCetiRoadmap/PDE/README.md`, unchanged on main at `f2b2dc9`:

> `d = 1`: the dispersive exponent `(d−1)/2` is `0`, `W±(t)f(x) = f(x ∓ t)` has
> `‖W±(t)f‖_∞ = ‖f‖_∞` with no decay, so no Strichartz gain exists and d'Alembert's formula is
> the right statement.

The operators are fixed by the roadmap itself: §8.1 sets `D = √(−Δ)` with multiplier `2π|ξ|` and
`W±(t) = exp(±itD)`, and the Conventions paragraph "Signs and normalizations" fixes the Fourier
transform as Mathlib's, with the `2π` in the exponent. So the Check asserts, for every `f`, that
the Fourier multiplier `exp(±2πit|ξ|)` on `ℝ` is the translation by `∓t`, and that it preserves
the sup norm. `Suggested.lean` pins nothing about the case `d = 1`.

**Checked by hand: the identity is false.** With `f̂(ξ) = ∫ f(x) exp(−2πixξ) dx`, the translate
`f(· + a)` has transform `exp(2πiaξ) f̂(ξ)`. The symbol of `W₊(t)` is `exp(2πit|ξ|)`, which is
`exp(2πitξ)` on `ξ > 0` (translation to `f(· + t)`) and `exp(−2πitξ)` on `ξ < 0` (translation to
`f(· − t)`). Hence, with `P±` the `L²` projections onto positive and negative frequencies,

    W₊(t)f = (P₊f)(· + t) + (P₋f)(· − t),    W₋(t)f = (P₊f)(· − t) + (P₋f)(· + t).

`W₊(t)f = f(· − t)` for some `t ≠ 0` would force `exp(2πit|ξ|) = exp(−2πitξ)` almost everywhere
on the support of `f̂`, that is `exp(4πitξ) = 1` for almost every `ξ > 0` there, which fails
whenever `f̂` is nonzero on a set of positive measure in `(0, ∞)`. The Gaussian is such an `f`.
This is not a choice of convention: `|ξ|` is not linear in `ξ`, so under no sign or
normalization of the Fourier transform is `exp(±itD)` a single translation on all data. (The
roadmap's sign pattern `f(x ∓ t)` is moreover the opposite of the translation direction on
positive frequencies; it is the direction on negative frequencies.)

**Checked by hand: the norm identity is false.** Take `ĝ ≥ 0` a smooth bump supported in `[1, 2]`,
not identically zero, and `f = g + ḡ = 2 Re g`. Then `g` is Schwartz, `|g(x)| ≤ ∫ ĝ = g(0)`, and
`f(0) = 2g(0)`, so `‖f‖_∞ = 2g(0) > 0`. The transform of `ḡ` is supported in `[−2, −1]`, so by
the formula above `W₊(t)f = g(· + t) + ḡ(· − t)` and
`|W₊(t)f(x)| ≤ |g(x + t)| + |g(x − t)|`. For `t > 0`, one of `|x + t|`, `|x − t|` is at least `t`,
so `‖W₊(t)f‖_∞ ≤ g(0) + sup_{|y| ≥ t} |g(y)| → g(0)` as `t → ∞`, since `g` vanishes at infinity.
Thus `‖W₊(t)f‖_∞ < ‖f‖_∞` for large `t`: the two frequency halves separate and the sup norm
halves. The equality `‖W±(t)f‖_∞ = ‖f‖_∞` holds for data with one-sided frequency support, where
`W±(t)` is a translation, not in general.

**What survives.** The conclusion the Check draws is correct and is unaffected: the exponent
`(d − 1)/2` is `0`, and no decay in `t` is possible, because on one-sided data `W±(t)` is an
isometric translation of `L^∞` (so no bound `‖W±(t)P_j f‖_∞ ≤ C(1 + |t|)^{−ε}‖f‖₁` with `ε > 0`
can hold: apply it to `f` with `f̂` a bump in the positive half of the annulus of `P_j`). The
d'Alembert statement is also consistent with the corrected formula:
`cos(tD)f = (W₊(t)f + W₋(t)f)/2 = (f(· + t) + f(· − t))/2`, because `P₊ + P₋ = I`. Only the
propagator identity and the norm equality, as stated for all `f`, are wrong.

**From the reporter.** The decomposition and the counterexample are the reporter's; both were
re-derived above and agree. The declaration the reporter names,
`TauCeti.halfWavePropagator_real_apply`, is not in the pinned Tau Ceti (the pin has
`TauCeti/Analysis/PDE/Wave/HalfWave.lean` but no declaration of that name), and I did not read it
in the linked pull request; the verdict does not rest on it. `TauCetiRoadmap/PDE/PROGRESS.md`
already records a one-dimensional non-decay result for the frequency-localized half-wave
propagator, which matches the corrected form of the Check.

Kind `false-statement` is accurate: a Check item states an identity and a norm equality that fail
for general data.

## Correction

One item changes: the third Check (`d = 1`) of §8.3 "Wave Strichartz estimates (X1.3)" in
`TauCetiRoadmap/PDE/README.md`. No target, layer, definition or `Suggested.lean` statement
changes; the body of §8.3 (one-dimensional wave equation treated by d'Alembert's formula, no
positive dispersive decay exponent) stands as written. The Check should be restated along these
lines:

- `d = 1`: the dispersive exponent `(d−1)/2` is `0`. The symbol `exp(±2πit|ξ|)` is a translation
  on each frequency half-line, so `W₊(t)f = (P₊f)(· + t) + (P₋f)(· − t)` and
  `W₋(t)f = (P₊f)(· − t) + (P₋f)(· + t)`, with `P±` the projections onto positive and negative
  frequencies. On data with one-sided frequency support `W±(t)` is a translation and
  `‖W±(t)f‖_∞ = ‖f‖_∞`, so no frequency-localized bound with decay `(1 + |t|)^{−ε}`, `ε > 0`,
  holds, no Strichartz gain exists, and d'Alembert's formula
  `cos(tD)f = (f(· + t) + f(· − t))/2` is the right statement. For two-sided data the sup norm
  is not conserved: for `f = 2 Re g` with `ĝ ≥ 0` a bump on `[1, 2]`, `‖W₊(t)f‖_∞ → ‖f‖_∞/2` as
  `t → ∞`.

The last sentence is optional; what must go is the unconditional `W±(t)f(x) = f(x ∓ t)` and the
unconditional `‖W±(t)f‖_∞ = ‖f‖_∞`.
