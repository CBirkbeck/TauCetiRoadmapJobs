module

public import Mathlib.Algebra.Category.Grp.Abelian
public import Mathlib.Algebra.Category.Grp.FilteredColimits
public import Mathlib.Basic.ENNReal.Basic
public import Mathlib.CategoryTheory.Abelian.Subcategory
public import Mathlib.CategoryTheory.ObjectProperty.ColimitsOfShape
public import Mathlib.CategoryTheory.ObjectProperty.ContainsZero
public import Mathlib.CategoryTheory.ObjectProperty.FiniteProducts
public import Mathlib.CategoryTheory.ObjectProperty.Kernels
public import Mathlib.CategoryTheory.ObjectProperty.LimitsOfShape
public import Mathlib.CategoryTheory.Sites.Abelian
public import Mathlib.CategoryTheory.Sites.LocallySurjective
public import Mathlib.CategoryTheory.Sites.Subsheaf
public import Mathlib.CategoryTheory.Subfunctor.Image
public import Mathlib.CategoryTheory.Subfunctor.Sieves

/-!
# Entropy topologies and probes: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, together with the few definitions with
real bodies that make them statable. The README's API, Checks, boundary cases and worked examples
stay in the README.

Carriers (README, Conventions). A probe kit is a structure on a `SmallCategory` whose null arrows
form a `MorphismProperty` stable under composition on both sides with all arrows
(`MorphismProperty.Respects` against `⊤`), with a terminal object and chosen limiting binary fans.
The cost of a condition is defined for any function from arrows to `ℝ≥0∞`. The entropy topology is
the infimum, in Mathlib's complete lattice of Grothendieck topologies, of the topologies in which
every covering sieve covers, so it carries no proof obligation; headline (1) identifies its covering
sieves. Reduced sheaves form an `ObjectProperty` of `Sheaf (entropyTopology P) AddCommGrpCat`;
headline (3) is stated as the four closure properties from which Mathlib's instance in
`Mathlib.CategoryTheory.Abelian.Subcategory` makes the full subcategory abelian. A pointed
subsheaf of an abelian sheaf `X` is a `Subfunctor` of its presheaf of sets equal to its closure
(`Subfunctor.sheafify`) and containing the zero sections; direct image is the closure of the
presheaf image, inverse image is `Subfunctor.preimage`, the product of two pointed subsheaves is the
meet of their inverse images under the projections of the categorical product (README §4.13(c)),
the sum is the closure of the sectionwise sums and negation is inverse image under `-𝟙`. The third
pointed subsheaf, written `C` in README §§4.14 and 4.15, is named `D` here, `C` being the category. Headline
(11) is stated as the four properties of the loss of a real dimension and as the existence of the
probe it defines; headline (12) uses the cost with respect to that loss, so no probe structure is
built here.

Every headline of the README is stated here: (1) with its general form for weighted categories with
a closed ideal (README §2.6(c)); (2); (3) with its general form (README §3.10(c)), closure under small
limits and colimits, and the criteria for monomorphisms and epimorphisms; (4)–(10); (11); (12).
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.EntropyTopologiesAndProbes

open CategoryTheory CategoryTheory.Limits Opposite
open scoped ENNReal

universe u

variable {C : Type u} [SmallCategory C]

/-! ## Layer 1: Probes -/

