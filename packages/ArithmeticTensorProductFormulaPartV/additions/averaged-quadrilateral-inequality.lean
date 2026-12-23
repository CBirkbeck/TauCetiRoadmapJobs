/-- 1.4 The averaged quadrilateral inequality: for a finite abelian group `G` and a symmetric real
function `D` on `G × G` satisfying the quadrilateral inequality, the averages
`E(a) = 𝔼_x D(x, x + a)` satisfy `E(a + b) + E(b - a) ≤ 2 E(a) + 2 E(b)`. -/
theorem TauCetiRoadmap.CATZeroSpaces.averaged_quadrilateral_inequality {G : Type*}
    [AddCommGroup G] [Fintype G] {D : G → G → ℝ} (hsymm : ∀ x y, D x y = D y x)
    (hquad : ∀ w x y z, D w y + D x z ≤ D w x + D x y + D y z + D z w) (a b : G) :
    Finset.univ.expect (fun x => D x (x + (a + b))) +
        Finset.univ.expect (fun x => D x (x + (b - a))) ≤
      2 * Finset.univ.expect (fun x => D x (x + a)) +
        2 * Finset.univ.expect (fun x => D x (x + b)) := sorry
