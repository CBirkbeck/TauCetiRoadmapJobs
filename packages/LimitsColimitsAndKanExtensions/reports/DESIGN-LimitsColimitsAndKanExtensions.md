# DESIGN-LimitsColimitsAndKanExtensions

## What the design covers

`packages/LimitsColimitsAndKanExtensions/design/README.md` and `design/plan.json`: 13 layers, 147 targets (labels
`L.S.K`), 64 Checks, 0 gaps (`design.validate_plan`: no problems; `design_summary`: "13 layers, 147 targets, 64 tests,
0 gaps"). Part 5 of the Kerodon-based InfinityCategoryTheory family; its index and the other Parts call it the planned
Part "LimitsAndKanExtensions".

| Layer | Subject | Kerodon | Level |
|---|---|---|---|
| 1 | Limits and colimits: morphism-space definition vs Tau Ceti limit cones, existence, limit functors, powers | §7.1.0–§7.1.3, §7.1.2 | in full |
| 2 | Preservation, detection, creation; adjoints; reflective subcategories | §7.1.4 | in full |
| 3 | Relative final objects, relative limits, colimits relative to a fibration | §7.1.5–§7.1.7 | in full |
| 4 | Colimits in functor ∞-categories, fiber products, towers, sections | §7.1.8–§7.1.10 | in full |
| 5 | Cofinality and Theorem A; bridge to `SSet.IsFinal` | §7.2 (narrowed by ICF §9.3–§9.5) | in full |
| 6 | Kan extensions: definitions, inclusions, relative, along cocartesian fibrations, existence, universal property, adjunction | §7.3.1–§7.3.6 | in full |
| 7 | Transitivity; relative exponentials; relative colimits for cocartesian fibrations | §7.3.8 (in full), §7.3.7, §7.3.9 (headline) | mixed |
| 8 | Limits and colimits of spaces; covariant transport on homotopy categories; cofinality tested in 𝒮 | §7.4.1–§7.4.3 | in full |
| 9 | Limits and colimits of ∞-categories; diffraction, refraction; cartesian forms | §7.4.4–§7.4.6, Prop. 8.6.8.13, 8.6.8.16 | in full |
| 10 | Homotopy limits and colimits; comparison with model-categorical ones (Kan–Quillen, Joyal) | §7.5 | headline |
| 11 | Products, pullbacks, equalizers, towers, completeness | §7.6 | headline |
| 12 | Universality and descent; descent in 𝒮 | §7.7 (in full for §7.7.6 and what it rests on) | mixed |
| 13 | Functorial straightening `Fun(A, 𝒬) ≃ coCart(𝒜)` | Cisinski–Nguyen Thm 8.16 (statement); own route | headline |

Headline labels (marked for `Suggested.lean`): §1.1.2, §2.2.1, §4.1.1, §5.2.2, §5.3.1, §6.6.3, §6.6.5, §8.1.3, §8.3.1,
§9.1.2, §9.2.1, §10.1.2, §10.1.4, §10.2.1, §10.2.2, §11.2.1, §12.4.3, §13.1.3, §13.4.1. They cover the target's list
(l1), (l4), (e1) with the `SSet.IsFinal` bridge, (e2), (f3), (f4), (a1)–(a4), (b1)–(b2), (x2), (c3), (d1); (d2) is
§13.2.1 and is not marked as a Lean headline (naturality up to isomorphism of functors between ∞-categories of
cocartesian fibrations needs carriers neither library has); the PKG job decides with the carriers in hand.

Coverage check (mechanical): every numbered definition, proposition, theorem, corollary, lemma, variant, construction
and notation of Kerodon §7.1–§7.4 and §7.7.6 is cited at some label (the script compared these items of the chapter
index, remarks, examples, warnings and exercises excluded, with the README); the only exception found, Def. 7.1.0.1 (the classical definition), was added to
§1.1.1. Uncited items lie only in the headline-level §7.5 (25), §7.6 (64) and §7.7.3 (Def. 7.7.3.1, the classical
cartesian closed categories): proof material at that level.

Locator checks (mechanical): all 577 pairs "(kind number, tag XXXX)" of the README were checked against the Kerodon
extraction (kind, number and tag must match a statement header): 0 mismatches. HTT locators were checked with their
printed pages (running heads): Def. 1.2.13.4 p. 47; Cor. 3.3.3.2 p. 216; Cor. 3.3.4.3 p. 219; Cor. 3.3.4.6 p. 221;
Prop. 4.1.1.8 p. 226; Thm 4.1.3.1 p. 236; Thm 4.2.4.1 and Lemma 4.2.4.3 p. 257; Def. 4.3.2.2 p. 271; Prop. 4.3.2.8
p. 277; Lemma 4.3.2.13 p. 282; Prop. 4.3.2.15 and 4.3.2.17 p. 284; Prop. 4.3.3.7 p. 288; Cor. 5.1.2.3 p. 319;
Prop. 5.2.3.5 p. 349; Lemma 6.1.3.14 p. 550 (HTT line 2631, 12841, 13129, 13379, 13488, 13509, 13680, 15152, 10673,
11183, 12154, 12172, 16562, 25642 of the worker's extraction). Cisinski–Nguyen numbers (Prop. 7.2, Cor. 7.3, Cor. 7.4,
Rem. 7.5, 8.15, Rem. 8.14, Thm 8.16) read in the arXiv v1 extraction, lines 848–1136.

Supplier citations (mechanical): 235 citations of sections of Parts InfinityCategoryFoundations, CartesianFibrations,
Straightening (#5273 at `753287a`), AdjointFunctorsAndLocalizations (#5464 at `bd0b9dc`), ModelCategoryTheory Part
ModelCategories (main) and Part KanQuillen (#5440 at `928ca29`) were matched against the labels and section headings
of those texts at those heads: all exist. `roadmaps resolve`: no cross-roadmap citation and no Lean name found
nowhere. Library names (78 backticked) were checked at the pins by grep (Mathlib `9a422c5`, Tau Ceti `f98bd9c`); one
wrong name was corrected (`CategoryTheory.Abelian.DoldKan.equivalence`, not the `Idempotents` namespace).

## Design decisions and departures from the triaged target

1. **Functorial straightening (export (d)).** GeneralizedCohomology §2.11 (main) plans the identification of the
   cocartesian model structure with `Fun(S, Cat∞)` natural under pullback, in the marked model; #5273's paragraph in
   §2.11 keeps that item there and Part Straightening assigns "the forms for `QC` and `𝒬`" to this Part. Layer 13
   states those forms with an own route that avoids Cisinski–Nguyen's localization of model categories (Cisinski
   Thm 7.5.18, Thm 7.6.10, Thm 6.1.23, Prop. 7.7.4, which the family places in later Parts): `coCart(𝒜)` is the
   subcategory of the fiber over `𝒜` of the universal morphism classifier (Straightening §6.4.6), identified with
   Cisinski–Nguyen's subcategory of `𝒬_{/𝒜}` by directed univalence (Straightening §6.7.4); the comparison functor
   `Φ_A` is built from the evaluation fibration through the morphism classifier (§13.1.2); it is fully faithful by
   Straightening §6.7.2 and essentially surjective by §6.2.2, so an equivalence by ICF §12.3.1 (§13.1.3). Statements
   without a numbered source are marked "no locator" and proved from their *Needs:* items. Naturality is stated up to
   isomorphism of functors, coherent on composites in the homotopy category (§13.2.1); a fully coherent natural
   equivalence is declared out of scope (Scope and ownership). The small colimits of `𝒬` come from `𝒬 ≃ QC` and
   §9.2.1, as the target suggested. No Kerodon locator exists (Kerodon Rem. 7.4.2.5 points to "Theorem [?]").
2. **Cofinality is not defined twice.** §5.1.1 identifies Kerodon's right/left cofinal maps with ICF §9.3.1's final and
   initial maps (via ICF §9.3.5) and lists the Kerodon statements that ICF §9.3–§9.5 already states; §5.3.1 identifies
   Tau Ceti's `SSet.IsFinal` with ICF finality over an ∞-category (the comparison ICF assigns to this Part).
3. **Limits are compared, not redefined.** §1.1.1 is Kerodon's morphism-space definition; §1.1.2 proves it is Tau Ceti's
   `SSet.slice.IsLimit`; "admits K-indexed limits" and preservation are compared with `HasLimitsOfSize`,
   `PreservesLimitsOfSize` (§1.2.1, §2.1.1); pullback squares are `SSet.IsPullbackSquare` (Layer 11 intro).
4. **Kan extensions** are defined pointwise and compared with Tau Ceti's `SSet.comma.pointwiseCone` (§6.1.1); Mathlib's
   `Bicategory.LeftExtension` in `SSet.QCat.bicategory` is not used (Scope).
5. **Cartesian forms (Kerodon Prop. 8.6.8.13, 8.6.8.16)** are §9.1.4, proved through the opposition functor of
   Straightening §7.2 (not Kerodon Rem. 8.6.8.7, which stays with YonedaEmbedding). This is the only notion moved down
   from a later Part (YonedaEmbedding, planned, exists nowhere as a text).
6. **Kerodon Lemma 5.6.7.1 (tag 029C)** is not stated: the use in the proof of Prop. 7.4.6.2 is for cocartesian
   fibrations, where Part CartesianFibrations §6.2.6 (Cisinski–Nguyen Thm 2.4) gives the needed extension (§9.2.3).
7. **Homotopy (co)limits** at the Kan–Quillen and Joyal instances only (§10.3.1 is an own comparison with
   ModelCategoryTheory Part ModelCategories §3.1.1, §3.1.4, §6.1.2), as the target's Departure 5 asked.
8. **Section titles of Kerodon used as found, with three slips corrected in the statements:** Prop. 7.1.9.1 (the
   ∞-category with K-indexed colimits is `C₀₁`, Kerodon prints `C`); Prop. 7.6.2.40 (2) (the hypothesis is on the
   left square and the conclusion on the right square); Cor. 7.4.3.8 is stated for regular λ (as printed; then
   κ = cf(λ) = λ). The target described §7.1.7 as "limits relative to right fibrations"; Kerodon's §7.1.7 is
   "Colimits relative to a fibration", stated as such in §3.3.
9. **Arrangement.** Layers follow the dependency chains (diffraction before the limit description in Layer 9 because
   Kerodon's proof of Prop. 7.4.4.1 uses Thm 7.4.4.6; the homotopy-pullback property §6.6.1 before the universal
   property §6.6.2). The README does not say it follows Kerodon.

## Ownership and overlaps

- **GeneralizedCohomology §2.11 (main) and EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1 (main)** plan statements that
  coincide with statements here (Theorem A for `SSet.IsFinal`, limits as cocartesian sections, relative left Kan
  extension along a full inclusion, Kan extensions with pointwise formulas, `Cat∞` colimits, straightening natural in
  the base). The design follows the family's established convention (#5273 for G2.11; AdjointFunctorsAndLocalizations,
  accepted in review, for G2.11 and EDS): compare, not consume. Scope and ownership lists each coincidence as a kept
  variant with the difference in one clause; no section of either is consumed. Reasons for not citing them as
  suppliers despite their being on main: (a) their quasicategorical foundations are those of G2.11 (EnhancedDerivedSheaves
  takes them from BordismFormalGroups F6.5, which resolves to G2.11), stated in HTT's marked model, while every
  statement here is in Kerodon's model, so the forms differ (morphism-space limits and ICF final maps vs `SSet.IsFinal`;
  Kerodon's `QC` with transport representations vs HTT-straightening into `Cat∞`; Kerodon's isofibration form of
  Thm 7.3.6.14 vs HTT 4.3.2.15); (b) #5273 already makes G2.11 cite Parts 1–3, so these applied roadmaps are designed
  as consumers of the family; consuming them here would make a foundational Part depend on GeneralizedCohomology and
  EnhancedDerivedSheaves and would close a cycle as soon as they cite this Part for the shared statements, as the
  triage expects. A reviewer applying the "main is earlier" rule strictly may ask for citations instead; the
  coincidences are listed one by one so that either resolution is a local edit. The pull request should not add a
  citation of this roadmap to GeneralizedCohomology or EnhancedDerivedSheaves in the same change unless the
  maintainers prefer that direction (it is consistent with this design, which consumes neither).
