Triage (claude) of REPORT-SpecialFunctionsTheta~1 at 8f36228
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is in the conventions of
`TauCetiRoadmap/SpecialFunctionsTheta/README.md`, bullet **Division** (README lines 132–135):
where a formula divides by a theta function the statement carries a non-vanishing hypothesis,
"since with `x / 0 = 0` the printed quotient is false at the zeros (2.3, 4.4, 5.5, 6.6)". For
5.5 this asserts that Watson's expansion, read with Lean's totalized division, fails at the
zeros of `θ₂(z|τ)`. Accordingly 5.5 (README lines 664–666) states the expansion "for `0 < τ.im`
and `θ₂(z|τ) ≠ 0`", and `TauCetiRoadmap/SpecialFunctionsTheta/Suggested.lean` (lines 236–241)
pins `hasSum_watson` with `(hz : jacobiThetaTwo z τ ≠ 0)`. The text at main is the same as at
the commit the reporter read.

**Checked by hand: the assertion is false for 5.5.** Let `0 < Im τ`, `q = e^{iπτ}`, and let
`z₀` be a zero of `θ₂(·|τ)`, so `z₀ = π/2 + mπ + kπτ` with `m, k ∈ ℤ`.

- Left side: `θ₂(0|τ)θ₃(z₀|τ)θ₄(z₀|τ)/θ₂(z₀|τ)` is `x / 0 = 0`.
- Right side: the denominator of the `n`-th summand is
  `q^{−n}e^{−iz} + qⁿe^{iz} = 2 cos(z + nπτ)`. At `z₀` it is
  `2 cos(π/2 + mπ + (n + k)πτ) = −2(−1)^m sin((n + k)πτ)`, which vanishes only for `n = −k`,
  since `τ` is not real. The numerator factor is
  `e^{2inz₀} = (−1)ⁿ q^{2nk}`, so with `j = n + k` the `n`-th summand is
  `2(−1)ⁿ q^{n²} (−1)ⁿ q^{2nk} / (−2(−1)^m sin(jπτ)) = −(−1)^m q^{−k²} · q^{j²}/sin(jπτ)`.
  The function `j ↦ q^{j²}/sin(jπτ)` is odd in `j`; its value at `j = 0` is `1/0 = 0` in Lean;
  and it is absolutely summable over `ℤ`, because `|sin(jπτ)| ≥ sinh(π|j| Im τ)` while
  `|q^{j²}| = e^{−πj² Im τ}`. An absolutely summable odd function on `ℤ` vanishing at `0` has
  sum `0` (pair `j` with `−j`). Reindexing by `n ↦ n + k` is a bijection of `ℤ`, so the pinned
  summand family has `HasSum … 0`.

Both sides are `0` at every zero of `θ₂(z|τ)`, so the `HasSum` statement of 5.5 holds for every
`z` once `0 < τ.im`; the hypothesis `θ₂(z|τ) ≠ 0` is not needed, and the reason the Division
bullet gives for it does not apply to 5.5. The last clause of 5.5 (the denominators vanish
exactly at the zeros of `θ₂(z|τ)`) is correct in the sense that some summand has a zero
denominator if and only if `θ₂(z|τ) = 0`, and then exactly one does.

**Read in the linked pull request (as data).** The file
`TauCeti/Analysis/SpecialFunctions/JacobiTheta/WatsonExpansion.lean` at Tau Ceti commit
`b733af2bb9cc` states

    theorem hasSum_watson {z τ : ℂ} (hτ : 0 < τ.im) :
        HasSum (fun n : ℤ ↦ 2 * (-1) ^ n * cexp (π * I * τ * n ^ 2) * cexp (2 * I * n * z) /
            (cexp (-(π * I * τ * n)) * cexp (-(I * z)) + cexp (π * I * τ * n) * cexp (I * z)))
          (jacobiThetaTwo 0 τ * jacobiThetaThree z τ * jacobiThetaFour z τ / jacobiThetaTwo z τ)

with the summand and the sum character for character those of the pin, and without `hz`. I read
the file: it contains no `sorry` and no axiom, and the lattice-point case is handled in
`hasSum_term` by `series_zero` (the odd cancellation at the origin) and `series_add_lattice`
(translation to the origin), which is the hand argument above. I did not rebuild the file; the
verdict rests on the hand computation, and the merged proof agrees with it. Taken from the
reporter only: that the build and the axiom check passed.

**Not examined.** The report concerns 5.5 only. Whether the same holds for 2.3, 4.4 and 6.6 was
not checked; those are identities between functions, not `HasSum` statements, and nothing here
says the hypothesis is removable there.

**Why this is not a permitted choice.** The pinned statement with `hz` is true, so nothing
proved is wrong; but the convention states a mathematical fact ("false at the zeros") that is
false for 5.5, and the hypothesis it motivates makes the target less general than what holds.
A roadmap develops a general library, so this is confirmed as an imprecision with a correction.

## Correction

1. Conventions, bullet **Division**, `TauCetiRoadmap/SpecialFunctionsTheta/README.md`: drop 5.5
   from the list of sections whose printed quotient fails at the zeros of the denominator, so
   the list reads (2.3, 4.4, 6.6), and add that Watson's expansion 5.5 is the exception: there
   the totalized statement holds at the zeros of `θ₂(z|τ)` as well, both sides being `0`, so it
   carries no non-vanishing hypothesis.

2. Layer 5, 5.5, `TauCetiRoadmap/SpecialFunctionsTheta/README.md`: restate the item as holding
   as `HasSum` for every `z` and `0 < τ.im`, with no condition on `θ₂(z|τ)`. Keep the remark on
   the denominators, made precise: a summand has vanishing denominator `q^{−n}e^{−iz} + qⁿe^{iz}`
   exactly when `θ₂(z|τ) = 0`, and then for exactly one `n`; with `x / 0 = 0` that summand and
   the left side are `0`, and the remaining summands cancel in pairs, so the identity persists
   there. The target is completed; the item is restated, not removed.

3. Layer 5, `TauCetiRoadmap/SpecialFunctionsTheta/Suggested.lean`, `hasSum_watson`: remove the
   hypothesis `(hz : jacobiThetaTwo z τ ≠ 0)`, leaving `{z τ : ℂ} (hτ : 0 < τ.im)` and the
   summand and sum unchanged. This matches the declaration `TauCeti.hasSum_watson` merged in
   Tau Ceti at `b733af2bb9cc`.
