module

public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Topology.Order.Real

/-!
# Realisation of matrix rank functionals, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline theorem of the README is statable at the pins and is stated here:

* log indices of lattice words (2.1(b)), in the form for every pair of matrices `k`, `p` with
  `[k; p]` right-invertible: `IsLatticeSystem.latticeLogIndex_map_inf_ker`;
* the comparison theorem for closed systems with densely generating families (4.1):
  `IsClosedSystem.exists_iso_of_isDenselyGenerating`;
* uniqueness of closed realisations of shift-preorder data (5.2) and of column functionals (6.3):
  `IsShiftPreorderRealisation.exists_iso` and `Alphabet.IsColumnRealisation.exists_iso`;
* the action of the renaming group on a closed realisation of a column functional (6.4):
  `Alphabet.IsColumnRealisation.exists_renaming_action`;
* scalar conditions at a prime (7.1, 7.2(b)): `IsClosedSystem.isScalarCondition_of_prime` and
  `Alphabet.IsColumnRealisation.isScalarCondition_of_primeLaw`.

Conventions of the formal statements:

* Submodule systems, measured systems, lattice systems and closed systems are those of
  ContinuousRankLatticesAndFiltrations (9.1, 9.2, 10.1) and LatticeSystemsWithRealScalingAndPlaces
  (3.1, 4.1, 4.2). `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsStrictCompleteSystem`,
  `coordPower`, `coordSum`, `IsLatticeSystem`, `latticeLogIndex`, `IsClosedSystem` and
  `IsScalarCondition` restate the definitions of those roadmaps' companion files with the same
  bodies, and `colSpan` that of RealisationOfMatrixRankFunctionals (1.3), since this file cannot
  import another roadmap. Coordinate alphabets, paths, renamings, column functionals and
  `Q`-admissibility (`Alphabet`, `Alphabet.Space`, `Alphabet.zeroPath`, `Alphabet.IsRenamingOn`,
  `Alphabet.pathTransport`, `Alphabet.IsFiniteRenaming`, `Alphabet.ColumnMap`,
  `Alphabet.IsAdmissibleSystem`, `HasUnitColumns`, `columnScaled`) restate the companion file of
  EntropyProfilesAndGaussianModelsPartII with the same bodies.
* A one-coordinate subspace is a submodule `V` of `W`, with power `coordPower V Unit` in one
  coordinate; `oneCoordScale scale t V` is the one-coordinate subspace whose power is
  `scale_t(V^1)`.
* Three notions that the suppliers state in prose only are formalised here from that prose:
  lattice words and their values (`LatticeWord`, `LatticeWord.wordValue`;
  RealisationOfMatrixRankFunctionals 2.1), dense generation (`IsDenselyGenerating`;
  RealisationOfMatrixRankFunctionals 3.4), and closed realisations of a column functional
  (`Alphabet.IsColumnRealisation`; EntropyProfilesAndGaussianModelsPartII 6.4).
* Morphisms and isomorphisms of closed systems (`IsClosedSystemHom`, `IsClosedSystemIso`, README
  3.1) are families of maps on all submodules whose axioms are required on closed subspaces; they
  are constrained only there, so uniqueness is stated as equality on closed subspaces, and each
  uniqueness clause holds among all morphisms with the stated property, not only among
  isomorphisms.
* Closed realisations of shift-preorder data (`IsShiftPreorderRealisation`, README 5.1) take the
  datum in the form of RealisationOfMatrixRankFunctionals 9.1 and ask none of its axioms.
* The renaming group 𝒢 is the set of permutations that are renamings on some finite set of
  coordinates (`Alphabet.IsFiniteRenaming`); a homomorphism from 𝒢 is a map from permutations
  that is multiplicative on that set.

Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open Filter Topology
open scoped ENNReal NNReal

universe u v w

namespace TauCetiRoadmap.RealisationOfMatrixRankFunctionalsPartII

/-! ## Definitions of the supplier roadmaps -/

/-- ContinuousRankLatticesAndFiltrations, Conventions: a `κ × ι` matrix `t` over `R` acts on
`W^ι` by `(t · x)_k = Σ_i t_(k i) • x_i`. -/
def matrixAct {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    [Fintype ι] (t : Matrix κ ι R) : (ι → W) →ₗ[R] (κ → W) :=
  LinearMap.pi fun k => ∑ i, t k i • LinearMap.proj i

/-- ContinuousRankLatticesAndFiltrations 9.1: a family `D ι` of submodules of `W^ι`, one for each
finite type `ι`, is a submodule system if it contains `0` and is closed under intersections, sums,
and images and preimages under matrices over `R`. -/
structure IsSubmoduleSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W))) : Prop where
  zero_mem : ∀ (ι : Type) [Finite ι], ⊥ ∈ D ι
  inf_closed : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ⊓ B ∈ D ι
  sup_closed : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ⊔ B ∈ D ι
  image_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A},
    A ∈ D ι → A.map (matrixAct t) ∈ D κ
  preimage_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {B},
    B ∈ D κ → B.comap (matrixAct t) ∈ D ι

/-- ContinuousRankLatticesAndFiltrations 10.1: a relative size `rel` on a submodule system `D`, with
values in `[0, ∞]`, makes it a measured system if `rel(A, B) = 0` for `A ⊆ B`,
`rel(A, A ∩ B) = rel(A, B)`, `rel(A, C) = rel(A, B) + rel(B, C)` for `C ⊆ B ⊆ A`, and
`rel(tA + E, E) = rel(A, t⁻¹E)` for every matrix `t`. -/
structure IsMeasuredSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) : Prop
    extends IsSubmoduleSystem D where
  rel_of_le : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ≤ B → rel ι A B = 0
  rel_inf_right : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → rel ι A (A ⊓ B) = rel ι A B
  rel_chain : ∀ {ι : Type} [Finite ι] {A B C}, A ∈ D ι → B ∈ D ι → C ∈ D ι → C ≤ B → B ≤ A →
    rel ι A C = rel ι A B + rel ι B C
  rel_image_sup : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A E}, A ∈ D ι →
    E ∈ D κ → rel κ (A.map (matrixAct t) ⊔ E) E = rel ι A (E.comap (matrixAct t))

