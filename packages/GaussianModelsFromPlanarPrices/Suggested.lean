module

public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import TauCeti.Geometry.Euclidean.IntegralGeometry.IntrinsicVolume
public import TauCeti.LinearAlgebra.CoordTensor.Basic
public import TauCeti.NumberTheory.NumberField.Global.Places.Basic

/-!
# Gaussian models from planar prices: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need.

Tensors are Tau Ceti's coordinate tensors `TauCeti.CoordTensor K ι` (Kronecker product `*`,
restriction `TauCeti.CoordTensor.restrictLE`), and powers are `npowRec`. As in
SpectralPointsOfPlacedTensors and ArithmeticTensorPrices, a tensor on a finite set `S` of sites is
a coordinate tensor whose parties are the points of `S`: a labelled tensor with its legs grouped
at their labels. A tensor valuation is given here by its grouped form `GroupedValuation`, its
values in nats on the tensors with one leg at each point of a finite set (README, Conventions,
"Formal statements"); by the grouping axiom of README 2.1 these values determine it. The plane is
`EuclideanSpace ℝ (Fin 2)`, written `ℝ²`.

The definitions `IsNonzero`, `label`, `pad` and `firstIntrinsicVolume` restate those of
SpectralPointsOfPlacedTensors; `softMax`, `IsIntegralRestriction`, `IsBlockFamily`,
`IsFlexiblePrice`, `IsLocalPrice`, `archNorm`, `arch` and `HeightInequality` those of
ArithmeticTensorPrices; `moveSites` and `IsGeometricPrice` those of ArithmeticTensorPricesPartII.
A roadmap file cannot import them.

Stated here:

* the shared bit of a flat: on every real inner product space, a label held by a finite set of
  points has value `W · log q` (README 4.3,
  `GroupedValuation.value_label_eq_firstIntrinsicVolume_mul_log`);
* the CN inequality for the pair distance of every tensor valuation over every field (README 5.3,
  `GroupedValuation.pairDist_sq_le`);
* a geometric price over `ℚ` with the height inequality gives a flat `F` such that `({F}, F)` is a
  Liouville flat certificate (README 6.4, `exists_isFlatCertificate_of_isGeometricPrice`), and a
  Liouville flat certificate exists (README 6.5, `exists_isFlatCertificate`).

Not statable at the pins:

* the extension theorem below a convex combination of pull-backs (README 5.1). Its majorant
  `Σ_ω w_ω val_ω` evaluates `val` along the maps `id ⊔ σ_ω : P ⊔ Z → P`, which send distinct
  points to one point, so a tensor with one leg at each point of a finite subset of `P ⊔ Z` becomes
  a tensor with several legs at one point;
* the Gaussian pair limit (README 9.5). The legs of the product families `P_j(ξ)` sit at the points
  `(w_j ξ_r / e_r^(1/2), 0)`, which coincide when two of the `ξ_r / e_r^(1/2)` do, and the value
  `Φ_F` of README 7.4 counts type classes leg by leg.

Both need the grouping of legs of SpectralPointsOfPlacedTensors 1.1 (an encoding of products of
index sets through `finPiFinEquiv`), which neither Mathlib nor Tau Ceti has. The other targets of
the README are not restated here.
-/

@[expose] public section

noncomputable section

open TauCeti Filter IsDedekindDomain NumberField
open scoped NumberField Matrix

namespace TauCetiRoadmap.GaussianModelsFromPlanarPrices

/-- The Euclidean plane. -/
local notation "ℝ²" => EuclideanSpace ℝ (Fin 2)

/-! ## Carriers of the suppliers -/

section Carriers

variable {K : Type*} [Field K]

/-- A tensor is nonzero when some coordinate is nonzero (SpectralPointsOfPlacedTensors,
Conventions, restated). -/
def IsNonzero {ι : Type*} (T : CoordTensor K ι) : Prop :=
  ∃ x, T.coeff x ≠ 0

