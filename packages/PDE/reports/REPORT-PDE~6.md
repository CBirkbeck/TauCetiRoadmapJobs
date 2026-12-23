Triage (claude) of REPORT-PDE~6 at b1a9f54
Verdict: confirmed

## Evidence

**The statement in place.** `TauCetiRoadmap/PDE/README.md`, Layer 3, §3.2 "Maximum principles,
the Hopf lemmas and the Aleksandrov–Bakelman–Pucci estimate (C13)", paragraph "The
divergence-form Hopf lemma for weak solutions", last sentence (lines 1560–1564 on main; the
sentence is unchanged since the revision the reporter read). It states a one-dimensional target:
for `−(au' + bu)' + cu' + du ≤ 0` on `(−1, 1)` with `a ∈ C^{0,α}`, `a ≥ λ > 0`, `b ∈ C^{0,α}`,
`c, d ∈ L^q` for some `q > 1`, `b, d` weakly non-positive, and `u ∈ W^{1,2}` continuous with
`u > u(−1) = 0` on `(−1, 1)`, "the flux `a u' + b u` is absolutely continuous and
`liminf_{h↓0} u(−1 + h)/h > 0`". The same paragraph writes the `n ≥ 2` operator as
`Dᵢ(aⁱʲDⱼu + bⁱu) + cⁱDᵢu + du` with `u` a weak supersolution, and the classical Hopf paragraph
just above declares Gilbarg–Trudinger's sign convention. So the sentence asserts two things: the
flux has an absolutely continuous representative, and the Hopf rate holds, for the inequality with
a leading minus sign. Both are false as written. `Suggested.lean` pins only the classical
`hopf_boundary_point`, not this target.

**Checked by hand: the flux is not absolutely continuous (either sign).**

- Gilbarg–Trudinger's sign (`(au' + bu)' + cu' + du ≤ 0`, i.e. `∫ (au' + bu) w' − (cu' + du) w ≥ 0`
  for `w ≥ 0` in `W^{1,2}_0`), `a = 1`, `b = c = d = 0`, `u = min(x + 1, 1 + x/3)`. The two
  branches meet at `x = 0`; `u(−1) = 0`; `u > 0` on `(−1, 1)`; `u` is Lipschitz, so in `W^{1,2}`
  and continuous; `u' = 1` on `(−1, 0)` and `1/3` on `(0, 1)`. For `w ∈ W^{1,2}_0`, `w ≥ 0`:
  `∫ u' w' = (w(0) − w(−1)) + (1/3)(w(1) − w(0)) = (2/3) w(0) ≥ 0`. All hypotheses of the target
  hold (`a = 1` is Hölder, `b = d = 0` are weakly non-positive), and the flux `u'` is a.e. equal
  to a step function with a jump at `0`, hence to no continuous function.
- The README's sign (`−(au' + bu)' + cu' + du ≤ 0`, here `u'' ≥ 0` weakly): the convex corner
  `u = x + 1` on `(−1, 0]`, `u = 1 + 3x` on `[0, 1)` has `∫ u' w' = −2 w(0) ≤ 0`, the same
  boundary data, and a flux jumping from `1` to `3`. So the assertion fails under either reading.

The reason is structural: the inequality says only that the distribution
`−((au' + bu)' + cu' + du)` is non-negative, hence a non-negative Radon measure `μ`, so
`(au' + bu)' = −(cu' + du) − μ`. When `cu' + du` is locally integrable the flux is, a.e., a
function of locally bounded variation whose singular part is the measure `−μ`; it is absolutely
continuous exactly when `μ` is, which holds for weak *solutions* (`μ = 0`) but not for
supersolutions.

**Checked by hand: with the leading minus sign the Hopf conclusion is false.** `a = 1`,
`b = c = d = 0`, `u = (x + 1)²`: smooth, `u(−1) = 0`, `u > 0` on `(−1, 1)`,
`−u'' = −2 ≤ 0`, so every hypothesis of the sentence holds; but `u(−1 + h)/h = h → 0`. With
Gilbarg–Trudinger's sign `u'' = 2 ≤ 0` fails and the example is excluded; in that sign and with
`b = c = d = 0`, `a = 1`, `u` is concave and `u(−1 + h)/h ≥ u(0) > 0` for `0 < h ≤ 1`, as the
target needs. The sentence's sign therefore contradicts both the `n ≥ 2` operator in the same
paragraph and the convention declared above it; the Check in the same section (`u = x + 1`, the
instance "the one-dimensional weak version must produce") is sign-neutral and does not detect it.

**A further imprecision found while checking (not in the report).** With `c ∈ L^q`, `1 < q < 2`,
and `u' ∈ L²`, the product `cu'` need not be integrable, so "weak supersolution" is not defined by
the integral inequality alone under the README's hypotheses (the `n ≥ 2` source has `q > n ≥ 2`,
where the issue does not arise). The integrability of the pairing must be part of the definition,
or `c ∈ L²` assumed.

**Read in the pinned Tau Ceti (statements read, not relied on by name).**
`TauCeti/Analysis/PDE/MaximumPrinciple/IntervalHopf.lean` defines
`TauCeti.PDE.IsIntervalWeakSupersolution a b c d u` for `u ∈ W^{1,2}(x₀, x₁)` as: for every
`w ∈ W^{1,2}_0` with `w ≥ 0` a.e., the pairing `(au' + bu) w' − (cu' + du) w` is integrable and
its integral is `≥ 0`: Gilbarg–Trudinger's sign, integrability inside the definition. The pinned
`TauCeti.PDE.IsIntervalWeakSupersolution.exists_pos_mul_le_intervalRepresentativeL` proves the
Hopf rate (`∃ ε > 0, ∃ δ > 0, ∀ h ∈ (0, δ), ε h ≤ u(x₀ + h)` for the continuous representative)
under `λ ≤ a ≤ Λ` a.e., `λ > 0`, `|b| ≤ β` a.e., `a`, `b` measurable, `c`, `d` integrable, with no
Hölder continuity and no sign condition; its hypotheses are implied by the README's (a Hölder
function on the closed interval is bounded; `L^q ⊆ L¹` on a bounded interval), once the
integrability of the pairing is granted. So the Hopf half of the target is true in
Gilbarg–Trudinger's sign.

