/-- 5.3 The flat strip for two flats, under three inequalities read at the points of the flats:
let `d` be a symmetric real function on `S` with the triangle inequality, `E` a finite-dimensional
real inner product space and `f, g : E → S` isometric for `d`, with `d(f x, g x)` bounded. If
Busemann convexity holds along the two charts (`h₁`), the CN inequality holds along `g` seen from
the points of `f` (`h₂`), and the quadrilateral inequality holds at any four points of the two
flats (`h₃`), then `d(f (x + z), g (y + z)) = d(f x, g y)`, some `o` minimises `y ↦ d(f 0, g y)`,
and for every such `o`, `d(f x, g (o + y))² = d(f 0, g o)² + ‖x - y‖²`. -/
theorem TauCetiRoadmap.CATZeroSpaces.flat_strip_of_flats_of_inequalities {S E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] {d : S → S → ℝ}
    (hsymm : ∀ p q, d p q = d q p) (htri : ∀ p q r, d p r ≤ d p q + d q r) {f g : E → S}
    (hf : ∀ x y, d (f x) (f y) = ‖x - y‖) (hg : ∀ x y, d (g x) (g y) = ‖x - y‖)
    (hb : BddAbove (Set.range fun x => d (f x) (g x)))
    (h₁ : ∀ x x' y y' : E, ∀ t ∈ Set.Icc (0 : ℝ) 1,
      d (f (AffineMap.lineMap x x' t)) (g (AffineMap.lineMap y y' t)) ≤
        (1 - t) * d (f x) (g y) + t * d (f x') (g y'))
    (h₂ : ∀ x y y' : E, ∀ t ∈ Set.Icc (0 : ℝ) 1,
      d (f x) (g (AffineMap.lineMap y y' t)) ^ 2 ≤
        (1 - t) * d (f x) (g y) ^ 2 + t * d (f x) (g y') ^ 2 - t * (1 - t) * ‖y - y'‖ ^ 2)
    (h₃ : ∀ p ∈ Set.range f ∪ Set.range g, ∀ q ∈ Set.range f ∪ Set.range g,
      ∀ r ∈ Set.range f ∪ Set.range g, ∀ s ∈ Set.range f ∪ Set.range g,
        d p r ^ 2 + d q s ^ 2 ≤ d p q ^ 2 + d q r ^ 2 + d r s ^ 2 + d s p ^ 2) :
    (∀ x y z, d (f (x + z)) (g (y + z)) = d (f x) (g y)) ∧
      (∃ o, ∀ y, d (f 0) (g o) ≤ d (f 0) (g y)) ∧
      ∀ o, (∀ y, d (f 0) (g o) ≤ d (f 0) (g y)) →
        ∀ x y, d (f x) (g (o + y)) ^ 2 = d (f 0) (g o) ^ 2 + ‖x - y‖ ^ 2 := sorry

/-- 5.3 The flat strip for two flats: two isometric embeddings `f, g` of a finite-dimensional real
inner product space `E` into a CAT(0) pseudometric space, at bounded distance, satisfy
`d(f (x + z), g (y + z)) = d(f x, g y)`; some `o` minimises `y ↦ d(f 0, g y)`, and for every such
`o`, `d(f x, g (o + y))² = d(f 0, g o)² + ‖x - y‖²`. -/
theorem TauCetiRoadmap.CATZeroSpaces.flat_strip_of_flats {X E : Type*} [PseudoMetricSpace X]
    [TauCeti.IsCATZeroSpace X] [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] {f g : E → X} (hf : Isometry f) (hg : Isometry g)
    (hb : BddAbove (Set.range fun x => dist (f x) (g x))) :
    (∀ x y z, dist (f (x + z)) (g (y + z)) = dist (f x) (g y)) ∧
      (∃ o, ∀ y, dist (f 0) (g o) ≤ dist (f 0) (g y)) ∧
      ∀ o, (∀ y, dist (f 0) (g o) ≤ dist (f 0) (g y)) →
        ∀ x y, dist (f x) (g (o + y)) ^ 2 = dist (f 0) (g o) ^ 2 + ‖x - y‖ ^ 2 := sorry
