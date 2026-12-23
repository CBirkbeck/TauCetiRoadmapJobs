Triage (claude) of REPORT-SpecialFunctionsEiLiErfIncompleteGamma~2 at 3a94d36
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/SpecialFunctionsEiLiErfIncompleteGamma/README.md`,
Layer 14, § 14.2 (Repeated integrals), first bullet of "Prove" (line 1345 on main, unchanged from
the commit the reporter read): the value `iⁿ erfc(0) = 1/(2ⁿ Γ(n/2 + 1))`, with the locator
"(7.18.3)" of DLMF attached to it. The function is the pinned
`iteratedErfc n z = (2/√π) ∫₀^∞ tⁿ/n! e^{−(z+t)²} dt` of
`TauCetiRoadmap/SpecialFunctionsEiLiErfIncompleteGamma/Suggested.lean` (line 120), which is the
second form of DLMF 7.18.2 after `t ↦ t + z`. The same file, line 623, heads the pinned
`hasDerivAt_iteratedErfc` (`(iⁿ⁺¹ erfc)′ = −iⁿ erfc`) with "DLMF 7.18.4".

**The formula is true (checked by hand).** At `z = 0` the pinned definition gives
`(2/√π)(1/n!) ∫₀^∞ tⁿ e^{−t²} dt = Γ((n+1)/2)/(√π n!)`. Legendre's duplication formula at
`(n+1)/2` is `n! = Γ(n+1) = 2ⁿ Γ((n+1)/2) Γ(n/2+1)/√π`, so the value is `1/(2ⁿ Γ(n/2+1))`.
Instances: `n = 0` gives `1 = erfc 0`; `n = 1` gives `1/(2Γ(3/2)) = 1/√π`, the value in the
README's own Checks. So the mathematical content of the anchor is right, and the report does not
dispute it (its text says only the references need correction).

**The locator is wrong (checked in the source).** I read DLMF § 7.18 online:

- 7.18.1: `i⁻¹ erfc(z) = (2/√π) e^{−z²}`, `i⁰ erfc = erfc`;
- 7.18.2: the iterated integral and the single-integral form;
- 7.18.3: `(d/dz) iⁿ erfc(z) = −iⁿ⁻¹ erfc(z)`, `n = 0, 1, 2, …`;
- 7.18.4: `(dⁿ/dzⁿ)(e^{z²} erfc z) = (−1)ⁿ 2ⁿ n! e^{z²} iⁿ erfc(z)`;
- 7.18.5: the differential equation (`n = 1, 2, 3, …`);
- 7.18.6: the Maclaurin series `∑_k (−1)^k z^k/(2^{n−k} k! Γ(1 + (n−k)/2))`;
- 7.18.7: the three-term recurrence.

No numbered equation of § 7.18 states the value at `z = 0`; it is the `k = 0` term of 7.18.6
(equivalently the constant in the first term of 7.18.9). Hence:

- the README attaches 7.18.3 to a formula that 7.18.3 does not state, and leaves the derivative
  rule `(iⁿ⁺¹ erfc)′ = −iⁿ erfc`, which *is* 7.18.3 (with `(i⁰ erfc)′ = −(2/√π) e^{−z²}` its
  `n = 0` case through 7.18.1), without a locator in the same bullet;
- the docstring of `hasDerivAt_iteratedErfc` in `Suggested.lean` cites 7.18.4 for what is 7.18.3.

The roadmap's principle that results are cited with exact locators makes this an error of the
roadmap, not a convention it may choose. The kind `false-statement` overstates it: the statement
is true and only its citation is wrong; I confirm it as "right in substance, imprecise".

**From the reporter (data, weighed only).** The linked pull request's description says the pins
were proved unchanged, that `iteratedErfc_zero_right` proves the value at `0`, and that its
docstrings follow DLMF's numbering. I did not rely on these for the verdict; they agree with what
I found. The bullet "7.18.3–7.18.4" two lines below the anchor is correct as a list of targets
and needs no change.

## Correction

Only locators change; no formula, pin or target is altered or removed.

- **Layer 14, § 14.2, first "Prove" bullet**
  (`TauCetiRoadmap/SpecialFunctionsEiLiErfIncompleteGamma/README.md`): the value
  `iⁿ erfc(0) = 1/(2ⁿ Γ(n/2 + 1))` should be cited as the `z = 0` case of the series 7.18.6
  (DLMF gives it no number of its own), and the locator 7.18.3 should move to the derivative rule
  in the same bullet. For example: "`i⁰ erfc = erfc` (7.18.1),
  `iⁿ erfc(0) = 1/(2ⁿ Γ(n/2 + 1))` (the `k = 0` term of 7.18.6, or directly from 7.18.2 by the
  duplication formula), and `(iⁿ⁺¹ erfc)′ = −iⁿ erfc` for `n ≥ 0` (7.18.3,
  `hasDerivAt_iteratedErfc`), with `(i⁰ erfc)′ = −(2/√π) e^{−z²}`".
- **Pinned theorem `hasDerivAt_iteratedErfc`**
  (`TauCetiRoadmap/SpecialFunctionsEiLiErfIncompleteGamma/Suggested.lean`, § 14.2): the docstring
  should read "DLMF 7.18.3" instead of "DLMF 7.18.4". The statement is unchanged.
