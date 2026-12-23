/-- 6.4 The wedge of copies of `[0, ∞)` indexed by `ρ`, glued at `0`, realised as the union of
the coordinate half-axes `{r · e_δ : r ≥ 0}` of `ℓ¹(ρ)`: the distance of `r · e_δ` and
`r′ · e_δ′` is `|r − r′|` for `δ = δ′` and `r + r′` otherwise. -/
def TauCetiRoadmap.CATZeroSpaces.wedgeOfRays (ρ : Type*) [DecidableEq ρ] :
    Set (lp (fun _ : ρ => ℝ) 1) :=
  {v | ∃ (δ : ρ) (r : ℝ), 0 ≤ r ∧ ⇑v = Pi.single δ r}

/-- 6.4 Wedges of rays: for a nonempty `ρ`, the wedge is complete, geodesic and satisfies the
four-point condition, so it is a complete real tree, and it is CAT(0); if `ρ` has at least two
elements, any two points lie on a geodesic line through the vertex. -/
theorem TauCetiRoadmap.CATZeroSpaces.wedgeOfRays_properties {ρ : Type*} [DecidableEq ρ]
    [Nonempty ρ] :
    CompleteSpace (wedgeOfRays ρ) ∧ IsGeodesicSpace (wedgeOfRays ρ) ∧
      (∀ x y z w : wedgeOfRays ρ,
        dist x y + dist z w ≤ max (dist x z + dist y w) (dist x w + dist y z)) ∧
      IsCATZeroSpace (wedgeOfRays ρ) ∧
      (Nontrivial ρ → ∀ x y : wedgeOfRays ρ, ∃ c : ℝ → wedgeOfRays ρ, Isometry c ∧
        ((c 0 : wedgeOfRays ρ) : lp (fun _ : ρ => ℝ) 1) = 0 ∧ x ∈ range c ∧ y ∈ range c) :=
  sorry
