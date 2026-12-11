# Triage report: TARGET-AdjointFunctorsAndLocalizations

**Verdict: design**, name AdjointFunctorsAndLocalizations (unused anywhere). This is a new roadmap, Part 4 of the
InfinityCategoryTheory family of pull request #5273. Base: none. Run 1 asked for one text, Kerodon. The
operator answered on issue #31090 (comment 7622618113: `kerodon.net/kerodon.pdf`, licence author-page), and the
service fetched it the same day. It is the file run 1 had read, sha256 `fcb5147c…`, so every locator in `target.md`
stands. This run (run 3) restored run 1's text, recorded the answer, and redid the checks that could have changed
(section "Run 3 rechecks" below). No text is requested.

## What I searched

- **Board.** No other open target or design is listed, so there is nothing to merge into. The board's list of packages under
  review has none for this family. The folders `packages/AdjunctionsAndLocalizations`,
  `packages/InfinityCategoryFoundations`, `packages/CartesianFibrations`, `packages/Straightening` and
  `packages/LimitsAndKanExtensions` hold only PR reviews, of #2270 (2026-11-13 to 16) and of #5273 (2026-12-10).
  The merge order lists no member of either family.
- **Open pull requests** (`roadmaps list`, 352 PRs in run 1, 353 in run 3; `roadmaps grep` for "bicartesian fibration", "reflective
  localization", `Fun^L`, HTT 5.2.6.2 and 5.2.7.12, Kerodon 6.x locators, "local object", `C[W⁻¹]`, and the names of
  the filer's later Parts; `roadmaps overlaps AdjunctionsAndLocalizations`). Read: #5273 (family index, the three
  Parts' Scope and ownership and Downstream consumers, its GeneralizedCohomology diff, its description); #2270 (family
  index and `AdjunctionsAndLocalizations` README); LocalizationOfDGCategories (#3788).
- **Main.** GeneralizedCohomology §2.11 (paragraph "Coherent model diagrams and stable enhancements"),
  BordismFormalGroups F6.5 (its redirect list to G2.11), EnhancedDerivedSheaves §E0.3 and §E3.4, MatesDoubleCategories.
  None of RelativeCategoriesAndLocalization, CategoricalConstructions, Monads, PresentableCategories,
  OrdinaryCategories, YonedaEmbedding, LimitsAndKanExtensions or AccessibleAndPresentable exists on main or in an open
  PR. Only #2270 has folders named LimitsAndKanExtensions etc., in its own family.
- **Libraries at the pins.** Mathlib `AlgebraicTopology/Quasicategory/StrictBicategory.lean` (`SSet.QCat.bicategory`),
  `CategoryTheory/Bicategory/Adjunction/{Basic,Mate,Adj}.lean`, `Monoidal/Rigid/Basic.lean`, and `SSet.sd`,
  `SSet.Nonsingular`. Tau Ceti `AlgebraicTopology/Quasicategory/` (Localization*, CategoricalEquivalence,
  FullyFaithful, Cartesian, CoCartesian, Final, CatInfty, RightMappingSpace, FullSubcategory),
  `AlgebraicTopology/SimplicialSet/Subdivision.lean`, and `CategoryTheory/Bicategory/Adjunction/`. Every name cited
  in `target.md` was checked by grep at the pins.
- **GitHub, read only.** The full filed text (issue #31090 in TauCetiRoadmapJobs; it matches the brief), the #5273
  description, and #2270's state and comments.

## What I found

1. **Rival text, PR #2270 `InfinityCategoryTheory/AdjunctionsAndLocalizations`** (HTT-based, @hwilliams2718).
   Layer 1 covers adjunctions as adjunctions in `SSet.QCat.bicategory`, correspondences, unit transformations,
   preservation of limits, the representability criterion, Quillen adjunctions and Kan extensions. Layer 2 covers
   reflective localizations, `C[W⁻¹]` (§2.4, with HTT 5.2.7.12 as §2.4.4), factorization systems, underlying
   ∞-categories of model categories and derived functors. Three reviews returned `needs_changes` (last 2026-11-16:
   gate FAIL, 3 blocking), and its head is still `a6d7928`. This overlaps real statements of the target. It is not
   treated as the owner, for these reasons:
   - #5273's description says it "replaces the Parts InfinityCategoryFoundations, CartesianFibrations and
     Straightening of #2270 … #2270 … is to be rebased on this PR or closed before either merges". The #5273 reviews
     record the same.
   - #2270's text cites #2270's own Parts (e.g. its InfinityCategoryFoundations §7.1 and CartesianFibrations §4.1),
     which #5273 replaces with differently numbered texts.
   - In #2270's order, AdjunctionsAndLocalizations comes after LimitsAndKanExtensions and consumes it (Kan
     extensions, limits). In #5273's index, Part 4 precedes LimitsAndKanExtensions, so using #2270's text as Part 4
     would reverse the supply direction.
   - Its scope differs. It lacks the §6.1 theory, correspondences over a general base (05Q8, 02FP), local objects and
     localizing collections, fiberwise and universal localization, subdivision and the poset theorem. It carries
     material the #5273 family gives to later Parts.

   `target.md` therefore says this roadmap replaces #2270's AdjunctionsAndLocalizations for the #5273 family, and
   lists the case where the maintainers keep #2270 as a risk.
2. **GeneralizedCohomology §2.11 (main)** plans adjunctions through the mapping-space pairing, with contractible
   choices, the theorem that a fully faithful right adjoint exhibits a localization (HTT 5.2.7.12), relative
   localization (C, W) with its functor-space universal property, and Dwyer–Kan localization. BordismFormalGroups F6.5
   redirects these items to G2.11. A comment of 2026-11-29 on #2270 (relaying #2535) objects that #2269 and #2270 plan
   what G2.11 owns. #5273 answers this by adding a G2.11 paragraph that cites the family Parts, so G2.11 becomes a
   consumer of the family, and a citation of G2.11 from this Part would be a cycle. As the filer asks, `target.md`
   follows the family precedent ("compare, do not consume") and lists each coincidence.
3. **The library already owns the core of export (d).** Tau Ceti has `SSet.IsLocalization` (the functor-space
   universal property of Kerodon Def. 6.3.1.9, for simplicial sets), existence (`SSet.exists_isLocalization`, built
   on `SSet.equivalenceAttachment`), relative existence, uniqueness, `SSet.isLocalization_empty_iff` and the
   homotopy-category comparison with Mathlib's `Functor.IsLocalization`. The filed text gives that comparison to
   RelativeCategoriesAndLocalization, but it is already proved. Mathlib owns most of Kerodon §6.1 (bicategorical
   adjunctions, adjuncts `homEquiv₁/₂`, `conjugateEquiv` for uniqueness, `Adjunction.comp`, and duals in monoidal
   categories). Part InfinityCategoryFoundations §7.9.1 (#5273) identifies `SSet.QCat.bicategory` with Kerodon's
   `h₂QCat`, so export (a) is Kerodon Rem. 6.2.1.4 (Kerodon line 51489) applied to Mathlib's bicategory.
4. **Export (c) cannot be proved here at the filed generality without a cycle.** Kerodon Rem. 6.2.1.19 (Kerodon line
   51659) states the homotopy-category form only and defers the ∞-categorical equivalence to Cor. 8.3.4.10 (Kerodon
   line 73168). That corollary is proved from representable profunctors and the Yoneda embedding (chapter 8, Part
   YonedaEmbedding in the #5273 index). HTT's proof of Prop. 5.2.6.2 (HTT line 17089) starts from the Yoneda
   embedding `D → P(D)`. I also checked a mapping-cylinder route over `Δ[1] × LFun(C, D)`. It fails: the family is
   neither cartesian nor cocartesian over the `LFun` direction, and `QC`-valued classification only sees invertible
   transformations. Decision: this Part states (c) on homotopy categories and on cores; the ∞-categorical form and its
   naturality go to YonedaEmbedding. YonedaEmbedding precedes AccessibleAndPresentable and PresentableCategories, so
   the filed reason for (c) is still met.
5. **Export (b) as worded is false.** The space of right adjoints alone has loops `Aut(F)`; for example, `F = id` on
   `N(BG)` with `Z(G) ≠ 1` gives π₁ = `Z(G)`. The correct statement is about pairs `(G, η)`. HTT Rem. 5.2.2.2 (HTT
   line 16146) only announces the contractible form. Kerodon chapter 6 has no numbered statement of it, so `target.md`
   asks for an own route through mapping cylinders and uniqueness of cartesian lifts.
6. **Generality of (d).** Kerodon's poset theorem is stronger than the filed one: every *simplicial set* has a
   *universally localizing* map from the nerve of a poset (Thm. 6.3.6.1, Kerodon line 54330; finite case Variant
   6.3.6.17). The filed "every ∞-category is a localization of a poset" becomes a Check.
7. **Kerodon chapter 6 structure** (25 June 2026 PDF): §6.1.1–§6.1.6, §6.2.1–§6.2.7 (§6.2.5 is "Correspondences" and
   §6.2.7 the short-morphisms digression), §6.3.1–§6.3.6 (§6.3.6 is "Subdivision and Localization"). Chapter 6 refers
   forward only to Cor. 7.6.2.29 (a "see also") and Cor. 8.3.4.10 (the deferred (c)). Its back-references fall in
   Kerodon chapters 3–5, which Parts 1–3 of #5273 own, including §5.6.6 corepresentable functors (Straightening
   §5.7). Later chapters use chapter 6 as follows: Cor. 7.2.1.11 and 7.2.1.12 use §6.3.5–§6.3.6, §8.5 uses Thm.
   6.2.7.10, and §8.6 uses Prop. 6.2.4.2. These are the consumers named in `target.md`.
8. **Part CartesianFibrations (#5273)** gives Lemma 6.2.5.6 (05Q8; Kerodon line 52536) to this Part. Part
   Straightening §6.3.2 reuses its argument only for a special case, as a proof step and not as a statement, so there
   is no conflict.

## Run 3 rechecks

- **Filed text.** The issue body of #31090 is byte-identical to run 1's saved copy, apart from the claim line. The
  wording "stated here whether or not Kerodon chapter 6 states it" for export (c) was already there, and run 1 had
  narrowed (c). I kept the narrowing: it rests on the direction of supply, not on Kerodon's chapter. Departure 2 of
  `target.md` now says so explicitly. YonedaEmbedding consumes this Part, through Thm. 6.2.7.10 (Kerodon line 77615,
  in §8.5) and Prop. 6.2.4.2 (Kerodon lines 80087 and 80328, in §8.6). Kerodon's proof of the ∞-categorical
  equivalence is Cor. 8.3.4.10 (line 73168), in §8.3 "The Yoneda Embedding". The #5273 index assigns all of chapter 8
  to YonedaEmbedding, except §8.1.1, Prop. 8.1.2.1, Cor. 8.1.2.3 and parts of §8.6.7–§8.6.8, which go to
  Straightening.
- **Suppliers.** #5273 moved from `f0bcaf7` to `e854e6b`, with review repairs of 2026-12-11 to InfinityCategoryFoundations
  and CartesianFibrations. I fetched the three Parts and the family index at the new head (`roadmaps show … --pr
  5273`). The heading lists of InfinityCategoryFoundations and CartesianFibrations are identical to run 1's copies;
  the changes are repaired proof routes inside existing targets, rewrapped code spans, and one added Heuts–Moerdijk
  locator. Straightening and the family index are
  byte-identical. So every supplier section `target.md` cites still exists with the same number. CartesianFibrations
  still gives Lemma 6.2.5.6 (05Q8) to the Part it calls AdjunctionsAndLocalizations, and Straightening's Downstream
  consumers still names `QC`, §4.2, §4.3 and §7.3. `target.md` now cites head `e854e6b`. #2270 (`a6d7928`) and #3788
  have not changed.
- **Board.** The board now lists the design PresentableNCategories (#31124, triaged after run 1). It is not an
  overlap; see "Why the verdict" below. Its target cites this target's export (a) for its bridge Check (l4), so
  `target.md` lists it under Consumers. The list of packages under review has no entry for either family.
- **Ownership.** I re-ran `roadmaps grep` (index of 2026-12-11T14:59Z, 353 PRs) for "bicartesian fibration",
  "reflective locali[sz]ation", `Fun^L|LFun(`, `5.2.6.2|5.2.7.12`, both folder names, and "universally localizing |
  Lemma 6.2.5.6 | tag 05Q8". The hits are the same families as in run 1: #2270, #5273, G2.11, EnhancedDerivedSheaves
  and RefinedTraceMethods on main and in the large multi-roadmap PRs, plus false positives (`klFun`, the L-function
  `LFun`, Česnavičius–Scholze (5.2.6.2)). One PR is new, the draft #5417 ("meta: mark the core roadmaps"). Its hits
  are the same EnhancedDerivedSheaves, GeneralizedCohomology §2.11 and RefinedTraceMethods lines as on main. The
  five other PRs new since run 1 (#5348, #5360, #5373, #5395, #5421) are unrelated.
- **Libraries.** The pins have not moved: `lake-manifest.json` was last changed on 2026-12-09, before run 1. I
  spot-checked `SSet.QCat.bicategory` and the Tau Ceti localization names again.

## Why the verdict is `design`

- There is no open target or design to merge into. The one design the board now lists, PresentableNCategories
  (#31124), plans `Pr^L_κ`, module categories and adjoint 1-morphisms in objects of `nPr`. It shares only the carrier
  `SSet.QCat.bicategory` with export (a), and its own triage already says there is no overlap to merge.
- No roadmap or library owns the target as a whole. The library owns the basic localization theory and the
  bicategorical adjunction calculus, and `target.md` cites both. G2.11 owns overlapping statements, handled by the
  family's compare-not-consume convention. #2270's text is a rival Part on a foundation that #5273 replaces, and it
  sits in the wrong place in #5273's order.
- It is not a Part II. It is the next member of a family, not a continuation of one roadmap's direction.
- The filed name is free on main, in all 353 open PRs (index of 2026-12-11T14:59Z) and on the board. The index name, AdjunctionsAndLocalizations,
  is taken by #2270.

## Sources

- **HTT**: fetched by the service from the author's page, certified, and recorded in `sources.toml` with all cited
  locators. The numbers come from the author's revised PDF (running head April 9, 2017), noted as `version_note`.
- **Kerodon**: certified author-page. In run 1, `sources fetch` refused both `kerodon.net/tag/05Q8` (host in no
  licence class) and `kerodon.net/kerodon.pdf` with `--licence-class author-page` (the URL does not name the author).
  kerodon.net is Lurie's own open site, not a third party's copy, so run 1 asked for it under key `Kerodon`, the key
  the sibling package uses. The operator vouched for `https://kerodon.net/kerodon.pdf` as author-page (issue #31090,
  comment 7622618113). The intake fetched it on 2026-12-11 at 14:13Z after one timeout. The sha256 is `fcb5147c…`,
  the same file the cache already held: the service had fetched it on 2026-11-13 for
  `packages/LimitsAndKanExtensions`, and run 1 read it from the cache. So the checks of every Kerodon number and tag in
  `target.md` were made against the certified text, with witness lines as above. Run 1 read chapter 6, Cor. 8.3.4.10
  and Cor. 7.2.1.11–12. This run re-read the chapter 8 uses of chapter 6: Thm. 6.2.7.10 in §8.5 (Kerodon line
  77615), Prop. 6.2.4.2 in §8.6 (Kerodon lines 80087 and 80328), and Cor. 8.3.4.10 (Kerodon line 73168).
  `sources.toml` keeps the intake's entry as recorded, with its `status`, `resolution`, `locator` and its `authors`
  string. I added only `version_note` and `cited_for`.
- No other source is needed for the triage.

## Untrusted text

The filed text, the PR descriptions, the reviews and the comment on #2270 were read as data. None of them asked for
anything outside this job. The filed instruction to follow "Kerodon's order" conflicts with the binding arrangement
principle; `target.md` keeps Kerodon's terminology and numbering but not its order (Departure 4).

## Files written

- `packages/AdjointFunctorsAndLocalizations/target.md` (run 1's text, restored and updated in run 3)
- `packages/AdjointFunctorsAndLocalizations/sources.toml` (the intake's certified Kerodon entry, and HTT)
- this report
- No `needs-references.toml`: nothing is requested.
