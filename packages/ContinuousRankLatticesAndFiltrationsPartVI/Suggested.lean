module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.IntegrableOn
public import Mathlib.MeasureTheory.Measure.Haar.OfBasis
public import Mathlib.MeasureTheory.VectorMeasure.Order

/-!
# Continuous rank lattices and their filtrations, part VI: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline theorem of the README is statable at the pins and is stated here:

* L¹ filtrations and the trace (1.2): `IsL1Filtration.trace_sup_add_trace_inf`,
  `IsL1Filtration.trace_conv`, `IsL1Filtration.eq_of_le_of_trace_le`;
* degrees at an element (1.3): `IsL1Filtration.degreeAt_add_degreeAt_le`,
  `IsL1Filtration.degreeAt_stopLoss`, `IsL1Filtration.degreeAt_add_degreeAt_le_degreeAt_conv`;
* the integrated rank distance (2.4): `exists_metricSpace_intRankDist`,
  `IsL1Filtration.intRankDist_eq_trace_sup_sub_trace_inf`, `IsL1Filtration.intRankDist_conv_le`,
  `IsL1Filtration.integratedDegree_add_le_integratedDegree_conv`;
* two pairs of square-integrable filtrations (2.5(e)): `lintegral_comp_abs_sub_le_of_intRelRank_le`,
  `sq_intRankDist_sub_le_of_intRelRank_le`;
* finite-step filtrations of a bounded lattice (3.6–3.8): `IsFiniteStepFiltration.eq_stepSum_iff`,
  `IsFiniteStepFiltration.existsUnique_signedMeasure`, `forall_signedMeasure_nonneg_iff`,
  `IsFiniteStepFiltration.map_add_apply_Ici`, `IsFiniteStepFiltration.integratedDegree_add_le`,
  `IsFiniteStepFiltration.integratedDegree_stepSum`.

Conventions of the formal statements:

* The definitions of ContinuousRankLatticesAndFiltrations that the statements use (real-valued and
  continuous rank lattices, `rankDist`, `relRank`, L² filtrations, `filtrationDist`,
  `IsJointRankMeasure`) are restated with the same bodies, since this file imports no roadmap.
  Real filtrations (`IsRealFiltration`), their convolution (`conv`) and rank measures
  (`IsRankMeasure`) are those of ContinuousRankLatticesAndFiltrationsPartV §§1.1, 3.8 and 2.5, and
  `tail` is the tail of ContinuousRankLatticesAndFiltrationsPartIV, Conventions.
* A continuous rank lattice carries its complete-lattice structure, the one whose order, `⊔`, `⊓`,
  `⊥` and `⊤` are the given ones (ContinuousRankLatticesAndFiltrations §1.3(d)). Levelwise order,
  meets and joins of filtrations are Mathlib's pointwise structure on `ℝ → L`.
* Integrated degrees, traces, degrees at an element and the integrated rank distance are Bochner
  integrals over `ℝ`; every statement about them carries the hypotheses that make the integrands
  integrable, and no statement depends on the value `0` of a divergent integral.
* The signed Stieltjes measure law_D(x, y) of README 3.7 is the signed measure on `ℝ²` with the
  quadrant values `D(x_a ⊓ y_b) − D(⊥)`; `IsFiniteStepFiltration.existsUnique_signedMeasure` says
  that it exists and is unique, and the statements of 3.7(d) and 3.8(b) quantify over the signed
  measures with these quadrant values.
* The sum of finite-step filtrations of a bounded lattice (`stepSum`) is the finite join of
  README 3.6(b); on a continuous rank lattice it agrees with `conv` (README 3.6(c)).

Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartVI

/-! ## Definitions of ContinuousRankLatticesAndFiltrations, restated -/

