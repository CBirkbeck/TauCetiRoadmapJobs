# Triage report: TARGET-IndAndProObjectsPartIII (board issue #50382)

Verdict: **part-ii**, name IndAndProObjectsPartIII, base IndAndProObjects.

## Why this verdict

- The target continues the family IndAndProObjects (base, board design #50398, submitted as board
  pull request #50426) and IndAndProObjectsPartII (board design #50458, claimed), in the same
  direction. Both earlier parts say that realization, the universal property of Ind C and the
  abelian refinements are left to this part:
  - the base's "Scope and ownership" and "Downstream consumers" sections;
  - Part II's triage Scope.
- Every cited base and Part II clause is in those filings. This part needs nothing from a later
  part. So it is a Part II-style continuation. Following the board convention, the Base line names
  the Part I roadmap.
- No open target or design plans the same theory. No roadmap or library owns it. The searches
  are below.

## Consolidation (step 0)

I compared the target, by mathematical object, with every open target and design in the brief:

- **DESIGN-IndAndProObjects and DESIGN-IndAndProObjectsPartII.** These are siblings with
  disjoint scope.
  - The base README at board pull request #50426 (head d8baf46) was read in full for Layers 5–6
    and its ownership sections.
  - Base §5.5 (epimorphisms onto a limit over a connected shape, abelian) and §6.8 (jointly
    mono/epi families, zero tests) differ from filed §1(d). §6.5/§6.7 (exactness of `y`, `c` and
    their composites) are used, not restated.
  - Part II owns the Hom formulas, compactness, §1(d)'s idempotent-complete description of
    finitely presentable objects, the prolongations and their exactness. This part cites those.
- **Other board packages.** I grepped every `packages/*/target.md` and `filed.md` for ind/pro
  objects, `IsClosedUnderExtensions`, closure under extensions, `mapExactFunctor` and
  realization functors. There were hits only in:
  - PairedComplexesAndTheCapacityDeterminantPartVII, which uses the base's abelian structures and
    embeddings;
  - CoherentArithmeticCategoriesPartII and TensorAbelianEnvelopesPartIII, with unrelated
    extension-closed classes;
  - ControlledMatricesAndLicensedPresentations, which only mentions this target as a non-owner.
  None overlaps. So no merge.

## Ownership searches (step 1)

- **Roadmaps (main and open pull requests)**, with `roadmaps grep -i`:
  - `IndAndProObjects` (no match anywhere);
  - `Ind\.yoneda`; `isRightAdjoint_yoneda|limitFunctor|constAdj`; `universal property of (the )?Ind`;
  - `locally noetherian`; `mapExactFunctor`; `mapDerivedCategory`; `effac`;
  - `IsClosedUnderExtensions`;
  - `essential image of (Ind|Pro)|Ind of a fully faithful|fully faithful.*Ind\(`;
  - `Ext.*Ind ?\(|D\^b\(Ind|Ind-objects of (noetherian|finite length)`.

  Findings, none an owner:
  - PrestableInfinityCategories §1.3 (pull request #2270) plans locally Noetherian Grothendieck
    abelian categories: the three equivalent conditions (SAG Prop. C.6.8.4) and A ≃ Ind(A₀) (SAG
    Cor. C.6.8.8, as that README cites it). Filed §4 is about Ind B for an arbitrary abelian B and
    the essential image of Ind S inside it. It has no Grothendieck hypothesis and is a different
    statement. Neighbour.
  - RealizationAndSimpleMindedCollections §4.5 (pull request #3787; merge order line 606) plans
    BBD Prop. 3.1.16: for a triangulated Dᵇ(A) → D extending a heart, equivalence iff Ext
    bijections iff effaceability. Filed §5(d) is the abelian statement for a fully faithful exact
    A → B, with no t-structure. Neither implies the other without a weak-Serre hypothesis on the
    image. Neighbour.
  - PresentableInfinityCategories §5.7 (pull request #2270) and the Ind lanes of
    EnhancedDerivedSheaves (main and pull requests) treat ∞-categorical Ind and its universal
    property. They are not Mathlib's 1-categorical Ind, and the base excludes ∞-categorical Ind.
  - AdicEtaleGeometry, AdicSpacesPartII, PerfectoidSpaces, NonsymmetricTannakaReconstruction and
    EtaleHomotopyTypes use `Ind.yoneda` or pro-objects but state none of the targets.
  - `mapExactFunctor` and `mapDerivedCategory` appear in SchemeAndStackFoundations,
    ComplexComparisonPartII, DerivedModuleAlgebra and VectorBundlesAndIsocrystalsPartII. These are
    uses for specific functors. No general comparison criterion is stated there.
  - `IsClosedUnderExtensions` hits (EtaleCohomologyFoundations, EnhancedDerivedSheaves,
    TiltingTheory, SpectralSequencesAndConvergence, BridgelandStability) concern other classes.
- **Merge order and board index.** Neither IndAndProObjects nor its parts is in `ORDER.txt` yet.
  The board-packages index lists no package under review. None of the filed consumers
  (CompactResiduesAndPortConstancyPartV, FormalFacesAndTheTowerTestOnPinnedSections,
  LocalComparisonAndStableLengthsPartIII, RestrictionAtFiniteCutoffsAndGlobalMarksPartIII,
  CellCochainsAndColouredContractionsPartIII, RangeAndSharpnessOfCompactComparisonPartIII) exists
  on main, in the open-pull-request list or on the board.
- **Mathlib (3b556f8).**
  - `Limits/Indization/*` has no universal property, no Kan extension along `Ind.yoneda` and no
    realization.
  - `Limits/Presheaf.lean` has the universal property for presheaf categories only.
  - `Generator/Indization.lean` has `Ind.isSeparating_range_yoneda` (useful for §1(d)(1) by
    duality).
  - `Algebra/Homology/DerivedCategory/Ext/MapBijective.lean` has
    `Functor.mapExt_bijective_of_preservesProjectiveObjects` and `..._of_preservesInjectiveObjects`.
    These are special cases of §5(d), each implying the lifting hypothesis or its dual.
  - `Ext/Map.lean` has `Ext.comp_mapExactFunctor`, exactly the last sentence of filed §5(d), so
    that clause is a citation. No Mathlib file treats `mapDerivedCategory` of `Ind.yoneda`.
- **Tau Ceti (cfcbe3f).**
  - `Limits/Indization/Adjunction.lean` has only the instance `Ind.isRightAdjoint_yoneda`.
  - `Pro/Flatten.lean` has the Pro realization.
  - There is no Ind extension or universal property.
  - No `IsClosedUnderExtensions` statement for `essImage` of `Ind.yoneda`, `Pro.const`, `mapPro`.
  - Nothing on Ind of noetherian objects.
  - Ext tools that §5(d) should cite:
    - `Ext/Efface.lean`: `CategoryTheory.Abelian.Ext.exists_epi_mk₀_comp_eq_zero` and
      `exists_mono_comp_mk₀_eq_zero`, which are Step 2 of the filed route;
    - `Ext/Map/DegreeZero.lean`: `CategoryTheory.Abelian.Ext.mapExactFunctor_bijective_zero`
      (Step 1);
    - `Ext/Realization.lean`: `CategoryTheory.Abelian.Ext.exists_extClass_eq`.
  - Degree-one criteria in `Ext/Map/{Surjective, Injective, Descent, ExactRightAdjoint}.lean`
    and the adjunction criterion `Ext/Map/Adjunction.lean`
    (`Adjunction.mapExt_bijective_of_isIso_unit_app`) are not the general statement.
  - `DerivedCategory/Adjunction.lean` (`Adjunction.fullyFaithfulMapDerivedCategory`) needs an
    exact adjoint pair, which `y` and `c` lack in general.

## Filed names checked

- All 66 dotted names of the filing exist at the pins: 45 Mathlib and 21 Tau Ceti (including
  `TauCeti.Pro`). I read each in the pinned source.
  - `CategoryTheory.Limits.colimitFlipCompColimIsoColimitCompColim` has no textual definition. It
    is generated by `to_dual` in `Limits/Fubini.lean`, and its simp lemmas at lines 371 and 380
    use it.
- The anonymous instances cited by line are what the filing says:
  - `Limits/Indization/Category.lean` 236 (`Ind.lim` preserves finite limits), 243 (finite
    colimits) and 248 (finite discrete colimits in Ind C);
  - `Limits/Indization/IndObject.lean` 115 (`P.toCostructuredArrow.Final`);
  - `Filtered/Final.lean` 522/524 (`final_fst`, `final_snd`);
  - `Subobject/NoetherianObject.lean` 56 (`WellFoundedGT (Subobject X)`).
- `ObjectProperty.IsCoseparating.epi_iff` is the non-additive form (two maps agreeing after f), as
  the route needs.

## Generality (step 3)

- The filed statements are already general: arbitrary `C` and `D`, any universes for `D` in
  §1(c), no smallness in §3(a), and quotient-closed classes of noetherian objects in §4. The filing
  itself states the general forms of its special cases: §5(d) for §5(c)'s Ext part, and the
  jointly-epimorphic additivity lemma of §1(c)(4). So no general target is added.
- One wording correction is recorded. §3(a)'s "locally v-small" must read "morphisms in
  `Type v`", since Mathlib's `Ind` requires `Category.{v}`.
- I checked each route for soundness: §1(c)(4) additivity, §1(d)(3), the general form of §2(c),
  and §5(d) (2)⇒(1) with its degree-by-degree claim.

## Sources and locator checks

OAI26lib (commit 0364b3e, key reused from the family). Extension.lean, IndExact.lean,
FullyFaithful.lean and BSD/P5/Delta/Completion.lean were cached from the Part II triage. I fetched
these through the service against a scratch manifest:

- Probe.lean, Constants.lean, Range.lean;
- BSD/SharedCat/{Kan, Pro/Inner, StdD/Tower, StdD/Faithful}.lean;
- BSD/P3/Crush.lean, BSD/P4/Rect/Stability.lean, BSD/P3/Stable/Two/Thin.lean,
  BSD/P4/Wake/Landing.lean.

None has a sorry, an admit or an axiom (Pro/Inner's one "admit" is a docstring word). An
extraction line is the file line plus 4.

| Filed locator (file lines) | Declarations found (witness) |
|---|---|
| Extension.lean 88–183 | obj_hom_ext, natTrans_ext, liftNatTrans, liftNatIso (OAI26lib line 100, 132, 160, 171) |
| Extension.lean 185–278 | preservesFilteredColimits_of_pointwiseLeftKanExtension (OAI26lib line 241) |
| Extension.lean 282–303 | HasPointwiseLeftKanExtension instance, extension, yonedaCompExtensionIso (OAI26lib line 288, 295, 303) |
| Extension.lean 307–381 | Pro obj_hom_ext … constCompExtensionIso (OAI26lib line 327–385) |
| Probe.lean 176–185, 94–103 | Ind and Pro isIso_of_constants (Probe extraction line 180, 98) |
| IndExact.lean 63–151 | preservesFinite{Limits,Colimits}_of_yoneda_comp (IndExact extraction line 108, 146); section hypothesis `HasFilteredColimitsOfSize D` at line 69, `HasFiniteColimits D` at line 147 |
| IndExact.lean 153–158, 281–285 | additive_of_yoneda_comp, additive_of_const_comp, abelian C and D (line 158, 285) |
| IndExact.lean 256–279 | preservesFinite{Limits,Colimits}_of_const_comp (line 268, 276); `HasCofilteredLimitsOfSize D` at line 262, `HasFiniteLimits D` at line 268 |
| Kan.lean 20–42 | additive_pointwise_left_extension with `HasBinaryBiproducts B` (Kan extraction line 20, 24) |
| Constants.lean 24–34, 36–46, 55–91, 93–95, 103–139, 141–143 | essImage_of_retract_obj, extension_closed_of_isIso, Ind dup/factors_of_factors_dup/isIso_dup_iff, the Ind closure instance, Pro dup…, the Pro closure instance (Constants extraction line 28, 40, 60–95, 97, 108–143, 145) |
| Pro/Inner.lean 27–92, 94–110 | probe_injective … range_of_isIso_right; isIso_ind_dup_iff, isIso_pro_dup_iff, closure instances (Inner extraction line 31–94, 98–114) |
| Range.lean 64–99, 103–107, 111–137 | essImage_iff_factors, Ind essImage_map_iff, Pro essImage_map_iff (Range extraction line 75, 107, 117) |
| FullyFaithful.lean 90–99, 138–147 | faithful/full instances for Ind.map and Pro.map (FullyFaithful extraction line 96–103, 144–151) |
| Stability.lean 56–64, 66–82 | iso_five; inn, inn_iso, constant (Stability extraction line 60, 70–86) |
| Thin.lean 39–47 | flimsy_of_fac (Thin extraction line 43) |
| StdD/Tower.lean 65–73, 75–80, 82–90 | refines_ind, refines_pro, indFF/proFF/ipFF/pipFF (Tower extraction line 69, 79, 86–94) |
| Crush.lean 67–96 | exact (the finite-colimit test applied to one composite), preserves_pair, Works (Crush extraction line 71–100) |
| Completion.lean 131 | FiniteObs.ext, "cancel the dense map" (Completion extraction line 135) |
| Landing.lean 231 | flueFF := indFF.comp pipFF (Landing extraction line 235) |

- **Mislabels.** These are recorded in target.md and in the manifest's version_note.
  - IndExact.lean 63–151 is labelled "general" for both finite tests of §1(c)(4), but OAI26lib
    assumes filtered colimits in `D` throughout, and finite colimits in `D` for the colimit test.
    The filed colimit test assumes nothing of `D`, so that half is a special case.
  - Dually, in 256–279 the Pro finite-limit test assumes cofiltered limits and finite limits in
    `D`.
  - The Ind finite-limit test and the Pro finite-colimit test match their filed hypotheses.
- **Lead.** BSD/SharedCat/StdD/Faithful.lean has `bddFF_of_refines` at file lines 77–80 (Faithful
  extraction line 81) and `bddFF_iff` at line 64 (extraction line 68). These prove, for every
  fully faithful exact functor with the lifting hypothesis (RefinesLeft) or its dual, full
  faithfulness on bounded objects of the standard derived categories. That is a general proof of
  the derived form, which the filing locates only through special cases (Tower.lean 82–90,
  Landing.lean 231).
- **Stacks, chapter Derived Categories** (version 586f51c0), fetched through the service
  (certified, open-repository).
  - Tag 06XU is Lemma 13.27.5, classes of Extⁱ as Yoneda extensions (Stacks extraction line
    4419). It is the reference of Tau Ceti's Efface.lean.
  - Tag 0FCL is Lemma 13.17.4, the Serre-subcategory criterion for D⁻ (Stacks extraction line
    3183).
- **KS06** (uncertified, DOI 10.1007/3-540-27950-4): Chapter 6 and Section 6.3, taken from the
  locators in Mathlib's and Tau Ceti's docstrings. Not read. Optional background.
- The scratch manifests used for reading are not the package manifest. The package
  `sources.toml` has three entries (OAI26lib, Stacks, KS06). `sources check` reports 0 problems.
- Nothing was written to `needs-references.toml`; no text is missing.

## Cross-family numbering

- Consumers cite this part by section only (§1–§5). The suggested id map is §N(x) = N.m, as in
  the base and Part II.
- Base ids are fixed by its README's Conventions. This part uses exactly the base sections that
  the base lists for it.
- Part II's ids are suggestions until its design lands.
- Within §5, the route of (c) uses (d). target.md asks the design to order them or to record the
  dependency.

## Untrusted text

The issue body, the other filings, the roadmaps read through `roadmaps show` and the fetched
files contained no instruction directed at this job. Nothing was run from them.
