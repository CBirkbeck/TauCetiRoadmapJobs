<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31424#issuecomment-7634941303 -->
Red team round 1 pass a (claude) of 9194eb8

Verdict: needs_changes

**Source independence:** 36 passages compared with 2 sources, none shared beyond statements the mathematics forces and two chains of implications each justified by one cited result; largest share Kerodon, about 270 of about 280 distinct locators; contents compared with Kerodon chapter 6: not one to one (pairs listed under "Copyright, licences and scope"), reported to the human reviewers as a fact.

**Research link:** Layers 2–6 are the adjunction theory of Lurie, Higher Topos Theory (2009), §5.2, in the unit and counit form of Lurie's Kerodon, chapter 6; Layers 8–13 are Kerodon's localization theory, which Kerodon chapters 7 and 8 use for cofinality and the Yoneda embedding. Rests on the README's "Downstream consumers" and on both sources as read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Ten "Parts of the family" that the README gives ownership or a consumer's role to exist nowhere

   A reader of "Scope and ownership" is told that left exact localizations, mates and Beck–Chevalley conditions for
   ∞-categories, relative ∞-categories and calculus of fractions, derived functors, homotopy coherent adjunctions and
   monads, duality in monoidal ∞-categories and monoidal localization each have an owner, and so will neither plan them
   nor ask where they are; and "Downstream consumers" (line 1799) says in the present tense that six of these Parts
   "build on the layers named". The names are RelativeCategoriesAndLocalization, CategoricalConstructions, Monads,
   PresentableCategories, MonoidalConstructions, DescentAndGiraud (lines 1799–1801 and 1854–1861), and OrdinaryCategories,
   CategoriesWithWeakEquivalencesAndFibrations, ModelCategoriesAsPresentations, MonoidalLocalizationAndRectification
   (lines 1858–1861). None of the ten is a folder on main, a roadmap of any open pull request (searched by name over the
   READMEs of all of them, both InfinityCategoryTheory families included), a package on the board, or a line of the merge
   order. The index of the family this roadmap belongs to (`InfinityCategoryTheory/README.md` at the head of the open pull
   request that adds InfinityCategoryFoundations, CartesianFibrations and Straightening) lists seven members only: those
   three, this one, and LimitsAndKanExtensions, YonedaEmbedding and AccessibleAndPresentable, the last three marked
   "planned" and without a folder. So the sentences that assign these subjects are unsupported, and the six "build on"
   clauses are false as written.

   Smallest repair, in the two places only. In "Downstream consumers", delete the bullet of line 1799–1801, and write the
   three bullets on LimitsAndKanExtensions, YonedaEmbedding and AccessibleAndPresentable as planned Parts of the family
   index ("the planned Part … would use …"). In the boundary paragraph of "Scope and ownership" (lines 1846–1861), keep
   the list of excluded subjects, since it tells the reader what this roadmap does not do, but say of each that it is
   outside this roadmap: for the subjects the family index assigns to its planned Parts 5–7 (limits and Kan extensions,
   the Yoneda embedding and `LFun(C, D) ≃ RFun(D, C)ᵒᵖ`, accessible and presentable ∞-categories with the adjoint functor
   theorem and factorization systems) name the planned Part; for the others (`Pr^L ≃ (Pr^R)ᵒᵖ`, left exact
   localizations, mates and adjointable squares of ∞-categories, relative ∞-categories and calculus of fractions, derived
   functors of model categories, homotopy coherent adjunctions and monads, duality in monoidal ∞-categories, monoidal
   localization, the comparison with Mathlib's adjunctions beyond the nerve Check) say that no roadmap of the repository
   plans them yet. The same repair removes "(the Parts … named)" from line 1801. No target, *Needs:* line or supplier
   contract cites any of the ten names, so nothing else changes.

One finding (R01, P2), four small corrections and one format note. The stated results, the Lean signatures, the
Checks and the locators that were tested are sound; the finding concerns ownership prose.

Source independence: 36 passages compared with 2 sources, none shared beyond statements the mathematics forces and two chains of implications each justified by one cited result; largest share Kerodon, about 270 of about 280 distinct locators; contents compared with Kerodon chapter 6: not one to one (pairs listed under "Copyright, licences and scope"), reported to the human reviewers as a fact.

Research link: Layers 2–6 are the adjunction theory of Lurie, Higher Topos Theory (2009), §5.2, in the unit and counit form of Lurie's Kerodon, chapter 6; Layers 8–13 are Kerodon's localization theory, which Kerodon chapters 7 and 8 use for cofinality and the Yoneda embedding. Rests on the README's "Downstream consumers" and on both sources as read.

## C01 — The docstring of `isLocalization_invertedEdges_of_fullyFaithful_rightAdjoint` cites a remark that says something else

`Suggested.lean` line 291 gives "Kerodon, Rem. 6.3.3.8" for the statement that a functor with a fully faithful right
adjoint is a localization at the morphisms it inverts. Remark 6.3.3.8 (tag 05ZS; Kerodon line 53803) says something else: a right adjoint of a localization functor is
automatically fully faithful.
The statement in the docstring is Prop. 6.3.3.7 (tag 04JL), (1) ⇒ (2), combined with Prop. 6.3.3.3 (tag 04JH), which
is how §9.1.1 and §9.1.3 of the README derive it, and HTT, Prop. 5.2.7.12 (p. 368), which states it directly for
`L : C → C`. Cite those in the docstring; the README's locator list for §9.1.3 may keep Rem. 6.3.3.8, which belongs
to the first clause.

## C02 — The family calls this Part AdjunctionsAndLocalizations, a name the README uses only for the other family's roadmap

The README says it is "the fourth Part of the InfinityCategoryTheory family" and that "Part CartesianFibrations
assigns to it" Lemma 6.2.5.6. A reader who opens the family index, or CartesianFibrations "Scope and ownership", or
the "Downstream consumers" of InfinityCategoryFoundations and Straightening, finds the fourth Part under the name
AdjunctionsAndLocalizations, and in this README that name occurs once, for the roadmap of the HTT-based family
(line 1863). Likewise the bullet on LocalizationOfDGCategories (line 1807): that roadmap draws its boundary against
"Part AdjunctionsAndLocalizations §2.4", which is a section of the HTT-based roadmap, not of this one. One sentence
in the summary would settle both: that the family index and its three Parts name this Part
AdjunctionsAndLocalizations, and that the roadmap of that name in the HTT-based family is a different text. (Which
name the folder finally carries is for the human reviewers, below.)

## C03 — The repleteness bullet of §2.1.2 rests on §2.2.1, which rests on §2.1.2

The API bullet "`LFun(C, D)` and `RFun(D, C)` are replete … (by §2.2.1 and §1.1.1)" (line 351) is proved by the
comparison with `h₂QCat`, whose *Needs:* line lists §2.1.2; the *Needs:* line of §2.1.2 lists §2.1.1 only. An
implementer of §2.1.2 cannot discharge the bullet there. Move the bullet to §2.2.2 (1), where uniqueness up to
isomorphism is already drawn from §2.2.1, or mark it in §2.1.2 as proved in §2.2.2. §5.1.2 and §6.2.3, which use
repleteness, then cite §2.2.2.

## C04 — The theorem on short morphisms is neither stated in `Suggested.lean` nor named in its docstring

§7.1.5 (Kerodon, Thm 6.2.7.10) is one of the three results the cited chapter calls a theorem; the other two (§11.1.4,
§13.2.4) are headline theorems, a whole layer exists for it, and the summary names the planned Yoneda Part as its
user. The README's own list of headline theorems leaves it out, and the module docstring's list of what is not stated
does not mention it, so a reader cannot tell whether it was judged minor or not statable. It looks statable with three
definitions on carriers at the pins (`SSet.slice`, `SSet.mappingSpace`, `SSet.Subcomplex`,
`SSet.innerAnodyneExtensions`): an `S`-optimal factorization, a class of short morphisms, and `C^short`. Either would
do: state it, or add one line to the docstring saying that §7.1.5 is not stated and why.

## N01 — Two definitions labelled 2.1.2 stand under the Layer 6 heading of `Suggested.lean`

`leftAdjointFunctors` and `rightAdjointFunctors` (lines 253–261) carry the label 2.1.2 and sit after the Layer 6
theorems; the file's section comments otherwise follow the README's order.

## The adversarial pass: `Suggested.lean`

All 36 declarations were read with their binders; the elaborated types were compared with the README statements
(nothing lost: the file has no `variable` line, every declaration carries its own binders, and each elaborated type
shows the instances its statement needs). Faces are
written `δ₁` = source, `δ₀` = target of an edge; `δ₂, δ₀, δ₁` = first, second and long edge of a 2-simplex.

| declaration | context and instances | instance tried and values on each side | result |
|---|---|---|---|
| `CompatibleUpToHomotopy` | `C D : SSet`, no instance | faces: `δ₁ η = id_C`, `δ₀ η = F ≫ G`; `δ₁ ε = G ≫ F`, `δ₀ ε = id_D`; (Z1) `δ₂ σ = (ihom C).map F η` (in `Fun(C, D)`, postcomposition), `δ₀ σ = (pre F).app D ε` (precomposition, `Fun(D, D) → Fun(C, D)`), `δ₁ σ` degenerate at `F`; (Z2) `δ₂ τ = (pre G).app C η`, `δ₀ τ = (ihom D).map G ε`. Agrees with Def. 6.2.1.1 read in the source. Posets `ℤ ⊆ ℝ`, `F = ⌈−⌉`, `G = ι`: `η_x : x ≤ ⌈x⌉`, `ε_n : ⌈n⌉ = n`; with the reversed variance (`δ₀ η = id`) no `η` exists since `⌈1/2⌉ = 1 ≰ 1/2`. | sound |
| `IsAdjunctionUnit`, `IsLeftAdjointTo`, `HasRightAdjoint`, `HasLeftAdjoint` | none | `C = D = ∅`: `Fun(∅, ∅) = Δ[0]`, both sides hold. `F = {1} : Δ[0] → Δ[1]`: a counit needs an edge `1 → 0`, none; `HasRightAdjoint` false, as §6.2.1 Check says. | sound |
| `twoMorphismOfEdge` | `X Y : QCat` | real body; source `f`, target `g` through `QCat.homEquiv_eq_mk` (declaration opened in Tau Ceti, `Quasicategory/CategoricalEquivalence.lean`). | sound |
| `compatibleUpToHomotopy_iff_exists_adjunction` | `C D : QCat` | the four face conjuncts are supplied by the `Edge` structures, so the left side is (Z1) ∧ (Z2); in a quasicategory a 2-simplex with edges `(a, b, c)` exists iff `[b] ∘ [a] = [c]`, and the triangle identities of a strict bicategory have identity unitors. `ℤ ⊆ ℝ`: both sides true for `(η, ε)` above; `F = G = id_{Δ[1]}`, `η = ε = id`: both true. Not a hypothesis-contains-conclusion statement: the right side is Mathlib's `Bicategory.Adjunction`. | sound |
| `hasRightAdjoint_iff_isLeftAdjoint` | `C D : QCat` | `{1} : Δ[0] → Δ[1]`: left false (above), right false (a right adjoint in `h₂QCat` would give `1 ≤ 0`). `N([1]) → Δ[0]`: both true (`G = 1`). Needs surjectivity of `homMk` (Tau Ceti `homMk_surjective`), so it is not one tactic from the previous theorem. | sound |
| `precompMappingSpace` | `[X.Quasicategory]` | `lift (const u) (𝟙) ≫ comp x y z : Hom(y, z) → Hom(x, y) ⊗ Hom(y, z) → Hom(x, z)`; `comp` opened in Tau Ceti (`MappingSpace/Composition.lean`): source `Hom(x, y) ⊗ Hom(y, z)`. Direction: contravariant in `u`, as §4.1.1. | sound |
| `IsLocalEquivalence`, `IsColocalEquivalence` | `[X.Quasicategory]`, predicate `P` | `ℤ ⊆ ℝ`, `u : 1/2 ≤ 1`: local (`1 ≤ n ⇔ 1/2 ≤ n` for integers `n`), not colocal (`n = 1`: `1 ≤ 1` but `1 ≰ 1/2`). `rightMappingSpace.postcomp w u : Hom^R(w, x) → Hom^R(w, y)` opened in Tau Ceti (`Postcomposition.lean`). `P = ∅`: every edge is local. | sound |
| `IsReflective`, `IsCoreflective` | same | `ℚ ⊆ ℝ`: no least rational `≥ √2`, not reflective. `P = ∅`, `X ≠ ∅`: not reflective (no `y`); `X = ∅`: reflective. Non-replete `{a}` in the two-object contractible groupoid: `a ≅ b` is local but `b ∉ P`; the reflection of `b` is `b → a`. | sound |
| `hasLeftAdjoint_ι_iff_isReflective`, `hasRightAdjoint_ι_iff_isCoreflective` | `[C.Quasicategory]` | `P = ∅`: `ι : ∅ → C` has a left adjoint iff `C = ∅` (a functor `C → ∅` exists iff `C = ∅`); right side the same. `ℤ ⊆ ℝ`: both true, `⌈−⌉` and `⌊−⌋`. `ℚ ⊆ ℝ`: both false. Non-replete `P` is allowed and the statement still holds (reflections are asked to land in `P`). | sound |
| `isLeftAdjointTo_iff_exists_bicartesianFibration` | `[C.Quasicategory] [D.Quasicategory]` | `⌈−⌉ ⊣ ι`: `M` = nerve of `ℝ ⊔ ℤ` with `x ≤ n`; `h(x, 0→1) = (x ≤ ⌈x⌉)` cocartesian, `h′(n, 0→1) = (n ≤ n)` cartesian. `{1} : Δ[0] → Δ[1]` with any `G`: the poset `{a, 0, 1}`, `a ≤ 1` only, has no cartesian lift at `0`, and any bicartesian `M` with these fibers would make `F` a left adjoint (§5.1.2); both sides false. `C = D = ∅`: `M = ∅`, both true. `M` is a quasicategory since `U` is an inner fibration over `Δ[1]`, so the fibers carry the instance. | sound |
| `commaEdge` | none | `coslice.homEquiv : (X ⟶ coslice p) ≃ {τ : join K X ⟶ C // inl ≫ τ = p}` (opened, `SimplicialSet/Coslice.lean`) with `K = X = Δ[0]`; the edge starts at `b`. | sound |
| `rightAdjointsWithUnit`, `leftAdjointsWithUnit` | none | `(pre F).app C : Fun(D, C) → Fun(C, C)` and `(ihom C).map G : Fun(C, D) → Fun(C, C)`; vertices `(G, η : id_C → G∘F)`, `(F, η : id_C → G∘F)`. | sound |
| `rightAdjointsWithUnit_contractible`, `leftAdjointsWithUnit_contractible` | both quasicategories | `F = {1} : Δ[0] → Δ[1]`: `A_F = Δ[0]`, its vertex is not a unit, the subcomplex is empty; `IsEmpty` holds, `HasRightAdjoint` false. `F = id_{N(Bℤ/2)}`: pairs `(G, η)` with `η` invertible, contractible, while the right adjoints alone have `π₁ = ℤ/2`. The empty simplicial set is a Kan complex and is not `IsWeaklyContractible` (opened: the class asks for `g : Fun(K, Z) → Z` with `const ≫ g ≃ id`, impossible for `Z = ∅`), so the disjunction is not redundant. | sound |
| `leftAdjointFunctors`, `rightAdjointFunctors` | none | full subcomplexes on `HasRightAdjoint`, `HasLeftAdjoint`. | sound |
| `exists_homotopyEquiv_core_leftAdjointFunctors` | both quasicategories | variance: a morphism of `Adj(C, D)` is `(α : F → F′, β : G → G′)` with `(β ∗ α) ∘ η ≃ η′`, covariant in both, so the cores are equivalent without an opposite; on `π₁`, `β` is the inverse of the conjugate of `α`. `C = D = N(BG₀)`: both cores are the same space and `φ ≃ id`. The third conjunct ties `φ` to the adjunction, so the statement is not "two arbitrary homotopy equivalent Kan complexes". | sound |
| `invertedEdges` | none | `N([1]) → Δ[0]`: all edges. | sound |
| `exists_fullyFaithful_rightAdjoint_iff`, `exists_fullyFaithful_leftAdjoint_iff` | both quasicategories | `{z < x, z < y} → Δ[1]`, `z, y ↦ 0`, `x ↦ 1`: a localization at `z ≤ y`, no right adjoint (no greatest element), left side false, right side false by its second conjunct. `N([1]) → Δ[0]`: right adjoint `1` and left adjoint `0`, both fully faithful; localization at all edges. `K(ℤ, 2) → Δ[0]`: no adjoint; both sides false. | sound |
| `isLocalization_invertedEdges_of_fullyFaithful_rightAdjoint` | both quasicategories | `⌈−⌉ : N(ℝ) → N(ℤ)`: `W_F = {x ≤ y : ⌈x⌉ = ⌈y⌉}`. Docstring locator: C01. | sound |
| `IsLocalObject`, `IsLocalizing` | `[X.Quasicategory]` | `ℝ`, `W = {⌈x⌉ = ⌈y⌉}`: local objects `ℤ`, localizing. `W′ = {⌊x⌋ = ⌊y⌋}`: (1), (2) hold, no local object (`c` fails for `c ≤ c + δ`), not localizing. Two-out-of-three is stated for the three edges of every 2-simplex, as Def. 6.2.3.11. | sound |
| `isLocalizing_tfae` | `[X.Quasicategory]` | `W′` above: (a) false (local objects `∅`), (b) false (the objects of a reflective `P` are local for its local equivalences, and a reflective `P ⊆ ℝ` is nonempty, while `W′` has no local object), (c) false, (d) false by (3). `N([1])`, `W` = all edges: all four true, local objects `{1}`. (d) in Lean: `δ₀ σ ∈ W → (δ₂ σ ∈ W ↔ δ₁ σ ∈ W)`, which is (2⁻) of Lemma 6.2.4.1. | sound |
| `fiberMap` | none | real body through `fiber.lift`; target the fiber over `F′ c`. | sound |
| `isLocalization_of_fiberwise` | `[CoCartesianFibration U] [CoCartesianFibration U′]` | `C = C′ = Δ[0]`, `W = ∅`: the conclusion is the hypothesis `hfib`. `W_c = ∅`, `W = ∅`, all `F_c` and `F′` equivalences: the fiberwise equivalence theorem. `E = C × K → C` with `K` weakly contractible ∞-category, `E′ = C′ = C`: localization at the edges with degenerate image, agreeing with §8.3.1. Hypotheses (1)–(4) of Thm 6.3.4.1 all present. | sound |
| `IsUniversallyLocalizing` | none | `∂Δ[2] → Δ[0]`: not even a localization at `S′ = Δ[0]` (not a weak homotopy equivalence). `Δ[n] → Δ[0]`: yes. | sound |
| `exists_isUniversallyLocalizing_nerve`, `…_of_finite` | `S : SSet.{u}`, `A : Type u` | `S = ∅`: `A = ∅`. `S = Δ[1]`: `A = Chain[1]`, the map is a localization at `{1} ⊂ {0, 1}`. `S` = the circle: needs the resolution of §13.2.3, finite. Neither statement implies the other. | sound |

Padding: none found. Each theorem is a numbered result of the sources or (the two on spaces of adjoints and the one on
cores) a statement of §6.2 with a multi-step route; none follows by one tactic or one library lemma, and no
declaration mirrors a Check.

## The adversarial pass: README targets

One row per target or group of targets with the instance that was computed; where no instance was computed the row
says what was compared instead.

| statement | instances tried | values on each side | result |
|---|---|---|---|
| Conventions, duals | `A = Bool` in endofunctors of `Type` | `ExactPairing (− × A) (A → −)`: `coev : 𝟭 → (T ↦ (A → T × A))`, `ev : ((A → T) × A) → T`, the adjunction `(− × A) ⊣ (A → −)`; the reverse would make `A → −` preserve `Unit ⊔ Unit`: 4 elements against 2 | sound |
| Conventions, localization witness | `{z < x, z < y} → Δ[1]` | collapsing `z ≤ y` leaves one edge; no greatest element, no right adjoint | sound |
| §1.1.1–§1.1.3 | diagrammatic rewriting of Kerodon's `g ∘ f` | right-adjunct map `(c ≫ f ⟶ d) → (c ⟶ d ≫ g)` is `homEquiv₂` (opened: `(g ≫ l ⟶ h) ≃ (g ⟶ h ≫ r)`); `homEquiv₁ : (g ⟶ l ≫ h) ≃ (r ≫ g ⟶ h)` is §1.1.3 (2); 1-cell opposite sends units to units with roles exchanged (Rem. 6.1.1.3), 2-cell dual exchanges units and counits (Rem. 6.1.1.4), both read | sound |
| §1.2.1 and Layer 1 example | `⌈−⌉ ⊣ ι`, `g′(n) = n + 1` | `x ≤ ⌈x⌉ + 1` holds; `β : n ≤ n + 1` not invertible; `1/2 ≤ g′(0) = 1` while `⌈1/2⌉ = 1 ≰ 0` | sound |
| §1.3.1 and its Check | `{1} ⊆ [1]`, `{0} ⊆ [1]` | `const ⊣ incl_{1}`: unit `0 ≤ 1` not invertible, counit identity; `incl_{0} ⊣ const`: unit identity, counit `0 ≤ 1` not invertible | sound |
| §1.3.2, §1.3.3 | translation of Prop. 6.1.4.6, 6.1.4.7 | `η ▷ f`, `g ◁ η` are Kerodon's `id_f ∘ η`, `η ∘ id_g`; conditions (1), (1′), (2), (2′), (3), (3′) match the source in order and content | sound |
| §1.4.1, §1.4.2 | `MonoidalSingleObj`, `Vect_k` | `ev : X ⊗ Y → 𝟙` is a counit `g ≫ f → 𝟙` with `g = X`, `f = Y`; (1) of §1.4.1 is (2) of §1.1.3 and conversely; `Hom(W, V*) ≅ Hom(V ⊗ W, k)` for every `V` | sound |
| §2.1.1, §2.1.2 and Check | `ℤ ⊆ ℝ` | `x ≤ ⌈x⌉` exists, `x ≤ ⌊x⌋` fails at `1/2` | sound; C03 on the repleteness bullet |
| §2.2.1–§2.2.4 | `ℤ ⊆ ℝ`; `F ⊣ G`, `E` arbitrary | `G^* H = H ∘ G`, `F^* G^* H = H ∘ G ∘ F`, unit `H η`; counit `K ε : K ∘ F ∘ G → K` | sound |
| §2.3.1, §2.3.2 and Check | `Δ[0] ⇄ K(ℤ, 2)` | `hX` is a contractible groupoid (`π₁ = 0`), so `hF ⊣ hG`; `π₂ = ℤ`, so `F` is not a homotopy equivalence and not a left adjoint; `F` has no right adjoint, the dropped hypothesis | sound |
| §3.1.1, §3.1.2 | `ℤ ⊆ ℝ` | `⌈x⌉ ≤ n ⇔ x ≤ n` | sound |
| §4.1.1–§4.1.4 | `ℤ ⊆ ℝ`, the groupoid Check | as in the Lean table; §4.1.3 (1)–(5) compared with Prop. 6.2.2.15 | sound |
| §4.2.1–§4.2.4 | `ℤ ⊆ ℝ`, `L = ⌈−⌉` | `L(η_x) : ⌈x⌉ = ⌈⌈x⌉⌉`; `η_n` identity; (3) ⇒ hypotheses of §1.3.2 with `f = L`, `g = ι` | sound |
| §4.3.1–§4.3.3 and Check | `L(x) = x + 1` | `η_{L x} : x + 1 ≤ x + 2` not invertible | sound |
| §4.4.1, §4.4.2 | compared with Ex. 6.2.2.3, 6.2.2.12, Variant 6.2.2.13 | `Fun(D, X)^≃ = Fun(D, X)` for Kan `X`; `n ≥ −1` and "local `(n − 1)`-truncation" as in the source | sound |
| §5.1.1–§5.1.3 and Check | the two relative joins of the Lean table | as there | sound |
| §5.2.1 Check | `{x, y, z}` over `[2]` | `Hom(x, y) = ∅`, `Hom(x, z) ×_{Hom(0, 2)} Hom(0, 1) = pt`; over `{1 < 2}` the edge is cartesian | sound |
| §5.2.2 | compared with Cor. 6.2.5.5, Prop. 6.2.5.7 | no instance computed | compared only |
| §6.1.1–§6.1.3 | route of §6.1.2 (2) ⇒ (3) recomputed | `f ↦ v ∘ F(f)` followed by `g ↦ G(g) ∘ η_Z` is `f ↦ G(v) ∘ η_{G Y} ∘ f ≃ f` | sound |
| §6.1.4 and Check | `D = {⊥, d, e, x, y}`, `C = [1]` | `F(0) = ⊥`, `F(1) = e`; slice at `d`: `{⊥, d} → {0}` has `0 ↦ ⊥`; coslice at `d`: `{d, x, y} → [1]` would need a least element of `{x, y}`; dual at `1`: `{1} → {e, x, y}` has the constant right adjoint | sound (the source's own statement says "coslice"; see Source issues) |
| §6.2.1 and Check | `F ⊣ G`; `{1} : Δ[0] → Δ[1]` | `Hom((G, η), (G′, η′))` = fiber of `β ↦ (β F) ∘ η`, the adjunct map of `G^* ⊣ F^*` at `(id_C, G′)`; `A_F = pt` with non-unit vertex | sound |
| §6.2.2 Check | `N(Bℤ/2)` | natural automorphisms of `id` = centre = `ℤ/2` | sound |
| §6.2.3 | see Lean table | isofibration, fiber `A_F^{unit}` | sound |
| §7.1.1–§7.1.5, Check, examples | `[n]` with `S = {i → i, i → i + 1}`; all morphisms | (2): `i → k`, `j → k` short give `i → j` short; optimal factorization of `i → k` (`k > i + 1`) is `i → k − 1 → k`: `Hom_{/k}(k − 1, j) → Hom_{/k}(i, j)` is `pt → pt` for `j = k − 1, k`; for `S` = everything the optimal factorization of `f` is `(id, f)`, not `(f, id)` (`[1]`, `f = (0 → 1)`: `Hom_{/1}(id_1, f) = ∅`, `Hom_{/1}(f, f) = pt`) | sound |
| §8.1.1–§8.1.5 and Check | `N(ℕ)`, `∂Δ[2]` | initial vertex; `∂Δ[2]` not weakly contractible (Tau Ceti theorem opened) | sound |
| §8.2.1–§8.2.4 and Check | circle; `Q` | `Δ[1] → Δ[1]/∂Δ[1]` is not a monomorphism; `Q`: 2 vertices, 4 edges, 4 triangles, 1 tetrahedron = 11 nondegenerate simplices; two-out-of-six on `0 → 1 → 2 → 3` | sound |
| §8.2.5–§8.2.7, §8.3.1 | compared with Prop. 6.3.2.11–6.3.2.13, 6.3.4.6 | no instance computed | compared only |
| §8.3.2 | variance check | postcomposition preserves `W`-inverting functors and commutes strictly with precomposition | sound |
| §9.1.1–§9.1.4 and Checks | Kan `C → Δ[0]`; `N([1]) → Δ[0]` | Rem. 6.3.3.2 read; adjoints `1` and `0`; route (2) ⇒ (1): in the 1-cell opposite the adjunction is `Gᵒᵖ ⊣ Fᵒᵖ` and (3) of §1.3.3 is precomposition with `F` | sound |
| §9.2.1–§9.2.6 and Checks | `W`, `W′` on `ℝ`; `N([1])` | as in the Lean table; `W′`-colocal objects: `n ≤ x ⇔ n ≤ ⌊x⌋`; local `{1}`, colocal `{0}`; recognition lemma re-derived from (1), (2⁻), (3) | sound |
| §10.1.1–§10.1.5 and examples | `Δ[1] × K → Δ[1]` with `K′ ⊆ K` reflective; `C′ = {1}` | `(0 → 1, id_x)` is not local for `Δ[1] × K′` (`Hom((1, x), (0, z)) = ∅`), agreeing with "`U(w)` an isomorphism"; for `{1} × K` the reflection is `(0, x) → (1, x)` | sound |
| §11.1.1–§11.1.4 and Check | as in the Lean table | as there | sound |
| §12.1.1–§12.1.4, §12.1.6–§12.1.9 | `Δ[n]`, `∂Δ[2]`; trivial Kan fibrations | as in the Lean table | sound |
| §12.1.5 | `n = 0, 1, 2` | `∅`; two points; Tau Ceti's theorem; the sphere theorem opened: `[FiniteDimensional ℝ E]`, no dimension hypothesis | sound |
| §13.1.1, §13.1.2 and Check | `Δ[1]`, `Δ[n]` | `u(i) = {0, …, i}`, `S ⊆ {0, …, max S}`; `α → u(im α)` is the surjection onto the image | sound |
| §13.2.1–§13.2.4 | products, circle | a nondegenerate simplex `(σ, τ)` of a product factors through `Δ[a] × Δ[b]`, the nerve of a poset; the circle's edge is not a monomorphism | sound |

## Dependency check

    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. The four supplier roadmaps are InfinityCategoryFoundations, CartesianFibrations and
Straightening (new folders of one open pull request) and Part KanQuillen of ModelCategoryTheory (a new folder of
another); each was read at its head.

## Supplier citations

280 citations in the layers and Conventions; every cited section exists at the supplier's head, and wherever the
citation carries a Kerodon tag the cited unit states the result with that tag. 39 units were read in full against
their use (marked "unit read"). In the other rows, "unit found" means: the unit was located at the supplier's head and,
where the citation gives a Kerodon tag, the unit states that tagged result; its hypotheses were not read line by line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | InfinityCategoryFoundations §7.9.1 | yes | yes (unit read) | |
| Conventions | InfinityCategoryFoundations §10.1 | yes | yes (unit found) | |
| Conventions | InfinityCategoryFoundations §10.4 | yes | yes (unit found) | |
| Conventions | CartesianFibrations Layer 1 | yes | yes (unit found) | |
| Conventions | InfinityCategoryFoundations Layer 14 | yes | yes (unit found) | |
| Conventions | InfinityCategoryFoundations §14.3.6 | yes | yes (unit read) | |
| Conventions | Straightening §5.7.9 | yes | yes (unit read) | |
| Conventions | CartesianFibrations §3.1 | yes | yes (unit found) | |
| §2.2.1 | InfinityCategoryFoundations §7.9.1 | yes | yes (unit read) | |
| §2.2.1 | InfinityCategoryFoundations §7.9.3 | yes | yes (unit read) | |
| §2.2.3 | InfinityCategoryFoundations §1.1 | yes | yes (unit found) | |
| §2.2.3 | InfinityCategoryFoundations §7.9.1 | yes | yes (unit read) | |
| §2.2.3 | InfinityCategoryFoundations §7.9.5 | yes | yes (unit read) | |
| §2.2.4 | InfinityCategoryFoundations §5.2 | yes | yes (unit found) | |
| §2.2.4 | InfinityCategoryFoundations §7.9.1 | yes | yes (unit read) | |
| §2.3.1 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §2.3.1 | InfinityCategoryFoundations §7.3 | yes | yes (unit found) | |
| §2.3.2 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §2.3.2 | InfinityCategoryFoundations §7.9.4 | yes | yes (unit found) | |
| Layer 3 | InfinityCategoryFoundations Layer 10 | yes | yes (unit found) | |
| §3.1.1 | InfinityCategoryFoundations §10.1.1 | yes | yes (unit found) | |
| §3.1.1 | InfinityCategoryFoundations §10.1 | yes | yes (unit found) | |
| §3.1.1 | InfinityCategoryFoundations §10.4 | yes | yes (unit found) | |
| §3.1.2 | InfinityCategoryFoundations §11.2 | yes | yes (unit found) | |
| §3.1.2 | InfinityCategoryFoundations Layer 3 | yes | yes (unit found) | |
| §3.1.2 | InfinityCategoryFoundations §10.1 | yes | yes (unit found) | |
| §3.1.2 | InfinityCategoryFoundations §10.4 | yes | yes (unit found) | |
| §3.1.2 | InfinityCategoryFoundations §11.1 | yes | yes (unit found) | |
| §4.1.1 | InfinityCategoryFoundations §10.1 | yes | yes (unit found) | |
| §4.1.1 | InfinityCategoryFoundations §10.4 | yes | yes (unit found) | |
| §4.1.1 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §4.1.2 | InfinityCategoryFoundations §10.1 | yes | yes (unit found) | |
| §4.1.2 | InfinityCategoryFoundations §11.3 | yes | yes (unit found) | |
| §4.1.3 | InfinityCategoryFoundations §10.4.9 | yes | yes (unit read) | |
| §4.1.3 | CartesianFibrations §2.3 | yes | yes (unit found) | |
| §4.1.3 | InfinityCategoryFoundations §5.6 | yes | yes (unit found) | |
| §4.1.3 | InfinityCategoryFoundations §7.6 | yes | yes (unit found) | |
| §4.1.4 | InfinityCategoryFoundations §5.6 | yes | yes (unit found) | |
| §4.2.1 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §4.2.2 | CartesianFibrations §1.2.3 | yes | yes (unit read) | |
| §4.2.2 | CartesianFibrations §3.1.6 | yes | yes (unit read) | |
| §4.2.2 | CartesianFibrations §1.3.1 | yes | yes (unit found) | |
| §4.2.2 | CartesianFibrations §3.1.3 | yes | yes (unit found) | |
| §4.2.3 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §4.2.3 | InfinityCategoryFoundations §10.1 | yes | yes (unit found) | |
| §4.2.3 | InfinityCategoryFoundations §12.1 | yes | yes (unit found) | |
| §4.3.1 | InfinityCategoryFoundations §12.3 | yes | yes (unit found) | |
| §4.3.1 | InfinityCategoryFoundations §12.1 | yes | yes (unit found) | |
| §4.3.2 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §4.3.2 | InfinityCategoryFoundations §12.1.7 | yes | yes (unit found) | |
| §4.3.3 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §4.4.1 | Straightening §3.1 | yes | yes (unit found) | |
| §4.4.1 | KanQuillen §2.2.2 | yes | yes (unit read) | |
| §4.4.1 | KanQuillen §2.2.3 | yes | yes (unit read) | |
| §4.4.1 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §3.3.19 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §12.3 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §13.1 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §10.5 | yes | yes (unit found) | |
| §4.4.2 | Straightening §3.1 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §1.3 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §3.3 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §5.6 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §7.6 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §10.1 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §10.4 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §11.3 | yes | yes (unit found) | |
| §4.4.2 | InfinityCategoryFoundations §12.1 | yes | yes (unit found) | |
| §4.4.2 | CartesianFibrations §1.2.3 | yes | yes (unit read) | |
| §4.4.2 | CartesianFibrations §1.3.1 | yes | yes (unit found) | |
| §4.4.2 | CartesianFibrations §2.3 | yes | yes (unit found) | |
| §4.4.2 | CartesianFibrations §3.1.3 | yes | yes (unit found) | |
| §4.4.2 | CartesianFibrations §3.1.6 | yes | yes (unit read) | |
| §5.1.1 | CartesianFibrations §1.2.3 | yes | yes (unit read) | |
| §5.1.1 | CartesianFibrations §1.3.1 | yes | yes (unit found) | |
| §5.1.1 | CartesianFibrations §3.1.3 | yes | yes (unit found) | |
| §5.1.1 | CartesianFibrations §3.1.8 | yes | yes (unit found) | |
| §5.1.2 | CartesianFibrations §3.1.9 | yes | yes (unit read) | |
| §5.1.2 | CartesianFibrations §1.2.3 | yes | yes (unit read) | |
| §5.1.2 | CartesianFibrations §3.1.6 | yes | yes (unit read) | |
| §5.1.3 | CartesianFibrations §3.2 | yes | yes (unit found) | |
| §5.1.3 | CartesianFibrations §3.2.10 | yes | yes (unit read) | |
| §5.1.3 | CartesianFibrations §3.1.9 | yes | yes (unit read) | |
| §5.1.3 | CartesianFibrations §3.2.15 | yes | yes (unit read) | |
| §5.1.3 | CartesianFibrations §3.1.6 | yes | yes (unit read) | |
| §5.1.3 | CartesianFibrations §3.2.1 | yes | yes (unit found) | |
| §5.2.1 | CartesianFibrations §1.1.4 | yes | yes (unit found) | |
| §5.2.1 | CartesianFibrations §1.2.3 | yes | yes (unit read) | |
| §5.2.1 | CartesianFibrations §1.2.12 | yes | yes (unit read) | |
| §5.2.1 | CartesianFibrations §1.2.1 | yes | yes (unit found) | |
| §5.2.1 | CartesianFibrations §1.2.7 | yes | yes (unit found) | |
| §5.2.1 | CartesianFibrations §1.3.1 | yes | yes (unit found) | |
| §5.2.2 | CartesianFibrations §2.1.1 | yes | yes (unit found) | |
| §5.2.2 | CartesianFibrations §3.1.3 | yes | yes (unit found) | |
| §5.2.2 | CartesianFibrations §3.1.8 | yes | yes (unit found) | |
| §5.2.2 | CartesianFibrations §1.1.4 | yes | yes (unit found) | |
| §5.2.2 | CartesianFibrations §1.2 | yes | yes (unit found) | |
| §5.2.2 | CartesianFibrations §1.3.1 | yes | yes (unit found) | |
| §5.2.2 | CartesianFibrations §3.1 | yes | yes (unit found) | |
| §5.2.2 | CartesianFibrations §3.2 | yes | yes (unit found) | |
| §6.1.1 | CartesianFibrations §3.2.11 | yes | yes (unit read) | |
| §6.1.1 | CartesianFibrations §1.2.3 | yes | yes (unit read) | |
| §6.1.1 | CartesianFibrations §3.2.7 | yes | yes (unit found) | |
| §6.1.2 | InfinityCategoryFoundations §10.4 | yes | yes (unit found) | |
| §6.1.3 | Straightening §5.7.3 | yes | yes (unit read) | |
| §6.1.3 | Straightening §5.7.1 | yes | yes (unit found) | |
| §6.1.3 | Straightening §5.7.8 | yes | yes (unit read) | |
| §6.1.3 | Straightening §4.2.1 | yes | yes (unit found) | |
| §6.1.3 | CartesianFibrations §7.3 | yes | yes (unit found) | |
| §6.1.3 | Straightening §5.7.4 | yes | yes (unit found) | |
| §6.1.3 | Straightening §5.7.9 | yes | yes (unit read) | |
| §6.1.3 | InfinityCategoryFoundations §5.6 | yes | yes (unit found) | |
| §6.1.3 | InfinityCategoryFoundations §11.3 | yes | yes (unit found) | |
| §6.1.4 | InfinityCategoryFoundations §11.3.11 | yes | yes (unit read) | |
| §6.1.4 | InfinityCategoryFoundations §10.3.9 | yes | yes (unit read) | |
| §6.2.1 | InfinityCategoryFoundations §10.4.10 | yes | yes (unit read) | |
| §6.2.1 | InfinityCategoryFoundations §5.6 | yes | yes (unit found) | |
| §6.2.1 | InfinityCategoryFoundations §12.1.8 | yes | yes (unit read) | |
| §6.2.1 | InfinityCategoryFoundations §12.1.9 | yes | yes (unit read) | |
| §6.2.1 | InfinityCategoryFoundations §11.3.1 | yes | yes (unit read) | |
| §6.2.1 | InfinityCategoryFoundations §10.3.9 | yes | yes (unit read) | |
| §6.2.1 | InfinityCategoryFoundations §11.3.9 | yes | yes (unit found) | |
| §6.2.2 | InfinityCategoryFoundations §11.3.8 | yes | yes (unit read) | |
| §6.2.3 | InfinityCategoryFoundations §7.2.20 | yes | yes (unit read) | |
| §6.2.3 | InfinityCategoryFoundations §1.3.15 | yes | yes (unit read) | |
| §6.2.3 | InfinityCategoryFoundations §5.6 | yes | yes (unit found) | |
| §6.2.3 | InfinityCategoryFoundations §7.1 | yes | yes (unit found) | |
| §6.2.3 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §6.2.3 | InfinityCategoryFoundations §10.3 | yes | yes (unit found) | |
| §6.2.3 | InfinityCategoryFoundations §10.4 | yes | yes (unit found) | |
| §6.2.3 | InfinityCategoryFoundations §11.3 | yes | yes (unit found) | |
| §6.2.3 | InfinityCategoryFoundations §12.1 | yes | yes (unit found) | |
| §6.2.3 | CartesianFibrations §1.2.3 | yes | yes (unit read) | |
| §6.2.3 | CartesianFibrations §3.2.7 | yes | yes (unit found) | |
| §6.2.3 | CartesianFibrations §3.2.11 | yes | yes (unit read) | |
| §6.2.3 | CartesianFibrations §7.3 | yes | yes (unit found) | |
| §6.2.3 | Straightening §4.2.1 | yes | yes (unit found) | |
| §6.2.3 | Straightening §5.7 | yes | yes (unit found) | |
| §7.1.1 | InfinityCategoryFoundations §10.1 | yes | yes (unit found) | |
| §7.1.1 | InfinityCategoryFoundations §10.4 | yes | yes (unit found) | |
| §7.1.4 | InfinityCategoryFoundations §5.6 | yes | yes (unit found) | |
| §7.1.5 | InfinityCategoryFoundations §14.0 | yes | yes (unit found) | |
| §7.1.5 | InfinityCategoryFoundations §1.1 | yes | yes (unit found) | |
| §7.1.5 | InfinityCategoryFoundations §7.1.3 | yes | yes (unit found) | |
| §7.1.5 | InfinityCategoryFoundations §5.2 | yes | yes (unit found) | |
| §7.1.5 | InfinityCategoryFoundations §5.6 | yes | yes (unit found) | |
| §7.1.5 | InfinityCategoryFoundations §10.1 | yes | yes (unit found) | |
| §7.1.5 | InfinityCategoryFoundations §10.4 | yes | yes (unit found) | |
| §8.1.1 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §8.1.1 | InfinityCategoryFoundations §7.9.4 | yes | yes (unit found) | |
| §8.1.2 | InfinityCategoryFoundations §7.3 | yes | yes (unit found) | |
| §8.1.2 | InfinityCategoryFoundations §12.3 | yes | yes (unit found) | |
| §8.1.2 | InfinityCategoryFoundations §7.9.4 | yes | yes (unit found) | |
| §8.1.3 | InfinityCategoryFoundations §7.7.5 | yes | yes (unit found) | |
| §8.1.3 | InfinityCategoryFoundations §8.2.16 | yes | yes (unit found) | |
| §8.1.3 | InfinityCategoryFoundations §7.9.8 | yes | yes (unit found) | |
| §8.1.4 | InfinityCategoryFoundations §7.2.13 | yes | yes (unit found) | |
| §8.1.4 | KanQuillen §2.2.2 | yes | yes (unit read) | |
| §8.1.4 | KanQuillen §2.2.3 | yes | yes (unit read) | |
| §8.1.4 | InfinityCategoryFoundations §7.9.8 | yes | yes (unit found) | |
| §8.1.4 | InfinityCategoryFoundations §11.3.15 | yes | yes (unit read) | |
| §8.1.5 | InfinityCategoryFoundations §8.2.17 | yes | yes (unit found) | |
| §8.2.1 | InfinityCategoryFoundations §8.2 | yes | yes (unit found) | |
| §8.2.1 | InfinityCategoryFoundations §8.2.10 | yes | yes (unit found) | |
| §8.2.1 | InfinityCategoryFoundations §8.2.12 | yes | yes (unit found) | |
| §8.2.1 | InfinityCategoryFoundations §8.2.14 | yes | yes (unit found) | |
| §8.2.2 | InfinityCategoryFoundations §8.2.31 | yes | yes (unit read) | |
| §8.2.3 | Straightening §1.4.2 | yes | yes (unit read) | |
| §8.2.4 | InfinityCategoryFoundations §8.2.31 | yes | yes (unit read) | |
| §8.2.4 | InfinityCategoryFoundations §14.1.2 | yes | yes (unit found) | |
| §8.2.5 | InfinityCategoryFoundations §5.2.3 | yes | yes (unit found) | |
| §8.2.6 | InfinityCategoryFoundations §13.3.7 | yes | yes (unit read) | |
| §8.2.7 | InfinityCategoryFoundations §14.2.2 | yes | yes (unit found) | |
| §8.2.7 | InfinityCategoryFoundations §14.2.4 | yes | yes (unit found) | |
| §8.2.7 | InfinityCategoryFoundations §14.1.8 | yes | yes (unit found) | |
| §8.3.1 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §8.3.2 | Straightening §3.1.1 | yes | yes (unit read) | |
| §8.3.2 | Straightening §7.0.1 | yes | yes (unit read) | |
| §8.3.2 | InfinityCategoryFoundations §1.3 | yes | yes (unit found) | |
| §8.3.2 | InfinityCategoryFoundations §5.2.3 | yes | yes (unit found) | |
| §8.3.2 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §8.3.2 | InfinityCategoryFoundations §7.3 | yes | yes (unit found) | |
| §8.3.2 | InfinityCategoryFoundations §7.7.5 | yes | yes (unit found) | |
| §8.3.2 | InfinityCategoryFoundations §7.9 | yes | yes (unit found) | |
| §8.3.2 | InfinityCategoryFoundations §8.2 | yes | yes (unit found) | |
| §8.3.2 | InfinityCategoryFoundations §11.3.15 | yes | yes (unit read) | |
| §8.3.2 | InfinityCategoryFoundations §12.3 | yes | yes (unit found) | |
| §8.3.2 | InfinityCategoryFoundations §13.3.7 | yes | yes (unit read) | |
| §8.3.2 | InfinityCategoryFoundations Layer 14 | yes | yes (unit found) | |
| §8.3.2 | Straightening §1.3 | yes | yes (unit found) | |
| §9.1.3 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §9.1.4 | InfinityCategoryFoundations §12.1 | yes | yes (unit found) | |
| §9.2.1 | InfinityCategoryFoundations §10.4.10 | yes | yes (unit read) | |
| §9.2.1 | InfinityCategoryFoundations §10.1 | yes | yes (unit found) | |
| §9.2.1 | InfinityCategoryFoundations §10.4 | yes | yes (unit found) | |
| §9.2.6 | InfinityCategoryFoundations §7.2 | yes | yes (unit found) | |
| §9.2.6 | InfinityCategoryFoundations §10.1 | yes | yes (unit found) | |
| §9.2.6 | InfinityCategoryFoundations §10.4 | yes | yes (unit found) | |
| §9.2.6 | InfinityCategoryFoundations §12.1 | yes | yes (unit found) | |
| §10.1.1 | CartesianFibrations §1.2.1 | yes | yes (unit found) | |
| §10.1.1 | InfinityCategoryFoundations §2.1.13 | yes | yes (unit read) | |
| §10.1.1 | CartesianFibrations §1.1.3 | yes | yes (unit found) | |
| §10.1.1 | CartesianFibrations §4.1.1 | yes | yes (unit found) | |
| §10.1.1 | CartesianFibrations §1.2.4 | yes | yes (unit found) | |
| §10.1.1 | CartesianFibrations §1.3.1 | yes | yes (unit found) | |
| §10.1.1 | InfinityCategoryFoundations §10.4.5 | yes | yes (unit found) | |
| §10.1.2 | InfinityCategoryFoundations §1.3.13 | yes | yes (unit found) | |
| §10.1.2 | CartesianFibrations §1.2.3 | yes | yes (unit read) | |
| §10.1.2 | CartesianFibrations §3.1.6 | yes | yes (unit read) | |
| §10.1.2 | CartesianFibrations §1.2.9 | yes | yes (unit found) | |
| §10.1.2 | InfinityCategoryFoundations §10.1.9 | yes | yes (unit found) | |
| §10.1.2 | InfinityCategoryFoundations §10.4.5 | yes | yes (unit found) | |
| §10.1.3 | CartesianFibrations §1.2.3 | yes | yes (unit read) | |
| §10.1.3 | CartesianFibrations §3.1.9 | yes | yes (unit read) | |
| §10.1.4 | InfinityCategoryFoundations §10.3.1 | yes | yes (unit found) | |
| §10.1.4 | InfinityCategoryFoundations §2.1.2 | yes | yes (unit found) | |
| §10.1.4 | CartesianFibrations §7.4.3 | yes | yes (unit read) | |
| §10.1.4 | InfinityCategoryFoundations §11.3.12 | yes | yes (unit read) | |
| §10.1.5 | CartesianFibrations §1.1.1 | yes | yes (unit found) | |
| §10.1.5 | CartesianFibrations §7.4.3 | yes | yes (unit read) | |
| §10.1.5 | CartesianFibrations §1.1 | yes | yes (unit found) | |
| §10.1.5 | CartesianFibrations §1.2 | yes | yes (unit found) | |
| §10.1.5 | CartesianFibrations §1.3.1 | yes | yes (unit found) | |
| §10.1.5 | CartesianFibrations §3.1.6 | yes | yes (unit read) | |
| §10.1.5 | CartesianFibrations §3.1.9 | yes | yes (unit read) | |
| §10.1.5 | InfinityCategoryFoundations §1.3.13 | yes | yes (unit found) | |
| §10.1.5 | InfinityCategoryFoundations §2.1 | yes | yes (unit found) | |
| §10.1.5 | InfinityCategoryFoundations §10.1 | yes | yes (unit found) | |
| §10.1.5 | InfinityCategoryFoundations §10.3 | yes | yes (unit found) | |
| §10.1.5 | InfinityCategoryFoundations §10.4 | yes | yes (unit found) | |
| §10.1.5 | InfinityCategoryFoundations §11.3 | yes | yes (unit found) | |
| Layer 11 | CartesianFibrations §2.2.3 | yes | yes (unit found) | |
| §11.1.1 | InfinityCategoryFoundations §8.3.10 | yes | yes (unit found) | |
| §11.1.1 | CartesianFibrations §6.1.6 | yes | yes (unit read) | |
| §11.1.1 | CartesianFibrations §1.3.12 | yes | yes (unit found) | |
| §11.1.1 | CartesianFibrations §6.1.7 | yes | yes (unit found) | |
| §11.1.1 | CartesianFibrations §7.3.3 | yes | yes (unit found) | |
| §11.1.1 | CartesianFibrations §2.3.10 | yes | yes (unit read) | |
| §11.1.3 | InfinityCategoryFoundations §5.2.3 | yes | yes (unit found) | |
| §11.1.3 | CartesianFibrations §6.3.1 | yes | yes (unit found) | |
| §11.1.3 | CartesianFibrations §6.1.4 | yes | yes (unit found) | |
| §11.1.3 | CartesianFibrations §6.1.6 | yes | yes (unit read) | |
| §11.1.3 | CartesianFibrations §1.1.3 | yes | yes (unit found) | |
| §11.1.3 | CartesianFibrations §1.3.9 | yes | yes (unit found) | |
| §11.1.3 | InfinityCategoryFoundations §8.3.10 | yes | yes (unit found) | |
| §11.1.4 | CartesianFibrations §1.3.3 | yes | yes (unit found) | |
| §11.1.4 | CartesianFibrations §2.2.3 | yes | yes (unit found) | |
| §11.1.4 | CartesianFibrations §1.1.3 | yes | yes (unit found) | |
| §11.1.4 | CartesianFibrations §1.3.9 | yes | yes (unit found) | |
| §11.1.4 | CartesianFibrations §1.3.12 | yes | yes (unit found) | |
| §11.1.4 | CartesianFibrations §2.3.10 | yes | yes (unit read) | |
| §11.1.4 | CartesianFibrations §6.1.4 | yes | yes (unit found) | |
| §11.1.4 | CartesianFibrations §6.1.6 | yes | yes (unit read) | |
| §11.1.4 | CartesianFibrations §6.1.7 | yes | yes (unit found) | |
| §11.1.4 | CartesianFibrations §6.3.1 | yes | yes (unit found) | |
| §11.1.4 | CartesianFibrations §7.3.3 | yes | yes (unit found) | |
| §11.1.4 | InfinityCategoryFoundations §5.2.3 | yes | yes (unit found) | |
| §11.1.4 | InfinityCategoryFoundations §8.3.10 | yes | yes (unit found) | |
| §12.1.2 | InfinityCategoryFoundations §8.2 | yes | yes (unit found) | |
| §12.1.2 | InfinityCategoryFoundations §2.1.21 | yes | yes (unit found) | |
| §12.1.2 | InfinityCategoryFoundations §2.1.19 | yes | yes (unit found) | |
| §12.1.3 | InfinityCategoryFoundations §8.2.31 | yes | yes (unit read) | |
| §12.1.3 | InfinityCategoryFoundations §6.1 | yes | yes (unit found) | |
| §12.1.5 | InfinityCategoryFoundations Layer 6 | yes | yes (unit found) | |
| §12.1.5 | InfinityCategoryFoundations §6.2.3 | yes | yes (unit read) | |
| §12.1.5 | InfinityCategoryFoundations §6.2.10 | yes | yes (unit read) | |
| §12.1.9 | InfinityCategoryFoundations §8.2.31 | yes | yes (unit read) | |
| §12.1.9 | InfinityCategoryFoundations §2.1 | yes | yes (unit found) | |
| §12.1.9 | InfinityCategoryFoundations §6.1 | yes | yes (unit found) | |
| §12.1.9 | InfinityCategoryFoundations §6.2 | yes | yes (unit found) | |
| §12.1.9 | InfinityCategoryFoundations §8.2 | yes | yes (unit found) | |
| §13.1.1 | InfinityCategoryFoundations §1.3 | yes | yes (unit found) | |
| §13.1.2 | InfinityCategoryFoundations §1.3.6 | yes | yes (unit found) | |
| §13.2.1 | InfinityCategoryFoundations §1.3.7 | yes | yes (unit found) | |
| §13.2.1 | InfinityCategoryFoundations §5.5 | yes | yes (unit found) | |
| §13.2.3 | InfinityCategoryFoundations §11.3.15 | yes | yes (unit read) | |
| §13.2.4 | InfinityCategoryFoundations §1.3 | yes | yes (unit found) | |
| §13.2.4 | InfinityCategoryFoundations §5.5 | yes | yes (unit found) | |
| §13.2.4 | InfinityCategoryFoundations §11.3.15 | yes | yes (unit read) | |

## Copyright, licences and scope

Wording. 36 passages were put beside the sources: 28 of Kerodon (Def. 6.2.1.1, Warning 6.2.1.20, Rem. 6.1.1.3 and
6.1.1.4, Cor. 6.1.4.4, Prop. 6.1.4.7, Prop. 6.2.2.15 with its proof, Variant 6.2.2.13, Prop. 6.2.2.23, Def. 6.2.3.11,
Prop. 6.2.3.14 with its proof, Lemma 6.2.4.1, Prop. 6.2.4.3 with Rem. 6.2.4.4, Prop. 6.2.6.1, Cor. 6.2.6.2 with its
proof, Cor. 6.2.6.5, Cor. 6.2.6.6 with its proof, Def. 6.2.7.1, Def. 6.2.7.4, Notation 6.2.7.12 with Lemma 6.2.7.13,
Lemma 6.2.7.15, Cor. 6.3.2.5, Prop. 6.3.3.3, Rem. 6.3.3.5 and 6.3.3.6, Prop. 6.3.3.7, Rem. 6.3.3.8, Thm 6.3.4.1,
Prop. 6.3.4.4, Prop. 6.3.5.9) and 8 of HTT (Def. 5.2.2.1, Rem. 5.2.2.2, Prop. 5.2.2.8, 5.2.6.2, Def. 5.2.7.2,
Prop. 5.2.7.4, 5.2.7.8, 5.2.7.12), against the README statements, routes and the docstrings that cite them. No
sentence is reproduced. The two closest are the routes of §4.1.3 and §9.2.5, which list the same implications in the
same order as the proofs of Prop. 6.2.2.15 (Kerodon line 51825) and Prop. 6.2.3.14 (Kerodon line 52161), each
implication justified by one cited result; the longest shared run is three words, and a chain of implications with
one reference each can hardly be written otherwise. Not a finding.

Arrangement. Kerodon carries about 270 of the 280 distinct locators, HTT 10. By number: Layer 1 ↔ 6.1 (1.1 ↔ 6.1.1
and 6.1.2, 1.2 ↔ 6.1.3, 1.3 ↔ 6.1.4, 1.4 ↔ 6.1.6); Layers 2 and 3 ↔ 6.2.1; Layer 4 ↔ 6.2.2; Layer 5 ↔ 6.2.5;
Layer 6 ↔ 6.2.6 with a section of the README's own; Layer 7 ↔ 6.2.7; Layer 8 ↔ 6.3.1, 6.3.2 and Prop. 6.3.4.6;
Layer 9 ↔ 6.3.3, 6.2.3 and Lemma 6.2.4.1; Layer 10 ↔ 6.2.4; Layers 11, 12, 13 ↔ 6.3.4, 6.3.5, 6.3.6. Thirteen layers
against nineteen sections: one section split, two pairs merged, sections 6.2.3 and 6.2.4 moved behind the
localization layer (§9.2.2 needs §9.1.3 and §10.1.1 needs §9.2.4), 6.1.5 left to Mathlib. This is not a one to one
map in the same order, so by the rule it is no finding; the runs that coincide are held by §3.1.1 → §4.2.3 → §5.1.1 →
§6.1.1 and §8.1.2 → §9.1.1, §11.1.2 → §12.1.1 → §13.1.1. Seven layers (4, 5, 7, 10, 11, 12, 13) have the scope of
exactly one section of the source; that fact is passed to the human reviewers.

Reuse. No table, figure, list of exercises or data is taken over. The Checks on `ℤ ⊆ ℝ`, on the five-element poset of
§6.1.4, on `W′` of §9.2.3 and on `Bℤ/2` are not in the sources. No declaration of `Suggested.lean` agrees in name,
binders and statement with a public formalisation other than the pinned libraries, as far as the pinned libraries and
the open roadmaps were searched.

## Verified sound

- Declarations read: 36 of 36 in `Suggested.lean`, each with its binders and instance context; elaborated types
  compared with the README statements, nothing changed.
- Targets read: all labelled statements of Layers 1–13 (98 labels), with their Checks (28) and layer examples.
- Locators verified: about 270 distinct Kerodon locators matched mechanically by kind, number and tag against the PDF
  of 25 June 2026 (none wrong); 30 of them read in the text against the statement that cites them; all 10 HTT
  locators read, with the printed page of each confirmed (340, 340, 340, 343, 350, 360, 365, 365, 367, 368).
- Checks tested: 27 of 28 recomputed; none false, none vacuous. The remaining one is under "Not verifiable".
- Sibling citations checked: 280, all found; 39 units read in full.
- Library declarations: every Mathlib and Tau Ceti name of "Exact supplier contracts" found at the pins; the
  definitions the Lean statements rest on were opened (`SSet.IsLocalization`, `SSet.IsWeaklyContractible`,
  `SSet.IsFullyFaithful`, `SSet.mappingSpace.comp`, `SSet.rightMappingSpace.postcomp`, `SSet.coslice.homEquiv`,
  `Bicategory.Adjunction.homEquiv₁`, `homEquiv₂`, `Bicategory.Adjunction.postcomp_counit_app`,
  `TauCeti.not_contractibleSpace_sphere`). The pinned libraries have no adjunction of quasicategories, reflective
  subcategory, local object or universally localizing map, so no target restates a library result.
- Ownership: the statements were searched by object in the roadmaps on main and in the open roadmaps. The
  non-contractibility of `∂Δ[n]` for all `n` is stated nowhere else (only `n = 2`, in Tau Ceti and as a Check of
  EnhancedDerivedSheaves). GeneralizedCohomology §2.11 on main has the sentences the boundary paragraph quotes, and
  the boundary paragraph describes both sides correctly.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request number or process narrative in the README or
  the docstrings, no machine path; `additions.json` is empty and the README declares no gap; the pull request changes
  only the package folder.

## Not verifiable

- The first Check of §9.1.4 (composites of localization functors need not be localization functors) gives no
  instance and rests on Kerodon's Warning 6.3.3.14, which was not opened; a two-functor witness there would make it
  a Check that can fail.
- The bullet of "Downstream consumers" on PresentableNCategories: that package has no README in this checkout, so
  what it compares with §2.2.1 could not be read.
- Kerodon's proofs of Lemma 6.2.7.13, Lemma 6.2.7.15 and Thm 6.2.7.10, and of Prop. 6.3.5.3 and 6.3.5.4, were not
  followed step by step; the README defers to them ("Kerodon's induction"), and only the statements were compared.
- The agreement of whiskering in Mathlib's `SSet.QCat.bicategory` with pre- and postcomposition of functor
  ∞-categories, on which `compatibleUpToHomotopy_iff_exists_adjunction` rests, was taken from
  InfinityCategoryFoundations §7.9.1 and not rechecked in Mathlib's source.
- No Lean was elaborated in this pass; the signatures were compared as elaborated types that were already computed,
  not re-elaborated here.

## Source issues

- **Misprint** in Kerodon at Corollary 6.2.6.6 (tag 02KD): the source says the induced functor `D_{/u} → C_{/(G∘u)}` is a functor of coslice ∞-categories; it should be slice ∞-categories, as its notation and proof show; affects nothing.
- **Misprint** in Kerodon at Lemma 6.2.4.1 (tag 05Z1): the source says the conclusion is that `C′` is a reflective subcategory of `E`; it should be of `C`; affects nothing.
- **Misprint** in Kerodon at Lemma 6.2.4.1 (tag 05Z1), proof: the source says the morphisms `v_X`, `v_Y` into objects of `C′` are chosen by condition (0); it should be condition (3); affects nothing.
- **Error** in Kerodon at Example 6.2.2.9 (tag 02F9): the source says that for `X` in `C′` a morphism `u : X → Y` is a reflection exactly when it is an isomorphism; it should also require `Y` in `C′`, which fails for non-replete `C′`; affects a stated result.
- **Misprint** in Kerodon at Remark 6.2.4.4 (tag 05Z5): the source says the factorization of `w` passes through `Y` and then calls its first morphism `u : X → X′`; it should use one name for the middle object; affects nothing.
- **Gap** in Kerodon at Definition 6.2.7.1 (tag 03XC): the source says "an `S`-optimal factorization of `f`" without introducing `f`; it should begin with a morphism `f : X → Z` of `C`; affects nothing.

## For the human reviewers

- Scope: two open pull requests each add an InfinityCategoryTheory family; the HTT-based one has a roadmap AdjunctionsAndLocalizations with the same headline on reflective subcategories (`exists_leftAdjoint_fullSubcategoryι_iff`). This README calls them alternative plans (line 1863).
- Scope: the family index names this Part AdjunctionsAndLocalizations; the package is AdjointFunctorsAndLocalizations, and the index name is taken by the other family's folder. Which name stands is undecided (C02).
- Scope: GeneralizedCohomology §2.11 on main plans adjunctions with a contractible space of choices and "a fully faithful right adjoint exhibits localization"; this README keeps §6.2.2 and §9.1.3 as variants and does not consume §2.11 (lines 1867–1884).
- Scope: Kerodon carries about 270 of 280 locators; seven of thirteen layers have the scope of exactly one section of its chapter 6, and the family index describes this Part as "Kerodon, chapter 6". The map is not one to one.
- Licence: Kerodon is cited from the PDF on its author's site (no journal publication); HTT from the author's revised PDF of 2017. Both are recorded as author pages in `sources.toml`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9194eb8e1a1bd2cd533d91fa7da1aef6340df2aa", "job": "RT-AdjointFunctorsAndLocalizations~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