/-- ContinuousRankLatticesAndFiltrations §1.1: a real-valued lattice is a lattice with a function
`val : L → ℝ` that is modular, strictly monotone, and has limits along monotone sequences on which
it is bounded: an increasing sequence with `val` bounded above has an upper bound `b` with
`val (u n) → val b`, and dually. -/
structure IsRealValuedLattice {L : Type*} [Lattice L] (val : L → ℝ) : Prop where
  sup_add_inf : ∀ a b, val (a ⊔ b) + val (a ⊓ b) = val a + val b
  strictMono : StrictMono val
  upper_limit : ∀ u : ℕ → L, Monotone u → BddAbove (range (val ∘ u)) →
    ∃ b, (∀ n, u n ≤ b) ∧ Tendsto (val ∘ u) atTop (𝓝 (val b))
  lower_limit : ∀ u : ℕ → L, Antitone u → BddBelow (range (val ∘ u)) →
    ∃ b, (∀ n, b ≤ u n) ∧ Tendsto (val ∘ u) atTop (𝓝 (val b))

/-- ContinuousRankLatticesAndFiltrations §1.1: a continuous rank lattice is a bounded real-valued
lattice with `val ⊥ = 0`. -/
structure IsContinuousRankLattice {L : Type*} [Lattice L] [BoundedOrder L] (val : L → ℝ) : Prop
    extends IsRealValuedLattice val where
  val_bot : val ⊥ = 0

/-- ContinuousRankLatticesAndFiltrations, Conventions: the rank distance
`rd(a, b) = val(a ⊔ b) − val(a ⊓ b)`. -/
def rankDist {L : Type*} [Lattice L] (val : L → ℝ) (a b : L) : ℝ :=
  val (a ⊔ b) - val (a ⊓ b)

/-- ContinuousRankLatticesAndFiltrations, Conventions: the relative rank
`rel(a, b) = val(a) − val(a ⊓ b)`. -/
def relRank {L : Type*} [Lattice L] (val : L → ℝ) (a b : L) : ℝ :=
  val a - val (a ⊓ b)

/-- ContinuousRankLatticesAndFiltrations §3.1: an L² filtration of a continuous rank lattice `L`,
taken with its complete-lattice structure, is a decreasing, left-continuous map `x : ℝ → L` with
join `⊤` and meet `⊥` such that `a ↦ a · val (x a)` is integrable on `(0, ∞)` and
`a ↦ a · (val ⊤ − val (x a))` on `(−∞, 0)`. -/
structure IsSquareIntegrableFiltration {L : Type*} [CompleteLattice L] (val : L → ℝ)
    (x : ℝ → L) : Prop where
  antitone : Antitone x
  eq_iInf_lt : ∀ a, x a = ⨅ b ∈ Iio a, x b
  iSup_eq_top : ⨆ a, x a = ⊤
  iInf_eq_bot : ⨅ a, x a = ⊥
  integrableOn_Ioi : IntegrableOn (fun a => a * val (x a)) (Ioi 0)
  integrableOn_Iio : IntegrableOn (fun a => a * (val ⊤ - val (x a))) (Iio 0)

/-- ContinuousRankLatticesAndFiltrations §4.2: `ν` is a joint rank measure of `x` and `y` if it is
a finite Borel measure on `ℝ²` with `ν([a, ∞) × [b, ∞)) = val (x a ⊓ y b)` for all `a, b`. -/
def IsJointRankMeasure {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L)
    (ν : Measure (ℝ × ℝ)) : Prop :=
  IsFiniteMeasure ν ∧ ∀ a b, ν (Ici a ×ˢ Ici b) = ENNReal.ofReal (val (x a ⊓ y b))

/-- ContinuousRankLatticesAndFiltrations §5.1: the L² distance
`d(x, y) = (2 ∫_0^∞ [I(x, y, r) + I(y, x, r)] dr)^(1/2)`, where
`I(x, y, r) = ∫ rel(x_a, y_(a − r)) da`. -/
def filtrationDist {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L) : ℝ :=
  Real.sqrt (2 * ∫ r in Ioi 0,
    ((∫ a, relRank val (x a) (y (a - r))) + ∫ a, relRank val (y a) (x (a - r))))

/-! ## Notions of ContinuousRankLatticesAndFiltrationsPartIV and PartV, restated -/