- **The rival #2270 (HTT-based family) LimitsAndKanExtensions** covers the same subject; it is not a supplier. Scope
  and ownership names it as "the HTT-based family's roadmap" and states the results the two share. The pull request
  must say that this roadmap replaces #2270's LimitsAndKanExtensions and that the two must not both merge (as the
  triage requires); QuasicoherentSheavesOnPrestacks (board) cites #2270's LimitsAndKanExtensions §9.1.2 (groupoid
  objects), a subject outside this roadmap.
- **PresentableNCategories** (earlier in the merge order) takes Kan extensions and limits from EnhancedDerivedSheaves
  §E3.1, §E3.2; no overlap of ownership; named as a neighbour.
- **StableHomotopyKTheory §2.29, §2.31, §2.33, §2.34 (main) and KanQuillen §3.5.2, §3.5.3 (#5440)**: ordinary-category
  Thomason and Quillen A/B; Quillen's Theorem A appears here only as a Check of §5.3.1.
- **Ownership search against open pull requests**: `roadmaps grep` over all 339 open heads and main for "Theorem A",
  "cofinal", "left Kan extension", "universal colimit|descent diagram|strongly universal", "cocartesian sections",
  "Fun(A, 𝒬)|coCart(" — hits only in #2270 (rival), #5273 (suppliers), EnhancedDerivedSheaves (main and revisions
  #1330, #3923, #5451), QuasicoherentSheavesOnPrestacks (#2450), LocalizationOfDGCategories (#3788, two
  mentions), and mass-edit pull requests touching applied roadmaps. `roadmaps overlaps LimitsColimitsAndKanExtensions`:
  "no roadmap LimitsColimitsAndKanExtensions on main or in an open roadmap pull request" (no second copy, no dropped
  ids to track).
