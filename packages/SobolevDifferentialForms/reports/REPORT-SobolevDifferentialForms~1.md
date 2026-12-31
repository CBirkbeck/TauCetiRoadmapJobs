Triage (claude) of REPORT-SobolevDifferentialForms~1 at 935eb38
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/SobolevDifferentialForms/README.md` §7.2 (Layer 7), first
sentence, unchanged between `3955cab36a40` and `935eb38`: for *every* chart of a domain satisfying
`Set.IsLipschitzDomainWith`, the chart region (the part of the open product cylinder above the graph) is
the image of `Q = (0,1)ⁿ` under a bi-Lipschitz homeomorphism of `E`. The quantifier is over all charts
the predicate admits, with no restriction on the radii.

**What the pinned definition admits** (read by me in the pinned Tau Ceti,
`TauCeti/Analysis/Sobolev/LipschitzDomain/Basic.lean`). By `Set.isLipschitzChartWith_iff`, a chart
`Omega.IsLipschitzChartWith L e φ a b` is exactly: `0 < a`, `0 < b`, `φ 0 = 0`, `LipschitzWith L φ`, and for
every `z` in `normalCylinder a b = {|z.fst| < a, ‖z.snd‖ < b}`, `e.symm z ∈ Omega ↔ φ z.snd < z.fst`.
Nothing relates `a` to `L·b`: the graph is not required to stay below the ceiling `t = a` over the
tangential ball of radius `b`. The pinned library itself treats this as a restriction to be imposed
afterwards (`Set.IsLipschitzChartWith.exists_mono_radii_two_mul_lt` narrows `b` to get `2·L·b' < a`).

**Counterexample, worked by hand.** Plane, coordinates `(t, y)`, `φ(y) = 1 − |y − 1|`: `φ(0) = 0`, `φ` is
`1`-Lipschitz. `Ω` = the open epigraph `{φ(y) < t}`; it satisfies `Set.IsLipschitzDomainWith 1` by the
pinned `LipschitzWith.isLipschitzDomainWith_normalEpigraph`
(`TauCeti/Analysis/Sobolev/LipschitzDomain/Epigraph.lean`). With `e` the identity, `a = 1`, `b = 3`, the
five conditions of `isLipschitzChartWith_iff` hold (the membership condition holds on all of the plane),
so this is a chart of `Ω` centred at the frontier point `0`. Its region is
`R = {(t, y) : |y| < 3, 1 − |y − 1| < t < 1}`. Over `y = 1` the condition is `1 < t < 1`: empty. Over
`y = 0` and over `y = 2` it is `0 < t < 1`: non-empty. So `R = (R ∩ {y < 1}) ⊔ (R ∩ {y > 1})` is a union of
two disjoint non-empty open sets, hence disconnected, hence not the continuous image of the connected
set `Q`. The same `φ` in the first tangential coordinate gives the counterexample for every `n ≥ 2`
(for `n = 1` the region is an interval and the sentence is true). The sentence is therefore false as
written.

**Taken from the reporter** (TauCeti pull request 75500, read as data, not checked in Lean by me since the
declarations are newer than the pin): the same counterexample is said to be formalised as
`Set.IsLipschitzChartWith.exists_not_isPreconnected_inter_normalCylinder`, and the corrected statement
proved under `3·L·b < a`, with `Set.IsLipschitzChartWith.exists_mono_radii_image_boxDomain_zero_one` giving
existence of a narrowing. My verdict rests on the hand computation above, not on these names.

**The corrected statement is true** (my check). If `L·b < a`, then `|φ(s)| ≤ L‖s‖ < a` on `‖s‖ < b`, so the
region is `{‖s‖ < b, φ(s) < t < a}`. The shear `(t, s) ↦ (t − φ(s), s)` is a bi-Lipschitz homeomorphism of
the whole space (constants in terms of `L`) taking it to `{‖s‖ < b, 0 < t < h(s)}` with `h = a − φ`
Lipschitz and `a − L·b < h < a + L·b`. That set is bounded, open and star-shaped with respect to a ball
(radius controlled by `a − L·b`, `b`, `L`), so its gauge rescaling to a ball, then to `Q`, is a global
bi-Lipschitz homeomorphism with constants in terms of `L`, `a`, `b`, `n`. Every chart can be narrowed to
`L·b' < a` by the pinned `mono_radii` lemmas, keeping `e`, `φ`, `a`.

**Scope of the damage.** The second sentence of §7.2 (finite cover of a bounded Lipschitz domain by open
`Uᵢ` with `Uᵢ ∩ Ω` a bi-Lipschitz image of `Q`) is what §7.3 uses ("§7.2's cover"), and it stays true:
narrowed charts at frontier points plus cubes inside `Ω`, finitely many by compactness of the closure.
`Suggested.lean` pins nothing from §7.2. The three Checks of §7.2 are unaffected. Only the first
sentence needs restating.

## Correction

`TauCetiRoadmap/SobolevDifferentialForms/README.md`, Layer 7, §7.2, first sentence. Restate, keeping the
item:

- A chart region of a domain satisfying `Set.IsLipschitzDomainWith` (the part of the open product
  cylinder above the Lipschitz graph) need not be connected when the cylinder is wide relative to its
  height. For a chart `Set.IsLipschitzChartWith L e φ a b` whose tangential radius is small against its
  normal radius, `L·b < a` (any fixed sufficient smallness condition of this shape, such as
  `3·L·b < a`, is acceptable), the chart region is the image of `Q` under a bi-Lipschitz homeomorphism
  of `E`, with constants in terms of `L`, the radii `a`, `b` and `n`. Every chart restricts, with the
  same coordinates, graph and normal radius and a smaller tangential radius, to one satisfying this
  condition.

The second sentence (finite cover with each `Uᵢ ∩ Ω` a bi-Lipschitz image of `Q`) stands as written; the
`Uᵢ` are narrowed chart cylinders at frontier points together with cubes inside `Ω`. Optionally add to
the Checks of §7.2: graph `φ(y) = 1 − |y − 1|` with `a = 1`, `b = 3` gives a disconnected region, and
narrowing to `b < 1` gives a connected one. No change to §7.3, to other layers or to `Suggested.lean`.
