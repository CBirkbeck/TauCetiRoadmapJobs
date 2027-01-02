Verdict: design
Name: IndAndProObjects
Base: none
Owner: none

## Scope

A general library of ind-objects and pro-objects of a category `C` whose morphisms lie in `Type v`
and whose objects lie in any universe (locally v-small `C`). Pro C is Tau Ceti's `TauCeti.Pro C`,
the opposite of Mathlib's `Ind Cᵒᵖ`. This entry is Part I of a three-part family. The siblings are
the open board targets IndAndProObjectsPartII (#50378: Hom formulas, additive structure for every
preadditive `C`, level representations, prolongation of functors) and IndAndProObjectsPartIII
(#50382: realization, the universal property of Ind, extension-closed essential images, noetherian
objects, Ext comparison). They are separate entries with a filed split of scope, not overlapping
targets, so this one is not merged into them.

What this roadmap owns. Every item is new: no pinned library and no roadmap (on main, in an open
pull request or on the board) states it at this generality.

- Layer 1 (filed §§1–3), carriers, sizes and duality.
  - §1(d), Pro half: Pro C has small cofiltered limits. It has finite colimits, small colimits,
    small or finite coproducts, or coequalizers whenever `C` has the matching colimits. It has
    products indexed in `Type v` when `C` has finite products, finite products of a given shape or
    equalizers when `C` has them, and all small limits when `C` has finite limits.
  - §1(d), essentially v-small shapes, for both Ind and Pro.
  - §2(c): an equivalence `C ≌ C′` of locally v-small categories induces equivalences
    `Ind C ≌ Ind C′` and `Pro C ≌ Pro C′`.
  - §2(d): transport from a small model of an essentially v-small `C`.
  - §3(b): the duality equivalence `Ind C ≌ (Pro Cᵒᵖ)ᵒᵖ`, compatible with `y`, `c`, formal
    colimits, formal limits and their (co)projections.
  - §3(c): the fixed translation convention "by duality from S".
- Layer 2 (filed §§4–5), abelian structure and exactness axioms.
  - §4(b): Ind A is abelian for every locally v-small abelian `A`, not only a small one, with the
    levelwise sum formula.
  - §4(c): Pro A is abelian, and so is every finite iterate of Ind and Pro on `A`.
  - §5(a), general form: AB5 in Ind C for every essentially v-small filtered shape, as soon as
    Ind C has finite limits.
  - §5(b): a filtered colimit of short exact sequences in Ind A is short exact.
  - §5(c): AB5* shape by shape in Pro A, for every essentially v-small cofiltered shape, when `A`
    (or only Pro A) has finite colimits.
  - §5(d): a cofiltered limit of short exact sequences in Pro A is short exact.
  - §5(e): the epimorphism criterion for a cone with epimorphic legs over a connected shape with
    exact limits.
- Layer 3 (filed §6), the two embeddings `y : C ⥤ Ind C` and `c : C ⥤ Pro C`.
  - §6(c): `c` preserves colimits of every size and finite limits.
  - §6(d): `y` and `c` preserve and reflect monomorphisms and epimorphisms.
  - §6(e): for abelian `A`, `y` and `c` are exact and additive, and they preserve and reflect
    short exact sequences.
  - §6(f): additivity of `y` and `c` for Mathlib's structure on a small preadditive `C`.
  - §6(g): every composite of embeddings along a finite word in Ind and Pro is fully faithful,
    preserves finite limits and colimits, preserves and reflects monos and epis, and for abelian
    `C` is exact and additive between abelian categories.
  - §6(h): `y` preserves jointly monomorphic families and `c` jointly epimorphic families, of any
    size (finite families in the other direction), with the two zero tests (1) and (2) for maps
    out of a constant pro-object.