/-- A probe kit on a small category `C` (README §1.1): nonempty hom-sets (K1), a terminal object
(K2), chosen binary products (K3), a two-sided ideal of null arrows closed under pairing and
containing the identity of the terminal object (K4), for every arrow `f` a monic N-kernel
`ι f : ker f ⟶ X` (K5), and the nullity of the identity of `ker (𝟙 X)` (K6). -/
structure ProbeKit (C : Type u) [SmallCategory C] where
  /-- (K1) Every hom-set is nonempty. -/
  nonempty_hom : ∀ X Y : C, Nonempty (X ⟶ Y)
  /-- (K2) The terminal object. -/
  one : C
  /-- (K2) `one` is terminal. -/
  isTerminal_one : IsTerminal one
  /-- (K3) The chosen product of two objects. -/
  prod : C → C → C
  /-- (K3) The first projection. -/
  fst : ∀ X Y : C, prod X Y ⟶ X
  /-- (K3) The second projection. -/
  snd : ∀ X Y : C, prod X Y ⟶ Y
  /-- (K3) The chosen binary fan is a limit. -/
  isLimit_prod : ∀ X Y : C, IsLimit (BinaryFan.mk (fst X Y) (snd X Y))
  /-- (K4) The null arrows. -/
  null : MorphismProperty C
  /-- (K4) Null arrows form a two-sided ideal. -/
  null_respects : null.Respects ⊤
  /-- (K4) The pairing of two null arrows is null. -/
  null_pair : ∀ {A X Y : C} (f : A ⟶ X) (g : A ⟶ Y), null f → null g →
    null ((isLimit_prod X Y).lift (BinaryFan.mk f g))
  /-- (K4) The identity of the terminal object is null. -/
  null_id_one : null (𝟙 one)
  /-- (K5) The source `Z(f)` of the N-kernel of `f`. -/
  ker : ∀ {X Y : C}, (X ⟶ Y) → C
  /-- (K5) The N-kernel `ι_f : Z(f) ⟶ X` of `f`. -/
  ι : ∀ {X Y : C} (f : X ⟶ Y), ker f ⟶ X
  /-- (K5) The N-kernel is a monomorphism. -/
  mono_ι : ∀ {X Y : C} (f : X ⟶ Y), Mono (ι f)
  /-- (K5) `f ∘ ι_f` is null. -/
  null_ι_comp : ∀ {X Y : C} (f : X ⟶ Y), null (ι f ≫ f)
  /-- (K5) Every `g` with `f ∘ g` null factors uniquely through `ι_f`. -/
  existsUnique_lift : ∀ {A X Y : C} (f : X ⟶ Y) (g : A ⟶ X), null (g ≫ f) →
    ∃! l : A ⟶ ker f, l ≫ ι f = g
  /-- (K6) The identity of `Z(id_X)` is null. -/
  null_id_ker_id : ∀ X : C, null (𝟙 (ker (𝟙 X)))

/-- The pairing `⟨f, g⟩ : A ⟶ X × Y` of a probe kit (README §1.1, (K3)). -/
def ProbeKit.pair (K : ProbeKit C) {A X Y : C} (f : A ⟶ X) (g : A ⟶ Y) : A ⟶ K.prod X Y :=
  (K.isLimit_prod X Y).lift (BinaryFan.mk f g)

/-- A probe (README §1.2): a probe kit with a loss on arrows, valued in `[0, ∞]`, that vanishes on
isomorphisms (L1), is subadditive (L2) and satisfies the pairing law
`loss ⟨f, g⟩ = loss f + loss (g ∘ ι_f)` (L3). -/
structure Probe (C : Type u) [SmallCategory C] extends ProbeKit C where
  /-- The loss of an arrow. -/
  loss : ∀ {X Y : C}, (X ⟶ Y) → ℝ≥0∞
  /-- (L1) Isomorphisms have loss zero. -/
  loss_isIso : ∀ {X Y : C} (e : X ⟶ Y), IsIso e → loss e = 0
  /-- (L2) Subadditivity. -/
  loss_comp_le : ∀ {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z), loss (f ≫ g) ≤ loss f + loss g
  /-- (L3) The pairing law. -/
  loss_pair : ∀ {A X Y : C} (f : A ⟶ X) (g : A ⟶ Y),
    loss ((isLimit_prod X Y).lift (BinaryFan.mk f g)) = loss f + loss (ι f ≫ g)

/-! ## Layer 2: Cost, local conditions, the entropy topology and its sheaves -/

