Triage (claude) of REPORT-SpecialFunctionsTheta~4 at 2a8ceca
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/SpecialFunctionsTheta/README.md`, Layer 5, target
5.3, first bullet (README lines 621–625), defines `δ_{2j}, α_{2j}, β_{2j}, γ_{2j}` as iterated
sums with the inner sum over `m`, and says "for `j ≥ 2` they converge absolutely, for `j = 1`
only in this order". Read in place, the last clause says that at `j = 1` the sums converge in
the order inner-over-`m` and in no other; in particular not with the inner sum over `n`. The
conventions paragraph "Series and products" (README lines 140–141) says the same of the double
products and lattice sums of 5.2–5.3: they "converge only in Eisenstein's order, inner over
`m`". The anchor is on main unchanged from the commit the reporter read. `Suggested.lean` pins
nothing for 5.3.

**Checked by hand: the other iterated order converges at `j = 1`.** Let `Im τ > 0` and let `c`
be the shift (`0`, `−½`, `−½ − τ/2`, `−τ/2` for `δ, α, β, γ`). Since
`(m + c + nτ)^{−2} = τ^{−2} (n + (m + c)/τ)^{−2}`, the sum over `n` for fixed `m` is, by the
partial fractions `∑_n (n + w)^{−2} = π²/sin²(πw)` for `w ∉ ℤ`,

`∑_n (m + c + nτ)^{−2} = τ^{−2} π² / sin²(π(m + c)/τ)`,

and for `δ₂` at `m = 0` (the term `n = 0` left out) it is `2ζ(2)/τ²`. For each of the four
shifts `(m + c)/τ` is not an integer (for `γ₂` at `m = 0` the row is `τ^{−2}π²/cos²(0)`). As
`Im(1/τ) = −Im τ/|τ|² ≠ 0`, `|sin(π(m + c)/τ)|` grows like `e^{π|m| Im τ/|τ|²}/2`, so the
rows decay exponentially in `|m|` and the outer sum over `m` converges absolutely. So all four
sums converge at `j = 1` in the order inner-over-`n` as well, and the clause "only in this
order" is false as written.

**The two orders give different values.** For `δ₂`: with `G₂(τ) = ∑_n ∑_m (m + nτ)^{−2}`
(inner over `m`), the reversed sum is `τ^{−2} ∑_m ∑_n (n − m(−1/τ))^{−2} = τ^{−2} G₂(−1/τ)`,
which by `G₂(−1/τ) = τ² G₂(τ) − 2πiτ` equals `G₂(τ) − 2πi/τ`. At `τ = i`: the prescribed
order gives `G₂(i) = π` and the reversed order gives `−π`, which agrees with the direct
substitution `m + ni = i(n − mi)`, giving `−G₂(i)`. So the order is part of the definition of
the value; what fails is absolute (unordered) convergence, not convergence in the other order.
This is what DLMF §20.6 says after 20.6.9: the order of summation matters only at `j = 1`; it
does not say the other order diverges.

**The same holds for the double products of 5.2 (checked for `j = 1`).** With the inner
product over `n` symmetric, `∏_n (1 + z/((m + nτ)π)) = sin((z + mπ)/τ)/sin(mπ/τ)` for `m ≠ 0`,
and the product over `m` of these converges by the same exponential decay; its limit is a
theta function of `z/τ` at `−1/τ`, which differs from `θ₁(z|τ)` by a Gaussian factor. So
"converge only in Eisenstein's order" in the conventions paragraph is false in the same way.
The body of 5.2 is not affected: it says only that the products "do not converge absolutely"
and that the cutoffs matter, both correct.

**Taken from the reporter (read as data in TauCeti pull request 64653).** Its description
states that `hasSum_tsum_iteratedLatticeSum` gives convergence in the prescribed order for
`Im τ ≠ 0` including exponent 2, and that `not_summable_inv_lattice_add_sq` proves the double
series is not summable at exponent 2 for every `τ` and shift. These are newer than the pin; I
did not check their proofs and the verdict does not rest on them. The reporter's example at
`τ = i` matches the computation above.

## Correction

Two items of `TauCetiRoadmap/SpecialFunctionsTheta/README.md` change; no target is deleted and
the definitions, ranges and cited locators stay as they are.

- **Layer 5, target 5.3, first bullet.** Keep the four definitions as iterated sums with the
  inner sum over `m`. Replace the convergence clause by: for `j ≥ 2` the double series converge
  absolutely, so the order is immaterial; for `j = 1` the double series is not absolutely
  convergent (the family over `ℤ × ℤ` is not summable), the iterated sum with inner sum over
  `m` converges and defines the value, and the value depends on the order (DLMF 20.6.6–20.6.9
  and the remark after them). Optionally add as a check: the iterated sum of `δ₂` with inner
  sum over `n` also converges, to `δ₂(τ) − 2πi/τ`; at `τ = i` the two orders give `π` and
  `−π`.
- **Conventions, "Series and products".** Replace "converge only in Eisenstein's order, inner
  over `m`" by: the double products of 5.2 and the weight-two lattice sums of 5.3 do not
  converge absolutely, their value depends on the order of the limits, and they are stated as
  iterated limits in Eisenstein's order, inner over `m`. The rest of the sentence (finite
  cutoffs, pairing around the half-integer shifts, the symmetric cutoff changing the limit)
  stands.