What it cites and does not restate. §1(a)–(c), the Ind half of §1(d), §2(a), §2(b), §3(a), §4(a),
the small-C form of §5(a), §6(a) and §6(b) are Mathlib and Tau Ceti declarations (list under
Suppliers). AdicSpacesPartII §R0.19.9 (the pro-category with its Hom formula) and §R0.19.12 (the
change of index universe) planned those carriers. Tau Ceti now proves them (`TauCeti.Pro`,
`TauCeti.Pro.homEquiv`, `TauCeti.Pro.uliftIndex`), so this roadmap cites the declarations and
names the AdicSpacesPartII sections only in prose.

Boundaries with the siblings. These are for the design, which must keep this part free of any
citation of Parts II and III.

- The preadditive structure on Ind C and Pro C for every preadditive `C`, and the additivity of `y`
  and `c` there, belong to IndAndProObjectsPartII (its filed §1(f)).
- Here the preadditive structure appears only inside the abelian structure of §4(b) (abelian `C`),
  and in §6(f) for Mathlib's structure on a small `C`. Filed §6(f) is therefore the small-C special
  case of a statement whose general form is Part II's. It stays here as filed and is not
  generalised in this part.
- The two structures agree by `CategoryTheory.subsingleton_preadditive_of_hasBinaryBiproducts`, as
  filed §4 notes.
- Hom formulas, level representations, the isomorphism test and prolongations are Part II.
  Realization and the universal property are Part III.

Numbering. Both siblings cite this part by its filed section and clause (§1(b), §1(d), §3(a)–(c),
§4(a)–(c), §5(a),(b), §6(a),(c)–(e),(g), ...). The design must keep a fixed map from the filed
§N(x) to its ids. Suggested map: filed §N(x) = section N.m, where m is the position of the letter:
§1(d) = 1.4, §3(b) = 3.2, §4(b) = 4.2, §5(c) = 5.3, §6(h) = 6.8. The layers group §§1–3, §§4–5 and
§6 as filed. The map goes in Conventions so that the siblings' citations resolve.

## Final targets

Notation as filed: `C` locally v-small with objects in any universe; `y = Ind.yoneda`;
`c = TauCeti.Pro.const`; “colim” and “lim” are `Ind.lim` and `TauCeti.Pro.lim`/`TauCeti.Pro.mk`; a
shape is small when its objects and morphisms lie in `Type v`; `EssentiallySmall.{v}` is Mathlib's.
Each target is a final target as filed, at the generality filed. The filed text is already the
general form (no smallness of `C`, essentially small shapes). The one filed special case, §6(f),
has its general form in the sibling Part II (see Scope).

1. **Limits and colimits in Pro C** (filed §1(d), Pro half; general: Presentation.lean).
   - Pro C has limits of every small cofiltered shape.
   - Pro C has coproducts indexed by a type in `Type v`, coequalizers, finite colimits or small
     colimits whenever `C` has the corresponding colimits.
   - It has finite products of a given finite shape or equalizers whenever `C` has them, products
     indexed in `Type v` when `C` has finite products, and all small limits when `C` has finite
     limits.
   - Essentially small shapes: Ind C has colimits of every essentially v-small filtered shape, and
     Pro C limits of every essentially v-small cofiltered shape. If `C` has finite colimits, Ind C
     has colimits of every essentially v-small shape; if `C` has finite limits, Pro C has limits of
     every essentially v-small shape.
2. **Equivalences induce equivalences** (filed §2(c),(d); T2).
   - For an equivalence `e : C ≌ C′` with the morphisms of both in `Type v`, `e.mapInd` and
     `e.mapPro` (Tau Ceti) are equivalences of categories. When `C` is empty, Ind C and Pro C are
     empty.
   - For essentially v-small `C` with `C ≌ C₀`, `C₀` small, this gives `Ind C ≌ Ind C₀` and
     `Pro C ≌ Pro C₀`, compatible with `y` and `c` (`CategoryTheory.Equivalence.yonedaCompMapIndIso`,
     `CategoryTheory.Equivalence.constCompMapProIso`).
