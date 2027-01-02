Verdict: part-ii
Name: IndAndProObjectsPartIII
Base: IndAndProObjects
Owner: none

## Scope

IndAndProObjects, Part III: realization, the universal property of Ind C, and the abelian
refinements (extension-closed essential images, ind-objects of noetherian objects, and the
comparison of Ext groups and bounded derived categories along the embeddings).

This part continues the general library of ind-objects and pro-objects of a category `C` whose
morphisms lie in `Type v` and whose objects lie in any universe. Ind C is Mathlib's
`CategoryTheory.Ind C`; Pro C is Tau Ceti's `TauCeti.Pro C`, the opposite of `Ind Cᵒᵖ`.

The family is three roadmaps in one direction of supply:

- IndAndProObjects (the base; board design #50398, submitted as board pull request #50426) owns
  the carriers, limits and colimits, the duality with its translation "by duality from S", the
  abelian structure, AB5 and AB5\*, and the embeddings `y`, `c` with their composites along finite
  words.
- IndAndProObjectsPartII (board design #50458, claimed) owns the Hom formulas, compactness, the
  preadditive structure for every preadditive `C`, level representations and the prolongations
  Ind Φ, Pro Φ, Ind α, Pro α with their exactness.
- This part starts where Part II stops and uses nothing that a later part would have to supply.

What this part owns. Each item is new at this generality: no pinned library and no roadmap (on
main, in an open pull request or on the board) states it. The searches are in the report.

- Layer 1, realization and the universal property (filed §1).
  - §1(a), (b): the converses of the Tau Ceti realization statements (y has a left adjoint only
    if `E` has small filtered colimits; c has a right adjoint only if `C` has small cofiltered
    limits). Also the Ind formula L(“colim” F) ≅ colim F, natural in F, the counit and unit
    isomorphisms, and preservation of existing colimits (limits) by the realizations.
  - §1(c)(1)–(3) with the Pro duals: the universal property of Ind C and of Pro C for an
    arbitrary target `D` in any universes, through pointwise Kan extensions along `y` and `c`.
    This includes the agreement of the Kan-extension prolongations with Part II §5.
  - §1(c)(4) with the Pro duals: the finite-limit, finite-colimit and additivity tests. The
    additivity lemma is stated for a functor with jointly epimorphic composites out of a
    preadditive category with self-biproducts X ⊕ X.
  - §1(d): the epimorphism criterion for maps into formal limits in Pro C, its sufficient
    condition, and the instance with its cancellation corollary.
- Layer 2, abelian refinements (filed §§2–5).
  - §2: extension closure of the essential images of `y`, `c` and of every composite along a
    finite word, with the composition lemma. Also detection of these images by the comparison
    transformations δ: Ind(y) → y′ and δ′: c′ → Pro(c), and their prolongations.
  - §3: the essential image of a fully faithful H: Ind D → Ind C preserving small filtered
    colimits, in particular of Ind u for fully faithful u, with the Pro dual. Also the extension
    closure of the images of y∘u, Ind u, c∘u, Pro u when the image of u is extension closed.
  - §4: ind-objects of a quotient-closed class of noetherian objects (three equivalent
    descriptions). Also the subobject lattice of y(T), and the facts that `y` preserves and
    reflects noetherian objects and preserves length.
  - §5: the factorization of epimorphisms onto y(A) and of monomorphisms out of c(A). Also the
    general comparison of Ext groups along a fully faithful exact functor (§5(d)), and its
    application to `y`, `c`, composites along words, bounded derived categories and the second
    variable (§5(c)).

§5(d) is general homological algebra with no home roadmap. This part is the first to need it and
states it at the generality of an arbitrary fully faithful exact functor between abelian
categories.

What it cites and does not restate.

- The forward directions of §1(a) and the Pro formula of §1(b) are Tau Ceti
  (`CategoryTheory.Ind.isRightAdjoint_yoneda`, `TauCeti.Pro.limitFunctor`, `TauCeti.Pro.constAdj`,
  `TauCeti.Pro.limitFunctorObjMkIso`, `TauCeti.Pro.limitFunctor_map_lim_map_comp_limitFunctorObjMkIso_hom`,
  `TauCeti.Pro.constAdj_counit_app_mk_π`, `TauCeti.Pro.flatten`).
- §3(c) is a corollary of Part II §5(a), (c) and Tau Ceti `CategoryTheory.Functor.FullyFaithful.mapPro`.
  The design states it with a one-line route.
- The idempotent-complete clause of §2(e)(ii), that the retracts of the y(A) are the y(A) up to
  isomorphism, is Part II §1(d). The design cites it there rather than repeating the splitting
  argument of the filed route.
- The last sentence of §5(d), that the Ext map of G∘F is the composite, is Mathlib
  `CategoryTheory.Abelian.Ext.comp_mapExactFunctor`, with exactly the filed hypotheses. It is
  cited, not a target.
- Step 1 of the route of §5(d) (degree 0) is Tau Ceti
  `CategoryTheory.Abelian.Ext.mapExactFunctor_bijective_zero`. Step 2 (every positive class dies
  under pullback along an epimorphism, and under pushforward along a monomorphism) is Tau Ceti
  `CategoryTheory.Abelian.Ext.exists_epi_mk₀_comp_eq_zero` and
  `CategoryTheory.Abelian.Ext.exists_mono_comp_mk₀_eq_zero`. So the design needs no argument with
  roofs and truncations there.

Boundaries.

- **With the base.** The base's Downstream consumers list names exactly the sections this part
  uses (§1.2, §1.4, §3.3, §4.2, §4.3, §5.1, §5.2, §6.1, §6.4, §6.5, §6.7). The base's §5.5
  (epimorphisms onto a limit over a connected shape, abelian) and §6.8 (joint mono/epi families)
  are different statements from §1(d) here. No overlap.
- **With Part II.** Part II's filed Conventions mention "IndAndProObjectsPartIII §1(c)" for the
  agreement of the Kan-extension prolongations with its §5. That agreement is stated here and
  cites Part II §5. Part II must keep it off its Needs, Scope and Dependencies, as its triage
  says. This part's §1(c)(4) generalises the test shape of Part II §6(b) from Ind Φ to any H. It
  cites Part II §6(b) for the shape of the additivity argument and §6(d) for all small colimits;
  Part II proves its own §6(b) directly. So there is no backward edge.
- **Neighbours, not owners.**
  - PrestableInfinityCategories §1.3 (open pull request #2270) plans locally Noetherian
    Grothendieck abelian categories A and A ≃ Ind(A₀). §4 here is about Ind B for an arbitrary
    abelian B and the essential image of Ind S inside it, with no Grothendieck hypothesis. The
    design may compare in prose.
  - RealizationAndSimpleMindedCollections §4.5 (open pull request #3787) plans the effaceability
    criterion for a triangulated functor Dᵇ(A) → D extending the inclusion of a heart. §5(d) here
    is the abelian statement for a fully faithful exact functor A → B, with no t-structure. The
    two neither supply nor duplicate each other.
  - PresentableInfinityCategories §5.7 (open pull request #2270) and the Ind lanes of
    EnhancedDerivedSheaves treat ∞-categorical Ind and its universal property. Like the base,
    this part does not treat ∞-categorical or stable ind-categories.

Numbering. The consumers cite this part by section (§1, §2, §3, §4, §5). The suggested map, the
same as the base's (§N(x) = §N.m), is:

- §1(a)–(d) = 1.1–1.4; (c)(1)–(4) are items of 1.3, with the Pro duals as a further item;
- §2(a)–(e) = 2.1–2.5;
- §3(a)–(d) = 3.1–3.4;
- §4(a), (b) = 4.1, 4.2;
- §5(a)–(d) = 5.1–5.4.

The route of §5(c) rests on §5(d). The design either states the general criterion first, with the
letter map fixed in Conventions, or keeps the filed letters and says in Dependencies that 5.3 uses
5.4. §2(e)(iv) is a second route to §2(a), (b), not a new statement; it belongs in the route or in
a remark.

Layers as filed: Layer 1 Realization and the universal property (§1); Layer 2 Abelian refinements
(§§2–5). §5 uses nothing of §§2–4, so the design may make it its own layer ("Ext and bounded
derived comparison") without changing any section number.

## Final targets

Notation as filed and as in the base and Part II:

- `y = Ind.yoneda`, `c = TauCeti.Pro.const`.
- “colim” F = `(Ind.lim I).obj F` with coprojections ι_i; “lim” Y = `TauCeti.Pro.mk Y` with
  projections π_i = `TauCeti.Pro.π`.
- L is the realization, the left adjoint of `y` when it exists; R = `TauCeti.Pro.limitFunctor`.
- Ind Φ, Pro Φ (= `CategoryTheory.Functor.mapPro Φ`), Ind α, Pro α are as in Part II §5.
- y′ and c′ are the embeddings of Ind C and of Pro C. "Small" means objects and morphisms in
  `Type v`.

All statements are final as filed and at the filed generality. The filed text already carries the
general forms: §5(d) for the Ext part of §5(c), and the jointly-epimorphic additivity lemma of
§1(c)(4) for the OAI26lib special cases. So no further general target is added. One wording
correction: §3(a) says "locally v-small", but Ind C requires `Category.{v} C`, so the hypothesis is
that `C` and `D` have morphisms in `Type v`, as in OAI26lib.

1. **Realization** (filed §1(a), (b); T2; no OAI26lib locator; the forward directions and the
   Pro formula are the Tau Ceti owners above).
   - Let `E` have morphisms in `Type v`. `y : E → Ind E` has a left adjoint iff `E` has colimits
     of every small filtered shape. Then colim F ≅ L(“colim” F), naturally in F : I → E for I
     small filtered; L∘y ≅ 1 through the counit; and L preserves every colimit that exists in
     Ind E.
   - Dually, `c : C → Pro C` has a right adjoint iff `C` has limits of every small cofiltered
     shape. Then R∘c ≅ 1 through the unit, and R preserves every limit that exists in Pro C.
     R(“lim” Y) ≅ lim Y naturally is Tau Ceti.
2. **Universal property of Ind C and Pro C** (filed §1(c)(1)–(3) and Pro duals (1)–(3); T2;
   general: OAI26lib Extension.lean (obj_hom_ext, natTrans_ext, liftNatTrans,
   preservesFilteredColimits_of_pointwiseLeftKanExtension, extension, yonedaCompExtensionIso and
   the Pro duals), Probe.lean (isIso_of_constants)). `C` has morphisms in `Type v`; `D` is
   arbitrary.
   - (1) Let H, K : Ind C → D with H preserving small filtered colimits. For each X, the H(a),
     a : y(A) → X, are jointly epimorphic. Restriction along `y` is a bijection from the
     transformations H → K to those H∘y → K∘y. If K also preserves small filtered colimits, a
     transformation invertible at every y(A) is invertible.
   - (2) Every pointwise left Kan extension (H, η) of Φ : C → D along `y` preserves small
     filtered colimits, and η is invertible.
   - (3) If `D` has small filtered colimits, every Φ has such an extension. Restriction along `y`
     is an equivalence from the filtered-colimit-preserving functors Ind C → D to the functors
     C → D, with the extension as quasi-inverse. If moreover `D` has morphisms in `Type v`, then
     L∘Ind Φ preserves small filtered colimits, L∘Ind Φ∘y ≅ Φ, and Φ ↦ L∘Ind Φ is a quasi-inverse.
   - The Pro duals hold with small cofiltered limits, jointly monomorphic K(a), a : X → c(A),
     pointwise right Kan extensions along `c` and R∘Pro Φ.
3. **Exactness and additivity tests** (filed §1(c)(4) and Pro dual (4); T2; general: OAI26lib
   IndExact.lean for the Ind finite-limit test and the Pro finite-colimit test; special cases: the
   rest, see Sources). Let H : Ind C → D preserve small filtered colimits.
   - If `C` has finite colimits, H preserves finite colimits iff H∘y does, with no hypothesis on
     `D`. Then H preserves all small colimits.
   - If `D` has small filtered colimits that commute with finite limits, and `C`, `D` have finite
     limits, H preserves finite limits iff H∘y does.
   - If `C`, `D` are preadditive (Ind C with Part II §1(f)) and H∘y is additive, H is additive.
   - General lemma. Let B, E, A be preadditive, i : B → E and F : B → A additive, with every
     X ⊕ X existing in B. Let H′ : E → A and η′ : F → H′∘i be such that, for every Y, the
     H′(a)∘η′_X, a : i(X) → Y, are jointly epimorphic. Then H′ is additive; in particular every
     pointwise left Kan extension of an additive F along an additive i is additive.
   - The Pro duals hold with the roles of limits and colimits exchanged.
4. **Epimorphisms into formal limits** (filed §1(d); T2; special case of the cancellation in (3):
   OAI26lib BSD/P5/Delta/Completion.lean, FiniteObs.ext). Let I be small cofiltered, Z : I → C,
   and u : P → “lim” Z.
   - (1) u is epi iff w ↦ w∘u is injective on Hom(“lim” Z, c(B)) for every B.
   - (2) Sections r_i with π_i∘u∘r_i = π_i make u epi.
   - (3) The instance for a cone V → Z_i and ι : A → V, with the cancellation h∘ι = h′∘ι ⇒ h = h′
     for maps that factor through stages.
5. **Extension-closed essential images** (filed §2(a)–(d); T2; general: OAI26lib Constants.lean,
   the closure instances for Ind.yoneda and Pro.const).
   - For `D` abelian with morphisms in `Type v`, every short exact sequence 0 → y(A) → X →
     y(B) → 0 in Ind D is isomorphic to y of a short exact sequence of `D`. So the essential image
     of `y` is closed under extensions (`CategoryTheory.ObjectProperty.IsClosedUnderExtensions`).
     The same holds dually for `c` in Pro D.
   - If F, G are fully faithful exact functors between abelian categories with extension-closed
     essential images, so is G∘F. More generally, for G fully faithful (not necessarily exact)
     with extension-closed image and S ⊆ B closed under extensions, the objects isomorphic to some
     G(s) are closed under extensions.
   - For `C` abelian and every finite word W, every composite of canonical embeddings (from `C` to
     W(C) or between intermediate stages) is fully faithful and exact, with extension-closed
     essential image.
6. **Detection by comparison transformations** (filed §2(e); T2; general: OAI26lib
   Constants.lean (extension_closed_of_isIso, dup, factors_of_factors_dup, isIso_dup_iff, Ind and
   Pro), BSD/SharedCat/Pro/Inner.lean (mapNatTrans_isIso_of_range, range_of_isIso_left,
   range_of_isIso_right), BSD/P4/Rect/Stability.lean (iso_five)).
   - (i) For exact τ : F → G between abelian categories, the X with τ_X invertible are closed
     under extensions, kernels and cokernels.
   - (ii) There is exactly one δ : Ind(y) → y′ restricting to the comparison of Part II §5(c). If
     δ_Y∘m = y′(f), then f factors through some y(A). δ_X is invertible iff X is a retract of some
     y(A), that is iff X is finitely presentable (`CategoryTheory.Ind.isFinitelyPresentable_iff`).
     For idempotent complete `C` (in particular abelian `C`) this means iff X ∈ essImage y. The
     dual holds for δ′ : c′ → Pro(c).
   - (iii) For any F : C → D and τ : G → H, Pro τ is invertible on the essential image of Pro F
     when every τ_{F(A)} is invertible. Conversely, under the filed factorization hypothesis
     (with H or G fully faithful), invertibility of (Pro τ)_X makes every X → c(A) factor through
     some c(F(P)). This applies to δ and δ′ with no hypothesis on `C`.
7. **Essential image of Ind and Pro of a fully faithful functor** (filed §3(a)–(c); T2; general:
   OAI26lib Range.lean (essImage_iff_factors, essImage_map_iff, Ind and Pro), FullyFaithful.lean).
   - (a) Let `C`, `D` have morphisms in `Type v` and let H : Ind D → Ind C be fully faithful,
     preserving small filtered colimits, with H(y B) ≅ y(U_B) (not natural). Then X ∈ essImage H
     iff every y(A) → X factors through some y(U_B). In particular, for u fully faithful,
     X ∈ essImage (Ind u) iff every y(A) → X factors as y(A) → y(u B) → X. No smallness of `C` or
     `D` is needed.
   - (b) The Pro dual, for H : Pro D → Pro C and for Pro u = `CategoryTheory.Functor.mapPro u`.
   - (c) For a full subcategory, Ind D → Ind C and Pro D → Pro C are fully faithful (corollary).
8. **Extension-closed images of Ind u and Pro u** (filed §3(d); T2; general: OAI26lib
   BSD/SharedCat/Pro/Inner.lean (isIso_ind_dup_iff, isIso_pro_dup_iff and the closure instances)
   for the corollary).
   - For u : D → C fully faithful, `C` abelian with morphisms in `Type v` and essImage u
     extension closed: the essential images of y∘u and Ind u are extension closed in Ind C, and
     those of c∘u and Pro u in Pro C.
   - Corollary: for abelian `C`, the essential images of Pro(y), Pro(c), Ind(y) and Ind(c) are
     extension closed.
   - For every `C`, (Pro δ)_X is invertible iff X ∈ essImage Pro(y), and (Pro δ′)_X iff
     X ∈ essImage Pro(c).
9. **Ind-objects of noetherian and finite-length objects** (filed §4; T2; general: OAI26lib
   Range.lean for (i)⇔(ii); special case: BSD/P3/Stable/Two/Thin.lean). `B` is abelian with
   morphisms in `Type v`, and S ⊆ B is full, closed under isomorphism, with noetherian objects
   (`CategoryTheory.IsNoetherianObject`) and closed under quotients.
   - (a) For X in Ind B, three conditions are equivalent: (i) X ∈ essImage (Ind S → Ind B);
     (ii) every y(A) → X factors through some y(T), T ∈ S; (iii) X ≅ “colim” T over a small
     filtered K with every T_k ∈ S, monomorphic transitions and monomorphic coprojections. The
     filed edge cases (S empty, X = 0) are part of the statement.
   - (b) The image of y(T) → X, T ∈ S, is y(Q) for a quotient Q ∈ S of T. Every subobject of
     y(T) is a directed supremum of y(T_i), T_i ⊆ T. For noetherian T, T′ ↦ y(T′) is an
     isomorphism of subobject lattices. `y` preserves and reflects noetherian objects, and
     `CategoryTheory.length (y T) = CategoryTheory.length T` for every T.
   - Instances: S = the objects of finite length, and S = all noetherian objects.
10. **Epimorphisms onto y(A), monomorphisms out of c(A)** (filed §5(a), (b); T2; general:
    OAI26lib BSD/SharedCat/StdD/Tower.lean (refines_ind, refines_pro) for the first sentences).
    - For `D` abelian, every epimorphism p : X → y(A) admits an epimorphism q : A′ → A and
      s : y(A′) → X with p∘s = y(q).
    - Sharply, for any presentation, p is epi iff some stage map g_k is epi, and then so is every
      later one.
    - The dual holds for monomorphisms c(A) → X in Pro D.
11. **Ext comparison along a fully faithful exact functor** (filed §5(d); T2; general statement
    with no home roadmap). Let F : A → B be fully faithful, additive and exact between abelian
    categories, with `HasExt` on both. Three conditions are equivalent:
    - (1) `CategoryTheory.Abelian.Ext.mapExactFunctor` is bijective in all degrees;
    - (2) every α ∈ Extⁿ_B(FX, FY), n ≥ 1, dies under pullback along F(q) for some epimorphism q
      of A;
    - (3) the dual condition with pushforward along F(m) for a monomorphism m of A.
    - The degree-by-degree form holds as filed.
    - The lifting hypothesis implies (2), and its dual implies (3).
    - Mathlib's `CategoryTheory.Functor.mapExt_bijective_of_preservesProjectiveObjects` and
      `CategoryTheory.Functor.mapExt_bijective_of_preservesInjectiveObjects` are special cases:
      enough projectives preserved by F give the lifting hypothesis.
12. **Ext and bounded derived comparison for the embeddings** (filed §5(c); T2; special cases:
    OAI26lib BSD/SharedCat/StdD/Tower.lean (indFF, proFF, ipFF, pipFF), BSD/P4/Wake/Landing.lean).
    Let `D` be abelian with morphisms in `Type v` and `HasExt` on `D`, Ind D and Pro D.
    - Extⁿ_D(X, Y) → Extⁿ_{Ind D}(yX, yY) and Extⁿ_D(X, Y) → Extⁿ_{Pro D}(cX, cY) are bijective
      for all n.
    - The same holds for every composite of embeddings along a word, given `HasExt` at every
      stage.
    - `CategoryTheory.Functor.mapDerivedCategory` of `y`, `c` and such composites is bijective on
      morphisms between objects isomorphic to bounded complexes.
    - Second variable: Extⁿ_{Ind D}(yX, −) commutes with small filtered colimits, and
      colim_j Extⁿ_D(X, Y_j) ≅ Extⁿ_{Ind D}(yX, “colim” Y). Dually for Pro D with cofiltered
      limits in the first variable.

## Suppliers

All suppliers are on main, in the pinned libraries, or earlier parts of this family. The filed
text asks no supplier for an addition. Every base and Part II clause it cites is in those
roadmaps' filings as cited. None of the three parts is in the merge order yet; it must read base,
Part II, Part III.

- **IndAndProObjects (base; board design #50398, README at board pull request #50426).** Its
  Conventions fix the lettered form: base §N(x) = §N.m. This part cites:
  - §1(b),(d) = 1.2, 1.4 (formal colimits; limits and colimits of Ind C and Pro C);
  - Layer 3 and §3(c) = 3.3 (duality and translation);
  - §4(b),(c) = 4.2, 4.3 (abelian structures);
  - §5(a),(b) = 5.1, 5.2 (exact filtered colimits; filtered colimits of short exact sequences);
  - §6(a),(d),(e),(g) = 6.1, 6.4, 6.5, 6.7 (the ind-embedding; mono/epi; exactness and
    additivity; words).
- **IndAndProObjectsPartII (board design #50458, claimed, no README yet).** This part cites filed
  §1(b),(c),(d),(f), §5(a),(b),(c) and §6(a),(b),(d). These are suggested ids 1.2, 1.3, 1.4, 1.6,
  5.1, 5.2, 5.3, 6.1, 6.2 and 6.4 (Part II's triage map §N(x) = N.m). The design must read Part
  II's README for its final ids.
- **Tau Ceti** (revision cfcbe3f; each name read in the pinned source).
  - `Limits/Indization/Adjunction.lean`: `CategoryTheory.Ind.isRightAdjoint_yoneda` (an instance;
    no named left adjoint and no formula).
  - `Pro/Flatten.lean`: `TauCeti.Pro.limitFunctor`, `constAdj`, `limitFunctorObjMkIso`,
    `limitFunctor_map_lim_map_comp_limitFunctorObjMkIso_hom`, `constAdj_counit_app_mk_π`,
    `flatten`.
  - `Pro/Basic.lean`: `TauCeti.Pro.const.fullyFaithful`, `exists_nonempty_iso_mk`, `hom_ext`,
    `lift`, `π_naturality`.
  - `Pro/Map.lean`: `CategoryTheory.Functor.mapPro`, `CategoryTheory.Functor.FullyFaithful.mapPro`.
  - `Presentable/Ind.lean`: `CategoryTheory.Ind.isFinitelyPresentable_iff`.
  - `Subobject/Length.lean`: `CategoryTheory.length`, `length_eq_of_orderIso`,
    `isNoetherianObject_of_length_ne_top`.
  - `Abelian/Length.lean`: `CategoryTheory.length_le_of_epi`.
  - `Abelian/SerreClass/Noetherian.lean`: `CategoryTheory.isNoetherianObject_of_epi`.
  - Not filed, for §5(d):
    - `Algebra/Homology/Ext/Efface.lean`: `CategoryTheory.Abelian.Ext.exists_epi_mk₀_comp_eq_zero`,
      `CategoryTheory.Abelian.Ext.exists_mono_comp_mk₀_eq_zero` (Stacks Tag 06XU);
    - `Algebra/Homology/Ext/Map/DegreeZero.lean`:
      `CategoryTheory.Abelian.Ext.mapExactFunctor_bijective_zero`;
    - `Algebra/Homology/Ext/Realization.lean`: `CategoryTheory.Abelian.Ext.exists_extClass_eq`
      (Ext¹ classes are classes of short exact sequences, for Step 3).
  - Related, not needed: `CategoryTheory.Adjunction.fullyFaithfulMapDerivedCategory` (a fully
    faithful exact right adjoint with exact left adjoint is derived fully faithful). It does not
    apply to `y` or `c` in general, since the realizations need not exist or be exact.
- **Mathlib** (revision 3b556f8). All 45 filed dotted Mathlib names, and the anonymous instances
  the filing cites by file and line, are present.
  - Kan extensions: `Functor.LeftExtension.IsPointwiseLeftKanExtension` with `.isIso_hom`,
    `Functor.RightExtension.IsPointwiseRightKanExtension`, `Functor.homEquivOfIsLeftKanExtension`.
  - Adjunctions: `hasLimitsOfShape_of_coreflective`, `Adjunction.counit_isIso_of_R_fully_faithful`,
    `Adjunction.leftAdjoint_preservesColimits`, `Adjunction.rightAdjoint_preservesLimits`.
  - Ind presentations and instances: `Ind.yoneda.fullyFaithful`, `Ind.inclusion`,
    `Ind.inclusion.fullyFaithful`, `Ind.yonedaCompInclusion`, `Ind.limCompInclusion`,
    `Ind.colimitPresentationCompYoneda`, `nonempty_indParallelPairPresentation`,
    `IndParallelPairPresentation.parallelPairIsoParallelPairCompIndYoneda`,
    `Limits.isIndObject_iff`, `Limits.IsIndObject.isFiltered`. Also the anonymous instances of
    `Limits/Indization/Category.lean` at lines 236 (`Ind.lim` preserves finite limits), 243
    (finite colimits) and 248 (finite coproducts in Ind C), and of `Limits/Indization/IndObject.lean`
    at line 115 (finality of the presentation index).
  - Finality and smallness: `Functor.Final.colimitIso`, `Functor.Final.hasColimit_of_comp`,
    `Functor.final_of_exists_of_isFiltered_of_fullyFaithful`,
    `IsFiltered.of_exists_of_isFiltered_of_fullyFaithful`, `IsFiltered.final_fst`,
    `IsFiltered.final_snd`, `FinallySmall`, `finallySmall_of_small_weakly_terminal_set`.
  - Colimits: `Limits.colimitFlipCompColimIsoColimitCompColim` (generated by `to_dual` in
    `Limits/Fubini.lean`).
  - Generators and images: `ObjectProperty.IsCoseparating.epi_iff` (non-additive form),
    `Functor.essImage`, `ObjectProperty.IsClosedUnderExtensions`, `IsIdempotentComplete`,
    `Idempotents.isIdempotentComplete_of_abelian`, `yonedaEquiv`.
  - Short complexes: `ShortComplex.push`, `ShortComplex.ShortExact.push` (`ShortComplex/Pushout.lean`),
    `ShortComplex.isIso₂_of_shortExact_of_isIso₁₃`, `ShortComplex.ShortExact.map_of_exact`,
    `ShortComplex.exact_map_iff_of_faithful`, `Abelian.isIso_of_epi_of_isIso_of_isIso_of_mono`,
    `Functor.reflectsMonomorphisms_of_faithful`.
  - Noetherian objects: `IsNoetherianObject` and the instance `WellFoundedGT (Subobject X)`
    (`Subobject/NoetherianObject.lean`, line 56).
  - Ext and derived categories: `Abelian.Ext`, `Abelian.Ext.mapExactFunctor`, `HasExt.standard`,
    `DerivedCategory`, `Functor.mapDerivedCategory`.
  - Not filed, useful: `CategoryTheory.Abelian.Ext.comp_mapExactFunctor` (the last sentence of
    §5(d)); `CategoryTheory.Functor.mapExt_bijective_of_preservesProjectiveObjects` and
    `...OfPreservesInjectiveObjects` (`Ext/MapBijective.lean`, special cases of §5(d)); and
    `CategoryTheory.Ind.isSeparating_range_yoneda`. Its opposite for Cᵒᵖ gives the coseparating
    family of §1(d)(1) without the stagewise argument.
- **Searched and absent.**
  - A named realization `Ind E → E` and the formula L(“colim” F) ≅ colim F.
  - The converses of §1(a).
  - Any universal property of Mathlib's Ind. Mathlib has it only for presheaf categories, in
    `Limits/Presheaf.lean`.
  - Extension closure of essImage y, c or of Ind u, Pro u.
  - Any statement on Ind of noetherian objects.
  - The general §5(d) criterion, and Ext or derived comparisons for `y` or `c`.

## Consumers

- Family roadmaps named in the filing, none yet on main, in a pull request or on the board:
  - CompactResiduesAndPortConstancyPartV §3 (§2);
  - FormalFacesAndTheTowerTestOnPinnedSections §22 (§1);
  - LocalComparisonAndStableLengthsPartIII §3 (§1) and §12 (§3, §4);
  - RestrictionAtFiniteCutoffsAndGlobalMarksPartIII §12 (§5);
  - CellCochainsAndColouredContractionsPartIII and RangeAndSharpnessOfCompactComparisonPartIII.
  The end goal is LeadingTermsOfLFunctionsOfAbelianVarieties.
- Roadmaps on main that could cite it in a later revision but do not need it now:
  - EtaleHomotopyTypes and AdicEtaleGeometry, which work with pro-objects and their limits
    (realization, the universal property of Pro C);
  - AdicSpacesPartII (pro-categories, §R0.19).

## Sources

- **OAI26lib** (certified, licence class author-page, Apache-2.0; the family's key).
  - The Lean development of openai/math at commit 0364b3e, folder
    `lean/OAI/NumberTheory/BirchSwinnertonDyer`. Fourteen files of the filing were read through
    the sources service, plus BSD/SharedCat/StdD/Faithful.lean. None has a sorry, an admit or an
    axiom. Cite by file and declaration name, unbackticked.
  - Every filed line locator points at the declarations named in Final targets; the report lists
    them.
  - **Mislabels** the design must correct, as Part II's triage found for Part II. IndExact.lean
    lines 63–151 are labelled "general" for the finite tests of §1(c)(4). But OAI26lib assumes
    throughout that `D` has small filtered colimits, and for the colimit test also finite
    colimits in `D`. The filed colimit test assumes nothing of `D`, so that half is a special
    case; the finite-limit test matches. In the same way, in IndExact.lean lines 256–279 the Pro
    finite-limit test assumes cofiltered limits and finite limits in `D`, so it is a special case;
    the Pro finite-colimit test matches.
  - **Lead.** BSD/SharedCat/StdD/Faithful.lean (bddFF_of_refines, bddFF_iff) proves, for any fully
    faithful exact functor between abelian categories with the lifting hypothesis of §5(d) or its
    dual, full faithfulness on bounded objects of the standard derived categories. So the derived
    form of §5(c), and the lifting-hypothesis part of §5(d) in derived form, have a general proof
    there. The filing labels them only through special cases. The design may upgrade those Source
    lines.
  - The OAI Ind.map/Pro.map are pointwise Kan extensions; target 2 relates them to Part II §5.
- **Stacks** (certified, open-repository): chapter Derived Categories, Tag 06XU (Lemma 13.27.5,
  classes of Ext as Yoneda extensions, the effacement behind §5(d)) and Tag 0FCL (Lemma 13.17.4, a
  Serre-subcategory criterion of the same lifting shape for D⁻). Both were read in the chapter.
- **KS06**: Kashiwara–Schapira, Categories and Sheaves (2006), DOI 10.1007/3-540-27950-4.
  Uncertified (paywalled), cited by locator only: Section 6.3, the section that the Tau Ceti
  docstrings of the realization give. It is optional background; no route needs it.
- No text is requested: nothing was written to `needs-references.toml`.

## Risks

- **Suppliers not yet designed.** The base is submitted (board pull request #50426) and Part II is
  claimed with no README. Part II's ids are fixed only by its design, and the merge order must put
  base, Part II, Part III in that order.
- **Cycle through Part II.** Part II's filing mentions this part's §1(c). Only this part may state
  the Kan-extension agreement; Part II must not cite it.
- **Tau Ceti modules not built on this worker.** Pro/Basic, Pro/Map, Pro/Flatten,
  Limits/Indization/Adjunction, Presentable/Ind, Subobject/Length, Abelian/Length,
  Abelian/SerreClass/Noetherian and Algebra/Homology/Ext/{Efface, Realization, Map/DegreeZero}
  exist in the pinned source but have no olean here. A `Suggested.lean` importing them cannot be
  elaborated until they are built; ask the operator rather than redefining `Pro`.
- **Universes.** Ind(Ind C) and Pro(Ind C) raise the object universe. `HasExt` on Ind D and
  Pro D (objects in `max u (v+1)`) needs explicit universe arguments, and the realization L of
  target 1 needs `HasFilteredColimitsOfSize.{v, v}`. Target 2 has `D` in arbitrary universes.
- **Instance diamonds.** Target 3's additivity uses Part II's preadditive structure on Ind C,
  which is a named definition, not an instance. Mathlib registers its own for small `C` with
  finite colimits. State additivity relative to the named structure.
- **Derived categories.** Target 12's derived form needs `HasDerivedCategory` on both sides and a
  dévissage on bounded complexes. Mathlib has the t-structure and truncations, and OAI26lib's
  StdD files show one route.
- **Source quality.** OAI26lib is machine-written and unrefereed, read as text and not built. All
  statements are standard (Kashiwara–Schapira, Chapter 6, for the Ind and Pro side; the Stacks
  tags above for Ext). Each has a route from the cited owners.
- No foundation is missing: everything rests on Mathlib's Ind, Ext and derived categories, Tau
  Ceti's Pro and Ext tools, the base and Part II.
