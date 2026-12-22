/-- 6.6 Splitting: let `D` be a set of pairs `(i, j)` of integers with `i < j`, no two of which
cross (`p.1 < q.1 < p.2 < q.2`), and let `a + 2 ≤ b` be integers such that `(a, b)` crosses no
member of `D`. Then some `m` with `a < m < b` has neither `(a, m)` nor `(m, b)` crossing a member of
`D`; two pairs `(a, b)` and `(i, j)` cross when `a < i < b < j` or `i < a < j < b`. -/
theorem TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses.exists_split_of_not_crosses
    (D : Set (ℤ × ℤ)) (hD : ∀ p ∈ D, p.1 < p.2)
    (hnc : ∀ p ∈ D, ∀ q ∈ D, ¬(p.1 < q.1 ∧ q.1 < p.2 ∧ p.2 < q.2))
    {a b : ℤ} (hab : a + 2 ≤ b)
    (hcross : ∀ q ∈ D, ¬(a < q.1 ∧ q.1 < b ∧ b < q.2) ∧ ¬(q.1 < a ∧ a < q.2 ∧ q.2 < b)) :
    ∃ m, a < m ∧ m < b ∧ ∀ q ∈ D,
      (¬(a < q.1 ∧ q.1 < m ∧ m < q.2) ∧ ¬(q.1 < a ∧ a < q.2 ∧ q.2 < m)) ∧
        (¬(m < q.1 ∧ q.1 < b ∧ b < q.2) ∧ ¬(q.1 < m ∧ m < q.2 ∧ q.2 < b)) := by
  sorry