/-- The cost of a condition `p` on the arrows into `U` with respect to a weight `w`: the infimum
of `w f` over the arrows `f` satisfying `p`, which is `∞` for the empty condition (README §2.4). -/
def cost {D : Type*} [Category D] (w : ∀ {X Y : D}, (X ⟶ Y) → ℝ≥0∞) {U : D} (p : Presieve U) :
    ℝ≥0∞ :=
  ⨅ (V : D) (f : V ⟶ U) (_ : p f), w f

/-- A condition `p` on the arrows into `U` persists at `f : V ⟶ U` when `p (f ∘ g)` holds for every
arrow `g` into `V` (README §2.5). -/
def Persists {D : Type*} [Category D] {U : D} (p : Presieve U) {V : D} (f : V ⟶ U) : Prop :=
  ∀ ⦃W : D⦄ (g : W ⟶ V), p (g ≫ f)

/-- A condition `p` on the arrows into `U` is local, for a weight `w` and an ideal `N`, when it holds
at every arrow of `N` into `U` and, for every `f : V ⟶ U`, the arrows `g` into `V` at whose composite
with `f` the condition persists have cost zero (README §2.5). -/
def IsLocal {D : Type*} [Category D] (w : ∀ {X Y : D}, (X ⟶ Y) → ℝ≥0∞) (N : MorphismProperty D)
    {U : D} (p : Presieve U) : Prop :=
  (∀ ⦃V : D⦄ (f : V ⟶ U), N f → p f) ∧
    ∀ ⦃V : D⦄ (f : V ⟶ U), cost w (fun (W : D) (g : W ⟶ V) => Persists p (g ≫ f)) = 0

/-- A sieve on `U` is covering, for a weight `w` and an ideal `N`, when it contains every arrow of
`N` into `U` and each of its pullbacks has cost zero (README §2.6(a) and (c)). -/
def IsCoveringSieve {D : Type*} [Category D] (w : ∀ {X Y : D}, (X ⟶ Y) → ℝ≥0∞)
    (N : MorphismProperty D) {U : D} (S : Sieve U) : Prop :=
  (∀ ⦃V : D⦄ (f : V ⟶ U), N f → S f) ∧ ∀ ⦃V : D⦄ (f : V ⟶ U), cost w (S.pullback f).arrows = 0

/-- The entropy topology `J_P` of a probe: the infimum of the Grothendieck topologies in which every
covering sieve covers (README §2.6(a)). -/
def entropyTopology (P : Probe C) : GrothendieckTopology C :=
  sInf {J | ∀ ⦃U : C⦄ (S : Sieve U), IsCoveringSieve P.loss P.null S → S ∈ J U}

/-- General form of headline (1) (README §2.6(c)): in a small category with a weight that vanishes
on identities and is subadditive, and a two-sided ideal `N` every arrow of which factors through an
object whose identity lies in `N`, the covering sieves form a Grothendieck topology. -/
theorem exists_grothendieckTopology_isCoveringSieve {D : Type u} [SmallCategory D]
    (w : ∀ {X Y : D}, (X ⟶ Y) → ℝ≥0∞) (hw_id : ∀ X : D, w (𝟙 X) = 0)
    (hw_comp : ∀ {X Y Z : D} (f : X ⟶ Y) (g : Y ⟶ Z), w (f ≫ g) ≤ w f + w g)
    (N : MorphismProperty D) (hN : N.Respects ⊤)
    (hN_closed : ∀ {X Y : D} (f : X ⟶ Y), N f →
      ∃ (Q : D) (a : X ⟶ Q) (b : Q ⟶ Y), N (𝟙 Q) ∧ a ≫ b = f) :
    ∃ J : GrothendieckTopology D, ∀ (U : D) (S : Sieve U), S ∈ J U ↔ IsCoveringSieve w N S :=
  sorry

/-- Headline (1) (README §2.6): the covering sieves of the entropy topology of a probe are exactly the
covering sieves; so these form a Grothendieck topology. -/
theorem mem_entropyTopology_iff (P : Probe C) {U : C} (S : Sieve U) :
    S ∈ entropyTopology P U ↔ IsCoveringSieve P.loss P.null S :=
  sorry