/-- ContinuousRankLatticesAndFiltrations 10.1: a measured system is complete (increasing sequences
of bounded relative size have a distinguished upper limit, and dually) and strict
(`rel(A, B) = 0` forces `A ⊆ B`); its mass may be infinite. -/
structure IsStrictCompleteSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W]
    [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) : Prop
    extends IsMeasuredSystem D rel where
  complete_up : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Monotone A → (⨆ n, rel ι (A n) (A 0)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι (A n) B = 0) ∧ Tendsto (fun n => rel ι B (A n)) atTop (𝓝 0)
  complete_down : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Antitone A → (⨆ n, rel ι (A 0) (A n)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι B (A n) = 0) ∧ Tendsto (fun n => rel ι (A n) B) atTop (𝓝 0)
  strict : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → rel ι A B = 0 → A ≤ B

/-- ContinuousRankLatticesAndFiltrations 9.2: the power
`o^ι = {x ∈ W^ι : x_i ∈ o for every i}` of a submodule `o` of `W`. -/
def coordPower {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (o : Submodule R W) (ι : Type) : Submodule R (ι → W) :=
  Submodule.pi Set.univ fun _ => o

/-- ContinuousRankLatticesAndFiltrations 9.2: the direct sum
`A ⊕ B ⊆ W^(ι ⊕ κ)` of `A ⊆ W^ι` and `B ⊆ W^κ`. -/
def coordSum {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type}
    (A : Submodule R (ι → W)) (B : Submodule R (κ → W)) : Submodule R (ι ⊕ κ → W) :=
  A.comap (LinearMap.funLeft R W Sum.inl) ⊓ B.comap (LinearMap.funLeft R W Sum.inr)

/-- LatticeSystemsWithRealScalingAndPlaces 3.1: a lattice system over `R` is a complete strict
measured submodule system with the unit lattice `o` (axiom (L1): `o^1` is a lattice, hence
distinguished), sublattices `L ι` of lattices containing `o^ι` at finite relative size from it (L2),
closed under the operations of (L3) and under limits (L4), and a flow `shift` of order automorphisms
of each `L ι` preserving `rel` (L5), with `o^ι ⊆ shift_s(o^ι)` of relative size `s · card ι` for
`s ≥ 0` (L6), commuting with the operations (L7). -/
structure IsLatticeSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (L : (ι : Type) → Set (Submodule R (ι → W)))
    (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) : Prop
    extends IsStrictCompleteSystem D rel where
  lattices_subset : ∀ (ι : Type) [Finite ι], L ι ⊆ D ι
  coordPower_mem : ∀ (ι : Type) [Finite ι], coordPower o ι ∈ L ι
  inf_mem_lattices : ∀ {ι : Type} [Finite ι] {A B}, A ∈ L ι → B ∈ L ι → A ⊓ B ∈ L ι
  sup_mem_lattices : ∀ {ι : Type} [Finite ι] {A B}, A ∈ L ι → B ∈ L ι → A ⊔ B ∈ L ι
  rel_coordPower_lt_top : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι → rel ι A (coordPower o ι) < ∞
  rel_coordPower_lt_top' : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι → rel ι (coordPower o ι) A < ∞
  inf_comap_mem_lattices : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A B}, A ∈ L ι →
    B ∈ L κ → A ⊓ B.comap (matrixAct t) ∈ L ι
  map_sup_mem_lattices : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A B}, A ∈ L ι →
    B ∈ L κ → A.map (matrixAct t) ⊔ B ∈ L κ
  coordSum_mem : ∀ {ι κ : Type} [Finite ι] [Finite κ] {A B}, A ∈ L ι → B ∈ L κ →
    coordSum A B ∈ L (ι ⊕ κ)
  map_mem_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ {A}, A ∈ L ι →
      A.map (matrixAct t) ∈ L κ
  comap_mem_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ {A}, A ∈ L ι →
      A.comap (matrixAct s) ∈ L κ
  mem_of_tendsto : ∀ {ι : Type} [Finite ι] {B} (A : ℕ → Submodule R (ι → W)), B ∈ D ι →
    (∀ n, A n ∈ L ι) → Tendsto (fun n => rel ι (A n) B + rel ι B (A n)) atTop (𝓝 0) → B ∈ L ι
  shift_mem : ∀ {ι : Type} [Finite ι] (s : ℝ) {A}, A ∈ L ι → shift ι s A ∈ L ι
  shift_zero : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι → shift ι 0 A = A
  shift_add_apply : ∀ {ι : Type} [Finite ι] (s t : ℝ) {A}, A ∈ L ι →
    shift ι (s + t) A = shift ι s (shift ι t A)
  shift_le_shift_iff : ∀ {ι : Type} [Finite ι] (s : ℝ) {A B}, A ∈ L ι → B ∈ L ι →
    (shift ι s A ≤ shift ι s B ↔ A ≤ B)
  rel_shift : ∀ {ι : Type} [Finite ι] (s : ℝ) {A B}, A ∈ L ι → B ∈ L ι →
    rel ι (shift ι s A) (shift ι s B) = rel ι A B
  coordPower_le_shift : ∀ (ι : Type) [Finite ι] {s : ℝ}, 0 ≤ s →
    coordPower o ι ≤ shift ι s (coordPower o ι)
  rel_shift_coordPower : ∀ (ι : Type) [Finite ι] {s : ℝ}, 0 ≤ s →
    rel ι (shift ι s (coordPower o ι)) (coordPower o ι) = ENNReal.ofReal (s * Nat.card ι)
  shift_map_sup_eq : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) (u : ℝ) {A B},
    A ∈ L ι → B ∈ L κ →
      shift κ u (A.map (matrixAct t) ⊔ B) = (shift ι u A).map (matrixAct t) ⊔ shift κ u B
  shift_inf_comap_eq : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) (u : ℝ) {A B},
    A ∈ L ι → B ∈ L κ →
      shift ι u (A ⊓ B.comap (matrixAct t)) = shift ι u A ⊓ (shift κ u B).comap (matrixAct t)
  shift_map_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ (u : ℝ) {A}, A ∈ L ι →
      shift κ u (A.map (matrixAct t)) = (shift ι u A).map (matrixAct t)
  shift_comap_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ (u : ℝ) {A}, A ∈ L ι →
      shift κ u (A.comap (matrixAct s)) = (shift ι u A).comap (matrixAct s)
  shift_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] (u : ℝ) {A B}, A ∈ L ι → B ∈ L κ →
    shift (ι ⊕ κ) u (coordSum A B) = coordSum (shift ι u A) (shift κ u B)