/-- SpectralPointsOfPlacedTensors 1.2, restated: the label `Δ_S(q)`, of dimension `q` at the
parties of `S` and `1` elsewhere, with coordinate `1` where all the indices at the parties of `S`
agree and `0` elsewhere. For `S = {a, b}` with `a ≠ b` it is the wire `E_ab(q)`. -/
def label {ι : Type*} [DecidableEq ι] (S : Finset ι) (q : ℕ) : CoordTensor K ι where
  dim i := if i ∈ S then q else 1
  coeff x := if ∀ i ∈ S, ∀ j ∈ S, (x i : ℕ) = x j then 1 else 0

variable {X : Type*} [DecidableEq X]

/-- Padding a tensor on a finite set `S` of sites to a larger finite set `S'`, the new sites
getting dimension `1` (SpectralPointsOfPlacedTensors 1.1, restated). -/
def pad {S S' : Finset X} (h : S ⊆ S') (T : CoordTensor K S) : CoordTensor K S' where
  dim s := if hs : (s : X) ∈ S then T.dim ⟨s, hs⟩ else 1
  coeff x := T.coeff fun s => Fin.cast (by simp [s.2]) (x ⟨s, h s.2⟩)

/-- Moving the sites of a tensor on a finite set `S` of sites by a bijection `e` of the set of
sites: the tensor on `e(S)` whose dimension and coordinates at `e s` are those of `T` at `s`
(ArithmeticTensorPricesPartII, restated). -/
def moveSites (e : X ≃ X) {S : Finset X} (T : CoordTensor K S) :
    CoordTensor K (S.map e.toEmbedding) where
  dim s := T.dim ⟨e.symm s, Finset.mem_map_equiv.mp s.2⟩
  coeff x := T.coeff fun s => Fin.cast (by simp) (x ⟨e s, Finset.mem_map_of_mem _ s.2⟩)

/-- ArithmeticTensorPrices 8.1, restated: the soft maximum `soft_w` of a finite family in
`ℝ ∪ {-∞}`. For `w > 0` it is `w · log₂ Σ_i 2^(c_i / w)`, an entry `-∞` contributing `0`, and
`-∞` when every entry is `-∞`; for `w = 0` it is the maximum, `-∞` for the empty family.
(Negative `w`, which no width function takes on a nonempty set, is read as `0`.) -/
def softMax (w : ℝ) {m : ℕ} (c : Fin m → WithBot ℝ) : WithBot ℝ :=
  if 0 < w then
    if ∑ i, ((c i).map fun a => (2 : ℝ) ^ (a / w)).unbotD 0 = 0 then ⊥
    else ((w * Real.logb 2 (∑ i, ((c i).map fun a => (2 : ℝ) ^ (a / w)).unbotD 0) : ℝ) :
      WithBot ℝ)
  else Finset.univ.sup c

/-- ArithmeticTensorPrices, Conventions, restated: `U` is an `O_v`-restriction of `T`, for the
valuation ring `O_v = {x : v x ≤ 1}`, when `U = (⊗_s A_s) · T` with one matrix `A_s` over `O_v` at
each site. -/
def IsIntegralRestriction (v : AbsoluteValue K ℝ) {ι : Type*} [Fintype ι] [DecidableEq ι]
    (U T : CoordTensor K ι) : Prop :=
  ∃ A : ∀ p, Matrix (Fin (U.dim p)) (Fin (T.dim p)) K,
    (∀ p i j, v (A p i j) ≤ 1) ∧ U.coeff = Matrix.kroneckerPi A *ᵥ T.coeff

/-- ArithmeticTensorPrices 8.2, restated on the grouped indices: tensors `f₁, …, f_m` of one
format form a block family when, at every site, the indices occurring in the supports of two
different members are disjoint. -/
def IsBlockFamily {ι : Type*} {d : ι → ℕ} {m : ℕ} (f : Fin m → (∀ s, Fin (d s)) → K) : Prop :=
  ∀ i j, i ≠ j → ∀ x y, f i x ≠ 0 → f j y ≠ 0 → ∀ s, x s ≠ y s

