/-- 2.1 The distinct out-neighbours `N(S) = E(S × [r])` of a set `S` of left vertices in the
left-regular bipartite multigraph `E : [n] × [r] → [m]`. -/
def TauCetiRoadmap.ExpanderGraphsPartII.leftNeighbours {n r m : ℕ} (E : Fin n × Fin r → Fin m)
    (S : Finset (Fin n)) : Finset (Fin m) :=
  (S ×ˢ (Finset.univ : Finset (Fin r))).image E

/-- 2.1 Expansion `A` up to size `K`: every set `S` of at most `K` left vertices has at least
`A·|S|` distinct out-neighbours. -/
def TauCetiRoadmap.ExpanderGraphsPartII.IsLeftExpander {n r m : ℕ} (E : Fin n × Fin r → Fin m)
    (K : ℕ) (A : ℝ) : Prop :=
  ∀ S : Finset (Fin n), S.card ≤ K →
    A * S.card ≤ (TauCetiRoadmap.ExpanderGraphsPartII.leftNeighbours E S).card

/-- 2.1 The set `S′` of the vertices of `S` none of whose edges ends at a unique neighbour of
`S`: every edge `(i, ℓ)` shares its right end with another edge of `S × [r]`. -/
def TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore {n r m : ℕ} (E : Fin n × Fin r → Fin m)
    (S : Finset (Fin n)) : Finset (Fin n) :=
  S.filter fun i => ∀ ℓ : Fin r,
    1 < ((S ×ˢ (Finset.univ : Finset (Fin r))).filter fun p => E p = E (i, ℓ)).card

/-- 2.1 (1) Under expansion `A` up to size `K`, a set `S` with `|S| ≤ K` has
`A·|S′| ≤ (r − A)·|S|`. -/
theorem TauCetiRoadmap.ExpanderGraphsPartII.card_nonuniqueCore_le {n r m : ℕ}
    (E : Fin n × Fin r → Fin m) {K : ℕ} {A : ℝ}
    (hE : TauCetiRoadmap.ExpanderGraphsPartII.IsLeftExpander E K A) (S : Finset (Fin n))
    (hS : S.card ≤ K) :
    A * (TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore E S).card ≤ ((r : ℝ) - A) * S.card := by
  sorry

/-- 2.1 (2) Peeling terminates: under expansion `A ≥ 2r/3` (and `A > 0`) up to size `K`, a set
`S` with `|S| ≤ K` is emptied by `⌊log₂ |S|⌋ + 1` rounds of `S ↦ S′`. -/
theorem TauCetiRoadmap.ExpanderGraphsPartII.iterate_nonuniqueCore_eq_empty {n r m : ℕ}
    (E : Fin n × Fin r → Fin m) {K : ℕ} {A : ℝ} (hA : 0 < A) (hAr : 2 * (r : ℝ) ≤ 3 * A)
    (hE : TauCetiRoadmap.ExpanderGraphsPartII.IsLeftExpander E K A) (S : Finset (Fin n))
    (hS : S.card ≤ K) :
    (TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore E)^[Nat.log 2 S.card + 1] S = ∅ := by
  sorry

/-- 2.1 (2) The edges chosen by peeling form a matching: if the rounds `S_j` of `S ↦ S′` reach
`∅`, and `pick i` is, for every `i ∈ S_j ∖ S_(j+1)`, an edge of `i` ending at a unique neighbour
of `S_j`, then `i ↦ E(i, pick i)` is injective on `S`. -/
theorem TauCetiRoadmap.ExpanderGraphsPartII.injOn_of_peel {n r m : ℕ}
    (E : Fin n × Fin r → Fin m) (S : Finset (Fin n)) (pick : Fin n → Fin r) {J : ℕ}
    (hJ : (TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore E)^[J] S = ∅)
    (hpick : ∀ j : ℕ, ∀ i ∈ (TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore E)^[j] S \
        (TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore E)^[j + 1] S,
      ((((TauCetiRoadmap.ExpanderGraphsPartII.nonuniqueCore E)^[j] S) ×ˢ
          (Finset.univ : Finset (Fin r))).filter fun p => E p = E (i, pick i)).card = 1) :
    Set.InjOn (fun i => E (i, pick i)) (S : Set (Fin n)) := by
  sorry