/-- LatticeSystemsWithRealScalingAndPlaces 3.1: the log index `ind(A) = rel(A, o^ι) − rel(o^ι, A)`.
-/
def latticeLogIndex {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (ι : Type) (A : Submodule R (ι → W)) : ℝ :=
  (rel ι A (coordPower o ι)).toReal - (rel ι (coordPower o ι) A).toReal

/-- LatticeSystemsWithRealScalingAndPlaces 4.1: a closed system over `R` is a lattice system with
sublattices `C ι` of closed subspaces containing the lattices and `0`, closed under images, under
`S ∩ t⁻¹B` for closed `B` and under direct sums (C1), and a scaling flow `scale` preserving closed
subspaces, equal to `shift (−t)` on lattices and shrinking closed subspaces for `t ≥ 0` (C2), with
the identities of (C3), lattice truncations (C4), relative sizes computed by truncations (C5),
gluing of compatible truncations (C6) and the convergence of lattices to `o^ι` under the flow (C7).
-/
structure IsClosedSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (L : (ι : Type) → Set (Submodule R (ι → W)))
    (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) : Prop
    extends IsLatticeSystem D rel o L shift where
  closed_subset : ∀ (ι : Type) [Finite ι], C ι ⊆ D ι
  lattices_subset_closed : ∀ (ι : Type) [Finite ι], L ι ⊆ C ι
  bot_mem_closed : ∀ (ι : Type) [Finite ι], ⊥ ∈ C ι
  closed_inf_mem : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι → S ⊓ S' ∈ C ι
  closed_sup_mem : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι → S ⊔ S' ∈ C ι
  closed_map_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S}, S ∈ C ι →
    S.map (matrixAct t) ∈ C κ
  closed_inf_comap_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S B},
    S ∈ C ι → B ∈ C κ → S ⊓ B.comap (matrixAct t) ∈ C ι
  closed_coordSum_mem : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S B}, S ∈ C ι → B ∈ C κ →
    coordSum S B ∈ C (ι ⊕ κ)
  scale_mem : ∀ {ι : Type} [Finite ι] (t : ℝ) {S}, S ∈ C ι → scale ι t S ∈ C ι
  scale_eq_shift : ∀ {ι : Type} [Finite ι] (t : ℝ) {A}, A ∈ L ι → scale ι t A = shift ι (-t) A
  scale_le_self : ∀ {ι : Type} [Finite ι] {t : ℝ} {S}, 0 ≤ t → S ∈ C ι → scale ι t S ≤ S
  scale_sup_scale_coordPower : ∀ {ι : Type} [Finite ι] (t φ : ℝ) {S}, S ∈ C ι →
    scale ι t S ⊔ scale ι φ (coordPower o ι) = scale ι t (S ⊔ scale ι (φ - t) (coordPower o ι))
  trunc_mem : ∀ {ι : Type} [Finite ι] (φ : ℝ) {S}, S ∈ C ι →
    S ⊔ scale ι φ (coordPower o ι) ∈ L ι
  rel_eq_iSup : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι →
    rel ι S S' = ⨆ n : ℕ, rel ι (S ⊔ S' ⊔ scale ι n (coordPower o ι))
      (S' ⊔ scale ι n (coordPower o ι))
  exists_trunc_eq : ∀ {ι : Type} [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ L ι) →
    (∀ n : ℕ, A n = A (n + 1) ⊔ scale ι n (coordPower o ι)) →
      ∃ S ∈ C ι, ∀ n : ℕ, S ⊔ scale ι n (coordPower o ι) = A n
  tendsto_rel_scale : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι →
    Tendsto (fun φ : ℝ => rel ι A (scale ι (-φ) (coordPower o ι)) +
      rel ι (scale ι φ (coordPower o ι)) A) atTop (𝓝 0)

/-- LatticeSystemsWithRealScalingAndPlaces 4.2: the `v`-scalar condition: `v` is additive on nonzero
integers, and `q · S = scale_(v(q))(S)` for every closed `S` and every integer `q ≠ 0`, acting
through `ℤ → R`. -/
def IsScalarCondition {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) (v : ℤ → ℝ) : Prop :=
  (∀ q q' : ℤ, q ≠ 0 → q' ≠ 0 → v (q * q') = v q + v q') ∧
    ∀ (ι : Type) [Finite ι] (q : ℤ), q ≠ 0 → ∀ S ∈ C ι,
      S.map ((q : R) • (LinearMap.id : (ι → W) →ₗ[R] (ι → W))) = scale ι (v q) S

/-- RealisationOfMatrixRankFunctionals 1.3: the column span `v[U] = Σ_i v_i · U_i ⊆ W^κ` of a family
`U` of submodules of `W` under a `κ × ι` matrix `v`, where `v_i · U_i = {(v_(k i) • w)_k : w ∈ U_i}`
is the column image of `U_i` under the `i`-th column of `v`. -/
def colSpan {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    (U : ι → Submodule R W) (v : Matrix κ ι R) : Submodule R (κ → W) :=
  ⨆ i, (U i).map (LinearMap.pi fun k => v k i • LinearMap.id)

/-- EntropyProfilesAndGaussianModels, Conventions: an integer `ρ × κ` matrix has the unit-column
condition if every unit vector `e_j`, `j ∈ ρ`, is one of its columns. -/
def HasUnitColumns {ρ κ : Type*} [DecidableEq ρ] (v : Matrix ρ κ ℤ) : Prop :=
  ∀ j, ∃ i, (fun k => v k i) = Pi.single j 1

/-- EntropyProfilesAndGaussianModels 1.1: a coordinate alphabet: a type of coordinates with an
alphabet `Fin (card n)` of at least two letters at each coordinate `n`. -/
structure Alphabet where
  /-- The coordinates. -/
  Coord : Type u
  /-- The number of letters at each coordinate. -/
  card : Coord → ℕ
  two_le_card : ∀ n, 2 ≤ card n

namespace Alphabet

/-- EntropyProfilesAndGaussianModels 1.1: the sample space `Ω = ∏_n Fin (card n)`. -/
abbrev Space (A : Alphabet.{u}) : Type u :=
  (n : A.Coord) → Fin (A.card n)

/-- EntropyProfilesAndGaussianModels 4.2: the path `zero`, equal to `⊥` for `t ≤ 0` and to `⊤`
for `t > 0`. -/
def zeroPath (A : Alphabet.{u}) : ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then ⊥ else ⊤

/-- EntropyProfilesAndGaussianModels 2.1: a renaming on `I`: a permutation of `Ω` that fixes the
coordinates off `I` and maps points that agree on `I` to points that agree on `I`. -/
def IsRenamingOn (A : Alphabet.{u}) (I : Finset A.Coord) (g : Equiv.Perm A.Space) : Prop :=
  (∀ ω n, n ∉ I → g ω n = ω n) ∧ ∀ ω ω', (∀ n ∈ I, ω n = ω' n) → ∀ n ∈ I, g ω n = g ω' n

/-- EntropyProfilesAndGaussianModels 2.1 and 4.2: the transport `g·x` of a path by a permutation
`g` of `Ω`, levelwise `g·Y = Y.comap g⁻¹`. -/
def pathTransport (A : Alphabet.{u}) (g : Equiv.Perm A.Space) (x : ℝ → Setoid A.Space) :
    ℝ → Setoid A.Space :=
  fun t => (x t).comap g.symm

/-- EntropyProfilesAndGaussianModels 2.1: membership in the renaming group `𝒢`, the permutations
of `Ω` that are renamings on some finite set of coordinates. -/
def IsFiniteRenaming (A : Alphabet.{u}) (g : Equiv.Perm A.Space) : Prop :=
  ∃ I, A.IsRenamingOn I g

/-- EntropyProfilesAndGaussianModels 8.1: a column functional, a real function of column systems
`s = (v, x, β)` of every finite shape, here of shape `Fin m × Fin n`: an integer matrix `v`,
labels `x_i` and shifts `β_i`. -/
abbrev ColumnMap (A : Alphabet.{u}) : Type u :=
  ∀ m n : ℕ, Matrix (Fin m) (Fin n) ℤ → (Fin n → ℝ → Setoid A.Space) → (Fin n → ℝ) → ℝ

/-- EntropyProfilesAndGaussianModels 8.1: a column system is `Q`-admissible if its matrix has the
unit-column condition and all its labels satisfy `Q`. -/
def IsAdmissibleSystem (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop) {m n : ℕ}
    (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space) : Prop :=
  HasUnitColumns v ∧ ∀ i, Q (x i)

end Alphabet

/-- EntropyProfilesAndGaussianModels 8.1: the matrix `v` with its column `i` multiplied by `q`. -/
def columnScaled {m n : ℕ} (v : Matrix (Fin m) (Fin n) ℤ) (i : Fin n) (q : ℤ) :
    Matrix (Fin m) (Fin n) ℤ :=
  fun k j => if j = i then q * v k j else v k j

/-! ## Conventions: one-coordinate subspaces, lattice words and dense generation -/

/-- Conventions: the scaling flow on one-coordinate subspaces. `oneCoordScale scale t V` is the
submodule of `W` whose power in one coordinate is `scale_t(V^1)`. -/
def oneCoordScale {R : Type u} [CommRing R] {W : Type v} [AddCommGroup W] [Module R W]
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) (t : ℝ)
    (V : Submodule R W) : Submodule R W :=
  (scale Unit t (coordPower V Unit)).comap (LinearMap.pi fun _ : Unit => LinearMap.id)

/-- RealisationOfMatrixRankFunctionals 2.1: lattice words over a type `Λ` of generators, with
matrices over `R`. A word comes with a finite type of coordinates: each generator is a word in one
coordinate; `e ⊕ e'` is a word in `ι ⊕ κ` coordinates for words `e` in `ι` and `e'` in `κ`
coordinates; `t·e` is a word in `κ` coordinates for a word `e` in `ι` coordinates and a
right-invertible `κ × ι` matrix `t`; and `e ∩ t⁻¹e'` is a word in `ι` coordinates for words `e`
in `ι` and `e'` in `κ` coordinates and any `κ × ι` matrix `t`. -/
inductive LatticeWord (R : Type u) [CommRing R] (Λ : Type v) : Type → Type (max u v 1) where
  | atom (g : Λ) : LatticeWord R Λ Unit
  | sumWord {ι κ : Type} : LatticeWord R Λ ι → LatticeWord R Λ κ → LatticeWord R Λ (ι ⊕ κ)
  | mapWord {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ] (t : Matrix κ ι R)
      (ht : ∃ s : Matrix ι κ R, t * s = 1) : LatticeWord R Λ ι → LatticeWord R Λ κ
  | meetComapWord {ι κ : Type} [Fintype ι] (t : Matrix κ ι R) :
      LatticeWord R Λ ι → LatticeWord R Λ κ → LatticeWord R Λ ι

/-- RealisationOfMatrixRankFunctionals 2.1: the value `e(U) ⊆ W^ι` of a lattice word `e` at a
family `U` of one-coordinate subspaces, by induction on the word: `U_g^1` for a generator, the
direct sum, the image under the matrix, and `e(U) ∩ t⁻¹e'(U)`. -/
def LatticeWord.wordValue {R : Type u} [CommRing R] {Λ : Type v} {W : Type w} [AddCommGroup W]
    [Module R W] (U : Λ → Submodule R W) : {ι : Type} → LatticeWord R Λ ι → Submodule R (ι → W)
  | _, .atom g => coordPower (U g) Unit
  | _, .sumWord e e' => coordSum (LatticeWord.wordValue U e) (LatticeWord.wordValue U e')
  | _, @LatticeWord.mapWord _ _ _ _ _ _ _ _ t _ e =>
      (LatticeWord.wordValue U e).map (matrixAct t)
  | _, @LatticeWord.meetComapWord _ _ _ _ _ _ t e e' =>
      LatticeWord.wordValue U e ⊓ (LatticeWord.wordValue U e').comap (matrixAct t)

/-- RealisationOfMatrixRankFunctionals 3.4: a family `U` of one-coordinate subspaces generates a
family `𝓛` of distinguished subspaces densely if every `U_g^1` lies in `𝓛(1)` and, for every
finite `ι`, every `S ∈ 𝓛(ι)` and every `ε > 0`, some lattice word `e` in `ι` coordinates has
`rel(S, e(U)) + rel(e(U), S) < ε`. -/
def IsDenselyGenerating {R : Type u} [CommRing R] {W : Type v} [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (𝓛 : (ι : Type) → Set (Submodule R (ι → W))) {Λ : Type w} (U : Λ → Submodule R W) : Prop :=
  (∀ g, coordPower (U g) Unit ∈ 𝓛 Unit) ∧
    ∀ (ι : Type) [Finite ι], ∀ S ∈ 𝓛 ι, ∀ ε : ℝ≥0∞, 0 < ε →
      ∃ e : LatticeWord R Λ ι,
        rel ι S (LatticeWord.wordValue U e) + rel ι (LatticeWord.wordValue U e) S < ε

/-! ## Layer 2: Log indices of lattice words -/

/-- README 2.1(b): in a lattice system over `R`, let `k` be a `μ × ν` matrix and `p` a `ι × ν`
matrix over `R` with `[k; p]` right-invertible, and `U = (U_j)_(j ∈ ν)` one-coordinate lattices,
with `X = 1[U] = ∏_j U_j`. Then `[k; p][U]`, `k[U]` and `p(X ∩ ker k)` are lattices, and
`ind(p(X ∩ ker k)) = ind([k; p][U]) − ind(k[U])`. For normal-form data `(g; k; p)` of a lattice word
`e` (RealisationOfMatrixRankFunctionals 2.3), `p(1[U∘g] ∩ ker k)` is the value `e(U)`, so this is
`ind(e(U)) = ind([k; p][U∘g]) − ind(k[U∘g])`. -/
theorem IsLatticeSystem.latticeLogIndex_map_inf_ker {R : Type u} [CommRing R] {W : Type v}
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsLatticeSystem D rel o L shift) {μ ν ι : Type} [Fintype μ] [Fintype ν] [Fintype ι]
    [DecidableEq μ] [DecidableEq ν] [DecidableEq ι] (k : Matrix μ ν R) (p : Matrix ι ν R)
    (hkp : ∃ s : Matrix ν (μ ⊕ ι) R, Matrix.fromRows k p * s = 1) (U : ν → Submodule R W)
    (hU : ∀ j, coordPower (U j) Unit ∈ L Unit) :
    colSpan U (Matrix.fromRows k p) ∈ L (μ ⊕ ι) ∧ colSpan U k ∈ L μ ∧
      (colSpan U (1 : Matrix ν ν R) ⊓ LinearMap.ker (matrixAct (W := W) k)).map
          (matrixAct p) ∈ L ι ∧
      latticeLogIndex rel o ι ((colSpan U (1 : Matrix ν ν R) ⊓
          LinearMap.ker (matrixAct (W := W) k)).map (matrixAct p)) =
        latticeLogIndex rel o (μ ⊕ ι) (colSpan U (Matrix.fromRows k p)) -
          latticeLogIndex rel o μ (colSpan U k) := by
  sorry

/-! ## Layer 3: Morphisms of closed systems -/

/-- README 3.1: a morphism `Φ : C → C'` of closed systems over `R`: maps `Φ ι` that send closed
subspaces to closed subspaces, preserve `rel` and send `o^ι` to `o'^ι`, and commute with `+`, with
images `S ↦ tS` under matrices over `R`, with `(S, B) ↦ S ∩ t⁻¹B`, with direct sums and with every
`scale_t`, all on closed subspaces. -/
structure IsClosedSystemHom {R : Type u} [CommRing R] {W : Type v} {W' : Type w}
    [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W']
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (C' : (ι : Type) → Set (Submodule R (ι → W')))
    (rel' : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W') → ℝ≥0∞)
    (o' : Submodule R W')
    (scale' : (ι : Type) → ℝ → Submodule R (ι → W') → Submodule R (ι → W'))
    (Φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')) : Prop where
  mapsTo : ∀ (ι : Type) [Finite ι], Set.MapsTo (Φ ι) (C ι) (C' ι)
  rel_apply : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι →
    rel' ι (Φ ι S) (Φ ι S') = rel ι S S'
  apply_coordPower : ∀ (ι : Type) [Finite ι], Φ ι (coordPower o ι) = coordPower o' ι
  apply_sup : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι →
    Φ ι (S ⊔ S') = Φ ι S ⊔ Φ ι S'
  apply_map : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S}, S ∈ C ι →
    Φ κ (S.map (matrixAct t)) = (Φ ι S).map (matrixAct t)
  apply_inf_comap : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S B}, S ∈ C ι →
    B ∈ C κ → Φ ι (S ⊓ B.comap (matrixAct t)) = Φ ι S ⊓ (Φ κ B).comap (matrixAct t)
  apply_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S B}, S ∈ C ι → B ∈ C κ →
    Φ (ι ⊕ κ) (coordSum S B) = coordSum (Φ ι S) (Φ κ B)
  apply_scale : ∀ {ι : Type} [Finite ι] (t : ℝ) {S}, S ∈ C ι →
    Φ ι (scale ι t S) = scale' ι t (Φ ι S)

