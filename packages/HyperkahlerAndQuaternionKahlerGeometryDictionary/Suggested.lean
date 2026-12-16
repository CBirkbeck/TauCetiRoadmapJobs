module

import TauCeti.Geometry.Manifold.DifferentialForm.Closed.Basic
import TauCeti.Geometry.Manifold.Riemannian.AlmostComplex
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Ricci
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Hom

/-!
# Hyperkähler and quaternion-Kähler geometry, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib and
Tau Ceti, the headline theorems of the roadmap that are statable at the pins, each with `sorry`,
together with the few definitions their statements need.

## Headline theorems

1. **Closed triples** (README §1.1). On a smooth Riemannian manifold, three metric-orthogonal
   smooth almost complex structures `J₁, J₂, J₃` with `J₁J₂ = J₃` are Levi-Civita parallel, that
   is form a hyperkähler structure (`IsHyperkahler`), exactly when their Kähler forms
   `ω_a(u, v) = g(J_a u, v)` are closed (`isHyperkahler_iff_isClosed_kahlerTwoForm`). The form of
   the criterion that starts from three 2-forms alone, standard at every point, is this statement
   read through the linear algebra of README §0.1, which recovers the metric and the three
   complex structures from the forms.
2. **Ricci-flatness** (README §1.1). A hyperkähler metric is Ricci-flat
   (`IsHyperkahler.ricciTensor_eq_zero`).
3. **Freeness of the ADHM action** (README §7.1). For `t ≠ 0` the unitary group `U(n)` acts freely
   on the level `μ_ℝ = (t/2i)·1` of the real moment map on the ADHM data space `ADHMData n r`
   (`ADHMData.eq_one_of_unitaryAction_eq`), hence on the ADHM level and on its centred version.

Headline theorems of the README that are not statable at the pins, and what each lacks:

* the **hyperkähler quotient** (README §2.2), and with it the statement that the ADHM quotient at
  `t ≠ 0` is a hyperkähler manifold of dimension `4nr` (README §7.1): the pins build the quotient
  of a regular level by a free proper action only for a single equivariant moment map
  (`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.orbitRelQuotientChartedSpace`), with a charted
  structure built from regularity proofs; the level of a triple of moment maps carries no smooth
  action of the group at the pins, so its quotient and the forms on it cannot be named;
* the **Gibbons–Hawking construction** (README §3.1) and the smooth extension of the multi-centre
  metrics (README §3.2): the pins have topological principal bundles (`TauCeti.PrincipalBundle`)
  but no smooth principal circle bundle with a connection 1-form;
* the **quaternion-Kähler structure** of quaternionic hyperbolic space and of its quotients
  (README §6.1–§6.2): the pins have no smooth subbundle of the endomorphism bundle `End(TM)`, so a
  parallel rank-3 subbundle locally spanned by complex structures cannot be stated.

The remaining layers are definitions (definite triples, gravitational instantons and their model
ends, special Kähler structures, monopole moduli spaces) whose theorems are the facts that make
them meaningful; they stay in the README.
-/

open Bundle Matrix
open scoped Manifold ContDiff

noncomputable section

namespace TauCetiRoadmap.HyperkahlerAndQuaternionKahlerGeometryDictionary

/-! ## Layer 1: hyperkähler structures -/

section Hyperkahler

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [TopologicalSpace M] [ChartedSpace H M]
  [IsManifold I ∞ M]