/-- Headline (2) (README §2.7): a presheaf of sets is a sheaf for the entropy topology exactly when it
is separated for local conditions (sep) and glues every stable, single-valued, locally solvable
family of predicates (glue). -/
theorem isSheaf_entropyTopology_iff (P : Probe C) (X : Cᵒᵖ ⥤ Type u) :
    Presieve.IsSheaf (entropyTopology P) X ↔
      (∀ (U : C) (x y : X.obj (op U)),
          IsLocal P.loss P.null (fun (V : C) (f : V ⟶ U) => X.map f.op x = X.map f.op y) →
            x = y) ∧
      (∀ (U : C) (p : ∀ ⦃V : C⦄, (V ⟶ U) → X.obj (op V) → Prop),
          (∀ ⦃V W : C⦄ (f : V ⟶ U) (g : W ⟶ V) (x : X.obj (op V)),
            p f x → p (g ≫ f) (X.map g.op x)) →
          (∀ ⦃V : C⦄ (f : V ⟶ U) (x y : X.obj (op V)), p f x → p f y → x = y) →
          IsLocal P.loss P.null (fun (V : C) (f : V ⟶ U) => ∃ x, p f x) →
          ∃ x : X.obj (op U), ∀ ⦃V : C⦄ (f : V ⟶ U) (y : X.obj (op V)), p f y → X.map f.op x = y) :=
  sorry

/-! ## Layer 3: The abelian category of reduced sheaves -/

/-- The sheaves of abelian groups on a site that vanish at every object of a set `Q`
(README §3.10(c)). -/
def VanishesOn (J : GrothendieckTopology C) (Q : Set C) :
    ObjectProperty (Sheaf J AddCommGrpCat.{u}) :=
  fun X => ∀ U ∈ Q, Subsingleton (X.obj.obj (op U))

/-- The reduced sheaves of a probe: the sheaves of abelian groups for the entropy topology that
vanish at every N-trivial object (README §2.7(b)). -/
def IsReduced (P : Probe C) : ObjectProperty (Sheaf (entropyTopology P) AddCommGrpCat.{u}) :=
  VanishesOn (entropyTopology P) {U | P.null (𝟙 U)}

/-- General form of headline (3) (README §3.10(c)): on a small site, the sheaves of abelian groups
vanishing at every object of a set `Q` of objects covered only by their maximal sieve contain zero and
are closed under kernels, cokernels and finite products, so they form an abelian full subcategory. -/
theorem vanishesOn_closure {D : Type u} [SmallCategory D] (J : GrothendieckTopology D) (Q : Set D)
    (hQ : ∀ U ∈ Q, ∀ S : Sieve U, S ∈ J U → S = ⊤) :
    (VanishesOn J Q).ContainsZero ∧ (VanishesOn J Q).IsClosedUnderKernels ∧
      (VanishesOn J Q).IsClosedUnderCokernels ∧ (VanishesOn J Q).IsClosedUnderFiniteProducts :=
  sorry

/-- Headline (3) (README §3.10): the reduced sheaves of a probe contain zero and are closed under
kernels, cokernels and finite products in `Sh(J_P; Ab)`; by Mathlib's instance for such full
subcategories of an abelian category they form an abelian category. -/
theorem isReduced_closure (P : Probe C) :
    (IsReduced P).ContainsZero ∧ (IsReduced P).IsClosedUnderKernels ∧
      (IsReduced P).IsClosedUnderCokernels ∧ (IsReduced P).IsClosedUnderFiniteProducts :=
  sorry

/-- The four properties of `isReduced_closure` give the abelian structure through Mathlib's instance
(a check that the carrier fits it, not a target). -/
example (P : Probe C) [(IsReduced P).ContainsZero] [(IsReduced P).IsClosedUnderKernels]
    [(IsReduced P).IsClosedUnderCokernels] [(IsReduced P).IsClosedUnderFiniteProducts] :
    Abelian (IsReduced P).FullSubcategory :=
  inferInstance

