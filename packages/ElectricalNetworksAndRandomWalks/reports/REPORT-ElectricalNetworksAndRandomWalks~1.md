Triage (claude) of REPORT-ElectricalNetworksAndRandomWalks~1 at 9e55963
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/ElectricalNetworksAndRandomWalks/README.md`, Layer 3,
§3.2, bullet *Occupation measures of returning stopping times* (README lines 428–432; the file is
identical at `18206f1ca23f` and at `9e55963`): on a connected network, for a stopping time `T` with
`E_a T < ∞` and `X_T = a` almost surely under `P_a`, the expected number of visits to `x` before
`T` equals `π {x} · E_a T`, with `π` "the stationary law of 1.1". The only hypothesis on the
network is connectivity. §1.1 introduces `π {x} = c(x)/c_G` as a probability measure only "on a
network with `c_G > 0`", and the Conventions fix real division by zero as `0`.

**Connectivity does not give `c_G > 0`.** The Conventions define connectivity as
`N.graph.Connected`, which holds on a one-point `V`, and loops are optional. So the network on one
vertex `a` with `cond a a = 0` satisfies every hypothesis of the bullet and has `c(a) = c_G = 0`.
(This is the only connected case with `c_G = 0`: with two or more vertices every vertex has a
neighbour, so every `c(x) > 0`.)

**Counterexample, worked by hand.** `V = {a}`, `cond = 0`. By the Conventions the walk at a vertex
of weight zero is the point mass, so `P_a` is the constant path. Take `T = 1` (constant, hence a
stopping time): `E_a T = 1 < ∞` and `X_T = a` surely. The visits to `a` before `T` are the single
time `0`, so the left side is `1`. On the right, `π {a} = c(a)/c_G = 0/0 = 0` under the junk-value
convention, so the right side is `0 · 1 = 0`. `1 ≠ 0`. Read without junk values, the right side is
undefined, since §1.1 supplies no stationary law when `c_G = 0`. Either way the bullet is not true
as written. (The actual stationary law here is the point mass at `a`, for which the identity would
hold; the failure is that the formula `c(x)/c_G` is not that law when `c_G = 0`.)

**Pinned declarations I read.** In pinned Tau Ceti,
`TauCeti/Combinatorics/ElectricalNetwork/RandomWalk.lean`:
`stationaryMeasure = ∑ x, ENNReal.ofReal (N.weight x / N.totalWeight) • Measure.dirac x`, whose
docstring says it is the zero measure when the total weight vanishes;
`isProbabilityMeasure_stationaryMeasure` takes `0 < N.totalWeight`; `walkPMF x` is `PMF.pure x`
when `N.weight x` is not positive. These match the Conventions and make the counterexample exact
for the formal objects: left side `1`, right side `0`.

**Taken from the reporter (read as data in the diff of TauCeti pull request 65038).** The new
file `TauCeti/Combinatorics/ElectricalNetwork/Occupation.lean` states
`TauCeti.ElectricalNetwork.lintegral_encard_before_eq_stationaryMeasure_mul` with hypotheses
`N.graph.Preconnected`, `0 < N.totalWeight`, `T` a stopping time for the natural filtration, and
almost surely `ω n = a` whenever `T ω = n`; its conclusion is
`∫⁻ encard {n | n < T ω ∧ ω n = x} = N.stationaryMeasure {x} * ∫⁻ T`, in `ℝ≥0∞`. Its module
docstring notes the loopless singleton as the excluded case. I did not elaborate it (it is newer
than the pin); the verdict rests on the hand counterexample above, not on this declaration. Two
further differences from the roadmap's bullet are generalisations, not corrections: the
finite-mean hypothesis is dropped (return is required only where `T` is finite, and the identity
holds in `ℝ≥0∞`), and `Preconnected` replaces `Connected` (equivalent once a vertex `a` is given).

**Scope of the defect.** Only the occupation bullet is affected. The §3.2 headline
`E_a τ_b + E_b τ_a = c_G R(a ↔ b)` is still right on the loopless singleton (`a = b`, both sides
`0`), and its Route applies the bullet only for `a ≠ b`, where there are at least two vertices and
so `c_G > 0`; `Suggested.lean` does not pin the bullet. The §3.1 Green function assumes `a ≠ z`
and is unaffected.

## Correction

`TauCetiRoadmap/ElectricalNetworksAndRandomWalks/README.md`, Layer 3, §3.2, bullet *Occupation
measures of returning stopping times*: add the hypothesis `c_G > 0` and say what "before" counts.
Restated:

- *Occupation measures of returning stopping times*: on a connected network with `c_G > 0`, if `T`
  is a stopping time with `E_a T < ∞` and `X_T = a` almost surely under `P_a`, then the expected
  number of times `n < T` with `X_n = x` is `π {x} · E_a T`, where `π {x} = c(x)/c_G` is the
  stationary law of 1.1. The hypothesis `c_G > 0` excludes only the single vertex without a loop,
  where the walk stays put, `c(x)/c_G` is the junk value `0`, and `T = 1` gives `1` on the left
  and `0` on the right.

Optionally (a strengthening, not required by the report): the identity holds in `ℝ≥0∞` without
`E_a T < ∞`, assuming only that almost surely `X_T = a` whenever `T` is finite; this is the form
proved as `TauCeti.ElectricalNetwork.lintegral_encard_before_eq_stationaryMeasure_mul`.

In the same section, the Route should note that it applies the occupation identity with `a ≠ b`,
where connectivity gives at least two vertices and hence `c_G > 0`; the case `a = b` of the
headline is the trivial `0 = 0`. No other item, and nothing in
`TauCetiRoadmap/ElectricalNetworksAndRandomWalks/Suggested.lean`, changes.
