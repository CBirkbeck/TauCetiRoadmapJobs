# Roadmap: ind-objects and pro-objects, part II: morphisms and prolongation of functors

**Summary.** The end goal this roadmap serves is the Birch–Swinnerton-Dyer formula for abelian
varieties over number fields (for each abelian variety over a number field, the order of vanishing
of its L-function at `s = 1` equals the rank of its group of rational points, and the leading
coefficient is the predicted one), which LeadingTermsOfLFunctionsOfAbelianVarieties states given
named inputs. It is reached through the roadmaps of that family that compute with morphisms of ind-
and pro-objects and with functors prolonged to them, among them ArithmeticSectionsAndRefinableOperators,
BandsAndRealizationOfWideSystemsPartIII, CellCochainsAndColouredContractionsPartIII,
FormalFacesAndTheTowerTestOnPinnedSections and LocalComparisonAndStableLengthsPartIII, and through
the sequel IndAndProObjectsPartIII, which builds on this Part.

This roadmap continues IndAndProObjects, the general library of ind-objects and pro-objects of a
category `C` whose morphisms lie in one universe `Type v` and whose objects lie in any universe. The
carriers are the same: Mathlib's ind-category `Ind C` and Tau Ceti's pro-category `Pro C`, the
opposite of `Ind Cᵒᵖ`. That Part builds the two categories, the duality between them, their abelian
structure and the embeddings `y : C → Ind C` and `c : C → Pro C`; this Part computes their
morphisms and the functors that a functor out of `C` induces between them. Index categories are
small or essentially small, and no smallness of `C` and no limit or colimit in `C` is assumed unless
a statement says so.

The headline theorems are these.

- Let `I` be a small cofiltered category and `α : F → G` a natural transformation of functors
  `I → C`. The induced map `“lim” F → “lim” G` of formal limits is an isomorphism of `Pro C` exactly
  when for every object `i` of `I` there are a morphism `a : j → i` and a map `r : G_j → F_i` with
  `r ∘ α_j = F(a)` and `α_i ∘ r = G(a)`. Nothing is assumed of `C`; the dual holds for formal
  colimits over a small filtered index.
- If `C` is preadditive, with no limits or colimits, then `Pro C` has exactly one preadditive
  structure for which `c` is additive and `Ind C` exactly one for which `y` is additive; sums are
  computed on representatives at a common stage, and wherever IndAndProObjects gives these
  categories an additive structure the two agree.
- Every functor `Φ : C → D` between categories with morphisms in `Type v` prolongs to functors
  `Ind Φ` and `Pro Φ` that commute with formal colimits and formal limits. `Ind Φ` preserves
  colimits over filtered essentially small index categories and `Pro Φ` limits over cofiltered
  ones; if `C` has finite limits and `Φ` preserves them, `Ind Φ` and `Pro Φ` preserve finite limits,
  whatever `D`; and an adjunction `F ⊣ G` prolongs to adjunctions `Pro F ⊣ Pro G` and
  `Ind F ⊣ Ind G`.
- If `A` is a regular category, for instance an abelian category or the category of groups, a
  morphism of `Pro A` is a monomorphism exactly when it is isomorphic, as an arrow, to the formal
  limit of a natural transformation whose components are monomorphisms, and the same holds in
  `Ind A` with formal colimits.

IndAndProObjects supplies the carriers, the duality `Ind C ≃ (Pro Cᵒᵖ)ᵒᵖ` with the translation of
statements along it, the abelian structure and the embeddings along finite words in Ind and Pro.
Tau Ceti supplies the pro-object half of the Hom formula, level representations and reindexing,
the prolongation `Pro Φ` of a functor and its pro-isomorphisms of diagrams, with which Layer 4 is
compared; Mathlib supplies `Ind C` with its presentations and its limits and colimits.
IndAndProObjectsPartIII uses the Hom formulas, compactness, the additive structure and the
prolongations for realization and for the universal property of `Ind C`.

The layers below are ordered by their dependencies. Layer 0 records that abelian categories and
groups are regular. Layer 1 gives the Hom formulas, compactness of the objects `y(A)` and `c(A)`,
cancellation at a stage and the additive structure. Layer 2 computes morphisms of ind-pro objects.
Layer 3 treats level representations and the monomorphism and epimorphism criteria. Layer 4 decides
when a level map is an isomorphism, over any index category. Layer 5 prolongs functors and natural
transformations, and Layer 6 proves the exactness of the prolongations and prolongs adjunctions.

## Conventions

- **Sizes and carriers.** `C`, `D`, `E`, `A` are categories with objects in any universe and
  morphisms in `Type v` (Mathlib `Category.{v}`). An index category is *small* when its objects and
  morphisms lie in `Type v`, and *essentially small* when it is equivalent to a small one (Mathlib
  `CategoryTheory.EssentiallySmall.{v}`). `Ind C` is Mathlib's `CategoryTheory.Ind C` and `Pro C`
  is Tau Ceti's `TauCeti.Pro C`, by definition the opposite of `Ind Cᵒᵖ`; both have morphisms in
  `Type v`, so Ind and Pro iterate without changing `v`. In §6.4 the shapes lie in a further
  universe `Type w`.
- **Embeddings and formal limits and colimits.** `y : C → Ind C` is `CategoryTheory.Ind.yoneda` and
  `c : C → Pro C` is `TauCeti.Pro.const`. For `F : I → C` with `I` small filtered, `“colim” F` is
  `(CategoryTheory.Ind.lim I).obj F`, with coprojections `ι_i : y(F_i) → “colim” F`; for
  `Y : I → C` with `I` small cofiltered, `“lim” Y` is `TauCeti.Pro.mk Y`, with stage projections
  `π_i : “lim” Y → c(Y_i)` (`TauCeti.Pro.π`). A *level map* is a natural transformation
  `α : F → G` of functors on one index category; `“lim” α` is `TauCeti.Pro.lim.map α` and
  `“colim” α` is `(CategoryTheory.Ind.lim I).map α`.
- **Composition.** `g ∘ f` is `f` followed by `g` (Lean `f ≫ g`).
- **Stage representatives.** A morphism `g : Y_i → Z_j` represents `f : “lim” Y → “lim” Z` at
  `(i, j)` when `π_j ∘ f = c(g) ∘ π_i`; a morphism `g : F_i → G_j` represents
  `f : “colim” F → “colim” G` at `(i, j)` when `f ∘ ι_i = ι_j ∘ y(g)`.
- **Iterates and words.** `IP(C) = Ind(Pro C)` and `PIP(C) = Pro(IP(C))`. A finite word `W` in the
  letters Ind and Pro, the category `W(C)` and its canonical embeddings are those of
  IndAndProObjects §6.7.
- **Prolongations.** `Pro Φ` is Tau Ceti's `CategoryTheory.Functor.mapPro Φ`; `Ind Φ`, `Pro α`,
  `Ind α`, `W(Φ)` and `W(α)` are constructed in Layer 5.
- **Exactness.** An *exact functor* preserves finite limits and finite colimits. Short exact
  sequences are written `0 → X → Y → Z → 0`.
- **Duality.** A route "by duality from S" is the translation of IndAndProObjects §3.3.
- **The additive structures are named.** Mathlib registers a preadditive structure on `Ind C` for a
  small preadditive `C` with finite colimits, and so, through the opposite category, on `Pro C` for
  a small preadditive `C` with finite limits. The structures of §1.6 are named definitions,
  installed as local instances where they are used and never registered globally, and §1.6 proves
  that they agree with Mathlib's wherever both exist.
- **Direction of witnesses.** In Layer 4 a witness for `α : F → G` at `i` is a map `r : G_j → F_i`
  from the target diagram to the source diagram, with `r ∘ α_j = F(a)` and `α_i ∘ r = G(a)` for a
  morphism `a : j → i` of the index. The first Check of §4.1 computes such a witness on a tower of
  abelian groups, and shows on another tower that none exists.
- **Numbering.** The section numbers are fixed so that the family's lettered citations resolve. A
  citation of this roadmap in the lettered form §N(x) denotes §N.m, where m is the position of the
  letter x in the alphabet, and §N without a letter denotes Layer N, with one exception:
  the lettered §3(e), finite diagrams, is §5.6, because its comparison functors are prolongations of
  evaluation functors and of the transformations between them (§§5.1–5.3). There is no §3.5, and
  Layer 0 has no lettered form. IndAndProObjects is cited by the ids of its own sections, which
  follow the same lettered convention.
- **Routes and formal proofs.** A route called an outline names the steps of the standard proof in
  order, with what each step takes; a route not so called is complete from what is stated, earlier
  sections and the cited declarations. "Proved in OAI26lib" at a statement means that the formal
  development OAI26lib proves it, at the stated generality or a more general one, at the named file
  and declarations; "OAI26lib proves the case …" names a special case proved there, and the rest of
  the statement rests on the route. That development builds `Ind Φ` and `Pro Φ` as pointwise Kan
  extensions of `y ∘ Φ` along `y` and of `c ∘ Φ` along `c`; these agree with the prolongations of
  Layer 5 up to natural isomorphism, since both preserve small filtered colimits, respectively
  small cofiltered limits (§6.1), and agree on `y`, respectively `c` (§§5.1 and 5.3), and its
  statements about them are read through this agreement. No statement relies on a total convention
  of a formal development.

## Layer 0: Regular categories

The monomorphism criterion of §3.3 holds in every regular category. This layer records the two
regular categories that the family uses, abelian categories and groups, and the functoriality of
the factorization of a morphism through the coequalizer of its kernel pair.

### 0.1 Abelian categories and groups are regular; functorial image factorization

Prove the following, for Mathlib's notion `CategoryTheory.Regular` of a regular category (finite
limits, a coequalizer for every kernel pair, and regular epimorphisms stable under base change;
Gran21, Definition 1.9):

1. Every abelian category is regular.
2. The category `GrpCat.{v}` of groups is regular, and its regular epimorphisms are exactly the
   surjective homomorphisms (Gran21, Examples 1.10).
3. In a regular category `A`, the factorization `f = m ∘ e` of a morphism `f` with `e` the
   coequalizer of the kernel pair of `f` and `m` a monomorphism (Mathlib
   `CategoryTheory.Regular.strongEpiMonoFactorisation`; Gran21, Theorem 1.11) is functorial: for a
   commutative square `v ∘ f = f′ ∘ u` there is exactly one morphism `t` between the middle objects
   with `t ∘ e = e′ ∘ u` and `m′ ∘ t = v ∘ m`. Consequently, for every natural transformation
   `φ : F → G` of functors `K → A`, with `K` any category, there are a functor `E : K → A` and
   natural transformations `ε : F → E` and `μ : E → G` with `φ = μ ∘ ε`, every `ε_k` a coequalizer
   of the kernel pair of `φ_k` and every `μ_k` a monomorphism.

The route is complete. For an abelian category, finite limits and finite colimits exist
(`CategoryTheory.Abelian.hasFiniteLimits`, `CategoryTheory.Abelian.hasFiniteColimits`); every
epimorphism is regular (`CategoryTheory.regularEpiCategoryOfNormalEpiCategory`, the normal
epimorphisms being part of the structure `CategoryTheory.Abelian`) and every regular epimorphism is
an epimorphism, so the regular epimorphisms are the epimorphisms, and these are stable under
pullback (`CategoryTheory.Abelian.epi_pullback_of_epi_f`). For groups, `GrpCat.{v}` has limits
(`GrpCat.hasLimits`); the kernel pair of `f : G → H` is the subgroup of pairs with equal images,
and the quotient map `G → G ⧸ ker f` (`QuotientGroup.mk'`) is its coequalizer by
`QuotientGroup.lift`. A regular epimorphism is an epimorphism, hence surjective
(`GrpCat.epi_iff_surjective`); a surjective `f` is the coequalizer of its kernel pair, since the
induced map `G ⧸ ker f → H` (`QuotientGroup.kerLift`) is then a bijective homomorphism
(`QuotientGroup.kerLift_injective`). Pullbacks of groups have the underlying sets of pullbacks of
sets (`GrpCat.forget_preservesLimits`), and the base change of a surjection of sets is a
surjection. For the third statement, `t` is unique because `e` is an epimorphism and `m′` a
monomorphism; `u` carries the kernel pair of `f` into that of `f′`, so `e′ ∘ u` coequalizes the
kernel pair of `f` and factors through `e` as `t ∘ e`, and `m′ ∘ t = v ∘ m` after cancelling the
epimorphism `e`. Applied to the naturality squares of `φ`, uniqueness makes `E` a functor and `ε`,
`μ` natural.

*Needs:* Mathlib `CategoryTheory.Regular`, `CategoryTheory.Regular.strongEpiMonoFactorisation`,
`CategoryTheory.Abelian.hasFiniteLimits`, `CategoryTheory.Abelian.hasFiniteColimits`,
`CategoryTheory.regularEpiCategoryOfNormalEpiCategory`, `CategoryTheory.Abelian.epi_pullback_of_epi_f`,
`CategoryTheory.MorphismProperty.regularEpi`, `CategoryTheory.Limits.IsKernelPair`,
`GrpCat.hasLimits`, `GrpCat.forget_preservesLimits`, `GrpCat.epi_iff_surjective`,
`QuotientGroup.mk'`, `QuotientGroup.lift`, `QuotientGroup.kerLift`, `QuotientGroup.kerLift_injective`.

**Checks.**

- In `GrpCat`, the endomorphism `x ↦ 2x` of `ℤ/4` factors as the quotient map `ℤ/4 → ℤ/2` by its
  kernel `{0, 2}` followed by the monomorphism `ℤ/2 → ℤ/4` sending `1` to `2`; the first factor is
  surjective, hence a regular epimorphism, as the second statement says, while the inclusion
  `{0, 2} → ℤ/4`, a monomorphism that is not surjective, is not a regular epimorphism.

### Examples

- The category of abelian groups, the category of finite abelian groups and every category of
  modules are regular by the first statement; `GrpCat.{v}` is regular by the second, although it is
  not abelian.

### Dependencies

§0.1 uses only Mathlib.

## Layer 1: Hom formulas, compactness and the additive structure

This layer computes the morphisms between formal limits and between formal colimits, shows that the
objects `y(A)` and `c(A)` are compact for filtered colimits, respectively cocompact for cofiltered
limits, characterizes the stages at which a formal limit or colimit is cancellable, and builds the
additive structure of `Pro C` and `Ind C` for every preadditive `C`. §§1.1–1.2 are Tau Ceti's and
are stated here in the form the later sections use.

### 1.1 The Hom formula for pro-objects

Let `Y : I → C` and `Z : J → C` be small cofiltered diagrams. Tau Ceti's `TauCeti.Pro.homEquiv Y Z`
is a bijection from `Hom(“lim” Y, “lim” Z)` to `lim_j colim_i Hom(Y_i, Z_j)`, the colimit taken over
`Iᵒᵖ`, built on the diagram `TauCeti.Pro.homStage Y Z` of the sets `Hom(Y_i, Z_j)` (Stacks, Remark
22.5, Tag 05PX; KS06, §6.1, by duality). Its coordinate at `j` of a morphism `f` is the class of
`g : Y_i → Z_j` exactly when `g` represents `f` at `(i, j)`
(`TauCeti.Pro.homEquiv_π_apply_eq_ι_iff`). For level maps
`a : Y′ → Y` and `b : Z → Z′`, composing `f` with `“lim” a` and `“lim” b` acts on representatives
by `h ↦ b_j ∘ h ∘ a_i` (`TauCeti.Pro.homEquiv_naturality`, `TauCeti.Pro.homStageMap_app_app_apply`).
Finally `TauCeti.Pro.homConstEquiv Y A` is a bijection from `Hom(“lim” Y, c(A))` to
`colim_i Hom(Y_i, A)`.

*Needs:* Tau Ceti `TauCeti.Pro.homStage`, `TauCeti.Pro.homEquiv`,
`TauCeti.Pro.homEquiv_π_apply_eq_ι_iff`, `TauCeti.Pro.homEquiv_naturality`,
`TauCeti.Pro.homStageMap_app_app_apply`, `TauCeti.Pro.homConstEquiv`.

