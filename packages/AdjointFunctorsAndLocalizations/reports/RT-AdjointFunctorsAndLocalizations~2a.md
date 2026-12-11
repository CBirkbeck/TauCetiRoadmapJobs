<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31424#issuecomment-7636565285 -->
Red team round 2 pass a (claude) of 020b5a1

Verdict: accepted

**Source independence:** 77 passages compared with 2 sources (67 of Kerodon, 10 of HTT), none copied; the longest shared runs are hypotheses and definitions written in symbols (at most about 12 consecutive English words, the definition of a weak right dual, §1.4.2); largest share Kerodon, 269 of 279 distinct numbered locators; contents compared with Kerodon chapter 6: not one to one (thirteen layers against nineteen sections, two sections moved behind the localization layer by §9.2.2 → §9.1.3 and §10.1.1 → §9.2.4, one split, two pairs merged, 6.1.5 left to Mathlib), unchanged since round 1.

**Research link:** Layers 2–6 are the adjunction theory of Lurie, Higher Topos Theory (2009), §5.2, in the unit and counit form of Lurie's Kerodon, chapter 6; Layers 8–13 are Kerodon's localization theory, which Kerodon chapters 7 and 8 use for cofinality and the Yoneda embedding. Rests on the README's "Downstream consumers" and on both sources as read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; no finding, no small correction, two format notes, none blocking. Every finding and remark of round 1 is
repaired at this head, and no repair introduced an error. The second full pass (40 declarations, 98 targets, 25 blocks
of Checks) found nothing false, unowned or overclaimed.

Source independence: 77 passages compared with 2 sources (67 of Kerodon, 10 of HTT), none copied; the longest shared runs are hypotheses and definitions written in symbols (at most about 12 consecutive English words, the definition of a weak right dual, §1.4.2); largest share Kerodon, 269 of 279 distinct numbered locators; contents compared with Kerodon chapter 6: not one to one (thirteen layers against nineteen sections, two sections moved behind the localization layer by §9.2.2 → §9.1.3 and §10.1.1 → §9.2.4, one split, two pairs merged, 6.1.5 left to Mathlib), unchanged since round 1.

Research link: Layers 2–6 are the adjunction theory of Lurie, Higher Topos Theory (2009), §5.2, in the unit and counit form of Lurie's Kerodon, chapter 6; Layers 8–13 are Kerodon's localization theory, which Kerodon chapters 7 and 8 use for cofinality and the Yoneda embedding. Rests on the README's "Downstream consumers" and on both sources as read.

## Round 1: each earlier remark at this head

**1a/F01 = 1b/F01 (P2), planned Parts given a consumer's role — repaired.** "Downstream consumers" now reads "The
planned Part LimitsAndKanExtensions of the family index would use adjunctions (Layers 2, 3, 6) …", "The planned Part
YonedaEmbedding of the family index would use the theorem on short morphisms …", "The planned Part
AccessibleAndPresentable of the family index would use …" (lines 1814–1821); the bullet that gave six unplanned Parts a
consumer's role is gone. "Scope and ownership" says "Boundaries with the planned later Parts of the family index, none
of which is consumed here" (line 1872) and "Further subjects lie outside this roadmap, and no section here states
them" (line 1882). The same wording stands in the Summary ("The family's index plans two later Parts on top of it",
line 39) and in the introductions of Layers 7, 10 and 12 ("the planned Part … would use"). I compared each of the
three "It plans …" sentences with the family index at the head of the pull request that adds the family: chapters 7,
8 and 9 of Kerodon are assigned there to LimitsAndKanExtensions, YonedaEmbedding and AccessibleAndPresentable, all
marked "planned", with the subjects the README names. None of the ten roadmap names the round-1 finding listed occurs any longer in the README or the Lean file, and every
mention of LimitsAndKanExtensions, YonedaEmbedding and AccessibleAndPresentable in the text is "plans", "planned …
would use" or "would consume" (the References name the boundary with Part YonedaEmbedding).

**1a/C01, docstring locator — repaired.** The docstring of `isLocalization_invertedEdges_of_fullyFaithful_rightAdjoint`
reads "9.1.3 (Kerodon, Prop. 6.3.3.7, (1) ⇒ (2), with Prop. 6.3.3.3; HTT, Prop. 5.2.7.12)". Prop. 6.3.3.7 (Kerodon line
53767) is the equivalence, its proof of (1) ⇒ (2) localizes at the morphisms inverted by `F`, and Prop. 6.3.3.3 (line
53730) is the passage to `W_F`; HTT Prop. 5.2.7.12 (HTT line 17500, printed p. 368) is the same statement for a
localization functor `L`.

**1a/C02 = 1b/C01, the family's name for this Part — repaired.** Lines 1844–1848: "The index of the
InfinityCategoryTheory family and its Parts … refer to this roadmap as the planned fourth Part
AdjunctionsAndLocalizations (Kerodon, chapter 6); the roadmap of that name in the HTT-based family, below, is a
different text. Under that name Part CartesianFibrations assigns to this roadmap the statement that locally cartesian
edges of a cocartesian fibration are cartesian". Checked: the index's item 4 is "AdjunctionsAndLocalizations (planned;
Kerodon, chapter 6)", and Part CartesianFibrations names Lemma 6.2.5.6 (tag 05Q8) as not used there.

**1a/C03, repleteness resting on a later section — repaired.** §2.1.2 now says "this is proved in §2.2.2 (1), after
the comparison with `h₂QCat`" (line 352), and §2.2.2 (1) states the invariance: "if `η` is a unit for `F` and `G` and
`α : F → F′`, `β : G → G′` are isomorphisms …, the composite of `η` with `β ∗ α` is a unit for `F′` and `G′`" (lines
392–395), with §1.1.1 added to its *Needs*. Recomputed on `N(Bℤ/2)`, `F = G = id`, `η = id`, `α = z` the nontrivial
central element, `β = id`: the new unit is `z`, with counit `z⁻¹`, and both triangle composites are `z⁻¹ z = 1`. §5.1.2
and §6.2.3 cite §2.2.2 (1) and list §2.2.2. No cycle: §2.2.2 needs §2.1.2 only for the definitions.

**1a/C04, the theorem on short morphisms absent from the Lean file — repaired** by stating it:
`innerAnodyneExtensions_shortSubcomplex_ι`, with `sliceEdge`, `IsShortMorphismClass` and `shortSubcomplex`. These four
are new text and were reviewed as such (rows 25–28 of the first table, §7.1.1–§7.1.5 of the second). The definition is
Def. 6.2.7.4 (Kerodon line 52754) with (3) in the form of Rem. 6.2.7.9 (line 52805); that form is the definition of an
optimal factorization unwound (a vertex of the slice is a morphism into `Z`, an edge of the slice a 2-simplex with
that last vertex), so it needs none of (1), (2), (4). `shortSubcomplex S` is the supremum of the subcomplexes whose
edges lie in `S`: a simplex `σ` lies in it exactly when the subcomplex it generates has its edges in `S`, and those
edges are the `σ(i) → σ(j)`, `i ≤ j`, which is Notation 6.2.7.6 (line 52779).

**1a/N01 — repaired.** `leftAdjointFunctors` and `rightAdjointFunctors` stand under the Layer 2 heading (lines 114–122).

**1b/C02, neighbours described as consumers — repaired.** Lines 1825–1833 call EnhancedDerivedSheaves,
LocalizationOfDGCategories and PresentableNCategories neighbours and say that each "names no section here" or takes
its statements elsewhere. Checked: EnhancedDerivedSheaves §E0.3 on main names BordismFormalGroups F6.5 as its supplier;
LocalizationOfDGCategories at its open head cites "Part AdjunctionsAndLocalizations §2.4", "only in Scope and
ownership, to draw the boundary".

**1b/C03, locators of §6.2.2 — repaired.** "no numbered statement in the sources; Kerodon, Warning 6.2.1.20, tag
02F4, and HTT, Rem. 5.2.2.2, p. 340, assert it informally, and the proof is the route through §6.2.1 below" (lines
940–942), and the same in the docstring. Warning 6.2.1.20 (Kerodon line 51666) and Rem. 5.2.2.2 (HTT line 16146,
printed p. 340) say what the README attributes to them.

**1b/C04, §4.4.1 — repaired.** "Part InfinityCategoryFoundations §7.2.13, tag 01DA, whose form on vertices is Tau Ceti
`SSet.coreHomEquiv`" (lines 685–686); that section states `Fun(X, C^≃) ≅ Fun(X, C)^≃` for a Kan complex `X` and names
`SSet.coreHomEquiv` for the vertices.

**1b/N01, 1b/N02 — repaired.** §12.1.2 introduces `G`, `H`, `H′`, `G′` and concludes at `H′(W₀) ∪ G′(W₁)`, as Prop.
6.3.5.3 (Kerodon lines 54073–54123). The Check of §5.1.3 reads "the poset `{a, 0, 1}` with `0 ≤ 1` and `a ≤ 1`, `a`
and `0` incomparable".

## N01 — Several Checks use a section that their target's *Needs* line does not list

