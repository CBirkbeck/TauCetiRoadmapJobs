Triage (claude) of REPORT-PDE~3 at ec2ce9d
Verdict: confirmed

## Evidence

**The statement in place.** `TauCetiRoadmap/PDE/README.md`, Layer 6, §6.4 "Parabolic Hölder
spaces, calculus and traces (F27.1)", **Checks**, bullet "The seminorms" (the anchor is unchanged
on main, line 2891). The section's conventions fix `0 < α < 1`, `T > 0`, and define `[v]_{t,γ}`
as the real value of `⨆_x eHolderNorm γ (t ↦ v(x,t))` on the closed time interval, "used with
`γ = (1+α)/2`"; the pinned Tau Ceti definition `TauCeti.timeEHolderNorm`
(`TauCeti/Analysis/PDE/Parabolic/SpaceTime/Holder.lean`) is exactly that supremum, with the
ordinary distance `|t − s|` on the interval. The bullet fixes `u(x,t) = t^{(1+α)/2}` on `[0, T]`,
states `[u]_{t,(1+α)/2} ≤ 1`, and continues "while its `(1+α)/2`-seminorm computed with the
exponent `α/2` in place of `γ` is unbounded near `t = 0`". The subject ("its") is the same `u`,
and `γ` is the seminorm exponent of the conventions, so the clause asserts that the temporal
`α/2`-seminorm of `t^{(1+α)/2}` on `[0, T]` is infinite.

**Checked by hand: that assertion is false.** Put `γ = (1+α)/2 ∈ (1/2, 1)`. For `0 ≤ s ≤ t ≤ T`,
subadditivity of `r ↦ r^γ` (`γ ≤ 1`) gives `t^γ − s^γ ≤ (t − s)^γ`, hence

`|t^γ − s^γ| / |t − s|^{α/2} ≤ |t − s|^{γ − α/2} = |t − s|^{1/2} ≤ √T`.

At `t = T`, `s = 0` the quotient is `T^γ / T^{α/2} = √T`. So `[u]_{t,α/2} = √T`: finite, and
attained at the far end of the interval, not near `t = 0` (near `t = 0` the quotient tends to `0`).
The function does not depend on `x`, so the supremum over `x` changes nothing.

**The only reading under which the clause is true** replaces `γ` in the *function* rather than in
the seminorm: `t^{α/2}` has `|t^{α/2} − 0|/t^{(1+α)/2} = t^{−1/2} → ∞` as `t → 0`, so its
`(1+α)/2`-seminorm is infinite. The wording does not say this (the seminorm is called "its", that
of `t^{(1+α)/2}`), and a formaliser read it the other way; the bullet is at best ambiguous and
false in its natural reading. This is why the verdict is `confirmed` and not `rejected`.

**The bullet's conclusion stands, with another witness.** Checked by hand for `u = √t` on `[0, T]`:
`|√t − √s| ≤ |t − s|^{1/2} = |t − s|^{α/2} |t − s|^{(1−α)/2} ≤ T^{(1−α)/2} |t − s|^{α/2}`, so
`[u]_{t,α/2} ≤ T^{(1−α)/2}` is finite; and at `s = 0`,
`√t / t^{(1+α)/2} = t^{−α/2} → ∞` as `t → 0` (using `α > 0`), so `[u]_{t,(1+α)/2}` is infinite.
This agrees with the next bullet of the same Checks list ("The spaces of odd order"), which
already uses `√t` for the same unboundedness, so the correction introduces no new object.

**Taken from the reporter, as data.** `TauCeti.timeEHolderNorm_div_two_rpow_time_eq_sqrt` is not
in the pinned Tau Ceti. I read its statement in the linked commit (`f0ed5f0e` of
`TauCetiProject/TauCeti`, file `TauCeti/Analysis/PDE/Parabolic/Holder/Examples.lean`): for
`α ≤ 1` and real `T`, `timeEHolderNorm (α / 2)` of `p ↦ p.time ^ ((1 + α) / 2)` on the slab
`E × [0, T]` equals `ENNReal.ofReal √T`. That is the value computed above; I did not elaborate
the proof, and the verdict rests on the hand computation, not on the name. `Suggested.lean` pins
nothing about this example.

## Correction

One item changes: `TauCetiRoadmap/PDE/README.md`, Layer 6, §6.4 (F27.1), **Checks**, bullet
"The seminorms", its second half (from "`u(x,t) = t^{(1+α)/2}` on `[0, T]`" to the end). The
first half (`sin x₁`) and the conclusion are kept. It should say:

- `u(x,t) = t^{(1+α)/2}` on `[0, T]` has `[u]_{t,(1+α)/2} ≤ 1`, since `s ↦ s^γ` is `γ`-Hölder
  with constant `1` for `0 < γ ≤ 1`, and its temporal `α/2`-seminorm is also finite, equal to
  `√T` (bounded by `|t − s|^{1/2} ≤ √T`, attained at `t = T`, `s = 0`); whereas `u = √t` has
  finite temporal `α/2`-seminorm (at most `T^{(1−α)/2}`) and infinite temporal
  `(1+α)/2`-seminorm, since `√t / t^{(1+α)/2} = t^{−α/2}` is unbounded near `t = 0`; so the two
  temporal exponents are not interchangeable.

No other layer, target or `Suggested.lean` statement depends on the false clause; the following
bullet ("The spaces of odd order") is correct as written and needs no change.
