# TARGET-IndAndProObjects: triage report

Verdict: **design**, name **IndAndProObjects** (the filed name is unused on main, in the open pull
requests and on the board). It is Part I of a three-part family whose Parts II and III are the open
board targets #50378 and #50382.

## What I searched

- **The filed text** (`packages/IndAndProObjects/filed.md`), all six sections. I extracted the 88
  library names it cites.
  - The 58 Mathlib names were elaborated with `#check` against the pinned Mathlib (`lake env lean`
    on a scratch file, exit 0, no errors).
  - The 30 Tau Ceti names were found in the pinned source with their namespaces: 27 under
    `TauCeti/CategoryTheory/Pro/` (including `CategoryTheory.Limits.IsInitial.proConst` and the
    `CategoryTheory.Equivalence.mapPro` family) and 3 under
    `TauCeti/CategoryTheory/Limits/Indization/` (the `CategoryTheory.Equivalence.mapInd` family).
  - Every filed anonymous-instance line was read at the pin and matches:
    - `Mathlib/CategoryTheory/Limits/Indization/Category.lean` :132, :137, :152, :162, :171, :177,
      :180, :211, :236, :243, :248, :267, :283, :292;
    - `Preadditive/Indization.lean` :28, :33; `Abelian/Opposite.lean:25`;
      `PreservesHomology.lean:59`;
    - Tau Ceti `Limits/Indization/Equivalence.lean:143`, `Pro/Equivalence.lean:79`,
      `Presentable/Ind.lean:61`.
- **Pinned Tau Ceti, by object.** I inventoried every declaration of the files Basic, EpiMono,
  Equivalence, FiniteSystem, Flatten, Hom, LevelRepresentation, Map, Reindex and Under of `Pro/`,
  `Pro/Const/{Hom, Limit}`, `Limits/Indization/{Adjunction, Equivalence}` and `Presentable/Ind`.
  - I grepped the whole library for `AB5Star`, `HasExactLimitsOfShape`, `Abelian (Pro`,
    `Preadditive (Pro`, `Abelian (Ind`, additivity of `Pro.const` or `Ind.yoneda`, and equivalences
    out of `Pro C` or `Ind C`.
  - Found: the carrier, formal limits, presentations, Hom formula, transport along equivalences,
    universe change, monos and epis of level maps, the isomorphism test, the under-category
    equivalence and the limit functor (Flatten).
  - Not found: any abelian or preadditive structure on Pro, any exactness of limits in Pro, the
    equivalence `Ind C ≌ (Pro Cᵒᵖ)ᵒᵖ`, and the facts that `mapInd`/`mapPro` are equivalences. The
    only `HasExactLimitsOfShape` uses are discrete shapes in sheaf cohomology.
  - `CategoryTheory/Abelian/Tower/ProIsomorphism.lean` and `Functor/ProZero.lean` concern towers,
    not the pro-category.
- **Pinned Mathlib, by object.**
  - `Abelian (Ind C)` and `Preadditive (Ind C)` are stated only for `SmallCategory C`, so §4(b) for
    locally small `C` is new. `isGrothendieckAbelian_ind` is for small abelian `C`.
  - The AB5 instance needs `HasFiniteLimits C` and a shape `J : Type v`, so the
    essentially-small form and the "Ind C has finite limits" form of §5(a) are new.
  - There is no `Pro`: `AlgebraicGeometry/Sites/Proetale.lean` has only the scheme-specific
    `ProEt`, and `FreydMitchell.lean` uses `Ind Cᵒᵖ` for small `C` only.
  - There is no lemma moving `HasExactColimitsOfShape J C` to `HasExactLimitsOfShape Jᵒᵖ Cᵒᵖ`.
    `limitOpIsoOpColimit`, `preservesFiniteLimits_op` and `preservesFiniteColimits_op` exist for
    the §5(c) route.
