<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31198#issuecomment-7627185261 -->
Review (claude) of f1d3c5a

Verdict: needs_changes

**Source independence:** 8 passages compared with 2 sources, none shared beyond a forced statement of about a dozen words; largest share Kerodon, about 270 of about 280 locators; contents compared with Kerodon chapter 6: not one to one, coinciding runs forced by the dependency lines named above.

**Research link:** Layers 2–6 are the adjunction theory of Lurie (Higher Topos Theory, 2009, §5.2) in the form of Lurie's Kerodon chapter 6; Layers 8–13 are Kerodon's localization theory, which its chapters 7 and 8 use for cofinality and the Yoneda embedding; this rests on the README's Downstream consumers and on Kerodon and HTT as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Adjunctions of ∞-categories, their contractible space of choices and "a fully faithful right adjoint exhibits a localization" have two owners: this roadmap and GeneralizedCohomology §2.11, which is on main

   A reader who wants the unit–counit theory of adjoint functors of quasicategories finds it planned twice, with two definitions, and cannot tell which roadmap an implementer should follow or which statement a later roadmap should cite. A roadmap on main is earlier than every open one, so the duplication has to be settled from this side.

   How I know. In `TauCetiRoadmap/GeneralizedCohomology/README.md` on main, §2.11, the paragraph that begins "Using the preceding slice/join cone" (lines 1600–1614) plans: adjunctions defined by the representable mapping-space pairing, with unit, counit, triangle comparisons and contractible space of choices; and that a fully faithful right adjoint exhibits a localization, with HTT Prop. 5.2.7.12 as its locator. The same sentences stand unchanged at the head of the open pull request that adds the family's first three Parts (#5273, lines 1646–1660 of its GeneralizedCohomology README): that pull request makes §2.11 cite Parts InfinityCategoryFoundations, CartesianFibrations and Straightening for the statements those Parts share, and nothing there hands the adjunction statements to a fourth Part. Here, "Scope and ownership" opens with "This roadmap owns adjoint functors between ∞-categories", and its paragraph "Boundary with GeneralizedCohomology §2.11" says the roadmap "compares with them and does not consume them"; the coinciding targets are §2.1.2, §3.1.1, §6.1.2, §6.2.2 and §9.1.3. Comparing is not an ownership: after both texts are on main, the same theorem (for instance §6.2.2 against "contractible space of choices") is planned in two places.

   The smallest change is in that boundary paragraph: name one owner for each of the three coinciding statements. Two ways are open. (a) GeneralizedCohomology §2.11 stays the owner of the statements in its form (adjunction by the mapping-space pairing; the contractible space of choices; HTT Prop. 5.2.7.12), and this roadmap states its targets as the variants they are, each with its one clause of difference, and names the bridge: §6.1.2 is exactly the comparison between Kerodon's unit and the mapping-space pairing, §6.2.2 is the contractibility for pairs `(G, η)` in the comma `A_F`, §9.1.3 adds the converse direction. The bullets of the paragraph already say most of this; what is missing is the sentence that §2.11 owns its form and that these sections are the kept variants. (b) This roadmap owns them, and GeneralizedCohomology §2.11 cites it, as it does the first three Parts at the head of the family's pull request; that is a revision of a roadmap on main, which this package cannot carry, so it needs the maintainers' decision (see the last section). I checked (a) against the instance that raised the point: with (a), §6.2.2 and the §2.11 sentence no longer claim the same statement, since §6.2.2 is about Kerodon's units and §6.1.2 is the cited comparison.

**Summary.** The design is mathematically sound in everything I could compute or read: all 279 Kerodon locators and all ten HTT locators resolve, every worked example I recomputed is correct, and every supplier section it cites exists where cited. One finding blocks: GeneralizedCohomology §2.11, on main, already plans adjunctions of ∞-categories with their contractible space of choices and the theorem that a fully faithful right adjoint exhibits a localization, and the design keeps both roadmaps as owners. There are three small corrections and five format notes, none blocking.

## C01 — HTT Prop. 5.2.2.12 does not state what §5.1.2 cites it for

§5.1.2 (transport along a fibration over `Δ[1]` that is cartesian and cocartesian is adjoint) gives "HTT, Prop. 5.2.2.12, p. 345" beside Kerodon Prop. 6.2.5.4. A reader who opens HTT there finds another statement: Prop. 5.2.2.12 (HTT line 16373, printed p. 345) says that a functor whose induced functor of `H`-enriched homotopy categories has a right adjoint has a right adjoint. The Kerodon locator supports §5.1.2 in full (Kerodon line 52491), so no result is affected. In HTT the statement of §5.1.2 is the definition of an adjunction, Def. 5.2.2.1 (p. 340), read with the correspondence associated to a functor; cite that, or drop the HTT locator here. The manifest's `cited_for` entry "§5.1.2 (Prop. 5.2.2.12)" changes with it.

## C02 — `SSet.relativeCellComplex` is not the skeletal cell structure at the pin

§12.1.3, §13.1.1, §13.2.3 and "From Mathlib" cite `SSet.relativeCellComplex` in `Mathlib/AlgebraicTopology/SimplicialSet/Skeleton.lean` for the presentation of a monomorphism by attaching cells `∂Δ[n] ⊆ Δ[n]`. At the pin that file declares `SSet.relativeCellComplexOfMono` (with `SSet.skeletonOfMono`); the only declaration whose last component is `relativeCellComplex` is `SSet.Subcomplex.Pairing.RankFunction.relativeCellComplex` in `Mathlib/AlgebraicTopology/SimplicialSet/AnodyneExtensions/RelativeCellComplex.lean`, which is about horn cells of a pairing. Write `SSet.relativeCellComplexOfMono` in the four places.