/-- ArithmeticTensorPrices 8.3, restated: a flexible price for a nonarchimedean absolute value `v`
on the set `X` of sites: a value in `ℝ ∪ {-∞}` for every tensor on every finite set of sites,
`-∞` exactly at zero tensors, additive under `⊗`, moving by `log₂ v(c)` under scaling by `c ≠ 0`,
not increased by `O_v`-restrictions, and unchanged by padding. -/
structure IsFlexiblePrice (v : AbsoluteValue K ℝ)
    (F : (S : Finset X) → CoordTensor K S → WithBot ℝ) : Prop where
  /-- The absolute value is nonarchimedean. -/
  nonarchimedean : IsNonarchimedean v
  /-- The value `-∞` is taken exactly at zero tensors. -/
  eq_bot_iff : ∀ (S : Finset X) (T : CoordTensor K S), F S T = ⊥ ↔ ¬ IsNonzero T
  /-- Additivity under the Kronecker product. -/
  map_mul : ∀ (S : Finset X) (T U : CoordTensor K S), F S (T * U) = F S T + F S U
  /-- Scaling by `c ≠ 0` adds `log₂ v(c)`. -/
  map_smul : ∀ (S : Finset X) (T : CoordTensor K S) (c : K), c ≠ 0 →
    F S ⟨T.dim, c • T.coeff⟩ = ((Real.logb 2 (v c) : ℝ) : WithBot ℝ) + F S T
  /-- Monotonicity under `O_v`-restrictions. -/
  mono : ∀ (S : Finset X) (U T : CoordTensor K S), IsIntegralRestriction v U T → F S U ≤ F S T
  /-- Invariance under padding. -/
  map_pad : ∀ {S S' : Finset X} (h : S ⊆ S') (T : CoordTensor K S), F S' (pad h T) = F S T

/-- ArithmeticTensorPrices 8.4, restated: a local price for `v` at the width function `W`
(`W S ≥ 0` for nonempty `S`, `W {a} = 0`) is a flexible price with the exact direct-sum law
`F(T₁ + ⋯ + T_m) = soft_(W S)(F T₁, …, F T_m)` for every block family on every nonempty finite
`S`. -/
structure IsLocalPrice (v : AbsoluteValue K ℝ) (W : Finset X → ℝ)
    (F : (S : Finset X) → CoordTensor K S → WithBot ℝ) : Prop extends IsFlexiblePrice v F where
  /-- The width function is nonnegative on nonempty sets. -/
  width_nonneg : ∀ S : Finset X, S.Nonempty → 0 ≤ W S
  /-- The width function vanishes on single points. -/
  width_singleton : ∀ a : X, W {a} = 0
  /-- The exact direct-sum law for block families. -/
  map_sum : ∀ S : Finset X, S.Nonempty → ∀ (d : S → ℕ) (m : ℕ)
    (f : Fin m → (∀ s, Fin (d s)) → K), IsBlockFamily f →
      F S ⟨d, ∑ i, f i⟩ = softMax (W S) fun i => F S ⟨d, f i⟩

end Carriers

section FirstIntrinsicVolume

