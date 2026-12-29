Triage (claude) of REPORT-PDE~11 at acdc368
Verdict: confirmed

## Evidence

**The statement in place.** `TauCetiRoadmap/PDE/README.md`, Layer 2, §2.3 "Calderón–Zygmund
theory (B10)", the Mihlin–Hörmander sentence (lines 1365–1369 on main; the anchor is on lines
1368–1369 and is unchanged from the revision the reporter read). The hypothesis is
`|∂^α m(ξ)| ≤ C_α |ξ|^{−|α|}` for `|α| ≤ ⌊n/2⌋ + 1`, the conclusion is boundedness on `Lᵖ`,
`1 < p < ∞`, and the route is "by showing its kernel is a standard kernel and its `L²` norm is
`‖m‖_∞`". "Standard kernel" is defined eight lines above (lines 1355–1356): size
`|K(x,y)| ≤ A/|x−y|ⁿ` and the Hölder estimate
`|K(x,y) − K(x,y')| + |K(y,x) − K(y',x)| ≤ A|y−y'|^δ/|x−y|^{n+δ}` for `|y−y'| ≤ |x−y|/2`. The
*Needs* line (line 1400) lists "the `Lᵖ` bounds" of §2.3 for Mihlin–Hörmander, i.e. the theorem
for Calderón–Zygmund operators with a standard kernel. So the roadmap asserts that every symbol
satisfying Mihlin's condition of order `⌊n/2⌋ + 1` gives a Calderón–Zygmund operator in the
section's sense. `TauCetiRoadmap/PDE/Suggested.lean` pins no Mihlin–Hörmander statement (only a
comment at line 56), so nothing pinned is affected. The `Lᵖ` conclusion itself is true; the
false part is the route, which is a statement about the kernel.

**The counterexample, worked by hand.** `n = 1`, so `⌊n/2⌋ + 1 = 1`. Let `k = 1_{[1,2]}` and
`m(ξ) = ∫_1^2 e^{−2πixξ} dx = (e^{−2πiξ} − e^{−4πiξ})/(2πiξ)`.

- `m` is smooth on `ℝ` and `|m(ξ)| ≤ ∫_1^2 1 dx = 1`.
- `m′(ξ) = −2πi ∫_1^2 x e^{−2πixξ} dx`, so `|m′(ξ)| ≤ 2π · 3/2 = 3π`. One integration by parts
  gives `∫_1^2 x e^{−2πixξ} dx = [x e^{−2πixξ}/(−2πiξ)]_1^2 + (2πiξ)^{−1} ∫_1^2 e^{−2πixξ} dx`,
  of modulus at most `(2 + 1 + 1)/(2π|ξ|)`, so `|m′(ξ)| ≤ 4/|ξ|`. Hence `|m′(ξ)| ≤ C/|ξ|` for
  all `ξ ≠ 0` (use `3π ≤ 3π/|ξ|` for `|ξ| ≤ 1`). Mihlin's condition of order `1 = ⌊n/2⌋ + 1`
  holds.
- `T_m f = k ∗ f` on `L²` (Plancherel; `k ∈ L¹`), so for `f` vanishing outside a compact `s`
  and every `x`, `T_m f(x) = ∫ k(x − y) f(y) dy`.
- No standard kernel represents `T_m`. Suppose `K` is one, any `A`, any `δ > 0`. Fix a ball
  `B` of radius `< 1/2` and a countable family of continuous functions supported in `B`, dense
  in `L²(B)`. For almost every `x` at distance `> 0` from `B`,
  `∫ (K(x,y) − k(x−y)) f(y) dy = 0` for all `f` of the family, and `K(x,·)` is bounded on `B`
  by the size estimate, so `K(x,y) = k(x − y)` for almost every `y ∈ B`. Take `B` centred at
  `x₀ − 1`: for almost every `x` near `x₀`, the point `y = x − 1` lies in `B`, `K(x,·)` is
  continuous on `B` (the Hölder estimate, applied at points with `|y − y'| ≤ |x − y|/2`, and
  `|x − y| ≥ 1/2` on `B`), and it equals almost everywhere the function `y ↦ 1_{[1,2]}(x − y)`,
  which is `0` on one side of `x − 1` and `1` on the other. A continuous function cannot have
  essential one-sided limits `0` and `1` at a point. Contradiction.

So the anchor's claim fails already for `n = 1`. The reporter's counterexample is this one; I
recomputed every bound and the uniqueness step myself.

