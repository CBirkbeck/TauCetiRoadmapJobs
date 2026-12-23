Triage (claude) of REPORT-DifferentialGeometry~1 at 5a8de11
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is still on main, in the first bullet of **Checks** of
layer 3.5 (Time-dependent flows) of `TauCetiRoadmap/DifferentialGeometry/README.md`. Layer 3.5
introduces `J : TopologicalSpace.Opens ℝ` as an arbitrary open time slab, and the same layer treats
disconnected `J` explicitly (the paragraph "For a disconnected open J, the maximal domain stays
within the connected time component of its initial time" and the third check, with
`J = (0, 1) ∪ (2, 3)`). The anchor carries no restriction on `J`, `t`, `s` or `x`, so it reads as
an identity of total functions for every open `J` and all `t s : ↥J`, `x : M`.

**The definitions it is about** (read by me in `TauCetiRoadmap/DifferentialGeometry/Suggested.lean`,
section `NonautonomousFlows`):

- `timeDependentFlowDomain J v` is the set of `(t, s, x)` with `(t − s, (s, x))` in
  `TauCeti.flowDomain (suspendedTimeField J v)`;
- `timeDependentFlow J v t s x` is `(TauCeti.flowOf (suspendedTimeField J v) (t − s) (s, x)).2`,
  with the docstring "values outside the maximal domain are junk".

The junk value is fixed by the pinned Tau Ceti: `TauCeti.flowOf_of_notMem`
(`TauCeti/Geometry/Manifold/Flow/Basic.lean`) states that `(t, x) ∉ flowDomain v` gives
`flowOf v t x = x`. So off its domain `timeDependentFlow J v t s x` is the second component of
`(s, x)`, that is `x`.

**The counterexample, worked by hand.** `M = ℝ`, `v = 1` (autonomous, smooth),
`J = (0, 1) ∪ (2, 3)`, `s = 1/2`, `t = 5/2`, any `x`.

- An integral curve of the suspension `(1, v)` in `↥J × M` through `(s, x)` is a continuous curve
  into `↥J × M` on an interval of elapsed times containing `0`, whose time component has
  derivative `1`, hence equals `s + τ`. If it were defined at `τ = t − s = 2` it would be defined
  at `τ = 1`, with time component `3/2 ∉ J`. So `(5/2, 1/2, x)` is not in
  `timeDependentFlowDomain J v`. This is the roadmap's own third check of 3.5 (there with
  `v = 0`), and the pinned Tau Ceti states it in general as
  `TauCeti.uIcc_subset_of_mem_timeDependentFlowDomainOn`
  (`TauCeti/Geometry/Manifold/Flow/TimeDependent/TimeSlab.lean`): membership of `(t, s, x)` forces
  `uIcc s t ⊆ J`. The pinned `TauCeti.timeDependentFlowDomainOn` / `TauCeti.timeDependentFlowOn`
  have the same bodies as the roadmap's `timeDependentFlowDomain` / `timeDependentFlow`.
- Hence the left side is the junk value `x`.
- The right side is `TauCeti.flowOf v 2 x = x + 2`: the roadmap's own check in layer 3.2 records
  `TauCeti.flowOf v t x = x + t` and `TauCeti.flowDomain v = univ` for `v = 1` on `ℝ`.
- `x ≠ x + 2`. The anchor is false as written.

**When it is true** (my own check). On the two-time domain the identity holds for every open `J`
and a `C¹` field on a Hausdorff boundaryless manifold: the suspended curve is
`τ ↦ (s + τ, γ(τ))` with `γ` the integral curve of `v` through `x`, and uniqueness identifies
`γ(t − s)` with `flowOf v (t − s) x`. For an autonomous field the domain is exactly
`{(t, s, x) | (t − s, x) ∈ flowDomain v ∧ uIcc s t ⊆ J}`. If `J` is order-connected the second
condition is automatic, so the two domains correspond, and off them both sides are the junk value
`x`; the identity then holds everywhere. Order-connectedness is exactly what fails in the
counterexample.

**Taken from the reporter, read as data.** The merged commit linked in the job adds, in
`TauCeti/Geometry/Manifold/Flow/TimeDependent/TimeSlab/Related.lean` (newer than the pin; I read
the statements in the commit diff), `TauCeti.mem_timeDependentFlowDomainOn_const_iff` (the domain
description above, no regularity), `TauCeti.timeDependentFlowOn_const_eq_flowOf_of_mem` (the
identity on the domain, `C¹` field) and
`TauCeti.timeDependentFlowOn_const_eq_flowOf_of_ordConnected` (the identity everywhere for
order-connected `J`, `C¹` field). Their statements agree with the hand check; the verdict does not
rest on them.

Nothing in the report or the linked commit asks for any action outside this triage.

## Correction

One item changes: `TauCetiRoadmap/DifferentialGeometry/README.md`, layer 3.5, **Checks**, first
bullet, last sentence. `Suggested.lean` is unaffected (the identity is not pinned there), and the
layer's targets, definitions and other checks stand.

Replace the sentence "For an autonomous `v`, `timeDependentFlow J v t s x = TauCeti.flowOf v (t − s) x`."
by a statement of this content:

- For an autonomous `C¹` field `v`, a triple `(t, s, x)` lies in `timeDependentFlowDomain J v`
  exactly when `(t − s, x) ∈ TauCeti.flowDomain v` and every time between `s` and `t` lies in `J`;
  on that domain `timeDependentFlow J v t s x = TauCeti.flowOf v (t − s) x`.
- When `J` is an interval (order-connected) the identity holds for all `t`, `s`, `x`, both sides
  being the junk value `x` off the domain.
- For a disconnected `J` it fails off the domain: `v = 1` on `ℝ`, `J = (0, 1) ∪ (2, 3)`,
  `s = 1/2`, `t = 5/2` gives `timeDependentFlow J v t s x = x` (junk) and
  `TauCeti.flowOf v 2 x = x + 2`.

Once the pin includes the commit linked in the job, the bullet may name the Tau Ceti statements
`TauCeti.mem_timeDependentFlowDomainOn_const_iff`,
`TauCeti.timeDependentFlowOn_const_eq_flowOf_of_mem` and
`TauCeti.timeDependentFlowOn_const_eq_flowOf_of_ordConnected`; at the current pin they are not
present, so the correction should be worded without them or after a pin bump.
