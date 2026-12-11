Verdict: design
Name: AdjointFunctorsAndLocalizations
Base: none
Owner: none

## Scope

This roadmap is Part 4 of the InfinityCategoryTheory family of pull request #5273. That pull request's family index
lists it as "AdjunctionsAndLocalizations (planned; Kerodon, chapter 6)". It develops adjoint functors between
∞-categories and localization in Kerodon's sense, inverting a collection of morphisms. Its generality is that of
Kerodon chapter 6 (§6.1–§6.3, PDF of 25 June 2026). HTT §5.2 is cited where it states the same or a more general result.
∞-categories are quasicategories in `SSet.{u}` (Mathlib `SSet.Quasicategory`), and "small" means u-small, as in Part
InfinityCategoryFoundations Layer 14. Kerodon's terminology is used throughout: "localization" means inverting
morphisms, and reflective localizations are always called that. The family's labelling (X.Y.Z) and citation
convention (Kerodon number and tag) apply.

**What it owns.**
- *Adjunctions of ∞-categories*, defined intrinsically: a unit and a counit compatible up to homotopy, with the
  triangle identities witnessed by 2-simplices of the functor ∞-categories (Kerodon Def. 6.2.1.1, tag 02EK;
  Def. 6.2.1.2, tag 02EL), together with `LFun(C, D)` and `RFun(D, C)` (Notation 6.2.1.3, tag 02EM). The other
  descriptions are theorems proved equivalent to this definition: through the homotopy 2-category, through
  morphism spaces, through bicartesian fibrations over `Δ[1]`, and pointwise.
- *The 2-categorical theory of Kerodon §6.1*, only where Mathlib and Tau Ceti lack it (see "Already in the libraries").
  §6.1.6 is duality in monoidal *1-categories*. It is in scope; anything needing monoidal ∞-categories is not.
- *Correspondences*: adjunctions as bicartesian fibrations over `Δ[1]`, and over an arbitrary base. This includes the
  statement Part CartesianFibrations assigns here: a locally cartesian edge of a cocartesian fibration is cartesian
  (Kerodon Lemma 6.2.5.6, tag 05Q8).
- *Uniqueness of adjoints*: the contractible space of choices, and passing to adjoints on homotopy categories and on
  cores (export (c) as narrowed below).
- *Reflective subcategories, local objects and localizing collections*, and their stability in (co)cartesian fibrations
  (Kerodon §6.2.2–§6.2.4).
- *∞-categories with short morphisms* (Kerodon §6.2.7). Part YonedaEmbedding needs Kerodon Thm 6.2.7.10 (Kerodon
  §8.5 cites it).
- *Localization* (Kerodon §6.3), beyond what Tau Ceti already proves: the characterizations, saturation, a functorial
  choice commuting with filtered colimits, smallness, products, reflective localizations, fiberwise localization,
  universally localizing morphisms, subdivision, and localizations of nerves of posets.
- A final *bridge layer* comparing export (a) with Mathlib's `SSet.QCat.bicategory` and `Bicategory.Adjunction`.

**Already in the libraries: cite, never plan again.**
- Mathlib: `SSet.QCat`, `SSet.QCat.bicategory`, `SSet.QCat.strictBicategory`
  (`Mathlib/AlgebraicTopology/Quasicategory/StrictBicategory.lean`). Part InfinityCategoryFoundations §7.9.1 identifies
  this bicategory with Kerodon's `h₂QCat`. Adjunctions in a bicategory, `Bicategory.Adjunction`, `IsLeftAdjoint`,
  `IsRightAdjoint` (Kerodon Def. 6.1.1.1, tag 02CG). Adjuncts: `Bicategory.Adjunction.homEquiv₁`, `homEquiv₂`
  (Kerodon §6.1.2). Mates and conjugates: `Bicategory.mateEquiv`, `Bicategory.conjugateEquiv`, which give the
  uniqueness of adjoints (Kerodon Prop. 6.1.3.4, tag 02D8). Composition: `Bicategory.Adjunction.comp` (Kerodon
  Constr. 6.1.5.1, Prop. 6.1.5.3, Cor. 6.1.5.5). `Pseudofunctor.mapAdjunction`. Duals in monoidal categories:
  `ExactPairing`, `HasRightDual`, `rightDualIso`, `tensorLeftHomEquiv` (Kerodon §6.1.6). Also `SSet.sd`, `SSet.ex`,
  `SSet.Nonsingular`.
