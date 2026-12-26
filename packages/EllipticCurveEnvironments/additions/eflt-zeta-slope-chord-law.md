### 4.5 The chord law with ζ-slope

- **Chord law with `ζ`-slope** (`weierstrassZeta_chord_law`): for `z`, `w` with `z`, `w`,
  `z + w ∉ Λ`, put `m = 2(ζ(z + w) − ζ(z) − ζ(w))`, with `ζ` Tau Ceti's
  `PeriodPair.weierstrassZeta`. Then `℘′(z) − ℘′(w) = m(℘(z) − ℘(w))`,
  `℘(z + w) = m²/4 − ℘(z) − ℘(w)`, `℘′(z + w) = m(℘(z) − ℘(z + w)) − ℘′(z)` and
  `℘″(z) = 2(℘(z) − ℘(z + w))(℘(z) − ℘(w)) + m℘′(z)`. So `m` is the slope of the chord through
  `(℘(z), ℘′(z))` and `(℘(w), ℘′(w))` when `℘(z) ≠ ℘(w)`, and of the tangent when `z − w ∈ Λ`.
  Where `℘(z) ≠ ℘(w)`, `m` is the slope `(℘′(z) − ℘′(w))/(℘(z) − ℘(w))` of the addition theorems
  of §4.3 (Tau Ceti `PeriodPair.weierstrassZeta_add`), and the first three identities are those
  theorems; the statement adds the case `z − w ∈ Λ` and the identity for `℘″`.

*Proof route.* Fix `w ∉ Λ`. The function `F(z) = ζ(z + w) − ζ(z) − ζ(w)` is elliptic, the
quasi-periods of `ζ` cancelling (§3.1), and so is `G(z) = (℘′(z) − ℘′(w))/(2(℘(z) − ℘(w)))`. At `0`
both are `−1/z − ℘(w)z + O(z²)`, from `℘ = z⁻² + O(z²)`, `℘′ = −2z⁻³ + O(z)` and
`ζ = z⁻¹ + O(z³)`; at `−w` both have a simple pole of residue `1` (`℘ − ℘(w)` vanishes there simply,
with derivative `−℘′(w) ≠ 0`, if `2w ∉ Λ`, and doubly, with `℘″(w) ≠ 0`, if `2w ∈ Λ`, `℘(w)` then
being a simple root of `4X³ − g₂X − g₃`); at `w` with `2w ∉ Λ`, `G` is regular. So `F − G` is
elliptic without poles, constant by §2.1, and `0` at `0`: this is the first identity where
`℘(z) ≠ ℘(w)`. Where `℘(z) = ℘(w)` and `z + w ∉ Λ`, `z − w ∈ Λ` and both sides of the first
identity are `0`. The second and third identities are §4.3 where `℘(z) ≠ ℘(w)`, extended by
continuity in `z` to `z ∈ w + Λ`, where `2w ∉ Λ` and `F` is continuous. The fourth: differentiate
the first identity in `z` on the open set of `z` with `z`, `z + w ∉ Λ`, with `F′(z) = ℘(z) − ℘(z + w)`
(Tau Ceti `PeriodPair.hasDerivAt_weierstrassZeta`, `ζ′ = −℘`). Alternatively, at `z = w` the
identity `2ζ(2z) = ℘″(z)/℘′(z) + 4ζ(z)` is the logarithmic derivative of the duplication formula
`σ(2z) = −℘′(z)σ(z)⁴` (Tau Ceti `PeriodPair.weierstrassSigma_two_mul`,
`PeriodPair.logDeriv_weierstrassSigma`), and it gives the tangent case `m = ℘″(w)/℘′(w)` directly.

*Needs:* §§2.1, 3.1 and 4.3; Mathlib `PeriodPair.derivWeierstrassP_sq`; Tau Ceti
`PeriodPair.weierstrassZeta_add`, `PeriodPair.weierstrassZeta_add_coe`,
`PeriodPair.hasDerivAt_weierstrassZeta`, `PeriodPair.deriv_derivWeierstrassP`;
for the alternative route Tau Ceti `PeriodPair.weierstrassSigma_two_mul`,
`PeriodPair.logDeriv_weierstrassSigma`.

**Checks.**

- At `τ = 0.3 + 1.1i` and `z = w = 0.13 + 0.21i` (so `2w ∉ Λ`), `m` and `℘″(w)/℘′(w)` are both
  `−6.02297 + 10.49673i`: the tangent slope `dY/dX` of `Y² = 4X³ − g₂X − g₃`. Negative control: the
  slope `ζ(2w) − 2ζ(w)` without the factor `2` gives `−3.01149 + 5.24836i`.
- At `τ = 0.3 + 1.1i`, `z = 0.23 + 0.17i`, `w = −0.31 + 0.42i`, `m` and
  `(℘′(z) − ℘′(w))/(℘(z) − ℘(w))` are both `−3.93902 + 4.44999i`, and `℘″(z)` and
  `2(℘(z) − ℘(z + w))(℘(z) − ℘(w)) + m℘′(z)` are both `−725.48810 − 490.40810i`.
- For `z = w` the hypothesis `z + w ∉ Λ` excludes the half-periods, where `℘′(w) = 0` and the
  tangent is vertical.
