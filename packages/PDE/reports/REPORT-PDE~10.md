Triage (claude) of REPORT-PDE~10 at 2a8ceca
Verdict: confirmed

## Evidence

**The statement in place.** `TauCetiRoadmap/PDE/README.md`, Layer 2, §2.3 "Calderón–Zygmund
theory (B10)", the Mihlin–Hörmander sentence (lines 1365–1369 on main; the anchor is line 1367
and is unchanged from the revision the reporter read). It asserts: a symbol `m` on `ℝⁿ ∖ {0}`
with `|∂^α m(ξ)| ≤ C_α |ξ|^{−|α|}` for `|α| ≤ ⌊n/2⌋ + 1` "defines, through Mathlib's
`FourierMultiplier` on tempered distributions, an operator bounded on `Lᵖ` for `1 < p < ∞`". The
symbol is only given away from the origin and only `⌊n/2⌋ + 1` derivatives are controlled. The
section's own instances are singular at the origin: the Riesz transforms with multiplier
`−iξ_j/|ξ|` (third bullet), the Hilbert transform with multiplier `−i sign ξ` (second check),
and the fourth check, which says `m(ξ) = sign ξ` "gives `H`" and that `1_{ξ > 0}` is covered
too. The *Needs* line repeats "Mathlib `FourierMultiplier`" for Mihlin–Hörmander.
`TauCetiRoadmap/PDE/Suggested.lean` pins no Mihlin–Hörmander statement (it only mentions §2.3 in
a comment at line 56), so the README sentence is the whole specification.

**What Mathlib's operator is, read in the pinned sources.**

- `Function.HasTemperateGrowth f` (`Mathlib/Analysis/Distribution/TemperateGrowth.lean:38`) is
  `ContDiff ℝ ∞ f ∧ ∀ n, ∃ k C, ∀ x, ‖iteratedFDeriv ℝ n f x‖ ≤ C * (1 + ‖x‖) ^ k`: smoothness on
  the whole space, origin included.
- `SchwartzMap.smulLeftCLM g` (`Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean:738`) is
  `if hg : g.HasTemperateGrowth then … else 0`.
- `TemperedDistribution.smulLeftCLM g`
  (`Mathlib/Analysis/Distribution/TemperedDistribution.lean:249`) is precomposition with the
  Schwartz one, and `TemperedDistribution.fourierMultiplierCLM g`
  (`Mathlib/Analysis/Distribution/FourierMultiplier.lean`, the definition after the
  "Tempered distributions" heading) is `𝓕⁻ ∘ smulLeftCLM g ∘ 𝓕`.

So for `g` without temperate growth the operator is `0` on every tempered distribution. The
pinned Tau Ceti states exactly this:
`TemperedDistribution.fourierMultiplierCLM_eq_zero_of_not_hasTemperateGrowth`
(`TauCeti/Analysis/Distribution/TemperedDistribution/FourierMultiplier.lean:130`), statement
`¬ g.HasTemperateGrowth → fourierMultiplierCLM F g = 0`; I read the statement and its three-line
proof, which is the unfolding above.

**Checked by hand: the section's own instances fall in the junk case.**