### 1.2 Maps to and from constant pro-objects

Let `Y : I → C` be small cofiltered and `A` an object of `C`. By Tau Ceti:

- every map `“lim” Y → c(A)` equals `c(g) ∘ π_i` for some stage `i` and `g : Y_i → A`
  (`TauCeti.Pro.exists_π_comp_const_map_eq`);
- `c(g) ∘ π_i = c(g′) ∘ π_{i′}` exactly when `g ∘ Y(a) = g′ ∘ Y(b)` for some `a : k → i` and
  `b : k → i′` (`TauCeti.Pro.π_comp_const_map_eq_iff`), and a faithful functor `G : C → D` detects
  this equality: the images under `G` represent the same map out of `“lim” (G ∘ Y)` exactly when
  `g` and `g′` represent the same map out of `“lim” Y` (`TauCeti.Pro.π_comp_const_map_map_eq_iff`);
- the maps `c(X) → “lim” Y` are the compatible families of maps `X → Y_i`, and the map given by a
  family has these maps as its stage projections (`TauCeti.Pro.constHomEquiv`,
  `TauCeti.Pro.constHomEquiv_symm_π`).

The first two statements say that `c(A)` is cocompact for the cofiltered limit `“lim” Y` of the
objects `c(Y_i)`; §1.4 extends this to cofiltered limits of arbitrary pro-objects. OAI26lib proves
the first two statements for limits of essentially small cofiltered diagrams of arbitrary pro-objects
(Presentation.lean, the pro-object stage lemmas stage and stage_eq_iff).

*Needs:* Tau Ceti `TauCeti.Pro.exists_π_comp_const_map_eq`, `TauCeti.Pro.π_comp_const_map_eq_iff`,
`TauCeti.Pro.π_comp_const_map_map_eq_iff`, `TauCeti.Pro.constHomEquiv`,
`TauCeti.Pro.constHomEquiv_symm_π`.

### 1.3 The Hom formula for ind-objects

Let `F : I → C` and `G : J → C` be small filtered diagrams. Construct a bijection from
`Hom(“colim” F, “colim” G)` to `lim_i colim_j Hom(F_i, G_j)`, the limit taken over `Iᵒᵖ` (Stacks,
Remark 22.4, Tag 05PW; KS06, §6.1), and prove:

- its coordinate at `i` of a morphism `f` is the class of `g : F_i → G_j` exactly when `g`
  represents `f` at `(i, j)`;
- it is natural in level maps: for `a : F′ → F` and `b : G → G′`, composing `f` with `“colim” a`
  and `“colim” b` acts on representatives by `h ↦ b_j ∘ h ∘ a_i`.

The route is complete and is by duality from §1.1 through IndAndProObjects §§3.2–3.3: the duality
equivalence carries `“colim” F` to the opposite of `“lim” Fᵒᵖ` and each coprojection `ι_i` to the
opposite of the stage projection at `i`, so `Hom(“colim” F, “colim” G)` is
`Hom(“lim” Gᵒᵖ, “lim” Fᵒᵖ)` in `Pro Cᵒᵖ`, indexed by the cofiltered categories `Jᵒᵖ` and `Iᵒᵖ`, and
§1.1 applies, representatives going to representatives. Another route: Mathlib
`CategoryTheory.Limits.colimitYonedaHomIsoLimitOp`, together with the computation of small filtered
colimits of `Ind C` in presheaves.

*Needs:* §1.1; IndAndProObjects §§1.2, 3.2 and 3.3.

**Checks.**

- The limit and the colimit are not interchangeable. For `C` the finite sets, `F : ℕ → C` the
  inclusions `{0} ⊂ {0, 1} ⊂ ⋯` and `P` the one-point set, the formula gives
  `Hom(y(P), “colim” F) = colim_j Hom(P, F_j) = ℕ`, a countable set, and
  `Hom(“colim” F, y(P)) = lim_i Hom(F_i, P)`, one point. A formula with the colimit outside would
  give `lim_j Hom(P, F_j)` for the first, the compatible families along the inclusions, of which
  there is exactly one, determined by its value in `F_0 = {0}`.

### 1.4 Compactness of representable ind-objects and cocompactness of constant pro-objects

Let `A` and `B` be objects of `C` and `F : I → C`, `G : J → C` small filtered diagrams. Prove:

1. every map `y(A) → “colim” G` equals `ι_j ∘ y(h)` for some `j` and `h : A → G_j`;
2. `ι_j ∘ y(h) = ι_{j′} ∘ y(h′)` exactly when `G(a) ∘ h = G(b) ∘ h′` for some `a : j → k` and
   `b : j′ → k`;
3. the maps `“colim” F → y(B)` correspond bijectively to the compatible families of maps
   `F_i → B`;
4. for every functor `Z : K → Ind C` with `K` filtered and essentially small (in particular small
   filtered), the canonical map `colim_k Hom(y(A), Z_k) → Hom(y(A), colim Z)` is a bijection; dually,
   for every `Z : K → Pro C` with `K` cofiltered and essentially small, the canonical map from the
   colimit over `Kᵒᵖ` of `Hom(Z_k, c(A))` to `Hom(lim Z, c(A))` is a bijection (these limits and
   colimits exist by IndAndProObjects §1.4; Stacks, Definition 26.1, Tag 0FWX; Isa02,
   Definition 8.1);
5. the finitely presentable objects of `Ind C` are exactly the retracts of the objects `y(A)`
   (Tau Ceti `CategoryTheory.Ind.isFinitelyPresentable_iff`); if `C` is idempotent complete
   (`CategoryTheory.IsIdempotentComplete`), in particular if `C` is abelian
   (`CategoryTheory.Idempotents.isIdempotentComplete_of_abelian`), they are exactly the objects
   isomorphic to some `y(A)`, and `y` is an equivalence from `C` onto the full subcategory of
   finitely presentable objects of `Ind C`.

The route is complete. Statements 1–3 are by duality from §1.2 through IndAndProObjects §§3.2–3.3:
maps `y(A) → “colim” G` are the opposites of maps `“lim” Gᵒᵖ → c(A)` in `Pro Cᵒᵖ`. For statement 4,
the Tau Ceti instance that `y(A)` is finitely presentable gives preservation of colimits of small
filtered shapes by `Hom(y(A), −)`, which passes to essentially small shapes along a small model
(`CategoryTheory.equivSmallModel`, `CategoryTheory.Limits.preservesColimitsOfShape_of_equiv`);
surjectivity is `CategoryTheory.Limits.exists_hom_of_preservesColimit_coyoneda`, injectivity, `K`
being filtered, is `CategoryTheory.Limits.exists_eq_of_preservesColimit_coyoneda`. The pro-object
form is the ind-object form for `Zᵒᵖ : Kᵒᵖ → Ind Cᵒᵖ`, since `Pro C` is the opposite of `Ind Cᵒᵖ`
(IndAndProObjects §§3.1 and 3.3). For statement 5, when `C` is idempotent complete, an idempotent of
`y(A)` is `y(e)` for an idempotent `e` of `A`, `y` being fully faithful (IndAndProObjects §6.1); `e`
splits, `y` carries the splitting to a splitting of `y(e)`, and two objects through which one
idempotent splits are isomorphic; so every retract of `y(A)` is isomorphic to some `y(A′)`, and the
fully faithful `y` is essentially surjective onto the finitely presentable objects. Statements 1, 2
and 4 are proved in OAI26lib (Presentation.lean: the ind-object stage lemmas stage and
stage_eq_iff with the preservation instance before them, and the pro-object stage lemmas, for
diagrams over essentially small filtered, respectively cofiltered, index categories).

*Needs:* §1.2; IndAndProObjects §§1.4, 3.1, 3.2, 3.3 and 6.1; Tau Ceti the anonymous instance of
`TauCeti/CategoryTheory/Presentable/Ind.lean` at line 61, `CategoryTheory.Ind.isFinitelyPresentable_iff`;
Mathlib `CategoryTheory.IsIdempotentComplete`, `CategoryTheory.Idempotents.isIdempotentComplete_of_abelian`,
`CategoryTheory.Limits.exists_hom_of_preservesColimit_coyoneda`,
`CategoryTheory.Limits.exists_eq_of_preservesColimit_coyoneda`, `CategoryTheory.equivSmallModel`,
`CategoryTheory.Limits.preservesColimitsOfShape_of_equiv`.

**Checks.**

- Idempotent completeness is needed in statement 5. Let `C` have one object `*` whose
  endomorphisms are `1` and `e`, with `e ∘ e = e`. The idempotent `y(e)` splits in `Ind C`, through
  the formal colimit of `* → * → ⋯` along `e`, with retract `R`; then `R` is finitely presentable,
  being a retract of `y(*)`, but `End(R) = e ∘ End(*) ∘ e` has one element while `End(y(*))` has
  two, so `R` is not isomorphic to `y(*)`.
- In the pro-object form of statement 4 the target must be constant. For `C` the finite sets,
  `Z_k = c({0, 1}ᵏ)` along the coordinate projections and `P = lim Z` (the formal limit of the
  `{0, 1}ᵏ`), the identity of `P` is not in the image of `colim_k Hom(c({0, 1}ᵏ), P)`. If it were
  `u ∘ π_k`, the projection `π_{k+1}` would be `c(h) ∘ π_k` with `c(h) = π_{k+1} ∘ u`, so that
  `pr_{k+1} = h ∘ pr_k` on some `{0, 1}ⁿ` (§1.2), where `pr` denotes the coordinate projections;
  this is impossible, the last coordinate not being determined by the first `k`.
- The order `ℕ` of `Type 0` is essentially small for every `v` but is a small category only for
  `v = 0`; statement 4 covers colimits of shape `ℕ` in `Ind C` for every `v`, and a version stated
  for small shapes only would not.

### 1.5 Composition and cancellation at a stage

Prove:

1. If `g : Y_i → Z_j` represents `f : “lim” Y → “lim” Z` at `(i, j)` and `h : Z_j → W_k` represents
   `f′ : “lim” Z → “lim” W` at `(j, k)`, then `h ∘ g` represents `f′ ∘ f` at `(i, k)`; the same holds
   for formal colimits.
2. Let `Y : I → C` be small cofiltered and `i` a stage. The following are equivalent: (a) `Y(u)` is
   an epimorphism for every `u : k → i`; (b) `π_i` is an epimorphism of `Pro C`; (c) for every `A`
   in `C` and all `g, g′ : Y_i → A`, `c(g) ∘ π_i = c(g′) ∘ π_i` implies `g = g′`.
3. Dually, let `G : J → C` be small filtered and `j` a stage. The following are equivalent: (a)
   `G(u)` is a monomorphism for every `u : j → k`; (b) `ι_j` is a monomorphism of `Ind C`; (c) for
   every `B` in `C` and all `h, h′ : B → G_j`, `ι_j ∘ y(h) = ι_j ∘ y(h′)` implies `h = h′`.

The route is complete. For composition, `π_k ∘ f′ ∘ f = c(h) ∘ π_j ∘ f = c(h) ∘ c(g) ∘ π_i =
c(h ∘ g) ∘ π_i`. For statement 2, (a) implies (c): by §1.2, `g ∘ Y(a) = g′ ∘ Y(b)` for some
`a, b : k → i`; cofilteredness gives `e : m → k` with `a ∘ e = b ∘ e`, and the epimorphism
`Y(a ∘ e)` cancels. (c) implies (a): if `g ∘ Y(u) = g′ ∘ Y(u)` then
`c(g) ∘ π_i = c(g ∘ Y(u)) ∘ π_k = c(g′) ∘ π_i` (`TauCeti.Pro.π_naturality`), so `g = g′`. (b) implies
(c) because `c` is faithful. (c) implies (b): for `h, h′ : c(Y_i) → Z` with `h ∘ π_i = h′ ∘ π_i`,
present `Z ≅ “lim” W` (`TauCeti.Pro.exists_nonempty_iso_mk`); the composites of `h` and `h′` with
each projection to `c(W_m)` are `c(g)` and `c(g′)` by fullness (`TauCeti.Pro.const.fullyFaithful`),
equal by (c), and `TauCeti.Pro.hom_ext` concludes. Statement 3 and the ind-object half of statement 1
follow by duality through IndAndProObjects §§3.2–3.3.

*Needs:* §1.2; IndAndProObjects §§3.2 and 3.3; Tau Ceti `TauCeti.Pro.π_naturality`,
`TauCeti.Pro.exists_nonempty_iso_mk`, `TauCeti.Pro.const.fullyFaithful`, `TauCeti.Pro.hom_ext`.

**Checks.**

- For `C` the abelian groups and the tower `⋯ → ℤ → ℤ` whose transitions are multiplication by a
  prime `p`, condition (a) fails at the stage `0`. So does (c): the projection `g : ℤ → ℤ/p` and
  `g′ = 0` satisfy `g ∘ Y(u) = 0 = g′ ∘ Y(u)` for the transition `u` of length one, hence
  `c(g) ∘ π_0 = c(g′) ∘ π_0`, while `g ≠ g′`; so `π_0` is not an epimorphism of `Pro C`, although
  the tower's limit in abelian groups is `0`.
- For the tower of surjections `⋯ → ℤ/p² → ℤ/p`, condition (a) holds at every stage, so every `π_i`
  is an epimorphism.
- For an index with one object and only its identity, `π_i` is the isomorphism from the formal limit
  to the constant pro-object, and all three conditions hold.

### 1.6 The additive structure for a preadditive category

Let `C` be preadditive, with morphisms in `Type v`, objects in any universe and no limits or
colimits assumed. Construct a preadditive structure on `Pro C`, which we call the pro-additive
structure, and one on `Ind C`, the ind-additive structure, and prove:

- the pro-additive structure is the only preadditive structure on `Pro C` for which `c` is additive,
  and the ind-additive structure the only one on `Ind C` for which `y` is additive;
- if `C` has finite coproducts, `Ind C` has finite biproducts, and if `C` has finite products,
  `Pro C` has finite biproducts (IndAndProObjects §1.4, `CategoryTheory.Limits.HasFiniteBiproducts.of_hasFiniteCoproducts`,
  `CategoryTheory.Limits.HasFiniteBiproducts.of_hasFiniteProducts`);
- sums at a common stage: if `f, f′ : “lim” Y → c(A)` are represented by `g : Y_i → A` and
  `g′ : Y_{i′} → A`, then `f + f′ = c(g ∘ Y(a) + g′ ∘ Y(b)) ∘ π_k` for any `a : k → i` and
  `b : k → i′`; dually, if maps `y(B) → “colim” G` are represented by `h : B → G_j` and
  `h′ : B → G_{j′}`, their sum is `ι_k ∘ y(G(a) ∘ h + G(b) ∘ h′)` for any `a : j → k` and
  `b : j′ → k`;
- the bijections of §1.1 and §1.3 are additive when their right sides are formed in abelian groups;
  filtered colimits and limits of abelian groups have the underlying sets of those formed in sets
  (`AddCommGrpCat.forget_preservesLimits`, and the additive form of
  `CommGrpCat.FilteredColimits.forget_preservesFilteredColimits`);
- for level maps `φ, ψ` over one small cofiltered index, `“lim” (φ + ψ) = “lim” φ + “lim” ψ`, and
  likewise for formal colimits over a small filtered index;
- every category `W(C)` of IndAndProObjects §6.7 carries the structure obtained by applying these
  constructions letter by letter, and every composite of the canonical embeddings between the
  `W(C)` is additive;
- if `Ind C`, respectively `Pro C`, has binary biproducts, its structure above is its only
  preadditive structure; hence it is the structure of IndAndProObjects Layer 4 wherever that layer
  gives one: for abelian `C` (IndAndProObjects §§4.2 and 4.3); Mathlib's structure on `Ind C` for a
  small preadditive `C` with finite colimits (IndAndProObjects §4.1); and, on `Pro C` for a small
  preadditive `C` with finite limits, the opposite of that structure on `Ind Cᵒᵖ`.