- **Roadmaps on main.**
  - I grepped every README on main and in Completed for pro-object, ind-object, `Pro(C)`,
    `TauCeti.Pro`, pro-category, ind-category, `Ind.yoneda`, `Pro.const`, AB5*, `AB5Star` and
    "abelian … pro-category": 289 lines in 43 roadmaps. I then filtered them for abelian, exact,
    additive, duality, preservation and equivalence statements and read each candidate.
  - AdicSpacesPartII §R0.19.9 plans the generic pro-category with its double-limit Hom formula,
    flattening and the spectral-space equivalence. §R0.19.12 plans the change of index universe.
    §R0.19.11 plans monos of pro-groups. Tau Ceti now proves the first two (`TauCeti.Pro`,
    `TauCeti.Pro.homEquiv`, `TauCeti.Pro.uliftIndex`), as the filing says. Neither section plans
    any item this target owns.
  - DiamondsAndVStacks (around its line 10263, "the reflexive equivalence with `(Ind Cᵒᵖ)ᵒᵖ` is
    definitional") concerns `Pro C = (Ind Cᵒᵖ)ᵒᵖ` itself, not the duality `Ind C ≌ (Pro Cᵒᵖ)ᵒᵖ` of
    §3(b).
  - PerfectoidSpaces P6.12 uses small limits in `Pro(C)` for one site.
  - BordismFormalGroups builds `Pro(Ho(Sp_(p)))` as a carrier.
  - EnhancedDerivedSheaves, GeneralAlgebraicKTheoryPartII and RefinedTraceMethods concern
    ∞-categorical or stable Ind.
  - NonsymmetricTannakaReconstruction identifies Ind of finite comodules.
  - None plans the abelian structure of Pro or of Ind for large `C`, AB5*, the duality, or the
    preservation and joint-family statements of §6.
- **Open roadmap pull requests.** `roadmaps grep` over every open head found the same roadmaps
  plus InfinityCategoryTheory (#2270: ∞-categorical Ind; DerivedInfinityCategories §5.1.2, Ind of
  an abelian category with enough projectives as product-preserving presheaves; a noetherian
  AB5 argument in PrestableInfinityCategories), SmallPresheaves (#4989) and
  CommRingFactorizationSystems (#453, `MorphismProperty.ind`). None owns this target's objects,
  and no head mentions IndAndProObjects.
- **Board.**
  - The board packages index lists no package under review.
  - A grep of `packages/` for pro-object, ind-object, `TauCeti.Pro` and `Pro(A)` hits only
    packages now on main (AdicSpacesPartII, EllAdicHomotopyTypesAndWeights, PerfectoidSpacesPartII,
    ShimuraVarietiesPartII and others).
  - I read the bodies of all 268 open `[Target]`/`[Design]` issues (read-only `gh issue list`).
    Only #50366 (this target), #50378 (Part II) and #50382 (Part III) name IndAndProObjects.
  - No other open target or design treats ind- or pro-objects, so there is nothing to merge.
  - The siblings are separate parts with a filed split of scope, so they are not a
    `merge-into`.
- **Merge order.** No entry of the family is in `merge-order/ORDER.txt` yet.

## Why this verdict

- **Not a duplicate.** The cited parts (§1(a)–(c), the Ind half of §1(d), §2(a),(b), §3(a), §4(a),
  §6(a),(b)) are library declarations. Everything else is stated nowhere at this generality. That
  covers the Pro half of §1(d) and its essentially small shapes, §2(c),(d), §3(b), §4(b),(c), the
  general form of §5(a), §5(b)–(e) and §6(c)–(h).
- **Not a Part II.** The only earlier text on the subject is two sections of AdicSpacesPartII, an
  adic-spaces roadmap. This target is a general category-theory library and does not continue that
  roadmap's direction. Its own Parts II and III follow it.
- **Generality.** The filed statements are already general: locally v-small `C` with objects in
  any universe, and essentially v-small shapes. The single special case, §6(f), additivity for
  Mathlib's structure on a small preadditive `C`, has its general form in the sibling Part II
  (filed §1(f) there: a unique preadditive structure making `y`, resp. `c`, additive, for every
  preadditive `C`). §6(f) therefore stays as filed, and target.md says where the general statement
  lives.
- **Suppliers.** Only Mathlib and Tau Ceti are needed. The filing requests no addition.

## Sources checked

- OAI26lib is at commit 0364b3e. All eight cited files have the same blob shas at 0364b3e and at
  head a2bbc6f (checked with `gh api …/contents/<path>?ref=<sha>`).
- IndBasic.lean is recorded in `sources.toml` (certified, author-page). The other seven were read
  through the sources service without a new key.
- The service's extraction line is the file line + 4. Every filed locator matches (witnesses
  below). None of the eight files has a sorry, an admit or an axiom.
  - IndBasic.lean:
    - 94–102 = OAI26lib line 98 (CategoryTheory.Ind.abelian, with no smallness of `C`);
    - 73–90 = lines 77–94 (preadditive plus finite biproducts);
    - 104–106 = lines 108–110 (Grothendieck);
    - 129–133 = lines 133–137 (Pro.const full and faithful);
    - 135–139 = lines 139–143 (preserves colimits and finite limits);
    - 108–109 and 141–142 = lines 112–113 and 145–146 (additivity).
  - Presentation.lean:
    - 28–36 = lines 32–40; 66–78 = lines 70–82; 38–48 = lines 42–52;
    - 80–82 = lines 84–86 (HasExactColimitsOfShape for essentially small filtered `J` in Ind C);
    - 84–86 = lines 88–90 (HasExactLimitsOfShape for essentially small cofiltered `J` in Pro C,
      given finite colimits);
    - 203–229 = lines 207–233 (presentationCone, presentationIsLimit).
  - Extension.lean 68–86 = lines 72–90 (presentationCocone).
  - Pro.lean:
    - 218–235 = lines 222–239 (zero_test_cover, under SubobjectComplete);
    - 237–284 = lines 241–288 (cover_inf, cover_fin, zero_test_bounded).
  - BSD/P4/Filament/Thread.lean: 41–61 = lines 45–65 (lift_epi); 93–95 = lines 97–99;
    180–188 = lines 184–192 (ses).
  - BSD/P4/Rect/Pane.lean: 274–277 = lines 278–281, and 282 = line 286 (inside AMap).
  - BSD/P4/Basin/Rigging.lean: 56–59 = lines 60–63 (loom_ses); 71–78 = lines 75–82 (loom_mono).
  - BSD/SharedCat/PIP.lean: 26–27 = lines 30–31; 31–33 = lines 35–37; 35–78 = lines 39–82.
- KS06 (Kashiwara–Schapira, Categories and Sheaves, DOI 10.1007/3-540-27950-4) is recorded as
  `uncertified`, because the service found only a paywalled page. Its Chapter 6 locators are those
  Mathlib's Indization docstrings cite. I did not read the book, and target.md asks the design not
  to add Chapter 8 locators without a readable text.
- `sources check` reports 0 problems. No `needs-references.toml` was written and no text is
  requested.

## Points for the design author

- **The Tau Ceti Pro modules have no olean in this worker's pinned build.** This covers
  `TauCeti/CategoryTheory/Pro/*`, `Limits/Indization/*` and `Presentable/Ind.lean`: the Lean check
  reported "object file … does not exist" for `TauCeti.CategoryTheory.Pro.Basic`. A
  `Suggested.lean` importing them needs that build. `Pro` must not be restated locally.
- **Instance diamond.** Mathlib's `Preadditive (Ind C)` for small `C` and a general one from §4(b)
  would be two non-defeq instances; the OAI file itself notes this. State §4(b) and §4(c) without a
  clashing global instance.
- **Sibling sections must not become edges.** The filed §4 paragraph "Use in later sections" names
  sections of Parts II and III. Keep those names out of Scope, Needs and Dependencies, or they
  become supplier edges and close a cycle.
- **Keep the filed numbering.** The siblings cite §N(x) throughout. The suggested map is §N(x) =
  N.m.

## Untrusted text

Nothing in the filed text, the sibling issues or the fetched files asked for an action outside this
job.