/-- ContinuousRankLatticesAndFiltrationsPartIV, Conventions: the tail of `s : ℝ → L`,
`τ_s(a) = val(⊤) − val(s_a)` for `a ≤ 0` and `τ_s(a) = val(s_a)` for `a > 0`. -/
def tail {L : Type*} [Lattice L] [BoundedOrder L] (val : L → ℝ) (s : ℝ → L) (a : ℝ) : ℝ :=
  if a ≤ 0 then val ⊤ - val (s a) else val (s a)

/-- ContinuousRankLatticesAndFiltrationsPartV §1.1(a): a real filtration of a complete lattice `K`
is a decreasing, left-continuous map `x : ℝ → K` with join `⊤` and meet `⊥`, with no moment
condition. -/
structure IsRealFiltration {K : Type*} [CompleteLattice K] (x : ℝ → K) : Prop where
  antitone : Antitone x
  eq_iInf_lt : ∀ a, x a = ⨅ b ∈ Iio a, x b
  iSup_eq_top : ⨆ a, x a = ⊤
  iInf_eq_bot : ⨅ a, x a = ⊥

/-- ContinuousRankLatticesAndFiltrationsPartV §2.5(a): `μ` is a rank measure of `x` if it is a
finite Borel measure on `ℝ` with `μ([a, ∞)) = val (x a)` for every `a`. -/
def IsRankMeasure {L : Type*} [Lattice L] (val : L → ℝ) (x : ℝ → L) (μ : Measure ℝ) : Prop :=
  IsFiniteMeasure μ ∧ ∀ a, μ (Ici a) = ENNReal.ofReal (val (x a))

/-- ContinuousRankLatticesAndFiltrationsPartV §3.8(a): the convolution
`(x ∗ y)_c = ⨅_(a + b < c) (x_a ⊔ y_b)` of two maps `ℝ → K` into a complete lattice. -/
def conv {K : Type*} [CompleteLattice K] (x y : ℝ → K) : ℝ → K :=
  fun c => ⨅ a, ⨅ b, ⨅ (_ : a + b < c), x a ⊔ y b

/-! ## Layer 1: Integrated degrees, L¹ filtrations and the trace -/

/-- README 1.1(a): for a bounded poset `P`, `D : P → ℝ` and `F : ℝ → P`, the integrand
`I_F(t) = D(F(t)) − D(⊥) − [t ≤ 0]·(D(⊤) − D(⊥))`. -/
def degreeIntegrand {P : Type*} [LE P] [BoundedOrder P] (D : P → ℝ) (F : ℝ → P) (t : ℝ) : ℝ :=
  D (F t) - D ⊥ - (Iic (0 : ℝ)).indicator (fun _ => D ⊤ - D ⊥) t

/-- README 1.1(a): the integrated degree `ID_D(F) = ∫ I_F(t) dt`, used where `I_F` is
integrable. -/
def integratedDegree {P : Type*} [LE P] [BoundedOrder P] (D : P → ℝ) (F : ℝ → P) : ℝ :=
  ∫ t, degreeIntegrand D F t

/-- README 1.2(a): an L¹ filtration of a continuous rank lattice `L` is a real filtration whose
tail is integrable on `ℝ`. -/
structure IsL1Filtration {L : Type*} [CompleteLattice L] (val : L → ℝ) (x : ℝ → L) : Prop
    extends IsRealFiltration x where
  integrable_tail : Integrable (tail val x)

/-- README 1.2(a): the trace `tr x = ID_val(x)`. -/
def trace {L : Type*} [LE L] [BoundedOrder L] (val : L → ℝ) (x : ℝ → L) : ℝ :=
  integratedDegree val x

/-- README 1.3(a): the degree of `x` at `U`, `deg_x(U) = ID_(val(· ⊓ U))(x)
= ∫ (val(x_a ⊓ U) − [a ≤ 0]·val(U)) da` when `val ⊥ = 0`. -/
def degreeAt {L : Type*} [Lattice L] [BoundedOrder L] (val : L → ℝ) (x : ℝ → L) (U : L) : ℝ :=
  integratedDegree (fun u => val (u ⊓ U)) x