## C03 — The first example of Layer 1 is mistyped

Under "Examples" of Layer 1: "any other unit `x ≤ g′(x)` for a right adjoint `g′` of `⌈−⌉` is a unit exactly when `g′ = ι`". Here `g′ : ℤ → ℝ`, so `g′(x)` has no meaning for a real `x`, and "a unit for a right adjoint … is a unit" is circular. What §1.2.1 (1) gives, and what I checked, is: for a monotone `g′ : ℤ → ℝ` with `x ≤ g′(⌈x⌉)` for all `x`, taking `x = n` gives `β : ι ≤ g′`, and the inequality is the unit of an adjunction `⌈−⌉ ⊣ g′` exactly when `g′ = ι`. Say that.

## N01 — Process wording in the Check of §6.2.2

"(the filed form of this statement is false)" refers to an earlier state of the request; the Check reads as well without the parenthesis.

## N02 — One tag sits one label off

§8.2.5 and §11.1.3 give "Part InfinityCategoryFoundations §5.2.3 (tags 01BP, 01BQ)"; in that Part tag 01BP is in §5.2.2 and 01BQ in §5.2.3.

## N03 — `SSet.KanComplex` is Mathlib's

The *Needs:* lines of §3.1.1 and §6.2.2 and "From Tau Ceti" list `SSet.KanComplex` as Tau Ceti's; it is `Mathlib/AlgebraicTopology/SimplicialSet/KanComplex.lean`.

## N04 — Two sentences of orientation

"How to read the build" lists §2.2.1 among the headline theorems, but §2.2.1 is the only one of the nine without the sentence the other eight carry. And "Scope and ownership" gives the generality as "that of Kerodon chapter 6"; the mathematical description that follows it in the same sentence would stand alone.

## N05 — The manifest writes Kerodon's author as a quoted list

`sources.toml` has `authors = "['Jacob Lurie']"` for Kerodon (a string) and `authors = ["Jacob Lurie"]` for HTT (a list).

## Questions for the author

