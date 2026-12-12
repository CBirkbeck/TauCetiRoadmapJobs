# TARGET-LimitsColimitsAndKanExtensions — triage report

Verdict: **design**, name **LimitsColimitsAndKanExtensions**, no base, no owner. Written to
`packages/LimitsColimitsAndKanExtensions/target.md`, with `packages/LimitsColimitsAndKanExtensions/sources.toml`.

## What I read

- The full filed text: board issue #31612 in TauCetiProject/TauCetiRoadmapJobs. The brief quotes it truncated; the
  missing part held the out-of-scope list, the sources and the rationale.
- The open board targets and designs: only TARGET-StefanichRings (#31587) is listed. Its target (branch
  `chris-x24/TARGET-StefanichRings`) builds on PresentableNCategories and plans nothing of Kerodon chapter 7. There is
  no overlap, so no merge.
- Board packages related by name or subject: AdjointFunctorsAndLocalizations (Part 4, design and package),
  PresentableNCategories (design), and the review packages of #2270 and #5273 (LimitsAndKanExtensions,
  AdjunctionsAndLocalizations, InfinityCategoryFoundations, CartesianFibrations, Straightening and others). The board
  package index lists no package under review.
- The family at its pull-request heads, read with `roadmaps show`: #5273 at `753287a` (index InfinityCategoryTheory,
  Parts InfinityCategoryFoundations, CartesianFibrations, Straightening, and its GeneralizedCohomology paragraph),
  #5464 at `25f76eb` (AdjointFunctorsAndLocalizations, draft), #5440 at `928ca29` (KanQuillen and the other
  ModelCategoryTheory Parts), and #2270 at `a6d7928` (the rival HTT family's LimitsAndKanExtensions). Statuses came
  from read-only `gh pr view`: #5273 `awaiting-review`; #2270 `awaiting-author`; #5464 draft.
- Main at `d39b787`: GeneralizedCohomology §2.11, EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1, StableHomotopyKTheory
  §2.29–§2.34, ModelCategoryTheory (Parts ModelCategories, WeakFactorizationSystems, AccessibleLimits). There is no
  InfinityCategoryTheory folder on main, nested or under `Completed/`.
- `roadmaps grep` for "cofinal", "Kan extension", "Theorem A", HTT §4.1–§4.4 locators and Kerodon §7 locators. Every
  citation of "LimitsAndKanExtensions" across the open pull requests and the board: apart from #2270 itself, only
  #5273, #5464 and the board package QuasicoherentSheavesOnPrestacks, which cites #2270's §9.1.2 (groupoid objects).
  #5440's Parts, EnhancedDerivedSheaves at #1330 and LocalizationOfDGCategories (#3788) do not cite it.
- The Tau Ceti pin `f98bd9c` and the Mathlib pin, searched for every declaration the target names. Mathlib has no
  limits in quasicategories.

## What I found

**The libraries already have the base of §7.1.** Tau Ceti has limit cones as terminal vertices of slices
(`SSet.slice.IsLimit`, `SSet.coslice.IsColimit`, `Quasicategory/Limit/Basic.lean`). It has the mapping-space
criterion (`isLimit_iff_forall_isWeakHomotopyEquivalence_postcomp`, HTT Lemma 4.2.4.3), `HasLimitsOfSize` and
`PreservesLimitsOfSize` with duality, `IsPullbackSquare` and `IsPushoutSquare`, `IsFinal` with its nerve comparisons
(`isFinal_nerveMap_iff`, `final_of_isFinal_nerveMap`), and the pointwise cone of a right Kan extension
(`SSet.comma.pointwiseCone`). It also has `coCartesianSections`, `IsLocalization`, `spaces`, `catInfty` and
`spacesToCatInfty`. I checked every name by grep at the pin; `roadmaps resolve` skips library names. So limits are
compared, not defined (target Departure 2). The `IsFinal` docstring says the library proves neither the comparison
with cofinal maps nor colimit preservation: both are targets here, (e1) and (e2).

**Part InfinityCategoryFoundations already covers much of Kerodon §7.2.1.** Its §9.3.5 proves that a map is final if
and only if restriction of sections of right fibrations is a homotopy equivalence. That is literally the condition
of Kerodon's Def. 7.2.1.1 for right cofinal maps (Kerodon line 57037). Its §9.3.2, §9.3.3, §9.3.6 and §9.5.5 state
Kerodon Prop. 7.2.1.3, 7.2.1.5 (1), 7.2.1.6, Cor. 7.2.1.7, 7.2.1.13, 7.2.1.15 and 7.2.1.17–7.2.1.19 (HTT and Cisinski
locators). Filing "§7.2 in full" literally would restate them, against "never planned again". The target names
Kerodon's cofinal maps as ICF's final and initial maps and keeps the remaining §7.2 statements (Departure 1).
Handedness, checked in the text: left cofinal maps preserve limits (Kerodon Cor. 7.2.2.3, line 57486), and right
cofinal maps preserve colimits and are Tau Ceti's `IsFinal` criterion (Thm 7.2.3.1 (2), line 57604).

