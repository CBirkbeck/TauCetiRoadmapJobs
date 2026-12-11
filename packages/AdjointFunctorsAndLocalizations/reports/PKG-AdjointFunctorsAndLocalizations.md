# PKG-AdjointFunctorsAndLocalizations

Package of the accepted design (review REV-DESIGN-AdjointFunctorsAndLocalizations~3, accepted with two small
corrections and one format note, all applied below). Deliverables: `packages/AdjointFunctorsAndLocalizations/README.md`,
`Suggested.lean`, `metadata.toml` (`topic = "math.CT"`, as MatesDoubleCategories and ModelCategoryTheory on main),
`sources.toml` (two `cited_for` entries appended, the intake's Kerodon entry otherwise verbatim), `additions.json`
(`{"additions": []}`: the plan has no `gaps` entry and the package adds nothing to any supplier). `design/plan.json` is
unchanged.

## Headline theorems

Listed before writing `Suggested.lean`; they are the nine sections the design flags and the guide names. All nine are
stated (with `sorry`); three sections have a clause that stays in the README only, named in the module docstring.

| § | headline | status | Lean name(s) |
|---|---|---|---|
| 2.2.1 | `(η, ε)` compatible up to homotopy ⇔ `([η], [ε])` an adjunction in `SSet.QCat.bicategory`; right adjoint ⇔ `Bicategory.IsLeftAdjoint` | stated | `compatibleUpToHomotopy_iff_exists_adjunction`, `hasRightAdjoint_iff_isLeftAdjoint` |
| 4.2.4 | inclusion of a full subcategory has a left (right) adjoint ⇔ reflective (coreflective) | stated | `hasLeftAdjoint_ι_iff_isReflective`, `hasRightAdjoint_ι_iff_isCoreflective` |
| 5.1.3 | adjunctions ⇔ bicartesian fibrations over `Δ[1]` with transport witnesses | stated, (1) ⇔ (2); the relative-join and uniqueness clauses not stated: no relative join of simplicial sets at the pins | `isLeftAdjointTo_iff_exists_bicartesianFibration` |
| 6.2.2 | right adjoints with units form an empty or contractible Kan complex, nonempty ⇔ a right adjoint exists; same for left adjoints | stated (unit forms; the counit forms are these for opposite ∞-categories) | `rightAdjointsWithUnit_contractible`, `leftAdjointsWithUnit_contractible` |
| 6.2.3 | cores of `LFun(C, D)` and `RFun(D, C)` homotopy equivalent by a map to right adjoints | stated (the trivial Kan fibrations from `Adj(C, D)^≃`, the route, stay in the README) | `exists_homotopyEquiv_core_leftAdjointFunctors` |
| 9.1.3 | fully faithful right adjoint ⇔ localization functor with a right adjoint; then a localization at `W_F`; dual | stated | `exists_fullyFaithful_rightAdjoint_iff`, `isLocalization_invertedEdges_of_fullyFaithful_rightAdjoint`, `exists_fullyFaithful_leftAdjoint_iff` |
| 9.2.5 | the four characterizations of localizing collections | stated | `isLocalizing_tfae` |
| 11.1.4 | fiberwise localization theorem | stated | `isLocalization_of_fiberwise` |
| 13.2.4 | every simplicial set is a universal localization of the nerve of a poset; finite for finite `S` | stated | `exists_isUniversallyLocalizing_nerve`, `exists_isUniversallyLocalizing_nerve_of_finite` |

Definitions added only to state these (real bodies on native carriers, no sorry'd data): `CompatibleUpToHomotopy`,
`IsAdjunctionUnit`, `IsLeftAdjointTo`, `HasRightAdjoint`, `HasLeftAdjoint`, `twoMorphismOfEdge` (the class `[α]` as a
2-morphism of `SSet.QCat.bicategory`, through Tau Ceti `SSet.QCat.homEquiv_eq_mk`), `precompMappingSpace`
(precomposition through Tau Ceti `SSet.mappingSpace.comp`), `IsLocalEquivalence`, `IsColocalEquivalence` (on Tau
Ceti's `SSet.rightMappingSpace.postcomp`, not a new postcomposition), `IsReflective`, `IsCoreflective`, `commaEdge`,
`rightAdjointsWithUnit`, `leftAdjointsWithUnit`, `leftAdjointFunctors`, `rightAdjointFunctors`, `invertedEdges`,
`IsLocalObject`, `IsLocalizing`, `fiberMap`, `IsUniversallyLocalizing`. Each is named in the README at its section.

The theorem on short morphisms (§7.1.5) is a deep result but not a flagged headline; stating it needs optimal
factorizations through slice morphism spaces, a long encoding, and it stays a README target.

## What the README could not support; notions moved down

- Nothing moved down from a later roadmap. §12.1.5 (`∂Δ[n]` not weakly contractible, all `n ≥ 0`) belongs with Part
  InfinityCategoryFoundations Layer 6, an open pull request (#5273) whose head does not state it (only `n = 2`, a
  Check); it stays stated here with the sentence saying where it belongs, as the design had it. No roadmap on main
  states it (searched `∂Δ[n]` with contractible/weak homotopy on main: StableHomotopyKTheory §1.2 compares the
  realized arrow `∂Δ[n] → Δ[n]` with `∂Dⁿ → Dⁿ` but states no non-contractibility).
- The relative join (§5.1.3) is not in the pinned libraries; the clause stays in prose (above).

## Changes made in packaging (corrections)

1. Review C01 (§1.4.1 route labels): in `MonoidalSingleObj 𝒞` composition is `⊗` in the same order, so `ev` is a counit
   `g ≫ f ⟶ 𝟙` with `g = X`, `f = Y`; (1) ⇒ (3) is now §1.1.3 (2) ⇒ (3) and (2) ⇒ (3) is §1.1.3 (1) ⇒ (3). Rechecked:
   §1.1.3 (1) `(c ⟶ d ≫ g) → (c ≫ f ⟶ d)` reads `(c ⟶ d ⊗ X) → (c ⊗ Y ⟶ d)` = §1.4.1 (2).
2. Review C02 (§1.1.1): the 1-cell opposite is Kerodon Rem. 6.1.1.3 (tag 02CJ, Kerodon line 50271); Rem. 6.1.1.4
   (tag 02CK, line 50276) moved to the 2-cell dual clause.
3. Review N01 (Layer 11 example): restated as "if `U` is the pullback of a left fibration `U′ : E′ → C′` along a
   localization `C → C′` at `W`, then `E → E′` is a localization at `U⁻¹(W)` (§11.1.3)".
4. New, from the adversarial pass: §4.1.2 API bullet "for `X` in `C′`, `u : X → Y` is a reflection iff an isomorphism"
   is false for a non-replete `C′` (Kerodon Ex. 6.2.2.9, line 51774, leaves implicit the condition `Y ∈ C′` of
   Def. 6.2.2.6, line 51751). Restated with "and `Y` lies in `C′`", and a negative-control Check added (the
   contractible groupoid on `{a, b}`, `C′ = {a}`).
5. Library names checked at the pins and corrected: `CategoryTheory.Bicategory.Opposite.bicategory` →
   `Bicategory.Opposite.bicategory` (8 places; the instance lives in the root namespace `Bicategory.Opposite`);
   `exists_well_order_ge` → `WellFounded.exists_well_order_ge`; ambiguous short forms `Adjunction.comp`,
   `conjugateEquiv_id`, `conjugateIsoEquiv`, `homEquiv₁`/`homEquiv₂`, `Adjunction.isAbsoluteLeftKan(Lift)`,
   `LeftExtension.IsAbsKan.adjunction`, `LeftLift.IsAbsKan.adjunction`, `IsLeftAdjoint`, `IsRightAdjoint` qualified
   with `Bicategory.`.
6. §12.1.5 route: cites Tau Ceti `TauCeti.standardCellSphereToOrderedSimplexBoundary` (unit sphere of the sup norm on
   `ℝ^n` ≅ boundary of the ordered standard simplex) for the radial projection; "planned here" wording removed.
7. Format: new opening overview (no Lean identifiers or locators, four headline bullets with hypotheses, the three
   family Parts plus Mathlib and Tau Ceti as neighbours, the consumers); "How to read the build" kept after it; a
   Conventions bullet on the Lean carriers; each headline section names its Lean statement instead of "This is a
   headline of `Suggested.lean`"; "planned" removed from Downstream consumers and Scope; supplier contracts list the
   carriers the Lean statements use; long paragraphs reflowed (token stream checked identical, no code span split).

All 98 labels of the design are kept in the same order (label lists diffed equal), all 25 Check blocks kept, one
Check added.

## Duplication sweep

By object, against the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`), main (`8703658`), the board and the open roadmap
pull requests through `roadmaps grep/show/overlaps`:

- No target is deleted: nothing the design plans is in Mathlib or Tau Ceti beyond what it already cites. Searched:
  adjunctions of quasicategories (Tau Ceti has none: no `Bicategory.Adjunction` use in `Quasicategory/` beyond
  `CategoricalEquivalence`), reflective subcategories / local objects / localizing collections (none), universally
  localizing maps (none), `∂Δ[n]` for general `n` (only `SSet.not_isWeaklyContractible_boundary_two`), last vertex map
  as a weak equivalence (none), relative joins (none), Mathlib `SSet.Nonsingular` (subcomplexes, nerves of partial
  orders, standard simplices, colimit presentation; no unions, joins, limits or `Sd ≅ N(A)`).
- Used instead of new declarations: Tau Ceti `SSet.rightMappingSpace.postcomp` (postcomposition with an edge) for
  `IsColocalEquivalence`; `SSet.mappingSpace.comp` for `precompMappingSpace`; `SSet.fiber.lift` for `fiberMap`.
- Roadmaps: GeneralizedCohomology §2.11 on main still has the sentences the boundary paragraph quotes (main
  `TauCetiRoadmap/GeneralizedCohomology/README.md`, "by the corresponding representable mapping-space pairing … contractible
  space of choices", "a fully faithful right adjoint exhibits localization"); kept variants as the design states.
  #2270 AdjunctionsAndLocalizations is an alternative plan on other foundations (unchanged, for the human reviewers).
  The closest open roadmaps of the overlaps list (#5273 Straightening, CartesianFibrations,
  InfinityCategoryFoundations; #2270 AdjunctionsAndLocalizations, LimitsAndKanExtensions) were read for ownership:
  CartesianFibrations assigns §5.2.1 here; no other overlap.

Removals: none.

## Suppliers and citations

Open-pull-request suppliers (each adds a new folder, by another author): InfinityCategoryFoundations,
CartesianFibrations, Straightening (#5273, head `bd807f5`; the design cited `e854e6b`), KanQuillen of the
ModelCategoryTheory family (#5440, head `c25c312`). A script extracted every "Part X §n (tag T)" citation of the README
(228 distinct section citations) and found each section, with each tag next to its label, at those heads; the one
script miss (ICF §14.0, tag 03QV) was read by hand: §14.0 "Ordinals and well-orders" gives Kerodon Prop. 4.9.1.35,
tag 03QV. KanQuillen §2.2.2 (`exInfty.obj X` Kan) and §2.2.3 (`toExInfty.app X` mono and weak equivalence) read in
full. `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. Library names: all
149 backticked library identifiers of the README `#check`ed against `import Mathlib` plus 30 Tau Ceti modules (with
`open CategoryTheory SSet Limits`): all resolve after correction 5.

Ownership against open pull requests: checked with the roadmap tools for the 338 open pull requests (index of
2026-12-11T19:20:26Z); the 30 listed open roadmap pull requests do not include #5273, #5440 or #2270, which were read
through `roadmaps show --pr`.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `CompatibleUpToHomotopy` (§2.1.1 encoding) | `F : N([1]) → Δ[0]`, `G = 1`; `G′ = 0` | `η = (0 ≤ 1, id₁)`; `F η`, `ε F` degenerate in `Fun(N([1]), Δ[0]) = Δ[0]`; `η G = η₁ = id₁`, `G ε = id₁`: both 2-simplices degenerate, exist; for `G′ = 0` a unit needs `1 ≤ 0` at `1`: none | true / correctly fails | none |
| face convention of (Z1) | Kerodon Def. 1.4.4.1 | `δ₂σ = F η : F → FGF`, `δ₀σ = ε F : FGF → F`, `δ₁σ = s₀(F)`; Mathlib `X.δ 1 e.edge = x₀` (source) | matches | none |
| `compatibleUpToHomotopy_iff_exists_adjunction` | `C = D = Δ[0]`, `F = G = id` | `η, ε` degenerate; `hFun(Δ[0], Δ[0]) = pt`; adjunction `id ⊣ id` with identity unit and counit | both sides true | none |
| `hasRightAdjoint_iff_isLeftAdjoint` | `{1} : Δ[0] → Δ[1]` | no counit (needs `1 → 0`); in `h₂QCat` a counit `F ∘ G ⟶ id_{Δ[1]}` at `0` needs `1 → 0` | both false | none |
| `IsLocalEquivalence` / `IsColocalEquivalence` | `ℤ ⊆ ℝ`, `u : 1/2 ≤ 1` | `z ∈ ℤ`: `Hom(1, z) ≠ ∅ ⇔ 1 ≤ z ⇔ 1/2 ≤ z`: equivalence; `w = 1`: `Hom(1, 1/2) = ∅ → Hom(1, 1) = pt` | local, not colocal | none |
| `hasLeftAdjoint_ι_iff_isReflective` | `C = Δ[0]`, `P = ⊥` and `P = ⊤` | `⊥`: no `y` with `P y`, no map `Δ[0] → ∅`; `⊤`: identity reflections, `ι` iso | false/false, true/true | none |
| §4.1.2 API, reflections of objects of `C′` | groupoid `a ≅ b`, `C′ = {a}` | `a → b` iso, local equivalence, target `b ∉ C′` | old bullet false | restated; Check added |
| `isLeftAdjointTo_iff_exists_bicartesianFibration` | `{1} : Δ[0] → Δ[1]` with relative join `{a, 0, 1}`, `a ≤ 1` | over `0 → 1`, `0 ∈ M₁` needs `x ∈ M₀ = {a}` with `x → 0`: none, so `U` not cartesian | (2) fails as (1) does | none |
| same, `⌈−⌉ ⊣ ι` | poset `ℝ ⊔ ℤ` | cocartesian lift `x ≤ ⌈x⌉`, cartesian lift `n ≤ n`; `h`, `h′` from these | (2) holds | none |
| `commaEdge`, `rightAdjointsWithUnit_contractible` | `F = id_{Δ[0]}`; `F = {1} : Δ[0] → Δ[1]` | first: `A_F = pt`, `η` degenerate a unit: Kan, contractible, nonempty ⇔ true; second: `A_F = pt` (`Fun(Δ[1], Δ[0]) = pt`), `id` not a unit: `A^{unit} = ∅` Kan, empty, nonempty ⇔ false | true | none |
| §6.2.2 Check (`BG₀`) | `G₀ = ℤ/2`, `F = id` | component of `id` in `Fun^≃` has `π₁ = Z(ℤ/2) = ℤ/2 ≠ 0` | Check true | none |
| `exists_homotopyEquiv_core_leftAdjointFunctors` | `C = Δ[0]`, `D = Δ[1]` | `0 ⊣ !` (counit edges `0 → 0`, `0 → 1`), `1` has no right adjoint: `LFun = {0}`; `RFun = pt`; cores `pt ≃ pt`, `φ(0) = !` right adjoint | true | none |
| `exists_fullyFaithful_rightAdjoint_iff`, `invertedEdges` | `N([1]) → Δ[0]`; `{0} : Δ[0] → Δ[1]` | first: right adjoint `1` fully faithful, localization at all edges (`N([1])` weakly contractible), `W_F` = all edges; second: right adjoint `!`, `Hom(1, 0) = ∅ ≠ pt`, not fully faithful; not a categorical equivalence, so no localization at degenerate edges | both sides true / both false | none |
| `isLocalizing_tfae` | `N([1])`, `W` all; `W = ∅`; `ℝ`, `W′ = {⌊x⌋ = ⌊y⌋}` | all: local objects `{1}`, (a)–(d) true; `∅`: identities ∉ W, all false; `W′`: no local object, all false | consistent | none |
| `isLocalization_of_fiberwise` | `C = C′ = Δ[0]`, `F̄ = id`, `W = ∅` | `W⁺ = ∅`, fiber map = `F`: conclusion = hypothesis on the fiber | true | none |
| `fiberMap` | square `F ≫ U′ = U ≫ F̄` | `ι_c ≫ F ≫ U′ = ι_c ≫ U ≫ F̄ = const c ≫ F̄ = const (F̄ c)` | well defined (proof term) | none |
| `IsUniversallyLocalizing`, §13.2.4 | `S = Δ[0]`, `S = ∅`, `S = ∂Δ[2]` | `nerve pt ≅ Δ[0]`, isos localizations at `∅`; `∅ → ∅`; `Sd(∂Δ[2])` = nerve of the 6 nonempty proper faces, finite | true | none |
| §12.1.5 route | `n = 0, 1, 2` | `∂Δ[0] = ∅`: `Z → Fun(∅, Z) = Δ[0]` not an equivalence for `Z` two points; `∂Δ[1]`: diagonal `Z → Z × Z` not one; `n = 1` sphere of sup norm on `ℝ` = `{±1}` ↔ two vertices | true | citation added |
| §1.4.1 route (C01) | `MonoidalSingleObj`, `comp X Y := X ⊗ Y` | `ev : X ⊗ Y ⟶ 𝟙` counit with `g = X`, `f = Y` | labels exchanged | fixed |
| Layer 11 example (N01) | left fibration `U′` pulled back along `C → C′` | §11.1.3 left-fibration case: `U⁻¹(W)` | true as restated | fixed |
| Conventions, carriers bullet | `Edge.src_eq : X.δ 1 e.edge = x₀` | `δ₁ η` source, `δ₀ η` target | matches | new |

Context and generality: every Lean statement carries its binders in its own signature (no section variables; the file
has none); `#check @` of all 36 declarations was elaborated once in a scratch copy and each elaborated type compared
with its README section: quasicategory hypotheses where the README says ∞-category (§4.2.4, §5.1.3, §6.2.2, §6.2.3,
§9.1.3, §9.2.5), none where the README says simplicial sets (§2.1.1 encoding, §11.1.4, §12.1.1, §13.2.4);
`pp.fullNames` confirmed `SSet.IsFullyFaithful`, `SSet.Homotopy`, `SSet.IsWeakHomotopyEquivalence`,
`SSet.IsLocalization`. Nothing changed after the comparison.

## Elaboration

`lake env lean packages/AdjointFunctorsAndLocalizations/Suggested.lean` (absolute path, run from the content checkout):
exactly 15 warnings `declaration uses 'sorry'` (the 15 theorems), no other message. Before it, the missing object
files were built with `lake build` of `TauCeti.AlgebraicTopology.Quasicategory.Localization`,
`TauCeti.AlgebraicTopology.Quasicategory.MappingSpace.Composition` and
`TauCeti.AlgebraicTopology.Quasicategory.Postcomposition` (all succeeded); for the library-name check ten more Tau Ceti
modules were built the same way. The header was derived with `#min_imports` (which keeps three Tau Ceti modules) and
then lists the directly used Tau Ceti modules and the Mathlib modules of the carriers (StrictBicategory,
SimplicialSet.Finite, Homotopy, Nerve, Bicategory.Adjunction.Basic, Pullback.HasPullback, List.TFAE); no bare
`import Mathlib`, no `set_option`.

## Dependency check and gate

    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD or CYCLE line. Full gate on a scratch copy of the three files:

    gate AdjointFunctorsAndLocalizations: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

`git=1` only because the scratch copy is not a repository.

## Sources

Kerodon (PDF of 25 June 2026, the manifest's certified entry, sha `fcb5147c…`) and HTT (author's PDF) read from the
worker's cached extractions; no fetch was needed and no text is missing (`needs-references.toml` not written). Witness
lines checked this run: Kerodon Rem. 6.1.1.3–6.1.1.5 lines 50271–50286, Def. 6.2.2.6 line 51751, Ex. 6.2.2.9 line
51774, Prop. 6.2.2.18 line 51874, Prop. 6.2.1.17 line 51635, Warning 6.2.1.20 lines 51666–51700, Prop. 6.2.3.14 line
52161, Prop. 6.3.3.7 line 53767, Thm 6.3.4.1 lines 53858–53875, Def. 6.3.5.1 line 54063, Thm 6.3.6.1 line 54330,
Variant 6.3.6.17 line 54552.

Source issue (new): Kerodon Ex. 6.2.2.9 (tag 02F9) states "if `X` belongs to `C′`, `u` exhibits `Y` as a
`C′`-reflection iff it is an isomorphism"; by Def. 6.2.2.6 the target must lie in `C′`, so the statement needs `C′`
replete or `Y ∈ C′`. The README states the corrected form.

## For the human reviewers

Unchanged from the design review: the two rival InfinityCategoryTheory families (#2270, #5273); the fourth Part is
called AdjunctionsAndLocalizations in #5273's index and AdjointFunctorsAndLocalizations here; whether
GeneralizedCohomology §2.11 should cite this roadmap; most locators are to Kerodon chapter 6.