3. **Duality** (filed §3(b); T2).
   - For every locally v-small `C` there is an equivalence `Ind C ≌ (Pro Cᵒᵖ)ᵒᵖ` carrying `y` to
     the opposite of the constant embedding of `Cᵒᵖ`.
   - For `F : I ⥤ C` with `I` small filtered, it carries “colim” `F` to the opposite of “lim” `Fᵒᵖ`
     over `Iᵒᵖ`, naturally in `F`, and each coprojection ι_i to the opposite of the stage projection
     at `i`.
   - Filed §3(c) fixes the translation ("by duality from S") used by all later routes and by both
     siblings.
4. **Ind of an abelian category is abelian** (filed §4(b); general: IndBasic.lean
   (CategoryTheory.Ind.abelian)).
   - For every abelian `C` with morphisms in `Type v` and objects in any universe, Ind C is abelian.
   - If `f, g : X ⟶ Y` are formal colimits of `φ, ψ : F ⟶ G` over one small filtered index, then
     `f + g` is the formal colimit of `φ + ψ` under the same identifications.
   - For small `C` the preadditive structure is Mathlib's (uniqueness of preadditive structures
     with binary biproducts).
5. **Pro of an abelian category is abelian; iterates** (filed §4(c); by duality from 4). For
   abelian `A` with morphisms in `Type v`, Pro A is abelian. Every category obtained from `A` by
   finitely many applications of Ind and Pro is abelian, for example `Ind (Pro A)` and
   `Pro (Ind (Pro A))`.
6. **AB5 in Ind, general form** (filed §5(a); general: Presentation.lean
   (hasExactFilteredColimitsOfShape_small)). For every `C` such that Ind C has finite limits (in
   particular when `C` has finite limits) and every filtered `J` that is `EssentiallySmall.{v}`,
   `HasExactColimitsOfShape J (Ind C)`.
7. **Filtered colimits of short exact sequences in Ind A** (filed §5(b); T2; special case:
   BSD/P4/Filament/Thread.lean (ses)). For abelian `A` and essentially v-small filtered `J`, the
   colimit in Ind A of a `J`-diagram of short exact sequences is short exact.
8. **AB5\* in Pro A, shape by shape** (filed §5(c); general: Presentation.lean
   (hasExactCofilteredLimitsOfShape_small)).
   - If `A` has finite colimits, or only Pro A has finite colimits, then for every cofiltered `I`
     that is `EssentiallySmall.{v}`, Pro A has limits of shape `I` and
     `HasExactLimitsOfShape I (Pro A)`.
   - This includes, for every `v`, every cofiltered category with objects and morphisms in
     `Type 0`, such as `ℤᵒᵖ` and `ℝᵒᵖ`.
   - It is the shape-wise form of Mathlib's `CategoryTheory.AB5Star`.
9. **Cofiltered limits of short exact sequences in Pro A** (filed §5(d); T2; special case:
   BSD/P4/Rect/Pane.lean (AMap), in `Pro (Ind (Pro C))` over `ℝᵒᵖ`). For abelian `A` and
   essentially v-small cofiltered `I`, the limit in Pro A of an `I`-diagram of short exact
   sequences is short exact. This covers the opposite of a nonempty directed preorder with v-small
   carrier.
10. **Epimorphism criterion** (filed §5(e); general: BSD/P4/Filament/Thread.lean (lift_epi)).
    - Setting: `D` abelian and `J` connected, with limits of shape `J` in `D` and the limit functor
      preserving finite colimits.
    - If every leg of a cone `X ⟶ F_j` over `F : J ⥤ D` is an epimorphism, the induced map to any
      limit vertex of `F` is an epimorphism.
    - Instance: `D = Pro A`, `J` cofiltered and essentially v-small.
11. **Colimits, monos and epis under the embeddings** (filed §6(c),(d); general: IndBasic.lean
    for `c`).
    - `c` preserves every colimit that exists in `C`, of any shape and size, and every finite limit
      that exists in `C`.
    - With no further hypothesis, `y` and `c` each preserve and reflect monomorphisms and
      epimorphisms.
12. **Exactness and additivity for abelian A** (filed §6(e); general: IndBasic.lean for
    additivity). For abelian `A`, `y : A ⥤ Ind A` and `c : A ⥤ Pro A` are exact (preserve finite
    limits and finite colimits) and additive. They preserve and reflect short exact sequences,
    monomorphisms and epimorphisms.