/-- README §3.9(a): the reduced sheaves are closed in `Sh(J_P; Ab)` under limits and colimits indexed
by small categories. -/
theorem isReduced_isClosedUnderLimitsAndColimits (P : Probe C) (K : Type u) [SmallCategory K] :
    (IsReduced P).IsClosedUnderLimitsOfShape K ∧ (IsReduced P).IsClosedUnderColimitsOfShape K :=
  sorry

/-- README §3.10(b): a morphism of reduced sheaves is a monomorphism exactly when it is injective on
sections over every object. -/
theorem isReduced_mono_iff (P : Probe C) {X Y : (IsReduced P).FullSubcategory} (φ : X ⟶ Y) :
    Mono φ ↔ ∀ U : Cᵒᵖ, Function.Injective (φ.hom.hom.app U) :=
  sorry

/-- README §3.10(b): a morphism of reduced sheaves is an epimorphism exactly when it is locally
surjective for the entropy topology. -/
theorem isReduced_epi_iff (P : Probe C) {X Y : (IsReduced P).FullSubcategory} (φ : X ⟶ Y) :
    Epi φ ↔ Presheaf.IsLocallySurjective (entropyTopology P) φ.hom.hom :=
  sorry

/-! ## Layer 4: Pointed subsheaves, directed Hausdorff excess and entropy -/

/-- The presheaf of sets underlying a sheaf of abelian groups. -/
abbrev sectionsPresheaf {J : GrothendieckTopology C} (X : Sheaf J AddCommGrpCat.{u}) :
    Cᵒᵖ ⥤ Type u :=
  X.obj ⋙ forget AddCommGrpCat.{u}

/-- The map of presheaves of sets underlying a morphism of sheaves of abelian groups. -/
abbrev mapSections {J : GrothendieckTopology C} {X Y : Sheaf J AddCommGrpCat.{u}} (φ : X ⟶ Y) :
    sectionsPresheaf X ⟶ sectionsPresheaf Y :=
  Functor.whiskerRight φ.hom (forget AddCommGrpCat.{u})

/-- A pointed subsheaf of a sheaf of abelian groups: a subfunctor of its presheaf of sets that equals
its closure and contains the zero section over every object (README §4.12). -/
def IsPointedSubsheaf (J : GrothendieckTopology C) {X : Sheaf J AddCommGrpCat.{u}}
    (A : Subfunctor (sectionsPresheaf X)) : Prop :=
  A.sheafify J = A ∧ ∀ U : Cᵒᵖ, (0 : X.obj.obj U) ∈ A.obj U

/-- The pointed subsheaf `{0}` of zero sections (README §4.12). -/
def zeroSubfunctor {J : GrothendieckTopology C} (X : Sheaf J AddCommGrpCat.{u}) :
    Subfunctor (sectionsPresheaf X) where
  obj _ := {0}
  map f := by
    rintro x rfl
    simp only [Set.mem_preimage, Set.mem_singleton_iff]
    exact (X.obj.map f).hom.map_zero

/-- Direct image `φ_* A`: the closure of the presheaf image (README §4.11(b)). -/
def directImage (J : GrothendieckTopology C) {X Y : Sheaf J AddCommGrpCat.{u}} (φ : X ⟶ Y)
    (A : Subfunctor (sectionsPresheaf X)) : Subfunctor (sectionsPresheaf Y) :=
  (A.image (mapSections φ)).sheafify J

/-- Inverse image `φ⁻¹ B` (README §4.11(b)). -/
def inverseImage {J : GrothendieckTopology C} {X Y : Sheaf J AddCommGrpCat.{u}} (φ : X ⟶ Y)
    (B : Subfunctor (sectionsPresheaf Y)) : Subfunctor (sectionsPresheaf X) :=
  B.preimage (mapSections φ)

/-- The product `A × B ⊆ X × Y` of two pointed subsheaves, the meet of their inverse images under
the projections (README §4.13(c)). -/
def prodSubfunctor {J : GrothendieckTopology C} {X Y : Sheaf J AddCommGrpCat.{u}}
    (A : Subfunctor (sectionsPresheaf X)) (B : Subfunctor (sectionsPresheaf Y)) :
    Subfunctor (sectionsPresheaf (X ⨯ Y)) :=
  inverseImage prod.fst A ⊓ inverseImage prod.snd B