- §4.4.1 and §8.1.4 rest on "ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3" (`Ex^∞` is a Kan complex; `X → Ex^∞(X)` is a weak homotopy equivalence). On main the ModelCategoryTheory family has no Part KanQuillen; an open pull request (#4663) adds one, and I could not open its text with the tools of this review. Do §2.2.2 and §2.2.3 at its head state these two facts?
- The route of §6.2.1 takes the morphism spaces of the comma `A_F` as homotopy fibers by "the coslice form of §10.4.10, transported along the pullback square defining the comma". Part InfinityCategoryFoundations §10.4.10 (read) is the statement for a coslice `C_{X/}`; which section gives the passage to a pullback along the left fibration? The statement is correct (I derived it from the homotopy pullback of morphism spaces along an isofibration); the question is only which label an implementer cites.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, unit direction | `ℤ ⊆ ℝ`, `x = 1/2` | `⌈x⌉ ≤ n ⇔ x ≤ n` holds; `⌊1/2⌋ = 0`, `1/2 ≤ 0` false | ceiling is the left adjoint, as stated | none |
| Conventions, localization ≠ reflective | poset `{z<x, z<y}` → `Δ[1]` | nerve is `Λ[2,0]`; collapsing `z→y` leaves the edge `z→x`, i.e. `Δ[1]`; a right adjoint would send `1` to a greatest element, `x`,`y` incomparable | localization with no right adjoint | none |
| Conventions, duals | endofunctors of `Type`, `A = Bool` | `ExactPairing Y X` has `coev : 𝟙 → Y ⊗ X`, `ev : X ⊗ Y → 𝟙` (Mathlib `Monoidal/Rigid/Basic.lean`); `|Bool → Unit ⊔ Unit| = 4`, `|(Bool → Unit) ⊔ (Bool → Unit)| = 2` | Kerodon's right dual of `X` is `ExactPairing Y X` | none |
| §1.1.2 (sample 1.1) | Kerodon Prop. 6.1.2.9 (line 50567) | source has (1) ⇔ (3) and uniqueness of `ε`; (2) is Mathlib's absolute left Kan lift, `LeftLift.IsAbsKan.adjunction` at the pin | supported | none |
| §1.3.1 Check | `[1]`, inclusions of `{1}`, `{0}` | `const ⊣ incl₁`: unit at `0` is `0 ≤ 1`, counit identity; `incl₀ ⊣ const`: unit identity, counit `0 ≤ 1` | correct, neither functor an equivalence | none |
| §1.3.2, §1.3.3 (sample 1.3) | Kerodon Prop. 6.1.4.6, 6.1.4.7 (lines 50910, 50980) | six conditions (1), (1′), (2), (2′), (3), (3′) agree clause by clause; in `[1]` with `const ⊣ incl₁`, `ε = id` and `incl₁` is fully faithful, both sides true; with `incl₀ ⊣ const`, `ε` not invertible and `const` not faithful on `Hom`, both false | supported | none |
| §1.4.1 | `tensorLeftHomEquiv`, `tensorRightHomEquiv` at the pin | with `ExactPairing Y X`: `(X ⊗ A ⟶ B) ≃ (A ⟶ Y ⊗ B)` and `(A ⊗ Y ⟶ B) ≃ (A ⟶ B ⊗ X)` | matches (1), (2) | none |
| §2.1.2 Check (sample 2.1) | `N(⌊−⌋)`, `x = 1/2` | a unit would be `x ≤ ⌊x⌋`: `1/2 ≤ 0` false | correct | none |
| §2.2.1 (headline, sample 2.2) | Mathlib `SSet.QCat.bicategory` (StrictBicategory.lean:65), diagrammatic composition | unit `𝟙 C ⟶ F ≫ G` is `id_C → G ∘ F`; Kerodon Rem. 6.2.1.4 | directions agree | none |
| §2.2.3 (3) | Kan complexes | Kerodon Rem. 6.2.1.12: right adjoint ⇔ homotopy equivalence | supported | none |
| §2.2.4 (2) | `E = C`, `H = id` | unit `H → H∘G∘F` is `Hη`; counit `K∘F∘G → K` is `Kε`; `G^* ⊣ F^*` | variance correct | none |
| §2.3.1, §2.3.2 (sample 2.3) | Kerodon Prop. 6.2.1.13, 6.2.1.14 (lines 51573, 51592); `K(ℤ,2)` | `π₁ = 0` so `hX` is trivial and `id` is a unit on homotopy categories; `π₂ = ℤ ≠ 0` so `Δ[0] → X` is no homotopy equivalence | hypothesis "F has a right adjoint" needed, as stated | none |
| §3.1.1 (sample 3.1) | Kerodon Prop. 6.2.1.17 (line 51635); `ℤ ⊆ ℝ` | `Hom(⌈x⌉, n) → Hom(x, n)`: both empty or both a point | supported | none |
| §4.1.1, §4.1.2 Checks | `ℤ, ℚ ⊆ ℝ` | `1/2 ≤ 1`: local (`1 ≤ n ⇔ 1/2 ≤ n`), not colocal (`n = 1`: `1 ≤ 1/2` false); no least rational `≥ √2` | correct | none |
| §4.3.1 (sample 4.3) | Kerodon Cor. 6.2.2.25, Rem. 6.2.2.26 (lines 51982, 51998) | four conditions agree; `{1} ⊆ N([1])`: counit identity, `F∘G = id` | supported | none |
| §4.3.3 Check | `L(x) = x + 1` on `ℝ` | `η_{L x}` is `x+1 ≤ x+2`, not invertible | correct | none |
| §5.1.1, §5.1.2 (sample 5.1) | Kerodon Lemma 6.2.5.1, Cor. 6.2.5.2, Rem. 6.2.5.3, Prop. 6.2.5.4 (lines 52465–52491); HTT Prop. 5.2.2.12 | Kerodon agrees; HTT 5.2.2.12 is a different statement | supported by Kerodon | C01 |
| §5.1.3 Check (headline) | `⌈−⌉ ⊣ ι`; `{1} : Δ[0] → Δ[1]` | join relation `x ≤ n ⇔ ⌈x⌉ ≤ n`; second: `a ≤ i ⇔ 1 ≤ i`, so no edge `a → 0` and no cartesian lift at `0`; `Hom(1, 0) = ∅ ≠ pt` so no right adjoint | correct | none |
| §5.2.1 Check | poset `x<z`, `y<z` over `[2]` | `Hom(x, y) = ∅`, `Hom(x,z) ×_{Hom(0,2)} Hom(0,1) = pt`; `x` has no lift of `0 → 1` | locally cartesian, not cartesian, `U` not cocartesian | none |
| §6.1.1, §6.1.2 (sample 6.1) | Kerodon Prop. 6.2.6.1, Cor. 6.2.6.5 (lines 52584, 52640); HTT Prop. 5.2.2.8 (p. 343) | conditions agree, (3) includes "F admits a right adjoint" | supported | none |
| §6.2.1 | `F = {1} : Δ[0] → Δ[1]`; general | `A_F` is a point, its object initial, `F` has no right adjoint; for `F ⊣ G`, `Hom_{A_F}((G,η),(G′,η′))` = homotopy fiber over `η′` of `Hom(G,G′) → Hom(id, G′F)`, the map of §3.1.1 for `G^* ⊣ F^*` at `E = C` | (1), (2) correct; the hypothesis in (2) needed | question |
| §6.2.2 (headline) | `C = D = N(B(ℤ/2))`, `F = id` | component of `id` in `Fun^≃` has `π₁ = Z(ℤ/2) = ℤ/2`; pairs `(G, η)` contractible | "pairs", not "right adjoints", is the true form | none |
| §6.2.3 (headline) | fibers of `Adj^≃ → LFun^≃`, `Adj^≃ → RFun^≃` | `A_F^{unit}` and `B_G^{unit}`, contractible Kan complexes, nonempty over `LFun`, `RFun` | trivial Kan fibrations | none |
| §7.1.1–§7.1.5 (sample 7.1) | Kerodon Def. 6.2.7.1, 6.2.7.4, Notation 6.2.7.12, Lemma 6.2.7.13, Thm 6.2.7.10 (lines 52693–52833); `Δ[n]` with `S = {id, i → i+1}` | conditions (1)–(4) hold; optimal factorization of `i → k` is `i → k−1 → k`; `ℓ(i → k) = k − i`, `ℓ(g) = ℓ(f) − 1`; `C^short` = spine | supported | none |
| §8.1.2 | Tau Ceti `SSet.IsLocalization` (Localization.lean:265) | two fields: `W` inverted in `ho D`; precomposition a categorical equivalence onto `functorsInverting W E` for every quasicategory `E : SSet.{u}` | (0) ⇔ (2) as routed | none |
| §8.1.3 (5) | Kerodon Rem. 6.3.1.20 (line 53463) | two out of three among the three conditions | supported | none |
| §8.2.2 Check | circle `Δ[1]/∂Δ[1]` | quotient `Δ[0]`; localization at all edges is a Kan complex with `π₁ = ℤ` | monomorphism hypothesis needed | none |
| §8.2.3, §8.2.4 | `Q = Δ[3]/(0→2, 1→3)` | nondegenerate simplices `2 + 4 + 4 + 1 = 11`; edge `1 → 2` has distinct endpoints | "eleven" correct, `e` a monomorphism | none |
| §8.2.5–§8.2.7 (sample 8.2) | Kerodon Prop. 6.3.2.11, Cor. 6.3.2.12, Prop. 6.3.2.13 (lines 53668–53707) | functorial, filtered colimits; `κ` uncountable, `C` essentially `κ`-small | supported | none |
| §8.3.1 (sample 8.3) | Kerodon Prop. 6.3.4.6 (line 54034); `K × Δ[1] → K` | edges `(e′, e″)`, `e′` degenerate, `e″ ∈ W` | supported | none |
| §8.3.2 (sample 8.3) | sizes; postcomposition | `Fun(D, E) ∈ SSet.{u}` for `D, E ∈ SSet.{u}`; postcomposition preserves functors inverting `W` on vertices, hence on the full subcomplex | own statement, consistent | none |
| §9.1.3 (headline) | `N([1]) → Δ[0]`; 1-cell opposite | right adjoint `1`, left adjoint `0`; in `ℬᵒᵖ` the pair becomes `G ⊣ F` with the same counit, so §1.3.3 (3) gives `ε` invertible | route correct | R01 (ownership) |
| §9.2.3 Check (sample 9.2) | `W = {⌈x⌉ = ⌈y⌉}`, `W′ = {⌊x⌋ = ⌊y⌋}` on `ℝ` | `W`-local = `ℤ`; for `W′`, `c ≤ c + δ`: `c + δ ≤ c` false, `c ≤ c` true, no local object; colocal = `ℤ` | correct | none |
| §9.2.4, §9.2.5 (headline, sample 9.2) | Kerodon Lemma 6.2.4.1, Prop. 6.2.3.14 (lines 52209, 52161) | (0), (1), (2⁻), (3); (a)–(d) | supported | none |
| §9.2.6 Check | `N([1])`, `W` all | local `{1}` (`Hom(1,0) = ∅ → Hom(0,0) = pt` fails for `0`), colocal `{0}` | correct | none |
| §10.1.1–§10.1.5 (sample 10.1) | Kerodon Prop. 6.2.4.2, 6.2.4.3, Rem. 6.2.4.4, Prop. 6.2.4.5, Rem. 6.2.4.7, Cor. 6.2.4.8, 6.2.4.9 (lines 52243–52437); `C = Δ[0]` | over a point: local equivalences = isomorphisms = cocartesian edges; the characterizations in §10.1.2, §10.1.3 are the two Remarks | supported | none |
| §11.1.4 (headline) | `F̄ = id`, `W = ∅`; all equivalences | reduces to §11.1.1; to the fiberwise equivalence theorem by §8.1.3 (1) | consistent | none |
| §12.1.1, §12.1.5 | `∂Δ[0] = ∅`, `∂Δ[1]` two points, `∂Δ[n] ≃ S^{n−1}` | none weakly contractible | correct | none |
| §13.1.1 (sample 13.1) | Kerodon Prop. 6.3.6.2 (line 54336); `S = Δ[1]` | `λ`: `{0} ↦ 0`, `{1}, {0,1} ↦ 1`; `S ⊆ {0,…,max S}` gives the transformation over `[n]` | supported | none |
| §13.1.2 (sample 13.1) | Kerodon Variant 6.3.6.4 (line 54390) | `ψ` is `α ↦ im(α)` on `Δ[n]` | supported | none |
| §13.2.1, §13.2.4 (headline) | products of nonsingular; the circle | `(σ, τ)` nondegenerate ⇒ jointly injective on vertices; the circle's edge is not a monomorphism | correct | none |

## Duplication and overlap

Mathlib and Tau Ceti: the design cites rather than restates what the pins have. I opened, at the pin, `Bicategory.Adjunction.homEquiv₁`, `homEquiv₂`, `mateEquiv`, `conjugateEquiv`, `conjugateEquiv_id`, `conjugateEquiv_comp`, `conjugateIsoEquiv` (`Mathlib/CategoryTheory/Bicategory/Adjunction/Mate.lean`), `Adjunction.isAbsoluteLeftKan`, `isAbsoluteLeftKanLift`, `LeftExtension.IsAbsKan.adjunction`, `LeftLift.IsAbsKan.adjunction` (`Bicategory/Kan/Adjunction.lean`), `Equivalence.mkOfAdjointifyCounit`, `Equivalence.adj`, `Pseudofunctor.mapAdjunction` (`Bicategory/Adjunction/Basic.lean`), `Adjunction.toCat`, `ofCat` (`Bicategory/Adjunction/Cat.lean`), `Bicategory.postcomp`, `MonoidalSingleObj`, `tensorRightHomEquiv`, `counit_isIso_of_R_fully_faithful`, `fullyFaithfulROfIsIsoCounit`, `SSet.QCat.bicategory`, `strictBicategory`, `catEnrichedOrdinaryCategory`, `SSet.sd`, `SSet.stdSimplex.sdIso`, `SSet.Nonsingular.of_mono`, `SSet.skeleton`, `SSet.innerAnodyneExtensions`, `SSet.hoFunctor`, `SSet.opFunctor`; and in Tau Ceti `SSet.functorsInverting`, `SSet.IsLocalization` (its two fields read), `IsLocalization.comp_iff`, `iff_of_isEquivalence`, the existence, uniqueness and `Δ[1] → Δ[0]` declarations named in Layer 8, `SSet.mappingSpace` (`Quasicategory/MappingSpace/Basic.lean`), `SSet.fullEnhancedSubcategory`, `SSet.core`, `SSet.coreHomEquiv`, `SSet.slice`, `SSet.coslice`, `SSet.coslice.restrictionMap`, `SSet.comma`, `SSet.ihomOver`, `SSet.isom`, `SSet.Edge.IsCartesian`, `SSet.CartesianFibration`, `SSet.CoCartesianFibration`, `SSet.IsWeakHomotopyEquivalence`, `SSet.IsWeaklyContractible`, `Bicategory.Adjunction.precomp`, `postcomp`, `Pseudofunctor.liftAdjunction`, `adjunctionEquiv`, `TauCeti.Bicategory.Co`, `TauCeti.SSet.lastVertex`, `lastVertex_stdSimplex`, `TauCeti.not_contractibleSpace_sphere`. Of 124 library names in the README, one does not exist as written (C02) and one is attributed to the wrong library (N03).

Roadmaps: R01 is the one object with two owners on main. The open pull request #2270 carries another InfinityCategoryTheory family whose AdjunctionsAndLocalizations plans the same subject on that family's own foundations; the README records it ("alternative plans of one subject for two foundations"). Both families add the folders InfinityCategoryFoundations, CartesianFibrations and Straightening, so only one can merge, and this design's 111 supplier citations resolve against #5273's texts only. Which family merges is for the maintainers (last section). Ownership against the open pull requests was checked for #5273, #2270 and, by name, LocalizationOfDGCategories; the overlap report lists no dropped id and no other pull request changing this roadmap.

Overlap check: read InfinityCategoryFoundations, CartesianFibrations, Straightening (all at #5273), AdjunctionsAndLocalizations (#2270), GeneralizedCohomology (main and #5273), and the scope of EnhancedDerivedSheaves §E0.3; adjunctions of ∞-categories, the contractible space of adjoints and reflective localizations: owner unsettled between this roadmap and GeneralizedCohomology §2.11 (R01), and planned again by #2270's rival family; locally cartesian edges of cocartesian fibrations (§5.2.1): this roadmap, assigned by Part CartesianFibrations; localization of a simplicial set at a set of edges: Tau Ceti, cited; MatesDoubleCategories and LimitsAndKanExtensions (#2270): nothing shared with the layers here.

## Supplier order

Output of the dependency check:

    candidate: AdjointFunctorsAndLocalizations is not in the merge order yet; checked as if placed after WeakFactorizationOfBirationalMaps (the intake inserts it when its design is accepted)
    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD or CYCLE line. The suppliers are three new roadmap folders of one open pull request by another author (#5273), a fourth Part (KanQuillen) of another (#4663), and the pins. No gap and no "must provide" line; no supplier addition is declared.

Every citation of Parts InfinityCategoryFoundations (ICF), CartesianFibrations (CF) and Straightening (Str), resolved at the head of #5273. "yes (read)" means I read the statement and it covers the use; "tag matches" means the section exists and carries the Kerodon tag the README gives for it, the statement not reread; "heading only" means the citation gives no tag and I checked only that the section exists.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2.1, §2.2.3, §2.2.4 | ICF §7.9.1 | yes | yes (read) | tags 01DY, 01HA, 02BZ, 02C0 |
| §2.2.3, §7.1.5 | ICF §1.1 | yes | tag matches | tags 00U2, 03X4 |
| §2.2.3 | ICF §7.9.5 | yes | yes (read) | tags 01E2 |
| §2.2.4, §7.1.5 | ICF §5.2 | yes | tag matches | tags 01BP |
| §2.3.1, §2.3.2, §4.1.1, §4.2.1, §4.2.3, §4.3.2, §4.3.3, §4.4.1, §8.1.1, §8.3.1, §9.1.3 | ICF §7.2 | yes | tag matches | tags 01D8, 01DK, 01H3, 02BY |
| §2.3.1, §8.1.2 | ICF §7.3 | yes | tag matches | tags 01DY, 01E8 |
| §2.3.2, §8.1.1, §8.1.2 | ICF §7.9.4 | yes | yes (read) | tags 01P0 |
| §3.1.1 | ICF §10.1.1 | yes | heading only |  |
| §3.1.1, §4.1.1, §4.1.2, §4.2.3, §7.1.1, §9.2.1 | ICF §10.1 | yes | tag matches | tags 01J5, 01JA, 01JB, 01JD |
| §3.1.1, §4.1.1, §6.1.2, §7.1.1, §9.2.1 | ICF §10.4 | yes | tag matches | tags 01PQ, 01TP, 02R3 |
| §3.1.2 | ICF §11.2 | yes | heading only |  |
| §4.1.2, §6.1.3 | ICF §11.3 | yes | tag matches | tags 02HM |
| §4.1.3 | ICF §10.4.9 | yes | tag matches | tags 02LL |
| §4.1.3 | CF §2.3 | yes | tag matches | tags 0285, 028C |
| §4.1.3, §4.1.4, §6.1.3, §6.2.1, §6.2.3, §7.1.4 | ICF §5.6 | yes | tag matches | tags 018K, 01NT, 02LJ |
| §4.1.3 | ICF §7.6 | yes | tag matches | tags 01G7 |
| §4.2.2, §5.1.1, §5.1.2, §5.2.1, §6.1.1, §10.1.2, §10.1.3 | CF §1.2.3 | yes | tag matches | tags 01TQ |
| §4.2.2, §5.1.2, §5.1.3, §10.1.2 | CF §3.1.6 | yes | tag matches | tags 01VS |
| §4.2.2, §5.1.1, §5.2.1, §10.1.1 | CF §1.3.1 | yes | tag matches | tags 01UA |
| §4.2.2, §5.1.1, §5.2.2 | CF §3.1.3 | yes | tag matches | tags 019N |
| §4.2.3, §4.3.1, §9.1.4 | ICF §12.1 | yes | tag matches | tags 01JH, 06S2 |
| §4.3.1, §4.4.2, §8.1.2 | ICF §12.3 | yes | tag matches | tags 01K0, 058M |
| §4.3.2 | ICF §12.1.7 | yes | tag matches | tags 01JN |
| §4.4.1, §4.4.2 | Str §3.1 | yes | tag matches | tags 0209, 020D, 020F |
| §4.4.2 | ICF §3.3.19 | yes | tag matches | tags 055H |
| §4.4.2 | ICF §10.5 | yes | tag matches | tags 01LE |
| §4.4.2 | ICF §13.1 | yes | tag matches | tags 058S, 059P |
| §5.1.1, §5.2.2 | CF §3.1.8 | yes | tag matches | tags 01VN |
| §5.1.2, §5.1.3, §10.1.3 | CF §3.1.9 | yes | tag matches | tags 019X |
| §5.1.2 | CF §3.1.1 | yes | heading only |  |
| §5.1.3 | CF §3.2 | yes | heading only |  |
| §5.1.3 | CF §3.2.10 | yes | tag matches | tags 024J |
| §5.1.3 | CF §3.2.15 | yes | tag matches | tags 024P |
| §5.1.3 | CF §3.2.1 | yes | tag matches | tags 0242 |
| §5.2.1 | CF §1.1.4 | yes | tag matches | tags 01TE |
| §5.2.1 | CF §1.2.12 | yes | tag matches | tags 01U8 |
| §5.2.1, §10.1.1 | CF §1.2.1 | yes | tag matches | tags 01TL |
| §5.2.1 | CF §1.2.7 | yes | tag matches | tags 01TX |
| §5.2.2 | CF §2.1.1 | yes | tag matches | tags 01UX |
| §6.1.1 | CF §3.2.11 | yes | tag matches | tags 024K |
| §6.1.1 | CF §3.2.7 | yes | tag matches | tags 024F |
| §6.1.3 | Str §5.7.3 | yes | tag matches | tags 02FR |
| §6.1.3 | Str §5.7.1 | yes | tag matches | tags 038A |
| §6.1.3 | Str §5.7.8 | yes | tag matches | tags 02J8 |
| §6.1.3 | Str §4.2.1 | yes | tag matches | tags 028V |
| §6.1.3 | CF §7.3 | yes | tag matches | tags 02GX |
| §6.1.3 | Str §5.7.4 | yes | tag matches | tags 038H |
| §6.1.3 | Str §5.7.9 | yes | tag matches | tags 038J |
| §6.1.4 | ICF §11.3.11 | yes | tag matches | tags 02HG |
| §6.2.1, §9.2.1 | ICF §10.4.10 | yes | yes (read) | tags 02R3 |
| §6.2.1 | ICF §11.3.1 | yes | tag matches | tags 02H7 |
| §6.2.1 | ICF §10.3.9 | yes | yes (read) | tags 01KU |
| §6.2.1 | ICF §11.3.9 | yes | yes (read) | tags 02HN |
| §6.2.2 | ICF §11.3.8 | yes | yes (read) | tags 02HM |
| §6.2.3 | ICF §7.2.20 | yes | yes (read) | tags 01F4 |
| §6.2.3 | ICF §1.3.15 | yes | yes (read) | tags 00ZP |
| §6.2.3 | ICF §7.1 | yes | tag matches | tags 01H0 |
| §7.1.5 | ICF §14.0 | yes | tag matches | tags 03QV |
| §8.1.3 | ICF §7.7.5 | yes | tag matches | tags 01EF |
| §8.1.3 | ICF §8.2.16 | yes | tag matches | tags 01HK |
| §8.1.3, §8.1.4 | ICF §7.9.8 | yes | heading only |  |
| §8.1.4 | ICF §7.2.13 | yes | tag matches | tags 01DA |
| §8.1.4, §13.2.3 | ICF §11.3.15 | yes | yes (read) |  |
| §8.1.5 | ICF §8.2.17 | yes | tag matches | tags 01HJ |
| §8.2.1, §12.1.2 | ICF §8.2 | yes | tag matches | tags 01F7, 033J, 033M, 033R |
| §8.2.1 | ICF §8.2.10 | yes | tag matches | tags 033J |
| §8.2.1 | ICF §8.2.12 | yes | tag matches | tags 033M |
| §8.2.1 | ICF §8.2.14 | yes | tag matches | tags 033P, 033R |
| §8.2.2, §8.2.4, §12.1.3, §12.1.9 | ICF §8.2.31 | yes | tag matches | tags 01FF, 01FJ |
| §8.2.3 | Str §1.4.2 | yes | tag matches | tags 0051 |
| §8.2.4 | ICF §14.1.2 | yes | tag matches | tags 03S6 |
| §8.2.5, §11.1.3 | ICF §5.2.3 | yes | tag 01BP not there | tags 01BP, 01BQ |
| §8.2.6 | ICF §13.3.7 | yes | tag matches | tags 01HH, 06T2 |
| §8.2.7 | ICF §14.2.2 | yes | heading only |  |
| §8.2.7 | ICF §14.2.4 | yes | tag matches | tags 03SN |
| §8.2.7 | ICF §14.1.8 | yes | tag matches | tags 05P8 |
| §8.3.2 | Str §3.1.1 | yes | tag matches | tags 0209 |
| §8.3.2 | Str §7.0.1 | yes | tag matches | tags 00KZ, 00L4 |
| §10.1.1 | ICF §2.1.13 | yes | heading only |  |
| §10.1.1, §11.1.3 | CF §1.1.3 | yes | tag matches | tags 01TB |
| §10.1.1 | CF §4.1.1 | yes | heading only |  |
| §10.1.1 | CF §1.2.4 | yes | tag matches | tags 01TS |
| §10.1.1, §10.1.2 | ICF §10.4.5 | yes | tag matches | tags 01PK |
| §10.1.2 | ICF §1.3.13 | yes | tag matches | tags 00ZN |
| §10.1.2 | CF §1.2.9 | yes | tag matches | tags 01U5 |
| §10.1.2 | ICF §10.1.9 | yes | heading only |  |
| §10.1.4 | ICF §10.3.1 | yes | tag matches | tags 01KF |
| §10.1.4 | ICF §2.1.2 | yes | tag matches | tags 010B |
| §10.1.4, §10.1.5 | CF §7.4.3 | yes | tag matches | tags 0478 |
| §10.1.4 | ICF §11.3.12 | yes | yes (read) | tags 02J2 |
| §10.1.5 | CF §1.1.1 | yes | tag matches | tags 01T7 |
| §11.1.1, §11.1.3 | ICF §8.3.10 | yes | tag matches | tags 046N |
| §11.1.1, §11.1.3 | CF §6.1.6 | yes | tag matches | tags 0472 |
| §11.1.1 | CF §1.3.12 | yes | tag matches | tags 02R5 |
| §11.1.1 | CF §6.1.7 | yes | tag matches | tags 0473 |
| §11.1.1 | CF §2.3.10 | yes | tag matches | tags 028B |
| §11.1.1 | CF §7.3.3 | yes | tag matches | tags 02RR |
| §11.1.3 | CF §6.3.1 | yes | tag matches | tags 029E |
| §11.1.3 | CF §6.1.4 | yes | tag matches | tags 025H |
| §11.1.3 | CF §1.3.9 | yes | tag matches | tags 01UM |
| §11.1.4 | CF §1.3.3 | yes | tag matches | tags 01UF |
| §11.1.4 | CF §2.2.3 | yes | heading only |  |
| §12.1.2 | ICF §2.1.21 | yes | tag matches | tags 01GN |
| §12.1.2 | ICF §2.1.19 | yes | tag matches | tags 0111 |
| §12.1.3 | ICF §6.1 | yes | heading only |  |
| §12.1.5 | ICF §6.2.3 | yes | tag matches | tags 0142 |
| §12.1.5 | ICF §6.2.10 | yes | tag matches | tags 012Z |
| §13.1.1 | ICF §1.3 | yes | heading only |  |
| §13.1.2 | ICF §1.3.6 | yes | tag matches | tags 04HN, 04HQ |
| §13.2.1 | ICF §1.3.7 | yes | tag matches | tags 00YL |
| §13.2.1 | ICF §5.5 | yes | heading only |  |
| §4.4.1, §8.1.4 | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | not opened | not checked | the Part is in an open pull request whose text I could not open (see Questions) |

## Completeness, headline theorems and downstream use

Every labelled statement has its hypotheses, a locator (or the explicit sentence that the sources have no numbered statement: §6.2.1, §8.3.2, §12.1.5) and a *Needs:* line; every layer ends with its dependencies; no forward reference creates a cycle (Layer 3's converse is placed in §6.1.2, after Layer 5, and Layer 9 holds the local objects because §9.2.2 uses §9.1.3). All Checks I evaluated are true and each separates the stated notion from a named wrong variant. This is a design: there is no `Suggested.lean` yet, and this lane does not elaborate. The nine headline theorems (§2.2.1, §4.2.4, §5.1.3, §6.2.2, §6.2.3, §9.1.3, §9.2.5, §11.1.4, §13.2.4) are statable at the pins with the few definitions they need (compatibility up to homotopy, local objects, universally localizing maps), on the carriers named in the supplier contracts.

## Copyright and sources

Wording: I set eight passages beside the sources (§1.3.2 and §1.3.3 with Kerodon Prop. 6.1.4.6 and 6.1.4.7; §2.3.1 with Prop. 6.2.1.13; §2.3.2 and its Check with Prop. 6.2.1.14 and Warning 6.2.1.16; §4.1.3 with Prop. 6.2.2.15; §7.1.2 with Def. 6.2.7.4; §9.2.5 with Prop. 6.2.3.14; §10.1.1 with Prop. 6.2.4.2; §4.3.3 with HTT Prop. 5.2.7.4). The longest shared run is the conclusion of §2.3.1, about a dozen words that the statement forces; the Check of §2.3.2 uses its own example (`K(ℤ, 2)`). The routes marked "(Kerodon's)" compress the source's argument in the README's words and with the family's own citations. No table, figure or list of exercises is taken over.

Arrangement: Kerodon has about 270 of about 280 distinct locators. Its chapter 6 against the layers, by number: Layer 1 ↔ §6.1 (sections 1.1–1.4 ↔ 6.1.2, 6.1.3, 6.1.4, 6.1.6); Layers 2 and 3 ↔ 6.2.1; Layer 4 ↔ 6.2.2; Layer 5 ↔ 6.2.5; Layer 6 ↔ 6.2.6 plus §6.2, which is the README's own; Layer 7 ↔ 6.2.7; Layer 8 ↔ 6.3.1, 6.3.2 and Prop. 6.3.4.6; Layer 9 ↔ 6.3.3 with 6.2.3 and Lemma 6.2.4.1; Layer 10 ↔ 6.2.4; Layers 11, 12, 13 ↔ 6.3.4, 6.3.5, 6.3.6. The map is not one to one (one section split, two merged, two moved behind Layer 8 for the reason the guide gives). Where a run agrees with the source's order, the *Needs:* lines force it: §5.1.1 needs §4.2.2, §6.1.1 needs §5.1.2, §12.1.1 needs §11.1.2, §13.1.1 needs §12.1.4, §12.1.8 and §12.1.9. Layer 7 needs only Layer 4 and could stand anywhere after it. No layer is named after a chapter.

Source independence: 8 passages compared with 2 sources, none shared beyond a forced statement of about a dozen words; largest share Kerodon, about 270 of about 280 locators; contents compared with Kerodon chapter 6: not one to one, coinciding runs forced by the dependency lines named above.

Research link: Layers 2–6 are the adjunction theory of Lurie (Higher Topos Theory, 2009, §5.2) in the form of Lurie's Kerodon chapter 6; Layers 8–13 are Kerodon's localization theory, which its chapters 7 and 8 use for cofinality and the Yoneda embedding; this rests on the README's Downstream consumers and on Kerodon and HTT as read.

## Verified sound

- Kerodon: 279 distinct locators (number and four-character tag) checked against the text of the PDF of 25 June 2026; all resolve. The fifteen sampled targets were read at their locators, statement by statement (rows above).
- HTT: ten locators with printed pages (340, 340, 343, 345, 350, 360, 365, 365, 367, 368) read from the running heads; all resolve; one does not state what it is cited for (C01).
- 111 supplier citations resolved (table above); 124 library names checked at the pins.
- Sixteen Checks and worked examples recomputed (rows above); none false.
- Downstream use: the comparison §2.2.1, 6 clauses: `C`, `D` quasicategories → Mathlib `SSet.QCat`; `F`, `G` → 1-morphisms of `SSet.QCat.bicategory`; `η`, `ε` edges of `Fun(C, C)`, `Fun(D, D)` → Mathlib `ihom`, Tau Ceti `SSet.ihomObj₀Equiv`; the 2-simplices (Z1), (Z2) → Mathlib `SSet.Edge.CompStruct`; `[η]`, `[ε]` → Tau Ceti `SSet.QCat.homEquiv_eq_mk`; the adjunction → Mathlib `Bicategory.Adjunction`.
- Downstream use: §9.1.3, 5 clauses: fully faithful → Tau Ceti `SSet.IsFullyFaithful`; right adjoint → §2.1.2; localization → Tau Ceti `SSet.IsLocalization`; "at some collection" and `W_F` → §9.1.1; isomorphisms → Mathlib `SSet.Edge.IsEquivalence`.
- Downstream use: §13.2.4, 4 clauses: `S` a simplicial set → Mathlib `SSet`; nerve of a partial order → Mathlib `nerve`; universally localizing → §12.1.1 over Tau Ceti `SSet.IsLocalization`; finiteness → Part InfinityCategoryFoundations §6.1.

## Not verifiable

- ModelCategoryTheory, Part KanQuillen §2.2.2 and §2.2.3: the Part is not on main and I could not open its text at the open head.
- Elaboration: not available in this lane, and a design has no Lean file.
- For the 80-odd supplier citations marked "tag matches" or "heading only", I confirmed the section and the tag, not the full statement.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Kerodon at Remark 6.2.4.7 (tag 05Z8), printed p. 1370: the source says the remark is in the situation of Proposition 6.2.4.3 and that the morphism u admits the factorization; it should be Proposition 6.2.4.5, and the morphism w; affects nothing.

## For the human reviewers

- Scope/ownership: two open pull requests (#2270 and #5273) each add an InfinityCategoryTheory family with the same folder names; this design is built on #5273's texts only, and #2270 has its own AdjunctionsAndLocalizations. Which family merges is undecided.
- Ownership: GeneralizedCohomology §2.11 on main plans the adjunction and localization statements of R01; repair (b) there needs a revision of that roadmap.
- Naming: the family index at the head of #5273 lists the fourth Part as "AdjunctionsAndLocalizations (planned)"; this roadmap is named AdjointFunctorsAndLocalizations.
- Scope: about 270 of about 280 locators are to one source, Kerodon chapter 6 (an online text by one author, not a refereed publication); HTT (2009) is cited for nine of the main statements. Seven layers coincide in scope with one Kerodon subsection each.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f1d3c5a0cd830e289a9d052ac07e07a86c2c0c18", "job": "REV-DESIGN-AdjointFunctorsAndLocalizations", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
