Triage (claude) of REPORT-InfiniteVolumeGibbsPointProcesses~1 at eb05099
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is in the Checks of §3.1 (Layer 3) of
`TauCetiRoadmap/InfiniteVolumeGibbsPointProcesses/README.md`, unchanged on main between the
reporter's revision and `eb05099`:

> `infLocalEnergy`: for `μ = PointMeasure.ofFinset x` and `ξ ∉ x`, it is
> `localEnergy H (x ∩ B(ξ, R)) ξ`, which is `localEnergy H x ξ` when `H` has finite range `R`.

The hypotheses in force are `ξ ∉ x` and `IsFiniteRange H R`, nothing else. So the second clause
asserts `localEnergy H (x ∩ B(ξ, R)) ξ = localEnergy H x ξ` for every finite `x` not containing
`ξ`, including configurations of infinite energy.

**The pinned definitions** (read in `TauCetiRoadmap/InfiniteVolumeGibbsPointProcesses/Suggested.lean`,
section "Layer 3"):

- `localEnergy H x ξ` is `0` when `H x = ⊤`, else `⊤` when `H (insert ξ x) = ⊤`, else the
  difference.
- `IsFiniteRange H R` is `∀ x ξ, ξ ∉ x → H x ≠ ⊤ → localEnergy H x ξ = localEnergy H (x.filter
  fun η => dist ξ η ≤ R) ξ`. It gives the equality only at `H x ≠ ⊤`; the Conventions say this
  restriction is a deliberate adaptation of Dereudre's Definition 5.7.
- `hardCoreEnergy R x` is `0` when all distinct points of `x` are at distance `> R`, else `⊤`.

**Counterexample, worked by hand.** `d = 1`, `R > 0`, `H = hardCoreEnergy R` (finite range `R` by
the §3.4 check), `ξ = 0`, `x = {R/2, 10R, 10.5R}`, so `ξ ∉ x`.

- `dist(10R, 10.5R) = R/2 ≤ R`, so `H x = ⊤` and `localEnergy H x 0 = 0` by the first branch.
- `x ∩ B(0, R) = {R/2}` (the other two points are at distance `10R`, `10.5R > R`).
  `H {R/2} = 0 ≠ ⊤`, and `H {0, R/2} = ⊤` since `dist(0, R/2) = R/2 ≤ R`, so
  `localEnergy H {R/2} 0 = ⊤`.
- Hence `infLocalEnergy H R (ofFinset x) 0 = ⊤ ≠ 0 = localEnergy H x 0`, with all the hypotheses
  of the check satisfied.

The clause is therefore false as written. The roadmap contradicts itself here: the same
configuration is the "`IsFiniteRange`, negative control for the restriction to configurations of
finite energy" a few bullets below in §3.1, which records the values `0` and `∞`, and the
Conventions ("Energies") make the same point. The first clause of the check (the value at
`ofFinset x` is the local energy at the points of `x` in the closed ball) is correct and needs no
hypothesis on `H x`; it is definitional once the local configuration of `ofFinset x` in the ball
is `x ∩ B(ξ, R)`.

**The correct statement.** With the extra hypothesis `H x ≠ ⊤` the equality is exactly
`IsFiniteRange H R` applied to `x` and `ξ`, so it holds.

**From the reporter** (read as data, in the pull request body and diff of
TauCetiProject/TauCeti#64436): the same counterexample, and two declarations in
`TauCeti/Probability/PointProcess/Gibbs/InfLocalEnergy.lean`, newer than the pin:
`infLocalEnergy_ofFinset` (no hypothesis on `H x`; conclusion
`localEnergy H (x.filter fun η ↦ dist ξ η ≤ R) ξ`) and `IsFiniteRange.infLocalEnergy_ofFinset`
with hypotheses `ξ ∉ x` and `H x ≠ ⊤` and conclusion `localEnergy H x ξ`. I read both statements
in the diff; they match the correction below. The verdict rests on the hand computation above,
not on these.

**Scope.** No other item depends on the false clause. `infLocalEnergy` is otherwise used in §3.3
(the GNZ equation, `h(ξ, γ) = infLocalEnergy H R γ ξ`) on infinite configurations, not through
this check; no statement of `Suggested.lean` pins the check, so `Suggested.lean` needs no change.

## Correction

One item changes: `TauCetiRoadmap/InfiniteVolumeGibbsPointProcesses/README.md`, Layer 3, §3.1,
Checks, the first `infLocalEnergy` bullet. It should say:

- `infLocalEnergy`: for `μ = PointMeasure.ofFinset x` and `ξ ∉ x`, it is
  `localEnergy H (x ∩ B(ξ, R)) ξ`; when `H` has finite range `R` and `H x ≠ ⊤`, this is
  `localEnergy H x ξ`. The hypothesis `H x ≠ ⊤` is needed: for the hard core of 3.4 in `ℝ` with
  `ξ = 0` and `x = {R/2, 10R, 10.5R}` the ball gives `∞` and `localEnergy H x ξ = 0`, the
  configuration of the `IsFiniteRange` negative control below.

Nothing else in the README or in `Suggested.lean` changes.
