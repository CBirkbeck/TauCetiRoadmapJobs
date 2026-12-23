Triage (claude) of REPORT-MonteCarloMultilevelAndSDESchemes~1 at 45ea228
Verdict: rejected

## Evidence

**What the roadmap asserts.** In `TauCetiRoadmap/MonteCarloMultilevelAndSDESchemes/Suggested.lean`
(section `Theta`, targets 5.1 and 5.2 of Layer 5) `integral_sq_theta_eq` says: for a probability
measure `P`, a process `B` with `IsFilteredBrownian F P B`, a step `h : ℝ≥0`, reals `r σ θ x` with
`1 - θ r h ≠ 0`, and `U` with `U 0 = x` and
`(1 - θ r h) U (n+1) = (1 + (1 - θ) r h + σ ΔBₙ) U n` pointwise, `∫ U n ² dP = Rⁿ x²` with
`R = thetaAmplification r σ θ h`. `theta_meanSquare_stability` adds `0 < h`, `x ≠ 0` and concludes
that the second moments tend to `0` iff `r + σ²/2 + (1 - 2θ) r² h / 2 < 0`. `IsFilteredBrownian`
is declared in the same file (section `LocalCopies`) as `IsBrownianReal B P ∧ StronglyAdapted F B ∧`
independence of every increment `B t - B s`, `s ≤ t`, from `F s`; the file header and
`TauCetiRoadmap/MonteCarloMultilevelAndSDESchemes/README.md` (Conventions; "From StochasticCalculus")
say it is a verbatim copy of StochasticCalculus §1.3, and I compared it with
`TauCetiRoadmap/StochasticCalculus/Suggested.lean`: the two definitions are identical. The `Theta`
section and the definition of `IsFilteredBrownian` are unchanged between the reporter's commit
`d5679ba88256` and main `45ea228` (the diff of the file between them touches only the local copy
of `IsItoIntegral` and the imports), so the anchor is read as the reporter read it.

**The pin is not unprovable.** Checked myself:

- The statement is well formed in its own file: it is typed on a definition the file declares,
  built from Mathlib's `IsBrownianReal`, `StronglyAdapted`, `Indep`. Stating a prototype on a
  declared local copy of a supplier's definition is the roadmap's stated convention; a prototype
  is not expected to exist word for word on Tau Ceti main. "Cannot be stated on main as written"
  is therefore not a defect of the pin.
- The statement is true. With `1 - θ r h ≠ 0` the recursion gives
  `U (n+1) = (1 - θ r h)⁻¹ (a + σ ΔBₙ) U n`, `a = 1 + (1 - θ) r h`; by induction `U n` is
  `F (n h)`-measurable (`U 0` is constant, `B` is adapted), `ΔBₙ` is independent of `F (n h)` and
  is `N(0, h)`, so `E U(n+1)² = (a² + σ² h)/(1 - θ r h)² · E U n² = R · E U n²`, and
  `E U 0² = x²`. For 5.2, `R ≥ 0` and `x ≠ 0`, so `Rⁿ x² → 0` iff `R < 1`, and
  `(a² + σ² h) - (1 - θ r h)² = 2h (r + σ²/2 + (1 - 2θ) r² h / 2)` (expanded by hand), which
  with `h > 0` gives the stated criterion.
- The reporter's own account agrees: it says the pinned local definition implies the hypothesis
  used on main, "so the pinned prototypes follow". The diff of
  https://github.com/TauCetiProject/TauCeti/pull/57567 (read as data; the file
  `TauCeti/Probability/SDE/ThetaMethod.lean` is newer than the pin) proves the two theorems from
  `TauCeti.Probability.IsFilteredPreBrownianReal F B P` without `hden` and without the
  probability instance. That hypothesis is weaker than the pin's: in the pinned Tau Ceti,
  `TauCeti/Probability/BrownianMotion/Filtered.lean` declares `IsFilteredPreBrownianReal` as
  `IsPreBrownianReal W P` with `Adapted ℱ W` and the same increment independence, and Mathlib's
  `IsBrownianReal` extends `IsPreBrownianReal` (`Mathlib/Probability/BrownianMotion/Basic.lean`).
  So the merged theorems imply the pinned ones; nothing named under "refutes" is refuted, the two
  names there being the roadmap's own prototypes.

**The dropped hypotheses are redundant, not wrong.** Checked by hand: if `1 - θ r h = 0` then
`h ≠ 0`, `θ r h = 1`, and `a = r h ≠ 0`; the recursion reads `0 = (a + σ ΔBₙ) U n` for all `ω`,
and `a + σ ΔBₙ` is Gaussian with mean `a ≠ 0` (Dirac at `a` if `σ = 0`), hence almost surely
nonzero, so `U n = 0` almost surely for every `n`, in particular `x = 0`, and both sides of 5.1
are `0`; in 5.2 the case is excluded by `x ≠ 0`. Likewise `IsBrownianReal B P` makes `P` a
probability measure (the law of `B 0` is a probability measure pushed forward from `P`). So
`hden` and `[IsProbabilityMeasure P]` can be dropped, but with them the pinned statements are
still true, and each is the non-degenerate case in which the recursion defines a scheme at all:
without `hden` the only admissible data are `x = 0`, `U n = 0` almost surely. The README's check
"the second-moment identity carries the hypothesis 1 − θrh ≠ 0" (§5.1, Checks) records that the
hypothesis is carried; it does not assert that the identity fails without it, and the companion
check for `thetaAmplification_lt_one_cases` (§5.2, θ = ½, r = 4, h = ½), where the hypothesis is
needed, is correct. Carrying an explicit non-degeneracy hypothesis and the probability instance
that the roadmap's Conventions put on every probability space is a choice the roadmap may make;
the implementation's stronger form satisfies the pin.

**Conclusion.** The anchor is a correct and provable statement; the report's kind
(`unprovable-pin`) does not apply. The differences are deviations of the Tau Ceti pull request in
the direction of generality (pre-Brownian instead of Brownian, two redundant hypotheses dropped),
not errors of the roadmap. A person revising the roadmap for another reason may note in §5.1 that
`hden` is implied when `x ≠ 0` and that only the pre-Brownian part of `IsFilteredBrownian` is used
in Layer 5; neither is required for correctness.