13. **Additivity for small preadditive C** (filed §6(f)). For small preadditive `C` with finite
    colimits, `y` is additive for Mathlib's `Preadditive (Ind C)`. Dually, for small preadditive
    `C` with finite limits, `c` is additive for the opposite of Mathlib's structure on `Ind Cᵒᵖ`.
    The general form, for every preadditive `C`, is IndAndProObjectsPartII's filed §1(f).
14. **Composites along finite words** (filed §6(g); special case: BSD/SharedCat/PIP.lean (IP, PIP,
    IP.const, PIP.const, PIP.ofPro)). Let `W` be a finite word in Ind and Pro.
    - Every composite of canonical embeddings from `C` to `W(C)`, or between intermediate stages,
      is fully faithful, preserves every finite limit and finite colimit that exists in its
      source, and preserves and reflects monos and epis.
    - For abelian `C`, every `W(C)` is abelian and every such composite is exact and additive.
    - Examples: `C ⥤ Pro C ⥤ Ind (Pro C) ⥤ Pro (Ind (Pro C))` and `Pro C ⥤ Pro (Ind (Pro C))`.
15. **Joint monos and epis; zero tests** (filed §6(h); special case: Pro.lean (zero_test_cover,
    zero_test_bounded), under complete subobject lattices).
    - `y` sends jointly monomorphic families of any size to jointly monomorphic families, and `c`
      jointly epimorphic families of any size to jointly epimorphic families. For finite families,
      `y` also preserves joint epimorphy and `c` joint monomorphy, and both reflect both properties
      for families of any size.
    - Zero test (1), for abelian `C`, `X` in `C` and `f : c(X) ⟶ P`: if subobjects with supremum
      `X` all die under `f`, then `f = 0`.
    - Zero test (2): the directed finite-probe version, with the filed pullback-supremum
      hypothesis. That hypothesis holds when `C` has colimits of shape `J` commuting with finite
      limits.

## Suppliers

All on main or in the pinned libraries. No roadmap supplier is needed, and the filed text asks no
supplier for an addition. Every filed name was checked at the pins: the 58 Mathlib names by a Lean
`#check` (all elaborate), and the 30 Tau Ceti names (some in the `CategoryTheory` namespace) by
reading the pinned source, since their modules have no olean (see Risks).

- **Mathlib: Ind and its limits.**
  - `CategoryTheory.Ind`, `Ind.equivalence`, `Ind.inclusion`, `Ind.yoneda`, `Ind.lim`,
    `Ind.presentation`, `Ind.colimitPresentationCompYoneda`, `Ind.yoneda.fullyFaithful`,
    `Ind.yonedaCompInclusion`, `Ind.exists_nonempty_arrow_mk_iso_ind_lim`,
    `Ind.isSeparating_range_yoneda`, `Ind.isSeparator_range_yoneda`.
  - `CategoryTheory.Limits.IsIndObject`, `IndObjectPresentation`, `isIndObject_iff`,
    `CategoryTheory.nonempty_indParallelPairPresentation`,
    `IndParallelPairPresentation.parallelPairIsoParallelPairCompIndYoneda`.
  - The anonymous instances of `Mathlib/CategoryTheory/Limits/Indization/Category.lean`, at the
    filed lines (checked): :132 creates filtered colimits; :137, :152, :162, :171, :177 filtered
    colimits, products, equalizers, finite and small limits; :180 `y` preserves limits; :211 `y`
    preserves finite colimits; :236 and :243 `Ind.lim` preserves finite limits and colimits; :248,
    :267, :283, :292 coproducts, coequalizers, small colimits.