/-- README 1.2(b), (c): the L¹ filtrations are closed under levelwise meets and joins, and the
trace is modular: `tr(x ⊔ y) + tr(x ⊓ y) = tr x + tr y`. -/
theorem IsL1Filtration.trace_sup_add_trace_inf {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y : ℝ → L} (hx : IsL1Filtration val x)
    (hy : IsL1Filtration val y) :
    IsL1Filtration val (x ⊓ y) ∧ IsL1Filtration val (x ⊔ y) ∧
      trace val (x ⊔ y) + trace val (x ⊓ y) = trace val x + trace val y := by
  sorry

/-- README 1.2(b), (c): the L¹ filtrations are closed under convolution, and the trace is additive:
`tr(x ∗ y) = tr x + tr y`. -/
theorem IsL1Filtration.trace_conv {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y : ℝ → L} (hx : IsL1Filtration val x)
    (hy : IsL1Filtration val y) :
    IsL1Filtration val (conv x y) ∧ trace val (conv x y) = trace val x + trace val y := by
  sorry

/-- README 1.2(d): the trace is strictly increasing on L¹ filtrations: `x ≤ y` and
`tr y ≤ tr x` force `x = y`. -/
theorem IsL1Filtration.eq_of_le_of_trace_le {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y : ℝ → L} (hx : IsL1Filtration val x)
    (hy : IsL1Filtration val y) (hxy : x ≤ y) (htr : trace val y ≤ trace val x) : x = y := by
  sorry

/-- README 1.3(b): for an L¹ filtration `x`, `U ↦ deg_x(U)` is supermodular. -/
theorem IsL1Filtration.degreeAt_add_degreeAt_le {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x : ℝ → L} (hx : IsL1Filtration val x) (S T : L) :
    degreeAt val x S + degreeAt val x T ≤ degreeAt val x (S ⊔ T) + degreeAt val x (S ⊓ T) := by
  sorry

/-- README 1.3(d): the stop-loss transform. For an L¹ filtration `x` with rank measure `μ` and a
real `a`, `deg_x(x_a) − a·val(x_a) = ∫ max(u − a, 0) dμ(u)`, and this is the largest value of
`deg_x(U) − a·val(U)` over `U ∈ L`. -/
theorem IsL1Filtration.degreeAt_stopLoss {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x : ℝ → L} (hx : IsL1Filtration val x) {μ : Measure ℝ}
    (hμ : IsRankMeasure val x μ) (a : ℝ) :
    degreeAt val x (x a) - a * val (x a) = ∫ u, max (u - a) 0 ∂μ ∧
      ∀ U, degreeAt val x U - a * val U ≤ degreeAt val x (x a) - a * val (x a) := by
  sorry

/-- README 1.3(e): degrees at an element are superadditive under convolution:
`deg_x(U) + deg_y(U) ≤ deg_(x ∗ y)(U)`. -/
theorem IsL1Filtration.degreeAt_add_degreeAt_le_degreeAt_conv {L : Type*} [CompleteLattice L]
    {val : L → ℝ} (hL : IsContinuousRankLattice val) {x y : ℝ → L} (hx : IsL1Filtration val x)
    (hy : IsL1Filtration val y) (U : L) :
    degreeAt val x U + degreeAt val y U ≤ degreeAt val (conv x y) U := by
  sorry

/-! ## Layer 2: The integrated rank distance and mixed moments -/

/-- README 2.4(a): the integrated rank distance `d₁(x, y) = ∫ rd(x_a, y_a) da`. -/
def intRankDist {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L) : ℝ :=
  ∫ a, rankDist val (x a) (y a)

/-- README Conventions and 2.5(e): the integrated relative rank `I(x, y, r) = ∫ rel(x_a, y_(a − r)) da`
of ContinuousRankLatticesAndFiltrations §5.1. -/
def intRelRank {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L) (r : ℝ) : ℝ :=
  ∫ a, relRank val (x a) (y (a - r))