/-- README 3.1: an isomorphism of closed systems: a morphism that is a bijection from the closed
subspaces of `C` onto those of `C'` in every finite set of coordinates. -/
def IsClosedSystemIso {R : Type u} [CommRing R] {W : Type v} {W' : Type w}
    [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W']
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (C' : (ι : Type) → Set (Submodule R (ι → W')))
    (rel' : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W') → ℝ≥0∞)
    (o' : Submodule R W')
    (scale' : (ι : Type) → ℝ → Submodule R (ι → W') → Submodule R (ι → W'))
    (Φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')) : Prop :=
  IsClosedSystemHom C rel o scale C' rel' o' scale' Φ ∧
    ∀ (ι : Type) [Finite ι], Set.BijOn (Φ ι) (C ι) (C' ι)

/-! ## Layer 4: Comparison through densely generating families -/

/-- README 4.1: let `C` and `C'` be closed systems over `R`, and `V`, `V'` families of
one-coordinate subspaces indexed by one type `A` that generate the lattices of `C` and of `C'`
densely. Suppose (c1) `ind'(v[V'∘α]) = ind(v[V∘α])` for every right-invertible `ρ × κ` matrix `v`
over `R` and every `α : κ → A`; (c2) some index carries `o` and `o'`; (c3) for every index `a` and
real `t` some index carries `scale_t(V(a))` and `scale'_t(V'(a))`. Then there is an isomorphism
`Φ : C → C'` with `Φ(V(a)) = V'(a)` for every `a`, and every morphism with this property equals
`Φ` on closed subspaces. -/
theorem IsClosedSystem.exists_iso_of_isDenselyGenerating {R : Type u} [CommRing R] {W : Type v}
    {W' : Type w} [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W']
    {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {D' : (ι : Type) → Set (Submodule R (ι → W'))}
    {rel' : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W') → ℝ≥0∞}
    {o' : Submodule R W'} {L' : (ι : Type) → Set (Submodule R (ι → W'))}
    {shift' : (ι : Type) → ℝ → Submodule R (ι → W') → Submodule R (ι → W')}
    {C' : (ι : Type) → Set (Submodule R (ι → W'))}
    {scale' : (ι : Type) → ℝ → Submodule R (ι → W') → Submodule R (ι → W')}
    (h : IsClosedSystem D rel o L shift C scale)
    (h' : IsClosedSystem D' rel' o' L' shift' C' scale')
    {A : Type*} {V : A → Submodule R W} {V' : A → Submodule R W'}
    (hV : IsDenselyGenerating rel L V) (hV' : IsDenselyGenerating rel' L' V')
    (hind : ∀ {ρ κ : Type} [Fintype ρ] [Fintype κ] [DecidableEq ρ] (v : Matrix ρ κ R),
      (∃ s : Matrix κ ρ R, v * s = 1) → ∀ α : κ → A,
        latticeLogIndex rel' o' ρ (colSpan (V' ∘ α) v) =
          latticeLogIndex rel o ρ (colSpan (V ∘ α) v))
    (hunit : ∃ a₀, V a₀ = o ∧ V' a₀ = o')
    (hscale : ∀ (a : A) (t : ℝ),
      ∃ a', V a' = oneCoordScale scale t (V a) ∧ V' a' = oneCoordScale scale' t (V' a)) :
    ∃ Φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W'),
      IsClosedSystemIso C rel o scale C' rel' o' scale' Φ ∧
        (∀ a, Φ Unit (coordPower (V a) Unit) = coordPower (V' a) Unit) ∧
        ∀ Ψ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W'),
          IsClosedSystemHom C rel o scale C' rel' o' scale' Ψ →
          (∀ a, Ψ Unit (coordPower (V a) Unit) = coordPower (V' a) Unit) →
          ∀ (ι : Type) [Finite ι], ∀ S ∈ C ι, Ψ ι S = Φ ι S := by
  sorry

/-! ## Layer 5: Closed realisations of shift-preorder data -/

/-- README 5.1: a closed realisation of a shift-preorder datum `(base, sh, r)` on a preorder `T`
over `R`, in the form of RealisationOfMatrixRankFunctionals 9.1 and with none of its axioms: a
closed system over `R` and a map `U` from `T` to its closed one-coordinate subspaces such that
(1) `U` is monotone; (2) `U(base) = o`; (3) `U(sh_ϑ x) = scale_(−ϑ)(U x)`; (4) the truncations
`trunc_φ(U x) = U(x) + scale_φ(o)`, over `(x, φ) ∈ T × ℝ`, generate the lattices densely; and (5)
for every real `φ`, `ρ × κ` matrix `v` over `R` and `l : κ → T`, `trunc_φ(v[U∘l])` is a lattice of
log index `r_φ(v, l) − card(ρ)·φ`. -/
structure IsShiftPreorderRealisation {R : Type u} [CommRing R] {T : Type w} [Preorder T]
    (base : T) (sh : ℝ → T → T) (r : ℝ → ∀ {κ ρ : Type}, Matrix ρ κ R → (κ → T) → ℝ)
    {W : Type v} [AddCommGroup W] [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (L : (ι : Type) → Set (Submodule R (ι → W)))
    (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (U : T → Submodule R W) : Prop where
  isClosedSystem : IsClosedSystem D rel o L shift C scale
  closed_mem : ∀ x, coordPower (U x) Unit ∈ C Unit
  monotone : Monotone U
  apply_base : U base = o
  apply_sh : ∀ (ϑ : ℝ) (x : T), U (sh ϑ x) = oneCoordScale scale (-ϑ) (U x)
  isDenselyGenerating : IsDenselyGenerating rel L fun p : T × ℝ => U p.1 ⊔ oneCoordScale scale p.2 o
  trunc_colSpan_mem : ∀ (φ : ℝ) {κ ρ : Type} [Fintype κ] [Fintype ρ] (v : Matrix ρ κ R)
    (l : κ → T), colSpan (U ∘ l) v ⊔ scale ρ φ (coordPower o ρ) ∈ L ρ
  latticeLogIndex_trunc_colSpan : ∀ (φ : ℝ) {κ ρ : Type} [Fintype κ] [Fintype ρ]
    (v : Matrix ρ κ R) (l : κ → T),
    latticeLogIndex rel o ρ (colSpan (U ∘ l) v ⊔ scale ρ φ (coordPower o ρ)) =
      r φ v l - Fintype.card ρ * φ

/-- README 5.2: two closed realisations `(C, U)` and `(C', U')` of the same shift-preorder datum
over `R` are isomorphic by an isomorphism `Φ` with `Φ(U x) = U'(x)` for every tag `x`, and every
morphism with this property equals `Φ` on closed subspaces. -/
theorem IsShiftPreorderRealisation.exists_iso {R : Type u} [CommRing R] {T : Type*} [Preorder T]
    {base : T} {sh : ℝ → T → T} {r : ℝ → ∀ {κ ρ : Type}, Matrix ρ κ R → (κ → T) → ℝ}
    {W : Type v} {W' : Type w} [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W']
    {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {D' : (ι : Type) → Set (Submodule R (ι → W'))}
    {rel' : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W') → ℝ≥0∞}
    {o' : Submodule R W'} {L' : (ι : Type) → Set (Submodule R (ι → W'))}
    {shift' : (ι : Type) → ℝ → Submodule R (ι → W') → Submodule R (ι → W')}
    {C' : (ι : Type) → Set (Submodule R (ι → W'))}
    {scale' : (ι : Type) → ℝ → Submodule R (ι → W') → Submodule R (ι → W')}
    {U : T → Submodule R W} {U' : T → Submodule R W'}
    (hU : IsShiftPreorderRealisation base sh r D rel o L shift C scale U)
    (hU' : IsShiftPreorderRealisation base sh r D' rel' o' L' shift' C' scale' U') :
    ∃ Φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W'),
      IsClosedSystemIso C rel o scale C' rel' o' scale' Φ ∧
        (∀ x, Φ Unit (coordPower (U x) Unit) = coordPower (U' x) Unit) ∧
        ∀ Ψ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W'),
          IsClosedSystemHom C rel o scale C' rel' o' scale' Ψ →
          (∀ x, Ψ Unit (coordPower (U x) Unit) = coordPower (U' x) Unit) →
          ∀ (ι : Type) [Finite ι], ∀ S ∈ C ι, Ψ ι S = Φ ι S := by
  sorry

/-! ## Layer 6: Closed realisations of a column functional -/

/-- EntropyProfilesAndGaussianModelsPartII 6.4: a closed realisation of a column functional `f`
for a predicate `Q` on paths: a closed system over `ℤ` and a map `U` from paths to one-coordinate
subspaces with `U(zero) = o`, such that `U(x)` is closed whenever `Q(x)`; the subspaces
`scale_β(U(x))`, over the `x` with `Q(x)` and `β ∈ ℝ`, generate the lattices densely (so each of
them is a lattice); and for every `Q`-admissible column system `s = (v, x, β)` the column span
`U[s] = Σ_i v_i · scale_(−β_i)(U(x_i))` is a lattice of log index `f(s)`. -/
structure Alphabet.IsColumnRealisation (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (f : A.ColumnMap) {W : Type v} [AddCommGroup W]
    (D : (ι : Type) → Set (Submodule ℤ (ι → W)))
    (rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞)
    (o : Submodule ℤ W) (L : (ι : Type) → Set (Submodule ℤ (ι → W)))
    (shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W))
    (C : (ι : Type) → Set (Submodule ℤ (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W))
    (U : (ℝ → Setoid A.Space) → Submodule ℤ W) : Prop where
  isClosedSystem : IsClosedSystem D rel o L shift C scale
  apply_zeroPath : U A.zeroPath = o
  closed_mem : ∀ x, Q x → coordPower (U x) Unit ∈ C Unit
  isDenselyGenerating :
    IsDenselyGenerating rel L fun p : {x // Q x} × ℝ => oneCoordScale scale p.2 (U p.1)
  colSpan_mem_lattices : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ), A.IsAdmissibleSystem Q v x →
      colSpan (fun i => oneCoordScale scale (-β i) (U (x i))) v ∈ L (Fin m)
  latticeLogIndex_colSpan : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ), A.IsAdmissibleSystem Q v x →
      latticeLogIndex rel o (Fin m) (colSpan (fun i => oneCoordScale scale (-β i) (U (x i))) v) =
        f m n v x β

/-- README 6.3: for a predicate `Q` with `Q(zero)`, two closed realisations `(C, U)` and
`(C', U')` of the same column functional `f` for `Q` are isomorphic by an isomorphism `Φ` with
`Φ(U x) = U'(x)` whenever `Q(x)`, and every morphism with this property equals `Φ` on closed
subspaces. -/
theorem Alphabet.IsColumnRealisation.exists_iso {A : Alphabet.{u}} {Q : (ℝ → Setoid A.Space) → Prop}
    {f : A.ColumnMap} (hQ : Q A.zeroPath) {W : Type v} {W' : Type w} [AddCommGroup W]
    [AddCommGroup W'] {D : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞}
    {o : Submodule ℤ W} {L : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {C : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {D' : (ι : Type) → Set (Submodule ℤ (ι → W'))}
    {rel' : (ι : Type) → Submodule ℤ (ι → W') → Submodule ℤ (ι → W') → ℝ≥0∞}
    {o' : Submodule ℤ W'} {L' : (ι : Type) → Set (Submodule ℤ (ι → W'))}
    {shift' : (ι : Type) → ℝ → Submodule ℤ (ι → W') → Submodule ℤ (ι → W')}
    {C' : (ι : Type) → Set (Submodule ℤ (ι → W'))}
    {scale' : (ι : Type) → ℝ → Submodule ℤ (ι → W') → Submodule ℤ (ι → W')}
    {U : (ℝ → Setoid A.Space) → Submodule ℤ W} {U' : (ℝ → Setoid A.Space) → Submodule ℤ W'}
    (hU : A.IsColumnRealisation Q f D rel o L shift C scale U)
    (hU' : A.IsColumnRealisation Q f D' rel' o' L' shift' C' scale' U') :
    ∃ Φ : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W'),
      IsClosedSystemIso C rel o scale C' rel' o' scale' Φ ∧
        (∀ x, Q x → Φ Unit (coordPower (U x) Unit) = coordPower (U' x) Unit) ∧
        ∀ Ψ : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W'),
          IsClosedSystemHom C rel o scale C' rel' o' scale' Ψ →
          (∀ x, Q x → Ψ Unit (coordPower (U x) Unit) = coordPower (U' x) Unit) →
          ∀ (ι : Type) [Finite ι], ∀ S ∈ C ι, Ψ ι S = Φ ι S := by
  sorry

/-- README 6.4: let `Q(zero)` hold, let `Q` be stable under the renaming group `𝒢`, and let `f`
satisfy move: `f(g·s) = f(s)` for `g ∈ 𝒢` and `Q`-admissible `s`. For every closed realisation
`(C, U)` of `f` for `Q` there is a homomorphism `g ↦ Φ_g` from `𝒢` to the automorphisms of `C`
with `Φ_g(U x) = U(g·x)` whenever `Q(x)`, and every family of endomorphisms `Ψ_g`, `g ∈ 𝒢`, with
this property equals it on closed subspaces. Composed with LatticeSystemsWithRealScalingAndPlaces
8.2, it gives an action of `𝒢` on `X` by isometries fixing `o`. -/
theorem Alphabet.IsColumnRealisation.exists_renaming_action {A : Alphabet.{u}}
    {Q : (ℝ → Setoid A.Space) → Prop} {f : A.ColumnMap} (hQ : Q A.zeroPath)
    (hQg : ∀ (g : Equiv.Perm A.Space) x, A.IsFiniteRenaming g → Q x → Q (A.pathTransport g x))
    (hmove : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space)
      (β : Fin n → ℝ) (g : Equiv.Perm A.Space), A.IsFiniteRenaming g →
      A.IsAdmissibleSystem Q v x → f m n v (fun i => A.pathTransport g (x i)) β = f m n v x β)
    {W : Type v} [AddCommGroup W] {D : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞}
    {o : Submodule ℤ W} {L : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {C : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {U : (ℝ → Setoid A.Space) → Submodule ℤ W}
    (hU : A.IsColumnRealisation Q f D rel o L shift C scale U) :
    ∃ Φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W),
      (∀ g, A.IsFiniteRenaming g → IsClosedSystemIso C rel o scale C rel o scale (Φ g) ∧
        ∀ x, Q x → Φ g Unit (coordPower (U x) Unit) =
          coordPower (U (A.pathTransport g x)) Unit) ∧
      (∀ (ι : Type) [Finite ι], ∀ S ∈ C ι, Φ 1 ι S = S) ∧
      (∀ g h, A.IsFiniteRenaming g → A.IsFiniteRenaming h → ∀ (ι : Type) [Finite ι],
        ∀ S ∈ C ι, Φ (g * h) ι S = Φ g ι (Φ h ι S)) ∧
      ∀ Ψ : Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W),
        (∀ g, A.IsFiniteRenaming g → IsClosedSystemHom C rel o scale C rel o scale (Ψ g) ∧
          ∀ x, Q x → Ψ g Unit (coordPower (U x) Unit) =
            coordPower (U (A.pathTransport g x)) Unit) →
        ∀ g, A.IsFiniteRenaming g → ∀ (ι : Type) [Finite ι], ∀ S ∈ C ι, Ψ g ι S = Φ g ι S := by
  sorry

/-! ## Layer 7: Scalar conditions at a prime -/

/-- README 7.1: let `C` be a closed system over `R`, `ℓ` a prime and `t > 0`. If `ℓ·S = scale_t(S)`
for every closed `S` in every finite set of coordinates, then `C` satisfies the
`(t·v_ℓ)`-scalar condition: `q·S = scale_(t·v_ℓ(q))(S)` for every closed `S` and every integer
`q ≠ 0`, with `v_ℓ` the `ℓ`-adic valuation. -/
theorem IsClosedSystem.isScalarCondition_of_prime {R : Type u} [CommRing R] {W : Type v}
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsClosedSystem D rel o L shift C scale) {ℓ : ℕ} (hℓ : ℓ.Prime) {t : ℝ} (ht : 0 < t)
    (hℓt : ∀ (ι : Type) [Finite ι], ∀ S ∈ C ι,
      S.map (((ℓ : ℤ) : R) • (LinearMap.id : (ι → W) →ₗ[R] (ι → W))) = scale ι t S) :
    IsScalarCondition C scale fun q => t * padicValInt ℓ q := by
  sorry

/-- README 7.2(b): let `Q(zero)` hold, `(C, U)` be a closed realisation of a column functional `f`
for `Q`, and `ℓ` a prime. If `f` has the prime law at `ℓ` for `Q` (it does not change when a column
of a `Q`-admissible system is multiplied by `ℓ` and its shift raised by `1`, whenever the new
system is `Q`-admissible), then `C` satisfies the scalar condition at `ℓ`:
`q·S = scale_(v_ℓ(q))(S)` for every closed `S` and every integer `q ≠ 0`. -/
theorem Alphabet.IsColumnRealisation.isScalarCondition_of_primeLaw {A : Alphabet.{u}}
    {Q : (ℝ → Setoid A.Space) → Prop} {f : A.ColumnMap} (hQ : Q A.zeroPath) {W : Type v}
    [AddCommGroup W] {D : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞}
    {o : Submodule ℤ W} {L : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {C : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {U : (ℝ → Setoid A.Space) → Submodule ℤ W}
    (hU : A.IsColumnRealisation Q f D rel o L shift C scale U) {ℓ : ℕ} (hℓ : ℓ.Prime)
    (hprime : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space)
      (β : Fin n → ℝ) (i : Fin n), A.IsAdmissibleSystem Q v x →
      A.IsAdmissibleSystem Q (columnScaled v i ℓ) x →
        f m n (columnScaled v i ℓ) x (Function.update β i (β i + 1)) = f m n v x β) :
    IsScalarCondition C scale fun q => (padicValInt ℓ q : ℝ) := by
  sorry

end TauCetiRoadmap.RealisationOfMatrixRankFunctionalsPartII