The route, an outline in seven steps. First, for `X ≅ “lim” Y`, by §1.2 and cofilteredness two maps
`f, f′ : X → c(A)` are `c(g) ∘ π_k` and `c(g′) ∘ π_k` at one stage; put
`f + f′ = c(g + g′) ∘ π_k`, independent of the choices by §1.2 and bilinearity in `C`; this is the
group `colim_i Hom(Y_i, A)`. Second, it does not depend on the presentation: it is the only addition
on `Hom(X, c(A))` for which `g ↦ c(g) ∘ w` is additive on `Hom(B, A)` for every `w : X → c(B)` (two
maps factor through one `w = π_k`, and every `w` is `c(t) ∘ π_m` by §1.2). Third, for
`X′ ≅ “lim” Z`, `Hom(X, X′)` is the limit of the `Hom(X, c(Z_j))` (`TauCeti.Pro.mkConeIsLimit`) with
additive transition maps; add coordinatewise; this is the only addition with
`p ∘ (f + f′) = p ∘ f + p ∘ f′` for every `p : X′ → c(A)`, so it does not depend on the presentation
of `X′`. Fourth, both distributive laws, zeros and negatives are checked after composing with every
map to a constant pro-object. Fifth, `c` is additive by the first step for `c(A′)` over the index
with one object (IndAndProObjects §1.3); uniqueness: additivity of `c` and bilinearity force the first
step on maps to constant pro-objects, and then everywhere, since the stage projections of a formal
limit are jointly monomorphic (`TauCeti.Pro.hom_ext`). Sixth, `Ind C` by duality, `Cᵒᵖ` being
preadditive and the duality equivalence carrying `y` to the opposite of the constant embedding
(IndAndProObjects §3.2). Seventh, the level formula is the first step with
`π_i = c(Y(a)) ∘ π_k` and `π_{i′} = c(Y(b)) ∘ π_k` (`TauCeti.Pro.π_naturality`); additivity of the
bijections is coordinatewise; for level maps `π_i ∘ “lim” (φ + ψ) = c(φ_i + ψ_i) ∘ π_i`
(`TauCeti.Pro.lim_map_π`) and `TauCeti.Pro.hom_ext` concludes, formal colimits by the sixth step;
for `W(C)` induct on the length of `W`, each stage having morphisms in `Type v`, each factor
additive by the fifth or sixth step. For the comparison, two preadditive structures on one category
have the same zero morphisms (`CategoryTheory.Limits.HasZeroMorphisms.ext`), and a category with zero
morphisms and binary biproducts has at most one preadditive structure
(`CategoryTheory.subsingleton_preadditive_of_hasBinaryBiproducts`).

OAI26lib proves the case of `Ind C` for `C` with finite colimits (IndBasic.lean,
CategoryTheory.Ind.preadditive) and the additivity of `y` and `c` for abelian `C` (IndBasic.lean, the
additivity instances for Ind.yoneda and Pro.const). It also treats honest limits over `ℕᵒᵖ` in a
category that has them, not formal limits (BSD/P5/Delta/Completion.lean, PrefixSystem): there
FiniteObs, factoring through a stage, is the analogue of §1.2, and FiniteObs.add the sum at a common
stage; its FiniteObs.ext cancels the comparison map into the limit against maps that factor through
a stage, which is not the criterion of §1.5.

*Needs:* §§1.1, 1.2 and 1.3; IndAndProObjects §§1.3, 1.4, 3.2, 3.3, 4.1, 4.2, 4.3 and 6.7; Tau Ceti
`TauCeti.Pro.mkConeIsLimit`, `TauCeti.Pro.hom_ext`, `TauCeti.Pro.π_naturality`, `TauCeti.Pro.lim_map_π`;
Mathlib `CategoryTheory.Limits.HasFiniteBiproducts.of_hasFiniteCoproducts`,
`CategoryTheory.Limits.HasFiniteBiproducts.of_hasFiniteProducts`, `AddCommGrpCat.forget_preservesLimits`,
`CommGrpCat.FilteredColimits.forget_preservesFilteredColimits`,
`CategoryTheory.Limits.HasZeroMorphisms.ext`, `CategoryTheory.subsingleton_preadditive_of_hasBinaryBiproducts`.

**Checks.**

- Uniqueness is relative to the structure of `C`. Let `C` have one object `*` with endomorphism
  monoid `ℤ` under multiplication and its usual addition. The multiplicative bijection `σ` of `ℤ`
  that exchanges the primes `2` and `3` transports the addition to a second preadditive structure
  on `C`, with `1 +′ 1 = σ⁻¹(σ(1) + σ(1)) = σ⁻¹(2) = 3`. The construction above, applied to the two
  structures, gives two preadditive structures on `Pro C`, which differ on
  `Hom(c(*), c(*)) = ℤ`; each is the unique one for which `c` is additive from the corresponding
  structure on `C`. In particular `Pro C` has no binary biproducts here, by the last item.
- For `C` the abelian groups, the tower `Y_n = ℤ/pⁿ` and `f, f′ : “lim” Y → c(ℤ/p)` represented by
  the identity of `ℤ/p` at the stage `1` and by the projection `ℤ/p² → ℤ/p` at the stage `2`, the sum
  formula at the common stage `2` gives `f + f′ = c(2 · proj) ∘ π_2 = 2f`, as it must, since the two
  representatives define the same map.
- For an index with one object and only its identity the sum formula says that `c` is additive,
  and the level formula that `c` is additive on `Hom(A, A′)`.

### Examples

- For `C` the finitely generated free abelian groups, an additive category without cokernels,
  §1.6 gives `Ind C` and `Pro C` additive structures without any colimit hypothesis; the sum of
  the identity of `y(ℤ)` with itself is `y(2)`.
- For `C` the finite sets, §1.3 computes `Hom(“colim” F, “colim” F)` for the inclusions
  `F_n = {0, …, n}` as the set of all maps `ℕ → ℕ`: a compatible family of classes of maps
  `F_i → F_j`.

### Dependencies

§1.1 and §1.2 are Tau Ceti's; §1.3 uses §1.1 and IndAndProObjects §§1.2, 3.2 and 3.3; §1.4 uses §1.2
and IndAndProObjects §§1.4, 3.1, 3.2, 3.3 and 6.1; §1.5 uses §1.2 and IndAndProObjects §§3.2 and 3.3;
§1.6 uses §§1.1–1.3 and IndAndProObjects §§1.3, 1.4, 3.2, 3.3, 4.1, 4.2, 4.3 and 6.7.

## Layer 2: Morphisms of ind-pro objects

This layer computes the morphisms of `IP(A) = Ind(Pro A)` by a formula with two limits and two
colimits, with composition, sums and an equality criterion on representatives.

### 2.1 The Hom formula in `Ind(Pro A)`

Let `A` have morphisms in `Type v`, let `I` and `K` be small filtered categories, `P : I → Pro A`
and `Q : K → Pro A`, and `X = “colim” P`, `Y = “colim” Q` in `IP(A)`. Fix isomorphisms
`P(i) ≅ “lim” X_i` and `Q(k) ≅ “lim” Y_k` with `X_i : J_i → A` and `Y_k : B_k → A` small cofiltered;
they exist by `TauCeti.Pro.exists_nonempty_iso_mk`. Construct a bijection

    Hom(X, Y) ≅ lim_i colim_k lim_b colim_j Hom_A(X_i(j), Y_k(b)),

where `lim_b colim_j Hom_A(X_i(j), Y_k(b))` stands for `Hom(P(i), Q(k))` through §1.1 and the fixed
isomorphisms, and the transition maps in `i` and in `k` are composition with the maps of `P` and
`Q`, transported along those isomorphisms. When `I` has one object and only its identity, it reads
`Hom(y(P), Y) ≅ colim_k Hom(P, Q(k))`.

The route is complete: §1.3 with `C = Pro A` gives `Hom(“colim” P, “colim” Q) ≅
lim_i colim_k Hom(P(i), Q(k))`, natural in level maps; the fixed isomorphisms give
`Hom(P(i), Q(k)) ≅ Hom(“lim” X_i, “lim” Y_k)`, which §1.1 rewrites as
`lim_b colim_j Hom_A(X_i(j), Y_k(b))`, and the transition maps are carried along these bijections.

*Needs:* §§1.1 and 1.3; Tau Ceti `TauCeti.Pro.exists_nonempty_iso_mk`.

**Checks.**

- For `A` the abelian groups, `P = c(ℤ)` over the index with one object, and `Q` indexed by the
  integers `k ≥ 1` with `Q(k) = c(ℤ/pᵏ)` and transition maps `c` of multiplication by `p`, the
  formula gives `Hom(y(c(ℤ)), “colim” Q) = colim_k ℤ/pᵏ`, the Prüfer group `ℤ[1/p]/ℤ`; a formula
  with a limit in place of the outer colimit would give `ℤ/p`, the value at the initial stage
  `k = 1`.

### 2.2 Composition on representatives

Let `L` be small filtered and `R : L → Pro A` with fixed presentations `R(l) ≅ “lim” R_l`,
`R_l : D_l → A` small cofiltered. Prove: if `φ : P(i) → Q(k)` represents `f : X → Y` at `(i, k)`
and `ψ : Q(k) → R(l)` represents `f′ : Y → “colim” R` at `(k, l)`, then `ψ ∘ φ` represents
`f′ ∘ f` at `(i, l)`; and if `g : X_i(j) → Y_k(b)` represents `φ` at `(j, b)` and
`h : Y_k(b) → R_l(d)` represents `ψ` at `(b, d)`, both read through the fixed isomorphisms, then
`h ∘ g` represents `ψ ∘ φ` at `(j, d)`.

The route is complete: on the outer level this is the ind-object half of §1.5 in `IP(A)`; on the
inner level, conjugating `φ` and `ψ` by the fixed isomorphisms, the middle isomorphisms cancel and
the pro-object half of §1.5 applies.

*Needs:* §§1.5 and 2.1.

### 2.3 Additivity

Let `A` be preadditive (in particular abelian). Prove that every set in the formula of §2.1 is an
abelian group under addition of maps, that every transition map is additive, and that the bijection
of §2.1 is an isomorphism of groups, for the pro-additive structure on `Pro A` and the ind-additive
structure on `IP(A)` of §1.6; the sum of two morphisms is represented by the sum of their
representatives once both are moved to common indices.

The route is complete: §1.6 for `A` makes `Pro A` preadditive with `c` additive, and §1.6 for
`Pro A` makes `IP(A)` preadditive with `y` additive; composition with the fixed isomorphisms is
additive by bilinearity; the sum formula of §1.6 in `Pro A` gives the inner level and its ind-object
form in `IP(A)` the outer level.

*Needs:* §§1.6 and 2.1.

### 2.4 Equality under epimorphic and monomorphic transitions

Suppose that every transition map of every `X_i` is an epimorphism of `A` and every transition map
`Q(k) → Q(k′)` a monomorphism of `Pro A`. Prove:

- two maps `φ, φ′ : P(i) → Q(k)` give the same element of `colim_k Hom(P(i), Q(k))` exactly when
  `φ = φ′`, and two maps `g, g′ : X_i(j) → Y_k(b)` give the same element of
  `colim_j Hom_A(X_i(j), Y_k(b))` exactly when `g = g′`;
- consequently two morphisms `f, f′ : X → Y` are equal exactly when, for every `i`, their
  representatives `P(i) → Q(k)` at one common `k` (which exists, `K` being filtered) are equal; and
  such representatives `φ, φ′` are equal exactly when, for every `b`, their representatives
  `X_i(j) → Y_k(b)` at one common `j` (which exists, `J_i` being cofiltered) are equal;
- one representative at a single `(b, j)` determines the coordinate `b` of `φ` and, through the
  transition maps of `Y_k`, every coordinate `b′` for which there is a morphism `b → b′`; in general
  it does not determine `φ`.

The route is complete: the transition maps are composition with monomorphisms, respectively
precomposition with epimorphisms, hence injective, and the first statement is the equality
criterion at one stage of a filtered colimit of sets
(`CategoryTheory.Limits.Types.FilteredColimit.isColimit_eq_iff'`); the criterion for morphisms
follows, equality in a limit of sets being coordinatewise (`CategoryTheory.Limits.Types.limit_ext`),
over `i` and over `b`. The coordinates of `φ` are compatible with the transition maps of `Y_k`, so the
coordinate `b` fixes the coordinate `b′` along `b → b′`.

OAI26lib proves the case of the bands of its BandsAndRealization setting (BSD/P4/Wide/Band/Maps.lean):
tailMap builds maps of the pro-object stages from level representatives, laurMap the map of ind-pro
objects from its stage representatives, matrix composes one level representative with a stage
inclusion and a quotient projection, tailMap_tailMap and laurMap_comp compose as in §2.2,
laurMap_add adds as in §2.3, and laurMap_injective with the additive faithful functor laurFunctor
cancels a monomorphism and an epimorphism as in §2.4.

*Needs:* §2.1; Mathlib `CategoryTheory.Limits.Types.FilteredColimit.isColimit_eq_iff'`,
`CategoryTheory.Limits.Types.limit_ext`.

**Checks.**

- One representative does not determine `φ`. Let `A` be the abelian groups, `I` and `K` each have
  one object and only its identity, `X_i = ℤ` over the index with one object, and `Y_k` the diagram
  `ℤ → 0` on the category `b₁ → b₀`. The hypotheses of the section hold, the only transition maps of
  `X_i` and of `Q` being identities; `b₁` is initial, so `“lim” Y_k ≅ c(ℤ)`. The zero map and the
  identity of `c(ℤ)` have the same coordinate at `b₀`, the unique element of `Hom(ℤ, 0)`, and differ.

### Examples

- For `A` the finitely generated abelian groups, `IP(A)` contains the formal colimit of the
  constant pro-objects `c(ℤ/pᵏ)` along multiplication by `p`; §2.1 computes its maps from
  `y(c(ℤ))` as the Prüfer group, and §2.3 makes this an isomorphism of groups.

### Dependencies

§2.1 uses §§1.1 and 1.3; §2.2 uses §§1.5 and 2.1; §2.3 uses §§1.6 and 2.1; §2.4 uses §2.1.

## Layer 3: Level representations, reindexing, monomorphisms and epimorphisms

Every morphism, and every finite chain of morphisms, of `Pro C` or `Ind C` comes from a level map
after reindexing. This layer records Tau Ceti's and Mathlib's forms of this, proves the ind-object
duals that the libraries lack, and characterizes monomorphisms and epimorphisms of `Pro A` and
`Ind A` for a regular `A`.

### 3.1 Level representations

By Tau Ceti and Mathlib:

- every morphism of `Pro C` is isomorphic, as an arrow, to `“lim” φ` for a level map `φ : F → G` of
  functors `K → C` over one small cofiltered `K` (`TauCeti.Pro.exists_nonempty_arrow_mk_iso_lim_map`);
  for `f : “lim” Y → “lim” Z` this is explicit: the index is the category of triples `(i, j, g)`
  with `g` representing `f` at `(i, j)`, and `f` becomes the formal limit of the chosen
  representatives after reindexing along the two projections (`TauCeti.Pro.levelArrowIso`);
- for every `n ≥ 0`, every chain of `n` composable morphisms of `Pro C` is isomorphic, as a chain,
  to the formal limit of a chain of level maps over one small cofiltered index
  (`TauCeti.Pro.exists_nonempty_iso_comp_lim`), and this index may be taken to be the opposite of a
  nonempty directed partial order in which every element has finitely many elements below it
  (`TauCeti.Pro.exists_cofinite_directed_nonempty_iso_comp_lim`);
- every morphism of `Ind C` is isomorphic, as an arrow, to the formal colimit of a level map over
  one small filtered index (`CategoryTheory.Ind.exists_nonempty_arrow_mk_iso_ind_lim`).

(Isa02, §3 and Theorem 3.3; KS06, Proposition 6.1.13, by duality.) OAI26lib proves the last
statement through a common presentation of the parallel pair `(f, f)` (IndExact.lean,
hasPresentation_pair).