- `sign ξ` on `ℝ` (and `1_{ξ>0}`) has one-sided limits `−1, 1` (resp. `0, 1`) at `0`, so no
  value at `0` makes it continuous; it is not `ContDiff ℝ ∞`, hence not of temperate growth, and
  Mathlib's multiplier with this symbol is `0`. The Hilbert transform is not `0`
  (`H 1_{[0,1]}(x) = (1/π) log|x/(x−1)|`, the section's second check). So the fourth check's
  "gives `H`" is false for the operator the sentence names.
- `ξ_j/|ξ|` on `ℝⁿ` takes the values `±1` at `±t e_j` for all `t > 0`, so it has no continuous
  extension to `0`; same conclusion for the Riesz symbols.
- A symbol with only `⌊n/2⌋ + 1` derivatives away from the origin is in general not `C^∞` even
  there: `m(ξ) = χ(ξ)|ξ_1 − 1|^{N+1/2}` with `χ` a smooth bump equal to `1` near `e_1` and
  supported in `B(e_1, 1/2)` is `C^N` with compact support away from the origin, so it
  satisfies the Mihlin bounds of order `N`, and it is not `C^{N+1}` at `e_1`; again the junk
  case.

In the junk case the literal sentence is true but empty (`0` is bounded on `Lᵖ`), and it does
not give the operator the section and its consumers mean; for symbols of temperate growth it is
a genuine theorem but covers none of the listed singular instances. The statement is therefore
wrong as a specification of the Mihlin–Hörmander operator, as reported.

**What the pinned library does instead.** The pinned Tau Ceti already carries the theorem in a
correct form, which I read in `TauCeti/Analysis/Fourier/MihlinHormander.lean`:

- `TauCeti.exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le` (line 394): for
  `2N > n`, `1 < p < ∞`, `m` with `ContDiffOn ℝ N m {0}ᶜ` and
  `‖D^k m ξ‖ ≤ A/‖ξ‖^k` for `k ≤ N`, `ξ ≠ 0`, and any `m' ∈ L^∞` almost everywhere equal to `m`,
  the `L²` multiplier `MeasureTheory.Lp.fourierMultiplierCLM F m'` (defined in
  `TauCeti/Analysis/Fourier/L2Multiplier/Basic.lean:143` as `𝓕⁻ ∘ (m' ·) ∘ 𝓕` on `L²`) satisfies
  `‖T f‖_p ≤ C A ‖f‖_p` for `f ∈ L²`, `C` independent of `m` and `A`.
- `TauCeti.exists_fourierMultiplierCLM_eq_and_norm_le_of_norm_iteratedFDeriv_le` (line 479):
  the tempered-distribution form, with the extra hypothesis `m.HasTemperateGrowth`.

The docstring of `MemSobolev.fourierMultiplierCLM_of_norm_iteratedFDeriv_le`
(`TauCeti/Analysis/Distribution/Sobolev.lean:417–420`) records the same limitation: symbols
singular at the origin "are not covered" by the tempered-distribution multiplier.

**From the reporter.** I take only the pointer to the junk-value lemma, which I verified in the
pinned sources. I did not read the declarations of the linked pull request and the verdict does
not rest on them; the reporter's characterisation by frequency localisation
(`𝓕⁻ (σ • 𝓕 (T f)) = 𝓕⁻ (σ m • 𝓕 f)` for test functions `σ` supported away from the origin,
needing `m` smooth away from the origin) is mathematically sound — `σ m` is then a test
function, hence of temperate growth — but it is an additional compatibility statement, not a
needed part of the correction.

## Correction

`TauCetiRoadmap/PDE/README.md`, Layer 2, §2.3, three places. Nothing is deleted; the
Mihlin–Hörmander item is restated.

1. **The Mihlin–Hörmander sentence (lines 1365–1369).** It should say: a symbol `m` of class
   `C^N` on `ℝⁿ ∖ {0}`, `N = ⌊n/2⌋ + 1` (any `N` with `2N > n`), with
   `|∂^α m(ξ)| ≤ A |ξ|^{−|α|}` for `|α| ≤ N`, is bounded and so defines the `L²` Fourier
   multiplier `T_m f = 𝓕⁻(m · 𝓕f)` by Plancherel (Tau Ceti's
   `MeasureTheory.Lp.fourierMultiplierCLM`, symbol taken as an element of `L^∞`, the value at
   the origin being irrelevant); for `1 < p < ∞`, `‖T_m f‖_p ≤ C(n, p) A ‖f‖_p` on `L² ∩ Lᵖ`,
   so `T_m` extends uniquely to a bounded operator on `Lᵖ`
   (`TauCeti.exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le`). Then, as a
   separate clause: when `m` is in addition of temperate growth (smooth on all of `ℝⁿ`, as for
   the Bessel symbols `ξ^α (1 + 4π²|ξ|²)^{−k/2}` used by §1.3), this operator agrees on `Lᵖ`
   with Mathlib's `TemperedDistribution.fourierMultiplierCLM`
   (`TauCeti.exists_fourierMultiplierCLM_eq_and_norm_le_of_norm_iteratedFDeriv_le`); for a
   symbol without temperate growth Mathlib's multiplier is the junk value `0` and is not the
   operator of the theorem. The source locators (Grafakos, Theorem 6.2.7; Stein, *Singular
   Integrals*, Chapter IV, §3, Theorem 3) and the proof route stay as they are. Optionally add
   the localised compatibility: for `m` smooth away from the origin and a test function `σ`
   supported away from the origin, `σ · 𝓕(T_m f) = (σ m) · 𝓕 f` as tempered distributions.

2. **The fourth check ("For the multiplier theorem, `m(ξ) = sign ξ` …").** Keep the examples
   but state that `sign ξ` and `1_{ξ > 0}` are not of temperate growth, so they give `H` and the
   Riesz projection through the `L²` multiplier and its `Lᵖ` extension, and that Mathlib's
   tempered-distribution multiplier with these symbols is `0`; this is the check that the
   definition must not go through it.

3. **The *Needs* line (line 1400).** Replace "Mathlib `FourierMultiplier` and Plancherel" for
   Mihlin–Hörmander by: Plancherel and the `L²` Fourier multiplier with `L^∞` symbol; Mathlib
   `FourierMultiplier` only for the comparison in the temperate-growth case.

The bullet on the Riesz transforms (`−iξ_j/|ξ|`) needs no rewording once item 1 is in place,
since it does not name Mathlib's multiplier. §1.3's use of §2.3 (README line 809) is unaffected:
its symbols are of temperate growth. The supplier-contract entry at README line 218 only lists
`FourierMultiplier` as a Mathlib module and is not wrong.