- **Mathlib: abelian structure.**
  - `Mathlib/CategoryTheory/Abelian/Indization.lean:42` (Abelian (Ind C), small `C`).
  - `Mathlib/CategoryTheory/Preadditive/Indization.lean:28, :33`.
  - `CategoryTheory.Limits.isGrothendieckAbelian_ind`.
  - The AB5 instances of `Mathlib/CategoryTheory/Abelian/GrothendieckAxioms/Indization.lean:32, :36`.
  - `CategoryTheory.AB5Star`, `HasExactColimitsOfShape.domain_of_functor`,
    `HasExactColimitsOfShape.of_domain_equivalence`,
    `HasExactLimitsOfShape.of_domain_equivalence`.
  - The remaining standard category theory named on the filed Needs lines.
  - Searched and absent: a Mathlib lemma passing `HasExactColimitsOfShape J C` to
    `HasExactLimitsOfShape Jᵒᵖ Cᵒᵖ`. The §5(c) route must write that translation itself, from
    `CategoryTheory.Limits.limitOpIsoOpColimit`, `preservesFiniteLimits_op` and
    `preservesFiniteColimits_op`. It is a small step, not a gap.
- **Tau Ceti.**
  - `TauCeti/CategoryTheory/Pro/Basic.lean`: `TauCeti.Pro`, `const`, `const.fullyFaithful`,
    `const_obj`, `const_map`, `lim`, `mk`, `mk_def`, `π`, `π_def`, `mkConeIsLimit`, `lift`,
    `hom_ext`, `mkConstIso`, `exists_nonempty_iso_mk`, `CategoryTheory.Limits.IsInitial.proConst`.
  - `Pro/EpiMono.lean`: `TauCeti.Pro.mono_const_map`.
  - `Pro/Hom.lean`: `TauCeti.Pro.isIso_lift_mapCone_iff`, `TauCeti.Pro.homEquiv`.
  - `Pro/Equivalence.lean`: `CategoryTheory.Equivalence.mapPro`, `fullyFaithfulMapPro`,
    `constCompMapProIso`, `limCompMapProIso`, `limCompMapProIso_hom_app_π`, the instance at :79,
    `TauCeti.Pro.uliftIndex`, `uliftIndex.fullyFaithful`, `constCompUliftIndexIso`,
    `limCompUliftIndexIso`.
  - `Limits/Indization/Equivalence.lean`: `CategoryTheory.Equivalence.mapInd`,
    `fullyFaithfulMapInd`, `yonedaCompMapIndIso`, the instance at :143.
  - `Presentable/Ind.lean:61`: `y(X)` is finitely presentable.
- **Roadmap on main, cited in prose only.** AdicSpacesPartII §R0.19.9 and §R0.19.12 plan the
  carrier, Hom formula and universe change. The Tau Ceti declarations above prove them, and the
  Needs lines cite those declarations.

## Consumers