*Needs:* Tau Ceti `TauCeti.Pro.exists_nonempty_arrow_mk_iso_lim_map`, `TauCeti.Pro.levelArrowIso`,
`TauCeti.Pro.exists_nonempty_iso_comp_lim`, `TauCeti.Pro.exists_cofinite_directed_nonempty_iso_comp_lim`;
Mathlib `CategoryTheory.Ind.exists_nonempty_arrow_mk_iso_ind_lim`.

### 3.2 Reindexing

Let `G : K → I` be a functor between small cofiltered categories and `Y : I → C`. By Tau Ceti,
`TauCeti.Pro.reindex G Y : “lim” Y → “lim” (Y ∘ G)` has projection `π_{G(k)}` at `k`; it is an
isomorphism when `G` is initial (`TauCeti.Pro.isIso_reindex`); for every `k` and every
`u : G(k) → i`, the projection `π_i` composed with its inverse is `c(Y(u)) ∘ π_k`
(`TauCeti.Pro.inv_reindex_π_eq_π_comp_const_map`); and the stage projections of `“lim” Y` form an
initial functor into the category of maps from `“lim” Y` to constant pro-objects
(`TauCeti.Pro.initial_toStructuredArrow`). (Isa02, §2, on reindexing along cofinal functors.)

*Needs:* Tau Ceti `TauCeti.Pro.reindex`, `TauCeti.Pro.isIso_reindex`,
`TauCeti.Pro.inv_reindex_π_eq_π_comp_const_map`, `TauCeti.Pro.initial_toStructuredArrow`.

### 3.3 Monomorphisms, epimorphisms and isomorphisms; the regular criterion

By Tau Ceti: if `F` and `G` are functors from one small cofiltered category to `C` and every
component of `α : F → G` is a monomorphism, respectively an epimorphism, then so is `“lim” α`
(`TauCeti.Pro.mono_lim_map`, `TauCeti.Pro.epi_lim_map`); `f : X → X′` in `Pro C` is an isomorphism
exactly when, for every `A` in `C`, `u ↦ u ∘ f` is a bijection from `Hom(X′, c(A))` to
`Hom(X, c(A))` (`TauCeti.Pro.isIso_iff_bijective_comp_const`); and a morphism of pro-groups is a
monomorphism exactly when it is isomorphic, as an arrow, to the formal limit of a level map with
injective components (`TauCeti.Pro.mono_iff_exists_nonempty_arrow_mk_iso_lim_map_injective`; compare
Isa02, §5, on maps that are essentially levelwise of a given class).

Prove the regular criterion. Let `A` be a regular category (`CategoryTheory.Regular`) with
morphisms in `Type v`.

1. A morphism of `Pro A` is a monomorphism exactly when it is isomorphic, as an arrow, to the formal
   limit of a level map over a small cofiltered index whose components are monomorphisms.
2. A morphism of `Ind A` is a monomorphism exactly when it is isomorphic, as an arrow, to the formal
   colimit of a level map over a small filtered index whose components are monomorphisms.
3. If `Aᵒᵖ` is regular, statements 1 and 2 hold with epimorphisms in place of monomorphisms.
4. For abelian `A` all of these hold (§0.1, `A` and `Aᵒᵖ` being abelian), and for `A = GrpCat.{v}`
   statement 1 is Tau Ceti's criterion for pro-groups above, the monomorphisms of `GrpCat` being the
   injective homomorphisms (`GrpCat.mono_iff_injective`, §0.1).

The route, an outline. "If" is `TauCeti.Pro.mono_lim_map` and the third statement of §3.4. "Only
if" in `Pro A`: by §3.1 the arrow is `“lim” φ` for `φ : F → G` over a small cofiltered `K`; factor
`φ = μ ∘ ε` naturally with `ε_k` the coequalizer of the kernel pair of `φ_k` and `μ_k` a monomorphism
(§0.1). Maps from `“lim” E` to `c(T)` form the filtered colimit of the `Hom(E_k, T)` (§1.2), and
filtered colimits of sets commute with equalizers, so `c(T)` sees `“lim” ε` as the coequalizer of the
formal limits of the kernel-pair projections; every pro-object is a limit of constant ones
(`TauCeti.Pro.mkConeIsLimit`), so `“lim” ε` is that coequalizer in `Pro A`. As `“lim” φ` is a
monomorphism so is `“lim” ε`, a regular epimorphism, hence an isomorphism, and the arrow is
isomorphic to `“lim” μ`. In `Ind A`: `y` preserves finite colimits (IndAndProObjects §6.3, by
duality), so each `y(ε_k)` is the coequalizer of the images of the kernel pair; maps out of
`“colim” E` are compatible families out of its stages, so `“colim” ε` is a coequalizer, and the
same argument applies with the last statement of §3.1. The epimorphism criteria are the
monomorphism criteria for `Aᵒᵖ` translated by IndAndProObjects §§3.2–3.3.

*Needs:* §§0.1, 1.2, 3.1 and 3.4; IndAndProObjects §§1.2, 1.3, 3.2, 3.3, 4.2, 4.3 and 6.3; Tau Ceti
`TauCeti.Pro.mono_lim_map`, `TauCeti.Pro.epi_lim_map`, `TauCeti.Pro.isIso_iff_bijective_comp_const`,
`TauCeti.Pro.mono_iff_exists_nonempty_arrow_mk_iso_lim_map_injective`, `TauCeti.Pro.mkConeIsLimit`;
Mathlib `CategoryTheory.Regular`, `CategoryTheory.Limits.colimitLimitToLimitColimit_isIso`,
`GrpCat.mono_iff_injective`.

**Checks.**

- The criterion speaks of some level representation, not of a given one. In the abelian groups the
  level map from the tower `⋯ → ℤ → ℤ` with zero transition maps to the zero tower has no monomorphic
  component, yet its formal limit is a monomorphism, indeed an isomorphism (§4.1), because the
  formal limit of that tower is a zero object.
- In `GrpCat`, the level map from the constant tower `ℤ` to itself whose components are
  multiplication by `2` has injective components, so its formal limit `c(2)` is a monomorphism by
  the "if" direction. It is not an epimorphism: for the projection `q : ℤ → ℤ/2`,
  `c(q) ∘ c(2) = c(0) = c(0) ∘ c(2)` while `c(q) ≠ c(0)`.

### 3.4 The ind-object duals

For every `C` with morphisms in `Type v`, prove:

- for every `n ≥ 0`, every chain of `n` composable morphisms of `Ind C` is isomorphic, as a chain, to
  the formal colimit of a chain of level maps over one small filtered index, which may be taken to
  be a nonempty directed partial order in which every element has finitely many elements below it;
- for a final functor `G : K → I` between small filtered categories and `F : I → C`, the comparison
  `“colim” (F ∘ G) → “colim” F` is an isomorphism (`CategoryTheory.Functor.Final.colimitIso` for
  `y ∘ F` in `Ind C`);
- if every component of a level map `α : F → G` over a small filtered index is a monomorphism,
  respectively an epimorphism, then so is `“colim” α`;
- `f : X → X′` in `Ind C` is an isomorphism exactly when, for every `A` in `C`, `v ↦ f ∘ v` is a
  bijection from `Hom(y(A), X)` to `Hom(y(A), X′)`.

The route is complete and is by duality from §§3.1–3.2 and from the statements of §3.3 taken from
Tau Ceti, through IndAndProObjects §§3.2–3.3 (compare Isa02, §1, on dualizing to ind-categories):
cofiltered `K` becomes filtered `Kᵒᵖ`, the opposite of a directed order becomes the order, epimorphic
components in `Cᵒᵖ` are monomorphic in `C`, so `TauCeti.Pro.epi_lim_map` gives the monomorphism case
and `TauCeti.Pro.mono_lim_map` the epimorphism case, and `Hom(X̃, c(A))` in `Pro Cᵒᵖ` is
`Hom(y(A), X)` in `Ind C`, precomposition becoming postcomposition with `f`.

*Needs:* §§3.1 and 3.2; IndAndProObjects §§3.2 and 3.3; Tau Ceti `TauCeti.Pro.mono_lim_map`,
`TauCeti.Pro.epi_lim_map`, `TauCeti.Pro.isIso_iff_bijective_comp_const`; Mathlib
`CategoryTheory.Functor.Final.colimitIso`.

**Checks.**

- For `n = 0` the first statement says that every ind-object is a formal colimit over a nonempty
  directed partial order with finite lower sets; for the set `ℕ` as an ind-object of the finite sets
  this is the chain of the subsets `{0, …, n}`.
- The isomorphism test needs all `A`: for `C` the finite sets, the map from the ind-object
  `“colim” {0, …, n}` to `y({0})` is bijective on maps out of `y(∅)` (one map on each side) but not
  on maps out of `y({0})` (countably many against one), and it is not an isomorphism.

### Examples

- For `A` the abelian groups, §3.3 with §0.1 identifies the monomorphisms of `Pro A` with the arrows
  isomorphic to formal limits of injective level maps, and its epimorphisms with the arrows
  isomorphic to formal limits of surjective level maps.

### Dependencies

§3.1 and §3.2 are the libraries'; §3.3 uses §§0.1, 1.2, 3.1 and 3.4 and IndAndProObjects §§1.2, 1.3,
3.2, 3.3, 4.2, 4.3 and 6.3; §3.4 uses §§3.1 and 3.2, the Tau Ceti statements recorded in §3.3, and
IndAndProObjects §§3.2 and 3.3.

## Layer 4: When a level map is an isomorphism

This layer decides when the formal limit of a level map is an isomorphism, by witnesses at each
stage, and develops the calculus of witnesses over an arbitrary index category.

### 4.1 The criterion for formal limits

Let `C` have morphisms in `Type v`, `I` be a small cofiltered category and `α : F → G` a level map of
functors `I → C`. Prove that `“lim” α : “lim” F → “lim” G` is an isomorphism exactly when for every
object `i` of `I` there are an object `j`, a morphism `a : j → i` and a map `r : G_j → F_i` with
`r ∘ α_j = F(a)` and `α_i ∘ r = G(a)`. Nothing is assumed of `C` beyond this, no additivity, and
nothing of `I`, no countability and no order. If `I` has one object and only its identity, the
condition says that `α` is an isomorphism.

The route is complete. Throughout, `π_i ∘ “lim” α = c(α_i) ∘ π_i` (`TauCeti.Pro.lim_map_π`) and
`c(F(u)) ∘ π_j = π_i` for `u : j → i` (`TauCeti.Pro.π_naturality`), and likewise for `G`. Necessity:
let `β` invert `“lim” α`; `TauCeti.Pro.exists_π_comp_const_map_eq` gives `π_i ∘ β = c(r′) ∘ π_j` with
`r′ : G_j → F_i`. From `β ∘ “lim” α = 1`, `π_i = c(r′ ∘ α_j) ∘ π_j`, and
`TauCeti.Pro.π_comp_const_map_eq_iff` with naturality of `α` gives `e : k → j` and `d : k → i` with
`r′ ∘ G(e) ∘ α_k = F(d)`; from `“lim” α ∘ β = 1`, likewise `e′ : k′ → j` and `d′ : k′ → i` with
`α_i ∘ r′ ∘ G(e′) = G(d′)`; cofilteredness gives `s : m → k` and `s′ : m → k′` with `e ∘ s = e′ ∘ s′`
and `d ∘ s = d′ ∘ s′`, and `a = d ∘ s`, `r = r′ ∘ G(e ∘ s)` is a witness at `i`. Sufficiency: choose
witnesses `(j_i, a_i, r_i)` and put `γ_i = c(r_i) ∘ π_{j_i}`; for `u : i → i′` pick `p : k → j_i` and
`q : k → j_{i′}` with `u ∘ a_i ∘ p = a_{i′} ∘ q`, and a witness `(l, b, s)` at `k`; by naturality
`F(u) ∘ r_i ∘ G(p ∘ b) = F(u ∘ a_i ∘ p) ∘ s = r_{i′} ∘ G(q ∘ b)`, so `c(F(u)) ∘ γ_i = γ_{i′}`
(`TauCeti.Pro.π_comp_const_map_eq_iff`); the lift `β` of this cone (`TauCeti.Pro.lift`) satisfies
`π_i ∘ β ∘ “lim” α = c(F(a_i)) ∘ π_{j_i} = π_i` and `π_i ∘ “lim” α ∘ β = c(G(a_i)) ∘ π_{j_i} = π_i`,
and `TauCeti.Pro.hom_ext` concludes. OAI26lib proves the sufficiency (ProIso.lean,
NatTrans.IsProIso.isIso_pro); it proves the case of an abelian target over `ℕᵒᵖ` in
BSD/P3/Replay/Precision.lean (GoodSequence.pro_iso).

*Needs:* §1.2; IndAndProObjects §§3.2 and 3.3; Tau Ceti `TauCeti.Pro.exists_π_comp_const_map_eq`,
`TauCeti.Pro.π_comp_const_map_eq_iff`, `TauCeti.Pro.lift`, `TauCeti.Pro.hom_ext`,
`TauCeti.Pro.lim_map_π`, `TauCeti.Pro.π_naturality`.

**Checks.**

- For `C` the abelian groups and `α` from the tower `⋯ → ℤ → ℤ` with zero transition maps to the
  zero tower, `j = i + 1`, `a` the transition and `r = 0 : 0 → ℤ` form a witness at every `i`:
  `r ∘ α_j = 0 = F(a)` and `α_i ∘ r = 0 = G(a)`. So `“lim” α` is an isomorphism, the tower being zero
  as a pro-object. For the tower with transition maps multiplication by a prime `p`, a witness at `i`
  would need `r : 0 → ℤ` with `r ∘ α_j = pᵐ` for some `m ≥ 0`, impossible; so that formal limit is
  not zero, although the limit of the tower in abelian groups is.
- Both identities are needed. For `α : 0 → G` with `G` the constant tower `ℤ` (identity
  transitions), `r = 0 : ℤ → 0` satisfies `r ∘ α_j = F(a)`, but `α_i ∘ r = 0 ≠ 1 = G(a)`; and
  `“lim” α : 0 → c(ℤ)` is not an isomorphism.
- No additivity is involved. For `C` the sets and `F_n = {k ∈ ℕ : k ≥ n}` with the inclusions, the
  limit of `F` in sets is empty, but `“lim” F → c({0})` is not an isomorphism: a witness would need
  `r : {0} → F_i` with `r ∘ α_j` equal to the inclusion `F_j → F_i`, a non-constant map.

### 4.2 The criterion for formal colimits

Dually, let `I` be small filtered and `α : F → G` a level map of functors `I → C`. Prove that
`“colim” α` is an isomorphism exactly when for every `i` there are `j`, `a : i → j` and
`r : G_i → F_j` with `r ∘ α_i = F(a)` and `α_j ∘ r = G(a)`.

The route is complete: apply §4.1 to the level map `Gᵒᵖ → Fᵒᵖ` of functors `Iᵒᵖ → Cᵒᵖ` formed by the
opposites of the `α_i`, and translate along IndAndProObjects §§3.2–3.3; reversing composition turns
the identities of §4.1 into those above.

*Needs:* §4.1; IndAndProObjects §§3.2 and 3.3.

**Checks.**

- For `C` the abelian groups and the sequence `ℤ → ℤ → ⋯` with zero transition maps, the level map to
  the zero sequence has the witnesses `r = 0 : 0 → ℤ` with `a` the next transition, so its formal
  colimit is zero.

### 4.3 Comparison with Tau Ceti's criteria

Prove the following comparisons; each of the three Tau Ceti criteria treats a related situation, and
none gives §4.1:

- `TauCeti.Pro.isIso_lift_mapCone_iff` decides when the map `c(V) → “lim” F` given by a cone over `F`
  with vertex `V` is an isomorphism; through `TauCeti.Pro.mkConstIso` this is the case of §4.1 for
  the level map from the constant diagram on `V` to `F` given by the legs, in a form with one stage
  (compare Stacks, Definition 22.1, Tag 05PU, essentially constant pro-objects).
