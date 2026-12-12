Verdict: design
Name: LimitsColimitsAndKanExtensions
Base: none
Owner: none

## Scope

This roadmap is Part 5 of the InfinityCategoryTheory family of pull request #5273. The family index there lists it as
"LimitsAndKanExtensions (planned; Kerodon, chapter 7)"; every reference to that name in #5273 and in the
AdjointFunctorsAndLocalizations design (pull request #5464) means this roadmap. It develops limits, colimits and Kan
extensions in ∞-categories at the generality of Kerodon chapter 7 (§7.1–§7.7, PDF of 25 June 2026), with the functorial
form of straightening. HTT is cited as well where it states the same or a more general result. ∞-categories are
quasicategories in `SSet.{u}` (Mathlib `SSet.Quasicategory`), "small" means u-small as in Part
InfinityCategoryFoundations Layer 14, and `QC`, `𝒮` and `𝒬` live one universe up (Part Straightening §3.1.1, §3.1.6,
Layer 6). Kerodon's terminology is used throughout, and the family's conventions apply: labels `X.Y.Z`, Kerodon cited
by its number in that PDF with the stable tag.

**What it owns.** Two levels, as filed. *In full*: every numbered definition and result of the section is a target,
grouped one label per statement or small group, remarks folded in. *Headline*: the main theorems of the section and
the definitions they need are targets; the rest is proof material. Every statement of Kerodon chapter 7 belongs here
whatever its subject; a later Part that needs one cites it.
- *Limits and colimits and their relative forms* (Kerodon §7.1, in full), stated through the library's carriers (see
  "Already in the libraries"): Kerodon's morphism-space definition is compared with Tau Ceti's limit cones, not
  defined a second time.
- *Cofinality and Theorem A* (§7.2, in full), except the statements of §7.2.1 that Part InfinityCategoryFoundations
  §9.3–§9.5 already states (Departure 1). Here: Theorem A for ∞-categories (§7.2.3), cofinality and limits (§7.2.2),
  the universally localizing case (Kerodon Prop. 7.2.1.10, Cor. 7.2.1.11, Cor. 7.2.1.12), and the bridge from Tau
  Ceti's `SSet.IsFinal` to the final maps of InfinityCategoryFoundations §9.3.
- *Kan extensions* (§7.3): in full for the statements of export (f) (§7.3.1–§7.3.6, §7.3.8); headline for the rest,
  including Kan extensions in relative exponentials along exponentiable inner fibrations (§7.3.7), which Part
  CartesianFibrations leaves here, and relative colimits for cocartesian fibrations (§7.3.9).
- *Limits and colimits of spaces and of ∞-categories* (§7.4, in full; export (a)), with the cartesian forms Kerodon
  states in §8.6.8 (Departure 3).
- *Homotopy limits and colimits* (§7.5, headline; export (b)), including the description of the colimit in `QC` of a
  strict diagram as a localization of `holim→(F)` (Part CartesianFibrations §4.2.1), which CartesianFibrations leaves
  here.
- *Examples* (§7.6, headline): one statement each for products, pullbacks and pushouts, equalizers, sequential limits
  and completeness, and the identification of the homotopy pullback and pushout squares of Kan complexes (Part
  InfinityCategoryFoundations §2.1, §2.2) with pullback and pushout squares in `𝒮` (Kerodon Rem. 3.4.0.11, tag 010J,
  proved as Ex. 7.6.3.2–7.6.3.3), which InfinityCategoryFoundations leaves here.
- *Universality of colimits and descent* (§7.7): in full for `𝒮` (§7.7.6 and what it rests on; export (c)); headline
  for a general ∞-category.
- *The adjoint forms that AdjointFunctorsAndLocalizations leaves here*: adjoints preserve limits and colimits (Kerodon
  Cor. 7.1.4.28), limit and colimit functors as adjoints of the diagonal (Prop. 7.1.1.18), and the Kan extension
  adjunction (Cor. 7.3.6.3, Cor. 7.3.6.4; HTT Prop. 4.3.3.7). In full; part of export (f).
- *Functorial straightening* (headline; export (d)): the equivalences `Fun(A, 𝒬) ≃ coCart(A)` and
  `Fun(Cᵒᵖ, 𝒬) ≃ Cart(C)`, their forms for `QC`, for left and for right fibrations, naturality in the base, and the
  small colimits of `𝒬` (Cisinski–Nguyen Thm 8.13, Thm 8.16, Cor. 7.4). Part Straightening plans exactly these for
  this Part (its Layer 6 introduction and Scope and ownership). One route, chosen by the design (Departure 4).

**Already in the libraries: cite, check at the pins, never plan again.** All are at the Tau Ceti pin of
`lake-manifest.json` (commit `f98bd9c`); none is in Mathlib, which has no limits in quasicategories.
- Limits as terminal vertices of slices: `SSet.slice`, `SSet.coslice`, `SSet.join`, `SSet.slice.IsLimit`,
  `SSet.coslice.IsColimit` (HTT Def. 1.2.13.4), uniqueness (`SSet.slice.IsLimit.isEquivalence`), duality
  (`SSet.coslice.isColimit_iff_isLimit_op`), empty diagrams (`SSet.slice.isLimit_iff_isTerminalVertex_π`), nerves
  (`SSet.coslice.isColimit_iff_nonempty_isInitial`, `SSet.coslice.isColimit_iff_isLUB`), and the mapping-space
  criterion `SSet.slice.isLimit_iff_forall_isWeakHomotopyEquivalence_postcomp` with its colimit dual (HTT Lemma
  4.2.4.3). `SSet.IsTerminalVertex`, `SSet.IsInitialVertex`.
- `SSet.HasLimitsOfSize`, `SSet.HasColimitsOfSize`, `SSet.PreservesLimitsOfSize`, `SSet.PreservesColimitsOfSize`, with
  their duality and shrinking lemmas; `SSet.HasCardinalFilteredColimits` (used only as a boundary).
- Pullback and pushout squares: `SSet.IsPullbackSquare`, `SSet.IsPushoutSquare` (and `SSet.IsStable`, a boundary).
- Finality: `SSet.IsFinal` (fibres `K ×_L L_{y/}` weakly contractible; the library proves neither comparison it
  mentions), `SSet.IsTerminalVertex.isFinal_const`, `SSet.stdSimplex.isFinal_const_last`,
  `SSet.stdSimplex.not_isFinal_const_zero`, trivial-fibration cancellation, and on nerves
  `CategoryTheory.Functor.isFinal_nerveMap_iff` and `CategoryTheory.Functor.final_of_isFinal_nerveMap`.
