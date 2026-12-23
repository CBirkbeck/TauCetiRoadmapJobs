Triage (claude) of REPORT-PDE~5 at b1a9f54
Verdict: confirmed

## Evidence

**The statement in place.** `TauCetiRoadmap/PDE/README.md`, Layer 3, §3.4 "Fundamental solution,
Green functions and Perron's method (C15)", second bullet of the list that closes the section's
statement (the anchor is unchanged on main, lines 1779–1780): "The Green function of the ball is
symmetric, positive inside, zero on the sphere and dominated by `Φ`." The section opens with "the
fundamental solution `Φ` of `−Δ` in every dimension" and treats `n = 1, 2` explicitly (the
Newtonian potential theorem "in each dimension including `n = 1, 2`", the planar logarithmic
kernel, and the check `n = 2`: `Φ(x) = −(1/2π) log|x|`); the conventions fix `−ΔΦ = δ`. No
dimension restriction is attached to the bullet, and "dominated by `Φ`" carries no constant, so
the bullet asserts `G(x, y) ≤ Φ(y − x)` for the ball in every dimension.

**Checked by hand: false for `n = 1` and `n = 2`.** With the roadmap's normalization the Green
function of the unit ball is `G(x, y) = Φ(y − x) − Φ(ρ(x, y))`, where the corrector is the radial
profile of `Φ` at `ρ(x, y) = (|x|²|y|² − 2⟨x, y⟩ + 1)^{1/2}` (the dilated distance to the reflected
pole; `ρ = |x − y|` when `|y| = 1`, so `G` vanishes on the sphere). Hence `G ≤ Φ` at `(x, y)`
exactly when the corrector is nonnegative there.

- `n ≥ 3`: `Φ(r) = c_n r^{2−n}` with `c_n > 0`, so the corrector is positive and `G ≤ Φ`
  everywhere. The bullet is right.
- `n = 1`: `Φ(x) = −|x|/2`, and for `x, y ∈ (−1, 1)` one has `ρ = |1 − xy| = 1 − xy`, so
  `G(x, y) = (1 − xy)/2 − |x − y|/2` and `G(x, y) − Φ(y − x) = (1 − xy)/2 > 0` at every pair of
  points of the open interval. For instance `x = 0`, `y = 1/2`: `G = 1/4`, `Φ = −1/4`. A positive
  function cannot be bounded above by a negative one; domination fails everywhere.
- `n = 2`: `Φ(z) = −(1/2π) log|z|`, `ρ = |1 − āz|`, so
  `G(a, z) − Φ(z − a) = (1/2π) log|1 − āz|`, which is positive exactly where `|1 − āz| > 1`. At
  `z = −a` with `a ≠ 0` in the disk, `|1 − āz| = 1 + |a|² > 1`, so `G(a, −a) > Φ(−2a)`. (For
  the pole `a = 0`, `G(0, z) = Φ(z)` and the inequality holds with equality; it fails for every
  other pole.)

**What does hold in every dimension, checked by hand.** For `x ≠ y` in the open unit ball,
`0 < ρ(x, y) ≤ 1 + |x||y| < 2`, `G > 0`, and `Φ` is radially decreasing, so
`0 < G(x, y) ≤ Φ(y − x) − Φ(2) ≤ |Φ(y − x)| + |Φ(2)|` (`Φ(2)` the value of `Φ` at distance `2`).
This bound up to an additive constant is what the integrability of `G(x, ·)` uniformly in `x`
needs, which is the use the bullet serves.