- `CategoryTheory.Functor.isIso_mapPro_map_lim_map` gives a sufficient condition only: `Pro Φ` inverts
  `“lim” α` whenever every `Φ(α_i)` is an isomorphism.
- `CategoryTheory.Functor.HasScaledProInverse` is, for a preadditive `C` linear over a semiring `R`
  (every preadditive `C` is linear over `ℕ`, `CategoryTheory.Linear.preadditiveNatLinear`), over any
  index category, the condition of §4.1 with the right sides of both identities multiplied by a
  scalar of `R`; for the scalar `1` it is the witness condition of §4.4. For abelian `C` the
  condition with the scalar `1` holds exactly when the kernel and the cokernel of `α`, formed in the
  category of diagrams, are pro-zero, that is, exactly when `α` lies in
  `CategoryTheory.Functor.proIsomorphisms`. The two-out-of-three property of that class is §4.4(3)
  for abelian `C`, and `CategoryTheory.Functor.HasScaledProInverse.whiskerRight_of_map_smul` is the
  first half of §4.4(2) for preadditive `C` and `E`. These declarations concern diagrams and do not
  mention pro-objects.

The route is complete. With the natural numbers as scalars and the scalar `1`, the definition of
`CategoryTheory.Functor.HasScaledProInverse` is the witness condition. For abelian `C`,
`CategoryTheory.Functor.HasScaledProInverse.isProTorsionBy_kernel` and
`CategoryTheory.Functor.HasScaledProInverse.isProTorsionBy_cokernel` with
`CategoryTheory.Functor.isProTorsionBy_one_iff` give pro-zero kernel and cokernel, and
`CategoryTheory.Functor.hasScaledProInverse_of_isProTorsionBy` with both scalars `1` gives the
converse (`CategoryTheory.Functor.proIsomorphisms_iff`).

*Needs:* §§4.1 and 4.4; Tau Ceti `TauCeti.Pro.isIso_lift_mapCone_iff`, `TauCeti.Pro.mkConstIso`,
`CategoryTheory.Functor.isIso_mapPro_map_lim_map`,
`CategoryTheory.Functor.HasScaledProInverse`, `CategoryTheory.Functor.HasScaledProInverse.whiskerRight_of_map_smul`,
`CategoryTheory.Functor.HasScaledProInverse.isProTorsionBy_kernel`,
`CategoryTheory.Functor.HasScaledProInverse.isProTorsionBy_cokernel`,
`CategoryTheory.Functor.hasScaledProInverse_of_isProTorsionBy`, `CategoryTheory.Functor.isProTorsionBy_one_iff`,
`CategoryTheory.Functor.proIsomorphisms`, `CategoryTheory.Functor.proIsomorphisms_iff`; Mathlib
`CategoryTheory.Linear.preadditiveNatLinear`.

**Checks.**

- The scalar matters: with the scalar `0`, every level map has a scaled pro-inverse (take `r = 0`),
  among them the level map from the tower with transitions multiplication by `p` to the zero tower,
  which has no witnesses (§4.1).
- For `C` the abelian groups, multiplication by `2` on the tower `ℤ/2ⁿ` has the pro-zero kernel
  tower `{0, 2ⁿ⁻¹}` but the constant cokernel tower `ℤ/2`, which is not pro-zero; so it is not a
  pro-isomorphism and, by the comparison, its formal limit is not an isomorphism. On the tower
  `ℤ/3ⁿ` multiplication by `2` is a levelwise isomorphism.

### 4.4 Witnesses over an arbitrary index category

Let `I` and `C` be any categories and `α : F → G` a natural transformation of functors `I → C`. Say
that `α` *has witnesses* if for every `i` there are `j`, `a : j → i` and `r : G_j → F_i` with
`r ∘ α_j = F(a)` and `α_i ∘ r = G(a)`, as in §4.1. Prove:

1. every natural isomorphism has witnesses;
2. if `α` has witnesses, so does `H ∘ α : H ∘ F → H ∘ G` for every functor `H : C → E`; conversely,
   if `H` is fully faithful and `H ∘ α` has witnesses, so does `α`;
3. if `α : F → G` and `β : G → G′` have witnesses, so does `β ∘ α`; if `β ∘ α` and `β` have
   witnesses, so does `α`; if `β ∘ α` and `α` have witnesses, so does `β`;
4. it suffices to have, for every `i`, a left witness `(j, a, r)` with `r ∘ α_j = F(a)` and a right
   witness `(j′, a′, r′)` with `α_i ∘ r′ = G(a′)`, not necessarily the same;
5. if `P : K → I` is a functor such that for every `k` in `K` and every `u : j → P(k)` there are
   `k′`, `b : k′ → k` and `d : P(k′) → j` with `u ∘ d = P(b)`, and `α` has witnesses, then so does
   `α ∘ P : F ∘ P → G ∘ P`;
6. suppose every pair of morphisms `j → i ← j′` of `I` completes to a commutative square with
   morphisms `k → j` and `k → j′`, as when `I` is cofiltered, empty or has pullbacks; if `α` has
   witnesses, then for every object `T` of `C` composition with `α` is a bijection from the cones
   over `F` with vertex `T` to those over `G`, so `F` has a limit exactly when `G` has one, and the
   induced map `lim F → lim G` is then an isomorphism; dually for cocones and colimits, with the
   witnesses of §4.2, when every pair of morphisms with a common source completes to a commutative
   square, as when `I` is filtered or empty;
7. if `C` has morphisms in `Type v`, `I` is as in statement 6, `α` has witnesses, and `c ∘ F` or
   `c ∘ G` has a limit in `Pro C`, then both have limits and the induced map
   `lim(c ∘ F) → lim(c ∘ G)` is an isomorphism; for `I` small cofiltered this is the sufficiency in
   §4.1.

The route is complete. (1): `j = i`, `a = 1`, `r = α_i⁻¹`. (2): apply `H` to both identities;
conversely take preimages and use faithfulness. (3): witnesses `(j, a, r)` of `α` at `i` and
`(k, b, s)` of `β` at `j` give `(k, a ∘ b, r ∘ s)` for `β ∘ α`; if `β ∘ α` and `β` have witnesses,
`(j, a, r)` for `β` at `i` and `(k, b, s)` for `β ∘ α` at `j` give `(k, a ∘ b, F(a) ∘ s ∘ β_k)` for
`α`; if `β ∘ α` and `α` have witnesses, `(j, a, r)` for `β ∘ α` at `i` and `(k, b, s)` for `α` at
`j` give `(k, a ∘ b, α_i ∘ r ∘ G′(b))` for `β`. (4): a left witness `(j, a, r)` at `i` and a right
witness `(k, b, s)` at `j` give `(k, a ∘ b, r ∘ G(b))`. (5): a witness `(j, u, r)` at `P(k)` and
`k′, b, d` as in the hypothesis give `(k′, b, r ∘ G(d))`. (6): for a cone `(s_i)` over `G` and a
witness `(j, a, r)` at `i` put `t_i = r ∘ s_j`; for `u : i → i′` and witnesses `(j, a, r)`,
`(j′, a′, r′)`, complete `u ∘ a` and `a′` to a square `b : k → j`, `b′ : k → j′` and take a witness
`(l, e, ρ)` at `k`; then `r ∘ s_j = F(a ∘ b) ∘ ρ ∘ s_l` and `r′ ∘ s_{j′} = F(a′ ∘ b′) ∘ ρ ∘ s_l`, so
`F(u) ∘ r ∘ s_j = r′ ∘ s_{j′}`: `t_i` does not depend on the witness and `(t_i)` is a cone over `F`;
the two constructions are inverse, as `α_i ∘ r ∘ s_j = G(a) ∘ s_j = s_i` and
`r ∘ α_j ∘ t_j = F(a) ∘ t_j = t_i`. The colimit form is dual. (7): (2) with `H = c`, then (6); for
`I` small cofiltered, `lim(c ∘ F)` is `“lim” F` with its stage projections
(`TauCeti.Pro.mkConeIsLimit`). Statements 1–5 are proved in OAI26lib (ProIso.lean:
NatTrans.IsProIso with of_isIso, whiskerRight, of_whiskerRight, comp, left_of_comp, right_of_comp,
of_left_right and whiskerLeft). OAI26lib proves the case of the limit form of statement 6 in which
`I` is cofiltered or empty and both limits exist, with the conclusion that the induced map of limits
is an isomorphism (isIso_lim), and the case of statement 7 in which `I` is cofiltered or empty and
`Pro C` has all limits of shape `I` (IsProIso.isIso_pro); the rest of statements 6 and 7, the
bijection of cones, the transfer of existence and the colimit form included, rests on the route
above.

*Needs:* §§4.1 and 4.2; Tau Ceti `TauCeti.Pro.mkConeIsLimit`.

**Checks.**

- The square condition in statement 6 cannot be dropped. Let `I` be the cospan `1 → 0 ← 2`, in which
  the pair `1 → 0 ← 2` completes to no square, and let `F`, `G : I → Sets` be `F_1 = {x}`,
  `F_2 = {y}`, `F_0 = {s, t}` with `x ↦ s`, `y ↦ t`, and `G_1 = {x}`, `G_2 = {y}`, `G_0 = {*}`; let
  `α : F → G` be the identity at `1` and `2` and the constant map at `0`. At `1` and `2` the inverses
  are witnesses, and at `0` the map `r : G_1 → F_0`, `x ↦ s`, with `a` the morphism `1 → 0`,
  satisfies `r ∘ α_1 = F(a)` and `α_0 ∘ r = G(a)`. But `lim F`, the pullback of `{x} → {s, t} ← {y}`,
  is empty, while `lim G` has one point.
- For `P : ℕᵒᵖ → ℕᵒᵖ` sending `n` to `2n`, the hypothesis of statement 5 holds (given `u : j → 2k`,
  take `k′ ≥ j` with `d : 2k′ → j`), so witnesses restrict along the even stages.

### Examples

- For `C` the abelian groups, the level map from the shifted tower `ℤ/pⁿ⁺¹` to the tower `ℤ/pⁿ`
  given by reduction has at each `i` the witness `j = i + 1`, `r` the identity of `ℤ/pⁱ⁺¹`, so its
  formal limit is an isomorphism, although no component is one. Multiplication by `p` from `ℤ/pⁿ`
  to `ℤ/pⁿ⁺¹` is, in the other direction, a level map whose cokernel tower is the constant `ℤ/p`,
  and its formal limit is not an isomorphism (§4.3).

### Dependencies

§4.1 uses §1.2 and IndAndProObjects §§3.2 and 3.3; §4.2 uses §4.1 and IndAndProObjects §§3.2 and 3.3;
§4.3 uses §§4.1 and 4.4 and Tau Ceti; §4.4 uses §§4.1 and 4.2.

## Layer 5: Prolongation of functors and natural transformations

A functor `Φ : C → D` induces functors `Pro Φ : Pro C → Pro D`, Tau Ceti's, and `Ind Φ : Ind C → Ind D`,
constructed here, computed levelwise on formal limits and colimits. This layer prolongs natural
transformations, iterates both constructions along finite words, decides when a prolonged level map
is an isomorphism, and compares pro-objects and ind-objects of diagrams with diagrams of pro-objects
and ind-objects over a finite index.

### 5.1 The prolongation `Pro Φ`

Let `Φ : C → D`, both with morphisms in `Type v`. By Tau Ceti, the prolongation
`Pro Φ = CategoryTheory.Functor.mapPro Φ` sends `“lim” Y` to `“lim” (Φ ∘ Y)`, naturally in
`Y : I → C` for `I` small cofiltered (`CategoryTheory.Functor.mapPro_obj`,
`CategoryTheory.Functor.limCompMapProIso`), and `c(X)` to `c(Φ X)`, naturally in `X`
(`CategoryTheory.Functor.constCompMapProIso`); if `g` represents `f` at `(i, j)`, then `Φ(g)`
represents `Pro Φ(f)` at `(i, j)` (`CategoryTheory.Functor.limCompMapProIso_hom_app_π`,
`CategoryTheory.Functor.mapPro_map_limCompMapProIso_hom_app_π`); Pro is compatible with identities
and composites of functors up to natural isomorphism (`CategoryTheory.Functor.mapProIdIso`,
`CategoryTheory.Functor.mapProCompIso`); and `Pro Φ` is faithful if `Φ` is faithful, full if `Φ` is
full and faithful, and fully faithful if `Φ` is (`CategoryTheory.Functor.Faithful.mapPro`,
`CategoryTheory.Functor.Full.mapPro`, `CategoryTheory.Functor.FullyFaithful.mapPro`).

Prove the converses: `Φ` is faithful, respectively full, whenever `Pro Φ` is.

The route is complete: `Pro Φ ∘ c ≅ c ∘ Φ` (`CategoryTheory.Functor.constCompMapProIso`) and `c` is
fully faithful (`TauCeti.Pro.const.fullyFaithful`); faithfulness or fullness of `Pro Φ` passes to
`Pro Φ ∘ c`, because `c` is full and faithful, and then to `c ∘ Φ`: fullness by
`CategoryTheory.Functor.Full.of_iso`, and faithfulness because `c(Φ f) = c(Φ g)` implies
`Pro Φ(c(f)) = Pro Φ(c(g))` by naturality of the isomorphism, hence `c(f) = c(g)` and `f = g`; finally
to `Φ` (`CategoryTheory.Functor.Faithful.of_comp`; `CategoryTheory.Functor.Full.of_comp_faithful`, `c`
being faithful). The statements taken from Tau Ceti are proved in OAI26lib for its prolongation
(Map.lean: Pro.map, constCompMapIso, mapIdIso and mapCompIso; FullyFaithful.lean, the faithfulness
and fullness instances for Pro.map); the converses rest on the route above.

*Needs:* Tau Ceti `CategoryTheory.Functor.mapPro`, `CategoryTheory.Functor.mapPro_obj`,
`CategoryTheory.Functor.constCompMapProIso`, `CategoryTheory.Functor.limCompMapProIso`,
`CategoryTheory.Functor.limCompMapProIso_hom_app_π`,
`CategoryTheory.Functor.mapPro_map_limCompMapProIso_hom_app_π`, `CategoryTheory.Functor.mapProIdIso`,
`CategoryTheory.Functor.mapProCompIso`, `CategoryTheory.Functor.Faithful.mapPro`,
`CategoryTheory.Functor.Full.mapPro`, `CategoryTheory.Functor.FullyFaithful.mapPro`,
`TauCeti.Pro.const.fullyFaithful`; Mathlib `CategoryTheory.Functor.Faithful.of_comp`,
`CategoryTheory.Functor.Full.of_iso`, `CategoryTheory.Functor.Full.of_comp_faithful`.

### 5.2 Prolongation of natural transformations to pro-objects

Let `Φ, Ψ : C → D`, with morphisms in `Type v`, and `α : Φ → Ψ` a natural transformation. Construct
a natural transformation `Pro α : Pro Φ → Pro Ψ`, and prove:

- at `“lim” Y`, read through the levelwise comparisons of §5.1, `Pro α` is the formal limit of the
  components `α_{Y_i} : Φ(Y_i) → Ψ(Y_i)`;
- at `c(X)`, read through the constant comparisons of §5.1, `Pro α` is `c(α_X)`;
- Pro of an identity transformation is the identity, and `Pro(β ∘ α) = Pro β ∘ Pro α` for
  `β : Ψ → Χ`; so Pro of a natural isomorphism is a natural isomorphism
  (`CategoryTheory.Functor.mapIso`);
- for `K : B → C` and `H : D → E`, with `B` and `E` also having morphisms in `Type v`, Pro of the
  whiskerings `α K` and `H α` are the corresponding whiskerings of `Pro α`, read through the
  comparison for composites of §5.1;
- `α ↦ Pro α` is a bijection from the natural transformations `Φ → Ψ` to the natural transformations
  `Pro Φ → Pro Ψ`.