- Kan extensions: `SSet.comma`, `SSet.comma.cone`, `SSet.comma.pointwiseCone` with
  `SSet.comma.isLimit_pointwiseCone_iff_of_not_nonempty` (the pointwise cone of a right Kan extension; HTT §4.3.2).
- `SSet.ihomOver`, `SSet.coherentSections`, `SSet.coCartesianSections` (HTT Cor. 3.3.3.2, cocartesian dual),
  `SSet.fullEnhancedSubcategory`, `SSet.IsWeaklyContractible`, `SSet.IsWeakHomotopyEquivalence`,
  `SSet.IsLocalization` with existence and uniqueness, `SSet.spaces`, `SSet.catInfty`, `SSet.spacesToCatInfty` (fully
  faithful), `SSet.CoCartesianFibration`, `SSet.CartesianFibration`.
Mathlib's limits, final functors and Kan extensions of ordinary categories are compared on nerves by
OrdinaryCategories, not here. Mathlib's `Bicategory.LeftExtension` and `Bicategory.LeftLift` in `SSet.QCat.bicategory`
live in the homotopy 2-category: Kan extensions here are not defined through them, and a comparison, if the design
wants one, is a theorem with a source.

**Boundaries (named in Scope and ownership only as boundaries).** YonedaEmbedding: twisted arrows beyond Part
Straightening §7.1, cospans, couplings, the Hom functor `Cᵒᵖ × C → 𝒮`, presheaves and free cocompletion,
idempotents, conjugate and dual fibrations, coends, flat inner fibrations, `LFun(C, D) ≃ RFun(D, C)ᵒᵖ` as
∞-categories, the reduction of exponentiability to inner horns (Kerodon Cor. 8.7.5.30, tag 05NG), and Kerodon Rem.
8.6.8.7 (tag 05WK). AccessibleAndPresentable: filtered colimits, Ind, compact objects. ExactnessAndSimplicialObjects:
sifted colimits, geometric realizations, simplicial and groupoid objects. PresentableCategories: limits in `Pr^L`,
`Pr^R`. CategoricalConstructions: lax and oplax (co)limits, weighted limits, ends, decomposition of colimits over a
colimit of indexing ∞-categories, bar constructions, adjointable squares, relative adjunctions and adjunctions in
families, exponentiable functors in general. ModelCategoriesAsPresentations: homotopy limits in general model
categories. RelativeCategoriesAndLocalization: relative ∞-categories, the localization functor, Theorem B.
DescentAndGiraud: descent in ∞-topoi. OrdinaryCategories: comparisons with Mathlib on nerves. Lax naturality of
straightening is not announced. Of these, only YonedaEmbedding and AccessibleAndPresentable are named in the #5273
index; the others exist nowhere yet (not on main, in a pull request or on the board), and the README must not cite
them as roadmaps.

**Relation to the rival text in #2270.** Pull request #2270 (an HTT-based InfinityCategoryTheory family, open,
`awaiting-author`) carries `InfinityCategoryTheory/LimitsAndKanExtensions` on the same subject: fat joins and slices,
cofinal maps, Theorem A, homotopy colimits and the comparison HTT Thm 4.2.4.1, limits in `S` and `Cat∞`, decomposition
of diagrams, Kan extensions, presheaf ∞-categories and simplicial and groupoid objects. #5273 says it replaces #2270's
first three Parts and that #2270 "is to be rebased on this PR or closed"; AdjointFunctorsAndLocalizations recorded
the same relation for its counterpart. The two are alternative plans on different foundations; neither supplies the
other. The new name keeps the folders apart, and this roadmap's pull request must say that it replaces #2270's
LimitsAndKanExtensions and that the two must not both merge. The board package QuasicoherentSheavesOnPrestacks
(#2450) cites #2270's LimitsAndKanExtensions §9.1.2 (groupoid objects); in the #5273 scheme groupoid objects are
ExactnessAndSimplicialObjects', not this Part's.

**Relation to roadmaps on main and in pull requests (compare, do not consume).** The Scope and ownership section lists
these coincidences; none is cited as a supplier.
- GeneralizedCohomology §2.11 (main), paragraph "Coherent model diagrams and stable enhancements": limits as terminal
  cones with the mapping-space criterion (now Tau Ceti library facts), the homotopy (co)limit comparison of HTT Thm
  4.2.4.1 for simplicial model categories, colimits in `Cat∞`, straightening identified with `Fun(S, Cat∞)` natural
  under pullback, descent of cocartesian fibrations across a colimit of bases, and Kan extensions with pointwise
  formulas, existence, composition, base change and absoluteness. #5273 adds a paragraph to §2.11 citing Parts 1–3
  and keeps "the identification with Fun(S,Cat∞) natural in the base" as a §2.11 target. Citing §2.11 here would
  close a cycle once §2.11 cites the family for the statements it shares. This roadmap's pull request should extend
  that paragraph with the coincidences above, as #5273 did.
- EnhancedDerivedSheaves (main): §E0.4 plans final maps, Theorem A, the colimit characterization, composition and
  the comparison with Mathlib's `Functor.Final` (the last now partly Tau Ceti's `final_of_isFinal_nerveMap`); §E0.7
  limits as cocartesian sections (HTT Cor. 3.3.3.2); §E3.1 relative left Kan extension along a full inclusion (HTT
  Prop. 4.3.2.15) and finality of the fibre over a final object.