**Why it fails in general and what the order of derivatives does give (checked by the usual
dyadic count).** Cut `m = Σ_j m_j` with `m_j` supported where `|ξ| ~ 2^j`. `N` controlled
derivatives give `|K_j(x)| ≤ C 2^{jn} min(1, (2^j|x|)^{−N})` and
`|∇K_j(x)| ≤ C 2^{j(n+1)} min(1, (2^j|x|)^{−N})`. Summing over `j`, the size bound
`C|x|^{−n}` needs `N > n` and the Hölder bound of exponent `δ` needs `N > n + δ`; for
`N ≤ n` the sum over `2^j|x| ≥ 1` does not converge pointwise. With only `2N > n` one has the
`L²` estimate `∫ |K_j(x)|² (1 + 2^j|x|)^{2N} dx ≤ C 2^{jn}` (Plancherel), which by
Cauchy–Schwarz gives the integrated estimate
`∫_{|x| > 2|h|} |K(x − h) − K(x)| dx ≤ B` (Hörmander's condition), not a pointwise one. This
is the route of the cited sources: Stein, *Singular Integrals*, Chapter IV, §3, Theorem 3 is
proved by verifying the integral condition of Chapter II, §2, not pointwise kernel bounds.

**The pinned library agrees.** I read `TauCeti/Analysis/Fourier/MihlinHormander.lean` at the
pin: its module docstring and the private theorem
`exists_setIntegral_norm_fourierInv_mihlinTrunc_sub_sub_le` (hypothesis
`finrank ℝ V < 2 * N`) prove Hörmander's condition
`∫_{2‖h‖ < ‖x‖} ‖𝓕⁻σₙ(x − h) − 𝓕⁻σₙ(x)‖ dx ≤ B` for the truncated symbols and conclude with
`TauCeti.exists_eLpNorm_le_of_hormander`; no standard kernel is produced. The pinned
`HasStandardKernel` (`TauCeti/MeasureTheory/Integral/CalderonZygmund/Operator.lean`, line 153)
has the pointwise Hölder field `norm_sub_add_norm_sub_le` and the lemma
`HasStandardKernel.continuousOn_uncurry`, the continuity used in the counterexample.

**From the reporter.** The counterexample (verified above) and the statement that a standard
kernel of exponent `δ` follows from `N > n + δ` derivatives, which matches my count. I did not
read the declarations of the linked pull request; the verdict does not rest on them.

## Correction

`TauCetiRoadmap/PDE/README.md`, Layer 2, §2.3. The Mihlin–Hörmander item is restated, not
deleted; its hypothesis, conclusion and source locators stay.

1. **The route clause (lines 1368–1369).** Replace "by showing its kernel is a standard kernel
   and its `L²` norm is `‖m‖_∞`" by: the operator is bounded on `L²` with norm `‖m‖_∞`
   (Plancherel), and its convolution kernel, cut into dyadic frequency pieces, satisfies
   Hörmander's integral condition `∫_{|x| > 2|h|} |K(x − h) − K(x)| dx ≤ B` with `B` depending
   only on `n` and the constants `C_α`, uniformly over the truncations; the weak `(1,1)` and
   `Lᵖ` bounds then follow from the Calderón–Zygmund decomposition argument run under this
   integral condition (Stein, *Singular Integrals*, Chapter II, §2, the theorem for kernels
   with the integral condition; in Tau Ceti `TauCeti.exists_eLpNorm_le_of_hormander`). Say
   explicitly that with `⌊n/2⌋ + 1` derivatives the kernel need not be a standard kernel, so
   the operator need not be a Calderón–Zygmund operator in the section's sense.

2. **The Calderón–Zygmund `Lᵖ` theorem (lines 1360–1364).** Add that the weak `(1,1)` and `Lᵖ`
   bounds are proved for an `L²`-bounded operator whose kernel satisfies Hörmander's integral
   condition in both variables, and that a standard kernel satisfies it (integrate the Hölder
   estimate over `|x − y| > 2|y − y'|`); the stated theorem for `CalderonZygmundOperator` is
   the special case. This is the form Mihlin–Hörmander consumes.

3. **A separate statement for the pointwise kernel.** Add: a symbol with
   `|∂^α m(ξ)| ≤ C_α |ξ|^{−|α|}` for `|α| ≤ N`, `N > n + δ`, `0 < δ ≤ 1` (for instance
   `N = n + 2` for `δ = 1`, or `N = n + 1` for every `δ < 1`), has a standard kernel of
   exponent `δ` and so is a Calderón–Zygmund operator; this covers the Riesz transforms and
   every symbol smooth away from the origin and homogeneous of degree `0`, and is what gives
   them §2.4's results stated for Calderón–Zygmund operators.

4. **A check.** Add to the Checks: on `ℝ`, `m = 𝓕 1_{[1,2]}` satisfies `|m| ≤ 1` and
   `|m′(ξ)| ≤ 4/|ξ|`, the operator is convolution with `1_{[1,2]}`, and its kernel
   `1_{[1,2]}(x − y)` jumps at `x − y = 1, 2`, so it is not a standard kernel although the
   multiplier theorem applies: `⌊n/2⌋ + 1` derivatives give the integral condition only.

5. **The *Needs* line (lines 1400–1401).** For Mihlin–Hörmander, "the `Lᵖ` bounds" should
   read "the weak `(1,1)` and `Lᵖ` bounds under Hörmander's integral condition".

Consumers: §1.3 (line 809) and §6's Littlewood–Paley item (line 3133) use only the `Lᵖ`
conclusion and are unaffected. §2.4's `L^∞ → BMO` bound and commutator theorem are stated for
Calderón–Zygmund operators; applied to a multiplier they need item 3's hypothesis or, for the
`L^∞ → BMO` bound alone, the integral condition, and the person correcting may wish to say so
there. `TauCetiRoadmap/PDE/Suggested.lean` needs no change.
