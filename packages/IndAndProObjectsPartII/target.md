Verdict: part-ii
Name: IndAndProObjectsPartII
Base: IndAndProObjects
Owner: none

## Scope

IndAndProObjects, Part II: morphisms of ind- and pro-objects and the prolongation of functors.

This part continues the general library of ind-objects and pro-objects of a category `C` whose
morphisms lie in `Type v` and whose objects lie in any universe. Pro C is Tau Ceti's
`TauCeti.Pro C`, the opposite of Mathlib's `Ind Cᵒᵖ`.

The base is IndAndProObjects (board design #50398, claimed; triaged as `design`, not yet on main
and not yet in the merge order). The base owns the carriers, the sizes and limits, transport
along equivalences, the duality `Ind C ≌ (Pro Cᵒᵖ)ᵒᵖ` with its translation convention "by duality
from S" (its filed §3(c)), the abelian structure, AB5 and AB5\*, and the embeddings `y` and `c`
with their composites along finite words. This part starts where the base stops. It treats the
morphisms between ind- and pro-objects, and functors between the categories Ind C and Pro C
induced by functors out of `C`. The later sibling IndAndProObjectsPartIII (#50382, open board
target) treats realization, the universal property of Ind C and the abelian refinements.

What this part owns. Each item below is new: no pinned library and no roadmap (on main, in an
open pull request or on the board) states it at this generality. The search behind this is in the
report.

- Layer 1, Morphisms (filed §§1–4).
  - §1(c): the double-limit Hom formula for Ind C, naturally in level maps, with stage
    representatives.
  - §1(d): compactness in its concrete form (maps `y(A) → “colim” G` factor through a stage, with
    the equality criterion) and for essentially v-small filtered shapes, with the Pro dual.
    Finitely presentable objects of Ind C are the objects `y(A)` up to isomorphism when `C` is
    idempotent complete, and `y` is then an equivalence onto them.
  - §1(e): composition on representatives, and the three-way cancellation criteria at one stage
    (π_i epi in Pro C; ι_j mono in Ind C).
  - §1(f): the unique preadditive structure on Pro C and on Ind C making `c`, respectively `y`,
    additive, for every preadditive `C` with no limit or colimit hypothesis. It includes the sum
    formulas on representatives, additivity of the Hom formulas and of formal (co)limits of level
    maps, the structure on every W(C) of the base's §6(g), and agreement with the base's §4
    wherever both exist.
  - §2: the mixed Hom formula in IP(A) = Ind(Pro A) with composition, additivity and the
    equality criterion under epi/mono transitions.
  - §3(c), regular criterion: in Pro A and Ind A for regular `A`, monomorphisms are exactly the
    arrows isomorphic to formal (co)limits of levelwise monomorphisms. The dual holds for
    epimorphisms when `Aᵒᵖ` is regular, and both hold for abelian `A`.
  - §3(d): the Ind duals of the Tau Ceti level-representation, reindexing, mono/epi and
    isomorphism-test results.
  - §3(e): for finite `K`, full faithfulness of `Pro(Fun(K, C)) → Fun(K, Pro C)` and its Ind
    analogue, and equivalence for finite loopless `K`.
  - §4: the criterion for a level map “lim” α to be an isomorphism (witnesses `r : G_j → F_i`),
    its Ind dual, and its comparison with Tau Ceti's `HasScaledProInverse`/`proIsomorphisms`. The
    calculus of witnesses holds over any index category: isomorphisms, whiskering, two-out-of-three,
    split left/right witnesses, restriction, and bijection of cones.
- Layer 2, Prolongation of functors (filed §§5–6).
  - §5(b): prolongation `Pro α` of natural transformations, with its bijectivity `α ↦ Pro α`.
  - §5(c): `Ind Φ` and `Ind α` for an arbitrary functor Φ. No general `Functor.mapInd` exists:
    Tau Ceti has only `CategoryTheory.Equivalence.mapInd` for equivalences.
  - §5(a): the converse sentence only (Φ is faithful or full when Pro Φ is).
  - §5(d): the iterated prolongations W(Φ), W(α), in particular IP(Φ), PIP(Φ).
  - §5(e): the criterion for Pro Φ(“lim” α) to be invertible.
  - §6(a): Ind Φ preserves essentially v-small filtered colimits, and Pro Φ cofiltered limits,
    for every Φ.
  - §6(b): preservation of finite limits and finite colimits (with no finite-limit hypothesis on
    `D`), additivity, exactness, and all small colimits (limits).
  - §6(c): prolongation of adjunctions.
  - §6(d): finite colimits plus the existing filtered colimits give every existing colimit of
    shape in `Type w`, and the dual for limits.

What it cites and does not restate.

- §1(a), §1(b), the first part of §3(a)–(c) and §5(a) up to its converse sentence are Tau Ceti
  declarations; the list is under Suppliers.
- AdicSpacesPartII §R0.19.9 (Hom formula) and §R0.19.11 (monomorphisms of pro-groups) planned two
  of these on main. Tau Ceti now proves them (`TauCeti.Pro.homEquiv`,
  `TauCeti.Pro.mono_iff_exists_nonempty_arrow_mk_iso_lim_map_injective`), so the design cites the
  declarations and names the AdicSpacesPartII sections in prose only, as the base does.

Boundaries.

- **With the base.** The base's filed §6(f) (additivity of `y`, `c` for Mathlib's structure on a
  small `C`) is a special case of this part's §1(f) and stays in the base as filed. The base's
  §4(b) level sum formula for abelian `A` is likewise the abelian case of the third bullet of
  §1(f). This part cites the base's §4 only for the comparison in the last bullet of §1(f); the
  base must not cite this part.
- **With Part III.** The filed Conventions and Known sources of this part cite
  "IndAndProObjectsPartIII §1(c)". That is the agreement of the family's Kan-extension
  prolongations with those of §5. Part III states it (its filed §1(c)(1),(2) and duals) and cites
  this part's §5 for it. Part III comes later in the merge order, so the design must keep it off
  Scope, Needs and Dependencies. It may mention it only as a comparison under the Sources
  discussion, in wording that makes no supplier edge.

Numbering. Part III cites this part by filed clause: §1(b), §1(d), §1(f), §5, §5(a), §5(c), §6(a),
§6(b), §6(d). The design must keep a fixed map from filed §N(x) to ids, stated in Conventions. The
suggested map, matching the base's suggested map, is filed §N(x) = section N.m with m the
position of the letter:

- §1(a)–(f) = 1.1–1.6
- §2(a)–(d) = 2.1–2.4
- §3(a)–(e) = 3.1–3.5
- §4(a)–(d) = 4.1–4.4
- §5(a)–(e) = 5.1–5.5
- §6(a)–(d) = 6.1–6.4

Layers as filed: Layer 1 Morphisms (§§1–4), Layer 2 Prolongation of functors (§§5–6). The base's
sections are cited by the ids its design fixes; its triage suggested the same N.m map (base §1(d)
= 1.4, §3(b) = 3.2, §6(g) = 6.7).

## Final targets

Notation as filed and as in the base:

- `y = Ind.yoneda`, `c = TauCeti.Pro.const`.
- “colim” F = `(Ind.lim I).obj F`, with coprojections ι_i.
- “lim” Y = `TauCeti.Pro.mk Y`, with projections π_i = `TauCeti.Pro.π`.
- "Small" means objects and morphisms in `Type v`.
- `g` represents `f` at (i, j) when π_j∘f = c(g)∘π_i, and dually for ind-objects.

Every target is final as filed and at the filed generality. The filed wording is already the
general form (no smallness of `C`, essentially small shapes, arbitrary Φ), so no further general
target is added. The special cases live only in the source files (see Sources).

1. **Hom formula for Ind, and compactness** (filed §1(c),(d); T1; general: Presentation.lean
   (the stage lemmas)).
   - For small filtered F : I ⥤ C and G : J ⥤ C, Hom(“colim” F, “colim” G) ≅ lim_i colim_j
     Hom(F_i, G_j), with the limit over Iᵒᵖ. It is natural in level maps, and coordinate i is the
     class of any representative at (i, j).
   - Every map y(A) → “colim” G is ι_j∘y(h), with ι_j∘y(h) = ι_{j′}∘y(h′) iff the two agree after
     maps j → k ← j′.
   - For filtered, essentially v-small K and Z : K ⥤ Ind C, colim_k Hom(y(A), Z_k) →
     Hom(y(A), colim Z) is bijective. Dually, colim over Kᵒᵖ of Hom(Z_k, c(A)) → Hom(lim Z, c(A))
     is bijective for cofiltered, essentially v-small K and Z : K ⥤ Pro C.
   - If `C` is idempotent complete (in particular abelian), the finitely presentable objects of
     Ind C are exactly the objects isomorphic to some y(A), and `y` is an equivalence from `C` onto
     their full subcategory. In general they are the retracts of the y(A), by the cited Tau Ceti
     `CategoryTheory.Ind.isFinitelyPresentable_iff`.
2. **Composition and cancellation at a stage** (filed §1(e); T1).
   - Representatives compose: h∘g represents f′∘f, for Pro and for Ind.
   - For small cofiltered Y and a stage i, three conditions are equivalent:
     (1) every Y(u), u : k → i, is epi;
     (2) π_i is epi in Pro C;
     (3) c(g)∘π_i = c(g′)∘π_i implies g = g′.
   - The Ind dual holds with monomorphisms and ι_j.
3. **Preadditive structure for every preadditive C** (filed §1(f); T2; special case:
   IndBasic.lean (CategoryTheory.Ind.preadditive, for C with finite colimits)). Let `C` be
   preadditive, with morphisms in `Type v`, objects in any universe and no (co)limit hypothesis.
   - Pro C has exactly one preadditive structure with `c` additive, and Ind C exactly one with `y`
     additive. If `C` has finite coproducts (products), Ind C (Pro C) has finite biproducts.
   - Sums are computed at a common stage: f + f′ = c(g∘Y(a) + g′∘Y(b))∘π_k, and dually for
     ind-objects.
   - The bijections of targets 1 and of the Tau Ceti `TauCeti.Pro.homEquiv` are additive.
   - Formal (co)limits of level maps are additive: the formal (co)limit of φ + ψ is the sum of
     the formal (co)limits of φ and ψ.
   - Every W(C) of the base's §6(g) carries this structure, with additive canonical embeddings.
   - Where Ind C or Pro C has binary biproducts, this is its only preadditive structure. So it
     agrees with the base's §4 structures: abelian `C`; Mathlib's `Preadditive (Ind C)` for small
     `C` with finite colimits; and its opposite on Pro C for small `C` with finite limits.
4. **Ind-pro Hom formula** (filed §2; T1; special case: BSD/P4/Wide/Band/Maps.lean).
   - For X = “colim” P and Y = “colim” Q in IP(A), with fixed presentations P(i) ≅ “lim” X_i
     and Q(k) ≅ “lim” Y_k, Hom(X, Y) ≅ lim_i colim_k lim_b colim_j Hom_A(X_i(j), Y_k(b)), with
     the stated transitions.
   - The formula specialises to Hom(y(P), Y) ≅ colim_k Hom(P, Q(k)).
   - Composition is computed on representatives at both levels.
   - For preadditive `A` the formula is a group isomorphism.
   - Under epi transitions of the X_i and mono transitions of Q, equality of morphisms is
     detected on representatives at one common stage. The filed example with ℤ → 0 shows that one
     inner representative does not determine φ.
5. **Level representations and the regular criterion** (filed §3(a)–(d); T1 for cited parts, T2
   for the rest; general: IndExact.lean (hasPresentation_pair)).
   - Regular criterion: let `A` be regular (`CategoryTheory.Regular`) with morphisms in `Type v`.
     A morphism of Pro A is mono iff it is isomorphic as an arrow to “lim” φ for some φ over a
     small cofiltered index with monomorphic components. The same holds in Ind A with formal
     colimits over small filtered indices.
   - Dually, the epimorphism form holds when `Aᵒᵖ` is regular.
   - Both forms hold for abelian `A`. The Tau Ceti pro-group criterion is the case A = `GrpCat`.
   - Ind duals (§3(d)), for every `C`:
     - chains of n composable morphisms of Ind C have level representations, over a cofinite
       directed index;
     - final reindexing gives isomorphisms;
     - levelwise monos (epis) give monos (epis);
     - f is an isomorphism iff every Hom(y(A), f) is bijective.
6. **Finite diagrams** (filed §3(e); T2).
   - For finite K, `Pro(Fun(K, C)) ⥤ Fun(K, Pro C)` is fully faithful, and so is
     `Ind(Fun(K, C)) ⥤ Fun(K, Ind C)`.
   - If K is loopless (objects ordered so that every non-identity arrow increases the order),
     both functors are equivalences. Such K include spans, cospans, squares, parallel pairs and
     finite posets.
   - Isaksen Theorem 3.1 and Remark 3.5 state this classically (see Sources).
7. **Isomorphism criterion for level maps** (filed §4(a),(b); T1; general: ProIso.lean
   (NatTrans.IsProIso.isIso_lim, NatTrans.IsProIso.isIso_pro) for sufficiency; special case:
   BSD/P3/Replay/Precision.lean (GoodSequence.pro_iso)).
   - For small cofiltered I and α : F ⟶ G of functors I ⥤ C, with no other hypothesis on `C` or
     I, “lim” α is an isomorphism iff for every i there are a : j → i and r : G_j → F_i with
     r∘α_j = F(a) and α_i∘r = G(a).
   - The dual criterion holds for “colim” α over a small filtered I.
8. **Witnesses over any index, and comparison with pro-isomorphisms** (filed §4(c),(d); T1;
   general: ProIso.lean).
   - For arbitrary I and `C`, the witness condition is closed under:
     - (1) isomorphisms;
     - (2) whiskering by any H, with the converse for fully faithful H;
     - (3) composition, and both two-out-of-three cancellations;
     - (4) separate left and right witnesses;
     - (5) restriction along the stated initial-type condition.
   - (6) Under the cospan-square condition, composition with α is a bijection on cones of every
     vertex, with the cocone dual.
   - (7) Limits of c∘F and c∘G in Pro C then exist together and correspond.
   - For preadditive `C` the condition is `CategoryTheory.Functor.HasScaledProInverse α 1`
     (scalars ℕ). For abelian `C` it is equivalent to α ∈ `CategoryTheory.Functor.proIsomorphisms`.
9. **Prolongation of functors and transformations** (filed §5; T1/T2; general: Map.lean,
   FullyFaithful.lean; special case: BSD/SharedCat/PIP.lean).
   - For Φ : C ⥤ D (morphisms of both in `Type v`):
     - Ind Φ : Ind C ⥤ Ind D with Ind Φ∘y ≅ y∘Φ and Ind Φ(“colim” F) ≅ “colim”(Φ∘F);
     - the same representative calculus as Tau Ceti's `CategoryTheory.Functor.mapPro`;
     - compatibility with identities and composites;
     - faithfulness and fullness, with their converses for both Ind Φ and Pro Φ.
   - Pro α and Ind α exist for α : Φ ⟶ Ψ. They have the levelwise and constant descriptions and
     are functorial and compatible with whiskering, and α ↦ Pro α, α ↦ Ind α are bijections.
   - The iterates W(Φ), W(α) along finite words exist, with their embedding comparisons.
   - Pro Φ(“lim” α) is invertible iff witnesses exist for Φ∘α, and dually for Ind Φ.
10. **Exactness of prolongations** (filed §6(a),(b); T2; general: Map.lean (the preservation
    instances), Presentation.lean; special cases: IndExact.lean and All.lean, see Sources).
    - For every Φ, Ind Φ preserves colimits of every essentially v-small filtered shape, and
      Pro Φ limits of every essentially v-small cofiltered shape.
    - If `C` has finite limits and Φ preserves them, Ind Φ and Pro Φ preserve finite limits, with
      no hypothesis on `D`. The dual holds for finite colimits.
    - Additive Φ gives additive prolongations for target 3, and exact Φ between abelian
      categories gives exact prolongations.
    - If `C` has finite colimits and Φ preserves them, Ind Φ preserves all small colimits. Dually,
      Pro Φ preserves all small limits when `C` has finite limits and Φ preserves them.
11. **Prolongation of adjunctions** (filed §6(c); T2). If F ⊣ G, then Pro F ⊣ Pro G and
    Ind F ⊣ Ind G, with prolonged unit and counit. Hence Pro F and Ind F preserve all existing
    colimits, and Pro G and Ind G all existing limits.
12. **From finite and filtered colimits to all colimits** (filed §6(d); T2; special case:
    All.lean (preservesCoproducts_of_finite_and_filtered, preservesColimits_of_finite_and_filtered,
    preservesLimits_of_finite_and_cofiltered)). Let F : C ⥤ D be any functor, with C and D in any
    universes.
    - A coproduct indexed in `Type w` is the colimit of its finite subcoproducts when those and
      that colimit exist and are preserved by F.
    - If `C` has finite colimits and F preserves them and every existing colimit of filtered shape
      in `Type w`, then F preserves every existing colimit of shape in `Type w`. `C` need not have
      filtered colimits.
    - The dual holds for limits.

## Suppliers

All are on main, in the pinned libraries, or the base (a board design earlier in the family). The
filed text asks no supplier for an addition. Each base clause it cites is in the base's filing as
cited.

- **IndAndProObjects (base; board design #50398).** The filed Needs lines cite:
  - §1(b),(c),(d): presentations as formal (co)limits; Ind C and Pro C limits and colimits;
  - §3(a),(b),(c): the carrier, duality and translation;
  - §4(a),(b),(c): for the comparison in target 3 and the abelian cases;
  - §6(a),(c): preservation properties of `y` and `c`;
  - §6(g): the words W(C).
  With the suggested map these are 1.2–1.4, 3.1–3.3, 4.1–4.3, 6.1, 6.3 and 6.7. The design must
  read the base's design README for its final ids.
- **Tau Ceti** (all 52 filed names, checked by reading the pinned source, revision cfcbe3f).
  - `Pro/Basic.lean`: `TauCeti.Pro.const.fullyFaithful`, `π_naturality`, `mkConeIsLimit`,
    `lift`, `hom_ext`, `lim_map_π`, `exists_nonempty_iso_mk`.
  - `Pro/Hom.lean`: `homStage`, `homStageMap_app_app_apply`, `exists_π_comp_const_map_eq`,
    `π_comp_const_map_eq_iff`, `π_comp_const_map_map_eq_iff`, `homConstEquiv`, `homEquiv`,
    `homEquiv_π_apply_eq_ι_iff`, `homEquiv_naturality`, `isIso_lift_mapCone_iff`.
  - `Pro/Const/Hom.lean`: `constHomEquiv`, `constHomEquiv_symm_π`.
  - `Pro/LevelRepresentation.lean`: `initial_toStructuredArrow`, `levelArrowIso`,
    `exists_nonempty_iso_comp_lim`, `exists_cofinite_directed_nonempty_iso_comp_lim`,
    `exists_nonempty_arrow_mk_iso_lim_map`.
  - `Pro/Reindex.lean`: `reindex`, `isIso_reindex`, `inv_reindex_π_eq_π_comp_const_map`.
  - `Pro/EpiMono.lean`: `mono_lim_map`, `epi_lim_map`, `isIso_iff_bijective_comp_const`,
    `mono_iff_exists_nonempty_arrow_mk_iso_lim_map_injective`.
  - `Pro/Map.lean`: `CategoryTheory.Functor.mapPro`, `mapPro_obj`, `constCompMapProIso`,
    `limCompMapProIso`, `limCompMapProIso_hom_app_π`, `mapPro_map_limCompMapProIso_hom_app_π`,
    `isIso_mapPro_map_lim_map`, `mapProIdIso`, `mapProCompIso`, `Faithful.mapPro`,
    `Full.mapPro`, `FullyFaithful.mapPro`.
  - `Functor/ProZero.lean`: `CategoryTheory.Functor.HasScaledProInverse`,
    `HasScaledProInverse.whiskerRight_of_map_smul`, `HasScaledProInverse.isProTorsionBy_kernel`,
    `HasScaledProInverse.isProTorsionBy_cokernel`, `hasScaledProInverse_of_isProTorsionBy`,
    `isProTorsionBy_one_iff`, `proIsomorphisms`, `proIsomorphisms_iff`. Also useful, not filed:
    `proIsomorphisms_whiskerRight`, the abelian case of target 8 (2).
  - `Presentable/Ind.lean`: the instance at line 61 (`y(X)` finitely presentable) and
    `CategoryTheory.Ind.isFinitelyPresentable_iff`.
- **Mathlib.** All 33 filed Mathlib names are present at the pin; the report lists them.
  - Categories: `IsIdempotentComplete`, `isIdempotentComplete_of_abelian`, `Regular`.
  - Compactness: `exists_hom_of_preservesColimit_coyoneda`,
    `exists_eq_of_preservesColimit_coyoneda`.
  - Shapes: `equivSmallModel`, `preservesColimitsOfShape_of_equiv` (generated by `to_dual`),
    `preservesLimitsOfShape_of_equiv`, `IsFiltered.of_equivalence`, `IsFiltered.final_fst`,
    `IsFiltered.final_snd`, `Functor.Final.colimitIso`.
  - Biproducts: `HasFiniteBiproducts.of_hasFiniteCoproducts`,
    `subsingleton_preadditive_of_hasBinaryBiproducts`.
  - Forgetful functors: `AddCommGrpCat.forget_preservesLimits` and the additive form of
    `CommGrpCat.FilteredColimits.forget_preservesFilteredColimits`.
  - Limits of types: `Types.FilteredColimit.isColimit_eq_iff'`, `Types.limit_ext`.
  - Ind presentations: `Ind.exists_nonempty_arrow_mk_iso_ind_lim`, `isIndObject_iff`,
    `nonempty_indParallelPairPresentation`,
    `IndParallelPairPresentation.parallelPairIsoParallelPairCompIndYoneda`, and the instances at
    `Indization/Category.lean:132, :236, :243` and `Indization/IndObject.lean:115`.
  - Preservation criteria: `preservesFiniteLimits_of_preservesEqualizers_and_finiteProducts`,
    `preservesFiniteColimits_of_preservesCoequalizers_and_finiteCoproducts`,
    `preservesColimits_of_preservesCoequalizers_and_coproducts`,
    `preservesLimits_of_preservesEqualizers_and_products`,
    `CoproductsFromFiniteFiltered.liftToFinsetColimitCocone`.
  - Adjunctions: `Adjunction.leftAdjoint_preservesColimits`,
    `Adjunction.rightAdjoint_preservesLimits`.
  - Functors: `Functor.mapIso`, `Functor.Faithful.of_comp`, `Functor.Full.of_iso`,
    `Functor.Full.of_comp_faithful`.
- **Searched and absent (small steps for the design, not foundations).**
  - There is no `Regular` instance for abelian categories or for `GrpCat` in Mathlib or Tau Ceti:
    `CategoryTheory.Regular` has no instances at the pin. The filed sentence "abelian categories
    and the category of groups are regular" must be proved in the design: finite limits,
    coequalizers of kernel pairs, and pullback-stability of regular epis (in `GrpCat`, of
    surjections). Alternatively the abelian criterion can be stated directly.
  - There is no general `Functor.mapInd`, no `Preadditive` structure on Pro C or Ind C beyond
    Mathlib's small-C instance, and no prolongation of natural transformations or adjunctions.
- **Roadmaps on main, prose only.** AdicSpacesPartII §R0.19.9 and §R0.19.11. Their content is
  proved by the Tau Ceti declarations above.

## Consumers

- IndAndProObjectsPartIII (#50382, open board target). It cites §1(b), §1(d), §1(f), §5, §5(a),
  §5(c), §6(a), §6(b) and §6(d) by filed clause.
- Family roadmaps named in the filing, none yet on the board, in a pull request or on main:
  - ArithmeticSectionsAndRefinableOperators §13 (§4);
  - BandsAndRealizationOfWideSystemsPartIII §2 (§2). The board design
    BandsAndRealizationOfWideSystems (#50404) already names this part as that supplier.
  - CellCochainsAndColouredContractionsPartIII §13 (§5);
  - FormalFacesAndTheTowerTestOnPinnedSections §22 (§1);
  - LocalComparisonAndStableLengthsPartIII §3 (§6);
  - CompactResiduesAndPortConstancyPartV, RectangleLawsAndFilteredStarSystemsPartV and
    ResidueRecurrenceAndMarkedQuotients.
- Roadmaps on main that could cite it in a later revision but do not need it now:
  - EtaleHomotopyTypes, which applies functors levelwise to pro-spaces and pro-groups;
  - AdicEtaleGeometry, with its pro-étale Hom formulas;
  - DiamondsAndVStacks and PerfectoidSpaces, with their pro-categories.

## Sources

- **OAI26lib** (certified, licence class author-page, Apache-2.0). The Lean development of the
  openai/math collection at commit 0364b3e, in `lean/OAI/NumberTheory/BirchSwinnertonDyer`.
  - Files read: Presentation.lean, IndBasic.lean, ProIso.lean, Map.lean, FullyFaithful.lean,
    IndExact.lean, All.lean, and the special cases BSD/P5/Delta/Completion.lean,
    BSD/P4/Wide/Band/Maps.lean, BSD/P3/Replay/Precision.lean, BSD/SharedCat/PIP.lean. None has a
    sorry, an admit or an axiom.
  - Every filed line locator was checked and points at the declarations listed in the report.
  - Four filed "general" labels cover only special cases, and the design must relabel them:
    - IndExact.lean lines 182–190 and 309–317 assume finite limits (colimits) in `D` as well,
      while filed §6(b) drops that hypothesis;
    - All.lean lines 100–108 assume finite colimits (limits) in `D`;
    - All.lean lines 78–93 assume that `C` has all filtered colimits of size w, while filed §6(d)
      asks only that `F` preserve the existing ones.
  - The OAI `Ind.map`/`Pro.map` are pointwise Kan extensions. Part III relates them to §5 (see
    Scope). Cite by file and declaration name, unbackticked, not by line.
- **Isa02** (certified, open-repository; arXiv math/0106094v1; published in Fund. Math. 175 (2002)).
  - Theorem 3.1 (finite loopless diagrams) and Remark 3.5 (full faithfulness for finite index
    categories) are for target 6.
  - Caution: Theorem 8.2 asserts that every cocompact pro-object is isomorphic to a constant one.
    That is true only for idempotent complete `C`; in general the cocompact objects are the
    retracts of constants, as Tau Ceti's `CategoryTheory.Ind.isFinitelyPresentable_iff` says dually
    and as filed §1(d) states. Cite Theorem 8.2 only under idempotent completeness.
  - Numbering was read from arXiv v1.
- **KS06**: Kashiwara–Schapira, Categories and Sheaves (2006), DOI 10.1007/3-540-27950-4.
  - Uncertified (paywalled), cited by locator only: Theorem 6.1.8 and Proposition 6.1.13, with the
    numbering that Mathlib's and Tau Ceti's docstrings use.
  - Optional background. No route needs it, and the design should cite further locators only
    from a text it can read.
- No text is requested: nothing was written to `needs-references.toml`.

## Risks

- **Base not yet designed.** IndAndProObjects is a claimed board design with no README yet. Its
  ids are fixed only by its design. The merge order must put this part after it and Part III
  after this part.
- **Cycle through Part III.** The filed Conventions and Known sources cite IndAndProObjectsPartIII
  §1(c). Written on a Needs line, in Scope or in Dependencies, that is a supplier edge to a later
  part, hence a cycle. Keep it as a comparison in Sources only.
- **Tau Ceti modules not built on this worker.** `TauCeti/CategoryTheory/Pro/*`,
  `Functor/ProZero.lean` and `Presentable/Ind.lean` exist in the pinned source. They have no olean
  in the pinned build (Tau Ceti cfcbe3f), so a `Suggested.lean` importing them fails
  until they are built. The design must not redefine `Pro`. If the build cannot be had, ask the
  operator.
- **Instance diamonds.** Mathlib registers `Preadditive (Ind C)` for small `C` with finite
  colimits, and through `Pro C = (Ind Cᵒᵖ)ᵒᵖ` a structure on Pro C for small `C` with finite
  limits. The general structure of target 3 would be a second, non-defeq instance there. State it
  as a named non-instance definition, or as `∃!`/`Subsingleton` statements, and state the
  agreement separately. `subsingleton_preadditive_of_hasBinaryBiproducts` is relative to a fixed
  `HasZeroMorphisms`, so the agreement proof must also identify the zero morphisms.
- **Regular instances missing** (see Suppliers): a short addition inside the design, not a gap.
- **Universe bookkeeping.** Essentially v-small shapes (`EssentiallySmall.{v}`), shapes in
  `Type w` with `C`, `D` in arbitrary universes (target 12), and prolongations between categories
  with morphisms in the same `Type v` need explicit universe arguments.
- **Source quality.** The OAI development is machine-written and unrefereed, and was read as
  text, not built. All statements are standard: Kashiwara–Schapira Chapters 6 and 8, Artin–Mazur
  Appendix, Isaksen. Each has a short route from the cited owners.
- No foundation is missing. Everything rests on Mathlib's Ind, Tau Ceti's Pro and the base.
