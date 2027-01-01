Triage (claude) of REPORT-HolomorphicDiscreteSeriesOfUnitaryGroups~1 at 3429993
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/README.md`, Layer 5,
§5.4 (a) (line 1392, identical at `541c6216a626` and on main): if `l` has gap `h` and `n ≥ 1`, then `|c_λ(g)| ≤ 1`
and `|c_λ(g)| ≤ (2/‖g‖)^c` "for every integer `c ≤ h`" and `g ∈ G`. The gap `h` is a natural number (§4.1 (c)), `‖g‖`
is the operator norm (Conventions), and nothing in the Conventions or in §4.1 restricts "integer" to non-negative
integers. As written, the quantifier therefore includes every negative integer `c`. `Suggested.lean` does not pin
this statement.

**Counterexample, worked by hand from the roadmap's own definitions (§4.1 (a), (d)).** Take any `ε`, any `l` with a
gap, `n ≥ 1`, and `g = 1`.
- The block diagonal part is `a_1 = 1`, so `c_λ(1) = Ξ_l(1, 1)`.
- Every principal minor of the identity is `1`, so `m_w(1) = 1` for every `w`; for `k ∈ K` (unitary) `k*·1·k = 1`,
  so the denominator `m_{−(λ+ρ)}(k*zk)` is `1` for all `k`.
- Hence `Ξ_l(1, 1) = (∫_K |m_Λ(k)|² dk)/‖m_Λ‖²_K = 1`; the normalising integral is non-zero because `m_Λ` is
  continuous near `1` with `m_Λ(1) = 1`.
- `‖1‖ = 1` for `n ≥ 1`.

So at `g = 1` the second inequality reads `1 ≤ 2^c`, which fails for every integer `c < 0` (for `c = −1`: `1 ≤ 1/2`).
The statement is false exactly on the negative part of its range; for `0 ≤ c ≤ h` there is no obstruction (`c = 0`
is the first inequality `|c_λ| ≤ 1`).

**The intended range is non-negative.** The section's own method derives (a) from `|c_λ(g)| ≤ |det a_g|^{−h/2}` and
`|det a_g| ≥ (‖g‖/2)²`; a smaller exponent `c` is reached because a parameter of gap `h` has gap `c` for every natural
number `c ≤ h` (§4.1 (c) defines gaps only for `h ∈ ℕ`), which gives nothing for negative `c`. Every use of (a) in the README takes a positive exponent (§5.5 (e): `c > 8n²`; §9.7: `d > 8n²`; the
closing remark of §5.4: "exponents up to the gap itself").

**From the reporter, read as data.** The merged file
`TauCeti/RepresentationTheory/DiscreteSeries/FlenstedJensen/Decay.lean` at `1cb3d8e` of `TauCetiProject/TauCeti`
(newer than the pin) states the decay with `{h c : ℕ}` and `hc : c ≤ h`
(`TauCeti.DiscreteSeries.norm_flenstedJensen_sq_mul_norm_det_compactPart_pow_le_one_of_hasGap`, and
`TauCeti.DiscreteSeries.norm_flenstedJensen_le_pow` in the module's list of results), i.e. the corrected range. I read
the statements only; the verdict rests on the counterexample above, not on them.

**Not affected.** §5.4 (c) also says "for every integer `c ≤ 500n³ + A` there is `C_f` with
`|f(g)| ≤ C_f(2/‖g‖)^c`". That is true for negative `c` too, because the constant `C_f` may depend on `c`: `f` is
bounded (case `c = 0`) and `(2/‖g‖)^c ≥ 2^c > 0` for `c < 0`, as `‖g‖ ≥ 1` on `G` (`‖g⁻¹‖ = ‖g‖`). It is not wrong,
but the same wording change would make the two items uniform.

## Correction

Layer 5, §5.4 (a) of `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/README.md`: restrict the
exponent to natural numbers. The item should read, in substance:

(a) if `l` has gap `h` and `n ≥ 1`, then `|c_λ(g)| ≤ 1` and `|c_λ(g)| ≤ (2/‖g‖)^c` for every natural number `c ≤ h`
(that is, every integer `0 ≤ c ≤ h`) and every `g ∈ G`.

Nothing else in (a) changes, and no other item depends on negative exponents. Optionally, for uniformity, §5.4 (c)
in the same file may say "for every natural number `c ≤ 500n³ + A`"; this is a wording alignment, not a correction of
a false statement.
