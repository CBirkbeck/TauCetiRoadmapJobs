# Report: TARGET-IndAndProObjectsPartII (board issue #50378)

Verdict: **part-ii**, name IndAndProObjectsPartII, base IndAndProObjects.

## Why this verdict

- The target is the second of three filed parts of one general library. It cites the first part
  as "IndAndProObjects §n" throughout, and the third part (#50382) cites this one by filed clause.
- Its mathematics continues the base in the same direction, from carriers and embeddings to
  morphisms and functors. Nothing of it is planned elsewhere: see the searches below. So it is
  neither `duplicate` nor a fresh `design`.
- The base is a board design (DESIGN-IndAndProObjects #50398, triaged `design`, claimed by another
  worker, no README yet) and not on main. Earlier triages took `part-ii` on a board-only base in
  the same situation.
- **Consolidation.** I grepped all 268 open `[Target]`/`[Design]` issue bodies for
  `IndAndProObjects`. Only #50378 (this), #50382 (Part III) and #50398 (Part I design) name it.
  - Part III is a later sibling with a filed split of scope: realization, the universal property,
    abelian refinements. Part I is the base. Neither overlaps this part so that two designs would
    plan the same theory.
  - The only shared object is the preadditive structure. Part I keeps its filed §6(f), the
    small-C special case of this part's §1(f), as filed.
  - By object, the board designs that mention ind/pro (BandsAndRealizationOfWideSystems #50404,
    PairedComplexesAndTheCapacityDeterminantPartVII #50417) only consume the family.
  - No merge.

## What I searched

### Roadmaps (main and the open pull requests)

I ran `roadmaps grep` three times:

1. `pro-object|ind-object|mapPro|TauCeti\.Pro|pro-categor|ind-categor|Ind\.yoneda|pro-isomorphism|pro-group`.
   Too broad; it only showed where pro-objects appear.
2. README-only:
   `mapPro|mapInd|Ind\(F\)|Pro\(F\)|Ind Φ|Pro Φ|prolongation of (a )?functor|extends? to (the )?ind|functor Ind|pro-isomorphism|pro-zero|IsProZero|levelwise isomorphism|level map|level representation|essentially levelwise|strict pro`.
3. README-only:
   `preadditive.{0,40}(Pro|Ind) ?C|(Pro|Ind) ?C.{0,30}preadditive|additive structure on (Pro|Ind)|Hom formula|colim_i Hom|lim_j colim|lim colim`.

Findings:

- **AdicSpacesPartII (main)** plans R0.19.9, the Pro carrier with its double-limit Hom formula,
  and R0.19.11, monomorphisms of pro-groups as levelwise injections. Both are now proved in Tau
  Ceti (`TauCeti.Pro.homEquiv` and its lemmas; `TauCeti.Pro.mono_iff_exists_nonempty_arrow_mk_iso_lim_map_injective`).
  The target cites these declarations, and the AdicSpacesPartII sections stay prose only, as in
  the base. R0.19.12 (universe change) belongs to the base.
- **AdicEtaleGeometry and DiamondsAndVStacks (main and PRs)** use the Pro Hom formula of
  R0.19.9 for their own sites. They are not owners of anything here.
- **EtaleHomotopyTypes (main)** applies ordinary functors levelwise on chosen presentations
  (π_n, coverings, completions) and cites R0.19.9/R0.19.12 and Tau Ceti reindexing. It does not
  construct a prolongation functor, prolong transformations or adjunctions, or prove exactness of
  prolongations. It is a possible later consumer.
- **EnhancedDerivedSheaves (PR #1330)** has pro-zero towers and pro-isomorphisms of towers of
  modules (E2:towers.2), and an ∞-categorical pro-completion mapping formula. These are different
  objects: module towers and ∞-categories, not the witness criterion for arbitrary `C`. Tau Ceti's
  `Functor/ProZero.lean` now holds the tower notions.
- **PresentableInfinityCategories 5.7.4 and StableInfinityCategories (PR #2270)** treat
  functoriality of `Ind` and `Ind(F)` for ∞-categories. This is ∞-categorical, not the
  1-categorical prolongation here. No overlap.
- DeformationAndDerivedPatchingAlgebra, ArithmeticGaloisDuality and BordismFormalGroups mention
  "pro-isomorphism" for towers of modules (kernel/cokernel pro-zero), a consumer-side use.
- Nothing else matched: no preadditive structure on Pro C or Ind C for general `C`, no
  ind-pro Hom formula, no regular-category criterion, no prolongation of adjunctions.

### Board

- `board-packages-index.txt` lists no package under review.
- `packages/*/{filed,target}.md` mention IndAndProObjects only in BandsAndRealizationOfWideSystems
  (it names this part as supplier of its Part III §2) and
  PairedComplexesAndTheCapacityDeterminantPartVII (it uses Part I only).
- The merge order (`ORDER.txt`, 681 lines) contains none of the family.

### Consumers named by the filing

ArithmeticSectionsAndRefinableOperators, BandsAndRealizationOfWideSystems(PartIII),
CellCochainsAndColouredContractions, CompactResiduesAndPortConstancy,
FormalFacesAndTheTowerTestOnPinnedSections, LocalComparisonAndStableLengths,
RectangleLawsAndFilteredStarSystems and ResidueRecurrenceAndMarkedQuotients:

- not in the open-PR list, not on main, not in ORDER;
- some appear in other board issue bodies only as family names.

### Pinned libraries (by object, not only by name)

Tau Ceti at revision cfcbe3f. I read `CategoryTheory/Pro/*` (Basic, Hom, Const/Hom, Const/Limit,
LevelRepresentation, Reindex, EpiMono, Map, Equivalence, Flatten, Under, FiniteSystem),
`Functor/ProZero.lean`, `Limits/Indization/{Adjunction,Equivalence}.lean` and
`Presentable/{Ind,Preadditive}.lean`.

- All 52 Tau Ceti names in the filed text exist, with the statements the filing gives. Some
  examples:
  - `HasScaledProInverse` is the witness condition with a scalar, in the same orientation.
  - `hasScaledProInverse_of_isProTorsionBy` gives scalar a*b, so scalar 1 from pro-zero kernel and
    cokernel.
  - `isFinitelyPresentable_iff` gives retracts of `y(X)`.
  - `Full.mapPro` needs `[G.Full] [G.Faithful]`.
- **Absent, searched.**
  - No general `Functor.mapInd`: only `CategoryTheory.Equivalence.mapInd`. I grepped `mapInd`,
    `Ind.map` and `⥤ Ind` in Mathlib and Tau Ceti.
  - No prolongation of natural transformations or of adjunctions. `Pro/Map.lean` has none, and no
    `PreservesLimits` instance for a general `mapPro`: only `Equivalence.mapPro` at
    `Pro/Equivalence.lean:79`.
  - No `isIso_lim_map_iff`-type criterion: only the sufficient `isIso_mapPro_map_lim_map` and the
    constant-source `isIso_lift_mapCone_iff`.
  - No `Preadditive (Pro C)` or `Preadditive (Ind C)` except Mathlib's small-C instance. I grepped
    `Preadditive \(Pro|Preadditive \(Ind`.
  - `Limits/Indization/Adjunction.lean` is realization (Part III's §1(a)), not prolongation.

Mathlib:

- All 33 filed Mathlib names exist at the pin. I checked each by locating its declaration and
  namespace:
  - `preservesColimitsOfShape_of_equiv` is generated by `@[to_dual]` from
    `preservesLimitsOfShape_of_equiv` (`Limits/Preserves/Basic.lean:243`);
  - `isIdempotentComplete_of_abelian` is a priority-100 instance (`Idempotents/Basic.lean:114`);
  - `AddCommGrpCat.forget_preservesLimits` comes by `to_additive` (`Algebra/Category/Grp/Limits.lean:407`);
  - `IsFiltered.final_fst`/`final_snd` are at `Filtered/Final.lean:522/524`;
  - the instances at `Indization/Category.lean:132, :236, :243` and `IndObject.lean:115` are the
    ones described.
- **Absent, searched.** `CategoryTheory.Regular` (`RegularCategory/Basic.lean`) has no instance
  anywhere in Mathlib or Tau Ceti. I grepped `: Regular`, `instance.*Regular` and `Regular (`.
  So the filed claim that abelian categories and groups are regular needs proofs in the design.
  The `Mono (coequalizer.desc …)` instance the route cites exists (`RegularCategory/Basic.lean:85`).
- Lean could not be run here (the brief gives no Lean command), and the Tau Ceti Pro modules have
  no olean anyway. I checked names by reading the source.

### Build

The pinned build (Tau Ceti cfcbe3f, the content pin) has no olean under
`TauCeti/CategoryTheory/Pro/`, `Presentable/` or for `Functor/ProZero`. This is the same gap the
base triage found.

### Cross-family numbering

- Part III's issue body cites this part as §1(b) (7 times), §1(d) (19), §1(f) (2), §5 (2),
  §5(a) (6), §5(c) (11), §6(a) (8), §6(b) (2) and §6(d) (1).
- Part III's Conventions say its §1(c)(1),(2) give the agreement of Kan-extension prolongations
  with this part's §5. This part's filed Conventions cite "IndAndProObjectsPartIII §1(c)" for the
  same agreement. That is a backward edge and must stay off Needs, Scope and Dependencies (Risks).

## Sources and locator checks

- **OAI26lib** (key reused from the family; commit 0364b3e, author-page, Apache-2.0).
  - Fetched through the service: ProIso, Map, FullyFaithful, IndExact, All,
    BSD/P5/Delta/Completion, BSD/P4/Wide/Band/Maps and BSD/P3/Replay/Precision. Presentation,
    IndBasic and BSD/SharedCat/PIP were already cached from the base triage.
  - No file has a sorry, an admit or an axiom.
  - An extraction line is the file line plus 4.
  - Filed locators, each checked:
    - ProIso.lean 32–166 is `NatTrans.IsProIso` through `isIso_lim` (OAI26lib line 36, line 148).
    - ProIso.lean 182–186 is `IsProIso.isIso_pro` (OAI26lib line 186).
    - Presentation.lean 116–139 holds the Ind `stage`, `stage_eq_iff` and `stage_eq_iff'`, and
      161–190 the Pro ones. Lines 98–104 are the low-priority preservation instances.
    - IndBasic.lean 73–90 is `CategoryTheory.Ind.preadditive` for C with finite colimits.
      108–109 and 141–142 are additivity of `y` and `c` for abelian C.
    - Map.lean 26–141 is `Ind.map`, 143–257 is `Pro.map`, and lines 33–34 and 149–150 are the
      preservation instances.
    - FullyFaithful.lean 90–99 and 138–147 are faithful/full instances.
    - IndExact.lean 55–61 is `hasPresentation_pair`. 182–190 and 309–317 are finite limits and
      colimits, and 192–194 and 319–321 additivity.
    - All.lean 25–76 is `preservesCoproducts_of_finite_and_filtered`, 78–93 the two global lemmas,
      100–108 and 116–122 the instances.
    - PIP.lean 224–241 is `IP.map`, `PIP.map`, `mapNatTrans` and `constCompMapIso`.
    - Precision.lean 123–131 is `GoodSequence.pro_iso`.
  - **Mislabels found** (recorded in target.md Sources). The files label these "general", but the
    OAI hypotheses are stronger than the filed statements:
    - `IndExact.lean` 182–190/309–317 and `All.lean` 100–108 assume finite limits (colimits) in
      `D`, while filed §6(b) says D need not have them (OAI26lib line 186, line 313, line 104);
    - `All.lean` 78–93 assumes `HasFilteredColimitsOfSize.{w,w} C`, while filed §6(d) says C need
      not have filtered colimits (OAI26lib line 83).
    - These are special cases, and the design should say so.
- **Isa02**, D. C. Isaksen, Calculating limits and colimits in pro-categories. Fetched from arXiv
  math/0106094v1 (open-repository, certified); published in Fund. Math. 175 (2002).
  - Theorem 3.1 (Isa02 line 187) and Remark 3.5 (Isa02 line 266) support filed §3(e).
  - Theorem 8.2 (Isa02 line 560) claims that cocompact pro-objects are isomorphic to constants,
    and its proof (Isa02 lines 568–582) does not handle non-split idempotents. The correct general
    statement is "retracts of constants", as Tau Ceti's `isFinitelyPresentable_iff` has dually and
    filed §1(d) states. I recorded the caution in the manifest's version_note.
- **KS06**: paywalled, recorded `uncertified` with Theorem 6.1.8 and Proposition 6.1.13, the
  numbers the library docstrings use. It is optional.
- `sources check` on `packages/IndAndProObjectsPartII/sources.toml` reports 0 problems. No text
  is missing, so no `needs-references.toml` was written.

## Checks of the filed mathematics

I verified these routes by hand:

- §1(e) (1)⇔(2)⇔(3).
- §1(f) uniqueness via joint monicity of projections.
- The §3(c) regular criterion ("lim ε" is a coequalizer because Hom into constants commutes with
  equalizers; then a regular epi that is mono is an iso).
- §3(e) full faithfulness for finite `K` (the end is a finite limit and commutes with the
  filtered colimit).
- §4(a) necessity and sufficiency, with the witness formulas.
- §4(d)(3)–(6), including the independence-of-witness argument for (6).
- §5(b) bijectivity of α ↦ Pro α.
- §6(b) without finite (co)limits in D, through presheaves and `y` preserving the existing finite
  colimits (base §6(a)).
- §6(d) by the finite-subdiagram coequalizers Q_S.
- The §2(d) counterexample (ℤ → 0 on b₁ → b₀).

No statement was found wrong. Two points for the design:

- **Agreement of preadditive structures.** `subsingleton_preadditive_of_hasBinaryBiproducts` is
  relative to one `HasZeroMorphisms`, so the agreement in §1(f) needs the zero morphisms
  identified first. Zero morphisms are unique, so this is easy.
- **Regular instances.** Mathlib does not provide them; see above.

## Untrusted text

The filed text, the other issue bodies and the fetched files contained no instructions directed at
the worker. Nothing suspicious to quote.