A reader who builds in the order of the *Needs* lines meets a Check that cannot yet be evaluated. The Check of §6.1.4
uses §3.1.1 and the Check of §2.2.1; the Checks of §8.2.2 and of §9.1.1 use §8.1.4; the Check of §2.2.1 uses Part
InfinityCategoryFoundations §7.9.3 and `Pseudofunctor.adjunctionEquiv`; the Check of §13.1.1 uses §8.2.2. None creates
a cycle. Would be clearer with "(§8.1.4, used by the Check only)" on those lines.

## N02 — In the route of §2.3.1 the counit component is called a right inverse where (Z1) makes it a left inverse

(Z1) at `X` gives `ε_{F X} ∘ F(η_X) ≃ id`, so `ε_{F X}` is a left homotopy inverse of `F(η_X)` in Kerodon's usage (the
proof of Prop. 6.2.1.13, Kerodon lines 51583–51586, cites Rem. 1.4.6.3 for this). The conclusion is unaffected, `F(η_X)`
being an isomorphism. "is inverse to the isomorphism `F(η_X)`" would avoid the side.

## Headline theorems and padding

Headlines named by the README (line 54): §2.2.1, §6.2.2, §6.2.3, §9.1.3, §9.2.5, §4.2.4, §5.1.3, §7.1.5, §11.1.4,
§13.2.4. Each is stated in `Suggested.lean` (16 theorems). The module docstring names the three clauses not stated
and why (the relative join of §5.1.3 has no carrier at the pins; the counit forms of §6.2.2 are the unit forms for the
opposites; the trivial Kan fibrations of §6.2.3 are the route). One-tactic probe, read against the definitions and the
pinned libraries: no theorem follows from a pinned lemma or by unfolding. The nearest are the third conjunct of
`rightAdjointsWithUnit_contractible` (nonempty exactly when a right adjoint exists), which is close to the definition
but is one clause of the headline, and `isLocalization_invertedEdges_of_fullyFaithful_rightAdjoint`, which needs Prop.
6.3.3.3 (not at the pins). The 24 definitions each serve a stated theorem; none has a `sorry` body. No `lemma`, no
`set_option`, no `#check`, no `example`, no `variable`.

## The pass: `Suggested.lean`

The file has no `variable` or `include` line, so every binder is in the declaration's own signature. I did not
elaborate anything (this pass runs no Lean); I compared the elaborated types the worker produced for all 40
declarations with the file and with the README: they agree, and no declaration lost a hypothesis.