/-- **§1.1. Hyperkähler structures.** Three smooth almost complex structures `J₁, J₂, J₃` on a
smooth Riemannian manifold `(M, g)` form a hyperkähler structure when each is orthogonal for `g`,
`J₁J₂ = J₃`, and each is parallel for the Levi-Civita connection of `g`, that is its covariant
derivative as a section of `End(TM)` vanishes (CVZ24, Definition 1.1; Hit92 §2.1). By Tau Ceti's
`TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero` each `(g, J_a)` is then
Kähler. -/
structure IsHyperkahler [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    (J₁ J₂ J₃ : TauCeti.SmoothAlmostComplexStructure I M) : Prop where
  /-- `J₁` is orthogonal for the metric. -/
  inner_apply_apply₁ : ∀ (x : M) (u v : TangentSpace I x), inner ℝ (J₁ x u) (J₁ x v) = inner ℝ u v
  /-- `J₂` is orthogonal for the metric. -/
  inner_apply_apply₂ : ∀ (x : M) (u v : TangentSpace I x), inner ℝ (J₂ x u) (J₂ x v) = inner ℝ u v
  /-- `J₃` is orthogonal for the metric. -/
  inner_apply_apply₃ : ∀ (x : M) (u v : TangentSpace I x), inner ℝ (J₃ x u) (J₃ x v) = inner ℝ u v
  /-- The quaternion relation `J₁J₂ = J₃`. -/
  apply_apply : ∀ (x : M) (v : TangentSpace I x), J₁ x (J₂ x v) = J₃ x v
  /-- `J₁` is parallel for the Levi-Civita connection. -/
  parallel₁ : ∀ x : M, (CovariantDerivative.leviCivitaConnection I M).hom
    (CovariantDerivative.leviCivitaConnection I M) J₁.toEndomorphism x = 0
  /-- `J₂` is parallel for the Levi-Civita connection. -/
  parallel₂ : ∀ x : M, (CovariantDerivative.leviCivitaConnection I M).hom
    (CovariantDerivative.leviCivitaConnection I M) J₂.toEndomorphism x = 0
  /-- `J₃` is parallel for the Levi-Civita connection. -/
  parallel₃ : ∀ x : M, (CovariantDerivative.leviCivitaConnection I M).hom
    (CovariantDerivative.leviCivitaConnection I M) J₃.toEndomorphism x = 0

/-- **§1.1. The closed-triple criterion**, in its metric form (Hit92, Theorem 2, states it for the
forms alone, which determine the metric and the structures by README §0.1). Three metric-orthogonal
smooth almost complex structures with `J₁J₂ = J₃` form a hyperkähler structure exactly when their
three Kähler forms `ω_a(u, v) = g(J_a u, v)` are closed. Route: `σ = ω₂ + iω₃` is of type `(2, 0)` for `J₁`
with kernel the `−i`-eigenbundle, so its closedness makes that eigenbundle involutive and the
Nijenhuis tensor of `J₁` vanish (Tau Ceti's
`TauCeti.SmoothAlmostComplexStructure.isInvolutiveComplexDistribution_eigenspace_neg_I_iff`); with
`ω₁` closed, `J₁` is parallel by
`TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero`, and likewise for the cyclic
permutations. -/
theorem isHyperkahler_iff_isClosed_kahlerTwoForm
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    (J₁ J₂ J₃ : TauCeti.SmoothAlmostComplexStructure I M)
    (h₁ : ∀ (x : M) (u v : TangentSpace I x), inner ℝ (J₁ x u) (J₁ x v) = inner ℝ u v)
    (h₂ : ∀ (x : M) (u v : TangentSpace I x), inner ℝ (J₂ x u) (J₂ x v) = inner ℝ u v)
    (h₃ : ∀ (x : M) (u v : TangentSpace I x), inner ℝ (J₃ x u) (J₃ x v) = inner ℝ u v)
    (h₁₂ : ∀ (x : M) (v : TangentSpace I x), J₁ x (J₂ x v) = J₃ x v) :
    IsHyperkahler J₁ J₂ J₃ ↔
      (J₁.kahlerTwoForm h₁).IsClosed ∧ (J₂.kahlerTwoForm h₂).IsClosed ∧
        (J₃.kahlerTwoForm h₃).IsClosed := by
  sorry

/-- **§1.1. Ricci-flatness.** The Ricci tensor of a hyperkähler metric vanishes. Route: on a Kähler
manifold the Ricci form is `ρ(X, Y) = −½ Σ_l ⟨R(X, Y)e_l, J₁e_l⟩` (first Bianchi identity and
`∇J₁ = 0`); each `R(X, Y)` commutes with `J₁`, `J₂` and `J₃`, and the trace of `J₁ ∘ A` vanishes
for every `A` commuting with `J₂`, because `J₂⁻¹J₁J₂ = −J₁`. -/
theorem IsHyperkahler.ricciTensor_eq_zero [T2Space M]
    [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]
    {J₁ J₂ J₃ : TauCeti.SmoothAlmostComplexStructure I M} (h : IsHyperkahler J₁ J₂ J₃) (x : M) :
    (CovariantDerivative.leviCivitaConnection I M).ricciTensor x = 0 := by
  sorry

end Hyperkahler

/-! ## Layer 7: the ADHM quotient -/

section ADHM

/-- **§7.1. The ADHM data space** `M(n, r) = End(ℂⁿ)² ⊕ Hom(ℂ^r, ℂⁿ) ⊕ Hom(ℂⁿ, ℂ^r)` of tuples
`(B₁, B₂, i, j)`, with `n` and `r` the index types of `ℂⁿ` and `ℂ^r`. -/
@[ext]
structure ADHMData (n r : Type*) [Fintype n] [Fintype r] where
  /-- The first endomorphism of `ℂⁿ`. -/
  B₁ : Matrix n n ℂ
  /-- The second endomorphism of `ℂⁿ`. -/
  B₂ : Matrix n n ℂ
  /-- The map `ℂ^r → ℂⁿ`. -/
  i : Matrix n r ℂ
  /-- The map `ℂⁿ → ℂ^r`. -/
  j : Matrix r n ℂ

namespace ADHMData

/-- **§7.1.** The action of the unitary group `U(n)` on the ADHM data space:
`g·(B₁, B₂, i, j) = (gB₁g⁻¹, gB₂g⁻¹, gi, jg⁻¹)`, where `g⁻¹ = g*`. -/
def unitaryAction {n r : Type*} [Fintype n] [DecidableEq n] [Fintype r]
    (g : Matrix.unitaryGroup n ℂ) (x : ADHMData n r) : ADHMData n r where
  B₁ := (g : Matrix n n ℂ) * x.B₁ * star (g : Matrix n n ℂ)
  B₂ := (g : Matrix n n ℂ) * x.B₂ * star (g : Matrix n n ℂ)
  i := (g : Matrix n n ℂ) * x.i
  j := x.j * star (g : Matrix n n ℂ)

/-- **§7.1.** The real moment map of the `U(n)` action,
`μ_ℝ = (1/2i)([B₁, B₁*] + [B₂, B₂*] + ii* − j*j)`, a skew-Hermitian matrix, that is an element
of `𝔲(n)` (Car11 §2). -/
def realMoment {n r : Type*} [Fintype n] [Fintype r] (x : ADHMData n r) : Matrix n n ℂ :=
  (2 * Complex.I)⁻¹ • (x.B₁ * x.B₁ᴴ - x.B₁ᴴ * x.B₁ + (x.B₂ * x.B₂ᴴ - x.B₂ᴴ * x.B₂) +
    x.i * x.iᴴ - x.jᴴ * x.j)

/-- **§7.1. Freeness of the ADHM action.** For a real `t ≠ 0`, an element of `U(n)` that fixes a
point of the level `μ_ℝ = (t/2i)·1` of the real moment map is the identity. The complex moment map
plays no part, so the action is free on the ADHM level `μ_ℝ = (t/2i)·1, μ_ℂ = 0` and on its centred
version. Route: `g` fixes `(B₁, B₂, i, j)`, so `B₁`, `B₂`, `B₁*`, `B₂*` preserve `V' = im(g − 1)`
and its orthogonal complement `ker(g − 1)`, `im i ⊆ ker(g − 1)` and `j` vanishes on `V'`;
compressing the moment-map equation to `V'` and taking traces gives `0 = t·dim V'`. -/
theorem eq_one_of_unitaryAction_eq {n r : Type*} [Fintype n] [DecidableEq n] [Fintype r]
    {t : ℝ} (ht : t ≠ 0) {x : ADHMData n r}
    (hx : x.realMoment = ((t : ℂ) / (2 * Complex.I)) • (1 : Matrix n n ℂ))
    {g : Matrix.unitaryGroup n ℂ} (hg : unitaryAction g x = x) : g = 1 := by
  sorry

end ADHMData

end ADHM

end TauCetiRoadmap.HyperkahlerAndQuaternionKahlerGeometryDictionary