**Export (d) has no complete source.** Kerodon Thm 7.4.2.4 (line 61085) is the homotopy-category form for left
fibrations. Rem. 7.4.2.5 (line 61098) defers the ∞-categorical form to "Theorem [?]", which is absent from the
25 June 2026 PDF. Cisinski–Nguyen state Thm 8.13 (CisinskiNguyen line 1062) and Thm 8.16 (line 1107) for each
κ-small `A`. Naturality in `A` appears only as Prop. 7.2 (line 848, homotopy categories) and Rem. 8.14 (line 1068,
mapping spaces "functorial in each variable"). Their proofs use the following results of Cisinski's book:
- Thm 7.5.18, Prop. 7.7.4 and Cor. 7.6.13 (Cisinski lines 14665, 15320, 15043): the ∞-categorical localization of
  categories with weak equivalences and fibrations.
- Thm 7.6.10 (line 14998): recognition of equivalences through homotopy categories.
- Prop. 7.3.23 (line 13811).
- Thm 6.1.23 (line 10716): an adjunction criterion through presheaves, used for Cor. 7.4 (CisinskiNguyen line 900).

In this family that material belongs to later Parts: CategoriesWithWeakEquivalencesAndFibrations,
ModelCategoriesAsPresentations and YonedaEmbedding. The filed trap says no route has been verified, and this confirms
it. The target asks the design to choose one route, to state every instance it needs here, and to make naturality an
own statement. It names the route that already has suppliers: Part Straightening §6.7.1–§6.7.3 (the
`hKan`-enriched equivalence natural in `A`) with Part InfinityCategoryFoundations §12.3.1, once a comparison functor
exists. For the small colimits of `𝒬` it suggests Part Straightening §6.9.3 with Kerodon Cor. 7.4.5.3 (line 61848)
instead of Cisinski Thm 6.1.23 (Departure 4, first risk).

**Cartesian forms used by §7.7 sit in Kerodon chapter 8.** Remarks 7.7.2.3 and 7.7.2.7 (lines 66698, 66723) read
descent as a limit in `QC` through Prop. 8.6.8.13 and Prop. 8.6.8.16 (lines 79917, 79960). Part Straightening §7.3
restates Kerodon §8.6.8.1–§8.6.8.10 but not these two. They are σ-duals of Prop. 7.4.4.1 and Thm 7.4.4.6, and
YonedaEmbedding comes later, so they are assigned here (Departure 3, target (a5)).

**Supplier coverage.** I extracted every reference from Kerodon chapter 7 to chapters 3–6 (239 distinct numbered
results from chapters 3–5, 39 from chapter 6). All chapter 3–5 results are cited by number in #5273's three Parts
except Lemma 5.6.7.1 (tag 029C). That lemma is used in §7.4.6 and is proof material of Prop. 5.6.7.2, which is Part
CartesianFibrations §6.3.1. Every chapter 6 result is cited by number in AdjointFunctorsAndLocalizations at `25f76eb`
except Exercise 6.3.1.11, which chapter 7 uses only in remarks. Every section id the filed text cites in ICF, CF,
Straightening and AdjointFunctorsAndLocalizations exists at those heads; I checked each label against the heading
lists. The board copy of the AdjointFunctorsAndLocalizations README has the same label set as #5464's head, though its
text differs.

**Relative adjunctions.** The filed text asks to check them first. Kerodon §7.3.3–§7.3.4 (Kerodon lines 58465–58949)
mention no relative adjunction; the only adjoints there are coreflections onto full subcategories (Prop. 7.3.3.11).
Nothing is added to AdjointFunctorsAndLocalizations or CategoricalConstructions on that account.

**Overlaps that are not ownership.**
- #2270's LimitsAndKanExtensions is the rival HTT plan on the same subject. #5273 declares that it replaces #2270's
  Parts. As for Part 4, this verdict follows #5273 and records the conflict as a risk.
- GeneralizedCohomology §2.11 states limits, the HTT Thm 4.2.4.1 comparison, `Cat∞` colimits, straightening natural
  under pullback, descent of cocartesian fibrations and Kan extensions. #5273 keeps "the identification with
  Fun(S,Cat∞) natural in the base" as a §2.11 target and makes §2.11 cite the family.