The route, an outline. `Pro Φ(X)` is the formal limit of `Φ` on the chosen diagram of `X`
(`CategoryTheory.Functor.mapPro_obj`); the component of `Pro α` at `X` is the formal limit of the
components of `α` there. Naturality, compatibility with `CategoryTheory.Functor.limCompMapProIso`
and `CategoryTheory.Functor.constCompMapProIso`, functoriality in `α` and whiskering (through
`CategoryTheory.Functor.mapProCompIso`) are checked stagewise with `TauCeti.Pro.hom_ext` and
`CategoryTheory.Functor.mapPro_map_limCompMapProIso_hom_app_π`, reducing to naturality of `α`. The
map `α ↦ Pro α` is injective since `Pro α` at `c(X)` is `c(α_X)` and `c` is faithful. For
`θ : Pro Φ → Pro Ψ`, its component at `c(X)`, through the constant comparisons, is `c(α_X)` for a
unique `α_X` (`TauCeti.Pro.const.fullyFaithful`), and `α` is natural by naturality of `θ` along the
`c(f)`. For `X ≅ “lim” Y` (IndAndProObjects §1.3), naturality along the `π_i` with
`CategoryTheory.Functor.limCompMapProIso_hom_app_π` gives `π_i ∘ θ = c(α_{Y_i}) ∘ π_i`, so
`θ = Pro α` (`TauCeti.Pro.hom_ext`). The construction, its value at `c(X)`, identities and
composition are proved in OAI26lib (Map.lean: Pro.mapNatTrans, mapNatTrans_const, mapNatTrans_id
and mapNatTrans_comp); the levelwise description, whiskering and the bijection rest on the route
above.

*Needs:* §5.1; IndAndProObjects §1.3; Tau Ceti `CategoryTheory.Functor.mapPro_obj`,
`CategoryTheory.Functor.limCompMapProIso`, `CategoryTheory.Functor.limCompMapProIso_hom_app_π`,
`CategoryTheory.Functor.mapPro_map_limCompMapProIso_hom_app_π`, `CategoryTheory.Functor.constCompMapProIso`,
`CategoryTheory.Functor.mapProCompIso`, `TauCeti.Pro.hom_ext`, `TauCeti.Pro.const.fullyFaithful`;
Mathlib `CategoryTheory.Functor.mapIso`.

**Checks.**

- For `C = D` the abelian groups, `Φ = Ψ` the identity and `α` multiplication by `2`, `Pro α` is
  multiplication by `2` on every pro-object, for the structure of §1.6, by the levelwise description
  and the level formula of §1.6. On `“lim” ℤ/3ⁿ` it is an isomorphism, on `“lim” ℤ/2ⁿ` it is not
  (§4.3, second Check); a definition of `Pro α` as the identity on non-constant pro-objects would
  agree with neither.
- For `α` the identity of `Φ`, the first item gives the identity of `Pro Φ`.

### 5.3 The prolongation `Ind Φ` and `Ind α`

Let `Φ : C → D`, both with morphisms in `Type v`. Construct the prolongation `Ind Φ : Ind C → Ind D`
as the functor that corresponds, under the duality equivalences `Ind C ≃ (Pro Cᵒᵖ)ᵒᵖ` and
`Ind D ≃ (Pro Dᵒᵖ)ᵒᵖ` of IndAndProObjects §3.2, to the opposite of `Pro(Φᵒᵖ)`, and for a natural
transformation `α : Φ → Ψ` construct `Ind α : Ind Φ → Ind Ψ` likewise from `Pro(αᵒᵖ)`. Prove:

- natural isomorphisms `Ind Φ ∘ y ≅ y ∘ Φ` and `Ind Φ(“colim” F) ≅ “colim” (Φ ∘ F)`, the latter
  natural in `F : I → C` for `I` small filtered;
- if `g` represents `f` at `(i, j)`, then `Φ(g)` represents `Ind Φ(f)` at `(i, j)`;
- Ind is compatible with identities and composites of functors up to natural isomorphism;
- `Ind Φ` is faithful if `Φ` is faithful, full if `Φ` is full and faithful, and fully faithful if
  `Φ` is; conversely, `Φ` is faithful, respectively full, whenever `Ind Φ` is;
- `Ind α` has the properties dual to those of §5.2: at `“colim” F` it is the formal colimit of the
  `α_{F_i}`, at `y(X)` it is `y(α_X)`, it respects identities, composition and whiskering, and
  `α ↦ Ind α` is a bijection from the natural transformations `Φ → Ψ` to those `Ind Φ → Ind Ψ`.

(KS06, §6.1; compare Stacks, Lemma 26.2, Tag 0FWY, which constructs such an extension when the
representable objects form a small subcategory.)

The route, an outline: by duality from §§5.1–5.2 through IndAndProObjects §§3.2–3.3, the converse
statements using `y` in place of `c` (IndAndProObjects §6.1). The comparison with `y`, the action
on transformations with its value at `y(A)`, identities, composites, the comparisons for identity
and composite functors, and the faithfulness and fullness of `Ind Φ` are proved in OAI26lib
(Map.lean: Ind.map, yonedaCompMapIso, mapNatTrans, mapNatTrans_yoneda, mapNatTrans_id,
mapNatTrans_comp, mapIdIso and mapCompIso; FullyFaithful.lean, the faithfulness and fullness
instances for Ind.map); the rest rests on the route above.

*Needs:* §§5.1 and 5.2; IndAndProObjects §§3.2, 3.3 and 6.1.

**Checks.**

- `Ind Φ` is not `X ↦ y(colim Φ X)`, even when `D` has colimits. For `Φ` the identity of the
  abelian groups and `F` the sequence `ℤ → ℤ → ⋯` along multiplication by `p`, `Ind Φ(“colim” F)` is
  `“colim” F`, which has no nonzero map from `y(ℤ[1/p])` (`colim_j Hom(ℤ[1/p], ℤ) = 0`), whereas
  `y(ℤ[1/p])`, the image under `y` of the colimit in abelian groups, has its identity.
- For `Φ` fully faithful, such as the inclusion of the finitely generated abelian groups into all
  abelian groups, `Ind Φ` is fully faithful.

### 5.4 Prolongation along finite words

For every finite word `W` in Ind and Pro (IndAndProObjects §6.7), construct `W(Φ) : W(C) → W(D)` and,
for `α : Φ → Ψ`, `W(α) : W(Φ) → W(Ψ)`, by iterating §§5.1–5.3, and prove:

- pasting the comparisons of §§5.1 and 5.3 gives natural isomorphisms from `W(Φ)` after the
  embedding `C → W(C)` to the embedding `D → W(D)` after `Φ`;
- `W` sends an identity transformation to the identity and satisfies `W(β ∘ α) = W(β) ∘ W(α)`;
- `W` respects identities and composites of functors up to natural isomorphisms obtained from those
  of §§5.1 and 5.3;
- read through the embedding comparisons, the component of `W(α)` at the image of an object `X` of
  `C` in `W(C)` is the image of `α_X` in `W(D)`.

The cases the family uses are `IP(Φ) = Ind(Pro Φ) : IP(C) → IP(D)` and
`PIP(Φ) = Pro(IP(Φ)) : PIP(C) → PIP(D)`, with `IP(α)` and `PIP(α)`.

The route, an outline: induction on the length of `W`, pasting the comparison squares of §§5.1–5.3.
OAI26lib proves the cases `IP` and `PIP` (BSD/SharedCat/PIP.lean: IP.map, PIP.map, IP.mapNatTrans,
PIP.mapNatTrans, IP.constCompMapIso, PIP.constCompMapIso).

*Needs:* §§5.1, 5.2 and 5.3; IndAndProObjects §6.7.

**Checks.**

- For the empty word, `W(Φ) = Φ` and `W(α) = α`, and the comparison is the identity.
- For the word (Pro, Ind, Pro), `W(Φ) = PIP(Φ)`, and on the image of `X` in `PIP(C)` it is, through
  the comparisons, the image of `Φ(X)` in `PIP(D)`.

### 5.5 When a prolonged level map is an isomorphism

Let `Φ : C → D`, both with morphisms in `Type v`, `I` small cofiltered and `α : F → G` a level map of
functors `I → C`. Prove that `Pro Φ(“lim” α)` is an isomorphism exactly when for every `i` there are
`j`, `a : j → i` and `r : Φ(G_j) → Φ(F_i)` with `r ∘ Φ(α_j) = Φ(F(a))` and
`Φ(α_i) ∘ r = Φ(G(a))`. The sufficient condition of `CategoryTheory.Functor.isIso_mapPro_map_lim_map`,
that every `Φ(α_i)` be an isomorphism, is the case `j = i`, `a` the identity and `r` the inverse of
`Φ(α_i)`. Dually, for `I` small filtered, `Ind Φ(“colim” α)` is an isomorphism exactly when for every
`i` there are `j`, `a : i → j` and `r : Φ(G_i) → Φ(F_j)` with `r ∘ Φ(α_i) = Φ(F(a))` and
`Φ(α_j) ∘ r = Φ(G(a))`.

The route, an outline: `CategoryTheory.Functor.limCompMapProIso`, natural in the diagram,
identifies `Pro Φ(“lim” α)` with `“lim” (Φ ∘ α)`; apply §4.1 to `Φ ∘ α`. The ind-object form uses
§5.3 and §4.2. OAI26lib proves the sufficiency, applied to `Φ ∘ α` (ProIso.lean,
IsProIso.isIso_pro).

*Needs:* §§4.1, 4.2, 5.1 and 5.3; Tau Ceti `CategoryTheory.Functor.limCompMapProIso`,
`CategoryTheory.Functor.isIso_mapPro_map_lim_map`.

**Checks.**

- The criterion is strictly weaker than levelwise invertibility. For `C = D` the abelian groups,
  `Φ = − ⊗ ℤ/p` and `α` from the tower `⋯ → ℤ → ℤ` with transitions multiplication by `p` to the zero
  tower, no `Φ(α_i) : ℤ/p → 0` is an isomorphism, but `Φ(F(a)) = pᵐ ⊗ 1 = 0` for every transition of
  length `m ≥ 1`, so `r = 0` is a witness at each `i` and `Pro Φ(“lim” α)` is an isomorphism; `“lim” α`
  itself is not (§4.1, first Check).

### 5.6 Finite diagrams of pro-objects and of ind-objects

Let `K` be a small category with finitely many objects and morphisms; smallness makes the
functors `K → C` a category with morphisms in `Type v`, so that its pro-objects and ind-objects are
defined. The evaluation functors
`Fun(K, C) → C` and the transformations between them induced by the morphisms of `K` prolong, by
§§5.1–5.2, to a functor `Pro(Fun(K, C)) → Fun(K, Pro C)`, which sends the formal limit of
`W : I → Fun(K, C)` to `k ↦ “lim”_i W_i(k)`, and by §5.3 to a functor
`Ind(Fun(K, C)) → Fun(K, Ind C)`. Prove:

1. both functors are fully faithful (Isa02, Remark 3.5);
2. if the objects of `K` can be listed as `k_1, …, k_n` so that every non-identity morphism goes
   from some `k_p` to some `k_q` with `p < q`, both functors are equivalences: every diagram
   `K → Pro C` is, up to isomorphism, the levelwise formal limit of a functor `I → Fun(K, C)` over
   one small cofiltered `I`, and dually for `Ind C` (Isa02, Theorem 3.1). Such `K` include the
   chains of §3.1, parallel pairs (`CategoryTheory.nonempty_indParallelPairPresentation`), spans,
   cospans, commutative squares and finite partial orders;
3. both functors are equivalences whenever `K` is finite and loopless, that is, has no non-identity
   endomorphism (Isa02, Theorem 3.1).

The route, an outline. Natural transformations between levelwise formal limits form a finite limit
of the sets `Hom(“lim”_i W_i(k), “lim”_j W′_j(k′))`, which is `lim_j colim_i Hom(W_i, W′_j)` by §1.1,
finite limits commuting with filtered colimits of sets. Essential surjectivity under the hypothesis
of statement 2 by induction on `n`: let `K′` be the full subcategory on `k_1, …, k_{n−1}`, `X`
restricted to `K′` the levelwise formal limit of `W′` over `I′`, and `X(k_n) ≅ “lim” Z` over `J`; let
`I` be the category of tuples `(i, j, (g_a))` with `g_a : W′_i(k) → Z_j` representing `X(a)` at
`(i, j)` for each non-identity `a : k → k_n` and `g_a ∘ W′_i(b) = g_{a ∘ b}` for `b` in `K′`; as for
`TauCeti.Pro.levelArrowIso`, `K` being finite, `I` is small cofiltered with initial projections to
`I′` and `J`, and `W′_i`, `Z_j`, `g_a` give a functor `I → Fun(K, C)` whose levelwise formal limit is
`X`, by §3.2. The ind-object form is dual (IndAndProObjects §§3.2–3.3). For statement 3, a finite
loopless category is equivalent to one satisfying the hypothesis of statement 2 (in a skeleton, the
relation "there is a morphism from `k` to `k′`" is a partial order, since a morphism `k → k′` with
one back to `k` composes to identities, and any linear extension lists the objects), and both
functors are compatible with equivalences of `K`, which induce equivalences of the categories of
pro-objects and ind-objects of diagrams (IndAndProObjects §2.3).

*Needs:* §§1.1, 3.1, 3.2, 5.1, 5.2 and 5.3; IndAndProObjects §§2.3, 3.2 and 3.3; Tau Ceti
`TauCeti.Pro.levelArrowIso`; Mathlib `CategoryTheory.Limits.colimitLimitToLimitColimit_isIso`,
`CategoryTheory.nonempty_indParallelPairPresentation`.

**Checks.**

- Finiteness is needed in statement 1. For `K` the discrete category on `ℕ`, `C` the sets and
  `W : ℕᵒᵖ → Fun(K, C)` with `W_m(n) = {0}` for `n < m` and `{0, 1}` for `n ≥ m`, along the
  inclusions, each `“lim”_m W_m(n)` is `c({0})`, so `Hom` in `Fun(K, Pro C)` from the image of
  `“lim” W` to the constant family `c({0, 1})` is the set of sequences in `{0, 1}`. Consider the two
  maps from `“lim” W` to the constant pro-object on the constant family `{0, 1}` represented at the
  stage `0` by the families whose components all fix `0` and send `1` to `0`, respectively to `1`.
  At every stage `m` their restrictions still differ, in each component `n ≥ m`, so the maps are
  distinct; their images agree, every component being the map `c({0}) → c({0, 1})` that picks `0`.
  So the functor is not faithful.
- For `K` the arrow category `0 → 1`, statement 2 is the level representation of a single morphism
  of §3.1.
- The category with two objects and an isomorphism between them is loopless but admits no ordering
  as in statement 2; statement 3 covers it, and indeed both sides are then equivalent to `Pro C`,
  respectively `Ind C`.

### Examples

- For `C` the sets and `Φ` the functor taking a set to its free abelian group, §5.1 gives the
  pro-abelian group `Pro Φ(“lim” Y)` of levelwise free abelian groups, and §5.2 the map
  `Pro Φ → Pro Φ` induced by any natural endomorphism of `Φ`.
- For `Φ` the forgetful functor from abelian groups to sets, §5.5 shows that `Pro Φ` inverts the
  formal limit of the level map from the tower with zero transition maps to the zero tower.

### Dependencies

§5.1 is Tau Ceti's with its converse; §5.2 uses §5.1 and IndAndProObjects §1.3; §5.3 uses §§5.1–5.2
and IndAndProObjects §§3.2, 3.3 and 6.1; §5.4 uses §§5.1–5.3 and IndAndProObjects §6.7; §5.5 uses
§§4.1, 4.2, 5.1 and 5.3; §5.6 uses §§1.1, 3.1, 3.2 and 5.1–5.3 and IndAndProObjects §§2.3, 3.2 and
3.3.

## Layer 6: Exactness of prolongations and prolongation of adjunctions

Here `C` and `D` have morphisms in `Type v`, and `Ind Φ` and `Pro Φ` are the prolongations of
`Φ : C → D` of Layer 5.