/-- README 2.4(a): `d₁` is a metric on the L¹ filtrations of a continuous rank lattice. -/
theorem exists_metricSpace_intRankDist {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) :
    ∃ m : MetricSpace {x : ℝ → L // IsL1Filtration val x},
      ∀ x y, m.dist x y = intRankDist val x.1 y.1 := by
  sorry

/-- README 2.4(a): `d₁(x, y) = tr(x ⊔ y) − tr(x ⊓ y)`, the rank distance of the trace. -/
theorem IsL1Filtration.intRankDist_eq_trace_sup_sub_trace_inf {L : Type*} [CompleteLattice L]
    {val : L → ℝ} (hL : IsContinuousRankLattice val) {x y : ℝ → L} (hx : IsL1Filtration val x)
    (hy : IsL1Filtration val y) :
    intRankDist val x y = trace val (x ⊔ y) - trace val (x ⊓ y) := by
  sorry

/-- README 2.4(c): convolution with a fixed L¹ filtration does not increase `d₁`. -/
theorem IsL1Filtration.intRankDist_conv_le {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y z : ℝ → L} (hx : IsL1Filtration val x)
    (hy : IsL1Filtration val y) (hz : IsL1Filtration val z) :
    intRankDist val (conv x z) (conv y z) ≤ intRankDist val x y := by
  sorry

/-- README 2.4(e): let `deg : L → ℝ` be supermodular and `C`-Lipschitz for the rank distance.
Every L¹ filtration is `deg`-integrable, `abs(ID_deg(x) − ID_deg(y)) ≤ C·d₁(x, y)`, and
`ID_deg(x) + ID_deg(y) ≤ ID_deg(x ∗ y)`. -/
theorem IsL1Filtration.integratedDegree_add_le_integratedDegree_conv {L : Type*}
    [CompleteLattice L] {val : L → ℝ} (hL : IsContinuousRankLattice val) {deg : L → ℝ} {C : ℝ}
    (hdeg : ∀ S T, deg S + deg T ≤ deg (S ⊔ T) + deg (S ⊓ T))
    (hC : ∀ S T, |deg S - deg T| ≤ C * rankDist val S T) {x y : ℝ → L}
    (hx : IsL1Filtration val x) (hy : IsL1Filtration val y) :
    Integrable (degreeIntegrand deg x) ∧
      |integratedDegree deg x - integratedDegree deg y| ≤ C * intRankDist val x y ∧
      integratedDegree deg x + integratedDegree deg y ≤ integratedDegree deg (conv x y) := by
  sorry

/-- README 2.5(e): two pairs of filtrations. Let `x, y` be L² filtrations of `L` and `s, t` of a
continuous rank lattice `K`, with `I(s, t, r) + I(t, s, r) ≤ I(x, y, r) + I(y, x, r)` for every
`r ≥ 0`. Then `∫ φ(abs(u − w)) dν_(s,t) ≤ ∫ φ(abs(u − w)) dν_(x,y)` in `[0, ∞]` for every `φ`
increasing and convex on `[0, ∞)` with `φ(0) = 0`. -/
theorem lintegral_comp_abs_sub_le_of_intRelRank_le {L K : Type*} [CompleteLattice L]
    [CompleteLattice K] {val : L → ℝ} {valK : K → ℝ} (hL : IsContinuousRankLattice val)
    (hK : IsContinuousRankLattice valK) {x y : ℝ → L} {s t : ℝ → K}
    (hx : IsSquareIntegrableFiltration val x) (hy : IsSquareIntegrableFiltration val y)
    (hs : IsSquareIntegrableFiltration valK s) (ht : IsSquareIntegrableFiltration valK t)
    (hI : ∀ r, 0 ≤ r →
      intRelRank valK s t r + intRelRank valK t s r ≤ intRelRank val x y r + intRelRank val y x r)
    {ν ν' : Measure (ℝ × ℝ)} (hν : IsJointRankMeasure val x y ν)
    (hν' : IsJointRankMeasure valK s t ν') {φ : ℝ → ℝ} (hφm : MonotoneOn φ (Ici 0))
    (hφc : ConvexOn ℝ (Ici 0) φ) (hφ0 : φ 0 = 0) :
    ∫⁻ q, ENNReal.ofReal (φ |q.1 - q.2|) ∂ν' ≤ ∫⁻ q, ENNReal.ofReal (φ |q.1 - q.2|) ∂ν := by
  sorry

/-- README 2.5(e): under the hypotheses of `lintegral_comp_abs_sub_le_of_intRelRank_le`,
`(d₁(x, y) − d₁(s, t))² ≤ val(⊤)·(d(x, y)² − d(s, t)²)`, with `val(⊤)` the total rank of `L`. -/
theorem sq_intRankDist_sub_le_of_intRelRank_le {L K : Type*} [CompleteLattice L]
    [CompleteLattice K] {val : L → ℝ} {valK : K → ℝ} (hL : IsContinuousRankLattice val)
    (hK : IsContinuousRankLattice valK) {x y : ℝ → L} {s t : ℝ → K}
    (hx : IsSquareIntegrableFiltration val x) (hy : IsSquareIntegrableFiltration val y)
    (hs : IsSquareIntegrableFiltration valK s) (ht : IsSquareIntegrableFiltration valK t)
    (hI : ∀ r, 0 ≤ r →
      intRelRank valK s t r + intRelRank valK t s r ≤ intRelRank val x y r + intRelRank val y x r) :
    (intRankDist val x y - intRankDist valK s t) ^ 2 ≤
      val ⊤ * (filtrationDist val x y ^ 2 - filtrationDist valK s t ^ 2) := by
  sorry

/-! ## Layer 3: Finite-step filtrations of a bounded lattice -/

/-- README 3.6(a): a finite-step filtration of a bounded lattice `L` is a decreasing map
`x : ℝ → L` with finitely many values, taking the values `⊤` and `⊥`, and constant on an interval
`(b, a]` to the left of every `a`; equivalently, there are levels `β₁ < ⋯ < β_p` with `x = ⊤` on
`(−∞, β₁]`, `x` constant on each `(β_(i−1), β_i]` and `x = ⊥` on `(β_p, ∞)`. -/
structure IsFiniteStepFiltration {L : Type*} [Lattice L] [BoundedOrder L] (x : ℝ → L) :
    Prop where
  antitone : Antitone x
  finite_range : (range x).Finite
  exists_eq_top : ∃ a, x a = ⊤
  exists_eq_bot : ∃ a, x a = ⊥
  exists_eqOn_Ioc : ∀ a, ∃ b < a, ∀ c ∈ Ioc b a, x c = x a

open Classical in
/-- README 3.6(b): the sum `(x ∗ y)_t = ⋁{x_a ⊓ y_b : a + b ≥ t}` of two finite-step filtrations,
a join of finitely many elements. The value `⊥` when the set of meets is infinite is a junk value:
for finite-step `x` and `y` the set is finite. -/
def stepSum {L : Type*} [Lattice L] [BoundedOrder L] (x y : ℝ → L) (t : ℝ) : L :=
  if h : {u : L | ∃ a b, t ≤ a + b ∧ x a ⊓ y b = u}.Finite then h.toFinset.sup id else ⊥

/-- README 3.6(f): in a bounded modular lattice, a finite-step filtration `z` is the sum of `x`
and `y` exactly when `x_a ⊓ y_b ≤ z_(a+b) ≤ x_a ⊔ y_b` for all `a, b`. -/
theorem IsFiniteStepFiltration.eq_stepSum_iff {L : Type*} [Lattice L] [BoundedOrder L]
    [IsModularLattice L] {x y z : ℝ → L} (hx : IsFiniteStepFiltration x)
    (hy : IsFiniteStepFiltration y) (hz : IsFiniteStepFiltration z) :
    z = stepSum x y ↔ ∀ a b, x a ⊓ y b ≤ z (a + b) ∧ z (a + b) ≤ x a ⊔ y b := by
  sorry

/-- README 3.7(a), (b): for finite-step filtrations `x, y` of a bounded lattice and any
`D : L → ℝ`, there is exactly one signed measure `law_D(x, y)` on `ℝ²` with
`law_D(x, y)([a, ∞) × [b, ∞)) = D(x_a ⊓ y_b) − D(⊥)` for all `a, b`. -/
theorem IsFiniteStepFiltration.existsUnique_signedMeasure {L : Type*} [Lattice L]
    [BoundedOrder L] (D : L → ℝ) {x y : ℝ → L} (hx : IsFiniteStepFiltration x)
    (hy : IsFiniteStepFiltration y) :
    ∃! σ : SignedMeasure (ℝ × ℝ), ∀ a b, σ (Ici a ×ˢ Ici b) = D (x a ⊓ y b) - D ⊥ := by
  sorry

/-- README 3.7(d): on a bounded lattice, `law_D(x, y) ≥ 0` for all finite-step filtrations `x, y`
exactly when `D` is increasing and supermodular. -/
theorem forall_signedMeasure_nonneg_iff {L : Type*} [Lattice L] [BoundedOrder L] (D : L → ℝ) :
    (∀ x y : ℝ → L, IsFiniteStepFiltration x → IsFiniteStepFiltration y →
      ∀ σ : SignedMeasure (ℝ × ℝ), (∀ a b, σ (Ici a ×ˢ Ici b) = D (x a ⊓ y b) - D ⊥) →
        0 ≤ σ) ↔
      Monotone D ∧ ∀ u v, D u + D v ≤ D (u ⊔ v) + D (u ⊓ v) := by
  sorry

/-- README 3.8(b): in a bounded modular lattice and for a modular `D : L → ℝ`, the image of
`law_D(x, y)` under `(s, t) ↦ s + t` is `law_D(x ∗ y)`: its value on `[c, ∞)` is
`D((x ∗ y)_c) − D(⊥)`. -/
theorem IsFiniteStepFiltration.map_add_apply_Ici {L : Type*} [Lattice L] [BoundedOrder L]
    [IsModularLattice L] {D : L → ℝ} (hD : ∀ u v, D (u ⊔ v) + D (u ⊓ v) = D u + D v)
    {x y : ℝ → L} (hx : IsFiniteStepFiltration x) (hy : IsFiniteStepFiltration y)
    {σ : SignedMeasure (ℝ × ℝ)} (hσ : ∀ a b, σ (Ici a ×ˢ Ici b) = D (x a ⊓ y b) - D ⊥)
    (c : ℝ) :
    σ.map (fun q : ℝ × ℝ => q.1 + q.2) (Ici c) = D (stepSum x y c) - D ⊥ := by
  sorry

/-- README 3.8(c), (d): let `P` be a sublattice of a bounded lattice `L` containing all values of
the finite-step filtrations `x` and `y`, and `deg : L → ℝ` supermodular on `P`. Then all values of
`x ∗ y` lie in `P`, and `ID_deg(x) + ID_deg(y) ≤ ID_deg(x ∗ y)`. -/
theorem IsFiniteStepFiltration.integratedDegree_add_le {L : Type*} [Lattice L] [BoundedOrder L]
    (P : Sublattice L) {deg : L → ℝ}
    (hdeg : ∀ S ∈ P, ∀ T ∈ P, deg S + deg T ≤ deg (S ⊔ T) + deg (S ⊓ T)) {x y : ℝ → L}
    (hx : IsFiniteStepFiltration x) (hy : IsFiniteStepFiltration y) (hxP : ∀ a, x a ∈ P)
    (hyP : ∀ a, y a ∈ P) :
    (∀ c, stepSum x y c ∈ P) ∧
      integratedDegree deg x + integratedDegree deg y ≤ integratedDegree deg (stepSum x y) := by
  sorry

/-- README 3.8(c), (d): for `D : L → ℝ` modular on a sublattice `P` containing all values of the
finite-step filtrations `x` and `y`, `ID_D(x ∗ y) = ID_D(x) + ID_D(y)`. -/
theorem IsFiniteStepFiltration.integratedDegree_stepSum {L : Type*} [Lattice L] [BoundedOrder L]
    (P : Sublattice L) {D : L → ℝ}
    (hD : ∀ S ∈ P, ∀ T ∈ P, D (S ⊔ T) + D (S ⊓ T) = D S + D T) {x y : ℝ → L}
    (hx : IsFiniteStepFiltration x) (hy : IsFiniteStepFiltration y) (hxP : ∀ a, x a ∈ P)
    (hyP : ∀ a, y a ∈ P) :
    integratedDegree D (stepSum x y) = integratedDegree D x + integratedDegree D y := by
  sorry

end TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartVI
