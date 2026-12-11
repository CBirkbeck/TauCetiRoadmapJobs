<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31424#issuecomment-7635080299 -->
Red team round 1 pass b (claude) of 9194eb8

Verdict: needs_changes

**Source independence:** 75 statements and 8 routes compared by hand and the whole text mechanically with 2 sources, none copied (longest shared run 17 words, a definition); largest share Kerodon, 250 of 260 locators; contents compared with Kerodon chapter 6: parallel to its subsections in ten of thirteen layers, independent in order (two subsections moved, one split, two merged) and in what it adds (§6.2) and leaves to the libraries.

**Research link:** the roadmap plans Lurie's theory of adjunctions and localizations of ∞-categories (Lurie, Higher Topos Theory, 2009, §5.2; Lurie, Kerodon, chapter 6), which the README names as the base of presentable ∞-categories and cofinality (Kerodon, Cor. 7.2.1.11) and which GeneralizedCohomology §2.11 and EnhancedDerivedSheaves on main use; rests on the README and on both sources as read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) "Scope and ownership" and "Downstream consumers" hand subjects to ten roadmaps that exist nowhere

   A reader who looks for the owner of mates and Beck–Chevalley squares of ∞-categories, of relative ∞-categories, or of
   the comparison with Mathlib's adjunctions of categories is sent to a roadmap that cannot be opened, and a later
   author cannot tell whether the subject is taken. In "Scope and ownership" (the paragraph "Boundaries with other Parts
   of the family", lines 1846–1861) the README says that these subjects "are" PresentableCategories, DescentAndGiraud,
   CategoricalConstructions, RelativeCategoriesAndLocalization, CategoriesWithWeakEquivalencesAndFibrations,
   ModelCategoriesAsPresentations, OrdinaryCategories, Monads, MonoidalConstructions and
   MonoidalLocalizationAndRectification; in "Downstream consumers" (lines 1799–1801) it says that six of them, "of the
   family", build on named layers. None of the ten is a roadmap on main, an open roadmap pull request or a package on
   the board, and the family's own index (InfinityCategoryTheory, in the open pull request that adds the family) lists
   seven Parts, none of these among them. The names YonedaEmbedding and AccessibleAndPresentable (lines 1794–1798,
   1848–1853) are in that index, but only as planned Parts with no folder; LimitsAndKanExtensions is a package on the
   board. The smallest repair: in both places say, for the ten, that the subject is outside this roadmap and that no
   roadmap owns it yet (a planned Part of the family may), and for YonedaEmbedding and AccessibleAndPresentable that they
   are planned Parts of the family; keep the list of what is excluded, which is the useful part. Where a roadmap on main
   already states part of an excluded subject, name it: EnhancedDerivedSheaves §E3.4 on main has "Coherent mates and
   Beck–Chevalley transformations" for adjunctions of ∞-categories, which the README gives to CategoricalConstructions.

One finding (P2), four small corrections, two format notes. No stated result was found false: every theorem,
Check and worked example of the README was recomputed or compared with its source statement, and the Lean
statements say what the README says. The finding concerns the ownership paragraphs.

## C01 — The family calls this Part AdjunctionsAndLocalizations, and the README gives that name to another roadmap

The README says that it is the fourth Part of the InfinityCategoryTheory family (line 34) and that "Part
CartesianFibrations assigns to it" Kerodon's Lemma 6.2.5.6 (line 1821; also §5.2.1, line 789). At the head of the open
pull request that adds the family, CartesianFibrations ("Scope and ownership") assigns that lemma "to Part
AdjunctionsAndLocalizations", and the family index, InfinityCategoryFoundations ("Downstream consumers") and
Straightening ("Downstream consumers") all name the fourth Part "AdjunctionsAndLocalizations (planned; Kerodon,
chapter 6)". The README uses that very name, eight lines below, for a different roadmap (the HTT-based one, line
1863), of which it says that neither supplies the other. So a reader of CartesianFibrations who follows its pointer
lands on the wrong roadmap, and the sentence at line 1821 cannot be matched with the sibling's text. One sentence in
"Scope and ownership" would settle it: that the Parts InfinityCategoryFoundations, CartesianFibrations and
Straightening refer to this roadmap as the planned Part AdjunctionsAndLocalizations of their family. Whether the folder
or the family's name changes is for the humans who approve (below).

## C02 — Three "Downstream consumers" bullets describe roadmaps that name another owner

The bullet on EnhancedDerivedSheaves (lines 1805–1806) says that the localization of ∞-categories it uses "is Layer 8
and Tau Ceti's `SSet.IsLocalization`"; EnhancedDerivedSheaves §E0.3 on main says that relative localization with its
functor-space universal property is supplied by BordismFormalGroups F6.5. The bullet on LocalizationOfDGCategories
(lines 1807–1808) says that the boundary it names "is Layer 8 and §9.1 here"; that roadmap (open pull request) gives
the boundary to "Part AdjunctionsAndLocalizations §2.4" and Part StableInfinityCategories, that is to the HTT-based
family. The bullet on PresentableNCategories (lines 1809–1810) presents as a consumer of §2.2.1 a roadmap that stands
before this one in the merge order. Each bullet would be true if it said what the README can vouch for: that these
roadmaps state or use the same notion (localization at a set of edges; `SSet.QCat.bicategory`) and name another
supplier for it, so that they are neighbours and not consumers.

## C03 — The locators of §6.2.2 do not state the theorem

§6.2.2 (line 934) and the docstring of `rightAdjointsWithUnit_contractible` cite Kerodon, Warning 6.2.1.20 and HTT,
Rem. 5.2.2.2 for the contractibility of the Kan complex of pairs `(G, η)`. The Warning lists data that are
"essentially equivalent" without a statement about a space (Kerodon line 51666), and the Remark
announces that the adjoint is determined up to contractible ambiguity, to be seen later (HTT line 16146). The proof is
the roadmap's own, through §6.2.1, which says honestly that it has "no numbered statement in the sources". Say the
same in §6.2.2: the two locators are where the sources assert the statement informally, and the route is §6.2.1.
I checked that route: the morphism spaces of the comma `A_F` are the homotopy fibers of the maps of §3.1.1 for the
adjunction `G^* ⊣ F^*` of §2.2.4 (2) at `E = C`, whose unit at `id_C` is `η`.

## C04 — §4.4.1 cites the bijection on maps where it uses the identity of cores

The route of §4.4.1 (lines 680–682) and its *Needs:* line (line 686–687) cite Kerodon, Prop. 4.4.3.17 (tag 01D8) for
`Fun(X, C)^≃ = Fun(X, C^≃)`, `X` a Kan complex. That proposition is the bijection `Hom(X, C^≃) → Hom(X, C)` on maps;
applied to `X × Δ[n]`, which is not a Kan complex, it does not give the simplices of the core. The statement used is
the one §8.1.4 cites for the same identity: Part InfinityCategoryFoundations §7.2.13 (tag 01DA), the core commutes
with exponentiation by a Kan complex. Cite it here too.

## N01 — In §12.1.2 the maps `G` and `H` of `W₀ ⊇ G(W₀₁)` and `W₁ ⊇ H(W₀₁)` are not introduced

They are the maps `C₀₁ → C₀` and `C₀₁ → C₁` of the back face (line 1606); a reader meets `G` here as the name of a right
adjoint everywhere else.

## N02 — In the Check of §5.1.3 "the poset `{a, 0, 1}` with `a ≤ 1` only" leaves out `0 ≤ 1`

The relative join `Δ[0] ⋆_{Δ[1]} Δ[1]` has the relations `a ≤ 1` and `0 ≤ 1` (line 783); "only" is meant of `a`.

## Questions for the author

- "Downstream consumers" says that PresentableNCategories compares its homotopy bicategory with §2.2.1. Its README
  is not in the board checkout I could read (only its target and design are), and it is the line before this
  roadmap in the merge order. Does it cite §2.2.1 of this roadmap? If it does, the edge points upward for that
  roadmap; if it only shares the carrier `SSet.QCat.bicategory`, the bullet should say so (C02).

## Headline theorems and padding