| # | declaration | context (binders, instances) | instances tried and values | result |
|---|---|---|---|---|
| 1 | `CompatibleUpToHomotopy` | `C D : SSet.{u}`, no instance | faces: `δ₁ η = id`, `δ₀ η = F ≫ G`; `δ₁ ε = G ≫ F`, `δ₀ ε = id`; (Z1) `δ₂ = (ihom C).map F η` (postcomposition, `Fη`), `δ₀ = (pre F).app D ε` (`εF`), `δ₁` degenerate at `F`; (Z2) `δ₂ = ηG`, `δ₀ = Gε`. `ℤ ⊆ ℝ`: `η_x : x ≤ ⌈x⌉`, `ε = id`; `C = D = ∅`: `Fun(∅, ∅) = Δ[0]`, holds | = §2.1.1 |
| 2 | `IsAdjunctionUnit` | same | `Δ[0] → Δ[1]` at `1`, `G` constant, `η = id`: no `ε` (needs an edge `1 → 0`) | = §2.1.2 |
| 3 | `IsLeftAdjointTo` | same | `N(⌈−⌉)`, `N(ι)`: true; `N(⌊−⌋)`, `N(ι)`: false (`1/2 ≰ 0`) | = §2.1.2 |
| 4, 5 | `HasRightAdjoint`, `HasLeftAdjoint` | same | `{1} : Δ[0] → Δ[1]`: no right adjoint (`1` not initial), left adjoint the projection | = §2.1.2 |
| 6, 7 | `leftAdjointFunctors`, `rightAdjointFunctors` | `C D`, explicit | full subcomplex on the vertices `v` with `HasRightAdjoint (ihomObj₀Equiv v)` | = `LFun`, `RFun` |
| 8 | `twoMorphismOfEdge` | `X Y : QCat.{u}`, `f g : X ⟶ Y` | degenerate edge at `f` ↦ identity 2-morphism | carrier of `[α]` |
| 9 | `compatibleUpToHomotopy_iff_exists_adjunction` | `C D : QCat`, `η`, `ε` edges between the vertices | `ℤ ⊆ ℝ`: both sides true; `K(ℤ, 2)` and a point with `η = id`: left side false (no `ε` exists, §2.3.2 Check), right side false (an adjunction in `h₂QCat` would make the point's inclusion an equivalence) | true, = §2.2.1 |
| 10 | `hasRightAdjoint_iff_isLeftAdjoint` | `C D : QCat` | `{1} : Δ[0] → Δ[1]`: both false; identity: both true | true |
| 11 | `precompMappingSpace` | `[X.Quasicategory]`, `u : Edge x y`, `z` | source `Hom(y, z)`, target `Hom(x, z)`; `lift (const u) 𝟙` lands in `Hom(x, y) ⊗ Hom(y, z)` | direction right |
| 12, 13 | `IsLocalEquivalence`, `IsColocalEquivalence` | `[X.Quasicategory]`, `P` | `ℤ ⊆ ℝ`, `1/2 ≤ 1`: local (`⌈1/2⌉ = ⌈1⌉`), not colocal (`⌊1/2⌋ ≠ ⌊1⌋`); `P` everything: local equivalences are the isomorphisms | two variances distinct |
| 14, 15 | `IsReflective`, `IsCoreflective` | same | `ℤ ⊆ ℝ`: both; `ℚ ⊆ ℝ`: neither; `P` empty and `X` nonempty: false; `X = ∅`: true; `{a} ⊆` contractible groupoid on `a, b`: true through `b → a` | target condition `P y` present |
| 16, 17 | `hasLeftAdjoint_ι_iff_isReflective`, `hasRightAdjoint_ι_iff_isCoreflective` | `[C.Quasicategory]`, `P` | the five instances of 14, 15: `∅ → C` has a left adjoint only for `C = ∅`; non-replete `{a}`: inclusion an equivalence, both sides true; `{1} ⊆ N([1])`: left adjoint constant, reflective; `{1}` not coreflective and the inclusion `{1}` has no right adjoint | true at non-replete `P` too |
| 18 | `isLeftAdjointTo_iff_exists_bicartesianFibration` | `[C.Quasicategory] [D.Quasicategory]` | `C = D = ∅`: `M = ∅`; `id_{Δ[0]}`: `M = Δ[1]`; `{1} : Δ[0] → Δ[1]` with the projection: left false; right false (transports `T ⊣ T′` with `T ≅ {1}` impossible); (2) ⇒ (1) with `i₀`, `i₁` only equivalences: `F ≅ i₁⁻¹ T i₀`, `G ≅ i₀⁻¹ T′ i₁` | true |
| 19 | `commaEdge` | `i : A ⟶ B`, `b`, `p` | edge of `B` out of `b` (coslice, `Δ[0] ⋆ Δ[0] ≅ Δ[1]`, first factor at `b`) | direction right |
| 20, 21 | `rightAdjointsWithUnit`, `leftAdjointsWithUnit` | `C D : SSet` | comma of `(pre F).app C : Fun(D, C) → Fun(C, C)` under `id_C`, resp. of `(ihom C).map G : Fun(C, D) → Fun(C, C)` | = `A_F^{unit}`, units in `B_G` |
| 22, 23 | `rightAdjointsWithUnit_contractible`, `leftAdjointsWithUnit_contractible` | quasicategories | `{1} : Δ[0] → Δ[1]`: `A_F` a point, not a unit, so the subcomplex is empty: Kan, empty, `HasRightAdjoint` false; `id` on `N(Bℤ/2)`: pairs `(G, η)`, morphism spaces fibers of an equivalence, contractible; the pinned `IsWeaklyContractible` fails for `∅`, so the disjunction is needed and present | true |
| 24 | `exists_homotopyEquiv_core_leftAdjointFunctors` | quasicategories | `C = D = N(Bℤ/2)`: both cores the components of the equivalences, `φ = ` inverse; `C = Δ[0]`, `D = Δ[1]`: `LFun = {0}`, `RFun = {`projection`}`, points | true |
| 25 | `sliceEdge` | `C : SSet`, `z` | `C = Δ[1]`, `z = 1`: vertices ↦ `0 → 1`, `1 → 1`; the pinned slice of `p : K → C` is maps `X ⋆ K → C` extending `p`, so the edge runs into `z` | direction right |
| 26 | `IsShortMorphismClass` | `[C.Quasicategory]`, `S` | `Δ[2]`, `S` = identities, `01`, `12`: (1) ✓; (2) on the five 2-simplices with `δ₁, δ₀ ∈ S` gives `δ₂ ∈ {id, 01, 12}` ✓; (3) over `2`: reflection of `0 → 2` is `0 → 1` (`pt → pt` on both `S`-objects) ✓; (4) `02` long edge of `(0, 1, 2)`, identities with `n = 0` ✓. `S` = identities, `01`, `02`: (4) fails at `12`. `S` all: holds. `[n]` with `i → i + 1`: holds | = Def. 6.2.7.4 |
| 27 | `shortSubcomplex` | `S`, no instance | `Δ[2]`, `S` all: `Δ[2]` (not `∂Δ[2]`); `S` = identities, `01`, `12`: the spine; a vertex whose identity is not in `S` is excluded, as in Notation 6.2.7.6 for `i = j` | = `C^short` |
| 28 | `innerAnodyneExtensions_shortSubcomplex_ι` | `[C.Quasicategory]`, `hS` | the classes of row 26: `Λ[2, 1] ⊆ Δ[2]`, identity, spine of `Δ[n]`; the non-class `{id, 01, 02}` would give `Λ[2, 0] ⊆ Δ[2]`, excluded by (4) | true |
| 29 | `invertedEdges` | `F : C ⟶ D` | `Δ[1] → Δ[0]`: all edges | = `W_F` |
| 30 | `exists_fullyFaithful_rightAdjoint_iff` | quasicategories | `N([1]) → Δ[0]`: adjoint `1`, fully faithful; localization at all edges; `{z < x, z < y} → Δ[1]`: localization, no right adjoint, both sides false; `id`: both true | true |
| 31 | `isLocalization_invertedEdges_of_fullyFaithful_rightAdjoint` | `hFG`, `hG` | `N(⌈−⌉) : N(ℝ) → N(ℤ)`: `W_F = {x ≤ y : ⌈x⌉ = ⌈y⌉}` | true |
| 32 | `exists_fullyFaithful_leftAdjoint_iff` | quasicategories | `N([1]) → Δ[0]` with left adjoint `0`; binder order `IsLeftAdjointTo G F` | true |
| 33 | `IsLocalObject` | `[X.Quasicategory]`, `W` | `ℝ`, `W` by ceilings: local objects `ℤ`; `N([1])`, all edges: `{1}` | = Def. 6.2.3.1 |
| 34 | `IsLocalizing` | same | `ℝ`: `W` by ceilings localizing; `W′` by floors satisfies (1), (2), has no local object | (3) present |
| 35 | `isLocalizing_tfae` | same | `N([1])`: `W` all edges: all four true; `W` identities: all four true (local objects everything); `W = {id₀}`: all four false; `X = ∅`: all true | true |
| 36 | `fiberMap` | `sq : F ≫ U' = U ≫ F'` | lands in the fiber over `F'(c)` | real body |
| 37 | `isLocalization_of_fiberwise` | `[CoCartesianFibration U] [CoCartesianFibration U']`, simplicial sets | `C = C′`, `F′ = id`, `W = ∅`: `W⁺ = ∅` and the union is `W⁻`, which is Prop. 6.3.4.2; `U = id`, `U′ = id`, fibers points with `W′ c = ∅`: `W⁺ = W`, the hypothesis | = Thm 6.3.4.1 |
| 38 | `IsUniversallyLocalizing` | `f : X ⟶ S` | `Δ[n] → Δ[0]`: yes; `∂Δ[2] → Δ[0]`: no (not a weak equivalence); isomorphisms: yes | = Def. 6.3.5.1 |
| 39, 40 | `exists_isUniversallyLocalizing_nerve`, `…_of_finite` | `S : SSet.{u}`, `A : Type u`; `[S.Finite]` | `S = ∅`: `A` empty; `S = Δ[n]`: `A = [n]`; circle: finite poset after resolution; neither statement implies the other | true |

## The pass: README targets

One row per labelled statement (98), with its Checks and the layer's examples. "Source" means the statement was put
beside the source at the locator and its hypotheses agree; a computed instance is given wherever the statement admits a
small one.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, direction | `ℤ ⊆ ℝ` | `⌈−⌉ ⊣ ι ⊣ ⌊−⌋`; reflection of `1/2` is `1`, coreflection `0` | true | none |
| Conventions, localization | `{z < x, z < y} → Δ[1]` | nerve is `Λ[2, 0]`; collapsing `z → y` (distinct endpoints) gives `Δ[1]`; no greatest element, so no right adjoint (a right adjoint preserves the final object `1`) | true | none |
| Conventions, duals | endofunctors of `Type`, `A = Bool` | `ExactPairing Y X` has `coev : 𝟙 → Y ⊗ X`, `ev : X ⊗ Y → 𝟙`; `(Bool → Unit ⊔ Unit)` has 4 elements, `(Bool → Unit) ⊔ (Bool → Unit)` has 2 | true | none |
| §1.1.1 | `Cat`, `ℤ ⊆ ℝ` | `η ≫ f ◁ β` typed `𝟙 ⟶ f ≫ g′` | true | none |
| §1.1.2 | `T = D`, `c = g`, `d = 𝟙` | both counits are the preimage of `(λ_ g).inv`, typed `g ⟶ 𝟙 ≫ g` | true; source | none |
| §1.1.3 | 2-cell dual | (1) in the dual reads `(d′ ⟶ c′ ≫ g) → (d′ ≫ f ⟶ c′)`, the stated map; (2) `g ◁ γ`, associator, `ε ▷ d` typed | true | none |
| §1.2.1 and Example | `g′(n) = n + 1` on `ℤ → ℝ` | `x ≤ ⌈x⌉ + 1` holds; `1/2 ≤ g′(0)` but `⌈1/2⌉ = 1 ≰ 0`; `β : ι ≤ g′` not invertible | true | none |
| §1.2.2 | `β : f → f′` | conjugate `f′ᴿ → fᴿ`, so the functor lands in `RHom(D, C)ᵒᵖ` | variance right | none |
| §1.3.1 and Check | `{1} ⊆ [1]`, `{0} ⊆ [1]` | unit `0 ≤ 1` not invertible, counit identity; dually; neither functor an equivalence | true; Prop. 6.1.4.1 read | none |
| §1.3.2 | `Cat`, `g` fully faithful | `η ▷ f : 𝟙 ≫ f ⟶ (f ≫ g) ≫ f`, `g ◁ η : g ≫ 𝟙 ⟶ g ≫ f ≫ g`; `ε ▷ g = (g ◁ η)⁻¹` typed | true | none |
| §1.3.3 | Prop. 6.1.4.7 conditions | Kerodon's `id_f ∘ η` is `η ▷ f`, `η ∘ id_g` is `g ◁ η` in Mathlib's order; (2′) ⇒ (1) recomputed: `ε_{FGd}` has the section `F(η_{Gd})`, invertible, and every `d ≅ FGd′` | true; source | none |
| §1.4.1 | `B = 𝟙`; one-object bicategory | `ev` is a counit `g ≫ f ⟶ 𝟙` with `g = X`, `f = Y`; (1) is §1.1.3 (2), (2) is §1.1.3 (1), with the stated sources and targets | true | none |
| §1.4.2 and Check, Example | `Vect_k`, `V` of infinite dimension | `(W → V*) ≅ (V ⊗ W → k)` bijective; no coevaluation | true | none |
| §2.1.1 | see Lean row 1 | faces as in Def. 1.4.4.1: `(g, h, f)` | true | none |
| §2.1.2 and Check | `⌊−⌋`, `ι` | `1/2 ≤ ⌊1/2⌋ = 0` false | true | none |
| §2.2.1 and Check | Lean rows 9, 10; nerve of an adjunction of posets | nerve locally fully faithful (supplier §7.9.3 read: `Fun(𝒜, ℬ) ≅ hFun(N𝒜, Nℬ)`) | true | none |
| §2.2.2 | `N(Bℤ/2)`; `ℤ ⊆ ℝ` | invariance: unit `z`, counit `z⁻¹`; composition `F′F ⊣ GG′` typed; (3) contravariant | true | none |
| §2.2.3 | Kan complexes | a unit is a map `C × Δ[1] → C`; (3) from (1), (2) | true | none |
| §2.2.4 | `E`, `K` arbitrary | (2): unit `H → H ∘ G ∘ F = F^*G^*H`, counit `G^*F^*K = K ∘ F ∘ G → K` | variance right | none |
| §2.3.1 | `X ∈ C′` | `ε_{FX} ∘ F(η_X) ≃ id`, so `ε_{FX}` is invertible | true (N02) | none |
| §2.3.2 and Check | `Δ[0] → K(ℤ, 2)` | `hX` trivial, `π₂ = ℤ` | hypothesis needed | none |
| Layer 2 Examples | `[1]`, `t = 1` | unit `0 ≤ 1` at `0`, identity at `1` | true | none |
| §3.1.1 and Example | `ℤ ⊆ ℝ` | `⌈x⌉ ≤ n ⇔ x ≤ n` | true | none |
| §3.1.2 | `n = −2` | contractible morphism spaces preserved | true | none |
| §4.1.1 and Check | `1/2 ≤ 1` | local, not colocal | true | none |
| §4.1.2 and Checks | `ℚ ⊆ ℝ`; `{a}` in the groupoid on `a ≅ b` | no least rational `≥ √2`; `a → b` local with `b ∉ C′` | true | none |
| §4.1.3 | lifting of `∂Δ[m] ⊆ Δ[m]` | `Δ[1] ⋆ ∂Δ[m] ∪ {0} ⋆ Δ[m]` is the horn `Λ[m + 2, 0]`; `n = m + 2 ≥ 2`; vertices `≥ 2` in `C′` | true; Prop. 6.2.2.15 read | none |
| §4.1.4 | `q` a vertex | reduces to slices over an object of `C′` | source | none |
| §4.2.1 | `ℤ ⊆ ℝ` | `L(f)` invertible iff `⌈x⌉ = ⌈y⌉` | true | none |
| §4.2.2 | `C′ = C`; `C′ = ∅` | `E = C × Δ[1]`, `L = id`; `E → Δ[1]` not cocartesian for `C ≠ ∅` | true | none |
| §4.2.3 | Prop. 6.2.2.23; §1.3.2 with `f = L`, `g = ι` | `η ▷ f = Lη`, `g ◁ η = ηι` | true; source | none |
| §4.2.4 | Lean rows 16, 17 | — | true | none |
| §4.3.1 | `{1} ⊆ N([1])` | counit the identity; `F ∘ G = id` | true; Cor. 6.2.2.25 read | none |
| §4.3.2 | `N([1]) → Δ[0]` | not conservative, not an equivalence, though reflective | true | none |
| §4.3.3 and Check | `L(x) = x + 1` | `η_{Lx} : x + 1 ≤ x + 2` not invertible; uniqueness of the replete `C′`: objects of `C′` are isomorphic to `L(X)` | true; Cor. 6.2.2.28 read | none |
| §4.4.1 | `C = Δ[1]` | `Ex^∞(Δ[1])` contractible, `Δ[1]^≃` two points | true | none |
| §4.4.2 | `n = −2`; Variant 6.2.2.13 | `𝒮_{≤−2}` the contractible spaces, reflection `X → pt`; (2) for `n ≥ −1` as in the source | true | none |
| §5.1.1 | `Y ∈ E₀` | cartesian over a degenerate edge is an isomorphism | true | none |
| §5.1.2 | `N([1] × [1]) → N([1])` | both transports the identity | true | none |
| §5.1.3 and Check | `ℝ ⋆_ℤ ℤ`; `Δ[0] ⋆_{Δ[1]} Δ[1]` | `x ≤ n` iff `⌈x⌉ ≤ n`; poset `{a, 0, 1}`, `a ≤ 1`, `0 ≤ 1`, no morphism into `0` from `a` | true | none |
| §5.2.1 and Check | `{x < z, y < z}` over `[2]` | `Hom(x, y) = ∅`, fiber product a point | hypothesis needed | none |
| §5.2.2 | Cor. 6.2.5.5, Prop. 6.2.5.7 | inner fibration; both statements as in the source | source | none |
| §6.1.1 | `ℤ ⊆ ℝ` | `u : x ≤ ⌈x⌉` | true; Prop. 6.2.6.1 read | none |
| §6.1.2 | (2) ⇒ (3) | `v : FGY → Y` preimage of `id_{GY}`; composite homotopic to the identity | true | none |
| §6.1.3 | `X` with `C_{X/}` | `id_X` initial; Cor. 6.2.6.2 conditions (1)–(5) | source | none |
| §6.1.4 and Check | `D = {⊥, d, e, x, y}`, `C = [1]` | `G` monotone; `F(0) = ⊥`, `F(1) = e`; slice at `d`: `0 ↦ ⊥`; coslice at `d`: no least element of `{x, y}`; dual at `1`: constant `1` | the slice form is the true one | none |
| §6.2.1 and Check | adjunct map of `G^* ⊣ F^*` at `(id_C, G′)` | `β ↦ βF ∘ η`, an equivalence, so fibers contractible; `Δ[0] → Δ[1]` at `1`: `A_F` a point, not a unit | true | none |
| §6.2.2 and Check | Lean rows 22, 23; `N(Bℤ/2)` | automorphisms of `id` the centre `ℤ/2`; counit forms by opposites: `(G^op, ε^op)` is a unit pair for `F^op` | true | none |
| §6.2.3 | Lean row 24 | isofibration (left fibration, then projection, replete by §2.2.2 (1)); fiber `A_F^{unit}` | true | none |
| §7.1.1 | nerve of a poset | optimal factorization of `i → k` in `[n]`: `i → k − 1 → k` | = Def. 6.2.7.1 | none |
| §7.1.2 and Checks | Lean rows 26, 27 | spine of `Δ[2]`; `Δ[2]` against `∂Δ[2]` | true | none |
| §7.1.3 | `[n]` | `ℓ(i → k) = k − i`; (b): `ℓ(i → k − 1) = ℓ − 1` | = Notation 6.2.7.12, Lemma 6.2.7.13 | none |
| §7.1.4 | `[2]`, `σ = (0, 1, 2)` | `pr(σ) = 1`; `pr = 0` exactly on `C^short` | = Notation 6.2.7.14 | none |
| §7.1.5 and Check, Examples | Lean row 28; paths | `Δ[1]`, `Δ[2]` | true | none |
| §8.1.1 | `C = Δ[1]`; `E` Kan | `Isom(E)`; all functors | true | none |
| §8.1.2 | pinned `SSet.IsLocalization` opened | two fields: `W` inverted in `hD`, precomposition a categorical equivalence onto `functorsInverting`; (0) ⇔ (2) through `E = N(hD)` | true | none |
| §8.1.3 | `W = ∅` | (1) with the pinned `isLocalization_empty_iff`; (5) two of three | true; Rem. 6.3.1.17 read | none |
| §8.1.4 and Check | `N(ℕ)`, `∂Δ[2]` | initial vertex; not weakly contractible | true; Prop. 6.3.1.21 read | none |
| §8.1.5 | `F′ = id` | (2) from (1) | = Prop. 6.3.1.22, Cor. 6.3.1.23 | none |
| §8.2.1 | `T = id` | trivial square | = Prop. 6.3.2.4 | none |
| §8.2.2 and Check | circle | quotient `Δ[0]`, localization has `π₁ = ℤ` | hypothesis needed | none |
| §8.2.3 | `Q = Δ[3]/(02, 13)` | 2 vertices, 4 edges, 4 triangles, 1 tetrahedron; `1 → 2` has distinct endpoints | true | none |
| §8.2.4 | count | 11 nondegenerate simplices | true | none |
| §8.2.5, §8.2.6 | Prop. 6.3.2.11, Cor. 6.3.2.12 read | functorial in `(C, W)` and commuting with filtered colimits; transition maps carry `S_α` into `S_β`; no small instance | source | none |
| §8.2.7 | Prop. 6.3.2.13 | uncountable κ, essentially κ-small | source | none |
| §8.3.1 | `K × Δ[1] → K` | edges `(k, w)`, `k` degenerate | true; Prop. 6.3.4.6 read | none |
| §8.3.2 | variance | postcomposition preserves `W`-inverting functors and commutes with precomposition | true | none |
| §9.1.1 and Check | Kan `C → Δ[0]` | `W_F` all edges; localization iff contractible | true; Prop. 6.3.3.3 read | none |
| §9.1.2 | `N([1]) → Δ[0]` | `F ∘ G = id` | true | none |
| §9.1.3 | Lean rows 30–32; 1-cell opposite | `Gᵒᵖ ⊣ Fᵒᵖ` with counit `ε`; (3) of §1.3.3 is precomposition with `F` | true; Prop. 6.3.3.7 read | none |
| §9.1.4 and Checks | `N([1]) → Δ[0]` | adjoints `1` and `0` | true | none |
| §9.2.1 | `w` between local objects | Yoneda in the local objects | true | none |
| §9.2.2 | `ℤ ⊆ ℝ` | local objects `ℤ` | true; Prop. 6.2.3.9 read | none |
| §9.2.3 and Check | `W`, `W′` on `ℝ` | `c ≤ ⌈c⌉` shows a non-integer not local; `c ≤ c + δ` with equal floors; `n ≤ y ⇒ n ≤ ⌊y⌋ = ⌊x⌋ ≤ x` | true | none |
| §9.2.4 | Lemma 6.2.4.1 | (0), (1), (2⁻), (3) | source | none |
| §9.2.5 | Lean row 35 | — | true; Prop. 6.2.3.14 read | none |
| §9.2.6 and Check | `N([1])`, all edges | local `{1}`, colocal `{0}` | true; Cor. 6.2.3.15, 6.2.3.16 read | none |
| §10.1.1 | `C′ = C`; `{1} ⊆ Δ[1]`, `E = Δ[1] × K` | local equivalences the isomorphisms; the edges with invertible `K`-component | true; Prop. 6.2.4.2 read | none |
| §10.1.2 | `E = Δ[1] × K`, `E′ = Δ[1] × K′` | an edge over `0 → 1` is not local (`Hom((1, k′), (0, z)) = ∅`) | `U(w)` invertible needed, stated | none |
| §10.1.3 | Warning 6.2.4.6 | "some" transport functor, as the source's proof | source | none |
| §10.1.4 | `F₀ = id`: `Fun(Δ[1], C)` | all edges cocartesian for `id`; local iff evaluation at `1` invertible | true; Cor. 6.2.4.8 read | none |
| §10.1.5 and Example | `f : X → Y` | reflection the square `f → id_Y` | true; Cor. 6.2.4.9 read | none |
| §11.1.1 | `C = Δ[0]` | the hypothesis | = Prop. 6.3.4.2 | none |
| §11.1.2 | `C × K → C` | agrees with §8.3.1 | true | none |
| §11.1.3 | `U′ = id` | the hypothesis | = Prop. 6.3.4.4 | none |
| §11.1.4 and Check | Lean row 37 | — | = Thm 6.3.4.1 | none |
| §12.1.1 and Check | `Δ[n]`, `∂Δ[2]` | weakly contractible; not | true | none |
| §12.1.2 | Prop. 6.3.5.3 | `W₀ ⊇ G(W₀₁)`, `W₁ ⊇ H(W₀₁)`, `W = H′(W₀) ∪ G′(W₁)` | source | none |
| §12.1.3 | (3) ⇒ (4) | a localization `Δ[n] ×_S X → Δ[n]` at `W′` inverts `W′` in `h Δ[n]`, whose isomorphisms are identities, so `W′ ⊆ W_{Δ[n]}` | true | none |
| §12.1.4 | trivial Kan fibration | section with a homotopy over the base | true; Prop. 6.3.5.9 read | none |
| §12.1.5 | `n = 0, 1, 2` | `∅` is not weakly contractible for the pinned definition (`Z = ∅` has no map from `Δ[0]`); two points; the pinned theorem; the pinned homeomorphism is from the sup-norm sphere of `ℝ^n` to the boundary of the `n`-simplex | true | none |
| §12.1.6 | `∂Δ[2] → Δ[2]` | the 2-simplex does not lift; not universally localizing | true | none |
| §12.1.7 | `X × K → X` | reduces to `K → Δ[0]` | true | none |
| §12.1.8 | Prop. 6.3.5.13 read | closed under filtered colimits in the arrow category; the proof is §12.1.3 (1) with §8.2.6 | source | none |
| §12.1.9 | Prop. 6.3.5.14 | pushouts and monomorphisms are stable under base change in simplicial sets | source | none |
| §13.1.1 and Check | `Δ[1]` | chains `{0}`, `{1}`, `{0, 1}`; `max`; section `i ↦ {0, …, i}`, `c ⊆ {0, …, max c}` | true | none |
| §13.1.2 | `Δ[n]` | `α ↦ im(α)`; the morphism `α → (im α ⊆ [n])` of `Δ_S` is the surjection onto the image | direction right | none |
| §13.2.1 | union | a nondegenerate simplex of a union lies in a member | = Rem. 6.3.6.10–6.3.6.12, Lemma 6.3.6.15 | none |
| §13.2.2, §13.2.3 | circle | singular; resolved | = Cor. 6.3.6.13, Prop. 6.3.6.14 | none |
| §13.2.4 and Checks | Lean rows 39, 40 | — | = Thm 6.3.6.1, Variant 6.3.6.17 | none |

## Supplier citations

The Parts InfinityCategoryFoundations, CartesianFibrations and Straightening were read at the head of the open pull
request that adds the Kerodon-based InfinityCategoryTheory family, and Part KanQuillen at the head of the open pull
request that adds it to ModelCategoryTheory; both add new folders. (A second open pull request adds folders with the
same three names on HTT's numbering; the citations here resolve against the Kerodon-based ones only, and I checked
against those.) For every row the cited label exists and, where the README gives Kerodon tags, each tag stands inside
the cited unit. The note "read" means I read the unit's statement and compared it with the use; a row without it
means the unit's title and tags agree with the use and its text was not read again in this round. The layers'
"Dependencies" paragraphs and "Exact supplier contracts" name the same Parts by section; the sections they name were
resolved in the same way (each exists, with its tags) and are not repeated as rows.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | Part InfinityCategoryFoundations §7.9.1 | yes | yes | |
| Conventions | Part InfinityCategoryFoundations §10.1 | yes | yes | |
| Conventions | Part InfinityCategoryFoundations §10.4 (tag 01PQ) | yes | yes | |
| Conventions | Part CartesianFibrations Layers 1–3 | yes | yes | |
| Conventions | Part InfinityCategoryFoundations Layer 14 | yes | yes | |
| Conventions | Part InfinityCategoryFoundations §14.3.6 | yes | yes | |
| Conventions | Part Straightening §5.7.9 | yes | yes | |
| Conventions | Part CartesianFibrations §3.1 (tag 01VS) | yes | yes | |
| §2.2.1 | Part InfinityCategoryFoundations §7.9.1 (tags 02BZ, 02C0) | yes | yes | |
| §2.2.3 | Part InfinityCategoryFoundations §1.1 (tag 00U2) | yes | yes | |
| §2.2.3 | Part InfinityCategoryFoundations §7.9.1 (tag 01DY) | yes | yes | |
| §2.2.3 | Part InfinityCategoryFoundations §7.9.5 (tag 01E2) | yes | yes | |
| §2.2.4 | Part InfinityCategoryFoundations §5.2 | yes | yes | |
| §2.2.4 | Part InfinityCategoryFoundations §7.9.1 (tag 01HA) | yes | yes | |
| §2.3.1 | Part InfinityCategoryFoundations §7.2 (tag 01DK) | yes | yes | |
| §2.3.1 | Part InfinityCategoryFoundations §7.3 (tag 01DY) | yes | yes | |
| §2.3.2 | Part InfinityCategoryFoundations §7.2 (tag 01DK) | yes | yes | |
| §2.3.2 | Part InfinityCategoryFoundations §7.9.4 (tag 01P0) | yes | yes | |
| Layer 3: Adjunctions through morphism spaces | Part InfinityCategoryFoundations Layer 10 | yes | yes | |
| §3.1.1 | Part InfinityCategoryFoundations §10.1.1 | yes | yes | |
| §3.1.1 | Part InfinityCategoryFoundations §10.1 (tags 01J5, 01JA, 01JD) | yes | yes | |
| §3.1.1 | Part InfinityCategoryFoundations §10.4 (tags 01PQ, 01TP) | yes | yes | |
| §3.1.2 | Part InfinityCategoryFoundations §11.2 (tag 05EC) | yes | yes | |
| §3.1.2 | Part InfinityCategoryFoundations Layer 3 | yes | yes | |
| §4.1.1 | Part InfinityCategoryFoundations §10.1 (tag 01J5) | yes | yes | |
| §4.1.1 | Part InfinityCategoryFoundations §10.4 (tags 01PQ, 01TP) | yes | yes | |
| §4.1.1 | Part InfinityCategoryFoundations §7.2 (tag 01H3) | yes | yes | |
| §4.1.2 | Part InfinityCategoryFoundations §10.1 (tags 01JB, 01JD) | yes | yes | |
| §4.1.2 | Part InfinityCategoryFoundations §11.3 (tag 02HM) | yes | yes | |
| §4.1.3 | Part InfinityCategoryFoundations §10.4.9 (tag 02LL) | yes | yes | |
| §4.1.3 | Part CartesianFibrations §2.3 (tags 0285, 028C) | yes | yes | |
| §4.1.3 | Part InfinityCategoryFoundations §5.6 (tag 018K) | yes | yes | |
| §4.1.3 | Part InfinityCategoryFoundations §7.6 (tag 01G7) | yes | yes | |
| §4.1.4 | Part InfinityCategoryFoundations §5.6 (tag 01NT) | yes | yes | |
| §4.2.1 | Part InfinityCategoryFoundations §7.2 (tag 01DK) | yes | yes | |
| §4.2.2 | Part CartesianFibrations §1.2.3 (tag 01TQ) | yes | yes | read |
| §4.2.2 | Part CartesianFibrations §3.1.6 (tag 01VS) | yes | yes | |
| §4.2.2 | Part CartesianFibrations §1.3.1 (tag 01UA) | yes | yes | |
| §4.2.2 | Part CartesianFibrations §3.1.3 (tag 019N) | yes | yes | |
| §4.2.3 | Part InfinityCategoryFoundations §7.2 (tag 01DK) | yes | yes | |
| §4.2.3 | Part InfinityCategoryFoundations §10.1 (tag 01JD) | yes | yes | |
| §4.2.3 | Part InfinityCategoryFoundations §12.1 (tag 01JH) | yes | yes | |
| §4.3.1 | Part InfinityCategoryFoundations §12.3 (tag 01K0) | yes | yes | |
| §4.3.1 | Part InfinityCategoryFoundations §12.1 (tags 01JH, 06S2) | yes | yes | |
| §4.3.2 | Part InfinityCategoryFoundations §7.2 (tag 01DK) | yes | yes | |
| §4.3.2 | Part InfinityCategoryFoundations §12.1.7 (tag 01JN) | yes | yes | |
| §4.3.3 | Part InfinityCategoryFoundations §7.2 (tag 01H3) | yes | yes | |
| §4.4.1 | Part Straightening §3.1 (tags 0209, 020D, 020F) | yes | yes | |
| §4.4.1 | Part InfinityCategoryFoundations §7.2.13 (tag 01DA) | yes | yes | read |
| §4.4.1 | ModelCategoryTheory, Part KanQuillen §2.2.2 | yes | yes | read |
| §4.4.1 | ModelCategoryTheory, Part KanQuillen §2.2.3 | yes | yes | read |
| §4.4.2 | Part InfinityCategoryFoundations §3.3.19 (tag 055H) | yes | yes | |
| §4.4.2 | Part InfinityCategoryFoundations §12.3 (tag 058M) | yes | yes | |
| §4.4.2 | Part InfinityCategoryFoundations §10.5 (tag 01LE) | yes | yes | |
| §4.4.2 | Part Straightening §3.1 (tags 020D, 020F) | yes | yes | |
| §4.4.2 | Part InfinityCategoryFoundations §13.1 (tags 058S, 059P) | yes | yes | |
| §5.1.1 | Part CartesianFibrations §1.2.3 (tag 01TQ) | yes | yes | read |
| §5.1.1 | Part CartesianFibrations §1.3.1 (tag 01UA) | yes | yes | |
| §5.1.1 | Part CartesianFibrations §3.1.3 (tag 019N) | yes | yes | |
| §5.1.1 | Part CartesianFibrations §3.1.8 (tag 01VN) | yes | yes | |
| §5.1.2 | Part CartesianFibrations §3.1.9 (tag 019X) | yes | yes | |
| §5.1.2 | Part CartesianFibrations §1.2.3 (tag 01TQ) | yes | yes | read |
| §5.1.2 | Part CartesianFibrations §3.1.6 (tag 01VS) | yes | yes | |
| §5.1.3 | Part CartesianFibrations §3.2 | yes | yes | |
| §5.1.3 | Part CartesianFibrations §3.2.10 (tag 024J) | yes | yes | read |
| §5.1.3 | Part CartesianFibrations §3.1.9 (tag 019X) | yes | yes | |
| §5.1.3 | Part CartesianFibrations §3.2.15 (tag 024P) | yes | yes | read |
| §5.1.3 | Part CartesianFibrations §3.1.6 (tag 01VS) | yes | yes | |
| §5.1.3 | Part CartesianFibrations §3.2.1 (tag 0242) | yes | yes | |
| §5.2.1 | Part CartesianFibrations §1.1.4 (tag 01TE) | yes | yes | |
| §5.2.1 | Part CartesianFibrations §1.2.3 (tag 01TQ) | yes | yes | read |
| §5.2.1 | Part CartesianFibrations §1.2.12 (tag 01U8) | yes | yes | |
| §5.2.1 | Part CartesianFibrations §1.2.1 (tag 01TL) | yes | yes | |
| §5.2.1 | Part CartesianFibrations §1.2.7 (tag 01TX) | yes | yes | |
| §5.2.1 | Part CartesianFibrations §1.3.1 (tag 01UA) | yes | yes | |
| §5.2.2 | Part CartesianFibrations §2.1.1 (tag 01UX) | yes | yes | read |
| §5.2.2 | Part CartesianFibrations §3.1.3 (tag 019N) | yes | yes | |
| §5.2.2 | Part CartesianFibrations §3.1.8 (tag 01VN) | yes | yes | |
| §6.1.1 | Part CartesianFibrations §3.2.11 (tag 024K) | yes | yes | read |
| §6.1.1 | Part CartesianFibrations §1.2.3 (tag 01TQ) | yes | yes | read |
| §6.1.1 | Part CartesianFibrations §3.2.7 (tag 024F) | yes | yes | read |
| §6.1.2 | Part InfinityCategoryFoundations §10.4 (tag 01PQ) | yes | yes | |
| §6.1.3 | Part Straightening §5.7.3 (tag 02FR) | yes | yes | |
| §6.1.3 | Part Straightening §5.7.1 (tag 038A) | yes | yes | |
| §6.1.3 | Part Straightening §5.7.8 (tag 02J8) | yes | yes | |
| §6.1.3 | Part Straightening §4.2.1 (tag 028V) | yes | yes | |
| §6.1.3 | Part CartesianFibrations §7.3 (tag 02GX) | yes | yes | |
| §6.1.3 | Part Straightening §5.7.4 (tag 038H) | yes | yes | |
| §6.1.3 | Part Straightening §5.7.9 (tag 038J) | yes | yes | |
| §6.1.3 | Part InfinityCategoryFoundations §5.6 (tag 018K) | yes | yes | |
| §6.1.3 | Part InfinityCategoryFoundations §11.3 (tag 02HM) | yes | yes | |
| §6.1.4 | Part InfinityCategoryFoundations §11.3.11 (tag 02HG) | yes | yes | read |
| §6.1.4 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | read |
| §6.2.1 | Part InfinityCategoryFoundations §10.4.10 (tag 02R3) | yes | yes | read |
| §6.2.1 | Part InfinityCategoryFoundations §5.6 (tag 018K) | yes | yes | |
| §6.2.1 | Part InfinityCategoryFoundations §12.1.8 (tag 046S) | yes | yes | read |
| §6.2.1 | Part InfinityCategoryFoundations §11.3.1 (tag 02H7) | yes | yes | |
| §6.2.1 | Part InfinityCategoryFoundations §10.3.9 (tag 01KU) | yes | yes | read |
| §6.2.1 | Part InfinityCategoryFoundations §11.3.9 (tag 02HN) | yes | yes | |
| §6.2.1 | Part InfinityCategoryFoundations §12.1.9 (tag 05P5) | yes | yes | read |
| §6.2.2 | Part InfinityCategoryFoundations §11.3.8 (tag 02HM) | yes | yes | read |
| §6.2.3 | Part InfinityCategoryFoundations §7.2.20 (tag 01F4) | yes | yes | |
| §6.2.3 | Part InfinityCategoryFoundations §1.3.15 (tag 00ZP) | yes | yes | |
| §6.2.3 | Part InfinityCategoryFoundations §5.6 (tag 018K) | yes | yes | |
| §6.2.3 | Part InfinityCategoryFoundations §7.1 (tag 01H0) | yes | yes | |
| §7.1.1 | Part InfinityCategoryFoundations §10.1 (tag 01J5) | yes | yes | |
| §7.1.1 | Part InfinityCategoryFoundations §10.4 (tag 01PQ) | yes | yes | |
| §7.1.4 | Part InfinityCategoryFoundations §5.6 (tag 02LJ) | yes | yes | |
| §7.1.5 | Part InfinityCategoryFoundations §14.0 (tag 03QV) | yes | yes | |
| §7.1.5 | Part InfinityCategoryFoundations §1.1 (tag 03X4) | yes | yes | |
| §7.1.5 | Part InfinityCategoryFoundations §7.1.3 | yes | yes | |
| §7.1.5 | Part InfinityCategoryFoundations §5.2 (tag 01BP) | yes | yes | |
| §8.1.1 | Part InfinityCategoryFoundations §7.2 (tags 01DK, 02BY) | yes | yes | |
| §8.1.1 | Part InfinityCategoryFoundations §7.9.4 (tag 01P0) | yes | yes | |
| §8.1.2 | Part InfinityCategoryFoundations §7.3 (tags 01DY, 01E8) | yes | yes | |
| §8.1.2 | Part InfinityCategoryFoundations §12.3 (tag 01K0) | yes | yes | |
| §8.1.2 | Part InfinityCategoryFoundations §7.9.4 (tag 01P0) | yes | yes | |
| §8.1.3 | Part InfinityCategoryFoundations §7.7.5 (tag 01EF) | yes | yes | |
| §8.1.3 | Part InfinityCategoryFoundations §8.2.16 (tag 01HK) | yes | yes | |
| §8.1.3 | Part InfinityCategoryFoundations §7.9.8 | yes | yes | |
| §8.1.4 | Part InfinityCategoryFoundations §7.2.13 (tag 01DA) | yes | yes | read |
| §8.1.4 | ModelCategoryTheory, Part KanQuillen §2.2.2 | yes | yes | read |
| §8.1.4 | ModelCategoryTheory, Part KanQuillen §2.2.3 | yes | yes | read |
| §8.1.4 | Part InfinityCategoryFoundations §7.9.8 | yes | yes | |
| §8.1.4 | Part InfinityCategoryFoundations §11.3.15 | yes | yes | read |
| §8.1.5 | Part InfinityCategoryFoundations §8.2.17 (tag 01HJ) | yes | yes | |
| §8.2.1 | Part InfinityCategoryFoundations §8.2 (tags 01F7, 033J, 033M, 033R) | yes | yes | |
| §8.2.1 | Part InfinityCategoryFoundations §8.2.10 (tag 033J) | yes | yes | |
| §8.2.1 | Part InfinityCategoryFoundations §8.2.12 (tag 033M) | yes | yes | |
| §8.2.1 | Part InfinityCategoryFoundations §8.2.14 (tags 033P, 033R) | yes | yes | |
| §8.2.2 | Part InfinityCategoryFoundations §8.2.31 (tags 01FF, 01FJ) | yes | yes | read |
| §8.2.3 | Part Straightening §1.4.2 (tag 0051) | yes | yes | |
| §8.2.4 | Part InfinityCategoryFoundations §8.2.31 (tag 01FJ) | yes | yes | read |
| §8.2.4 | Part InfinityCategoryFoundations §14.1.2 (tag 03S6) | yes | yes | |
| §8.2.5 | Part InfinityCategoryFoundations §5.2.3 (tag 01BQ) | yes | yes | |
| §8.2.6 | Part InfinityCategoryFoundations §13.3.7 (tags 01HH, 06T2) | yes | yes | |
| §8.2.7 | Part InfinityCategoryFoundations §14.2.2 | yes | yes | |
| §8.2.7 | Part InfinityCategoryFoundations §14.2.4 (tag 03SN) | yes | yes | |
| §8.2.7 | Part InfinityCategoryFoundations §14.1.8 (tag 05P8) | yes | yes | |
| §8.3.1 | Part InfinityCategoryFoundations §7.2 (tag 01DK) | yes | yes | |
| §8.3.2 | Part Straightening §3.1.1 (tag 0209) | yes | yes | |
| §8.3.2 | Part Straightening §7.0.1 (tags 00KZ, 00L4) | yes | yes | |
| §9.1.3 | Part InfinityCategoryFoundations §7.2 (tag 01DK) | yes | yes | |
| §9.1.4 | Part InfinityCategoryFoundations §12.1 (tag 01JH) | yes | yes | |
| §9.2.1 | Part InfinityCategoryFoundations §10.4.10 | yes | yes | read |
| §9.2.1 | Part InfinityCategoryFoundations §10.1 (tags 01J5, 01JB) | yes | yes | |
| §9.2.1 | Part InfinityCategoryFoundations §10.4 (tags 01PQ, 02R3) | yes | yes | |
| §10.1.1 | Part CartesianFibrations §1.2.1 (tag 01TL) | yes | yes | |
| §10.1.1 | Part InfinityCategoryFoundations §2.1.13 | yes | yes | |
| §10.1.1 | Part CartesianFibrations §1.1.3 (tag 01TB) | yes | yes | |
| §10.1.1 | Part CartesianFibrations §4.1.1 | yes | yes | |
| §10.1.1 | Part CartesianFibrations §1.2.4 (tag 01TS) | yes | yes | |
| §10.1.1 | Part CartesianFibrations §1.3.1 (tag 01UA) | yes | yes | |
| §10.1.1 | Part InfinityCategoryFoundations §10.4.5 (tag 01PK) | yes | yes | |
| §10.1.2 | Part InfinityCategoryFoundations §1.3.13 (tag 00ZN) | yes | yes | |
| §10.1.2 | Part CartesianFibrations §1.2.3 (tag 01TQ) | yes | yes | read |
| §10.1.2 | Part CartesianFibrations §1.2.9 (tag 01U5) | yes | yes | |
| §10.1.2 | Part CartesianFibrations §3.1.6 (tag 01VS) | yes | yes | |
| §10.1.2 | Part InfinityCategoryFoundations §10.1.9 | yes | yes | |
| §10.1.2 | Part InfinityCategoryFoundations §10.4.5 (tag 01PK) | yes | yes | |
| §10.1.3 | Part CartesianFibrations §1.2.3 (tag 01TQ) | yes | yes | read |
| §10.1.3 | Part CartesianFibrations §3.1.9 (tag 019X) | yes | yes | |
| §10.1.4 | Part InfinityCategoryFoundations §10.3.1 (tag 01KF) | yes | yes | |
| §10.1.4 | Part InfinityCategoryFoundations §2.1.2 (tag 010B) | yes | yes | |
| §10.1.4 | Part CartesianFibrations §7.4.3 (tag 0478) | yes | yes | read |
| §10.1.4 | Part InfinityCategoryFoundations §11.3.12 (tag 02J2) | yes | yes | read |
| §10.1.5 | Part CartesianFibrations §1.1.1 (tag 01T7) | yes | yes | read |
| §10.1.5 | Part CartesianFibrations §7.4.3 (tag 0478) | yes | yes | read |
| Layer 11: Fiberwise localization | Part CartesianFibrations §2.2.3 | yes | yes | |
| §11.1.1 | Part InfinityCategoryFoundations §8.3.10 (tag 046N) | yes | yes | |
| §11.1.1 | Part CartesianFibrations §6.1.6 (tag 0472) | yes | yes | |
| §11.1.1 | Part CartesianFibrations §1.3.12 (tag 02R5) | yes | yes | |
| §11.1.1 | Part CartesianFibrations §6.1.7 (tag 0473) | yes | yes | |
| §11.1.1 | Part CartesianFibrations §2.3.10 (tag 028B) | yes | yes | |
| §11.1.1 | Part CartesianFibrations §7.3.3 (tag 02RR) | yes | yes | |
| §11.1.3 | Part InfinityCategoryFoundations §5.2.3 (tag 01BQ) | yes | yes | |
| §11.1.3 | Part CartesianFibrations §6.3.1 (tag 029E) | yes | yes | |
| §11.1.3 | Part CartesianFibrations §6.1.4 (tag 025H) | yes | yes | |
| §11.1.3 | Part CartesianFibrations §6.1.6 (tag 0472) | yes | yes | |
| §11.1.3 | Part CartesianFibrations §1.1.3 (tag 01TB) | yes | yes | |
| §11.1.3 | Part CartesianFibrations §1.3.9 (tag 01UM) | yes | yes | read |
| §11.1.3 | Part InfinityCategoryFoundations §8.3.10 (tag 046N) | yes | yes | |
| §11.1.4 | Part CartesianFibrations §1.3.3 (tag 01UF) | yes | yes | |
| §11.1.4 | Part CartesianFibrations §2.2.3 | yes | yes | |
| §12.1.2 | Part InfinityCategoryFoundations §8.2 (tag 01F7) | yes | yes | |
| §12.1.2 | Part InfinityCategoryFoundations §2.1.21 (tag 01GN) | yes | yes | |
| §12.1.2 | Part InfinityCategoryFoundations §2.1.19 (tag 0111) | yes | yes | |
| §12.1.3 | Part InfinityCategoryFoundations §8.2.31 (tag 01FF) | yes | yes | read |
| §12.1.3 | Part InfinityCategoryFoundations §6.1 | yes | yes | |
| §12.1.5 | Part InfinityCategoryFoundations Layer 6 | yes | yes | |
| §12.1.5 | Part InfinityCategoryFoundations §6.2.3 (tag 0142) | yes | yes | |
| §12.1.5 | Part InfinityCategoryFoundations §6.2.10 (tag 012Z) | yes | yes | |
| §12.1.9 | Part InfinityCategoryFoundations §8.2.31 (tag 01FF) | yes | yes | read |
| §13.1.1 | Part InfinityCategoryFoundations §1.3 | yes | yes | |
| §13.1.2 | Part InfinityCategoryFoundations §1.3.6 (tags 04HN, 04HQ) | yes | yes | |
| §13.2.1 | Part InfinityCategoryFoundations §1.3.7 (tag 00YL) | yes | yes | |
| §13.2.1 | Part InfinityCategoryFoundations §5.5 | yes | yes | |
| §13.2.3 | Part InfinityCategoryFoundations §11.3.15 | yes | yes | read |
| Downstream consumers | EnhancedDerivedSheaves §E0.3, §E3.4 | yes (main) | boundary only: §E0.3 takes its localization from BordismFormalGroups F6.5; §E3.4 provides *coherentMate* and its Beck–Chevalley condition | not consumed |
| Downstream consumers, Scope and ownership | GeneralizedCohomology §2.11 | yes (main) | boundary only: the paragraph "Coherent model diagrams and stable enhancements" has the three quoted items and "relative adjunctions over a simplicial base" | not consumed |
| Downstream consumers | LocalizationOfDGCategories (its §2.4 citation) | yes (open head) | boundary only: it cites the HTT-based family's AdjunctionsAndLocalizations §2.4 | not consumed |
| Downstream consumers | PresentableNCategories | yes (merge order, earlier) | boundary only | not consumed; its text was not reopened in this round |

Notes on the uses read: §6.1.4 uses the dual clause of §11.3.11 ("an initial vertex of `C` lifts to `C_{/f}` and
every lift is initial"), which that unit states. §10.1.4 uses §7.4.3 (1) with its description of the cocartesian edges
(image in `C₀` an isomorphism), which is what the route says. §5.1.3 uses §3.2.10 (3) for the witness `h` and §3.2.15
for uniqueness. §5.2.2 cites §2.1.1 for the reduction to `Δ[1]`; the unit defines locally cartesian fibrations by
lifts of single edges and has the base-change bullet, which is what the reduction needs.

## Dependency check

    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Ownership and duplication

Searched by object in the roadmaps on main, at the open heads and in the pinned libraries: adjunctions of
quasicategories by units and counits, reflective subcategories, local objects, short morphisms, universally localizing
maps, the poset theorem. The pinned Tau Ceti has the localization of a simplicial set and its existence and
uniqueness, which the README cites and does not restate; it has none of the 16 theorems (the file names searched:
the `Quasicategory/Localization` folder, `WeaklyContractible`, `FullyFaithful`, `Postcomposition`, `Slice`). The
overlap with GeneralizedCohomology §2.11 (adjunctions by the mapping-space pairing, HTT Prop. 5.2.7.12) is declared in
"Scope and ownership" as kept variants; it was accepted at the design stage and by both passes of round 1, the README's
description of §2.11 is accurate (paragraph read on main), and it goes to the human reviewers as a fact. The HTT-based
AdjunctionsAndLocalizations is a roadmap of another open pull request on another foundation, declared as an alternative
plan. No declaration of `Suggested.lean` has the fully qualified name of a declaration of a roadmap I can read (the
namespace is `TauCetiRoadmap.AdjointFunctorsAndLocalizations`).

## Copyright, licences and scope

Wording. 77 passages were put beside the sources: the 67 Kerodon statements, remarks and proofs named in the two
tables above (with Warning 6.2.4.6, Lemma 6.2.5.6, Def. 6.1.6.13 and the proof of Prop. 6.2.1.13) and 10 of HTT (Rem. 5.2.1.6, Def.
5.2.2.1, Rem. 5.2.2.2, Prop. 5.2.2.8, 5.2.4.2, 5.2.6.2, Def. 5.2.7.2, Prop. 5.2.7.4, 5.2.7.8, 5.2.7.12). Beyond the
locators, the passages taken from different sections for the wording comparison were the docstring of
`IsShortMorphismClass` and §7.1.2 against Def. 6.2.7.4 (Kerodon line 52754), §7.1.3 against Notation 6.2.7.12 and
Lemma 6.2.7.13 (line 52825), the route of §6.1.4 against the proof of Cor. 6.2.6.6 (line 52668), §10.1.2 against Prop.
6.2.4.3 with Rem. 6.2.4.4 (line 52288), §12.1.2 against Prop. 6.3.5.3 (line 54073), §1.4.2 against Def. 6.1.6.13 (line 51402), and
the module docstring. A mechanical search for shared runs of eight or more tokens between the two package files and
Kerodon chapter 6 finds 118 runs in the README and 8 in the Lean file; the longest (21 tokens, the hypothesis that
covariant transport carries local equivalences to local equivalences in §10.1.2) and all the others I read are
hypotheses, formulas and definitions in which most tokens are symbols; the longest run of English words is about 12
(the definition of a weak right dual). The conditions of a definition or of a list of equivalent statements can be
written in one way; no sentence of exposition, remark or proof is reproduced. The text added by the round-1 repair
(Layer 7 of the Lean file, §7.1.1, §7.1.2, §7.1.5 and the scope paragraphs) is in the roadmap's own words.

Arrangement. Kerodon carries 269 of the 279 distinct numbered locators, HTT 10. The README's layers were set beside the
contents of Kerodon chapter 6 again: Layer 1 ↔ 6.1 without 6.1.5; Layers 2, 3 ↔ 6.2.1; Layer 4 ↔ 6.2.2; Layer 5 ↔
6.2.5; Layer 6 ↔ 6.2.6 with §6.2 of the README's own; Layer 7 ↔ 6.2.7; Layer 8 ↔ 6.3.1, 6.3.2 and Prop. 6.3.4.6;
Layer 9 ↔ 6.3.3, 6.2.3 and Lemma 6.2.4.1; Layer 10 ↔ 6.2.4; Layers 11–13 ↔ 6.3.4–6.3.6. Not one to one and not in the
source's order: 6.2.3 and 6.2.4 stand behind the localization layer because §9.2.2 needs §9.1.3 and §10.1.1 needs
§9.2.4, and Layer 7 stands before Layer 8 because it needs only Layer 4. The coinciding runs are forced by §3.1.1 →
§4.2.3 → §5.1.1 → §6.1.1 and §8.1.2 → §9.1.1, §11.1.2 → §12.1.1 → §13.1.1. No finding; the share goes to the human
reviewers as a fact.

Reuse. No table, figure, list of exercises or data is taken over. The Checks on `ℤ ⊆ ℝ`, the five-element poset of
§6.1.4, `W′` of §9.2.3, `Bℤ/2` and the two Checks of §7.1.2 are the roadmap's own. No declaration of `Suggested.lean`
agrees in name, binders and statement with a formalisation other than the pinned libraries that I could find in the
pinned libraries and the open roadmaps.

## Verified sound

- Declarations read: 40 of 40 (16 theorems, 24 definitions), each against its README statement and against the
  elaborated types supplied with the job; 12 pinned definitions and theorems opened (`SSet.IsLocalization`,
  `SSet.IsLocalization.comp_iff`, `SSet.isLocalization_empty_iff`, `SSet.IsWeaklyContractible`,
  `SSet.IsWeakHomotopyEquivalence`, `SSet.IsFullyFaithful`, `SSet.rightMappingSpace.postcomp`, `SSet.slice` with
  `SSet.slice.homEquiv`, `SSet.not_isWeaklyContractible_boundary_two`,
  `TauCeti.standardCellSphereToOrderedSimplexBoundary`, `TauCeti.not_contractibleSpace_sphere`).
- Targets read: 98 of 98, with the Conventions, the layer introductions, Examples and Dependencies, "Downstream
  consumers", "Scope and ownership", the supplier contracts and the References (every line of the README).
- Locators verified: all 269 Kerodon triples (kind of statement, number, tag) resolve in the text, checked
  mechanically and the ten that the mechanical check missed by hand (titled statements); 67 Kerodon passages and 10 HTT
  passages read at the locator; the nine HTT page numbers agree with the printed pages (340, 343, 350, 360, 365, 367,
  368).
- Checks tested: 25 blocks (29 Checks) and the 29 example bullets, each recomputed; none false, none vacuous, none a
  restatement. The Checks added in round 1 (§7.1.2, second bullet) separate `C^short` from the subcomplex generated by
  the edges of `S`.
- Sibling citations checked: 198 rows (150 distinct supplier sections), all found with their tags; 22 units read in
  full in this round; four boundary citations of roadmaps on main or at open heads.
- Round-1 remarks: 1 finding, 7 distinct small corrections and 3 format notes (the union of both passes), all repaired.
- Policy: the pull request changes only the package folder (README, `Suggested.lean`, `additions.json`,
  `metadata.toml`, `sources.toml` and two reports); `additions.json` is empty and the README has no gap and no "must
  provide" line; no pull-request number, process word or machine path in the README, the Lean file or the manifest;
  every target has a locator or says that the sources have no numbered statement (§6.2.1, §6.2.2, §8.3.2, §12.1.5).

## Not verifiable

- Elaboration of `Suggested.lean`: this pass runs no Lean. The repair report records a clean elaboration with 16
  `sorry` warnings; I relied on the elaborated types supplied with the job, which match the file.
- The proofs of the long constructions (§7.1.4, §7.1.5, §11.1.1, §11.1.3, §13.2.3) were compared with the source's
  statements and with the suppliers they name, not re-derived.
- The supplier Parts are open pull requests; their sections can move before they merge. The citations were checked at
  the heads of today's index.
- PresentableNCategories was not reopened; the README's sentence about it (that it names no section here) rests on
  the round-1 repair's reading.

## Source issues

- **Misprint** in Kerodon at Corollary 6.2.6.6 (tag 02KD), printed page 1378: the source says the induced functor `D_{/u} → C_{/(G∘u)}` is one of coslice ∞-categories; it should be of slice ∞-categories, as its notation and proof show; affects nothing.
- **Misprint** in Kerodon at Remark 6.2.4.7 (tag 05Z8), printed page 1370: the source says it is in the situation of Proposition 6.2.4.3 and that the morphism `u` admits the factorization; it should be Proposition 6.2.4.5 and the morphism `w`; affects nothing.
- **Misprint** in Kerodon at the proof of Proposition 6.3.3.3 (tag 04JH), printed page 1407: the source says the functors inverting `W` and `W′` take values in `D`; it should be the test ∞-category `E` of the same proof; affects nothing.

## For the human reviewers

- Scope: GeneralizedCohomology §2.11 on main plans adjunctions by the mapping-space pairing with a contractible space of choices, and HTT Prop. 5.2.7.12; §6.2.2 and §9.1.3 here are kept as declared variants (README, "Boundary with GeneralizedCohomology §2.11").
- Scope: two open pull requests each add folders InfinityCategoryFoundations, CartesianFibrations and Straightening; this README's citations resolve only against the Kerodon-based ones, and its text does not say which pull request.
- Scope: the family index and its three Parts call this Part AdjunctionsAndLocalizations; the package folder is AdjointFunctorsAndLocalizations, and the other open family has a roadmap under the index's name (README lines 1844–1848, 1892–1894).
- Scope: Kerodon carries 269 of 279 distinct numbered locators; seven of thirteen layers (4, 5, 7, 10, 11, 12, 13) have the scope of exactly one section of its chapter 6; the family index describes this Part as "Kerodon, chapter 6".
- Licence: Kerodon is an online text without journal publication, read as the PDF of 25 June 2026 from its author's site; HTT is read from the author's revised PDF of 2017. `sources.toml` records both.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "020b5a1d74ce84dfb9bd27726f93f3942bc4ba4e", "job": "RT-AdjointFunctorsAndLocalizations~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
