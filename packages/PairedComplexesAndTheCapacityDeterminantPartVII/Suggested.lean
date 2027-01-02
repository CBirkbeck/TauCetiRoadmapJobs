module

public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
public import Mathlib.Analysis.Normed.Field.WithAbs
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.FieldTheory.KrullTopology
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.NumberField.Discriminant.Defs
public import Mathlib.NumberTheory.NumberField.InfinitePlace.TotallyRealComplex
public import Mathlib.NumberTheory.Ostrowski
public import Mathlib.Topology.LocallyConstant.Basic
public import TauCeti.Analysis.AbsoluteValue.Place
public import TauCeti.FieldTheory.Galois.Restriction
public import TauCeti.NumberTheory.NumberField.RestrictedRamification.Basic

/-!
# Paired complexes and the capacity determinant, part VII: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti, those headline theorems of the roadmap that are
statable there, each with `sorry`, together with the few definitions they need.

The headline theorems of the roadmap are:

* masses are normalised local degrees (README 1.1 (i)): for a totally imaginary Galois number
  field `F ⊂ Q̄` and a place `v` of `F`, `1/#{places of F above v|_ℚ} = [F_v : ℚ_p]/[F : ℚ]`, and
  `[F_v : ℚ_p] = 2` at an archimedean `v`; stated as `placeMass_eq_localDegree_div`;
* the description of admissible functions (README 1.2 (ii), (iii)): `s` on `ℝ × Gal(Q̄/ℚ)` is
  admissible exactly when `σ ↦ s(·, σ)` is locally constant for the Krull topology and the family
  `(s(·, σ))_σ` is regular, and the span `𝒮` of the admissible functions consists of admissible
  functions; stated as `isAdmissible_iff` and `mem_admissibleFunctions_iff`;
* weights exist (README 1.3 (d)); stated as `nonempty_weights`;
* the degree of a base-point-free pencil, counted through formal arcs, is the degree of its map to
  the projective line over `Q̄` (README 3.10 (i)); not statable, see below;
* the restriction kernel `N_S` is the fixing group of the maximal extension `ℚ_S` of `ℚ` in `Q̄`
  unramified outside `S`, and is closed and normal (README 5.16 (i)); stated as
  `restrictionKernel_eq_fixingSubgroup`;
* worlds exist, every number field has a survey, and every survey extends to a presentation of
  the Galois group of its image (README 5.16 (iii), 5.19 (i)); stated as `nonempty_world`,
  `nonempty_survey` and `exists_presentation`.

The definitions below restate those of README 1.1–1.3, 5.16 and 5.19 on native carriers. Three
points of form, with the same meaning as the README:

* A totally imaginary Galois number field is an intermediate field `F` of `Q̄/ℚ` with the
  properties `IsLevel`; "finite over `ℚ`" is Mathlib's `NumberField F`.
* The restriction of `σ ∈ Gal(Q̄/ℚ)` along a `ℚ`-embedding `j` of a Galois number field is Tau
  Ceti's `AlgHom.restrictNormalHom`. In the set of a time cylinder the condition `σ|_F = g` is
  written pointwise on `F`.
* A finite set `S` of primes is a `Finset Nat.Primes`; Tau Ceti's `maxUnramifiedOutside` takes the
  height-one primes of `𝓞 ℚ` above it (`heightOnePrimesOver`).

Not statable at the pins, and not stated here:

* README 3.10 (i), `deg P = deg π`. The left side, the zero count through formal arcs, is
  statable from the pencil's maps `π : X(f) → ℙ¹(S)` on points. The right side is the degree of
  the morphism of `Q̄`-schemes from the base change of the curve to the projective line that these
  maps determine. That morphism exists only through the representability of `S ↦ ℙ¹(S)`, the
  invertible quotients of `S²`, by a scheme (README 3.9 (ii), from
  AlgebraicModuliForArithmeticGeometry §1.1). The pins have the projective line as Tau Ceti's
  `Proj` of a polynomial ring in two variables, with the universal property for an invertible
  sheaf and two generating sections, but no declaration identifying its points over `Spec S` with
  the invertible quotients of `S²`, so the morphism and its degree have no carrier.
-/