/-- The sum `A + B` of two pointed subsheaves: the closure of the sectionwise sums
(README §4.13(a)). -/
def pointedSum (J : GrothendieckTopology C) {X : Sheaf J AddCommGrpCat.{u}}
    (A B : Subfunctor (sectionsPresheaf X)) : Subfunctor (sectionsPresheaf X) :=
  Subfunctor.sheafify J
    { obj := fun U => {z | ∃ x ∈ A.obj U, ∃ y ∈ B.obj U, (x : X.obj.obj U) + y = z}
      map := fun f => by
        rintro _ ⟨x, hx, y, hy, rfl⟩
        exact ⟨_, A.map f hx, _, B.map f hy, ((X.obj.map f).hom.map_add x y).symm⟩ }

/-- Negation `−A = (−id)⁻¹ A` of a pointed subsheaf (README §4.12(c)). -/
def pointedNeg {J : GrothendieckTopology C} {X : Sheaf J AddCommGrpCat.{u}}
    (A : Subfunctor (sectionsPresheaf X)) : Subfunctor (sectionsPresheaf X) :=
  inverseImage (-𝟙 X) A

/-- The cost `c_B(x)` of restricting a section `x` into `B`: the cost of the sieve of arrows along
which `x` restricts into `B` (README §4.14). -/
def sectionCost (P : Probe C) {F : Cᵒᵖ ⥤ Type u} (B : Subfunctor F) {U : Cᵒᵖ} (x : F.obj U) :
    ℝ≥0∞ :=
  cost P.loss (B.sieveOfSection x).arrows

/-- The directed Hausdorff excess `H(A, B)`: the supremum of `c_B` over the sections of `A`
(README §4.14). -/
def excess (P : Probe C) {F : Cᵒᵖ ⥤ Type u} (A B : Subfunctor F) : ℝ≥0∞ :=
  ⨆ (U : Cᵒᵖ) (x : F.obj U) (_ : x ∈ A.obj U), sectionCost P B x

/-- The entropy `ent(X) = H(X, {0})` of a sheaf of abelian groups (README §4.14). -/
def entropy (P : Probe C) (X : Sheaf (entropyTopology P) AddCommGrpCat.{u}) : ℝ≥0∞ :=
  excess P ⊤ (zeroSubfunctor X)

section Excess

variable (P : Probe C) {X Y : Sheaf (entropyTopology P) AddCommGrpCat.{u}}

/-- Headline (4) (README §4.14): for pointed subsheaves `A`, `B` of a reduced sheaf, `H(A, B) = 0`
exactly when `A ≤ B`. -/
theorem excess_eq_zero_iff (hX : IsReduced P X) {A B : Subfunctor (sectionsPresheaf X)}
    (hA : IsPointedSubsheaf (entropyTopology P) A) (hB : IsPointedSubsheaf (entropyTopology P) B) :
    excess P A B = 0 ↔ A ≤ B :=
  sorry

/-- Headline (5) (README §4.14): the triangle inequality `H(A, D) ≤ H(A, B) + H(B, D)`. -/
theorem excess_triangle (hX : IsReduced P X) {A B D : Subfunctor (sectionsPresheaf X)}
    (hA : IsPointedSubsheaf (entropyTopology P) A) (hB : IsPointedSubsheaf (entropyTopology P) B)
    (hD : IsPointedSubsheaf (entropyTopology P) D) :
    excess P A D ≤ excess P A B + excess P B D :=
  sorry

/-- Headline (5) (README §4.14): if `A ≤ B` then `H(A, B ⊓ D) = H(A, D)`. -/
theorem excess_inf_of_le (hX : IsReduced P X) {A B D : Subfunctor (sectionsPresheaf X)}
    (hA : IsPointedSubsheaf (entropyTopology P) A) (hB : IsPointedSubsheaf (entropyTopology P) B)
    (hD : IsPointedSubsheaf (entropyTopology P) D) (hAB : A ≤ B) :
    excess P A (B ⊓ D) = excess P A D :=
  sorry