### 6.1 Filtered colimits and cofiltered limits

For every `Φ : C → D`, prove that `Ind Φ` preserves colimits of every filtered essentially small
shape, in particular of every small filtered shape, and that `Pro Φ` preserves limits of every
cofiltered essentially small shape.

The route, an outline in three steps. First, for `X : J → Ind C` with `J` small filtered, the
colimit is computed in presheaves (the anonymous instance of
`Mathlib/CategoryTheory/Limits/Indization/Category.lean` at line 132); by §3.4 it suffices that for
each `A` in `D` the map `colim_j Hom(y(A), Ind Φ(X_j)) → Hom(y(A), Ind Φ(colim X))` is bijective, the
left side being that colimit since `y(A)` is compact (§1.4). Second, for `P` with presentation `F`,
`Hom(y(A), Ind Φ(P)) ≅ colim_k Hom(A, Φ F_k)` (§§5.3 and 1.4); the presentation is final in the
representables over `P` (the anonymous instance of
`Mathlib/CategoryTheory/Limits/Indization/IndObject.lean` at line 115;
`CategoryTheory.Limits.isIndObject_iff`), so `CategoryTheory.Functor.Final.colimitIso` rewrites this as
the colimit over that category of `Hom(A, Φ B)`; the bijection sends the class of `h : A → Φ B` at
`x : y(B) → P` to `Ind Φ(x) ∘ y(h)`, through `Ind Φ(y(B)) ≅ y(Φ B)`, so it is natural in `P`. Third,
maps from that colimit to a set `S` are families `t_x : Hom(A, Φ B) → S` with
`t_{P(g) x}(h) = t_x(Φ(g) ∘ h)`; for `P = colim X_j`, `P(B) = colim X_j(B)` by the first step, so such
families for `P` are compatible systems of families for the `X_j`; both sides of the first step
therefore have the same maps to every set, compatibly with the canonical map, which is bijective.
`Pro Φ` follows by duality through IndAndProObjects Layer 3 and §5.3. For essentially small shapes,
pass to a small model (`CategoryTheory.equivSmallModel`, `CategoryTheory.IsFiltered.of_equivalence`)
and transport (`CategoryTheory.Limits.preservesColimitsOfShape_of_equiv`,
`CategoryTheory.Limits.preservesLimitsOfShape_of_equiv`). Proved in OAI26lib for the prolongations as
Kan extensions (Map.lean, the filtered-colimit and cofiltered-limit instances for Ind.map and
Pro.map; Presentation.lean, the instances for essentially small shapes).

*Needs:* §§1.4, 3.4 and 5.3; IndAndProObjects §§3.1, 3.2 and 3.3; Mathlib the anonymous instance of
`Mathlib/CategoryTheory/Limits/Indization/Category.lean` at line 132, the anonymous instance of
`Mathlib/CategoryTheory/Limits/Indization/IndObject.lean` at line 115,
`CategoryTheory.Limits.isIndObject_iff`, `CategoryTheory.Functor.Final.colimitIso`,
`CategoryTheory.equivSmallModel`, `CategoryTheory.IsFiltered.of_equivalence`,
`CategoryTheory.Limits.preservesColimitsOfShape_of_equiv`,
`CategoryTheory.Limits.preservesLimitsOfShape_of_equiv`.

**Checks.**

- The statement is about filtered shapes only. For `Φ` the forgetful functor from abelian groups to
  sets, `Ind Φ(y(0)) ≅ y({0})`, which is not initial in `Ind` of the sets, so `Ind Φ` does not
  preserve the initial object, a colimit of the empty shape.

### 6.2 Finite limits, finite colimits, additivity and exactness

Prove:

- if `C` has finite limits and `Φ` preserves them, then `Ind Φ` and `Pro Φ` preserve finite limits;
  `D` need not have finite limits;
- if `C` has finite colimits and `Φ` preserves them, then `Ind Φ` and `Pro Φ` preserve finite
  colimits;
- if `C` and `D` are preadditive and `Φ` is additive, then `Ind Φ` and `Pro Φ` are additive for the
  structures of §1.6;
- if `C` and `D` are abelian and `Φ` is exact, then `Ind Φ` and `Pro Φ` are exact functors between
  abelian categories (IndAndProObjects §§4.2 and 4.3);
- consequently, if `C` has finite colimits and `Φ` preserves them, `Ind Φ` preserves all small
  colimits, and if `C` has finite limits and `Φ` preserves them, `Pro Φ` preserves all small limits.

The route, an outline in four steps. First, a common index: finitely many ind-objects presented over
`I_s` are formal colimits over the filtered product of the `I_s`, each evaluation from the product
being final (induction on the number of factors, `CategoryTheory.IsFiltered.final_fst`,
`CategoryTheory.IsFiltered.final_snd`, composites of final functors), so
`CategoryTheory.Functor.Final.colimitIso` applies; and a parallel pair `f, g : X → Y` is the formal
colimit of a parallel pair of level maps over one small filtered index
(`CategoryTheory.nonempty_indParallelPairPresentation`,
`CategoryTheory.IndParallelPairPresentation.parallelPairIsoParallelPairCompIndYoneda`). Second, the
formal colimit over a fixed index preserves the finite limits that `C` has (the anonymous instance of
`Mathlib/CategoryTheory/Limits/Indization/Category.lean` at line 236), and `Ind Φ` commutes with
formal colimits naturally in the diagram (§5.3), so `Ind Φ` carries finite products and equalizers to
formal colimits of their levelwise images, which are again finite products and equalizers; without
finite limits in `D`, run the proof of that instance in presheaves, into which `Ind D` embeds fully
faithfully, reflecting limits. Third,
`CategoryTheory.Limits.preservesFiniteLimits_of_preservesEqualizers_and_finiteProducts` concludes;
finite colimits likewise, with the anonymous instance at line 243 of the same file, finite coproducts
and coequalizers, and
`CategoryTheory.Limits.preservesFiniteColimits_of_preservesCoequalizers_and_finiteCoproducts`; without
finite colimits in `D`, maps out of a formal colimit are compatible families out of its stages and `y`
preserves the levelwise colimits (IndAndProObjects §6.1). `Pro Φ` follows by duality; exactness from
both halves and IndAndProObjects Layer 4. Additivity: for `f, f′ : X → X′` in `Ind C`, the maps
`Ind Φ(a)`, `a : y(A) → X`, are jointly epimorphic by §6.1 and composition is bilinear, so take
`X = y(A)`; by §1.4 and filteredness `f = ι_j ∘ y(h)` and `f′ = ι_j ∘ y(h′)` at one stage `j` of
`X′ ≅ “colim” G`, so `f + f′ = ι_j ∘ y(h + h′)` (§1.6), and `Ind Φ ∘ y ≅ y ∘ Φ` is additive (§§5.3
and 1.6); `Pro Φ` by duality. Fourth, all small colimits: `Ind C` has finite colimits and small
filtered colimits (IndAndProObjects §1.4), `Ind Φ` preserves both (the third step and §6.1), and §6.4
with `w = v` applies; `Pro Φ` by the dual half of §6.4. OAI26lib proves the case of the
preservation of finite limits, respectively finite colimits, in which `D` also has finite limits,
respectively finite colimits (IndExact.lean, the preservation instances for Ind.map and Pro.map),
and the case of the consequence for all small colimits and limits in which `D` also has finite
colimits, respectively finite limits (All.lean, the PreservesColimits instance for Ind.map and the
PreservesLimits instance for Pro.map), with its restriction to shapes in `Type 0` (All.lean, the
instances of priority 50); it proves the case of additivity for abelian `C` and `D` (IndExact.lean,
the additivity instances for Ind.map and Pro.map). The rest of the statement rests on the route
above.

*Needs:* §§1.4, 1.6, 5.3, 6.1 and 6.4; IndAndProObjects §§1.4, 3.2, 3.3, 4.2, 4.3 and 6.1; Mathlib
the anonymous instances of `Mathlib/CategoryTheory/Limits/Indization/Category.lean` at lines 236 and
243, `CategoryTheory.IsFiltered.final_fst`, `CategoryTheory.IsFiltered.final_snd`,
`CategoryTheory.Functor.Final.colimitIso`, `CategoryTheory.nonempty_indParallelPairPresentation`,
`CategoryTheory.IndParallelPairPresentation.parallelPairIsoParallelPairCompIndYoneda`,
`CategoryTheory.Limits.preservesFiniteLimits_of_preservesEqualizers_and_finiteProducts`,
`CategoryTheory.Limits.preservesFiniteColimits_of_preservesCoequalizers_and_finiteCoproducts`.

**Checks.**

- The hypothesis on `Φ` is needed. For `C = D` the abelian groups and `Φ = − ⊗ ℤ/2`, which does not
  preserve the kernel of multiplication by `2` on `ℤ`, `y` of that monomorphism is a monomorphism of
  `Ind C` (IndAndProObjects §6.4), while `Ind Φ` sends it, through `Ind Φ ∘ y ≅ y ∘ Φ`, to `y` of the
  zero map `ℤ/2 → ℤ/2`, which is not a monomorphism.

### 6.3 Prolongation of adjunctions

Let `F : C → D` be left adjoint to `G : D → C`. Prove that `Pro F` is left adjoint to `Pro G` and
`Ind F` left adjoint to `Ind G`, the unit and the counit in each case being the prolongations (§§5.2
and 5.3) of those of `F ⊣ G`, composed with the comparisons for identities and composites;
consequently `Pro F` and `Ind F` preserve every colimit that exists, and `Pro G` and `Ind G` every
limit that exists.

The route, an outline. Prolong the unit and the counit (§§5.2–5.3), corrected by
`CategoryTheory.Functor.mapProIdIso` and `CategoryTheory.Functor.mapProCompIso`; the triangle
identities of `F ⊣ G` transfer by the functoriality of `α ↦ Pro α` and its compatibility with
whiskering and with the comparison for composites (§5.2), and `CategoryTheory.Adjunction.mkOfUnitCounit`
assembles the adjunction; `Ind` is dual. `CategoryTheory.Adjunction.leftAdjoint_preservesColimits`
and `CategoryTheory.Adjunction.rightAdjoint_preservesLimits` give the consequence.

*Needs:* §§5.2 and 5.3; Tau Ceti `CategoryTheory.Functor.mapProIdIso`,
`CategoryTheory.Functor.mapProCompIso`; Mathlib `CategoryTheory.Adjunction.mkOfUnitCounit`,
`CategoryTheory.Adjunction.leftAdjoint_preservesColimits`,
`CategoryTheory.Adjunction.rightAdjoint_preservesLimits`.

**Checks.**

- For the free abelian group functor left adjoint to the forgetful functor from abelian groups to
  sets, the unit of the prolonged adjunction at `c(S)` is `c` of the inclusion of `S` into the free
  abelian group on `S`, by the second item of §5.2; so `Pro` of the forgetful functor preserves all
  limits of pro-abelian groups that exist.

### 6.4 From finite and filtered colimits to all colimits

Let `F : C → D` be any functor, with `C` and `D` in any universes, and `(A_x)` a family of objects of
`C` indexed by a type `α` in `Type w`. Prove:

- if for every finite subset `s` of `α` the coproduct of the `A_x`, `x ∈ s`, exists in `C` and is
  preserved by `F`, and the colimit of these coproducts over the directed set of finite subsets of
  `α` exists in `C` and is preserved by `F`, then this colimit is a coproduct of the family, and `F`
  preserves it;
- consequently, if `C` has finite colimits and `F` preserves finite colimits and every colimit of a
  filtered shape in `Type w` that exists in `C`, then `F` preserves every colimit of a shape in
  `Type w` that exists in `C`; `C` need not have filtered colimits;
- dually, if `C` has finite limits and `F` preserves finite limits and every limit of a cofiltered
  shape in `Type w` that exists in `C`, then `F` preserves every limit of a shape in `Type w` that
  exists in `C`.

"Preserves every colimit that exists" is Mathlib's notion of preservation
(`CategoryTheory.Limits.PreservesColimitsOfSize`), which asks nothing when no colimit exists.

The route, an outline. The colimit over finite `s` of the partial coproducts, with legs through the
singletons, is a coproduct: the argument of
`CategoryTheory.Limits.CoproductsFromFiniteFiltered.liftToFinsetColimitCocone` uses only these
colimits; `F` carries the partial coproducts and the colimit to such colimits, so the same argument
in `D` applies. For the consequence, let `X : K → C` have a colimit, `K` in `Type w`; for a finite set
`S` of objects and morphisms of `K` closed under sources and targets, let `Q_S` be the coequalizer of
the two maps from the coproduct of the `X(source)` over the morphisms of `S` to the coproduct of the
`X(k)` over the objects of `S`; cocones over the directed diagram of the `Q_S` are cocones over `X`,
so `colim X` is a colimit of that diagram, and `F`, preserving it and each `Q_S`, preserves
`colim X`. The dual is the same argument in `Cᵒᵖ`. When `C` has all colimits of filtered shapes in
`Type w`, `CategoryTheory.Limits.preservesColimits_of_preservesCoequalizers_and_coproducts` with the
first statement is a shorter route, and dually
`CategoryTheory.Limits.preservesLimits_of_preservesEqualizers_and_products`. OAI26lib proves the
case of the second statement in which `C` has all colimits of filtered shapes in `Type w`, and the
case of the third in which `C` has all limits of cofiltered shapes in `Type w` (All.lean,
preservesColimits_of_finite_and_filtered and preservesLimits_of_finite_and_cofiltered), and the case
of the first statement in which `C` has finite coproducts and filtered colimits of shapes in
`Type w` and `F` preserves them (All.lean, preservesCoproducts_of_finite_and_filtered); the rest of
the three statements rests on the route above.

*Needs:* Mathlib `CategoryTheory.Limits.CoproductsFromFiniteFiltered.liftToFinsetColimitCocone`,
`CategoryTheory.Limits.PreservesColimitsOfSize`,
`CategoryTheory.Limits.preservesColimits_of_preservesCoequalizers_and_coproducts`,
`CategoryTheory.Limits.preservesLimits_of_preservesEqualizers_and_products`.

**Checks.**

- For `C` the finite sets and `F` the inclusion into sets: `C` has finite colimits, which `F`
  preserves, and `F` preserves every filtered colimit that exists in `C` (if the colimit in sets of a
  filtered diagram of finite sets is finite it is also the colimit in `C`; if it is infinite, no
  colimit exists in `C`, since its maps to `{0, 1}` would be too many); so `F` preserves every colimit
  that exists in `C`, although `C` has no colimit of the chain `{0} ⊂ {0, 1} ⊂ ⋯`.
- For the empty family the first statement says that the colimit over `{∅}` of the empty coproduct,
  an initial object, is an initial object.

### Examples

- For `C` and `D` abelian and `Φ` exact, such as the functor `− ⊗ ℚ` on abelian groups, §6.2 makes
  `Ind Φ` and `Pro Φ` exact, and §6.1 lets `Ind Φ` commute with filtered colimits of ind-objects.

### Dependencies

§6.1 uses §§1.4, 3.4 and 5.3 and IndAndProObjects §§3.1–3.3; §6.2 uses §§1.4, 1.6, 5.3, 6.1 and 6.4
and IndAndProObjects §§1.4, 3.2, 3.3, 4.2, 4.3 and 6.1; §6.3 uses §§5.2 and 5.3; §6.4 uses only
Mathlib.

## Downstream consumers

- IndAndProObjectsPartIII, the sequel that treats realization, the universal property of `Ind C`
  and the abelian refinements, uses §§1.2, 1.3, 1.4 and 1.6 (maps to constants, the Hom formulas,
  compactness, the additive structure), §§5.1–5.3 and Layer 5 (the prolongations), and §§6.1, 6.2
  and 6.4 (their exactness). It also proves that the prolongations built as Kan extensions in the
  formal development OAI26lib agree with those of Layer 5, the comparison that the Conventions use
  to read that development's statements.
