/-- 3.5 The **exchange** at the coordinates `i, j, k` of a state `z : ι → ℕ`: with
`μ = min (z i) (z j)`, the coordinates `i` and `j` become `z i - μ + z k` and `z j - μ + z k`, the
coordinate `k` becomes `μ`, and the other coordinates are kept. -/
def TauCetiRoadmap.QueueingNetworksAndReversibility.geometricExchange {ι : Type*} [DecidableEq ι]
    (i j k : ι) (z : ι → ℕ) : ι → ℕ :=
  Function.update (Function.update (Function.update z i (z i - min (z i) (z j) + z k)) j
    (z j - min (z i) (z j) + z k)) k (min (z i) (z j))

/-- 3.5 **Exchanges of independent geometric variables.** Let the coordinates of `ι → ℕ` be
independent geometric variables, the `l`-th with success probability `p l ≠ 0`, so that it takes
the value `n` with probability `(1 - p l) ^ n * p l`. If `i, j, k` are distinct and
`1 - p k = (1 - p i) * (1 - p j)`, the exchange at `(i, j, k)` is an involution and preserves the
joint law. For three variables with ratios `1 - p l` in `(0, 1)`, the equality in law is
Seppäläinen, *Lecture notes on the corner growth model*, Lemma 2.3, p. 11. -/
theorem TauCetiRoadmap.QueueingNetworksAndReversibility.geometricExchange_involutive_map_pi
    {ι : Type*} [Fintype ι] [DecidableEq ι] (p : ι → unitInterval) (hp : ∀ l, p l ≠ 0)
    {i j k : ι} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hρ : 1 - (p k : ℝ) = (1 - (p i : ℝ)) * (1 - (p j : ℝ))) :
    Function.Involutive (TauCetiRoadmap.QueueingNetworksAndReversibility.geometricExchange i j k) ∧
      (MeasureTheory.Measure.pi fun l ↦ ProbabilityTheory.geometricMeasure (p l)).map
          (TauCetiRoadmap.QueueingNetworksAndReversibility.geometricExchange i j k) =
        MeasureTheory.Measure.pi fun l ↦ ProbabilityTheory.geometricMeasure (p l) :=
  sorry