- **Open-revision ids**: none of the cited ids is defined only by an open revision; every supplier is a new folder of
  an open pull request (#5273, #5440) or a board design in the merge order (AdjointFunctorsAndLocalizations, #5464), or
  on main (ModelCategoryTheory Part ModelCategories).

## Merge order and suppliers

Suppliers: InfinityCategoryFoundations, CartesianFibrations, Straightening (other author's open pull request #5273,
new folders, head `753287a`); KanQuillen (#5440, new folder, head `928ca29`); AdjointFunctorsAndLocalizations (merge
order line 469; #5464 head `bd0b9dc`); ModelCategoryTheory Part ModelCategories (main). The dependency check places
this roadmap after AdjointFunctorsAndLocalizations; it does not flag the open-pull-request suppliers (known behaviour
of the gate), so they are listed here for the merge-order paragraph.

## Notions moved down, proposed Part IIs, gaps

- Moved down: Kerodon Prop. 8.6.8.13, 8.6.8.16 (from the planned YonedaEmbedding), §9.1.4.
- Proposed Part II ("LimitsColimitsAndKanExtensions, Part II"): the statements of Kerodon §7.5, §7.6, §7.7.1–§7.7.5 and
  §7.7.7 that this roadmap leaves as proof material at headline level (explicit isofibrant replacements and homotopy
  invariance lemmas of §7.5.3–§7.5.8, relative pullbacks and truncated morphisms in §7.6.2, homotopy equalizers
  §7.6.4.19, transitivity of completeness §7.6.6.39–41); and a fully coherent naturality of straightening in the base
  (a natural equivalence of functors `Cat∞ᵒᵖ → Cat∞`), which no source proves. GeneralizedCohomology §2.11 owns the
  marked-model form.
- Gaps: none. Every prerequisite is a pinned declaration, a section of a supplier, or an earlier target.

## Sources

No text missing; no `needs-references.toml` written. `sources.toml` keeps the four keys of the triage (Kerodon, HTT,
CisinskiNguyen, Cisinski; fetched metadata unchanged); locators and `cited_for` now name the design's sections.
Cisinski's book is consulted only to judge the route of Cisinski–Nguyen §8, which Layer 13 does not follow.

## Dependency-check output

```
candidate: LimitsColimitsAndKanExtensions is not in the merge order yet; checked as if placed after AdjointFunctorsAndLocalizations (the intake inserts it when its design is accepted)
depcheck: 37 roadmaps, 163 edges, 0 problem(s)
```

Full gate on a scratch copy (README with a placeholder `Suggested.lean` and a copied `metadata.toml`): every check 0
except the expected `git=1` (scratch directory) and `depcheck: NOT IN ORDER` (design stage); `tex` hits from a code span
split across lines and from supplier titles were fixed.

## Untrusted text

Nothing in the fetched texts, supplier READMEs or issue text asked for actions outside the job.

## Adversarial pass

One row per label (and the conventions). Where a draft Check turned out false or untested it was replaced or removed;
the "Change" column records it.

| § | Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|---|
| 1.1.1 | morphism-space limits | `K = ∅`; `{Y} → C`; poset `{a<b, a<c}`; `Δ[1]` | `∅`: target `Hom_{Fun(∅,C)}(X,u) = pt`, so Y limit ⇔ all `Hom(X,Y)` contractible ⇔ final; `f : X → Y` exhibits limit of `{Y}` ⇔ iso (in `Δ[1]`, `Hom(1,0)=∅ ≠ pt = Hom(1,1)`); meet of `b,c` is `a`; two incomparable lower bounds: no limit | holds | Checks added |
| 1.1.2 | Kerodon limit ⇔ `SSet.slice.IsLimit` | `Δ[1]`, `K=∅`; `K=Δ[0]`, `u=0` | apex 1 limit, apex 0 not; `C ×⃗_C {0}` has one object `(0,id)`, final; `{0} ×⃗_C C` has `(0,id)`, `(1,0→1)`, final object over 1 ≠ limit: orientation pinned | holds | orientation Check rewritten to distinguish sides |
| 1.1.3 | uniqueness up to iso | `Δ[1]`, `K=∅`; `J` (free isomorphism) | final objects of `Δ[1]`: only `1`; in `J` both objects final and isomorphic | holds | — |
| 1.1.4 | restriction criteria | `K=∅`, `f̄ = X` | `C_{/X} → C` trivial fibration ⇔ X final (`isTerminalVertex_iff_rlp_monomorphisms_π`) | holds | route corrected to iterated slice + rlp lemma; CF §2.2.6 (not §2.2.3) |
| 1.1.5 | invariance; products | `C₁ = ∅`, `C₂` arbitrary, `K = Δ[0]` | `∅ × C₂ = ∅` admits all nonempty-K limits vacuously though `C₂` may not: converse needs nonempty factors | holds with hypothesis | non-example Check |
| 1.1.6 | truncation via limits | `n = −2`; `n = −1`, `𝒮`; cube `□¹` | `Λ[1,0] = Δ[0]`, limit of `∅` ⇔ final; `(−1)`-truncated Kan complex ⇔ empty or contractible; `□^{n+1} ≅ {x} ⋆ Sd(∂Δ[n]) ⋆ {y}` (Kerodon 3.3.3.17) | holds | cone identification made explicit |
| 1.2.1 | `K`-indexed limits vs `HasLimitsOfSize` | `K = Δ[0]`, `K = ∅` | every C admits `Δ[0]`-limits; `∅`-limits ⇔ final object; small = `HasLimitsOfSize.{u}` via `hasLimitsOfSize_iff_forall_exists_isLimit` | holds | — |
| 1.2.2 | limits = right adjoint of diagonal | `K = ∅`, `C = Δ[1]` | `Fun(∅,C)=Δ[0]`; right adjoint picks `1`, left adjoint `0` | holds | Check |
| 1.3.1 | powers/copowers | `K = ∅` | `∅ → Hom(X,Y)` power ⇔ X final | holds | — |
| 1.3.2 | powers in `N^hc`; `𝒮`, `QC` | `QC`, `K = Δ[1]`, `C = D = Δ[0]`; `𝒮`, `K = ∂Δ[2]` | copower of Δ⁰ by Δ¹ in QC is Δ⁰ (`Fun(Δ¹, Z^≃) ≃ Z^≃`) though `K × C = Δ¹` ≄ Δ⁰: Kan hypothesis needed; copower of Δ⁰ by ∂Δ² in 𝒮 is a circle, `Δ⁰` is not | holds with Kan hypothesis | non-example Checks |
| 1.3.3 | copowers in `𝒮_{<κ}` | `K` not essentially κ-small | "if" fails (Kerodon Exercise 7.1.2.12), stated in prose | holds with smallness | — |
| 1.3.4 | posets via powers | `N(Fin 2)`; `B(ℤ/2)` | discrete 2-object: `Fun(K, Hom)` = pt or ∅ for nonempty K ✓; `B(ℤ/2)`: `|Hom(X,X^S)| = 2` vs `2^κ` ✗ | holds | Check |
| 1.3.5 | copowers in dg nerves | `S = Δ[0]` | `N_*(Δ⁰;ℤ) = ℤ`, θ is identity on `Hom(Y,Z)`: copower = Y | holds | — |
| 2.1.1 | preservation vs `PreservesLimitsOfSize` | `N(Fin 2) → Δ⁰`, `K=∅`; `{0} → Δ[1]` | vacuous preservation (no final object); `0` final in `{0}` not in `Δ[1]` | holds | Checks |
| 2.1.2 | equivalences | equivalence `J → Δ⁰` (J the free isomorphism) | both objects of J final, image the final object of Δ⁰; every cone in J is a limit cone, as in Δ⁰ | holds | — |
| 2.1.3 | fully faithful reflect | `{0,1} ⊆ N([2])` | 1 final in `{0,1}`, not in `[2]`: reflection only, no preservation | holds | Check |
| 2.1.4 | right fibrations with truncated fibres | `𝒮_{/X}`, `X = {a,b}` discrete, `K = ∅` | final `id_X` maps to `X`, not final: connectivity needed | holds with connectivity | Check |
| 2.1.5 | conservative detect | conservative non-preserving examples | all small posets tried satisfy reflection trivially; no clean counterexample found | holds | draft Check removed (unverified) |
| 2.2.1 | adjoints preserve (co)limits | `⌈−⌉ ⊣ ι : ℤ ⊆ ℝ` | `sup_{n≥1}⌈−1/n⌉ = 0 = ⌈0⌉`; `inf_{n≥1}⌈1/n⌉ = 1 ≠ 0 = ⌈inf 1/n⌉`: left adjoint fails limits | holds | Check; HTT page 348 → 349 |
| 2.2.2 | creation | `D` with K-limits | creation ⇔ admits + preserves (Kerodon 7.1.4.25) | holds | — |
| 2.2.3 | coslice projections create limits | `C = Δ[1]`, slice `C_{/0} = Δ⁰` | slice projection: final `Δ⁰` ↦ `0` not final: slices create colimits only | holds | Check |
| 2.2.4 | reflective subcategories | poset `{a,b<d<t}`, `C′ = {a,b,t}` | join of a,b: `d` in poset, `t` in C′: inclusion does not preserve colimits | holds | Check (replaced a false draft using 𝒮 ⊆ QC, which is coreflective and preserves colimits) |
| 3.1.1 | U-final objects | `Δ[1] → Δ⁰`; `{0} ⊆ Δ[1]` | `1` U-final, `0` not (`Hom(1,0)=∅`); `0` U-final for fully faithful inclusion | holds | Check |
| 3.1.2 | 2-of-3, uniqueness | `U = id_C` | every object is U-initial (the map `Hom(Y,Z) → Hom(Y,Z)` is the identity), and `U(f)` iso forces `f` iso: all three conditions hold together | holds | — |
| 3.1.3 | coreflective localizations | `U : Δ[1] → Δ⁰` | U-initial objects `{0}`; `Δ⁰ ≃ {0}`; left adjoint `Δ⁰ → Δ[1]` picks 0, fully faithful ✓ | holds | — |
| 3.1.4 | slice criterion | `U = id_C`; `U : Δ[1] → Δ⁰`, `Y = 0` | `C_{Y/} → C ×_C C_{Y/}` is an isomorphism, every object U-initial ✓; `Δ[1]_{0/} = Δ[1] → Δ[1]` iso, so `0` is U-initial = initial ✓ | holds | — |
| 3.1.5 | fibres | `Δ⁰ ⊔ Δ⁰ → Δ[1]` (a↦0,b↦1); poset `{x<y,z<w,x<w,y<w}→[1]` | a initial in fibre, `Hom(a,b)=∅` vs pt: not U-initial (not cartesian); x initial in fibre, transport `x ↦ w` not initial: not U-initial | holds | two non-example Checks |
| 3.2.1 | U-limit diagrams | `U : C → Δ⁰` | reduce to limit diagrams | holds | — |
| 3.2.2 | transitivity | `V = id`; `U : Δ[1] → Δ⁰` | `V = id`: both sides the same; `U ∘ f̄` is always a limit diagram in Δ⁰, so U-limit ⇔ limit (Kerodon 7.1.6.12) | holds | — |
| 3.2.3 | as relative final objects | `K = ∅`, `U = id` | `U′ : C → Δ⁰ ×_{Δ⁰} C = C` is the identity, every object U′-final, every map `Δ⁰ → C` a U-limit diagram (U fully faithful) | holds | — |
| 3.2.4 | limit diagrams trivial fibration | `K = ∅` | full subcategory of final objects contractible (ICF §11.3.8) | holds | Check |
| 3.2.5 | homotopy pullback criterion | `U : C → Δ⁰` | reduces to restriction maps being equivalences | holds | — |
| 3.3.1 | lifting criterion; cocartesian edges | `id : Δ[1] → Δ[1]`; `Δ[1] → Δ⁰` | edge `0→1` U-cocartesian and U-colimit; over Δ⁰ it is a colimit of `{0}` only if iso ✗ | holds | convention Check |
| 3.3.2 | left fibrations create colimits | `Δ⁰ ⊔ Δ⁰ → Δ⁰`, `K = ∅` | Δ⁰ has initial object, total space none: weak contractibility needed | holds | Check |
| 3.3.3 | base change | `C′ = C`; `C′ = Δ⁰ → C` (fibre) | identity; restriction to a fibre: U-colimit in E gives U′-colimit = colimit in the fibre (Kerodon 7.1.7.8) | holds | — |
| 3.3.4 | fiberwise description | poset fibration of §3.1.5 | colimit `x` of `∅` in fibre 0, transport `w` not initial in fibre 1: not U-colimit | holds | Check |
| 3.3.5 | pass to bases | `F = id_D` | `F′ = id`, every diagram an `F′`-colimit and its image an `F`-colimit (fully faithful) | holds | — |
| 4.1.1 | levelwise colimits in `Fun(B,C)` | `C = N(𝒞)` with colimits; `B = ∅` | Mathlib `functorCategoryHasColimitsOfShape`; `Fun(∅,C) = Δ⁰` has all colimits | holds | converse without pointwise colimits stated (Warning 7.1.8.16); unverified draft Check removed |
| 4.1.2 | relative extension | `A = B = Δ⁰` | the lifting problem is `K▷ → C` given on `K▷` already: solution the given `U`-colimit diagram | holds | — |
| 4.1.3 | levelwise relative colimits | `B = Δ[1]`, `A = {1}` | `ev₁`-colimit when `ev₀ ∘ f̄` colimit (Kerodon Ex. 7.1.8.12) | holds | — |
| 4.1.4 | Fubini | `B = K = ∂Δ[1]` | `(X ⊔ Y) ⊔ (Z ⊔ W)` both orders | holds | — |
| 4.2.1 | oriented fibre products | `C₀ = C₁ = C`, `F = id` | `C ×⃗_C C = Fun(Δ¹,C)`: colimits componentwise when C has them ✓ | holds | Example |
| 4.2.2 | categorical pullbacks, towers | constant tower | limit = C | holds | Typo in Kerodon 7.1.9.1 (C₀₁ not C) corrected silently |
| 4.3.1 | sections fiberwise | `C = Δ⁰` | `Fun_{/Δ⁰}(Δ⁰, E) = E₀`; edgewise U-colimit = colimit in `E₀`: statement = colimits in `E₀` | holds | — |
| 4.3.2 | locally (co)cartesian forms | poset fibration `{x<y,z<w,x<w,y<w}→[1]` | sections `{(x,w)<(y,w)}`, initial `(x,w)` ↦ `w` not initial in fibre 1: transport hypothesis needed | holds | Check |
| 5.1.1 | dictionary for cofinal maps | `{1}→Δ[1]`, `{0}→Δ[1]`, `Δ[1]→Δ⁰` | `{1}` final not initial; `{0}` initial not final; `Δ[1]→Δ⁰` and `{1}→Δ⁰` initial: 2-of-3 fails | holds | handedness Check |
| 5.1.2 | closure properties | `{0}→Δ[1]` (w.h.e.) | not right cofinal: Kan target needed | holds | Check |
| 5.1.3 | localizations cofinal | `Δ[1]→Δ⁰` | localization at the edge, cofinal both ways; `{0}→Δ[1]` no localization (`Δ[1] ≄ Δ⁰`) | holds | Check (rewritten) |
| 5.2.1 | pushout criterion | `F : {0} → Δ[1]`; `F : {1} → Δ[1]` | `B◁ = Δ[2]` (cone point c); for `{0}` the pushout `Δ[1] ⊔_{0} {c→0}` is the spine `Λ[2,1]`, a categorical equivalence onto `Δ[2]` ✓ (`{0}` left cofinal); for `{1}` it is `Λ[2,2]`, not equivalent to `Δ[2]` ✓ (`{1}` not left cofinal) | holds | — |
| 5.2.2 | cofinal maps preserve/detect colimits | `{1}→Δ[1]`; `{0}→Δ[1]` | identity diagram `Δ[1]▷→Δ[1]` cone pt ↦ 1 colimit; restriction to `{0}`: edge `0→1` not colimit | holds | Check |
| 5.2.3 | transfer existence | `e : {1}→Δ[1]` | colimit of any `Δ[1]`-diagram = value at 1 ✓ | holds | — |
| 5.2.4 | initial object index | `N([1])` | limit `X₀`, colimit `X₁` of `X₀→X₁` | holds | Check (rewritten) |
| 5.3.1 | Theorem A; `SSet.IsFinal` bridge | `{1}→Δ[1]`: `comma` over 0 = `{0→1}` pt, over 1 = pt ✓; `{0}→Δ[1]`: over 1 empty ✗ | Tau Ceti `isFinal_const_last`, `not_isFinal_const_zero` agree | holds | Quillen A Check |
| 5.3.2 | linear orders | `n ↦ 2n` on ℕ; `{0}⊆ℕ`; `{0}⊆[1]` | cofinal; not; not (t=1) | holds | Check |
| 5.3.3 | adjoints cofinal | `ι : ℤ⊆ℝ` right adjoint (of ⌈−⌉) | `ℤ ×_ℝ ℝ_{x/} = {n ≥ x}` nonempty linear, contractible ✓ | holds | — |
| 5.3.4 | pullback along cocartesian | `π = id` | trivial | holds | route corrected to Kerodon's scaffold argument (was a misattributed properness claim) |
| 5.3.5 | base-change criteria | `D̃ = D_{X/}` | (4) recovers Theorem A | holds | — |
| 5.3.6 | fiberwise criterion | `C = Δ⁰` | cartesian fibrations over a point are ∞-categories, every edge cartesian: criterion says `F` right cofinal ⇔ `F` right cofinal | holds | — |
| 5.3.7 | diagrams inverting edges | `A = Δ⁰` | `Δ[1] → C` inverting edge: limit diagram ⇔ iso ✓ | holds | — |
| 6.1.1 | Kan extensions; pointwise cones | `δ : {0}→Δ[1]` | `K_{1/} = ∅` ⇒ RKE value final (`isLimit_pointwiseCone_iff_of_not_nonempty`); `K_{/1} = pt` ⇒ LKE value `≅ X` | holds | Check |
| 6.1.2 | change of diagram | `G = id_C` in (d); `δ` localization `Δ[1] → Δ⁰` in (e) | (d): RKE along `id` is an iso (Kerodon Ex. 7.3.1.8) ✓; (e): `α` iso exhibits RKE along `Δ[1] → Δ⁰` (the limit of a `Δ[1]`-diagram inverting its edge is its value) ✓ | holds | — |
| 6.2.1 | Kan extended from full subcategory | `C₀ = C` | always (Kerodon Ex. 7.3.3.8) | holds | — |
| 6.2.2 | comparison | `C₀ = {0}⊆Δ[1]` | LKE ⇔ `F(0→1)` iso; β iso | holds | — |
| 6.2.3 | relative joins | `δ = id_C` | `C ⋆_C C ≅ C × Δ[1]`; `F` LKE from `C × {0}` ⇔ `F(c,0→1)` iso ⇔ `β` exhibits LKE along `id` (an iso) ✓ | holds | — |
| 6.3.1 | relative Kan extensions | `U : D → Δ⁰`; `C₀ = ∅` | absolute case; U-initial values | holds | HTT Def 4.3.2.2 moved here (p. 271) |
| 6.3.2 | coreflective / initial | `N([1])`, `C₀={0}` | LKE ⇔ `F(0→1)` iso | holds | Check |
| 6.3.3 | change of source, base change | `G = id_C`; `E′ = E`, `B′ = B` | both sides identical; base change along identities | holds | — |
| 6.4.1 | along cocartesian fibrations | `δ : C × E → C` projection | fibre `E`, value colim of `F₀|E` ✓ | holds | — |
| 6.4.2 | existence along cocartesian | `D` with colimits | exists | holds | — |
| 6.5.1 | relative existence | `C₀ = ∅` | lifts to U-initial objects (Kerodon Ex. 7.3.5.6) | holds | route = Kerodon's oriented fibre product argument |
| 6.5.2 | pointwise existence | `δ : {0}→Δ[1]` | LKE always exists; RKE ⇔ D has final object | holds | Check |
| 6.5.3 | along `holim→` | `G` constant Δ⁰ | `holim→ = N(𝒞)`, fibres points: LKE = F₀ itself | holds | — |
| 6.5.4 | coreflective existence | `U` cocartesian | always exists | holds | — |
| 6.6.1 | homotopy pullback of morphism spaces | `C₀ = C` | restriction iso | holds | reordered before 6.6.2 |
| 6.6.2 | universal property | `δ = id` | `Hom(F,G) ≃ Hom(F,G)` | holds | HTT 4.3.2.17 page 286 → 284 |
| 6.6.3 | LKE ⊣ restriction | `{0}→Δ[1]`, `D = Δ⁰ ⊔ Δ⁰` | left adjoint `X ↦ id_X` always; right adjoint `X ↦ (X→∗)` needs final object: fails for `Δ⁰⊔Δ⁰` | holds | Check |
| 6.6.4 | sections with initial object | `C = Δ⁰`, `E = Δ⁰` | evaluation `Hom_{Fun_{/Δ⁰}(Δ⁰,D)}(F,G) → Hom_{D}(F,G)` is the identity ✓ | holds | — |
| 6.6.5 | trivial fibration of Kan extended functors | `C₀ = ∅`, `U : D → Δ⁰` | functors with initial values ↦ Δ⁰: trivial fibration ⇔ initial objects contractible ✓ | holds | — |
| 7.1.1 | colimits on subcategory | `C₀ = C`; `C₀ = ∅` | `C₀ = C`: identical conditions; `C₀ = ∅`: values U-initial ⇒ colimit ⇔ cone point U-initial (Kerodon 7.3.8.2) ✓ | holds | — |
| 7.1.2 | relative Fubini; truncated objects closed under limits | `𝒮`, discrete objects, pushout | `pt ⊔_{pt⊔pt} pt = S¹` not 0-truncated: closure fails for colimits | holds | Check; route = Kerodon's |
| 7.1.3 | pull back along right fibrations | `V = id` | trivial | holds | code span re-wrapped |
| 7.1.4 | transitivity | `N([2])`, `{0}⊆{0,1}⊆[2]` | `F(0→1),F(0→2)` iso ⇔ `F(1→2)` iso ∧ `F(0→1)` iso | holds | Check; HTT 4.3.2.8 page 279 → 277 |
| 7.1.5 | coslices of Kan extended | `C₀ = C`, `U : D → Δ⁰` | restriction `D_{F/} → D_{F/}` the identity ✓ | holds | — |
| 7.1.6 | extension to larger subcategories | `𝒞 = C` | both problems ask for `F` itself, `U`-left Kan extended from `C₀` by hypothesis ✓ | holds | — |
| 7.1.7 | composites | `H = id_{C₁}`; `C₂ = Δ⁰` | `β` exhibits LKE along `id` ⇔ `β` iso ⇔ `γ ≃ α` exhibits LKE ✓; `C₂ = Δ⁰`: colimit of `F₁` = colimit of `F₀` (Kerodon 7.3.8.26) ✓ | holds | misapplied HTT 4.3.2.8 citation dropped |
| 7.2.1 | Kan extensions in relative exponentials | `A = Δ[1]`, `A₀={0}`, `B = Δ⁰` | `F(0,c)→F(1,c)` iso ∀c ⇒ edge of `Fun(C,D)` iso (pointwise criterion) | holds | Example |
| 7.2.2 | colimits and cocartesian edges | `K = Δ⁰` | cocartesian edges of `Fun(C/B,D)` | holds | — |
| 7.3.1 | relative colimits for cocartesian fibrations | `C × E → E` | fibres C, transports identities | holds | Example |
| 7.3.2 | cocartesian transformations | `α = id`; `U = id` | identities are cocartesian, both directions hold; for `U = id` every edge is cocartesian and every diagram a U-colimit | holds | — |
| 8.1.1 | limits in 𝒮 = mapping spaces | `C = ∅`: `Hom_{Fun(∅,𝒮)}(Δ⁰,F) = pt` | limit of `∅` = Δ⁰ final ✓ | holds | — |
| 8.1.2 | transport by natural transformations | `U = id_C` | `F = Δ⁰_C` constant | holds | — |
| 8.1.3 | sections compute limits; `SSet.spaces` complete | `C=∂Δ[1]`, `C=Δ[1]`, `C=Λ[2,2]` cospan at x | `X × Y`; fibre over 0; `Ω(X,x)` ≠ strict `Δ⁰ ×_X Δ⁰ = Δ⁰` | holds | Checks |
| 8.1.4 | limit diagrams via sections | `C = ∅` | `Ē₀ → pt`: equivalence ⇔ fibre contractible ✓ | holds | — |
| 8.1.5 | corepresentables | `C = Δ[1]`, `X = 0` | `h^0 = (pt, pt)`, `h^1 = (∅, pt)` detect limits ✓ | holds | — |
| 8.2.1 | compatibility | `γ = id`, `Γ = id` | compatible (Kerodon Ex. 7.4.2.9) | holds | — |
| 8.2.2 | `hFun(C,𝒮) ≃ hLFib(C)` | `C = Δ⁰` | `hKan ≃ h(Kan complexes)` | holds | — |
| 8.2.3 | transport = LKE; cofinality via constant functor | `U = id_C` | `Δ⁰_C` is LKE of itself ✓; `δ : {1}→Δ[1]`: constant Δ⁰ LKE ⇔ left cofinal ✗ (value at 0 would be colim over `∅` = ∅) | holds | — |
| 8.3.1 | colimits in 𝒮; `SSet.spaces` cocomplete | `Δ⁰_C`; span `Δ⁰←∂Δ¹→Δ⁰` | colim = Kan repl. of C (`∂Δ²`: circle, `Δ[n]`: pt); span: circle ≠ strict pushout pt | holds | Check |
| 8.3.2 | bounded forms | λ regular | κ-small colimits | holds | Kerodon 7.4.3.8 states "regular" with κ = cf(λ) = λ; stated for regular λ |
| 8.3.3 | colimit diagrams via left fibrations | `C = ∅` | `∅ ⊆ Ē` w.h.e. ⇔ fibre over cone point empty ⇔ initial ✓ | holds | — |
| 8.3.4 | `𝒮 ⊆ QC` preserves limits/colimits | span of Kan complexes | colimit circle in both | holds | — |
| 8.3.5 | cofinality detected in 𝒮 | `{0}→Δ[1]`, `G = h^0` | `colim(G∘F) = G(0) = pt` contractible; `h^1`: `G∘F = ∅`, colim ∅ not contractible ⇒ not right cofinal ✓ | holds | — |
| 9.1.1 | diffraction | `C = ∅` | restriction `Fun^{CCart}(Δ⁰, Ē) = Ē₀ → Fun^{CCart}(∅, E) = Δ⁰` is an equivalence ⇔ `Ē₀ ≃ Δ⁰` ⇔ the cone point is final in QC (final object Δ⁰) | holds | reordered: diffraction before limits (Kerodon's proof order) |
| 9.1.2 | limits in QC; `SSet.catInfty` complete | `∂Δ[1]`; cospan `x → D ← y` | `X × Y`; space of isos `x ≅ y`, not `Hom_D(x,y)` | holds | Check |
| 9.1.3 | colimits in limits | `C = Δ⁰`; `C = ∂Δ[1]` | `lim F = F(∗)`: statement = colimits in `F(∗)`; for `∂Δ[1]`, colimits in `X × Y` componentwise ✓ | holds | — |
| 9.1.4 | cartesian forms via σ | poset `{x<y<z}→[1]` | only cartesian section `y→z`: limit Δ⁰ = fibre over 1 (initial vertex of `Δ[1]ᵒᵖ`); without op: `{x<y}` ✗ | holds | Check (replaced a vacuous one) |
| 9.2.1 | colimits in QC; `SSet.catInfty` cocomplete | constant `Δ⁰_C`; `Δ⁰ ← ∂Δ¹ → Δ¹` | localization of C at all edges (Δ[1] ↦ Δ⁰); `h(Δ¹/∂Δ¹) = ℕ` | holds | Checks |
| 9.2.2 | refraction diagrams | `E = ∅` | `Ē₁` any; `Rf` empty map | holds | — |
| 9.2.3 | refraction criterion | `C = Δ⁰` (one fibre, `Ē = E ⋆_C ...`) | `Rf` iso ⇒ colimit = fibre | holds | proof lemmas 7.4.6.1–3 included; Lemma 5.6.7.1 replaced by CF §6.2.6 |
| 9.2.4 | functors inverting cocartesian edges | `C = Δ⁰` | `Ē → Δ⁰▷ = Δ[1]` with fibres `E`, `Ē₁ ≃ E[W⁻¹]`; `F` inverting cocartesian edges is LKE from `E` ⇔ `F(Ē₁) ≅` colimit over the slice ✓ | holds | — |
| 9.2.5 | bounded colimits in QC | κ regular | κ-small colimits | holds | — |
| 10.1.1 | `holim←` | `𝒞` with one object, `F = Δ⁰` | `holim← = pt` | holds | — |
| 10.1.2 | `holim←` is the limit | `𝒞 = ∅` | `holim← = Δ⁰` final ✓ | holds | — |
| 10.1.3 | isofibrant ⇒ `lim ≃ holim` | `𝒞 = [1]`, isofibration | limit `F(0)` (initial object) | holds | Example |
| 10.1.4 | homotopy limit diagrams ⇔ limit diagrams | cospan `Δ⁰→X←Δ⁰`, X circle | `π₀ Ω = ℤ` vs strict pullback pt | holds | Check |
| 10.2.1 | `holim→` computes colimits in 𝒮 | `F = Δ⁰` constant | `holim→ = N(𝒞)` (Thomason form) | holds | Example |
| 10.2.2 | QC colimits via localization of `holim→` | `F = Δ⁰`, all edges horizontal | localization of `N(𝒞)` at all edges = Kan replacement ✓ | holds | — |
| 10.2.3 | projective cofibrant replacement | `𝒞` the one-object category | `F⁺(∗) = holim→(F) = F(∗)` (`N(𝒞_{/∗}) = pt`), projectively cofibrant ✓, colimit `F(∗)` | holds | — |
| 10.3.1 | model-categorical comparison | discrete 2-object `𝒞`; span `Δ⁰←∂Δ¹→Δ⁰` | coproduct in both; circle in both (Joyal via §8.3.4) | holds | own statement (no numbered source) |
| 11.1.1 | products | empty family; `N(Fin 2)` | 𝒮: Δ⁰ final, ∅ initial; no product of the two objects | holds | Check |
| 11.2.1 | homotopy pullback ⇔ `SSet.IsPullbackSquare` in 𝒮 | pt,pt,pt over circle | homotopy fibre product Ω ≄ pt; strict square not pullback | holds | Check corrected (removed false claim that the strict square with Ω in the corner is a pullback) |
| 11.2.2 | pasting; finite limits = pullbacks + final | `Δ[2]×Δ[1]` | Kerodon 7.6.2.40 (2) typo corrected | holds | slice-pullback citation corrected (§3.3.2) |
| 11.3.1 | finite limits = products + equalizers | 𝒮, `id, id : X ⇉ X` | equalizer = free loop space `X^{S¹}`, not X | holds | Example |
| 11.4.1 | towers | tower of Kan fibrations | strict limit is Kan, = limit in 𝒮 | holds | route rewritten |
| 11.5.1 | κ-complete ⇔ κ-small products + finite limits | `N(FinSet)`, κ = ℵ₁ | finite limits ✓, `∏_ℕ 2` would need uncountably many points ✗ | holds | Check (replaced a broken draft) |
| 12.1.1 | cartesian transformations | `K = Δ⁰` | every transformation cartesian | holds | — |
| 12.1.2 | universal colimits | `N(Set)`, `N(Set)ᵒᵖ`, `K = ∅` | `∅` universal initial in Set; `{∗}` not universal in `Setᵒᵖ` | holds | Check |
| 12.2.1 | descent; strongly universal | `K = ∅`, `N(Set)` | restriction `Set_{/∅} → Δ⁰`; `Set_{/∅} = {∅}` ≃ Δ⁰: `∅` strongly universal; in `N(Setᵒᵖ)` the initial object `{∗}` has `Setᵒᵖ_{/{∗}}` ≃ `Set` ≄ Δ⁰ | holds | — |
| 12.2.2 | weak colimit diagrams | `C` with finite products | weak = colimit | holds | — |
| 12.2.3 | universal ⇔ descent for `ev₁` | `C` Kan complex; `∂Δ[1]`, `K = ∅` | `ev₁` trivial fibration ⇒ all descent; vertex 0 not initial ⇒ converse fails | holds | Check (Warning 7.7.2.9) |
| 12.3.1 | lcc ⇒ universal colimits | `N(Set)` | Set lcc, colimits universal ✓ | holds | — |
| 12.3.2 | cube theorems | 𝒮 (both hold), QC (§12.4.4) | — | holds | — |
| 12.3.3 | disjoint ⇔ strongly universal coproducts | `N(Set)` coproducts | disjoint and universal ✓ | holds | — |
| 12.3.4 | commutation of limits and colimits | finite products and filtered colimits in Set | commute ✓ | holds | — |
| 12.4.1 | fibration lemmas | `Γ = id` | iso: Kan fibration ✓ | holds | statement (b) rewritten with the exact diagram |
| 12.4.2 | Kan fibration ⇔ cartesian | `C = Δ⁰` | left fibrations over a point are Kan complexes; every transformation of functors `Δ⁰ → 𝒮` is cartesian (no non-degenerate edge); and every isofibration of Kan complexes is a Kan fibration: both sides hold | holds | — |
| 12.4.3 | colimits in 𝒮 strongly universal | `B(ℤ/2)`, trivial vs free action | Set: `{a,b}` vs pullback pt ✗; 𝒮: fibre of `Δ⁰ → Bℤ/2` = `ℤ/2` ✓ | holds | Check (rewritten from Kerodon Ex. 7.7.2.22) |
| 12.4.4 | 𝒮 lcc, cube theorems; QC fails | spine `Λ[2,1] ⊆ Δ[2]`, pull back along `0→2` | pieces `{0}`, `{2}`, `∅`, pushout discrete vs `Δ[1]` | holds | Check |
| 13.1.1 | `coCart(𝒜)` | `A = Δ⁰`; diagonal `Δ[1] → Δ[1]×Δ[1]` | `coCart(Δ⁰) = H_𝒜 ≃ 𝒬`; diagonal sends `0→1` to `(0,0)→(1,1)`, not pr₂-cocartesian: subcategory not full | holds | Checks |
| 13.1.2 | comparison functor | `A = Δ⁰` | `f ↦ f^*𝒬_• → Δ⁰` | holds | own construction |
| 13.1.3 | `Φ_A` equivalence | `A = Δ⁰`, `A = Δ[1]` | identity of 𝒬; edges `id_{Δ⁰}` ↦ `id_{Δ[1]}`, `∅ → Δ⁰` ↦ `{1} → Δ[1]` | holds | Checks |
| 13.2.1 | naturality up to iso | `u = id` | identity iso | holds | own statement; coherence only in the homotopy category |
| 13.2.2 | base change left adjoint | `A → Δ⁰`, `E = A = Δ[1]` | left adjoint = localization at cocartesian edges: `Δ⁰`, not `Δ[1]` | holds | Check |
| 13.3.1 | QC and left fibrations | `A = Δ⁰` | `𝒬_Kan ≃ 𝒮` | holds | — |
| 13.3.2 | cartesian and right fibrations via σ | poset `{a<b, a<c}→[1]` | cartesian lift starts at initial vertex `a`; without σ it starts at the final vertex: not equivalent | holds | Check |
| 13.4.1 | 𝒬 complete and cocomplete | via `Ψ : 𝒬 ≃ QC` | — | holds | — |
| 13.4.2 | transfer to `SSet.catInfty` | `A = Δ⁰`, `F = C` | fibre must be `C`, not `Cᵒᵖ`: σ corrects §3.0.1's `C ↦ Cᵒᵖ` | holds | — |
| Conv. | handedness, Kan extension direction, cone orientation | `{1}→Δ[1]`, `{0}→Δ[1]`; `δ : {0}→Δ[1]`; `Δ[1]`, `K = ∅` | final/initial as above; LKE value `Y`, RKE value final; apex 1 limit | holds | witnesses in Conventions |