The README's headline theorems (line 54): §2.2.1, §4.2.4, §5.1.3, §6.2.2, §6.2.3, §9.1.3, §9.2.5, §11.1.4, §13.2.4.
All nine are stated in `Suggested.lean` (15 theorems); the parts not stated (the relative-join clause and the
uniqueness clause of §5.1.3, the counit forms of §6.2.2, the trivial Kan fibrations of §6.2.3) are named in the module
docstring with the reason, and I agree with the reasons: the pinned libraries have no relative join
(the pinned Tau Ceti's `AlgebraicTopology/SimplicialSet/Join/` has joins, slices and fibers, and no relative join; Mathlib has none).
No stand-in, no sorry'd data, no `set_option`, no `lemma`, no `#check`. The 21 definitions all have real bodies and
each is used by a headline statement. Padding probe, by reading the definitions and the pins: no theorem follows by
one tactic or one library lemma. `hasRightAdjoint_iff_isLeftAdjoint` needs `compatibleUpToHomotopy_iff_exists_adjunction`
and `SSet.HomotopyCategory.homMk_surjective`, and is the second half of the first headline as the Summary states it;
the two coreflective and left-adjoint duals are not instances of their mirror statements, because the definitions
(`IsColocalEquivalence` on right morphism spaces, `leftAdjointsWithUnit` on a different comma) are not literally dual.
Nothing in the pinned Mathlib or Tau Ceti states an adjunction of quasicategories, a reflective subcategory, a local
object or a universally localizing map (searched by object under `AlgebraicTopology/`): no target is already proved.

## The Lean statements against the README

Elaborated types read for all 36 declarations; none has lost a binder (the quasicategory instances and every
hypothesis occur in the elaborated types). Faces: for an edge `e`, `δ 1 e` is its source and `δ 0 e` its target; for a
2-simplex, `δ 2`, `δ 0`, `δ 1` are the first, second and long edge.

| declaration | § | context | instances tried and values | result |
|---|---|---|---|---|
| `CompatibleUpToHomotopy` | 2.1.1 | `C D : SSet`, no instance | `δ 1 η = id_C`, `δ 0 η = F ≫ G` (first `F`): `η : id → G∘F`; `δ 1 ε = G ≫ F`, `δ 0 ε = id_D`; `σ`: `δ 2 = (ihom C).map F η = Fη`, `δ 0 = pre F ε = εF`, `δ 1 = s₀ F`; `τ`: `ηG`, `Gε`, `s₀ G`. Posets `ℤ ⊆ ℝ`, `F = ⌈−⌉`, `G = ι`: all four faces exist (`x ≤ ⌈x⌉`, `⌈n⌉ = n`); with `F = ⌊−⌋` the face `δ 0 η = F ≫ G` has no edge at `x = 1/2` | (Z1), (Z2) as README |
| `IsAdjunctionUnit`, `IsLeftAdjointTo`, `HasRightAdjoint`, `HasLeftAdjoint` | 2.1.2 | none | `C = ∅`: `HasLeftAdjoint (∅ → C)` iff a map `C → ∅` exists iff `C = ∅`; `F = id`: unit `s₀ id` | as README |
| `twoMorphismOfEdge` | 2.2.1 | `X Y : QCat` | source and target read through `QCat.homEquiv_eq_mk`; degenerate edge gives `𝟙` | definition with body |
| `compatibleUpToHomotopy_iff_exists_adjunction` | 2.2.1 | `C D : QCat` | triangle `(η ▷ F) ≫ (F ◁ ε) = 𝟙` in `hFun(C, D)` is: `[εF]∘[Fη] = [s₀F]`, which for a quasicategory `Fun(C, D)` holds iff a 2-simplex with these faces exists; `ℤ ⊆ ℝ`: both sides true; `K(ℤ,2)` example: both sides false | true; README generality |
| `hasRightAdjoint_iff_isLeftAdjoint` | 2.2.1 | `C D : QCat` | `Δ[0] → Δ[1]` at `1`: no `G` (needs `1 → 0`), and not a left adjoint in `Cat` | true |
| `precompMappingSpace` | 4.1.1 | `[X.Quasicategory]` | `lift (const u) 𝟙 ≫ comp x y z : Hom(y,z) → Hom(x,y) ⊗ Hom(y,z) → Hom(x,z)`; argument order of `SSet.mappingSpace.comp` read at the pin | precomposition, direction right |
| `IsLocalEquivalence`, `IsColocalEquivalence` | 4.1.1 | quasicategory | `ℝ`, `P = ℤ`, `u = (1/2 ≤ 1)`: local (`1 ≤ n ⇔ 1/2 ≤ n`), not colocal (`n ≤ 1/2` and `n ≤ 1` differ at `n = 1`) | as README Check |
| `IsReflective`, `IsCoreflective` | 4.1.2 | quasicategory | `P = ⊥`: true iff `X = ∅`; `P = ⊤`: identities; `ℚ ⊆ ℝ`: false at `√2`; non-replete `{a}` in the two-object contractible groupoid: true | target in `P` is asked, as README |
| `hasLeftAdjoint_ι_iff_isReflective`, `hasRightAdjoint_ι_iff_isCoreflective` | 4.2.4 | quasicategory | `P = ⊥`: both sides say `C = ∅`; `P = ⊤`: both true; `ℚ ⊆ ℝ`: both false; `{1} ⊆ [1]`: both true for the first, and for the second `{1}` is coreflective iff `0` has a coreflection `1 → 0`: false, and the inclusion of `{1}` has no right adjoint (`1` is not least) | true |
| `isLeftAdjointTo_iff_exists_bicartesianFibration` | 5.1.3 | `C D` quasicategories | `M` is a quasicategory because `U` is an inner fibration to `Δ[1]`; (2)⇒(1) with `i₀`, `i₁` only equivalences: transports `F′`, `G′` satisfy `i₁F ≅ F′i₀`, `i₀G ≅ G′i₁`, so `F ⊣ G`; `{1} : Δ[0] → Δ[1]`: join `{a,0,1}`, `0` has no cartesian lift, and no right adjoint | true; clauses left out are named |
| `commaEdge`, `rightAdjointsWithUnit`, `leftAdjointsWithUnit` | 6.2 | none | `pre F : Fun(D,C) → Fun(C,C)` is `G ↦ G∘F`; `(ihom C).map G` is `F ↦ G∘F`; comma under the vertex of `id_C` | the objects `A_F^{unit}`, `B_G^{unit}` |
| `rightAdjointsWithUnit_contractible`, `leftAdjointsWithUnit_contractible` | 6.2.2 | quasicategories | `Δ[0] → Δ[1]` at `1`: `A_F` a point, not a unit: empty, `KanComplex ∅` holds, first disjunct; `F = id` on `N(B ℤ/2)`: pairs `(G, η)` form a contractible groupoid although the functors alone have `π₁ = ℤ/2` | true |
| `leftAdjointFunctors`, `rightAdjointFunctors` | 2.1.2 | none | full subcomplexes of `Fun` | as README |
| `exists_homotopyEquiv_core_leftAdjointFunctors` | 6.2.3 | quasicategories | `LFun(C, D)` is empty iff `RFun(D, C)` is (a pair `F ⊣ G` puts `F` and `G` in them at once): then `φ = ψ = id_∅`; `C = D = N(B ℤ/2)`: both cores contain the component of `id`, with `π₁ = ℤ/2` on each side | true |
| `invertedEdges` | 9.1.1 | none | `F = id`: the isomorphisms | `W_F` |
| `exists_fullyFaithful_rightAdjoint_iff`, `…leftAdjoint_iff`, `isLocalization_invertedEdges_of_…` | 9.1.3 | quasicategories | `[1] → Δ[0]`: right adjoint `1`, fully faithful, and a localization at the edge (pinned `isLocalization_isTerminalObj₀_from`); poset `{z<x, z<y} → Δ[1]`: localization, no right adjoint, both sides false; `∂Δ[2]`-type Kan complex to `Δ[0]`: adjoint would force contractibility, both sides false | true |
| `IsLocalObject`, `IsLocalizing` | 9.2 | quasicategory | `ℝ`, `W = {⌈x⌉ = ⌈y⌉}`: local objects `ℤ`, localizing; `W′ = {⌊x⌋ = ⌊y⌋}`: (1), (2) hold, no local object, (3) fails | (3) is needed, as Check |
| `isLocalizing_tfae` | 9.2.5 | quasicategory | `X = ∅`: all four true; `W′` above: (a) fails (no local object, and `IsReflective ⊥` is false on `ℝ`); (b) fails (the reflections of a reflective `P` with `W′` its local equivalences would be `W′`-local objects, and there are none); (c), (d) fail at (3); `W` all edges of `[1]`: all true, local objects `{1}` | true; (d) is (1), (2⁻), (3) |
| `fiberMap`, `isLocalization_of_fiberwise` | 11.1.4 | `U`, `U′` cocartesian fibrations of simplicial sets | `F′ = id`, `W = ∅`: Prop. 6.3.4.2; `C = C′ = Δ[0]`: `F` itself; `E = C × K`, `E′ = C`: edges with degenerate image | hypotheses (1)–(4) of the source, none dropped |
| `IsUniversallyLocalizing` | 12.1.1 | none | `Δ[n] → Δ[0]` true; `∂Δ[2] → Δ[0]` false (pinned `not_isWeaklyContractible_boundary_two`) | as README |
| `exists_isUniversallyLocalizing_nerve`, `…_of_finite` | 13.2.4 | none; `[S.Finite]` | `S = ∅`: `A = ∅`; `S = Δ[1]`: `A = Chain[1]`, a localization at `{1} ⊂ {0,1}` | true; `A : Type u` |

## The adversarial pass on the README

Values computed on each side; "source" means the statement was read at its locator and compared hypothesis by
hypothesis. Eleven further rows, which only compared a target with its source statement and found the same
hypotheses (§1.3.3 comonoid lemma, §4.1.3, §4.4.2, §5.2.2, §6.1.3, §7.1.2–§7.1.4, §8.1.3–§8.1.5, §10.1.2–§10.1.5,
§11.1.1–§11.1.4, §13.2.1, §13.2.4), are left out of the table for length.

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| Conventions, adjunction direction | `ℤ ⊆ ℝ` | unit `x ≤ ⌈x⌉`; reflection of `1/2` is `1`, coreflection `0` | consistent with every later use (§2.1.2, §3, §4.1, §5.1.3, §9.2.3) | none |
| Conventions, localization witness | `{z<x, z<y} → Δ[1]` | quotient by `z → y` is `Δ[1]`; a right adjoint would send `1` to a greatest element, none | true | none |
| Conventions, duals | endofunctors of `Type`, `A = Bool` | `ev : (A→−) ⋙ (−×A) → 𝟭` is the counit of `(−×A) ⊣ (A→−)`; Mathlib `ExactPairing X Y` has `ε_ : Y ⊗ X ⟶ 𝟙`; `Bool → (1 ⊔ 1)` has 4 elements, `(Bool → 1) ⊔ (Bool → 1)` has 2 | `ExactPairing (−×A) (A→−)`, as stated | none |
| §1.1.2, §1.1.3 | `T = D`, `c = g`, `d = 𝟙`; pinned `homEquiv₁ : (g ⟶ l ≫ h) ≃ (r ≫ g ⟶ h)`, `homEquiv₂ : (g ≫ l ⟶ h) ≃ (g ⟶ h ≫ r)` | the maps of (1), (2) are these equivalences; counit is the preimage of `(λ_ g).inv` | routes match the pins, also in the 2-cell dual | none |
| §1.2.1 | `ℤ ⊆ ℝ`, `g′(n) = n + 1` | `β : ι ≤ g′`, not invertible; `1/2 ≤ g′(0)` but `⌈1/2⌉ ≰ 0` | iff holds | none |
| §1.3.1 with its Check | `{1} ⊆ [1]`, `{0} ⊆ [1]` | const ⊣ incl: unit `0 ≤ 1` not invertible, counit identity; incl ⊣ const: unit identity, counit `0 ≤ 1` | (3) needs both | none |
| §1.3.2, §1.3.3 | source (Prop. 6.1.4.6, 6.1.4.7) | `η ▷ f` is Kerodon's `id_f ∘ η`, `g ◁ η` its `η ∘ id_g`; `g ≫ f` its `f ∘ g`; pinned `postcomp_counit_app` | same hypotheses | none |
| §1.4.1 | pinned `MonoidalSingleObj`: `comp X Y := X ⊗ Y`; `tensorLeftHomEquiv : (Y′ ⊗ X ⟶ Z) ≃ (X ⟶ Y ⊗ Z)` | (1) is §1.1.3 (2), (2) is §1.1.3 (1), with `g = X`, `f = Y` | pairing right | none |
| §1.4.2 | `Vect_k`, `V` infinite-dimensional | `(W → V*) ≅ (V ⊗ W → k)` always; no coevaluation | weak dual, not dual | none |
| §2.1.2 Check | `⌊−⌋` | `x ≤ ⌊x⌋` fails at `1/2` | not a left adjoint | none |
| §2.2.2 (2) | composition order | `F′∘F ⊣ G∘G′` | right | none |
| §2.2.4 (2) | `Hom(H G, K) ≅ Hom(H, K F)` | `G^* ⊣ F^*`, unit `Hη`, counit `Kε` | right variance | none |
| §2.3.2 Check | `K(ℤ,2)` | `hX` trivial groupoid; `π₂ ≠ 0` | hypothesis needed | none |
| §3.1.1 | posets | `⌈x⌉ ≤ n ⇔ x ≤ n` | true | none |
| §4.1.2 Check | two-object contractible groupoid, `C′ = {a}` | `a → b` local equivalence, `b ∉ C′` | the target condition matters; the source's Ex. 6.2.2.9 omits it (Source issues) | none |
| §4.2.3 | source (Prop. 6.2.2.23); §1.3.2 with `f = L`, `g = ι` | `η ▷ f = Lη`, `g ◁ η = ηι` | (3) ⇒ (1) applies §1.3.2 correctly | none |
| §4.3.3 Check | `L(x) = x + 1` on `ℝ` | `η_{L x}` is `x+1 ≤ x+2`, not an isomorphism | (1) fails, as it must | none |
| §5.1.1 | `Y ∈ E₀` and `Y ∈ E₁` | cartesian over a degenerate edge is an isomorphism; morphism spaces into the other fiber empty | true | none |
| §5.1.3 Check | `ℝ ⋆_ℤ ℤ`; `Δ[0] ⋆_{Δ[1]} Δ[1]` | `x ≤ n` iff `⌈x⌉ ≤ n`; `{a, 0, 1}` with `a ≤ 1`, `0 ≤ 1` | true (N02) | wording |
| §5.2.1 Check | `{x<z, y<z}` over `[2]` | `Hom(x,y) = ∅`, the fibre product is a point; `x` has no lift of `0 → 1` | locally cartesian, not cartesian | none |
| §6.1.4 with its Check | `D = {⊥, d, e, x, y}`, `C = [1]` | `F(0) = ⊥`, `F(1) = e`; slice at `d`: `0 ↦ ⊥`; coslice at `d`: would need a least element of `{x, y}`; dual at `1`: constant `1` | the slice form is the true one; the source says "coslice" (Source issues) | none |
| §6.2.1 with its Check | `Δ[0] → Δ[1]` at `1` | `A_F` a point, initial, not a unit | hypothesis of (2) needed | none |
| §6.2.2 Check | `N(B ℤ/2)`, `F = id` | natural automorphisms of `id` are the centre `ℤ/2` | functors alone not contractible | none |
| §7.1.5 Checks | `Δ[1]`, `Δ[2]` | `C^short = C`; spine, `Λ[2,1] ⊆ Δ[2]` | true | none |
| §8.1.2 | pinned `SSet.IsLocalization` (two fields: `W` inverted in `hD`; precomposition a categorical equivalence onto `functorsInverting`) | (0) ⇔ (2) through `E = N(hD)` | true | none |
| §8.1.4 Check | `N(ℕ)`, `∂Δ[2]` | weakly contractible; not | true | none |
| §8.2.2 Check | circle `Δ[1]/∂Δ[1]` | quotient `Δ[0]`; localization has `π₁ = ℤ` | monomorphism needed | none |
| §8.2.3, §8.2.4 | `Q = Δ[3]/(02, 13)` | nondegenerate simplices: `15 − (2 + 4) + 2 = 11`; two-out-of-six on `0→1→2→3` | true | none |
| §9.1.3 (2) ⇒ (1) | 1-cell opposite of `h₂QCat` | there `G^op ⊣ F^op` with counit `ε`; condition (3) of §1.3.3 becomes full faithfulness of precomposition with `F` | the route applies §1.3.3 correctly | none |
| §9.1.4 (3) | `G∘F` reflective with adjoint `H` | `H e` is `W_F`-local, so `H e ≅ F^R F H e`; `F H` is right adjoint to `G` and fully faithful | true | none |
| §9.2.3 Check, §9.2.6 Check | `ℝ`; `[1]` | as in the Lean table; local `{1}`, colocal `{0}` | true | none |
| §9.2.4, §9.2.5 | source (Lemma 6.2.4.1, Prop. 6.2.3.14) | (0), (1), (2⁻), (3); (b) ⇒ (c) for a non-replete `C′` checked | same; the source's "of `E`" not copied | none |
| §10.1.1 | `C′ = C` | `E′ = E`; cocartesian over an isomorphism is an isomorphism | consistent | none |
| §12.1.3–§12.1.9 | source (Prop. 6.3.5.4, 6.3.5.9, 6.3.5.10, 6.3.5.11, 6.3.5.13, 6.3.5.14) | (3) ⇒ (4): `W′ ⊆ W_{Δ[n]}` because the isomorphisms of `Δ[n]` are identities | same | none |
| §12.1.5 | `n = 0, 1, 2` | `∅`; two points; pinned `not_isWeaklyContractible_boundary_two`; pinned homeomorphism `sphere (0 : Fin n → ℝ) 1 ≃ₜ` boundary of the `n`-simplex and `not_contractibleSpace_sphere` in every finite dimension | true for all `n ≥ 0`; stated here with its home named, the supplier being an open pull request | none |
| §13.1.1 Check | `Sd(Δ[1])` | `{0} ↦ 0`, `{1}, {0,1} ↦ 1`; collapse `{1} ⊂ {0,1}` gives `Δ[1]` | true | none |

## Supplier citations

Resolved at the head of the open pull request that adds InfinityCategoryFoundations, CartesianFibrations and
Straightening, and at the head of the one that adds Part KanQuillen of ModelCategoryTheory. Every cited section
exists and carries every tag the README cites with it (the tags are left out of the second column; a section cited
twice from one place with different tags has one row). "read": I read the section, and it states what is used with
hypotheses that cover the use. "tags": the section is the one on the cited Kerodon statement (the same tag) and I
did not read its text further. "layer": a layer cited as a whole. "Supplier contracts" in the first column is the
subsection of `## Exact supplier contracts` for the roadmap named in the second.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
|Conventions|InfinityCategoryFoundations §7.9.1|yes|yes (read)||
|Conventions|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|Conventions|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|Conventions|CartesianFibrations Layer 1|yes|yes (layer)||
|Conventions|InfinityCategoryFoundations Layer 14|yes|yes (layer)||
|Conventions|InfinityCategoryFoundations §14.3.6|yes|yes (tags)||
|Conventions|Straightening §5.7.9|yes|yes (read)||
|Conventions|CartesianFibrations §3.1|yes|yes (tags)||
|§2.2.1|InfinityCategoryFoundations §7.9.1|yes|yes (read)||
|§2.2.3|InfinityCategoryFoundations §1.1|yes|yes (tags)||
|§2.2.3|InfinityCategoryFoundations §7.9.1|yes|yes (read)||
|§2.2.3|InfinityCategoryFoundations §7.9.5|yes|yes (read)||
|§2.2.4|InfinityCategoryFoundations §5.2|yes|yes (tags)||
|§2.2.4|InfinityCategoryFoundations §7.9.1|yes|yes (read)||
|§2.3.1|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|§2.3.1|InfinityCategoryFoundations §7.3|yes|yes (tags)||
|§2.3.2|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|§2.3.2|InfinityCategoryFoundations §7.9.4|yes|yes (read)||
|Layer 2 Dependencies|InfinityCategoryFoundations §1.1|yes|yes (tags)||
|Layer 2 Dependencies|InfinityCategoryFoundations §5.2|yes|yes (tags)||
|Layer 2 Dependencies|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|Layer 2 Dependencies|InfinityCategoryFoundations §7.3|yes|yes (tags)||
|Layer 2 Dependencies|InfinityCategoryFoundations §7.9.1|yes|yes (read)||
|Layer 2 Dependencies|InfinityCategoryFoundations §7.9.3|yes|yes (read)||
|Layer 2 Dependencies|InfinityCategoryFoundations §7.9.4|yes|yes (read)||
|Layer 2 Dependencies|InfinityCategoryFoundations §7.9.5|yes|yes (read)||
|Layer 3|InfinityCategoryFoundations Layer 10|yes|yes (layer)||
|§3.1.1|InfinityCategoryFoundations §10.1.1|yes|yes (tags)||
|§3.1.1|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|§3.1.1|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|§3.1.2|InfinityCategoryFoundations §11.2|yes|yes (tags)||
|§3.1.2|InfinityCategoryFoundations Layer 3|yes|yes (layer)||
|Layer 3 Dependencies|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|Layer 3 Dependencies|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|Layer 3 Dependencies|InfinityCategoryFoundations §11.1|yes|yes (tags)||
|Layer 3 Dependencies|InfinityCategoryFoundations §11.2|yes|yes (tags)||
|§4.1.1|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|§4.1.1|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|§4.1.1|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|§4.1.2|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|§4.1.2|InfinityCategoryFoundations §11.3|yes|yes (tags)||
|§4.1.3|InfinityCategoryFoundations §10.4.9|yes|yes (tags)||
|§4.1.3|CartesianFibrations §2.3|yes|yes (tags)||
|§4.1.3|InfinityCategoryFoundations §5.6|yes|yes (tags)||
|§4.1.3|InfinityCategoryFoundations §7.6|yes|yes (tags)||
|§4.1.4|InfinityCategoryFoundations §5.6|yes|yes (tags)||
|§4.2.1|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|§4.2.2|CartesianFibrations §1.2.3|yes|yes (read)||
|§4.2.2|CartesianFibrations §3.1.6|yes|yes (read)||
|§4.2.2|CartesianFibrations §1.3.1|yes|yes (tags)||
|§4.2.2|CartesianFibrations §3.1.3|yes|yes (tags)||
|§4.2.3|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|§4.2.3|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|§4.2.3|InfinityCategoryFoundations §12.1|yes|yes (tags)||
|§4.3.1|InfinityCategoryFoundations §12.3|yes|yes (tags)||
|§4.3.1|InfinityCategoryFoundations §12.1|yes|yes (tags)||
|§4.3.2|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|§4.3.2|InfinityCategoryFoundations §12.1.7|yes|yes (tags)||
|§4.3.3|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|§4.4.1|Straightening §3.1|yes|yes (tags)||
|§4.4.1|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|§4.4.2|InfinityCategoryFoundations §3.3.19|yes|yes (tags)||
|§4.4.2|InfinityCategoryFoundations §12.3|yes|yes (tags)||
|§4.4.2|InfinityCategoryFoundations §13.1|yes|yes (tags)||
|§4.4.2|InfinityCategoryFoundations §10.5|yes|yes (tags)||
|§4.4.2|Straightening §3.1|yes|yes (tags)||
|Layer 4 Dependencies|InfinityCategoryFoundations §1.3|yes|yes (tags)||
|Layer 4 Dependencies|InfinityCategoryFoundations §3.3|yes|yes (tags)||
|Layer 4 Dependencies|InfinityCategoryFoundations §5.6|yes|yes (tags)||
|Layer 4 Dependencies|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|Layer 4 Dependencies|InfinityCategoryFoundations §7.6|yes|yes (tags)||
|Layer 4 Dependencies|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|Layer 4 Dependencies|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|Layer 4 Dependencies|InfinityCategoryFoundations §10.5|yes|yes (tags)||
|Layer 4 Dependencies|InfinityCategoryFoundations §11.3|yes|yes (tags)||
|Layer 4 Dependencies|InfinityCategoryFoundations §12.1|yes|yes (tags)||
|Layer 4 Dependencies|InfinityCategoryFoundations §12.3|yes|yes (tags)||
|Layer 4 Dependencies|InfinityCategoryFoundations §13.1|yes|yes (tags)||
|Layer 4 Dependencies|CartesianFibrations §1.2.3|yes|yes (read)||
|Layer 4 Dependencies|CartesianFibrations §1.3.1|yes|yes (tags)||
|Layer 4 Dependencies|CartesianFibrations §2.3|yes|yes (tags)||
|Layer 4 Dependencies|CartesianFibrations §3.1.3|yes|yes (tags)||
|Layer 4 Dependencies|CartesianFibrations §3.1.6|yes|yes (read)||
|Layer 4 Dependencies|Straightening §3.1|yes|yes (tags)||
|§5.1.1|CartesianFibrations §1.2.3|yes|yes (read)||
|§5.1.1|CartesianFibrations §1.3.1|yes|yes (tags)||
|§5.1.1|CartesianFibrations §3.1.3|yes|yes (tags)||
|§5.1.1|CartesianFibrations §3.1.8|yes|yes (tags)||
|§5.1.2|CartesianFibrations §3.1.9|yes|yes (tags)||
|§5.1.2|CartesianFibrations §1.2.3|yes|yes (read)||
|§5.1.2|CartesianFibrations §3.1.6|yes|yes (read)||
|§5.1.3|CartesianFibrations §3.2|yes|yes (tags)||
|§5.1.3|CartesianFibrations §3.2.10|yes|yes (read)||
|§5.1.3|CartesianFibrations §3.1.9|yes|yes (tags)||
|§5.1.3|CartesianFibrations §3.2.15|yes|yes (read)||
|§5.1.3|CartesianFibrations §3.1.6|yes|yes (read)||
|§5.1.3|CartesianFibrations §3.2.1|yes|yes (tags)||
|§5.2.1|CartesianFibrations §1.1.4|yes|yes (tags)||
|§5.2.1|CartesianFibrations §1.2.3|yes|yes (read)||
|§5.2.1|CartesianFibrations §1.2.12|yes|yes (tags)||
|§5.2.1|CartesianFibrations §1.2.1|yes|yes (tags)||
|§5.2.1|CartesianFibrations §1.2.7|yes|yes (tags)||
|§5.2.1|CartesianFibrations §1.3.1|yes|yes (tags)||
|§5.2.2|CartesianFibrations §2.1.1|yes|yes (tags)||
|§5.2.2|CartesianFibrations §3.1.3|yes|yes (tags)||
|§5.2.2|CartesianFibrations §3.1.8|yes|yes (tags)||
|Layer 5 Dependencies|CartesianFibrations §1.1.4|yes|yes (tags)||
|Layer 5 Dependencies|CartesianFibrations §1.2|yes|yes (tags)||
|Layer 5 Dependencies|CartesianFibrations §1.3.1|yes|yes (tags)||
|Layer 5 Dependencies|CartesianFibrations §2.1.1|yes|yes (tags)||
|Layer 5 Dependencies|CartesianFibrations §3.1|yes|yes (tags)||
|Layer 5 Dependencies|CartesianFibrations §3.2|yes|yes (tags)||
|§6.1.1|CartesianFibrations §3.2.11|yes|yes (read)||
|§6.1.1|CartesianFibrations §1.2.3|yes|yes (read)||
|§6.1.1|CartesianFibrations §3.2.7|yes|yes (tags)||
|§6.1.2|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|§6.1.3|Straightening §5.7.3|yes|yes (read)||
|§6.1.3|Straightening §5.7.1|yes|yes (tags)||
|§6.1.3|Straightening §5.7.8|yes|yes (read)||
|§6.1.3|Straightening §4.2.1|yes|yes (tags)||
|§6.1.3|CartesianFibrations §7.3|yes|yes (tags)||
|§6.1.3|Straightening §5.7.4|yes|yes (tags)||
|§6.1.3|Straightening §5.7.9|yes|yes (read)||
|§6.1.3|InfinityCategoryFoundations §5.6|yes|yes (tags)||
|§6.1.3|InfinityCategoryFoundations §11.3|yes|yes (tags)||
|§6.1.4|InfinityCategoryFoundations §11.3.11|yes|yes (read)||
|§6.2|InfinityCategoryFoundations §10.3.9|yes|yes (read)||
|§6.2.1|InfinityCategoryFoundations §10.4.10|yes|yes (read)||
|§6.2.1|InfinityCategoryFoundations §5.6|yes|yes (tags)||
|§6.2.1|InfinityCategoryFoundations §12.1.8|yes|yes (read)||
|§6.2.1|InfinityCategoryFoundations §12.1.9|yes|yes (read)||
|§6.2.1|InfinityCategoryFoundations §11.3.1|yes|yes (tags)||
|§6.2.1|InfinityCategoryFoundations §10.3.9|yes|yes (read)||
|§6.2.1|InfinityCategoryFoundations §11.3.9|yes|yes (tags)||
|§6.2.2|InfinityCategoryFoundations §11.3.8|yes|yes (read)||
|§6.2.3|InfinityCategoryFoundations §7.2.20|yes|yes (tags)||
|§6.2.3|InfinityCategoryFoundations §1.3.15|yes|yes (tags)||
|§6.2.3|InfinityCategoryFoundations §5.6|yes|yes (tags)||
|§6.2.3|InfinityCategoryFoundations §7.1|yes|yes (tags)||
|Layer 6 Dependencies|InfinityCategoryFoundations §1.3.15|yes|yes (tags)||
|Layer 6 Dependencies|InfinityCategoryFoundations §5.6|yes|yes (tags)||
|Layer 6 Dependencies|InfinityCategoryFoundations §7.1|yes|yes (tags)||
|Layer 6 Dependencies|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|Layer 6 Dependencies|InfinityCategoryFoundations §10.3|yes|yes (tags)||
|Layer 6 Dependencies|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|Layer 6 Dependencies|InfinityCategoryFoundations §11.3|yes|yes (tags)||
|Layer 6 Dependencies|InfinityCategoryFoundations §12.1|yes|yes (tags)||
|Layer 6 Dependencies|CartesianFibrations §1.2.3|yes|yes (read)||
|Layer 6 Dependencies|CartesianFibrations §3.2.7|yes|yes (tags)||
|Layer 6 Dependencies|CartesianFibrations §3.2.11|yes|yes (read)||
|Layer 6 Dependencies|CartesianFibrations §7.3|yes|yes (tags)||
|Layer 6 Dependencies|Straightening §4.2.1|yes|yes (tags)||
|Layer 6 Dependencies|Straightening §5.7|yes|yes (tags)||
|§7.1.1|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|§7.1.1|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|§7.1.4|InfinityCategoryFoundations §5.6|yes|yes (tags)||
|§7.1.5|InfinityCategoryFoundations §14.0|yes|yes (tags)||
|§7.1.5|InfinityCategoryFoundations §1.1|yes|yes (tags)||
|§7.1.5|InfinityCategoryFoundations §5.2|yes|yes (tags)||
|Layer 7 Dependencies|InfinityCategoryFoundations §1.1|yes|yes (tags)||
|Layer 7 Dependencies|InfinityCategoryFoundations §5.2|yes|yes (tags)||
|Layer 7 Dependencies|InfinityCategoryFoundations §5.6|yes|yes (tags)||
|Layer 7 Dependencies|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|Layer 7 Dependencies|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|Layer 7 Dependencies|InfinityCategoryFoundations §14.0|yes|yes (tags)||
|§8.1.1|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|§8.1.1|InfinityCategoryFoundations §7.9.4|yes|yes (read)||
|§8.1.2|InfinityCategoryFoundations §7.3|yes|yes (tags)||
|§8.1.2|InfinityCategoryFoundations §12.3|yes|yes (tags)||
|§8.1.2|InfinityCategoryFoundations §7.9.4|yes|yes (read)||
|§8.1.3|InfinityCategoryFoundations §7.7.5|yes|yes (tags)||
|§8.1.3|InfinityCategoryFoundations §8.2.16|yes|yes (read)||
|§8.1.3|InfinityCategoryFoundations §7.9.8|yes|yes (read)||
|§8.1.4|InfinityCategoryFoundations §7.2.13|yes|yes (tags)||
|§8.1.4|InfinityCategoryFoundations §7.9.8|yes|yes (read)||
|§8.1.4|InfinityCategoryFoundations §11.3.15|yes|yes (read)||
|§8.1.5|InfinityCategoryFoundations §8.2.17|yes|yes (tags)||
|§8.2.1|InfinityCategoryFoundations §8.2|yes|yes (tags)||
|§8.2.1|InfinityCategoryFoundations §8.2.10|yes|yes (tags)||
|§8.2.1|InfinityCategoryFoundations §8.2.12|yes|yes (tags)||
|§8.2.1|InfinityCategoryFoundations §8.2.14|yes|yes (tags)||
|§8.2.2|InfinityCategoryFoundations §8.2.31|yes|yes (read)||
|§8.2.3|Straightening §1.4.2|yes|yes (read)||
|§8.2.4|InfinityCategoryFoundations §8.2.31|yes|yes (read)||
|§8.2.4|InfinityCategoryFoundations §14.1.2|yes|yes (tags)||
|§8.2.5|InfinityCategoryFoundations §5.2.3|yes|yes (tags)||
|§8.2.6|InfinityCategoryFoundations §13.3.7|yes|yes (tags)||
|§8.2.7|InfinityCategoryFoundations §14.2.2|yes|yes (read)||
|§8.2.7|InfinityCategoryFoundations §14.2.4|yes|yes (read)||
|§8.2.7|InfinityCategoryFoundations §14.1.8|yes|yes (tags)||
|§8.3.1|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|§8.3.2|Straightening §3.1.1|yes|yes (read)||
|§8.3.2|Straightening §7.0.1|yes|yes (read)||
|Layer 8 Dependencies|InfinityCategoryFoundations §1.3|yes|yes (tags)||
|Layer 8 Dependencies|InfinityCategoryFoundations §5.2.3|yes|yes (tags)||
|Layer 8 Dependencies|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|Layer 8 Dependencies|InfinityCategoryFoundations §7.3|yes|yes (tags)||
|Layer 8 Dependencies|InfinityCategoryFoundations §7.7.5|yes|yes (tags)||
|Layer 8 Dependencies|InfinityCategoryFoundations §7.9|yes|yes (tags)||
|Layer 8 Dependencies|InfinityCategoryFoundations §8.2|yes|yes (tags)||
|Layer 8 Dependencies|InfinityCategoryFoundations §11.3.15|yes|yes (read)||
|Layer 8 Dependencies|InfinityCategoryFoundations §12.3|yes|yes (tags)||
|Layer 8 Dependencies|InfinityCategoryFoundations §13.3.7|yes|yes (tags)||
|Layer 8 Dependencies|InfinityCategoryFoundations Layer 14|yes|yes (layer)||
|Layer 8 Dependencies|Straightening §1.3|yes|yes (tags)||
|Layer 8 Dependencies|Straightening §3.1.1|yes|yes (read)||
|Layer 8 Dependencies|Straightening §7.0.1|yes|yes (read)||
|§9.1.3|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|§9.1.4|InfinityCategoryFoundations §12.1|yes|yes (tags)||
|§9.2.1|InfinityCategoryFoundations §10.4.10|yes|yes (read)||
|§9.2.1|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|§9.2.1|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|Layer 9 Dependencies|InfinityCategoryFoundations §7.2|yes|yes (tags)||
|Layer 9 Dependencies|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|Layer 9 Dependencies|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|Layer 9 Dependencies|InfinityCategoryFoundations §12.1|yes|yes (tags)||
|§10.1.1|CartesianFibrations §1.2.1|yes|yes (tags)||
|§10.1.1|InfinityCategoryFoundations §2.1.13|yes|yes (read)||
|§10.1.1|CartesianFibrations §1.1.3|yes|yes (tags)||
|§10.1.1|CartesianFibrations §4.1.1|yes|yes (tags)||
|§10.1.1|CartesianFibrations §1.2.4|yes|yes (read)||
|§10.1.1|CartesianFibrations §1.3.1|yes|yes (tags)||
|§10.1.1|InfinityCategoryFoundations §10.4.5|yes|yes (tags)||
|§10.1.2|InfinityCategoryFoundations §1.3.13|yes|yes (tags)||
|§10.1.2|CartesianFibrations §1.2.3|yes|yes (read)||
|§10.1.2|CartesianFibrations §3.1.6|yes|yes (read)||
|§10.1.2|CartesianFibrations §1.2.9|yes|yes (tags)||
|§10.1.2|InfinityCategoryFoundations §10.1.9|yes|yes (tags)||
|§10.1.2|InfinityCategoryFoundations §10.4.5|yes|yes (tags)||
|§10.1.3|CartesianFibrations §1.2.3|yes|yes (read)||
|§10.1.3|CartesianFibrations §3.1.9|yes|yes (tags)||
|§10.1.4|InfinityCategoryFoundations §10.3.1|yes|yes (tags)||
|§10.1.4|InfinityCategoryFoundations §2.1.2|yes|yes (tags)||
|§10.1.4|CartesianFibrations §7.4.3|yes|yes (read)||
|§10.1.4|InfinityCategoryFoundations §11.3.12|yes|yes (tags)||
|§10.1.5|CartesianFibrations §1.1.1|yes|yes (read)||
|§10.1.5|CartesianFibrations §7.4.3|yes|yes (read)||
|Layer 10 Dependencies|CartesianFibrations §1.1|yes|yes (tags)||
|Layer 10 Dependencies|CartesianFibrations §1.2|yes|yes (tags)||
|Layer 10 Dependencies|CartesianFibrations §1.3.1|yes|yes (tags)||
|Layer 10 Dependencies|CartesianFibrations §3.1.6|yes|yes (read)||
|Layer 10 Dependencies|CartesianFibrations §3.1.9|yes|yes (tags)||
|Layer 10 Dependencies|CartesianFibrations §7.4.3|yes|yes (read)||
|Layer 10 Dependencies|InfinityCategoryFoundations §1.3.13|yes|yes (tags)||
|Layer 10 Dependencies|InfinityCategoryFoundations §2.1|yes|yes (tags)||
|Layer 10 Dependencies|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|Layer 10 Dependencies|InfinityCategoryFoundations §10.3|yes|yes (tags)||
|Layer 10 Dependencies|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|Layer 10 Dependencies|InfinityCategoryFoundations §11.3|yes|yes (tags)||
|Layer 11|CartesianFibrations §2.2.3|yes|yes (tags)||
|§11.1.1|InfinityCategoryFoundations §8.3.10|yes|yes (tags)||
|§11.1.1|CartesianFibrations §6.1.6|yes|yes (tags)||
|§11.1.1|CartesianFibrations §1.3.12|yes|yes (read)||
|§11.1.1|CartesianFibrations §6.1.7|yes|yes (tags)||
|§11.1.1|CartesianFibrations §7.3.3|yes|yes (tags)||
|§11.1.1|CartesianFibrations §2.3.10|yes|yes (read)||
|§11.1.3|InfinityCategoryFoundations §5.2.3|yes|yes (tags)||
|§11.1.3|CartesianFibrations §6.3.1|yes|yes (read)||
|§11.1.3|CartesianFibrations §6.1.4|yes|yes (read)||
|§11.1.3|CartesianFibrations §6.1.6|yes|yes (tags)||
|§11.1.3|CartesianFibrations §1.1.3|yes|yes (tags)||
|§11.1.3|CartesianFibrations §1.3.9|yes|yes (tags)||
|§11.1.3|InfinityCategoryFoundations §8.3.10|yes|yes (tags)||
|§11.1.4|CartesianFibrations §1.3.3|yes|yes (tags)||
|§11.1.4|CartesianFibrations §2.2.3|yes|yes (tags)||
|Layer 11 Dependencies|CartesianFibrations §1.1.3|yes|yes (tags)||
|Layer 11 Dependencies|CartesianFibrations §1.3.3|yes|yes (tags)||
|Layer 11 Dependencies|CartesianFibrations §1.3.9|yes|yes (tags)||
|Layer 11 Dependencies|CartesianFibrations §1.3.12|yes|yes (read)||
|Layer 11 Dependencies|CartesianFibrations §2.2.3|yes|yes (tags)||
|Layer 11 Dependencies|CartesianFibrations §2.3.10|yes|yes (read)||
|Layer 11 Dependencies|CartesianFibrations §6.1.4|yes|yes (read)||
|Layer 11 Dependencies|CartesianFibrations §6.1.6|yes|yes (tags)||
|Layer 11 Dependencies|CartesianFibrations §6.1.7|yes|yes (tags)||
|Layer 11 Dependencies|CartesianFibrations §6.3.1|yes|yes (read)||
|Layer 11 Dependencies|CartesianFibrations §7.3.3|yes|yes (tags)||
|Layer 11 Dependencies|InfinityCategoryFoundations §5.2.3|yes|yes (tags)||
|Layer 11 Dependencies|InfinityCategoryFoundations §8.3.10|yes|yes (tags)||
|§12.1.2|InfinityCategoryFoundations §8.2|yes|yes (tags)||
|§12.1.2|InfinityCategoryFoundations §2.1.21|yes|yes (tags)||
|§12.1.2|InfinityCategoryFoundations §2.1.19|yes|yes (tags)||
|§12.1.3|InfinityCategoryFoundations §8.2.31|yes|yes (read)||
|§12.1.3|InfinityCategoryFoundations §6.1|yes|yes (tags)||
|§12.1.5|InfinityCategoryFoundations Layer 6|yes|yes (layer)||
|§12.1.5|InfinityCategoryFoundations §6.2.3|yes|yes (tags)||
|§12.1.5|InfinityCategoryFoundations §6.2.10|yes|yes (tags)||
|§12.1.9|InfinityCategoryFoundations §8.2.31|yes|yes (read)||
|Layer 12 Dependencies|InfinityCategoryFoundations §2.1|yes|yes (tags)||
|Layer 12 Dependencies|InfinityCategoryFoundations §6.1|yes|yes (tags)||
|Layer 12 Dependencies|InfinityCategoryFoundations §6.2|yes|yes (tags)||
|Layer 12 Dependencies|InfinityCategoryFoundations §8.2|yes|yes (tags)||
|§13.1.1|InfinityCategoryFoundations §1.3|yes|yes (tags)||
|§13.1.2|InfinityCategoryFoundations §1.3.6|yes|yes (tags)||
|§13.2.1|InfinityCategoryFoundations §1.3.7|yes|yes (tags)||
|§13.2.1|InfinityCategoryFoundations §5.5|yes|yes (tags)||
|§13.2.3|InfinityCategoryFoundations §11.3.15|yes|yes (read)||
|Layer 13 Dependencies|InfinityCategoryFoundations §1.3|yes|yes (tags)||
|Layer 13 Dependencies|InfinityCategoryFoundations §5.5|yes|yes (tags)||
|Layer 13 Dependencies|InfinityCategoryFoundations §11.3.15|yes|yes (read)||
|Scope and ownership|CartesianFibrations §5.2.1|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §1.1|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §1.3|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §1.3.6|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §1.3.7|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §1.3.13|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §1.3.15|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §2.1|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §2.1.2|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §2.1.13|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §2.1.19|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §2.1.21|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §3.3.19|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §5.2|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §5.2.2|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §5.2.3|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §5.5|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §5.6|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §6.1|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §6.2.3|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §6.2.10|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §7.1|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §7.6|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §7.7.5|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §7.9|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §7.9.1|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §7.9.8|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §8.2|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §8.2.10|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §8.2.31|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §8.3.10|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §10.1|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §10.3|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §10.3.1|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §10.3.9|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §10.4|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §10.4.9|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §10.4.10|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §10.5|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §11.2|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §11.3.1|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §11.3.8|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §11.3.9|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §11.3.11|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §11.3.12|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §11.3.15|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §12.1|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §12.3|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §12.1.8|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §12.1.9|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §13.1|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §13.3.7|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations Layer 14|yes|yes (layer)||
|Supplier contracts|InfinityCategoryFoundations §14.0|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §14.1.2|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §14.1.8|yes|yes (tags)||
|Supplier contracts|InfinityCategoryFoundations §14.2.2|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §14.2.4|yes|yes (read)||
|Supplier contracts|InfinityCategoryFoundations §14.3.6|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §1.1.1|yes|yes (read)||
|Supplier contracts|CartesianFibrations §1.1.3|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §1.1.4|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §1.2.1|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §1.2.3|yes|yes (read)||
|Supplier contracts|CartesianFibrations §1.2.4|yes|yes (read)||
|Supplier contracts|CartesianFibrations §1.2.7|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §1.2.9|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §1.2.12|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §1.3.1|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §1.3.3|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §1.3.9|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §1.3.12|yes|yes (read)||
|Supplier contracts|CartesianFibrations §2.1.1|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §2.2.3|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §2.3|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §3.1.3|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §3.1.6|yes|yes (read)||
|Supplier contracts|CartesianFibrations §3.1.8|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §3.1.9|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §3.2.1|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §3.2.7|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §3.2.10|yes|yes (read)||
|Supplier contracts|CartesianFibrations §3.2.11|yes|yes (read)||
|Supplier contracts|CartesianFibrations §3.2.15|yes|yes (read)||
|Supplier contracts|CartesianFibrations §6.1.4|yes|yes (read)||
|Supplier contracts|CartesianFibrations §6.1.6|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §6.1.7|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §6.3.1|yes|yes (read)||
|Supplier contracts|CartesianFibrations §7.3|yes|yes (tags)||
|Supplier contracts|CartesianFibrations §7.4.3|yes|yes (read)||
|Supplier contracts|Straightening §1.4.2|yes|yes (read)||
|Supplier contracts|Straightening §3.1|yes|yes (tags)||
|Supplier contracts|Straightening §4.2.1|yes|yes (tags)||
|Supplier contracts|Straightening §5.7.1|yes|yes (tags)||
|Supplier contracts|Straightening §5.7.3|yes|yes (read)||
|Supplier contracts|Straightening §5.7.4|yes|yes (tags)||
|Supplier contracts|Straightening §5.7.8|yes|yes (read)||
|Supplier contracts|Straightening §5.7.9|yes|yes (read)||
|Supplier contracts|Straightening §7.0.1|yes|yes (read)||
|§4.4.1|ModelCategoryTheory, Part KanQuillen §2.2.2|yes|yes (read)||
|§4.4.1|ModelCategoryTheory, Part KanQuillen §2.2.3|yes|yes (read)||
|§8.1.4|ModelCategoryTheory, Part KanQuillen §2.2.2|yes|yes (read)||
|§8.1.4|ModelCategoryTheory, Part KanQuillen §2.2.3|yes|yes (read)||

## Dependency check

The direction check on the README, with the merge order as it stands (this roadmap is the line after
PresentableNCategories), prints:

    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD and no CYCLE line. The suppliers that are roadmaps (InfinityCategoryFoundations, CartesianFibrations,
Straightening; Part KanQuillen of ModelCategoryTheory) are new folders of two open pull requests of another author,
which the rule on suppliers allows; ModelCategoryTheory itself is on main. `additions.json` is empty and the package
changes nothing outside its folder; the one statement that belongs to a supplier (§12.1.5) is stated here with a
sentence naming its home, which is the rule for a supplier that is still a pull request. No `gap:` and no "must
provide" anywhere.

## Verified sound

- `Suggested.lean`: 36 declarations read (21 definitions, 15 theorems), each elaborated type compared with its
  README statement; nothing changed.
- README: 98 labelled targets read, every line; 25 Check blocks (28 bullets) and 13 Examples blocks recomputed, all
  true; none is vacuous in the sense of holding for the wrong object too (each names the wrong variant it excludes:
  `⌊−⌋` against `⌈−⌉`, `W′` against `W`, the non-replete `{a}`, the coslice against the slice, `ExactPairing` in the
  other order).
- Locators: 262 Kerodon citations (kind, number and tag; 250 distinct statements) in the README and 18 in the Lean docstrings matched
  against the source text, all correct; 10 HTT citations matched with their printed pages (343, 350, 360, 365, 367,
  368 and 340), all correct. About 70 Kerodon statements and the 10 of HTT read at the locator and compared with the
  README's hypotheses: no hypothesis dropped, and five slips of the source not copied (Source issues).
- Supplier citations: 402 rows above (about 175 distinct sections), all found with their tags; 37 statements read.
- Library names: the backticked Mathlib and Tau Ceti names (about 130) of the README all exist at the pins; about 30
  opened and compared with what the README says of them (`homEquiv₁`, `homEquiv₂`, `LeftLift.IsAbsKan.adjunction`,
  `LeftExtension.IsAbsKan.adjunction`, `isAbsoluteLeftKan`, `isAbsoluteLeftKanLift`, `mkOfAdjointifyCounit` (keeps
  the unit), `MonoidalSingleObj` (composition is the tensor product in the same order), `SSet.IsLocalization`,
  `functorsInverting`, `IsLocalization.comp_iff` (target a quasicategory, as §8.1.3 (5) says),
  `fullyFaithfulMapHomotopyCategoryPreApp`, `mappingSpace.comp`, `rightMappingSpace.postcomp`, `IsFullyFaithful`,
  `IsWeakHomotopyEquivalence`, `IsWeaklyContractible`, `SSet.Nonsingular` and its instances, `lastVertex`,
  `standardCellSphereToOrderedSimplexBoundary`, `not_contractibleSpace_sphere`).
- Ownership: no roadmap on main, open pull request or board package declares a `Suggested.lean` name of this file;
  the HTT-based AdjunctionsAndLocalizations (open pull request) is a second plan of the subject on other foundations,
  as the README says; the overlap with GeneralizedCohomology §2.11 is described correctly by the README (its three
  quoted phrases are in §2.11 on main, unchanged by the open revision of that roadmap) and is left to the humans below.
- Policy: no pull-request number, process word, machine path, `set_option`, `lemma`, algorithm or source line number in
  the README or the Lean file; every target has a locator or says that the sources have no numbered statement (§6.2.1,
  §8.3.2, §12.1.5).

## Not verifiable

- The README of PresentableNCategories (see Questions for the author): not in the checkout.
- The supplier sections marked "tags" (about 140 distinct): existence, subject and tag checked, the
  text not read against the use.
- Elaboration: I ran no Lean; the elaborated types I read are those the worker recorded for this head.
- The claim of the Layer 1 preamble that Mathlib's `Bicategory.Adjunction.comp` covers Kerodon, Constr. 6.1.5.1 to
  Cor. 6.1.5.9: the declaration exists, the nine source statements were not compared one by one.

## Copyright, licences and scope

Wording. Mechanical comparison of the whole README and Lean file with the two source texts: the README shares 67
runs of nine or more consecutive words with Kerodon, the longest 17 words (the defining clause of a weak right dual,
§1.4.2, at Kerodon line 51403), the next 14; with HTT 5 runs, the longest 10; the Lean file 2 runs of 9 words. Every
run is a defining clause or an "if and only if" formula that can be said in one way. By hand, about 70 statements and
8 routes were set beside the source (among them §1.3.3, §4.1.3, §4.2.3, §7.1.2, §9.2.4, §9.2.5, §10.1.2, §11.1.4): the
statements are restated in Mathlib's notation and the roadmap's labels; the routes marked "(Kerodon's)" name the
steps of the source's proof in compressed form with the roadmap's own supplier citations, and none follows the
source's sentences. No table, figure, list of exercises or numerical data is taken over. No finding.

Arrangement. Kerodon carries 250 of the 260 distinct source statements cited (HTT the other 10). Set beside its table of contents (chapter 6):
Layer 1 ↔ §6.1 (§1.1 ↔ 6.1.1–6.1.2, §1.2 ↔ 6.1.3, §1.3 ↔ 6.1.4, §1.4 ↔ 6.1.6; 6.1.5 left to Mathlib); Layers 2 and 3
↔ 6.2.1; Layer 4 ↔ 6.2.2; Layer 5 ↔ 6.2.5; Layer 6 ↔ 6.2.6 and, for its §6.2, two remarks of 6.2.1 with HTT §5.2.2
and §5.2.6; Layer 7 ↔ 6.2.7; Layer 8 ↔ 6.3.1, 6.3.2 and Prop. 6.3.4.6; Layer 9 ↔ 6.3.3 and 6.2.3; Layer 10 ↔ 6.2.4;
Layer 11 ↔ 6.3.4; Layer 12 ↔ 6.3.5; Layer 13 ↔ 6.3.6. This is not a one-to-one map in the source's order: 6.2.1 is
split, 6.3.1 and 6.3.2 are merged, 6.2.3 and 6.2.4 stand after 6.3.3 (because the classification of §9.2 uses
reflective localizations, and §10 uses §9.2.4), the space of adjoints (§6.2.1–§6.2.3) is the roadmap's own, and what
Mathlib and Tau Ceti have is cited, not planned. Where a layer does coincide with one subsection (Layers 5, 7, 11, 12,
13) it is one theorem with the steps of its proof, and the order of the runs is forced: §6.1.1 needs §5.1.2; §12.1.1
needs §11.1.2; §13.1.1 needs §12.1.4, §12.1.8, §12.1.9. I do not raise it as a finding; the facts are below for the
humans, with the fact that the family's index defines this Part as Kerodon's chapter 6.

Source independence: 75 statements and 8 routes compared by hand and the whole text mechanically with 2 sources, none copied (longest shared run 17 words, a definition); largest share Kerodon, 250 of 260 locators; contents compared with Kerodon chapter 6: parallel to its subsections in ten of thirteen layers, independent in order (two subsections moved, one split, two merged) and in what it adds (§6.2) and leaves to the libraries.

Research link: the roadmap plans Lurie's theory of adjunctions and localizations of ∞-categories (Lurie, Higher Topos Theory, 2009, §5.2; Lurie, Kerodon, chapter 6), which the README names as the base of presentable ∞-categories and cofinality (Kerodon, Cor. 7.2.1.11) and which GeneralizedCohomology §2.11 and EnhancedDerivedSheaves on main use; rests on the README and on both sources as read.

## Source issues

- **Misprint** in Kerodon at Lemma 6.2.4.1 (tag 05Z1), printed page 1366: the source says the full subcategory is reflective in the ∞-category called E; it should be the ambient ∞-category C of the statement; affects nothing.
- **Misprint** in Kerodon at the proof of Lemma 6.2.4.1, printed page 1366: the source says that the morphisms into objects of the subcategory are chosen by condition (0); it should be condition (3); affects nothing.
- **Misprint** in Kerodon at Corollary 6.2.6.6 (tag 02KD), printed page 1378: the source says the induced functor is one of coslice ∞-categories; it should be of slice ∞-categories, as its formula shows, and the coslice form is false; affects nothing.
- **Misprint** in Kerodon at Remark 6.2.4.7 (tag 05Z8), printed page 1370: the source says it is in the situation of Proposition 6.2.4.3 and factors a morphism called u; it should be Proposition 6.2.4.5 and the morphism w; affects nothing.
- **Misprint** in Kerodon at Example 6.2.2.12 (tag 05Q6), printed page 1354: the source says the truncated spaces form a reflective subcategory of an ∞-category called C; it should be of the ∞-category of spaces; affects nothing.
- **Gap** in Kerodon at Example 6.2.2.9 (tag 02F9), printed page 1353: the source says a morphism out of an object of the subcategory is a reflection exactly when it is an isomorphism; it should also ask that the target lie in the subcategory, which matters when it is not replete; affects a stated result.

## For the human reviewers

- Scope: the family's index (open pull request adding the InfinityCategoryTheory family) defines this Part as "Kerodon, chapter 6"; 250 of the README's 260 distinct source locators are Kerodon's, and ten of thirteen layers have the scope of one subsection of that chapter.
- Scope: GeneralizedCohomology §2.11 on main plans adjunctions by the mapping-space pairing with their contractible space of choices, and HTT Prop. 5.2.7.12; §6.2.2 and §9.1.3 here are the same theorems, kept as "variants" (README, "Boundary with GeneralizedCohomology §2.11").
- Scope: two open pull requests each add folders named InfinityCategoryFoundations, CartesianFibrations and Straightening; this README's citations match the Kerodon-based ones (sections and tags), and its text does not say which.
- Scope: the folder name AdjointFunctorsAndLocalizations differs from the name the family's three Parts and index use for it, AdjunctionsAndLocalizations, which the other open family uses for its own roadmap (C01).
- Licence: both sources are read from their author's pages (kerodon.net PDF of 25 June 2026; the author's revised PDF of Higher Topos Theory); Kerodon is an unpublished online text, cited by number and stable tag.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9194eb8e1a1bd2cd533d91fa7da1aef6340df2aa", "job": "RT-AdjointFunctorsAndLocalizations~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