**Taken from the reporter, as data** (the merged commit `3d03453` linked in the issue, newer than
the pin; statements read in the patch, not elaborated here):
`TauCeti.PDE.IsIntervalWeakSupersolution.exists_locallyBoundedVariationOn_ae_eq` (same
coefficient hypotheses as the Hopf theorem; conclusion: the flux is a.e. equal on `(x₀, x₁)` to a
function `g` with `LocallyBoundedVariationOn g (Ioo x₀ x₁)`), and in
`TauCeti/Examples/Analysis/PDE/MaximumPrinciple/Interval.lean` the corner example
(`isIntervalWeakSupersolution_intervalCorner`,
`not_exists_continuousOn_gradient_intervalCorner_ae_eq`,
`not_exists_absolutelyContinuousOnInterval_gradient_intervalCorner_ae_eq`). These agree with the
hand computations above; the verdict rests on the hand computations.

**Not affected.** §5.4's "one-dimensional absolutely continuous flux argument of §1.1" concerns
weak *solutions*, for which the flux is absolutely continuous (`μ = 0` above); it stands. The
hypotheses `a, b ∈ C^{0,α}`, `q > 1` and the sign conditions on `b, d` are stronger than needed
but not false; keeping or weakening them is the roadmap's choice.

## Correction

One item changes: `TauCetiRoadmap/PDE/README.md`, Layer 3, §3.2, the last sentence of the
paragraph "The divergence-form Hopf lemma for weak solutions" (the one-dimensional target). It
should say, in substance:

- The operator is written in the sign of the `n ≥ 2` statement and of Gilbarg–Trudinger:
  `(au' + bu)' + cu' + du ≤ 0` on `(−1, 1)`, meaning `∫ ((au' + bu) w' − (cu' + du) w) ≥ 0` for
  every `w ≥ 0` in `W^{1,2}_0(−1, 1)`, with the integrability of this pairing part of the
  definition of a weak supersolution (it is automatic when `c ∈ L²`, not for `c ∈ L^q`,
  `1 < q < 2`).
- Regularity of the flux: `au' + bu` agrees almost everywhere with a function of locally bounded
  variation on `(−1, 1)`; its distributional derivative is `−(cu' + du)` minus a non-negative
  Radon measure. It is absolutely continuous for weak solutions, not for supersolutions.
- The Hopf conclusion `liminf_{h↓0} u(−1 + h)/h > 0` is kept, for `u ∈ W^{1,2}` continuous with
  `u > u(−1) = 0` on `(−1, 1)`. The argument is by monotonicity of the flux, weighted by the
  integrating factor of `c/a`, up to an integrable error, not by absolute continuity. The
  hypotheses may be kept as written or stated in the generality already proved: `λ ≤ a ≤ Λ` and
  `b` bounded, both measurable, `c, d` integrable, no Hölder continuity and no sign condition on
  `b, d`. The paragraph may name
  `TauCeti.PDE.IsIntervalWeakSupersolution.exists_pos_mul_le_intervalRepresentativeL` (pinned)
  as the proved statement.

Consequential wording in the same section, same file:

- §3.2 **Checks**: add the corner `u = min(x + 1, 1 + x/3)` with `a = 1`, `b = c = d = 0`:
  `∫ u' w' = (2/3) w(0) ≥ 0`, flux `1` on `(−1, 0)` and `1/3` on `(0, 1)`, so the flux of a
  supersolution is not continuous; and `u = (x + 1)²`, for which `u'' = 2`, so it is not a
  supersolution in the stated sign and its inward quotient `h → 0` shows the sign cannot be
  reversed.
- §3.2 *Needs*: "for `n = 1`, §1.1 absolutely continuous representatives" stays (the continuous
  representative of `u` and of test functions is what the argument uses); it should not be read as
  absolute continuity of the flux.

No item is deleted; §1.1 and §5.4 are unchanged.
