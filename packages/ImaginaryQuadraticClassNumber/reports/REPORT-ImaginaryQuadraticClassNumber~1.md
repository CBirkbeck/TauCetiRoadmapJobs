Triage (claude) of REPORT-ImaginaryQuadraticClassNumber~1 at 6365e7b
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/ImaginaryQuadraticClassNumber/README.md`, §3.2, fourth
target bullet: "the congruence criterion making such a product a modular function of level `N` (Shin,
Proposition 2.1, p. 3)". "Such a product" is the finite-support exponent family `∏ g_r^(m(r))` of the
preceding bullet, with no prefactor, and `g_r` is fixed by Convention 7 and the displayed formula of
§3.2, which carries the phase `exp(πi r₂(r₁ − 1))`. "Modular function of level `N`" is the roadmap's
phrase for membership in `F_N`: §3.1 defines `F_N` as "the field of meromorphic modular functions of
level `N` with Fourier coefficients in `ℚ(ζ_N)`", and the proposition cited concludes membership in
`F_N`. The README is unchanged between the commit the reporter read (`377d9a8eeb5f`) and main, so the
anchor stands as quoted.

**The source, read by me** (`shin2010` lines 101–120, Proposition 2.1, printed p. 3). The conclusion
is that `g = ζ ∏ g_r^(m(r))` belongs to `F_N`, with `ζ = ∏_r exp(πi r₂(1 − r₁) m(r))`, under the three
congruences (the sums of `m(r)(Nr₁)²` and of `m(r)(Nr₂)²` vanish modulo `gcd(2, N)·N`, the sum of
`m(r)(Nr₁)(Nr₂)` vanishes modulo `N`, and `gcd(12, N)·∑ m(r)` vanishes modulo `12`). The proposition
is about the normalised product, not the raw one. Shin's own uses keep the phase where it matters:
`ζ₈⁻¹ g_(0,1/2)³ ∈ F_8` (`shin2010` line 977), against `g_(0,1/2)¹² ∈ F_2` and `g_(0,1/2)⁴ ∈ F_6` with
no phase (lines 744, 970).

**The counterexample, worked by hand.** From the §3.2 formula:
`g₀ = g_(0,1/2) = 2i q^(1/12) ∏(1 + qⁿ)²`, `g₁ = g_(1/2,0) = −q^(−1/24) ∏(1 − q^(n−1/2))²`,
`g₂ = g_(1/2,1/2) = −exp(−πi/4) q^(−1/24) ∏(1 + q^(n−1/2))²`. Since
`∏(1 + qⁿ)(1 − q^(2n−1)) = 1`, the product is `g₀g₁g₂ = 2i·exp(−πi/4) = 2ζ₈`, agreeing with the
pinned identity the README cites, so `g₀²g₁²g₂² = 4i`. Take `N = 2` and `m = 2` on the three classes
`(0,1/2)`, `(1/2,0)`, `(1/2,1/2)`: the sums are `∑ m(Nr₁)² = 4 ≡ 0 (mod 4)`,
`∑ m(Nr₂)² = 4 ≡ 0 (mod 4)`, `∑ m(Nr₁)(Nr₂) = 2 ≡ 0 (mod 2)`, `gcd(12, 2)·6 = 12 ≡ 0 (mod 12)`. All
hypotheses hold, and the raw product is the constant `4i`, which is `Γ(2)`-invariant but not in `F_2`,
whose coefficient field is `ℚ(ζ₂) = ℚ`. Shin's phase here is `ζ = exp(πi)·1·exp(πi/2) = −i`, and
`ζ·4i = 4 ∈ F_2`. So the proposition is correct and the roadmap's shorthand, read as membership of the
raw product in `F_N`, is false.

**Why the phase is exactly the obstruction.** `ζ ∏ g_r^(m(r))` equals
`± q^(…) ∏ (1 − q_z)…` with all coefficients visibly in `ℚ(ζ_N)`, so the raw product lies in `F_N`
exactly when `ζ ∈ ℚ(ζ_N)` (given the congruences). Writing `r = (a/N, b/N)`,
`ζ = exp(πi ∑ m b/N)·exp(−πi ∑ m ab/N²)`. The congruences make the first factor an `N`-th root of unity
for even `N` (`∑ m b ≡ ∑ m b² ≡ 0 mod 2`) and the second a `2N`-th root of unity. Hence `ζ ∈ ℚ(ζ_N)`
when `N` is odd (`μ_(2N) ⊂ ℚ(ζ_N)`) or when `2N` divides `∑ m ab`; I checked this myself and it agrees
with the two replacement statements.

**Declarations.** The three names are newer than the pin (pinned Tau Ceti has no `FunctionField.lean`
under `SiegelFunction`). At the pin I read `TauCeti.ModularForm.siegelMeromorphicFunction` (the raw
product `∏ g_(aᵢ/N)^(mᵢ)` as a meromorphic function on `X(N)` under `IsSiegelUnitData`, `0` otherwise)
and `TauCeti.modularFunctionField` (`coeffSubfield` at the cusp `∞` of `Γ(N)` with the field generated
by the `N`-th roots of unity), which are the roadmap's raw product and `F_N`. The statements of the
merged commit `26573a1` were read as data:
`siegelMeromorphicFunction_levelTwo_sq_notMem_modularFunctionField` states
`siegelMeromorphicFunction 2 Finset.univ ![![0, 1], ![1, 0], ![1, 1]] (fun _ ↦ 2) ∉ modularFunctionField 2`
with no hypotheses, which is the hand computation above;
`…_mem_modularFunctionField_of_odd` assumes `Odd N`;
`…_mem_modularFunctionField_of_two_mul_dvd` assumes `2N ∣ ∑ mᵢ aᵢ₀ aᵢ₁`. The roadmap's own
`PROGRESS.md` records that the normalised form also landed
(`smul_siegelMeromorphicFunction_mem_modularFunctionField`); I did not read that declaration.

**What is not affected.** The second half of the same bullet (Shin, Remark 2.2) is right as written:
for `r = (a/N, b/N)` and `e = 12N/gcd(6, N)` the phase is
`exp(πi b(a − N)·12/(N·gcd(6, N))) = exp(2πi·b(a − N)·(6/gcd(6, N))/N)`, an `N`-th root of unity, and
`e` is even, so the raw power lies in `F_N`. The check "the `g_i¹²` being level-two functions" is
likewise right. The weaker reading of the anchor (invariance under `Γ(N)` only) is true but is already
the pinned `siegelMeromorphicFunction`, and it is not what Proposition 2.1 concludes; the bullet is
right in substance and imprecise, which is why the verdict is `confirmed` and not `rejected`.

From the reporter I take only the names of the new declarations and the commit; the source reading,
the level-two computation and the phase analysis are mine.

## Correction

One item changes: `TauCetiRoadmap/ImaginaryQuadraticClassNumber/README.md`, Layer 3, §3.2, the fourth
target bullet (first clause only). It should say, in substance:

- the congruence criterion in its normalised form: for a finite-support family `m` on
  `(1/N)ℤ² ∖ ℤ²` satisfying the three congruences, the product
  `ζ ∏ g_r^(m(r))` with `ζ = ∏ exp(πi r₂(1 − r₁) m(r))` lies in `F_N` (Shin, Proposition 2.1, p. 3);
  the unnormalised product is invariant under `Γ(N)` with Fourier coefficients in `ℚ(ζ_(2N))`, and
  lies in `F_N` exactly when `ζ ∈ ℚ(ζ_N)`, in particular when `N` is odd or when `2N` divides
  `∑ m(r)(Nr₁)(Nr₂)`; it need not otherwise (`g₀²g₁²g₂² = 4i ∉ F_2`);

followed by the Remark 2.2 clause unchanged (the power `12N/gcd(6, N)` of a single `g_r` lies in `F_N`
with no phase).

One optional addition in the same section, not a change of content: a line in **Checks.** of §3.2
recording `N = 2`, `m = 2` on the three half-period classes (`ζ = −i`, raw product `4i`, normalised
product `4`). Whoever corrects the bullet should also read the level-eight step of §3.3 (the
`ξ = ζ₈α` branch) against the normalised statement, since that is where Shin applies the proposition
with a nontrivial phase (`ζ₈⁻¹ g_(0,1/2)³ ∈ F_8`); I did not audit §3.3 for this report.
`Suggested.lean` names neither `siegelMeromorphicFunction` nor `modularFunctionField` and needs no
change.