@[expose] public section

namespace TauCetiRoadmap.PairedComplexesAndTheCapacityDeterminantPartVII

open scoped NumberField ContDiff
open MeasureTheory IsDedekindDomain

/-! ## Layer 1: Galois fields, cells, elementary functions and admissible functions -/

/-- The algebraic closure `Q̄` of `ℚ` (README, Conventions). -/
abbrev Qbar : Type := AlgebraicClosure ℚ

/-- `G = Gal(Q̄/ℚ)`, with Mathlib's Krull topology (README, Conventions). -/
abbrev Gal : Type := Qbar ≃ₐ[ℚ] Qbar

/-- README 1.1 (b): `F` is a *totally imaginary Galois number field* in `Q̄`: finite over `ℚ`,
Galois over `ℚ` and totally complex. These are the *levels*. -/
structure IsLevel (F : IntermediateField ℚ Qbar) : Prop where
  numberField : NumberField F
  isGalois : IsGalois ℚ F
  isTotallyComplex : NumberField.IsTotallyComplex F

/-- README 1.1 (c): the *mass* of a place `v` of a field `F` of characteristic `0` is
`1/#{places of F with the same restriction to ℚ as v}`; it is `0` when that set is infinite. -/
noncomputable def placeMass {F : Type*} [Field F] [CharZero F] (v : AbsoluteValue.Place F) : ℝ :=
  1 / Nat.card {w : AbsoluteValue.Place F // w.under ℚ = v.under ℚ}

/-- README 1.1 (i): the *local degree* `[F_v : ℚ_p]` of a place `v` of `F`: the dimension of the
completion of `F` at `v` over the completion of `ℚ` at the restriction of `v`, for Mathlib's
algebra structure of a completion over the completion below it. -/
noncomputable def localDegree {F : Type*} [Field F] [CharZero F] (v : AbsoluteValue.Place F) : ℕ :=
  letI := AbsoluteValue.Completion.algebraOfLiesOver (v.val.under ℚ) v.val
  Module.finrank (v.val.under ℚ).Completion v.val.Completion

/-- **Masses are normalised local degrees** (README 1.1 (i)). For a totally imaginary Galois
number field `F ⊂ Q̄` and a place `v` of `F` above `p`, the mass of `v` is
`[F_v : ℚ_p]/[F : ℚ]`, and `[F_v : ℚ_p] = 2` when `v` is archimedean. -/
theorem placeMass_eq_localDegree_div (F : IntermediateField ℚ Qbar) [NumberField F]
    [IsGalois ℚ F] [NumberField.IsTotallyComplex F] (v : AbsoluteValue.Place F) :
    placeMass v = localDegree v / Module.finrank ℚ F ∧
      (¬ IsNonarchimedean v.val → localDegree v = 2) := by
  sorry

/-- README, Conventions: `Λ = (places of Q̄) ⊔ 𝕋`, with `𝕋 = ℝ × G`. -/
abbrev Lambda : Type := AbsoluteValue.Place Qbar ⊕ (ℝ × Gal)

/-- README 1.1 (d): a *cell* is a place cell `(F, v)`, `F` a level and `v` a place of `F`, or a
time cylinder `(F, g, a, b)`, `F` a level, `g ∈ Gal(F/ℚ)` and reals `a < b`. -/
inductive Cell : Type
  | place (F : IntermediateField ℚ Qbar) (hF : IsLevel F) (v : AbsoluteValue.Place F)
  | time (F : IntermediateField ℚ Qbar) (hF : IsLevel F) (g : F ≃ₐ[ℚ] F) (a b : ℝ) (hab : a < b)

namespace Cell

/-- README 1.1 (d): the set of a cell in `Λ`: the places of `Q̄` whose restriction to `F` is `v`,
or the `(t, σ) ∈ 𝕋` with `a ≤ t < b` and `σ|_F = g`. -/
def set : Cell → Set Lambda
  | place F _ v => {l | Sum.elim (fun w => w.comap (algebraMap F Qbar) = v) (fun _ => False) l}
  | time F _ g a b _ =>
      {l | Sum.elim (fun _ => False) (fun x => a ≤ x.1 ∧ x.1 < b ∧ ∀ y : F, x.2 y = (g y : Qbar)) l}

/-- README 1.1 (d): the measure of a cell: the mass of `v` for a place cell, `(b − a)/[F : ℚ]`
for a time cylinder. -/
noncomputable def measure : Cell → ℝ
  | place _ _ v => placeMass v
  | time F _ _ a b _ => (b - a) / Module.finrank ℚ F

/-- README 1.1 (e): the indicator function `1_c` of the set of a cell. -/
noncomputable def indicator (c : Cell) : Lambda → ℝ := c.set.indicator 1

end Cell

/-- README 1.1 (e): the indicator `H` of the archimedean places of `Q̄`. -/
noncomputable def archimedeanIndicator : Lambda → ℝ :=
  {l | Sum.elim (fun w => ¬ IsNonarchimedean w.val) (fun _ => False) l}.indicator 1

/-- README 1.1 (e): the space `𝒫` of *elementary functions*, the real span in `ℝ^Λ` of `H` and of
the indicators of the cells. -/
noncomputable def elementaryFunctions : Submodule ℝ (Lambda → ℝ) :=
  Submodule.span ℝ (insert archimedeanIndicator (Set.range Cell.indicator))

/-- README 1.2 (a): a family `(p_σ)_(σ ∈ I)` of functions `ℝ → ℝ` is *regular* if every
`f_σ(t) = e^(t/2) p_σ(t)` is smooth and some `a > 1/2` gives, for each `n`, one constant `C` with
`|f_σ^(n)(t)| ≤ C e^(−a|t|)` for all `σ` and `t`. -/
def IsRegular {I : Type*} (p : I → ℝ → ℝ) : Prop :=
  (∀ σ, ContDiff ℝ ∞ fun t => Real.exp (t / 2) * p σ t) ∧
    ∃ a : ℝ, 1 / 2 < a ∧ ∀ n : ℕ, ∃ C : ℝ, ∀ σ t,
      |iteratedDeriv n (fun t => Real.exp (t / 2) * p σ t) t| ≤ C * Real.exp (-(a * |t|))

/-- README 1.2 (c): for a number field `K` Galois over `ℚ` and a `ℚ`-embedding `j : K → Q̄`, the
pair `(j, p)` *presents* `s : 𝕋 → ℝ` when `s(t, σ) = p_(σ|_j)(t)` for all `t` and `σ`. -/
def Presents {K : Type*} [Field K] [NumberField K] [IsGalois ℚ K] (j : K →ₐ[ℚ] Qbar)
    (p : (K ≃ₐ[ℚ] K) → ℝ → ℝ) (s : ℝ × Gal → ℝ) : Prop :=
  ∀ t σ, s (t, σ) = p (j.restrictNormalHom σ) t

/-- README 1.2 (b): `s : 𝕋 → ℝ` is *admissible* when some number field `K` Galois over `ℚ`, some
`ℚ`-embedding `j : K → Q̄` and some regular family `p` indexed by `Gal(K/ℚ)` present it. -/
def IsAdmissible (s : ℝ × Gal → ℝ) : Prop :=
  ∃ (K : Type) (_ : Field K) (_ : NumberField K) (_ : IsGalois ℚ K) (j : K →ₐ[ℚ] Qbar)
    (p : (K ≃ₐ[ℚ] K) → ℝ → ℝ), IsRegular p ∧ Presents j p s

/-- README 1.2 (b): the real span `𝒮` of the admissible functions. -/
def admissibleFunctions : Submodule ℝ (ℝ × Gal → ℝ) :=
  Submodule.span ℝ {s | IsAdmissible s}

/-- **Admissible functions** (README 1.2 (ii)). A function `s` on `ℝ × G` is admissible exactly
when `σ ↦ s(·, σ)` is locally constant on `G` for the Krull topology and the family
`(s(·, σ))_(σ ∈ G)` is regular. -/
theorem isAdmissible_iff (s : ℝ × Gal → ℝ) :
    IsAdmissible s ↔
      IsLocallyConstant (fun σ : Gal => fun t => s (t, σ)) ∧
        IsRegular fun σ : Gal => fun t => s (t, σ) := by
  sorry

/-- **`𝒮` is the set of admissible functions** (README 1.2 (iii)): the admissible functions form
a real vector space. -/
theorem mem_admissibleFunctions_iff (s : ℝ × Gal → ℝ) :
    s ∈ admissibleFunctions ↔ IsAdmissible s := by
  sorry

/-- README 1.3 (a): *weights*: a linear width on `𝒫` taking each cell to its measure and `H` to
`1`, linear maps `μ`, `ν` on `𝒮` and a nonnegative energy on `𝒮`, such that (i) every `s ∈ 𝒮` is
presented along the inclusion of a level by a regular family, and (ii) whenever `(j, p)` presents
`s ∈ 𝒮`, each `p_g` and each `t ↦ e^t p_g(t)` is integrable,
`μ(s) = (Σ_g ∫ p_g)/[K : ℚ]` and `ν(s) = (Σ_g ∫ e^t p_g)/[K : ℚ]`. -/
structure Weights where
  /-- the width `w : 𝒫 → ℝ` -/
  width : elementaryFunctions →ₗ[ℝ] ℝ
  width_cell : ∀ c : Cell,
    width ⟨c.indicator, Submodule.subset_span (Set.mem_insert_of_mem _ ⟨c, rfl⟩)⟩ = c.measure
  width_archimedean :
    width ⟨archimedeanIndicator, Submodule.subset_span (Set.mem_insert _ _)⟩ = 1
  /-- the map `μ` -/
  μ : admissibleFunctions →ₗ[ℝ] ℝ
  /-- the map `ν` -/
  ν : admissibleFunctions →ₗ[ℝ] ℝ
  /-- the energy, with no linearity required -/
  energy : admissibleFunctions → ℝ
  energy_nonneg : ∀ s, 0 ≤ energy s
  presented_at_level : ∀ s : admissibleFunctions, ∃ (F : IntermediateField ℚ Qbar)
    (_ : NumberField F) (_ : IsGalois ℚ F) (_ : NumberField.IsTotallyComplex F)
    (p : (F ≃ₐ[ℚ] F) → ℝ → ℝ), IsRegular p ∧ Presents F.val p s
  integrals : ∀ (K : Type) [Field K] [NumberField K] [IsGalois ℚ K] (j : K →ₐ[ℚ] Qbar)
    (p : (K ≃ₐ[ℚ] K) → ℝ → ℝ) (s : admissibleFunctions), Presents j p s →
      (∀ g, Integrable (p g)) ∧ (∀ g, Integrable fun t => Real.exp t * p g t) ∧
      μ s = (∑ g, ∫ t, p g t) / Module.finrank ℚ K ∧
      ν s = (∑ g, ∫ t, Real.exp t * p g t) / Module.finrank ℚ K

/-- **Weights exist** (README 1.3 (d)): the width given by integrating over the orbits of chosen
places `u_p` of `Q̄` and over `𝕋`, the two integrals of `s` and of `e^t s` over `𝕋`, and the
energy `0`. -/
theorem nonempty_weights : Nonempty Weights := by
  sorry

/-! ## Layer 5: Galois worlds, shapes and presentations of Galois groups -/

/-- README 5.16 (a): a number field `K` is *unramified outside `S`* when no prime outside `S`
divides its discriminant. -/
def IsUnramifiedOutside (S : Finset Nat.Primes) (K : Type*) [Field K] [NumberField K] : Prop :=
  ∀ p : Nat.Primes, p ∉ S → ¬ ((p : ℕ) : ℤ) ∣ NumberField.discr K

/-- README 5.16 (a): the *restriction kernel* `N_S`, the `g ∈ G` fixing `j(K)` pointwise for every
number field `K` unramified outside `S` and every `ℚ`-embedding `j : K → Q̄`. -/
def restrictionKernel (S : Finset Nat.Primes) : Subgroup Gal where
  carrier := {g | ∀ (K : Type) [Field K] [NumberField K], IsUnramifiedOutside S K →
    ∀ (j : K →ₐ[ℚ] Qbar) (x : K), g (j x) = j x}
  mul_mem' := by
    intro a b ha hb K _ _ hK j x
    simp only [AlgEquiv.mul_apply, hb K hK j x, ha K hK j x]
  one_mem' := by intro K _ _ _ j x; rfl
  inv_mem' := by
    intro a ha K _ _ hK j x
    conv_lhs => rw [← ha K hK j x]
    simp

/-- README 5.16 (i): the height-one primes of `𝓞 ℚ` above the primes of `S`, the form of `S`
that Tau Ceti's `maxUnramifiedOutside` takes. -/
def heightOnePrimesOver (S : Finset Nat.Primes) : Set (HeightOneSpectrum (𝓞 ℚ)) :=
  {v | ∃ p ∈ S, ((p : ℕ) : 𝓞 ℚ) ∈ v.asIdeal}

/-- **The restriction kernel** (README 5.16 (i)). `N_S` is the fixing group of `ℚ_S`, the maximal
extension of `ℚ` in `Q̄` unramified outside `S`; it is a closed normal subgroup of `G`. -/
theorem restrictionKernel_eq_fixingSubgroup (S : Finset Nat.Primes) :
    restrictionKernel S =
        (TauCeti.RestrictedRamification.maxUnramifiedOutside ℚ Qbar
          (heightOnePrimesOver S)).fixingSubgroup ∧
      IsClosed (restrictionKernel S : Set Gal) ∧ (restrictionKernel S).Normal := by
  sorry

/-- README 5.16 (a): a place of a field of characteristic `0` lies *over `S ∪ {∞}`* when its
restriction to `ℚ` is the real absolute value or the `p`-adic one for some `p ∈ S`. -/
def IsOverS (S : Finset Nat.Primes) {K : Type*} [Field K] [CharZero K]
    (w : AbsoluteValue.Place K) : Prop :=
  w.val.under ℚ = Rat.AbsoluteValue.real ∨
    ∃ p ∈ S, w.val.under ℚ = @Rat.AbsoluteValue.padic p ⟨p.2⟩

/-- README 5.16 (b): a *zone* for a place `u` of `Q̄`: a locally constant predicate `Z` on `G`
with `Z(g) ↔ Z(h)` whenever `g·u = h·u`. -/
def IsZone (u : AbsoluteValue.Place Qbar) (Z : Gal → Prop) : Prop :=
  IsLocallyConstant Z ∧ ∀ g h : Gal, g • u = h • u → (Z g ↔ Z h)

/-- README 5.16 (c): a *world* over `S`: a finite set `V` in bijection `v ↦ p_v` with the places
of `ℚ` over `S ∪ {∞}`, places `u_v` of `Q̄` above `p_v`, and for each `v` and each zone `Z` for
`u_v` an elementary function `π(v, Z) ≥ 0` vanishing on `𝕋`, equal at `g·u_v` to `1` if `Z(g)`
and to `0` otherwise, and `0` at the places of `Q̄` not above `p_v`. -/
structure World (S : Finset Nat.Primes) where
  V : Type
  [finite : Finite V]
  place : V ≃ {w : AbsoluteValue.Place ℚ // IsOverS S w}
  ref : V → AbsoluteValue.Place Qbar
  ref_under : ∀ v, (ref v).under ℚ = (place v).1
  π : ∀ v, {Z : Gal → Prop // IsZone (ref v) Z} → elementaryFunctions
  π_nonneg : ∀ v Z l, 0 ≤ (π v Z : Lambda → ℝ) l
  π_time : ∀ v Z x, (π v Z : Lambda → ℝ) (Sum.inr x) = 0
  π_orbit_mem : ∀ v Z g, Z.1 g → (π v Z : Lambda → ℝ) (Sum.inl (g • ref v)) = 1
  π_orbit_not_mem : ∀ v Z g, ¬ Z.1 g → (π v Z : Lambda → ℝ) (Sum.inl (g • ref v)) = 0
  π_other : ∀ v Z (w : AbsoluteValue.Place Qbar), w.under ℚ ≠ (place v).1 →
    (π v Z : Lambda → ℝ) (Sum.inl w) = 0

/-- README 5.19 (a): a *survey* of a number field `K`: a `ℚ`-embedding `j : K → Q̄` and, for each
place `w` of `K` over `S ∪ {∞}`, a place `r_w` of `Q̄` with `r_w ∘ j = w`. -/
structure Survey (S : Finset Nat.Primes) (K : Type) [Field K] [NumberField K] where
  j : K →ₐ[ℚ] Qbar
  r : {w : AbsoluteValue.Place K // IsOverS S w} → AbsoluteValue.Place Qbar
  comap_r : ∀ w, (r w).comap j.toRingHom = w.1

/-- README 5.19 (b): a *presentation* over `K` for a world `W`: a survey `(j, r)`; a finite set
`V` in bijection `w ↦ v_w` with the places of `K` over `S ∪ {∞}`; `δ : V → W.V` with `v_w` above
the place of `ℚ` at `δ(w)`; compact Hausdorff groups `H`, `Q` and `D_w`; and continuous
homomorphisms `ι : H → G`, injective with image the `g` fixing `j(K)` pointwise, `π : H → Q`,
surjective with `π(h) = 1` exactly when `ι(h) ∈ N_S`, and `D_w → H`, injective with image the
`h` with `ι(h)·r_w = r_w`. -/
structure Presentation {S : Finset Nat.Primes} (W : World S) (K : Type) [Field K] [NumberField K]
    where
  survey : Survey S K
  V : Type
  [finite : Finite V]
  place : V ≃ {w : AbsoluteValue.Place K // IsOverS S w}
  δ : V → W.V
  under_place : ∀ w, (place w).1.under ℚ = (W.place (δ w)).1
  H : Type
  [groupH : Group H]
  [topH : TopologicalSpace H]
  [topGroupH : IsTopologicalGroup H]
  [compactH : CompactSpace H]
  [t2H : T2Space H]
  Q : Type
  [groupQ : Group Q]
  [topQ : TopologicalSpace Q]
  [topGroupQ : IsTopologicalGroup Q]
  [compactQ : CompactSpace Q]
  [t2Q : T2Space Q]
  D : V → Type
  [groupD : ∀ w, Group (D w)]
  [topD : ∀ w, TopologicalSpace (D w)]
  [topGroupD : ∀ w, IsTopologicalGroup (D w)]
  [compactD : ∀ w, CompactSpace (D w)]
  [t2D : ∀ w, T2Space (D w)]
  ι : H →* Gal
  continuous_ι : Continuous ι
  injective_ι : Function.Injective ι
  mem_range_ι : ∀ g : Gal, g ∈ ι.range ↔ ∀ x : K, g (survey.j x) = survey.j x
  π : H →* Q
  continuous_π : Continuous π
  surjective_π : Function.Surjective π
  π_eq_one : ∀ h, π h = 1 ↔ ι h ∈ restrictionKernel S
  decomp : ∀ w, D w →* H
  continuous_decomp : ∀ w, Continuous (decomp w)
  injective_decomp : ∀ w, Function.Injective (decomp w)
  mem_range_decomp : ∀ w h, h ∈ (decomp w).range ↔ ι h • survey.r (place w) = survey.r (place w)

/-- **Worlds exist** (README 5.16 (iii)): for every finite set `S` of primes, the indicators of
the clopen sets `{g·u_v : Z(g)}` of prolongations are elementary functions and make a world. -/
theorem nonempty_world (S : Finset Nat.Primes) : Nonempty (World S) := by
  sorry

/-- README 5.19 (i): every number field has a survey. -/
theorem nonempty_survey (S : Finset Nat.Primes) (K : Type) [Field K] [NumberField K] :
    Nonempty (Survey S K) := by
  sorry

/-- **Presentations of Galois groups** (README 5.19 (i)). For every world `W` over `S`, every
survey `(j, r)` of a number field `K` extends to a presentation: `H = Gal(Q̄/j(K))` with its
inclusion, `Q = H/(H ∩ N_S) ≅ Gal(j(K)ℚ_S/j(K))`, and `D_w` the stabiliser of `r_w` in `H`. -/
theorem exists_presentation {S : Finset Nat.Primes} (W : World S) (K : Type) [Field K]
    [NumberField K] (σ : Survey S K) : ∃ P : Presentation W K, P.survey = σ := by
  sorry

end TauCetiRoadmap.PairedComplexesAndTheCapacityDeterminantPartVII