- EnhancedDerivedSheaves §E0.4, §E0.7 and §E3.1 state Theorem A, limits as cocartesian sections and relative left
  Kan extensions.
- StableHomotopyKTheory §2.29–§2.34 and KanQuillen §3.5.2–§3.5.3 do ordinary categories only.

The family's settled convention (#5273, AdjointFunctorsAndLocalizations) is compare-not-consume. The target lists
each coincidence and asks the pull request to extend the §2.11 paragraph, as #5273 did. No roadmap owns Kerodon
chapter 7 as a whole, so the verdict is not `duplicate`.

**Locators.** Every Kerodon number and tag in the target was read in the service's extraction of the 25 June 2026
PDF (sha `fcb5147c…`). The statement index is in the job scratch. Witnesses:
- Def. 7.1.1.1 line 54696; Prop. 7.1.3.1 line 55049; Cor. 7.1.3.2 line 55068; Prop. 7.1.1.18 line 54829; Cor.
  7.1.4.28 line 55498.
- Prop. 7.2.1.10 line 57133; Cor. 7.2.1.11 line 57176; Cor. 7.2.1.12 line 57178; Prop. 7.4.3.11 line 61324; Cor.
  7.4.3.12 line 61345.
- Prop. 7.3.5.1 line 58951; Cor. 7.3.6.3 line 59271; Cor. 7.3.6.4 line 59278; Thm 7.3.6.14 line 59508; Thm 7.3.7.1
  line 59664; Prop. 7.3.8.12 line 59972.
- Prop. 7.4.1.6 line 60686; Prop. 7.4.3.1 line 61247; Prop. 7.4.4.1 line 61519; Thm 7.4.4.6 line 61552; Prop. 7.4.5.1
  line 61830; Thm 7.4.5.13 line 61951.
- Prop. 7.5.1.5 line 62499; Prop. 7.5.2.6 line 62606; Prop. 7.5.3.12 line 62889; Prop. 7.5.7.1 line 63609; Prop.
  7.5.8.1 line 63706.
- Ex. 7.6.3.2 line 64910; Ex. 7.6.3.3 line 64921; Rem. 3.4.0.11 line 18417; Prop. 7.6.6.15 line 65915. This one is
  "κ-small products and finite limits", not products and equalizers.
- Thm 7.7.0.4 line 66320; Thm 7.7.2.8 line 66742; Cor. 7.7.5.10 line 67695; Thm 7.7.6.1 line 67709.

HTT printed pages were read from the running heads; the PDF page is 18 more:
- Thm 4.1.3.1, HTT line 11183, p. 236.
- Prop. 4.1.1.8, line 10673, p. 226.
- Thm 4.2.4.1, line 12161, p. 257.
- Prop. 4.3.2.15, line 13488, p. 284.
- Prop. 4.3.3.7, line 13680, p. 288. This is the Kan extension adjunction.
- Cor. 3.3.3.2, line 10208, p. 216.
- Cor. 3.3.4.3, line 10372, p. 219.
- Cor. 3.3.4.6, line 10474, p. 221.
- Lemma 6.1.3.14, line 25671, p. 550.

Cisinski's numbers match the ones Cisinski–Nguyen cite (2022) in the author's PDF of 30 July 2026.

## Why this verdict

- Not a merge: the one open target, StefanichRings, is a far consumer with a different subject.
- Not a duplicate: no roadmap on main or in a pull request owns Kerodon chapter 7. The rival #2270 text is an
  alternative plan that #5273 replaces. GeneralizedCohomology §2.11 and EnhancedDerivedSheaves own isolated HTT-form
  statements, which are compared, as the family does.
- Not a Part II: it continues no single roadmap. It is the next Part of a family whose index already reserves it.
- Generality: Kerodon's, with HTT cited where it states the same result. The general HTT Thm 4.2.4.1 stays with
  §2.11 and ModelCategoriesAsPresentations, as filed (Departure 5).
- The name LimitsColimitsAndKanExtensions is used by no roadmap, pull request or package, and keeps the folder apart
  from #2270's LimitsAndKanExtensions.

## Sources

The sources service fetched all four works legally in this job, and they are recorded in `sources.toml`:
- Kerodon: author-page. The fetch succeeded this time without an operator answer; it is the same PDF the sibling
  Parts cite.
- HTT: author-page.
- Cisinski–Nguyen: arXiv v1, open-repository.
- Cisinski's book: author-page.

No text is missing; `needs-references.toml` was not written.

## Untrusted text

The issue, the pull-request texts and the fetched sources contained no instruction to run commands, contact services
or change how the job works. Nothing suspicious to quote.