**Read in the pinned Tau Ceti.** `TauCeti/Analysis/PDE/GreenFunction/Ball.lean`:
`TauCeti.ballGreenKernel n x y = newtonianKernel n (y − x) − ballGreenCorrector n x y`, the
corrector being the constant of `newtonianKernel` times the reflection polynomial to the power
`(2 − n)/2`, which matches the formula above; `TauCeti.ballGreenCorrector_nonneg` and
`TauCeti.ballGreenKernel_le_newtonianKernel_sub` carry the hypothesis `n ≠ 1`, so the pin itself
excludes dimension one from the pointwise domination; `TauCeti.abs_ballGreenKernel_le` and
`TauCeti.exists_abs_ballGreenKernel_le` state the bound with the additive constant in every
dimension. `TauCeti.newtonianKernel`
(`TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/Basic.lean`) vanishes identically for `n = 2`
(its normalizing constant is `0⁻¹ = 0`), so the pinned `n ≠ 1` domination is vacuous there and the
genuine planar case is `TauCeti.planarGreenKernel a z = Φ(z − a) − Φ(1 − āz)` with
`Φ = −(2π)⁻¹ log‖·‖` (`TauCeti/Analysis/PDE/GreenFunction/Planar.lean`,
`TauCeti/Analysis/PDE/FundamentalSolution/Planar/Basic.lean`), for which the pin proves only
`TauCeti.abs_planarGreenKernel_le`, `|G(a, z)| ≤ |Φ(z − a)| + |Φ(2)|`, not `G ≤ Φ`.

**Taken from the reporter, as data.** The declarations
`TauCeti.newtonianKernel_sub_lt_ballGreenKernel_one`,
`TauCeti.planarNewtonianKernel_sub_lt_planarGreenKernel_neg` and
`TauCeti.forall_ballGreenKernel_le_newtonianKernel_sub_iff` are newer than the pin. I confirmed
only that the linked commit `f5178964` of `TauCetiProject/TauCeti` adds theorems of these names to
`TauCeti/Analysis/PDE/GreenFunction/Ball.lean` and `TauCeti/Analysis/PDE/GreenFunction/Planar.lean`
(with `planarGreenKernel_le_planarNewtonianKernel_sub_iff`); I did not read their full statements
and the verdict does not rest on them, but on the computations above. Note that for the pinned
Euclidean kernel the characterization can only read "`n ≠ 1`" (the `n = 2` kernel is zero), so
the reporter's "for `n ≥ 3`" is the mathematical statement for the genuine kernels, with the
planar case carried by `planarGreenKernel`.

The other three properties of the bullet (symmetric, positive inside, zero on the sphere) are not
disputed and agree with the pin (`ballGreenKernel_comm`, `ballGreenKernel_pos`,
`ballGreenKernel_eq_zero_of_norm_eq_one_right`, `planarGreenKernel_comm`), positivity being off
the diagonal.

## Correction

One item changes: `TauCetiRoadmap/PDE/README.md`, Layer 3, §3.4, the bullet beginning "The Green
function of the ball is symmetric, positive inside, zero on the sphere and". Restate it as:

- The Green function of the ball is symmetric, positive at distinct points inside and zero on the
  sphere. For `n ≥ 3` it is dominated by `Φ` pointwise, `G(x, y) ≤ Φ(y − x)`. In every dimension,
  `n = 1, 2` included, it is dominated by `Φ` up to an additive constant:
  `0 < G(x, y) ≤ Φ(y − x) − Φ(2) ≤ |Φ(y − x)| + C` for `x ≠ y` in the unit ball, with `Φ(2)` the
  value of `Φ` at distance `2`; so `G(x, ·)` is integrable over the ball uniformly in `x`. The
  pointwise bound `G ≤ Φ` fails for `n = 1`, where `G(x, y) − Φ(y − x) = (1 − xy)/2 > 0`
  throughout, and for `n = 2` at `y = −x` for every pole `x ≠ 0`, where
  `G − Φ = (1/2π) log(1 + |x|²) > 0`.

The two failures could equally go to the section's **Checks** list as a "plausible wrong model"
item; the statement bullet must in any case stop asserting the unrestricted pointwise bound. No
other item, layer or file changes: `TauCetiRoadmap/PDE/Suggested.lean` names no Green kernel and
pins no domination, and this bullet is the only place in the README where the domination is
stated (searched for "dominat"), so no other statement cites the pointwise bound.