/-- SpectralPointsOfPlacedTensors 8.1, restated: the first intrinsic volume `W(S)` of a finite set
`S` in a real inner product space, the Tau Ceti intrinsic volume `TauCeti.intrinsicVolume 1` of the
convex hull of `S`, read in `ℝ^d` through the standard orthonormal basis of the span of `S`
(`d` its dimension). It is the length of a segment, half the perimeter of a triangle and `0` for a
point. -/
def firstIntrinsicVolume {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (S : Finset E) : ℝ :=
  TauCeti.intrinsicVolume 1
    ((stdOrthonormalBasis ℝ (Submodule.span ℝ (S : Set E))).repr ''
      {v | (v : E) ∈ convexHull ℝ (S : Set E)})

variable {K : Type*} [Field K]

/-- ArithmeticTensorPricesPartII, restated from ArithmeticTensorPrices 8.5: a geometric price over
`K` is a local price for the trivial absolute value of `K` on the plane at the width function `W`
that is positively homogeneous: dilating the sites by a factor `a > 0` multiplies its value by `a`
(the value `-∞` staying `-∞`). -/
structure IsGeometricPrice [DecidableEq K]
    (H : (S : Finset ℝ²) → CoordTensor K S → WithBot ℝ) : Prop
    extends IsLocalPrice AbsoluteValue.trivial firstIntrinsicVolume H where
  /-- Positive homogeneity under dilations of the sites. -/
  map_dilate : ∀ (a : ℝ) (ha : 0 < a) (S : Finset ℝ²) (T : CoordTensor K S),
    H (S.map (LinearEquiv.smulOfNeZero ℝ _ a ha.ne').toEquiv.toEmbedding)
        (moveSites (LinearEquiv.smulOfNeZero ℝ _ a ha.ne').toEquiv T) =
      (H S T).map (a * ·)

end FirstIntrinsicVolume

section HeightInequality

variable {K : Type*} [Field K] [NumberField K] {X : Type*} [DecidableEq X]

/-- ArithmeticTensorPrices, Conventions, restated: at an infinite place `w`, the Euclidean norm
`‖f‖_w` of a finite family of elements of `K` under an embedding inducing `w`. -/
def archNorm (w : InfinitePlace K) {κ : Type*} [Fintype κ] (f : κ → K) : ℝ :=
  √(∑ x, w (f x) ^ 2)

/-- ArithmeticTensorPrices, Conventions, restated:
`arch(f) = Σ_(w | ∞) n_w log₂ ‖f‖_w`, with `n_w = mult w / [K : ℚ]`. -/
def arch {κ : Type*} [Fintype κ] (f : κ → K) : ℝ :=
  ∑ w : InfinitePlace K, (w.mult : ℝ) / Module.finrank ℚ K * Real.logb 2 (archNorm w f)

/-- ArithmeticTensorPrices 11.1, restated: `H` satisfies the height inequality at `T` with bound
`c` when, for every finite set `s` of finite places, all reals `β_v` and every `δ > 0`, if for
infinitely many `k` and every `v ∈ s` some `Z_v` has `H(Z_v) ≤ k (H(T) - δ)` and
`normAbs v ((T^⊗k - Z_v)_x) ≤ 2^(k β_v)` at every entry, then `Σ_(v ∈ s) β_v + arch(T) ≥ c`. The
height inequality is the bound `0`. -/
def HeightInequality (H : (S : Finset X) → CoordTensor K S → WithBot ℝ) (S : Finset X)
    (T : CoordTensor K S) (c : ℝ) : Prop :=
  ∀ (s : Finset (HeightOneSpectrum (𝓞 K))) (β : HeightOneSpectrum (𝓞 K) → ℝ) (δ : ℝ), 0 < δ →
    (∃ᶠ k in atTop, ∀ v ∈ s, ∃ Z : (∀ s, Fin ((npowRec k T).dim s)) → K,
      H S ⟨_, Z⟩ + ((k * δ : ℝ) : WithBot ℝ) ≤ k • H S T ∧
        ∀ x, GlobalNumberFields.normAbs (Sum.inl v) ((npowRec k T).coeff x - Z x) ≤
          2 ^ (k * β v)) →
    c ≤ ∑ v ∈ s, β v + arch T.coeff

end HeightInequality

/-! ## Layer 2: Tensor valuations -/

section TensorValuations

/-- README 2.1 in grouped form: a tensor valuation on a set `P` over `K`, given by its values in
nats on the tensors with one leg at each point of a finite set `S ⊆ P`. They vanish at zero
tensors and on sets of at most one point, are monotone under restriction (the smaller tensor being
nonzero), additive under Kronecker products of nonzero tensors and unchanged by padding, and obey
the sum law whose constant is the value of the label `Δ_S(2)` of all of `S`. -/
structure GroupedValuation (K : Type*) [Field K] (P : Type*) [DecidableEq P] where
  /-- The value of a tensor with one leg at each point of a finite set. -/
  value : (S : Finset P) → CoordTensor K S → ℝ
  /-- Zero tensors have value `0`. -/
  value_of_not_isNonzero : ∀ (S : Finset P) (T : CoordTensor K S), ¬ IsNonzero T → value S T = 0
  /-- On a set of at most one point every value is `0`. -/
  value_of_card_le_one : ∀ S : Finset P, S.card ≤ 1 → ∀ T : CoordTensor K S, value S T = 0
  /-- Monotone under restriction, the smaller tensor being nonzero. -/
  mono : ∀ (S : Finset P) {U T : CoordTensor K S}, IsNonzero U → U.restrictLE T →
    value S U ≤ value S T
  /-- Additive under Kronecker products of nonzero tensors. -/
  map_mul : ∀ (S : Finset P) {T U : CoordTensor K S}, IsNonzero T → IsNonzero U →
    value S (T * U) = value S T + value S U
  /-- Unchanged by padding. -/
  value_pad : ∀ {S S' : Finset P} (h : S ⊆ S') (T : CoordTensor K S), IsNonzero T →
    value S' (pad h T) = value S T
  /-- The sum law, with the value of the bit shared by all points of `S` as constant. -/
  value_add_le : ∀ (S : Finset P) (n : S → ℕ) (f g : (∀ s, Fin (n s)) → K),
    IsNonzero (⟨n, f⟩ : CoordTensor K S) → IsNonzero (⟨n, g⟩ : CoordTensor K S) →
      IsNonzero (⟨n, f + g⟩ : CoordTensor K S) →
        value S ⟨n, f + g⟩ ≤ max (value S ⟨n, f⟩) (value S ⟨n, g⟩) +
          value S (label Finset.univ 2)

variable {K : Type*} [Field K] {P : Type*} [DecidableEq P]

/-- README 2.1: the shared bit `δ(S)` of a finite set `S`, the value of the label `Δ_S(2)` of all
of `S` divided by `ln 2`. -/
def GroupedValuation.sharedBit (F : GroupedValuation K P) (S : Finset P) : ℝ :=
  F.value S (label Finset.univ 2) / Real.log 2

/-- README 2.1: the pair distance `d(a, b)`, the shared bit of `{a, b}`; it is `0` when
`a = b`. -/
def GroupedValuation.pairDist (F : GroupedValuation K P) (a b : P) : ℝ :=
  F.sharedBit {a, b}

end TensorValuations

/-! ## Layer 3: Flats -/

section Flats

variable {K : Type*} [Field K] {E : Type*} [NormedAddCommGroup E] [DecidableEq E]

/-- README 3.1: a tensor valuation on a real inner product space `E` is an `E`-flat when its pair
distance is the distance of `E`. -/
def GroupedValuation.IsFlat [InnerProductSpace ℝ E] (F : GroupedValuation K E) : Prop :=
  ∀ a b : E, F.pairDist a b = dist a b

/-- README 3.1: positive homogeneity, `F(T; t y) = t F(T; y)` for `t > 0`, the sites of the
tensor being dilated by `t` (at `t = 0` it is the vanishing on single points). -/
def GroupedValuation.IsHomogeneous [InnerProductSpace ℝ E] (F : GroupedValuation K E) : Prop :=
  ∀ (t : ℝ) (ht : 0 < t) (S : Finset E) (T : CoordTensor K S),
    F.value (S.map (LinearEquiv.smulOfNeZero ℝ E t ht.ne').toEquiv.toEmbedding)
        (moveSites (LinearEquiv.smulOfNeZero ℝ E t ht.ne').toEquiv T) =
      t * F.value S T

end Flats

/-! ## Layer 4: Convexity in the placement and the shared bit of a flat -/

section SharedBit

variable {K : Type*} [Field K] {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [DecidableEq E]

/-- README 4.3, the shared bit of a flat: for every `E`-flat `F` over a field `K` on a real inner
product space `E`, every finite set `S ⊆ E` and every `q ≥ 1`, the label `Δ_S(q)` held by the
points of `S` has value `W(S) · log q`, where `W` is the first intrinsic volume of the convex hull
(both sides vanish when `S` has at most one point). Equivalently, the shared bit of `F` is `W`. -/
theorem GroupedValuation.value_label_eq_firstIntrinsicVolume_mul_log {F : GroupedValuation K E}
    (hF : F.IsFlat) (S : Finset E) {q : ℕ} (hq : 1 ≤ q) :
    F.value S (label Finset.univ q) = firstIntrinsicVolume S * Real.log q := by
  sorry

end SharedBit

/-! ## Layer 5: Extension below convex combinations and the CN inequality -/

section CNInequality

variable {K : Type*} [Field K] {P : Type*} [DecidableEq P]

/-- README 5.3, the CN inequality for tensor valuations: let `F` be a tensor valuation on a set `P`
over any field, with pair distance `d`, and let `o ∈ P` lie at the fraction `t ∈ [0, 1]` of the
way from `x` to `y`: `d(x, o) = t d(x, y)` and `d(o, y) = (1 - t) d(x, y)`. Then for every `z ∈ P`,
`d(o, z)² ≤ (1 - t) d(x, z)² + t d(y, z)² - t (1 - t) d(x, y)²`. -/
theorem GroupedValuation.pairDist_sq_le (F : GroupedValuation K P) {x y o : P} {t : ℝ}
    (ht₀ : 0 ≤ t) (ht₁ : t ≤ 1) (hxo : F.pairDist x o = t * F.pairDist x y)
    (hoy : F.pairDist o y = (1 - t) * F.pairDist x y) (z : P) :
    F.pairDist o z ^ 2 ≤
      (1 - t) * F.pairDist x z ^ 2 + t * F.pairDist y z ^ 2 -
        t * (1 - t) * F.pairDist x y ^ 2 := by
  sorry

end CNInequality

/-! ## Layer 6: Liouville flat certificates -/

section Certificates

/-- README 6.1: a flat `F` over `ℚ` has `S`-adic approximations of the tensor `T`, on a finite set
of points of the plane, at the finite set `P` of primes with parameters `(s, B, c)` when, for
infinitely many `m`, there are exponents `b_p ≥ 0` and tensors `y_p` (`p ∈ P`) of the format of
`T^⊗m` such that each `y_p` is integral, has entries of absolute value at most `e^(B m)`, is
congruent to `T^⊗m` modulo `p^(b_p)` entry by entry and, when nonzero, has value at most `s m`;
and every entry of `T^⊗m` has absolute value times `e^(c m)` at most `∏_(p ∈ P) p^(b_p)`. -/
def GroupedValuation.HasPrimeApproximations (F : GroupedValuation ℚ ℝ²) {S : Finset ℝ²}
    (T : CoordTensor ℚ S) (P : Finset ℕ) (s B c : ℝ) : Prop :=
  ∃ᶠ m : ℕ in atTop, ∃ (b : ℕ → ℕ) (Y : ℕ → (∀ i, Fin ((npowRec m T).dim i)) → ℚ),
    (∀ p ∈ P, (∀ z, IsIntegral ℤ (Y p z)) ∧ (∀ z, |(Y p z : ℝ)| ≤ Real.exp (B * m)) ∧
      (∀ z, IsIntegral ℤ (((npowRec m T).coeff z - Y p z) / (p : ℚ) ^ b p)) ∧
      (IsNonzero (⟨_, Y p⟩ : CoordTensor ℚ S) → F.value S ⟨_, Y p⟩ ≤ s * m)) ∧
    ∀ z, |((npowRec m T).coeff z : ℝ)| * Real.exp (c * m) ≤ ∏ p ∈ P, (p : ℝ) ^ b p

/-- README 6.2: `(𝒦, F)` is a Liouville flat certificate: `𝒦` is a set of flats over `ℚ` that
contains `F`, whose members are positively homogeneous, which is closed for the topology of
pointwise convergence and in which `F` is minimal, and the Liouville clause holds: for every finite list `L` of tensors on sets of points
of norm at most `1` and all `δ, κ > 0` there is a constant `C` such that, for every nonzero integral
tensor `T` on a set of points of norm at most `1` whose support lies in a box of log-size at most
`N ≥ 1`, every finite set `P` of primes and all reals `u, s, B`: if `u ≤ G(T)` for every `G ∈ 𝒦`
within `δ` of `F` on `L`, and `F` has `S`-adic approximations of `T` at `P` with parameters
`(s, B, C N)`, then `u - κ N ≤ max(s, 0)`. -/
structure IsFlatCertificate (𝒦 : Set (GroupedValuation ℚ ℝ²)) (F : GroupedValuation ℚ ℝ²) :
    Prop where
  /-- Every member is a flat. -/
  isFlat : ∀ G ∈ 𝒦, G.IsFlat
  /-- `F` is a member. -/
  mem : F ∈ 𝒦
  /-- Every member is positively homogeneous. -/
  isHomogeneous : ∀ G ∈ 𝒦, G.IsHomogeneous
  /-- The set is closed for the topology of pointwise convergence. -/
  isClosed : @IsClosed _ (TopologicalSpace.induced GroupedValuation.value inferInstance) 𝒦
  /-- Minimality of `F`. -/
  eq_of_le : ∀ G ∈ 𝒦, (∀ (S : Finset ℝ²) (T : CoordTensor ℚ S), G.value S T ≤ F.value S T) →
    G = F
  /-- The Liouville clause. -/
  liouville : ∀ L : List (Σ S : Finset ℝ², CoordTensor ℚ S), (∀ l ∈ L, ∀ p ∈ l.1, ‖p‖ ≤ 1) →
    ∀ δ κ : ℝ, 0 < δ → 0 < κ → ∃ C : ℝ,
      ∀ (S : Finset ℝ²) (T : CoordTensor ℚ S), IsNonzero T → (∀ x, IsIntegral ℤ (T.coeff x)) →
        (∀ p ∈ S, ‖p‖ ≤ 1) → ∀ N : ℝ, 1 ≤ N →
        (∃ A : ∀ s, Finset (Fin (T.dim s)), (∀ x, T.coeff x ≠ 0 → ∀ s, x s ∈ A s) ∧
          ∑ s, Real.log (A s).card ≤ N) →
        ∀ P : Finset ℕ, (∀ p ∈ P, p.Prime) → ∀ u s B : ℝ,
          (∀ G ∈ 𝒦, (∀ l ∈ L, G.value l.1 l.2 ≤ F.value l.1 l.2 + δ) → u ≤ G.value S T) →
          F.HasPrimeApproximations T P s B (C * N) → u - κ * N ≤ max s 0

/-- README 6.4, a certificate from an arithmetic geometric price: let `H` be a geometric price over
`ℚ` that satisfies the height inequality at every nonzero integral tensor. Then `F = (ln 2) H`,
with the value `0` at zero tensors, is a flat such that `({F}, F)` is a Liouville flat certificate.
More precisely, `F(T) ≤ s` whenever `F` has `S`-adic approximations with parameters `(s, B, N)` of
a nonzero integral tensor `T` whose support lies in a box of log-size at most `N`, for some real
`N ≥ 1`; so the Liouville clause holds with `C = 1`. -/
theorem exists_isFlatCertificate_of_isGeometricPrice
    {H : (S : Finset ℝ²) → CoordTensor ℚ S → WithBot ℝ} (hH : IsGeometricPrice H)
    (hHI : ∀ (S : Finset ℝ²) (T : CoordTensor ℚ S), IsNonzero T →
      (∀ x, IsIntegral ℤ (T.coeff x)) → HeightInequality H S T 0) :
    ∃ F : GroupedValuation ℚ ℝ²,
      (∀ (S : Finset ℝ²) (T : CoordTensor ℚ S), F.value S T = Real.log 2 * (H S T).unbotD 0) ∧
      IsFlatCertificate {F} F ∧
      ∀ (S : Finset ℝ²) (T : CoordTensor ℚ S), IsNonzero T → (∀ x, IsIntegral ℤ (T.coeff x)) →
        ∀ N : ℝ, 1 ≤ N →
        (∃ A : ∀ s, Finset (Fin (T.dim s)), (∀ x, T.coeff x ≠ 0 → ∀ s, x s ∈ A s) ∧
          ∑ s, Real.log (A s).card ≤ N) →
        ∀ P : Finset ℕ, (∀ p ∈ P, p.Prime) → ∀ s B : ℝ,
          F.HasPrimeApproximations T P s B N → F.value S T ≤ s := by
  sorry

/-- README 6.5: a Liouville flat certificate exists. -/
theorem exists_isFlatCertificate :
    ∃ (𝒦 : Set (GroupedValuation ℚ ℝ²)) (F : GroupedValuation ℚ ℝ²), IsFlatCertificate 𝒦 F := by
  sorry

end Certificates

end TauCetiRoadmap.GaussianModelsFromPlanarPrices