/-- Headline (6) (README §4.14): for a morphism `φ : X ⟶ Y` of reduced sheaves,
`H(φ_* A, B′) = H(A, φ⁻¹ B′)`. -/
theorem excess_directImage (hX : IsReduced P X) (hY : IsReduced P Y) (φ : X ⟶ Y)
    {A : Subfunctor (sectionsPresheaf X)} {B' : Subfunctor (sectionsPresheaf Y)}
    (hA : IsPointedSubsheaf (entropyTopology P) A)
    (hB' : IsPointedSubsheaf (entropyTopology P) B') :
    excess P (directImage (entropyTopology P) φ A) B' = excess P A (inverseImage φ B') :=
  sorry

/-- Headline (7) (README §4.15): for pointed subsheaves `A` of `X`, `B` of `Y` and `D` of `X × Y`,
with `j = ⟨0, id⟩ : Y ⟶ X × Y`, `H(A, (pr₁)_* D) + H(B, j⁻¹ D) ≤ H(A × B, D)`. -/
theorem excess_directImage_fst_add_le (hX : IsReduced P X) (hY : IsReduced P Y)
    {A : Subfunctor (sectionsPresheaf X)} {B : Subfunctor (sectionsPresheaf Y)}
    {D : Subfunctor (sectionsPresheaf (X ⨯ Y))}
    (hA : IsPointedSubsheaf (entropyTopology P) A) (hB : IsPointedSubsheaf (entropyTopology P) B)
    (hD : IsPointedSubsheaf (entropyTopology P) D) :
    excess P A (directImage (entropyTopology P) prod.fst D) +
        excess P B (inverseImage (prod.lift 0 (𝟙 Y)) D) ≤
      excess P (prodSubfunctor A B) D :=
  sorry

/-- Headline (8) (README §4.15): `H(A × B, A′ × B′) = H(A, A′) + H(B, B′)`. -/
theorem excess_prodSubfunctor (hX : IsReduced P X) (hY : IsReduced P Y)
    {A A' : Subfunctor (sectionsPresheaf X)} {B B' : Subfunctor (sectionsPresheaf Y)}
    (hA : IsPointedSubsheaf (entropyTopology P) A) (hA' : IsPointedSubsheaf (entropyTopology P) A')
    (hB : IsPointedSubsheaf (entropyTopology P) B) (hB' : IsPointedSubsheaf (entropyTopology P) B') :
    excess P (prodSubfunctor A B) (prodSubfunctor A' B') = excess P A A' + excess P B B' :=
  sorry

/-- Headline (8) (README §4.15): entropy is additive on binary products of reduced sheaves. -/
theorem entropy_prod (hX : IsReduced P X) (hY : IsReduced P Y) :
    entropy P (X ⨯ Y) = entropy P X + entropy P Y :=
  sorry

/-- Headline (9) (README §4.15), the shear inequality: `H(A, D − B) + H(B, D) ≤ H(A + B, D)`. -/
theorem excess_shear (hX : IsReduced P X) {A B D : Subfunctor (sectionsPresheaf X)}
    (hA : IsPointedSubsheaf (entropyTopology P) A) (hB : IsPointedSubsheaf (entropyTopology P) B)
    (hD : IsPointedSubsheaf (entropyTopology P) D) :
    excess P A (pointedSum (entropyTopology P) D (pointedNeg B)) + excess P B D ≤
      excess P (pointedSum (entropyTopology P) A B) D :=
  sorry

/-- Headline (10) (README §4.15): `H(A, B) + H(B, {0}) ≤ H(A − B, {0})`. -/
theorem excess_add_excess_zero_le (hX : IsReduced P X) {A B : Subfunctor (sectionsPresheaf X)}
    (hA : IsPointedSubsheaf (entropyTopology P) A) (hB : IsPointedSubsheaf (entropyTopology P) B) :
    excess P A B + excess P B (zeroSubfunctor X) ≤
      excess P (pointedSum (entropyTopology P) A (pointedNeg B)) (zeroSubfunctor X) :=
  sorry