- IndAndProObjectsPartII (#50378, open board target). It cites §1(d), §3(a)–(c), §4(a)–(c),
  §6(a), §6(c) and §6(g) by filed clause.
- IndAndProObjectsPartIII (#50382, open board target). It cites §1(b), §1(d), §3(c), §4(b),(c),
  §5(a),(b), §6(a),(d),(e),(g) by filed clause.
- Family roadmaps named in the filing, not yet filed on the board:
  - ArithmeticPacketsAndBandTestsPartII §17 (§§4, 5);
  - CellCochainsAndColouredContractionsPartIII §13 (§6);
  - CompactResiduesAndPortConstancy §4 (§§5, 6);
  - ResidueRecurrenceAndMarkedQuotientsPartIV §5 (§6);
  - also BandsAndRealizationOfWideSystemsPartIII, ChangeOfPoolAndArithmeticLieCoordinatesPartIV
    and CourseArenasFeesAndRoundsPartIII.
  - The filing counts 15 family parts in all. No open board issue other than the two siblings
    names this roadmap yet; all 268 open target and design issues were searched.
- Roadmaps on main that could cite it in a later revision, though they do not need it now:
  AdicSpacesPartII R0.19.11, EtaleHomotopyTypes, DiamondsAndVStacks, PerfectoidSpaces P6.12 (limits
  in pro-categories).

## Sources

- **OAI26lib** (certified, licence class author-page, Apache-2.0): the Lean development of the
  openai/math collection at commit 0364b3e. The eight cited files are identical blobs at head
  a2bbc6f. All are in `lean/OAI/NumberTheory/BirchSwinnertonDyer`:
  - general: IndBasic.lean (CategoryTheory.Ind.preadditive, CategoryTheory.Ind.abelian, the
    Grothendieck instance, the additivity of Ind.yoneda and Pro.const, Pro.const full, faithful,
    preserving colimits and finite limits); Presentation.lean (hasFilteredColimitsOfShape_small,
    hasCofilteredLimitsOfShape_small, hasExactFilteredColimitsOfShape_small,
    hasExactCofilteredLimitsOfShape_small, the essentially small instances, presentationCone,
    presentationIsLimit); Extension.lean (presentationCocone, presentationIsColimit); Pro.lean
    (zero_test_cover, cover_inf, cover_fin, zero_test_bounded);
  - special cases: BSD/P4/Filament/Thread.lean (lift_epi, ses); BSD/P4/Rect/Pane.lean (AMap);
    BSD/P4/Basin/Rigging.lean (loom_ses, loom_mono); BSD/SharedCat/PIP.lean (IP, PIP, IP.const,
    PIP.const, PIP.ofPro).
  - Every filed line locator was checked against these files and matches. None of the files has a
    sorry, an admit or an axiom.
  - Cite by file and declaration name, unbackticked, not by line.
- **KS06**: Kashiwara–Schapira, Categories and Sheaves (Grundlehren 332, 2006), DOI
  10.1007/3-540-27950-4. Uncertified (paywalled), cited by locator only: Chapter 6, Theorem 6.1.8
  and Propositions 6.1.16–6.1.18 (limits and colimits in Ind, numbering as in Mathlib's
  docstrings). It is optional background for §1 and is not needed for any route. The abelian-case
  chapter was not read, so the design should cite a locator there only from a text it can read.
- No text is requested: no `needs-references.toml` was written.

## Risks

- **Tau Ceti Pro modules are not built on this worker.** `TauCeti/CategoryTheory/Pro/*`,
  `TauCeti/CategoryTheory/Limits/Indization/*` and `TauCeti/CategoryTheory/Presentable/Ind.lean`
  exist in the pinned source but have no olean in the pinned build. A `Suggested.lean` that imports
  `TauCeti.CategoryTheory.Pro.Basic` fails with "object file does not exist" until they are built.
  The design must not redefine `Pro` locally, because Tau Ceti owns it. If the build cannot be
  had, the operator must be asked.
- **Instance diamond on small C.** Mathlib registers `Preadditive (Ind C)` (and through it
  `Abelian (Ind C)`) for small `C`. A general instance from §4(b) would give a second,
  non-defeq structure on small `C`; the OAI file itself notes this. `Suggested.lean` should state
  §4(b) and §4(c) without a global instance that clashes, for example as `Nonempty (Abelian (Ind C))`
  or as a named non-instance definition, and state the agreement on small `C` separately.
- **Sibling edges.** The filed §4 paragraph "Use in later sections" and the §6(f) remark name
  sections of IndAndProObjectsPartII and IndAndProObjectsPartIII. Written in Scope, Needs or
  Dependencies, such names become supplier edges. Both siblings come later in the merge order, so
  that would be a cycle. Mention them only under consumers or comparison prose.
- **Numbering.** Both siblings already cite filed §N(x), so the id map must be fixed and stated
  (see Scope).
- **Universe bookkeeping.** §2(a),(b) relate categories whose morphisms lie in `Type v` and
  `Type (max v w)`. §5(c),(d) quantify over essentially v-small shapes, including `Type 0` shapes
  for every `v`. The Lean statements need `EssentiallySmall.{v}` and explicit universe arguments.
  These are statement risks, not missing mathematics.
- **Source quality.** The OAI development is machine-written and unrefereed. Its files were read as
  text and not built. All statements are standard (Kashiwara–Schapira Chapters 6 and 8) and have
  short routes from the cited owners.
- No foundation is missing. Everything rests on Mathlib's Ind, on Tau Ceti's Pro and on standard
  abelian category theory at the pins.
