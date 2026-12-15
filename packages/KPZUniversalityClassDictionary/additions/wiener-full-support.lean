import Mathlib

/-- **Full support of Wiener measure** (§8.4): for a probability measure on `C(ℝ≥0, ℝ)` whose
coordinate process is a standard real Brownian motion, every open set of paths, for the
compact-open topology, that contains a path starting at `0` has positive measure. Since the paths
start at `0` almost surely and they form a closed set, the topological support of the measure is
exactly the set of paths starting at `0`. -/
theorem TauCetiRoadmap.StochasticCalculus.brownian_fullSupport
    (W : MeasureTheory.Measure C(NNReal, ℝ)) [MeasureTheory.IsProbabilityMeasure W]
    (hW : ProbabilityTheory.IsBrownianReal (fun t (ω : C(NNReal, ℝ)) => ω t) W)
    {U : Set C(NNReal, ℝ)} (hU : IsOpen U) {ω : C(NNReal, ℝ)} (hωU : ω ∈ U) (hω : ω 0 = 0) :
    0 < W U := by
  sorry