- StableHomotopyKTheory §2.29, §2.31, §2.33, §2.34 (main) and ModelCategoryTheory, Part KanQuillen §3.5.2, §3.5.3
  (#5440): Thomason's homotopy-colimit comparison, Quillen's Theorems A and B and the simplicial replacement, all for
  ordinary categories. Kerodon Ex. 7.2.3.3 (tag 02P0) recovers Quillen's Theorem A; here it is a Check only.

**Departures from the filed wording.**
1. *Cofinality is not defined twice.* Part InfinityCategoryFoundations §9.3.5 already proves that a map is final if
   and only if precomposition gives homotopy equivalences of section spaces of right fibrations; that is the
   condition Kerodon uses to define right cofinal maps (Def. 7.2.1.1, tag 02N1). Kerodon's right and left cofinal
   maps are therefore not new definitions: they are named as the final and initial maps of InfinityCategoryFoundations
   §9.3.1, and Def. 7.2.1.1 with §9.3.5 becomes the dictionary (a Check that pins the conventions: Kerodon right
   cofinal = ICF final = HTT cofinal; Cisinski's "cofinal" is initial). Kerodon statements that §9.3–§9.5 already
   state are cited there: Prop. 7.2.1.3 (§9.3.2), Prop. 7.2.1.5 (1) (§9.3.6 (a)), Prop. 7.2.1.6 and Cor. 7.2.1.7
   (§9.3.3 (b), (e)), Cor. 7.2.1.13 (§9.5.5), Cor. 7.2.1.15 (§9.3.3 (c)), Cor. 7.2.1.17–7.2.1.19 (§9.3.6 (b), (d)).
   "§7.2 in full" means the rest. Note the handedness: left cofinal maps preserve limits and right cofinal maps
   colimits (Kerodon Cor. 7.2.2.3), and Tau Ceti's `SSet.IsFinal` is the criterion for right cofinality.
2. *Limits are compared, not redefined.* Tau Ceti's `SSet.slice.IsLimit` is Kerodon's limit diagram (Def. 7.1.3.4)
   read as a vertex of the slice. Kerodon's Def. 7.1.1.1 (a natural transformation exhibiting a limit through morphism
   spaces) becomes a theorem identifying it with `IsLimit`, by Kerodon Prop. 7.1.3.1 and Cor. 7.1.3.2 with Part
   InfinityCategoryFoundations §10.3.9 (the slice diagonal is an equivalence). "Admits" and "preserves K-indexed
   limits" (Def. 7.1.1.14, Def. 7.1.4.4) are the single-K forms of Tau Ceti's `HasLimitsOfSize` and
   `PreservesLimitsOfSize`.
3. *Cartesian forms of export (a) are stated here.* Kerodon states the limit of a contravariant transport
   representation `Cᵒᵖ → QC` (the ∞-category of cartesian sections; Prop. 8.6.8.13, tag 05WP) and its diffraction
   criterion (Prop. 8.6.8.16, tag 05WR) in chapter 8. They are the duals of Prop. 7.4.4.1 and Thm 7.4.4.6 under the
   opposition functor `σ` of Part Straightening §7.2. Remarks 7.7.2.3 and 7.7.2.7 rest on them to read descent as a
   limit in `QC`, and Part Straightening §7.3 does not state them. YonedaEmbedding comes later in the supply order, so
   they belong here. They are proved through `σ` and Part Straightening §7.3.1, not through Kerodon Rem. 8.6.8.7, which
   is YonedaEmbedding's.
4. *Functorial straightening has no Kerodon locator and no complete source.* Kerodon proves only the
   homotopy-category form for left fibrations (Thm 7.4.2.4, tag 05R9). Its Rem. 7.4.2.5 points to a theorem that the
   PDF of 25 June 2026 does not contain ("Theorem [?]"). Cisinski–Nguyen prove `L(sSet⁺_κ/A♯) ≃ Fun(A, Cat_κ)` (Thm
   8.13) and `coCart(𝒜) ≃ Fun(A, Cat)` (Thm 8.16) for each κ-small `A`. They do not state naturality in `A` at the
   level of ∞-categories (Rem. 8.14: the mapping-space identification is "functorial in each variable"; Prop. 7.2:
   natural on homotopy categories). Their proofs consume three things the family places in later Parts: the
   ∞-categorical localization of a model category with its limits and colimits (Cisinski Thm 7.5.18, Prop. 7.7.4,
   Cor. 7.6.13; CategoriesWithWeakEquivalencesAndFibrations, ModelCategoriesAsPresentations); a presheaf criterion for
   adjunctions (Cisinski Thm 6.1.23, used for Cor. 7.4; YonedaEmbedding); and the recognition of equivalences through
   homotopy categories (Cisinski Thm 7.6.10). The design must choose one route, state only that one, state here every
   instance it needs (for the cocartesian model structure over `A♯` only, as (b) does for Kan–Quillen and Joyal), and
   give the naturality statement as its own, without a locator. Suggested where a supplier already exists: the small
   colimits of `𝒬` through `𝒬 ≃ QC` (Part Straightening §6.9.3) and Kerodon Cor. 7.4.5.3, not Cisinski Thm 6.1.23.
   For the equivalence itself, the `hKan`-enriched equivalence natural in `A` (Part Straightening §6.7.1–§6.7.3)
   with the recognition theorem of Part InfinityCategoryFoundations §12.3.1 needs only a comparison functor of
   ∞-categories. Building that functor is the open step.
5. *Homotopy (co)limits at Kerodon's generality.* HTT Thm 4.2.4.1 (p. 257) and Cor. 4.2.4.8 (p. 260) are more general
   (every simplicial model category), but the general form is planned on main by GeneralizedCohomology §2.11 and in
   the family by ModelCategoriesAsPresentations, as filed. Here: the Kan–Quillen and Joyal instances only, with HTT
   cited for them.
6. *Arrangement.* The layers are what the final targets need, worked backwards, and are named by their mathematics.
   The README does not say it follows Kerodon. Kerodon's numbering is kept for citations only.

## Final targets

Notation: `Fun(K, C)` is Mathlib's internal hom; a natural transformation is an edge of it. `Hom_C(X, Y)` is the
morphism space of Part InfinityCategoryFoundations §10.1, up to homotopy equivalence. `∫_C F` is the ∞-category of
elements of Part Straightening §4.1. "Transport representation" is that of Part Straightening §4.2–§4.3 (Kerodon Def.
5.6.5.1). "Final" and "initial" maps are those of Part InfinityCategoryFoundations §9.3.1.

**(l) Limits and colimits (Kerodon §7.1, in full).**
- (l1) Comparison of definitions. Let `C` be an ∞-category, `u : K → C` a diagram and `α : Y → u` a natural
  transformation from the constant diagram. Then `α` exhibits `Y` as a limit of `u` (Kerodon Def. 7.1.1.1, tag 02VZ)
  if and only if the corresponding cone is a limit cone, `SSet.slice.IsLimit` (Kerodon Prop. 7.1.3.1, tag 02W7;
  Cor. 7.1.3.2, tag 02W8; Def. 7.1.3.4, tag 02JM). The same for colimits. Kerodon's Def. 7.1.1.14 (tag 02JK) and Def.
  7.1.4.4 (tag 02JW) are compared with `HasLimitsOfSize` and `PreservesLimitsOfSize`; creation of limits (Def.
  7.1.4.23, tag 02K8) is new.
- (l2) Limit and colimit functors. `C` admits `K`-indexed limits if and only if the diagonal `C → Fun(K, C)` has a
  right adjoint, which then computes limits; dually for colimits and left adjoints (Kerodon Def. 7.1.1.17, tag 05Q9;
  Prop. 7.1.1.18, tag 02JL). This is the case `K → Δ[0]` of (f4). Adjunctions are those of
  AdjointFunctorsAndLocalizations §2.1.2.
- (l3) Preservation, detection and creation: by equivalences (Prop. 7.1.4.12, tag 02JZ; Cor. 7.1.4.19, tag 02K4), by
  fully faithful functors (Variant 7.1.4.13, tag 02WD), by conservative functors (Prop. 7.1.4.21, tag 02K6), by
  coslice projections (Prop. 7.1.4.26, tag 02KB; Cor. 7.1.4.27, tag 02KC), and limits in reflective subcategories
  (Cor. 7.1.4.29, tag 04JW; Variant 7.1.4.31, tag 04JX; Cor. 7.1.4.33, tag 03Y1).
- (l4) Adjoints and limits (export (f)). If `F : C → D` has a right adjoint `G`, then for every simplicial set `K`, `F`
  preserves `K`-indexed colimits and `G` preserves `K`-indexed limits (Kerodon Cor. 7.1.4.28, tag 02KE). Route as
  Kerodon: adjoints pass to coslices (AdjointFunctorsAndLocalizations §6.1.4) and units act on morphism spaces (§3.1.1).
- (l5) Relative and parametrized forms: `U`-final objects and `U`-limit diagrams (Def. 7.1.5.1, tag 02KU; Def.
  7.1.6.1, tag 02KG; transitivity Prop. 7.1.6.10, tag 02KQ), limits relative to right fibrations (§7.1.7; Cor.
  7.1.7.5), pointwise limits in `Fun(B, C)` (Prop. 7.1.8.2, tag 05QG; Prop. 7.1.8.3, tag 02X9; HTT Cor. 5.1.2.3,
  p. 319), Fubini (Cor. 7.1.8.4, tag 06A2), colimits in oriented and homotopy fibre products (§7.1.9; Prop. 7.1.9.4,
  tag 06AE), colimits in ∞-categories of sections (§7.1.10), and powers and copowers (Def. 7.1.2.1, tag 03EY).

**(e) Cofinality and Theorem A (Kerodon §7.2, in full as narrowed in Departure 1; export (e)).**
- (e1) Theorem A (Kerodon Thm 7.2.3.1, tag 02NY; HTT Thm 4.1.3.1, p. 236). Let `F : C → D` be a map of simplicial
  sets with `D` an ∞-category. Then `F` is final if and only if `C ×_D D_{X/}` is weakly contractible for every object
  `X` of `D`. `F` is initial if and only if every `C ×_D D_{/X}` is. Bridge to Tau Ceti: for `D` a quasicategory,
  `SSet.IsFinal F` holds if and only if `F` is final.
- (e2) Final maps preserve and detect colimits. Let `F : C′ → C` be a map of simplicial sets with `C` an ∞-category.
  `F` is final if and only if restriction along `F` carries colimit diagrams to colimit diagrams in every
  ∞-category, if and only if it does so for diagrams in `𝒮_{<κ}` for all uncountable regular `κ` (Kerodon Prop.
  7.4.3.11, tag 04K3; Cor. 7.2.2.3, tag 02XR; Cor. 7.4.3.12, tag 03E7; HTT Prop. 4.1.1.8, p. 226). Also the rest of
  §7.2.2: Prop. 7.2.2.1 (02NR), Cor. 7.2.2.8 (02NV), Cor. 7.2.2.10 (02NS), Cor. 7.2.2.12 (02NU), Cor. 7.2.2.13
  (02NW).
- (e3) Localizations are cofinal. A map exhibiting a localization at a set of edges is final and initial (Prop.
  7.2.1.10, tag 02N9), and so is every universally localizing map (Cor. 7.2.1.11, tag 02NA). Every simplicial set
  receives a final and initial map from the nerve of a poset, finite when the simplicial set is finite (Cor.
  7.2.1.12, tag 02NB). Uses AdjointFunctorsAndLocalizations §8.1, §12.1 and §13.2.4.
- (e4) The rest of §7.2.1 and §7.2.3: Prop. 7.2.1.5 (2) (02N5), Cor. 7.2.1.9 (043E), Cor. 7.2.1.14 (02ND), Cor.
  7.2.1.16 (02NF), Cor. 7.2.1.20 (02NL), Prop. 7.2.1.21 (02NM), Cor. 7.2.1.22 (02NN), Cor. 7.2.1.23 (02NP); Cor. 7.2.3.4
  (03U2), Cor. 7.2.3.7 (02P3, adjoints are cofinal), Prop. 7.2.3.10 (02P6), Cor. 7.2.3.13 (05ZU), and the fibrewise
  cofinality criterion Cor. 7.2.3.14 (03LR). Check: Kerodon Ex. 7.2.3.3 (Quillen's Theorem A for categories).

**(f) Kan extensions (Kerodon §7.3; export (f)).**
- (f1) Definitions. Left and right Kan extensions of `F₀ : K → D` along a diagram `δ : K → C` (Def. 7.3.1.2, tag
  02Y9; Variant 7.3.1.5, tag 02YC), along full subcategories (Def. 7.3.2.1, tag 02YQ; Def. 7.3.2.9, tag 02YX), and
  relative to a functor `U : D → E` (Def. 7.3.3.1, tag 02Z3). The pointwise condition is compared with Tau Ceti's
  `SSet.comma.pointwiseCone` being a limit cone; no second cone is defined.
- (f2) Pointwise existence. `F₀` has a left Kan extension along `δ` if and only if each `K ×_C C_{/X} → D` has a
  colimit, in particular whenever `D` has these colimits (Kerodon Prop. 7.3.5.1, tag 0300; Cor. 7.3.5.2, tag 0301;
  HTT Lemma 4.3.2.13, p. 282), with the relative lifting form (Prop. 7.3.5.5, tag 0302).
- (f3) Universal property. For a full subcategory `C₀ ⊆ C` and an isofibration `U : D → E`, restriction from the
  functors `U`-left Kan extended from `C₀` to `Fun(C₀, D)` is a trivial Kan fibration onto the functors that admit an
  extension (Kerodon Thm 7.3.6.14, tag 030R; Cor. 7.3.6.15, tag 030S; HTT Prop. 4.3.2.15, p. 284); a left Kan
  extension corepresents maps out of it (Prop. 7.3.6.1, tag 0309; Cor. 7.3.6.5, tag 030D).
- (f4) The Kan extension adjunction. If every `F₀ : K → D` has a left Kan extension along `δ` (for instance if `D`
  admits `K ×_C C_{/X}`-indexed colimits for all `X`), then restriction `Fun(C, D) → Fun(K, D)` has a left adjoint
  computing left Kan extensions (Kerodon Cor. 7.3.6.3, tag 030B; Cor. 7.3.6.4, tag 030C; HTT Prop. 4.3.3.7, p. 288).
  The colimit functor of (l2) is the case `δ : K → Δ[0]`. Uses AdjointFunctorsAndLocalizations §6.1.1.
- (f5) Transitivity: for `C₀ ⊆ C₁ ⊆ C` (Prop. 7.3.8.12, tag 0312) and along composites `C₀ → C₁ → C₂` (Prop.
  7.3.8.24, tag 031M; Prop. 7.3.8.25, tag 031N); Fubini for relative colimits (Cor. 7.3.8.4, tag 06AY).
- (f6) Relative Kan extensions along fibrations: base change (Prop. 7.3.3.21, tag 02ZG); Kan extension along a
  cocartesian fibration computed fibrewise (Prop. 7.3.4.1, tag 02ZM; Prop. 7.3.4.3, tag 02ZP; Prop. 7.3.4.4, tag
  02ZQ); relative colimits for cocartesian fibrations (Prop. 7.3.9.1, tag 06B2). Relative adjunctions are not needed
  for these statements (checked against Kerodon §7.3.3–§7.3.4); if the design finds one needed, it states only the
  instance, as filed.
- (f7) Kan extensions in relative exponentials (headline). For an exponentiable inner fibration `U : C → B` (Part
  InfinityCategoryFoundations §8.3.12), a functor `V : D → E`, a full subcategory `A₀ ⊆ A` and `f : A → Fun(C/B, D)`
  over `B` with adjoint `F : A ×_B C → D`: if `F` is `V`-left Kan extended from `A₀ ×_B C`, then `f` is left Kan
  extended from `A₀` relative to postcomposition with `V` (Kerodon Thm 7.3.7.1, tag 047W; Prop. 7.3.7.13, tag 0488).

**(a) Limits and colimits of spaces and of ∞-categories (Kerodon §7.4, in full; export (a)).**
- (a1) Limits in `𝒮`. For a small simplicial set `C` and a left fibration `U : E → C` with transport representation
  `F : C → 𝒮`, the simplicial set of sections `Fun_{/C}(C, E)` is a Kan complex and a limit of `F`; `𝒮` has small
  limits (Kerodon Prop. 7.4.1.6, tag 05QS; Cor. 7.4.1.7, tag 02VD; Cor. 7.4.1.3, tag 05QQ).
- (a2) Colimits in `𝒮`. A Kan complex `X` is a colimit of `F` if and only if there is a weak homotopy equivalence
  `E → X`; `𝒮` has small colimits (Kerodon Prop. 7.4.3.1, tag 02VE; Cor. 7.4.3.3, tag 02VF; HTT Cor. 3.3.4.6,
  p. 221). The inclusion `𝒮 ⊆ QC` preserves small limits and colimits (by (l3) and AdjointFunctorsAndLocalizations
  §4.4.1).
- (a3) Limits in `QC`. For a cocartesian fibration `U : E → C` of small simplicial sets with transport representation
  `F : C → QC`, the ∞-category of cocartesian sections (Tau Ceti `SSet.coCartesianSections`) is a limit of `F`; `QC`
  has small limits (Kerodon Prop. 7.4.4.1, tag 05RX; Cor. 7.4.4.2, tag 02TK; Cor. 7.4.4.3, tag 02TL; HTT Cor. 3.3.3.2,
  p. 216, in cartesian form). Diffraction criterion (Thm 7.4.4.6, tag 02T8).
- (a4) Colimits in `QC`. Such an `F` has a colimit, and an ∞-category is a colimit exactly when it is equivalent to
  the localization of `E` at the `U`-cocartesian edges; `QC` has small colimits (Kerodon Prop. 7.4.5.1, tag 05S2; Cor.
  7.4.5.2, tag 02V0; Cor. 7.4.5.3, tag 02V1; HTT Cor. 3.3.4.3, p. 219). Refraction criterion (Thm 7.4.5.13, tag 02UU;
  proof §7.4.6). Localization is Tau Ceti's `SSet.IsLocalization` with AdjointFunctorsAndLocalizations §8.1–§8.3 and
  §11.1.
- (a5) Cartesian forms (Departure 3): Kerodon Prop. 8.6.8.13 (tag 05WP) and Prop. 8.6.8.16 (tag 05WR).
- (a6) Covariant transport is functorial on homotopy categories: `F ↦ ∫_C F` gives an equivalence
  `hFun(C, 𝒮) ≃ hLFib(C)` (Kerodon Thm 7.4.2.4, tag 05R9), and covariant transport is a left Kan extension (Prop.
  7.4.2.13, tag 03LT). (d3) upgrades the first statement.
- (a7) Bounded sizes: the same for `𝒮_{<κ}` and `QC_{<κ}` (Part Straightening §3.1.6), e.g. Cor. 7.4.3.10 (05RV),
  Cor. 7.4.5.23 (03U8).
- Bridge (Check): under Part Straightening §3.0.1 these become statements about Tau Ceti's `SSet.catInfty` and
  `SSet.spaces`. The isomorphism acts by `C ↦ Cᵒᵖ` on vertices, so the transported statements carry the opposite.

**(b) Homotopy limits and colimits (Kerodon §7.5, headline; export (b)).**
- (b1) Kan–Quillen. For a diagram `F : C → Kan` of a small category, `holim←(F)` (Kerodon Constr. 7.5.1.1, tag 03A0)
  is a limit of `N^hc(F)` in `𝒮` (Prop. 7.5.1.5, tag 03A4), and a Kan complex is a colimit of `N^hc(F)` exactly when
  it is weakly equivalent to `holim→(F)` (Prop. 7.5.7.1, tag 03CN; Part CartesianFibrations §4.2.1). Homotopy limit and
  colimit diagrams are the limit and colimit diagrams in `𝒮` (Prop. 7.5.4.5, tag 03BA; Prop. 7.5.7.6, tag 03CT).
- (b2) Joyal. For `F : C → QCat`, `holim←(F)` is a limit of `N^hc(F)` in `QC` (Prop. 7.5.2.6, tag 03AB), and the
  limit of an isofibrant diagram (Part InfinityCategoryFoundations §8.3.1) maps to it by an equivalence (Prop.
  7.5.3.12, tag 03B1). An ∞-category is a colimit of `N^hc(F)` in `QC` exactly when it is a localization of
  `holim→(F)` at its horizontal edges (Prop. 7.5.8.1, tag 03CZ); categorical limit and colimit diagrams are the
  limit and colimit diagrams in `QC` (Prop. 7.5.5.7, tag 03BT; Prop. 7.5.8.4, tag 03D2).
- (b3) Derived functors and the bridge to ModelCategoryTheory. The homotopy limit is the right derived functor of the
  limit for the injective structure, and the homotopy colimit the left derived functor of the colimit for the
  projective structure (Kerodon Rem. 7.5.3.15, tag 03B4; Prop. 7.5.6.12, tag 03CG; Rem. 7.5.6.16, tag 03CL). As
  statements: Kerodon's homotopy (co)limit diagrams of simplicial sets (Def. 7.5.4.8, 7.5.5.11, 7.5.7.3, 7.5.8.2)
  are the cocones of ModelCategoryTheory, Part ModelCategories §3.1.1 for the Kan–Quillen structure (Part KanQuillen,
  #5440) and the Joyal structure (Part InfinityCategoryFoundations §7.6.1). Hence model-categorical homotopy (co)limits
  of these two structures compute limits and colimits in `𝒮` and `QC`. HTT Thm 4.2.4.1 (p. 257) in these two
  instances. The comparison is partly an own statement (the derived-functor remarks carry no theorem number).

**(x) Examples (Kerodon §7.6, headline).**
- (x1) Products in `𝒮` and in `QC` are products of simplicial sets (Def. 7.6.1.3, tag 03EC; Ex. 7.6.1.19, tag 03EN;
  Ex. 7.6.1.20, tag 03EP).
- (x2) Pullback squares (Def. 7.6.2.1, tag 03FF) are Tau Ceti's `SSet.IsPullbackSquare` (compared, not redefined). A
  strictly commutative square of Kan complexes is a homotopy pullback (pushout) square in the sense of Part
  InfinityCategoryFoundations §2.1 (§2.2) if and only if it is a pullback (pushout) square in `𝒮` (Kerodon Ex.
  7.6.3.2, tag 03G5; Ex. 7.6.3.3, tag 03G6; Rem. 3.4.0.11, tag 010J). Finite limits are pullbacks and a final object
  (Cor. 7.6.2.42, tag 03G2).
- (x3) Equalizers (Def. 7.6.4.4, tag 03GQ); finite limits are finite products and equalizers (Cor. 7.6.4.25, tag
  03HF).
- (x4) Sequential limits (Def. 7.6.5.1, tag 03HH) as equalizers (Prop. 7.6.5.16, tag 03J0); towers of Kan fibrations
  compute sequential limits in `𝒮` (Variant 7.6.5.11, tag 03HU).
- (x5) κ-completeness: an ∞-category is κ-complete if and only if it has κ-small products and finite limits (Prop.
  7.6.6.15, tag 03UL).

**(c) Universality of colimits and descent (Kerodon §7.7; export (c)).**
- (c1) Definitions: universal colimits (Def. 7.7.0.1, tag 05SE), cartesian natural transformations (Def. 7.7.1.1,
  tag 05SM), universal colimit diagrams (Def. 7.7.1.15, tag 05T3), descent and effective descent diagrams (Def.
  7.7.2.5, tag 05TJ), strongly universal colimit diagrams (Def. 7.7.2.13, tag 05TR).
- (c2) In an ∞-category with pullbacks, a universal colimit diagram is a descent diagram for
  `ev₁ : Fun(Δ[1], C) → C`; the converse holds if `C` has the `K`-indexed colimits or a final object (Kerodon Thm
  7.7.2.8, tag 05TL). Check: the converse fails without them (Warning 7.7.2.9).
- (c3) Descent in `𝒮` (in full). Every colimit diagram `C▷ → 𝒮` with `C` small is strongly universal (Kerodon Thm
  7.7.0.4, tag 05SH; Thm 7.7.6.1, tag 05W0; with Prop. 7.7.6.2–7.7.6.7 and the size variants Prop. 7.7.6.6, tag 05W9).
  `𝒮` is locally cartesian closed (Prop. 7.7.3.17, tag 05UY) and satisfies both Mather cube theorems in ∞-categorical
  form (Def. 7.7.5.1, tag 05VN; Ex. 7.7.5.3, tag 05VR; Cor. 7.7.5.10, tag 05VY); HTT Lemma 6.1.3.14 (p. 550). Only the
  ∞-categorical forms are stated; the Kan-complex cube theorems are Part InfinityCategoryFoundations §2.2.18–§2.2.19.
  Checks: `QC` satisfies neither cube theorem (Ex. 7.7.5.5); in sets colimits are universal but not strongly universal
  (Warning 7.7.0.5).
- (c4) General ∞-categories (headline): universality of finite colimits in terms of the cube theorems (Prop. 7.7.5.6,
  tag 05VU; Prop. 7.7.5.8, tag 05VW), local cartesian closedness (Prop. 7.7.3.19, tag 05V1), disjoint coproducts
  (Prop. 7.7.4.10, tag 05VJ), and commutation of limits with colimits (Prop. 7.7.7.1, tag 05XH; in `𝒮`, Prop. 7.7.7.3,
  tag 05XK).

**(d) Functorial straightening (headline; export (d)).**
- (d1) For every small simplicial set `A`, an equivalence of ∞-categories between `Fun(A, 𝒬)` and the ∞-category
  `coCart(A)` of small cocartesian fibrations over `A` and functors over `A` preserving cocartesian edges, inducing the
  `hKan`-enriched equivalence of Part Straightening §6.7.1–§6.7.3 (Cisinski–Nguyen Thm 8.13, Thm 8.16; Prop. 7.2,
  Cor. 7.3, Rem. 8.14). The same for `QC` through Part Straightening §6.9.3. The design fixes the model of `coCart(A)`:
  Cisinski–Nguyen's subcategory of the slice of `𝒬` over the object `𝒜` classifying `A`, or the homotopy coherent nerve
  of the locally Kan simplicial category of cocartesian fibrations over `A`, as Kerodon Notation 7.4.2.1 (tag 05R6)
  does for left fibrations. If both models appear, it proves that they agree.
- (d2) Naturality in the base (own statement). For `f : A → B`, restriction along `f` corresponds under (d1) to base
  change along `f`, up to an isomorphism of functors, compatibly with composites. Consequently base change has a left
  adjoint corresponding to left Kan extension along `f` (by (f4), (d4) and uniqueness of adjoints,
  AdjointFunctorsAndLocalizations §2.2.2). The design fixes how much coherence the naturality statement carries; an
  (∞,1)-natural equivalence of functors in `A` is in no source.
- (d3) The other forms: `Fun(Cᵒᵖ, 𝒬) ≃ Cart(C)` through the involution of Part Straightening §7.2 and §7.3;
  `Fun(A, 𝒮) ≃ LFib(A)`, which upgrades Kerodon Thm 7.4.2.4; and right fibrations.
- (d4) `𝒬` and `QC` have small limits and colimits (Cisinski–Nguyen Cor. 7.4; Kerodon Cor. 7.4.4.3, Cor. 7.4.5.3),
  through Part Straightening §6.9.3 (Departure 4).
- (d5) Bridge: transported along Part Straightening §3.0.1 these give the forms for Tau Ceti's `SSet.catInfty`; the
  coincidence with GeneralizedCohomology §2.11 ("identification with Fun(S, Cat∞) natural in the base") is recorded.

**`Suggested.lean` headlines (exports and main theorems only).** (l1) and (l4); (e1) with the `SSet.IsFinal` bridge
and (e2); (f3) and (f4); (a1)–(a4); (b1)–(b2); (x2); (c3); (d1)–(d2). Carriers: Tau Ceti's `slice.IsLimit`,
`coslice.IsColimit`, `HasLimitsOfSize`, `PreservesColimitsOfSize`, `IsFinal`, `IsWeaklyContractible`, `comma`,
`comma.pointwiseCone`, `coCartesianSections`, `IsLocalization`, `IsPullbackSquare`, `spaces` and `catInfty`; Mathlib's
`ihom`; and the adjunction predicates of AdjointFunctorsAndLocalizations' `Suggested.lean` (`IsLeftAdjointTo`,
`HasLeftAdjoint`, `HasRightAdjoint`). Neither library has `QC`, `𝒬`, `∫_C F`, transport representations, oriented
fibre products or an ∞-category of cocartesian fibrations. (a), (b) and (d) can be stated only where a carrier exists
(for instance with `SSet.catInfty` and `SSet.spaces` in place of `QC` and `𝒮`). The design decides, as
AdjointFunctorsAndLocalizations did, and records in docstrings what is left out.

## Suppliers

All are roadmaps of open pull requests, cited at their current heads: #5273 at `753287a` and #5464 at `25f76eb`. Every
section id below was re-checked at these heads; the filed ids all exist.
- Part InfinityCategoryFoundations (#5273): `𝒮` and `hKan` (§1.1.13, §1.1.14); homotopy pullback and pushout squares
  and the cube theorems for Kan complexes (§2.1–§2.2); joins and slices (§5.5–§5.6); finite simplicial sets (§6.1);
  isofibrations, cores, equivalences, the Joyal model structure (§7.1–§7.9); categorical pullback squares (§8.2);
  isofibrant diagrams, relative exponentials, exponentiable morphisms (§8.3, §8.3.10–§8.3.13); covariant and
  contravariant model structures (§9.1), final and initial maps (§9.3), proper and smooth maps (§9.4), invariance
  (§9.5); morphism spaces and oriented fibre products (§10.1–§10.4, the slice diagonal §10.3.9); truncated, final and
  initial objects (Layer 11, §11.3); recognition of equivalences (§12.3.1); sizes (Layer 14).
- Part CartesianFibrations (#5273): transport and relative joins (§3.1–§3.3), `holim→(F)` and the weighted nerve with
  the classification over a category (§4.2–§4.3), marked model structures (§5.3), exponentiability, base change,
  extension (§6.1–§6.3; Kerodon Lemma 5.6.7.1, tag 029C, used in the proof of Thm 7.4.5.13, is proof material of
  §6.3.1), path fibrations and cocartesian direct images (§7.4), minimal fibrations (§7.5).
- Part Straightening (#5273): `QC`, its morphism spaces, `𝒮 ⊆ QC` and bounded sizes (§3.1, §3.1.4, §3.1.6); `QC ≅
  SSet.catInfty` (§3.0.1); `V` (§3.2); elements, transport representations, universality (§4.1–§4.3); `𝒬` and its
  classification (Layer 6, §6.7.1–§6.7.3, §6.9); the involution `σ` (§7.2); cartesian fibrations classified by `Cᵒᵖ →
  QC` (§7.3). Its Downstream consumers names §3.1, §3.2, §4.1–§4.3, §6.7, §6.9 and §7.2 for this Part.
- AdjointFunctorsAndLocalizations (#5464, a board design): §2.1.1, §2.1.2, §2.2.1, §2.2.2, §2.2.4, §3.1.1, §4.1–§4.3,
  §4.4.1, §5.1.3, §5.2.2, §6.1.1–§6.1.4, §8.1.2–§8.1.5, §8.2, §8.3.1, §8.3.2, §11.1.1–§11.1.4, §12.1 (§12.1.1,
  §12.1.3, §12.1.7), §13.1.1, §13.1.2, §13.2.1–§13.2.4; §6.2.2, §6.2.3, §9.1, §9.2 and Layer 10 only if a proof needs
  them. Every chapter 6 result that Kerodon chapter 7 cites is stated there except Exercise 6.3.1.11 (isomorphism
  invariance of localizations), which chapter 7 uses only in remarks. If the design needs it as a statement,
  AdjointFunctorsAndLocalizations gains it in the same pull request, as filed.
- ModelCategoryTheory: Part ModelCategories (main) §3.1 (homotopy colimit cocones) and §6.1–§6.2 (projective and
  injective model structures, homotopy Kan extensions); Part KanQuillen (#5440 at `928ca29`) for the Kan–Quillen
  model structure. For (b) only.
- Mathlib and Tau Ceti: the declarations listed under "Already in the libraries".
- No applied roadmap is a supplier. GeneralizedCohomology §2.11, EnhancedDerivedSheaves, StableHomotopyKTheory and
  KanQuillen §3.5 are compared, not consumed.

## Consumers

- Within the #5273 family, as filed: YonedaEmbedding (presheaves, `𝒫` made functorial by left Kan extension; (f),
  (a)), AccessibleAndPresentable (cofinality, (e); bounded sizes, (a7)), and later Parts the filer plans, which exist
  nowhere yet: PresentableCategories ((a): limits in `Pr^L`, `Pr^R`), ExactnessAndSimplicialObjects ((a)),
  DescentAndGiraud ((c) as the base case), RelativeCategoriesAndLocalization ((e) Theorem A, (a) localization as a
  pushout), ModelCategoriesAsPresentations and StandardPresentations ((b), (d)),
  CategoriesWithWeakEquivalencesAndFibrations ((f)), CategoricalConstructions ((d)), OrdinaryCategories ((e), (f)).
- Board designs: PresentableNCategories (#31124) uses HTT's limit and Ind results directly and is a likely later
  citer of (a), (e) and (f); StefanichRings (TARGET, #31587) builds on PresentableNCategories, not on this Part.
- Outside the family: GeneralizedCohomology §2.11 and EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1 (main) may later
  cite (e), (a), (f) and (d) for the statements they share.

## Sources

- **Kerodon** (J. Lurie), kerodon.net, PDF of 25 June 2026: chapter 7 at the numbers and tags above; Rem. 3.4.0.11
  (tag 010J); Prop. 8.6.8.13 (tag 05WP) and Prop. 8.6.8.16 (tag 05WR) for (a5). Licence: author's own open site,
  author-page, fetched by the sources service in this job (`kerodon.net/kerodon.pdf`, sha256 `fcb5147c…`, the PDF the
  sibling Parts cite). The locators were checked against it (see the report).
- **HTT** (J. Lurie, *Higher Topos Theory*), author's revised PDF (running head 9 April 2017) at math.ias.edu/~lurie,
  author-page. Cited with printed pages: Cor. 3.3.3.2 (p. 216), Cor. 3.3.4.3 (p. 219), Cor. 3.3.4.6 (p. 221), Prop.
  4.1.1.8 (p. 226), Thm 4.1.3.1 (p. 236), Thm 4.2.4.1 (p. 257), Lemma 4.2.4.3 (p. 257), Cor. 4.2.4.8 (p. 260), Lemma
  4.3.2.13 (p. 282), Prop. 4.3.2.15 (p. 284), Prop. 4.3.3.7 (p. 288), Cor. 5.1.2.3 (p. 319), Lemma 6.1.3.14 (p. 550).
- **Cisinski–Nguyen**, *The universal coCartesian fibration*, arXiv:2210.08945 (v1, open repository): Prop. 7.2, Cor.
  7.3, Cor. 7.4, Thm 8.13, Rem. 8.14, Thm 8.16, for (d). Part Straightening cites the same work and numbers.
- **Cisinski**, *Higher Categories and Homotopical Algebra* (Cambridge, 2019), author's PDF dated 30 July 2026
  (author-page): Thm 6.1.23, Prop. 7.3.23, Prop. 7.3.28, Thm 7.5.18, Thm 7.6.10, Cor. 7.6.13, Prop. 7.7.4, Prop.
  7.10.13 — the results Cisinski–Nguyen §7–§8 cite, needed to judge the route to (d). The cited numbers match this
  version.
- No text is missing; nothing is requested.

## Risks

- **Functorial straightening (export (d)) is the hard part.** No Kerodon route exists (Departure 4), and
  Cisinski–Nguyen's route consumes ∞-categorical localization of model categories and a Yoneda-type adjunction
  criterion, which the family assigns to later Parts. Naturality in the base at the ∞-level is in no source. The design must either state
  the needed instances here (localization of the cocartesian model structure over `A♯` with its colimits, and the
  homotopy-category recognition of equivalences) or construct the comparison functor `Fun(A, 𝒬) → coCart(A)` directly
  and conclude with Part Straightening §6.7 and Part InfinityCategoryFoundations §12.3.1. Either way some steps have no
  locator. If neither works, (d) should be narrowed to the `hKan`-enriched form already in Straightening plus (d4),
  and the ∞-categorical form moved to a later Part with the consumers told.
- **Two rival families.** #2270 and #5273 both add `InfinityCategoryTheory/`; this verdict follows #5273, which declares
  that it replaces #2270's Parts. If the maintainers keep #2270, this roadmap duplicates #2270's LimitsAndKanExtensions
  and should not proceed.
- **Suppliers are open pull requests.** #5273 is under review (head `753287a`, `awaiting-review`), #5464 is a draft and
  AdjointFunctorsAndLocalizations a board design (its board README and its pull-request head carry the same labels but
  different text). The design must re-check every section id at the heads it cites.
- **Overlap with roadmaps on main.** GeneralizedCohomology §2.11 and EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1 plan
  statements this roadmap states (Scope). The family's convention is compare-not-consume, as #5273 and
  AdjointFunctorsAndLocalizations do. A reviewer may still call it duplication. The coincidences must be listed one by
  one, and the §2.11 paragraph extended in the same pull request.
- **Size.** Kerodon chapter 7 has about 460 numbered definitions, propositions, theorems, corollaries and lemmas (869
  numbered items in all), roughly three times chapter 6 by the same count. The two levels and the ICF overlap
  (Departure 1) cut this down, but the README will be larger than AdjointFunctorsAndLocalizations' 2,068 lines.
  Grouping is essential.
- **`Suggested.lean` carriers.** `QC`, `𝒬`, `∫_C F`, transport representations and `coCart(A)` are in neither library.
  Headlines (a), (b) and (d) may be statable only through `SSet.catInfty` and `SSet.spaces` with the
  `C ↦ Cᵒᵖ` twist, or not at all; Kan-extension headlines need a universe arrangement for diagrams indexed by
  `K ×_C C_{/X}`, as Tau Ceti's `HasLimitsOfSize` does.