- Tau Ceti: the localization of a simplicial set at a set of edges. That is `SSet.functorsInverting`,
  `SSet.IsLocalization` (the functor-space universal property of Kerodon Def. 6.3.1.9, tag 01MP), existence
  `SSet.exists_isLocalization` with the relative forms `SSet.exists_isLocalization_innerFibration`, the
  walking-equivalence attachment `SSet.equivalenceAttachment`, uniqueness
  `SSet.IsLocalization.exists_isCategoricalEquivalence`, `SSet.isLocalization_empty_iff`, and the comparison
  with Mathlib's `Functor.IsLocalization` on homotopy categories,
  `SSet.IsLocalization.isLocalization_mapHomotopyCategory`. The last is the comparison the filed text gives to
  RelativeCategoriesAndLocalization: no roadmap needs to plan it. Also the bicategory adjunction API
  (`TauCeti/CategoryTheory/Bicategory/Adjunction/`: pre- and postcomposition adjunctions, reflection along locally
  fully faithful pseudofunctors, pseudofunctors and composites), `SSet.QCat.IsCategoricalEquivalence`,
  `SSet.QCat.homotopyCategoryFunctor`, `SSet.IsFullyFaithful`, `SSet.fullEnhancedSubcategory`,
  `SSet.rightMappingSpace`, `SSet.CartesianFibration`, `SSet.CoCartesianFibration`, `SSet.CoCartesianTransport`,
  `SSet.IsWeaklyContractible`, `TauCeti.SSet.lastVertex`, and `SSet.catInfty`.