/-- Headline (10) (README §4.15), the complement formula: `H(X, B) + H(B, {0}) = ent(X)`. -/
theorem excess_top_add_excess_zero (hX : IsReduced P X) {B : Subfunctor (sectionsPresheaf X)}
    (hB : IsPointedSubsheaf (entropyTopology P) B) :
    excess P ⊤ B + excess P B (zeroSubfunctor X) = entropy P X :=
  sorry

end Excess

/-! ## Layer 5: Losses from a real dimension -/

/-- A real dimension on a probe kit (README §5.16): a nonnegative (D1), isomorphism-invariant (D2)
function on objects, zero on N-trivial objects (D3), additive on the chosen products (D4), with
`δ X ≤ δ Y + δ Z(f)` for every `f : X ⟶ Y` (D5). -/
structure RealDim (K : ProbeKit C) where
  /-- The dimension of an object. -/
  δ : C → ℝ
  /-- (D1) -/
  nonneg : ∀ X : C, 0 ≤ δ X
  /-- (D2) -/
  eq_of_iso : ∀ {X Y : C}, Nonempty (X ≅ Y) → δ X = δ Y
  /-- (D3) -/
  eq_zero_of_null : ∀ X : C, K.null (𝟙 X) → δ X = 0
  /-- (D4) -/
  prod_eq : ∀ X Y : C, δ (K.prod X Y) = δ X + δ Y
  /-- (D5) -/
  le_add_ker : ∀ {X Y : C} (f : X ⟶ Y), δ X ≤ δ Y + δ (K.ker f)

/-- The loss `λ(f) = δ Y − δ X + δ Z(f)` of a real dimension (README §5.16). -/
def RealDim.loss {K : ProbeKit C} (d : RealDim K) {X Y : C} (f : X ⟶ Y) : ℝ :=
  d.δ Y - d.δ X + d.δ (K.ker f)

/-- Headline (11) (README §5.16): the loss of a real dimension is nonnegative, vanishes on
isomorphisms, is subadditive and satisfies the pairing law. -/
theorem RealDim.loss_properties {K : ProbeKit C} (d : RealDim K) :
    (∀ {X Y : C} (f : X ⟶ Y), 0 ≤ d.loss f) ∧
      (∀ {X Y : C} (e : X ⟶ Y), IsIso e → d.loss e = 0) ∧
      (∀ {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z), d.loss (f ≫ g) ≤ d.loss f + d.loss g) ∧
      (∀ {A X Y : C} (f : A ⟶ X) (g : A ⟶ Y), d.loss (K.pair f g) = d.loss f + d.loss (K.ι f ≫ g)) :=
  sorry

/-- Headline (11) (README §5.16): the kit with the loss of a real dimension, read in `[0, ∞]`, is a
probe `P_δ`. -/
theorem RealDim.exists_probe {K : ProbeKit C} (d : RealDim K) :
    ∃ P : Probe C, P.toProbeKit = K ∧
      ∀ {X Y : C} (f : X ⟶ Y), P.loss f = ENNReal.ofReal (d.loss f) :=
  sorry

/-- Headline (12) (README §5.16): for the loss of a real dimension, the cost of the condition
"`f ∘ a` is null" on the arrows `a` into `X` is `δ X − δ Z(f)`. -/
theorem RealDim.cost_null_comp {K : ProbeKit C} (d : RealDim K) {X Y : C} (f : X ⟶ Y) :
    cost (fun {_ _} a => ENNReal.ofReal (d.loss a)) (fun (V : C) (a : V ⟶ X) => K.null (a ≫ f)) =
      ENNReal.ofReal (d.δ X - d.δ (K.ker f)) :=
  sorry

end TauCetiRoadmap.EntropyTopologiesAndProbes