- In the family of the end goal: ArithmeticSectionsAndRefinableOperators uses Layer 4 (the
  isomorphism criterion for level maps); BandsAndRealizationOfWideSystemsPartIII uses Layer 2 (the
  ind-pro Hom formula with composition); CellCochainsAndColouredContractionsPartIII uses Layer 5 (the
  prolongation of functors and transformations); FormalFacesAndTheTowerTestOnPinnedSections uses
  Layer 1 (the Hom formulas); LocalComparisonAndStableLengthsPartIII uses Layer 6 (exactness of
  prolongations). CompactResiduesAndPortConstancyPartV, RectangleLawsAndFilteredStarSystemsPartV and
  ResidueRecurrenceAndMarkedQuotients also use this Part.

## Scope and ownership

This roadmap owns the following statements, above: that abelian categories and groups are regular,
with the functorial image factorization of a regular category (§0.1); the Hom formula for
ind-objects (§1.3); compactness of `y(A)` and cocompactness of `c(A)` for essentially small shapes,
and the description of the finitely presentable ind-objects of an idempotent complete category
(§1.4); composition and cancellation at a stage (§1.5); the additive structure of `Pro C` and
`Ind C` for every preadditive `C`, with its comparison with IndAndProObjects Layer 4 (§1.6); the
morphisms of ind-pro objects (Layer 2); the regular criterion for monomorphisms and epimorphisms
(§3.3) and the ind-object duals of Tau Ceti's level representations, reindexing and criteria
(§3.4); the isomorphism criterion for level maps, its comparison with Tau Ceti's criteria and the
calculus of witnesses (Layer 4); the converse of §5.1, the prolongation of natural transformations,
the prolongation `Ind Φ`, the iterates along words, the criterion for prolonged level maps and the
comparison for finite diagrams (§5.1 in part, §§5.2–5.6); and the exactness of the prolongations,
the prolongation of adjunctions and the passage from finite and filtered colimits to all colimits
(Layer 6). §0.1 and §6.4 are general category theory that this roadmap needs at the stated
generality; §0.1 belongs with the regular categories of BicategoriesOfRelations Layer 4.

Already in the library, and cited rather than restated: the Hom formula for pro-objects and the maps
to and from constant pro-objects (Tau Ceti, §§1.1–1.2); level representations and reindexing (Tau
Ceti and Mathlib, §§3.1–3.2); the levelwise criteria for monomorphisms and epimorphisms, the
isomorphism test on constant targets and the monomorphism criterion for pro-groups (Tau Ceti, §3.3);
the finitely presentable objects of `Ind C` as retracts of representables (Tau Ceti, §1.4); and the
prolongation `Pro Φ` with its comparisons, its functoriality and its faithfulness and fullness (Tau
Ceti, §5.1). AdicSpacesPartII §R0.19.9 plans the pro-category with its Hom formula and
AdicSpacesPartII §R0.19.11 the monomorphisms of pro-groups; Tau Ceti realises both, and this roadmap
uses them through those declarations.

Left to others: the carriers, the duality, the abelian structure, exact filtered colimits and
cofiltered limits and the embeddings `y` and `c` along finite words are IndAndProObjects'; its §6.6,
the additivity of `y` and `c` for Mathlib's structure on a small preadditive category, is the special
case of §1.6 for that structure, and its sum formula in §4.2 is the abelian case of the level-map
additivity of §1.6. Realization, the universal property of `Ind C` and the abelian refinements are
treated in IndAndProObjectsPartIII. This roadmap does not treat ∞-categorical or stable ind- and
pro-categories.

## Exact supplier contracts

### From Mathlib

- The ind-category and its presentations: `CategoryTheory.Ind`, `CategoryTheory.Ind.yoneda`,
  `CategoryTheory.Ind.lim`, `CategoryTheory.Ind.exists_nonempty_arrow_mk_iso_ind_lim`,
  `CategoryTheory.Limits.isIndObject_iff`, `CategoryTheory.nonempty_indParallelPairPresentation`,
  `CategoryTheory.IndParallelPairPresentation.parallelPairIsoParallelPairCompIndYoneda`,
  `CategoryTheory.Limits.colimitYonedaHomIsoLimitOp`, and the anonymous instances of
  `Mathlib/CategoryTheory/Limits/Indization/Category.lean` at line 132 (the inclusion into
  presheaves creates colimits of small filtered shapes) and lines 236 and 243 (the formal colimit
  over a fixed small filtered index preserves the finite limits and finite colimits that `C` has), and
  of `Mathlib/CategoryTheory/Limits/Indization/IndObject.lean` at line 115 (a presentation is final
  in the representables over the presented presheaf). Assumed: the statements at the pin, for `C`
  with morphisms in `Type v` and objects in any universe.
- Regular categories: `CategoryTheory.Regular`, `CategoryTheory.Regular.strongEpiMonoFactorisation`,
  `CategoryTheory.MorphismProperty.regularEpi`, `CategoryTheory.Limits.IsKernelPair`,
  `CategoryTheory.regularEpiCategoryOfNormalEpiCategory`, `CategoryTheory.Abelian.hasFiniteLimits`,
  `CategoryTheory.Abelian.hasFiniteColimits`, `CategoryTheory.Abelian.epi_pullback_of_epi_f`;
  §0.1 supplies instances of `CategoryTheory.Regular` for abelian categories and for groups.
- Groups: `GrpCat.hasLimits`, `GrpCat.forget_preservesLimits`, `GrpCat.epi_iff_surjective`,
  `GrpCat.mono_iff_injective`, `QuotientGroup.mk'`, `QuotientGroup.lift`, `QuotientGroup.kerLift`,
  `QuotientGroup.kerLift_injective`, `AddCommGrpCat.forget_preservesLimits`,
  `CommGrpCat.FilteredColimits.forget_preservesFilteredColimits`.
- Idempotents and compactness: `CategoryTheory.IsIdempotentComplete`,
  `CategoryTheory.Idempotents.isIdempotentComplete_of_abelian`,
  `CategoryTheory.Limits.exists_hom_of_preservesColimit_coyoneda`,
  `CategoryTheory.Limits.exists_eq_of_preservesColimit_coyoneda`.
- Preadditive structures: `CategoryTheory.Limits.HasFiniteBiproducts.of_hasFiniteCoproducts`,
  `CategoryTheory.Limits.HasFiniteBiproducts.of_hasFiniteProducts`,
  `CategoryTheory.Limits.HasZeroMorphisms.ext`, `CategoryTheory.subsingleton_preadditive_of_hasBinaryBiproducts`,
  `CategoryTheory.Linear.preadditiveNatLinear`.
- Sizes and shapes: `CategoryTheory.EssentiallySmall`, `CategoryTheory.equivSmallModel`,
  `CategoryTheory.IsFiltered.of_equivalence`, `CategoryTheory.IsFiltered.final_fst`,
  `CategoryTheory.IsFiltered.final_snd`, `CategoryTheory.Functor.Final.colimitIso`,
  `CategoryTheory.Limits.preservesColimitsOfShape_of_equiv` (generated by `to_dual` from
  `CategoryTheory.Limits.preservesLimitsOfShape_of_equiv`),
  `CategoryTheory.Limits.preservesLimitsOfShape_of_equiv`.
- Limits of types: `CategoryTheory.Limits.Types.FilteredColimit.isColimit_eq_iff'`,
  `CategoryTheory.Limits.Types.limit_ext`, `CategoryTheory.Limits.colimitLimitToLimitColimit_isIso`
  (filtered colimits of sets commute with finite limits).
- Preservation criteria and adjunctions:
  `CategoryTheory.Limits.preservesFiniteLimits_of_preservesEqualizers_and_finiteProducts`,
  `CategoryTheory.Limits.preservesFiniteColimits_of_preservesCoequalizers_and_finiteCoproducts`,
  `CategoryTheory.Limits.preservesColimits_of_preservesCoequalizers_and_coproducts`,
  `CategoryTheory.Limits.preservesLimits_of_preservesEqualizers_and_products`,
  `CategoryTheory.Limits.CoproductsFromFiniteFiltered.liftToFinsetColimitCocone`,
  `CategoryTheory.Limits.PreservesColimitsOfSize`, `CategoryTheory.Adjunction.mkOfUnitCounit`,
  `CategoryTheory.Adjunction.leftAdjoint_preservesColimits`,
  `CategoryTheory.Adjunction.rightAdjoint_preservesLimits`.
- Functors: `CategoryTheory.Functor.mapIso`, `CategoryTheory.Functor.Faithful.of_comp`,
  `CategoryTheory.Functor.Full.of_iso`, `CategoryTheory.Functor.Full.of_comp_faithful`.

### From Tau Ceti

- `TauCeti/CategoryTheory/Pro/Basic.lean`: `TauCeti.Pro`, `TauCeti.Pro.const`,
  `TauCeti.Pro.const.fullyFaithful`, `TauCeti.Pro.mk`, `TauCeti.Pro.lim`, `TauCeti.Pro.π`,
  `TauCeti.Pro.π_naturality`, `TauCeti.Pro.mkConeIsLimit`, `TauCeti.Pro.lift`, `TauCeti.Pro.hom_ext`,
  `TauCeti.Pro.lim_map_π`, `TauCeti.Pro.mkConstIso`, `TauCeti.Pro.exists_nonempty_iso_mk`.
- `TauCeti/CategoryTheory/Pro/Hom.lean`: `TauCeti.Pro.homStage`,
  `TauCeti.Pro.homStageMap_app_app_apply`, `TauCeti.Pro.exists_π_comp_const_map_eq`,
  `TauCeti.Pro.π_comp_const_map_eq_iff`, `TauCeti.Pro.π_comp_const_map_map_eq_iff`,
  `TauCeti.Pro.homConstEquiv`, `TauCeti.Pro.homEquiv`, `TauCeti.Pro.homEquiv_π_apply_eq_ι_iff`,
  `TauCeti.Pro.homEquiv_naturality`, `TauCeti.Pro.isIso_lift_mapCone_iff`.
- `TauCeti/CategoryTheory/Pro/Const/Hom.lean`: `TauCeti.Pro.constHomEquiv`,
  `TauCeti.Pro.constHomEquiv_symm_π`.
- `TauCeti/CategoryTheory/Pro/LevelRepresentation.lean`: `TauCeti.Pro.initial_toStructuredArrow`,
  `TauCeti.Pro.levelArrowIso`, `TauCeti.Pro.exists_nonempty_iso_comp_lim`,
  `TauCeti.Pro.exists_cofinite_directed_nonempty_iso_comp_lim`,
  `TauCeti.Pro.exists_nonempty_arrow_mk_iso_lim_map`.
- `TauCeti/CategoryTheory/Pro/Reindex.lean`: `TauCeti.Pro.reindex`, `TauCeti.Pro.isIso_reindex`,
  `TauCeti.Pro.inv_reindex_π_eq_π_comp_const_map`.
- `TauCeti/CategoryTheory/Pro/EpiMono.lean`: `TauCeti.Pro.mono_lim_map`, `TauCeti.Pro.epi_lim_map`,
  `TauCeti.Pro.isIso_iff_bijective_comp_const`,
  `TauCeti.Pro.mono_iff_exists_nonempty_arrow_mk_iso_lim_map_injective`.
- `TauCeti/CategoryTheory/Pro/Map.lean`: `CategoryTheory.Functor.mapPro`,
  `CategoryTheory.Functor.mapPro_obj`, `CategoryTheory.Functor.constCompMapProIso`,
  `CategoryTheory.Functor.limCompMapProIso`, `CategoryTheory.Functor.limCompMapProIso_hom_app_π`,
  `CategoryTheory.Functor.mapPro_map_limCompMapProIso_hom_app_π`,
  `CategoryTheory.Functor.isIso_mapPro_map_lim_map`, `CategoryTheory.Functor.mapProIdIso`,
  `CategoryTheory.Functor.mapProCompIso`, `CategoryTheory.Functor.Faithful.mapPro`,
  `CategoryTheory.Functor.Full.mapPro`, `CategoryTheory.Functor.FullyFaithful.mapPro`. The
  prolongation is defined through the chosen presentations and the Hom formula, not as a Kan
  extension, and for `C` and `D` with morphisms in the same `Type v`.
- `TauCeti/CategoryTheory/Functor/ProZero.lean`: `CategoryTheory.Functor.HasScaledProInverse`,
  `CategoryTheory.Functor.HasScaledProInverse.whiskerRight_of_map_smul`,
  `CategoryTheory.Functor.HasScaledProInverse.isProTorsionBy_kernel`,
  `CategoryTheory.Functor.HasScaledProInverse.isProTorsionBy_cokernel`,
  `CategoryTheory.Functor.hasScaledProInverse_of_isProTorsionBy` (over a commutative semiring),
  `CategoryTheory.Functor.isProTorsionBy_one_iff`, `CategoryTheory.Functor.proIsomorphisms`,
  `CategoryTheory.Functor.proIsomorphisms_iff`; these are stated over any index category.
- `TauCeti/CategoryTheory/Presentable/Ind.lean`: the anonymous instance at line 61 (`y(X)` is
  finitely presentable) and `CategoryTheory.Ind.isFinitelyPresentable_iff`.

Assumed of all of these: the statements at the pin, for categories with morphisms in `Type v` and
objects in any universe.

### From TauCetiRoadmap.IndAndProObjects

- §1.2 (the ind-embedding, formal colimits and the presentation isomorphism) and §1.3 (the
  pro-category, formal limits, their limit property, presentations and the formal limit of a
  constant diagram), used in §§1.3, 1.6, 3.3 and 5.2.
- §1.4 (the limits and colimits of `Ind C` and `Pro C`, including essentially small filtered and
  cofiltered shapes and finite coproducts and products), used in §§1.4, 1.6 and 6.2.
- §2.3 (an equivalence of categories with morphisms in `Type v` induces equivalences of
  ind-categories and of pro-categories), used in §5.6.
- §3.1 (constant and presented pro-objects as opposites), §3.2 (the duality equivalence with its
  action on `y`, formal colimits and coprojections) and §3.3 (the translation "by duality"), used
  throughout for the ind-object halves.
- §§4.1–4.3 (Mathlib's structures for a small category, the abelian structure of `Ind A`, of `Pro A`
  and of the iterates), used in §§1.6, 3.3 and 6.2.
- §6.1 (`y` fully faithful, preserving limits and finite colimits), §6.3 (`c` preserving colimits and
  finite limits) and §6.7 (finite words and their embeddings), used in §§1.4, 1.6, 3.3, 5.3, 5.4 and
  6.2.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  openai/math, folder `lean/OAI/NumberTheory/BirchSwinnertonDyer`, machine-written: Presentation.lean,
  IndBasic.lean, ProIso.lean, Map.lean, FullyFaithful.lean, IndExact.lean, All.lean,
  BSD/P5/Delta/Completion.lean, BSD/P4/Wide/Band/Maps.lean, BSD/P3/Replay/Precision.lean and
  BSD/SharedCat/PIP.lean, cited by file and declaration name.
- [Isa02] D. C. Isaksen, *Calculating limits and colimits in pro-categories*, arXiv:math/0106094v1
  (2001), published in Fund. Math. 175 (2002); numbering as in the arXiv version: §1, §2, §3,
  Theorem 3.1, Theorem 3.3, Remark 3.5, §5, Definition 8.1.
- [KS06] M. Kashiwara, P. Schapira, *Categories and Sheaves*, Grundlehren der mathematischen
  Wissenschaften 332, Springer, 2006: §6.1 and Proposition 6.1.13 (the places cited in Tau Ceti's
  `TauCeti/CategoryTheory/Pro` files).
- [Stacks] The Stacks project authors, *The Stacks project*, chapter Categories: Definition 22.1 (Tag
  05PU), Remarks 22.4 and 22.5 (Tags 05PW and 05PX), Definition 26.1 (Tag 0FWX) and Lemma 26.2 (Tag
  0FWY).
- [Gran21] M. Gran, *An introduction to regular categories*, arXiv:2004.08964v1 (2020): Definition 1.9,
  Examples 1.10 and Theorem 1.11.