**Boundaries (named in Scope and ownership only as boundaries).** These are the filed out-of-scope list. Limits,
colimits, Kan extensions, cofinality and Theorem A go to LimitsAndKanExtensions. That covers the preservation of
limits by adjoints and the Kan-extension adjunction, which the rival text of #2270 plans in its Layer 1. The Yoneda
embedding, presheaves, Hom functors, profunctors and idempotent completion go to YonedaEmbedding. So does **the
equivalence `LFun(C, D) ≃ RFun(D, C)ᵒᵖ` of ∞-categories with its (∞,1)-naturality** (Kerodon Cor. 8.3.4.10, tag 04B7;
HTT Prop. 5.2.6.2); see the departures below. Accessible and presentable ∞-categories, the adjoint functor theorem and
localization at a set of morphisms go to AccessibleAndPresentable. Factorization systems (in #2270's text) also belong
there, per the #5273 index. `Pr^L ≃ (Pr^R)ᵒᵖ` and localizations of presentable ∞-categories go to
PresentableCategories, and left exact localizations to DescentAndGiraud. Mates, Beck–Chevalley, adjointable squares,
relative adjunctions and adjunctions in families go to CategoricalConstructions. Relative ∞-categories, the
localization functor `RelCat_∞ → Cat_∞`, calculus of fractions and localization in families go to
RelativeCategoriesAndLocalization. Derived functors and underlying ∞-categories of model categories (in #2270's text)
go to CategoriesWithWeakEquivalencesAndFibrations and ModelCategoriesAsPresentations. Comparison with Mathlib's
adjunctions of categories goes to OrdinaryCategories. Homotopy coherent adjunctions and monads go to Monads, monoidal
duality in ∞-categories to MonoidalConstructions, and monoidal localization to MonoidalLocalizationAndRectification.
Lax naturality and (∞,2)-categorical forms are not announced. Only LimitsAndKanExtensions, YonedaEmbedding and
AccessibleAndPresentable are named in the #5273 index; the other Parts named here exist nowhere yet.

**Relation to the rival text in #2270.** Pull request #2270 (a different InfinityCategoryTheory family, HTT-based)
carries `InfinityCategoryTheory/AdjunctionsAndLocalizations`. It plans adjunctions (in `SSet.QCat.bicategory`, via
correspondences and unit transformations), reflective localizations and `C[W⁻¹]`. #5273 states that it replaces
#2270's first three Parts and that #2270 "is to be rebased on this PR or closed". This roadmap is the #5273
family's Part 4 and replaces #2270's AdjunctionsAndLocalizations in the same way. Its pull request must say so, and the
two must not both merge. LocalizationOfDGCategories (#3788) cites "Part AdjunctionsAndLocalizations §2.4" as a
boundary; that citation is to be redirected to this roadmap's localization section.

**Relation to GeneralizedCohomology §2.11 (compare, do not consume).** Its paragraph "Coherent model diagrams and
stable enhancements" (main) states statements that coincide with targets here. BordismFormalGroups F6.5 redirects
them to G2.11, and EnhancedDerivedSheaves §E0.3 cites them through F6.5. This roadmap does not cite them as suppliers:
#5273 makes G2.11 cite the family, so citing G2.11 here would create a cycle. Its Scope and ownership lists the
coincidences, as the #5273 Parts do:
- "adjunctions by the representable mapping-space pairing, unit, counit, triangle comparisons and contractible
  space of choices" ↔ the definition, Kerodon Prop. 6.2.1.17 and Cor. 6.2.6.5, and target (b4);
- "a fully faithful right adjoint exhibits localization … (HTT Prop. 5.2.7.12)" ↔ target (e6);
- "relative localization (C, W) by the categorical homotopy pushout … functor-space universal property" ↔ Tau Ceti's
  `SSet.equivalenceAttachment` and `SSet.exists_isLocalization` (library). Its "preservation of colimits of relative
  diagrams" coincides here only for filtered colimits (target (d2)); general colimits are RelativeCategoriesAndLocalization's;
- the enriched Dwyer–Kan (hammock) localization and accessible presheaf localizations are not in this roadmap.

**Departures from the filed wording.**
1. *(b) corrected.* "The space of right adjoints of a functor is empty or contractible" is false as worded. The full
   sub-Kan complex of `Fun(D, C)^≃` on the right adjoints of `F` is empty or connected, but its loops are `Aut(F)`.
   Check: for a group `G` with nontrivial centre, `C = D = N(BG)` and `F = id`, the space is the component of
   the identity in `Fun(N(BG), N(BG))^≃`, with fundamental group `Z(G)`. The target is therefore the space of pairs
   `(G, η)` with `η` a unit (target (b4)); the space of right adjoints alone is a Check.
2. *(c) narrowed (single direction of supply).* Kerodon proves `LFun(C, D) ≃ RFun(D, C)ᵒᵖ` as ∞-categories only in
   chapter 8 (Cor. 8.3.4.10, tag 04B7), through profunctors and the Yoneda embedding. Chapter 6 has the
   homotopy-category form only (Rem. 6.2.1.19, tag 02F3). HTT's proof of Prop. 5.2.6.2 also goes through the Yoneda
   embedding `D → P(D)` and `Fun(C × Dᵒᵖ, S)`. Both routes consume Part YonedaEmbedding, which the #5273 index orders
   after this Part. This roadmap therefore states (c) on homotopy categories and on cores (targets (a2), (b5)). The
   ∞-categorical equivalence and its naturality go to YonedaEmbedding. That Part still precedes AccessibleAndPresentable
   and PresentableCategories, so the filed reason for (c) is still met. The filed text asks for (c) here whether or not
   chapter 6 states it. The obstruction is not where Kerodon states it but the direction of supply: YonedaEmbedding
   consumes this Part (Thm. 6.2.7.10 and Prop. 6.2.4.2; see Consumers), so proving (c) here through the Yoneda
   embedding would be a cycle. Keeping the full (c) here would need a route through Parts 1–3 alone; neither source
   gives one.
3. *(d) at the sources' generality.* Localization is stated for simplicial sets (Kerodon Def. 6.3.1.9), as Tau Ceti
   does, and its basic universal property and existence are library facts (above). The poset theorem is Kerodon's
   general form: every simplicial set admits a *universally localizing* map from the nerve of a poset. "Every
   ∞-category is a localization of the nerve of a poset" becomes a Check.
4. *Arrangement.* The filed text asks for Kerodon's order. Under the binding principles, the README's layers come from
   what the final targets need, worked backwards, and are named by their mathematics. The README does not say it
   follows Kerodon, and Kerodon's order is kept only where the dependencies force it. Kerodon's terminology and
   numbering are kept for citations.

## Final targets

Notation: `Fun(C, D)` is Mathlib's internal hom. A natural transformation is an edge of `Fun(C, D)`, and an isomorphism
is an edge that is an equivalence. `h₂QCat` is `SSet.QCat.bicategory`. `Hom_C(X, Y)` is the morphism space of Part
InfinityCategoryFoundations §10.1, taken up to homotopy equivalence.

**(a) The homotopy 2-category (export (a); bridge layer).**
- (a1) For functors `F : C → D`, `G : D → C` of ∞-categories and natural transformations `η : id_C → G ∘ F`,
  `ε : F ∘ G → id_D`, the pair `(η, ε)` is compatible up to homotopy if and only if `([η], [ε])` is a
  `Bicategory.Adjunction F G` in `SSet.QCat.bicategory`. Hence `F` is left adjoint to `G` exactly when such an
  adjunction exists, and `F` admits a right adjoint exactly when `Bicategory.IsLeftAdjoint F` (Kerodon Rem. 6.2.1.4,
  tag 02EN, with Def. 6.2.1.1–6.2.1.2). The comparison is the export; no new definition of the 2-category is made.
- (a2) Consequences through the library. The right adjoint is unique up to isomorphism, and conjugation gives an
  equivalence of homotopy categories `hLFun(C, D) ≃ hRFun(D, C)ᵒᵖ` (Kerodon Rem. 6.2.1.19, tag 02F3; Prop. 6.1.3.4).
  Adjoints compose (Rem. 6.2.1.8, tag 02ES) and pass to opposites (Rem. 6.2.1.7, tag 02ER). An adjunction induces one
  on homotopy categories, and with a right adjoint present, units are detected there (Prop. 6.2.1.14, tag 02EY;
  Cor. 6.2.1.15, tag 02EZ). Check: the failure without a right adjoint (Warning 6.2.1.16, tag 02F0).
- The Kerodon §6.1 results that Mathlib and Tau Ceti lack, stated for Mathlib bicategories. Candidates: Prop. 6.1.2.9
  (02CY), Prop. 6.1.2.13 (02D2), Cor. 6.1.3.3 (02D7), Cor. 6.1.3.7 (02DB), Prop. 6.1.4.1 (02DE), Cor. 6.1.4.2 (02DF),
  Cor. 6.1.4.4 (02DH), Prop. 6.1.4.6 (02DK), Prop. 6.1.4.7 (02DL; used for (e6)), Cor. 6.1.5.6 (02DU), Cor. 6.1.5.9
  (02DX). For §6.1.6: Prop. 6.1.6.5 (02E3) and Prop. 6.1.6.15 (02ED), if Mathlib's `ExactPairing` API lacks them. The
  design checks each against the pins.

**(b) Correspondences and uniqueness of adjoints (export (b)).**
- (b1) Let `U : E → C` be a cocartesian fibration of simplicial sets. An edge of `E` is `U`-cartesian if and only if it
  is locally `U`-cartesian (Kerodon Lemma 6.2.5.6, tag 05Q8). Part Straightening §6.3.2 reuses its argument in a
  special case.
- (b2) Over `Δ[1]`, let `U : E → Δ[1]` be a cocartesian fibration with covariant transport `F : E₀ → E₁`. Then `F` has
  a right adjoint if and only if `U` is also cartesian, and contravariant transport is then a right adjoint
  (Kerodon Prop. 6.2.5.4, tag 02FN, with Lemma 6.2.5.1, tag 02FK, and Cor. 6.2.5.2, tag 02FL). Presentation theorem:
  `F ⊣ G` holds if and only if there is a bicartesian fibration `M → Δ[1]` with fibres identified with `C` and `D`,
  whose covariant transport is `F` and whose contravariant transport is `G` (HTT Def. 5.2.2.1, Prop. 5.2.2.8;
  mapping cylinders from Part CartesianFibrations §3.2).
- (b3) Over any base, let `U : E → C` be an inner fibration of simplicial sets. `U` is a (locally) cocartesian
  fibration whose transports `e_!` all admit right adjoints if and only if it is a (locally) cartesian fibration
  whose transports `e^*` all admit left adjoints. Then `e_! ⊣ e^*` (Kerodon Cor. 6.2.5.5, tag 06MB; Prop. 6.2.5.7,
  tag 02FP).
- (b4) Contractible choices. For a functor `F : C → D` of ∞-categories, consider the full simplicial subset of the
  oriented fibre product of `{id_C} → Fun(C, C) ← Fun(D, C)` (`G ↦ G ∘ F`; Part InfinityCategoryFoundations §10.3)
  on the pairs `(G, η)` with `η` the unit of an adjunction. It is empty or a contractible Kan complex. Likewise for
  `(G, ε)` with `ε` a counit, and dually for left adjoints. Locator: no numbered statement in Kerodon chapter 6
  (Rem. 6.2.1.19 gives uniqueness up to isomorphism); HTT Rem. 5.2.2.2 announces the contractible form. An own proof
  route is needed. Suggested: uniqueness of cartesian lifts in the mapping cylinder of `F`, using Part
  CartesianFibrations Layers 1 and 3; no Yoneda embedding.

**(c) Passing to adjoints (export (c), narrowed).**
- (b5) The Kan complex of adjunction data `(F, G, η)` maps to `LFun(C, D)^≃` and to `RFun(D, C)^≃` by trivial Kan
  fibrations (by (b4)). Hence there is a homotopy equivalence `LFun(C, D)^≃ ≃ RFun(D, C)^≃` carrying each functor to
  a right adjoint. Locator: the core part of HTT Prop. 5.2.6.2; Kerodon Cor. 8.3.4.10(3) states the hQCat form. The
  homotopy-category form is (a2). The ∞-categorical form is YonedaEmbedding's (Departure 2).

**Adjoints through morphism spaces and pointwise existence.**
- (m1) `η` is the unit of an adjunction if and only if each `Hom_D(F X, Y) → Hom_C(X, G Y)` (apply `G`, compose
  with `[η_X]`) is a homotopy equivalence (Kerodon Prop. 6.2.1.17, tag 02F1; Cor. 6.2.6.5, tag 02FX).
- (m2) Local existence criterion. `G : D → C` has a left adjoint if and only if every `X ∈ C` admits `u : X → G Y`
  inducing homotopy equivalences `Hom_D(Y, Z) → Hom_C(X, G Z)`. Equivalently, each `D ×_C C_{X/}` has an initial
  object, or `G` preserves corepresentable functors (Kerodon Prop. 6.2.6.1, tag 02FV; Cor. 6.2.6.2, tag 02J9;
  Cor. 6.2.6.6, tag 02KD; HTT Prop. 5.2.4.2 in its right-fibration form).
- (m3) Units and counits restrict to an equivalence between the loci where they are invertible (Kerodon
  Prop. 6.2.1.13, tag 02EX). Right adjoints preserve `n`-truncated objects (Cor. 6.2.1.21, tag 06T9).

**(e) Reflective subcategories and local objects (export (e)).**
- (e1) A full subcategory `C′ ⊆ C` is reflective if and only if its inclusion has a left adjoint, and dually for
  coreflective (Kerodon Def. 6.2.2.1, tag 05YR; Def. 6.2.2.6, tag 02F6; Prop. 6.2.2.18, tag 02FA; HTT Prop. 5.2.7.8).
- (e2) For `G : D → C` the following are equivalent: `G` is fully faithful with a reflective essential image; `G` is
  fully faithful with a left adjoint; there is a left adjoint with invertible counit; `F ∘ G` is an equivalence
  (Kerodon Cor. 6.2.2.25, tag 02FF; Cor. 6.2.2.27, tag 03UZ).
- (e3) `η : id_C → L` exhibits `L` as a reflection functor onto some full subcategory if and only if `L(η_X)` and
  `η_{L X}` are isomorphisms for all `X` (Kerodon Cor. 6.2.2.28, tag 02FG; HTT Prop. 5.2.7.4).
- (e4) Local objects. These are `w`-local objects (Def. 6.2.3.1, tag 02FZ) and localizing collections (Def. 6.2.3.11,
  tag 02G0). For a collection `W` of morphisms, the `W`-local objects form a reflective subcategory with `W` as its
  local equivalences if and only if `W` is localizing (Prop. 6.2.3.14, tag 05Z2). This gives a bijection between
  localizing collections and replete reflective subcategories (Cor. 6.2.3.15, tag 02G8; with Prop. 6.2.3.9, tag
  06TA; Cor. 6.2.3.10, tag 06TB; Cor. 6.2.3.16, tag 06TC).
- (e5) Stability of reflective subcategories in (co)cartesian fibrations (Kerodon Lemma 6.2.4.1, tag 05Z1;
  Prop. 6.2.4.2, tag 02SV; Prop. 6.2.4.3, tag 05Z4; Prop. 6.2.4.5, tag 05Z6; Cor. 6.2.4.8, tag 05Z9; Cor. 6.2.4.9,
  tag 05ZA).
- (e6) Let `F : C → D` be a functor of ∞-categories. `F` is a reflective localization (it has a fully faithful right
  adjoint) if and only if it is a localization functor with a right adjoint. A localization functor is a localization
  at the morphisms it inverts (Kerodon Def. 6.3.3.1, tag 04JG; Prop. 6.3.3.3, tag 04JH; Def. 6.3.3.4, tag 02G9;
  Prop. 6.3.3.7, tag 04JL; Variant 6.3.3.9, tag 04JR; HTT Prop. 5.2.7.12).

**(d) Localization (export (d)).**
- (d1) Characterizations beyond Tau Ceti's definition. These are Kerodon Prop. 6.3.1.13 (01MS; equivalence of
  functor ∞-categories, of cores, and on `π₀`), Prop. 6.3.1.21 (01MY) and Cor. 6.3.1.23 (02LT; saturation of `W`).
  Also the agreement of `SSet.IsLocalization` with Kerodon Def. 6.3.1.9, if it is not immediate.
- (d2) Existence refinements: Prop. 6.3.2.4 (05ZD), Cor. 6.3.2.5 (05ZG) and Cor. 6.3.2.9 (05ZL). Then a choice of
  `(C, W) ↦ (C[W⁻¹], F)` that is functorial and commutes with filtered colimits (Prop. 6.3.2.11, tag 05ZP, second
  sentence; Cor. 6.3.2.12, tag 05ZQ). Smallness: a localization of an essentially κ-small ∞-category is essentially
  κ-small (Prop. 6.3.2.13, tag 05ZR). Products: `K × C → K × D` is a localization (Prop. 6.3.4.6, tag 02LV).
- (d3) Naturality, which the filed text requires. For a localization `f : C → D` at `W`, precomposition gives an
  isomorphism between the functors `Fun(D, −)` and `Fun_W(C, −)` from `QC` to `QC`. These functors are formed from
  the simplicial enrichment (Part Straightening §3.1, §7.0). There is no source locator; it is an own statement.
- (d4) Fiberwise localization. Take a square `E → E′` over `C → C′` with `U`, `U′` cocartesian fibrations, such that
  `F` preserves cocartesian edges, each fibre map is a localization at some `W_C`, and the base map is a localization
  at `W`. Then `E → E′` is a localization at `⋃ W_C` together with the cocartesian edges over `W` (Kerodon
  Thm. 6.3.4.1, tag 038U). Also Prop. 6.3.4.2 (02LW), Cor. 6.3.4.3 (02LY), Prop. 6.3.4.4 (038W), Cor. 6.3.4.5 (038X).
- (d5) Universally localizing morphisms (Kerodon Def. 6.3.5.1, tag 02M0). Their base change, composition and
  filtered colimits, and the identification of the inverted edges as those with degenerate image: Prop. 6.3.5.3
  (01N7), 6.3.5.4 (02M1), Cor. 6.3.5.5 (02M2), Prop. 6.3.5.9 (04JT), 6.3.5.10 (02M6), 6.3.5.11 (02M7), Cor. 6.3.5.12
  (02M8), Prop. 6.3.5.13 (02M9), 6.3.5.14 (02MA).
- (d6) Subdivision and posets. For every simplicial set `S`, the last vertex map `Sd(S) → S` (Mathlib `SSet.sd`, Tau
  Ceti `TauCeti.SSet.lastVertex`) is universally localizing (Kerodon Prop. 6.3.6.2, tag 02ME). So is
  `N(Δ_S) → S` (Cor. 6.3.6.5, tag 04JV). The nonsingular case (Mathlib `SSet.Nonsingular`) is Cor. 6.3.6.13 (02MP),
  and nonsingular resolutions are Prop. 6.3.6.14 (02MQ). Headline: every simplicial set `S` admits a universally
  localizing map `N(A) → S` from the nerve of a poset `A`, with `A` finite when `S` is finite (Thm. 6.3.6.1, tag
  02MD; Variant 6.3.6.17, tag 02MU). Check: every ∞-category is a localization of the nerve of a poset.

**Short morphisms.** Kerodon Def. 6.2.7.1 (03XC), Def. 6.2.7.4 (03XG) and Thm. 6.2.7.10 (03XN).

**`Suggested.lean` headlines (exports and main theorems only).** These are (a1); the presentation in (b2) and (b4);
(b5); (e1), (e4) and (e6); (d4); and (d6, Thm. 6.3.6.1). They are stated with the library carriers listed above.
(d3) needs a functor ∞-category of `QC`, which neither library has; only Tau Ceti's `SSet.catInfty` is available.
The design decides whether (d3) is statable at the pins.

## Suppliers

All are roadmaps of open pull request #5273 at head `e854e6b`, cited by section, plus the pinned libraries. The
section numbers below are the same at the earlier head `f0bcaf7`: the repairs of 2026-12-11 renumbered nothing.
- Part InfinityCategoryFoundations: §1.3 (subdivision, `Ex^∞`, the last vertex map and `N(Δ_X) → Sd(X)`), §4.3
  (bicategories, Duskin nerve), Layer 5 (inner, left and right fibrations, joins, slices), §6.1 (finite simplicial
  sets), §7.1–§7.7 (isofibrations, cores, equivalences, Joyal model structure), §7.9 (`hQCat`, `h₂QCat =
  SSet.QCat.bicategory`), §8.2–§8.3, §9.1–§9.4 (covariant and contravariant structures, final maps, weak
  contractibility), §10.1–§10.4 (morphism spaces, oriented fibre products, composition law), Layer 11 (truncated
  objects), §12.1–§12.3 (fully faithful, essentially surjective, recognition of equivalences), Layer 14 (sizes).
- Part CartesianFibrations: Layers 1–2 (cartesian and cocartesian edges and fibrations, locally cartesian edges),
  §3.1–§3.3 (transport, relative join and mapping cylinders over `Δ[1]`, `hTr`), §4.2–§4.3, §5.3 (marked model
  structures), §6.1 (relative exponentials), §6.3 (extension of cocartesian fibrations, Kerodon §5.6.7).
- Part Straightening: §1.0, §3.1 (`QC` and the ∞-bicategory of ∞-categories), §4.2–§4.3 (covariant transport
  representations, universality theorem), §5.7 (corepresentable functors; Kerodon §5.6.6, used by Cor. 6.2.6.2),
  §7.0 (simplicial natural transformations, for (d3)), §7.3 (cartesian fibrations classified by `Cᵒᵖ → QC`). Its
  Downstream consumers already names `QC`, §4.2, §4.3 and §7.3 for this Part.
- Mathlib and Tau Ceti: the declarations listed under "Already in the libraries".
- No applied roadmap is a supplier. GeneralizedCohomology §2.11 is compared, not consumed.

## Consumers

- Within the #5273 family:
  - LimitsAndKanExtensions. Adjoints and limits. Cofinality uses universally localizing maps: Kerodon Cor. 7.2.1.11
    (tag 02NA) makes them left and right cofinal, and Cor. 7.2.1.12 (tag 02NB) combines this with Thm. 6.3.6.1 and
    Variant 6.3.6.17.
  - YonedaEmbedding. It uses short morphisms (Kerodon §8.5 cites Thm. 6.2.7.10) and stability of reflective
    subcategories (§8.6 cites Prop. 6.2.4.2), and it states `LFun ≃ RFun ᵒᵖ` on top of (a) and (b).
  - AccessibleAndPresentable. Reflective localizations, local objects, the adjoint functor theorem.
- Later Parts the filer plans (none exists yet on main, in a pull request or on the board): RelativeCategoriesAndLocalization
  (on (d)), CategoricalConstructions (on (a) with MatesDoubleCategories, on main), Monads (on (a) and (b)),
  PresentableCategories (on (e) and, through YonedaEmbedding, on (c)), OrdinaryCategories, MonoidalConstructions
  (Kerodon §6.1.6), DescentAndGiraud.
- Outside the family:
  - GeneralizedCohomology §2.11 (main) may cite (b4), (e6) and the definition afterwards.
  - EnhancedDerivedSheaves §E0.3 and §E3.4 (main) use relative localization and `SSet.QCat.bicategory` with mates.
  - LocalizationOfDGCategories (#3788) has a boundary citation to redirect.
  - PresentableNCategories (board design, #31124). Its bridge Check (l4) compares its homotopy bicategory
    `h₂^κ(1Pr)` with `SSet.QCat.bicategory` and with export (a) once this Part is a roadmap. That is a citation of
    (a), not an overlap: it plans adjoint 1-morphisms in objects of `nPr`, not adjunctions of ∞-categories.

## Sources

- **Kerodon** (J. Lurie), kerodon.net, PDF of 25 June 2026: chapter 6 at the numbers and tags above, and Cor. 8.3.4.10
  (tag 04B7) for the boundary of (c). Licence: the author's own open online text, certified author-page
  (`kerodon.net/kerodon.pdf`, sha256 `fcb5147c…`, the same file the sibling Parts cite). The operator vouched for the
  host in answer to this job's request (issue #31090), and the service then fetched it. The locators above were checked
  against that PDF (see the report).
- **HTT** (J. Lurie, *Higher Topos Theory*), author's PDF at math.ias.edu/~lurie, certified author-page. Cited:
  Def. 5.2.2.1, Rem. 5.2.2.2, Prop. 5.2.2.8, Prop. 5.2.2.12, Prop. 5.2.4.2, Def. 5.2.6.1, Prop. 5.2.6.2, Def. 5.2.7.2
  (where "localization" means reflective localization), Prop. 5.2.7.4, Prop. 5.2.7.8, Prop. 5.2.7.12. Numbers are
  from the author's revised PDF (running head April 9, 2017).
- No other text is needed for the targets as stated.

## Risks

- **Two rival families.** #2270 and #5273 both add `InfinityCategoryTheory/` with conflicting heads, and the board
  has not settled which merges. This verdict follows #5273, which declares that it replaces #2270's Parts. If the
  maintainers keep #2270's family instead, this roadmap duplicates #2270's AdjunctionsAndLocalizations Layers 1–2 for
  the overlapping statements and should not proceed.
- **Suppliers are an open pull request under review.** #5273's three Parts were reviewed on 2026-12-10 and repaired on
  2026-12-11 (head `e854e6b`, review required again), so section numbers may still move. The design must cite #5273 at
  its current head and re-check every cited section.
- **Overlap with GeneralizedCohomology §2.11 on main.** A reviewer flagged #2269/#2270 for planning what G2.11 owns
  (comment of 2026-11-29 on #2270). The design must record the coincidences explicitly (Scope above), as #5273 does
  in its new G2.11 paragraph, and must not plan anything G2.11 owns beyond them.
- **Export (c) narrowed.** The filer may want the full equivalence here. Without Yoneda-type tools (profunctors,
  `Fun(Cᵒᵖ × D, S)`) no route is known, and a mapping-cylinder argument over `Δ[1] × LFun(C, D)` fails because
  non-invertible transformations are not classified by `QC`-valued functors. Moving it is the supply-safe choice.
- **Own routes without locators.** (b4), (b5) and (d3) have no numbered source statement. They must be proved from
  Parts 1–3 and this Part only.
- **Size.** Kerodon chapter 6 has about 160 numbered definitions and results. The filer wants a README of a few
  thousand lines with targets at the level of Kerodon's numbered results, and grouping (as above) is needed. Much of
  §6.1 and the basic localization theory are library facts, which shortens it.
- **`Suggested.lean` carriers.** `QC`, oriented fibre products and morphism spaces up to homotopy are not in the pinned
  libraries. Headlines must use Mathlib's bicategory, Tau Ceti's `SSet.IsLocalization`, `SSet.CartesianFibration`,
  `SSet.CoCartesianFibration`, `SSet.IsFullyFaithful`, `SSet.fullEnhancedSubcategory` and `SSet.rightMappingSpace`.
