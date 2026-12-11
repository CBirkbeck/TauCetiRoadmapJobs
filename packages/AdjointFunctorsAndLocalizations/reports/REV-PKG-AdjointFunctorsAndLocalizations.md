<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31424#issuecomment-7633999455 -->
Review (claude) of 9194eb8

Verdict: accepted

**Source independence:** about 100 passages compared with 2 sources (90 statements and 6 proofs of Kerodon, 10 statements of HTT), none shared; largest share Kerodon, 270 of 280 distinct numbered locators; contents compared with Kerodon chapter 6: same scope as the chapter, own grouping and order (pairs above), order forced by the Needs lines where it coincides.

**Research link:** The headline targets are the statements of J. Lurie, Kerodon (2026), chapter 6, and of J. Lurie, Higher Topos Theory (2009), §5.2: adjunctions, reflective localizations and localization of ∞-categories, the standing prerequisites of presentable ∞-categories and ∞-topoi in current homotopy theory and derived geometry; rests on the README's sources and on the two texts as read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous or unsupported statement, `Suggested.lean` elaborates with `sorry` as its only warning, and every sampled locator, every cited library name and every supplier citation resolves. All nine headline sections are stated in Lean and none of the fifteen sorried theorems closes under a one-tactic probe. There are four small corrections (owners named that exist nowhere, one hypothesis written narrower than the source, one pair of locators that only assert what they are cited for, the Part's name in the family's own texts) and three format notes, none blocking.

No finding (P1 or P2).

## C01 — Ten Parts are named as owners or consumers although they exist nowhere

A reader who wants to know who states, say, adjointable squares or the calculus of fractions is sent to a roadmap that cannot be opened. "Scope and ownership" (the paragraph "Boundaries with other Parts of the family", lines 1846–1861) says that these subjects "are" RelativeCategoriesAndLocalization, CategoricalConstructions, Monads, PresentableCategories, MonoidalConstructions, DescentAndGiraud, OrdinaryCategories, CategoriesWithWeakEquivalencesAndFibrations, ModelCategoriesAsPresentations and MonoidalLocalizationAndRectification, and "Downstream consumers" (lines 1799–1801) says that six of them "build on the layers named". None of the ten is on main, in the merge order, on the board, in an open pull request, or in the family index at the head of the pull request that adds the family (that index plans seven Parts and stops at AccessibleAndPresentable). LimitsAndKanExtensions, YonedaEmbedding and AccessibleAndPresentable are in that index, as planned Parts.

The smallest change: in both places say that these subjects are outside this roadmap and belong to Parts that are planned (for the three in the family index) or not yet planned by any roadmap (for the ten), and turn "build on the layers named" into what such a Part would use. No statement of a layer changes.

## C02 — §1.2.1 (3), (4) assume a second left adjoint where the statement and its source need only another 1-morphism

In §1.2.1 (line 185) parts (3) and (4) open with "The same for a second left adjoint `f′ : C ⟶ D` of `g`" and then ask when `η′ : 𝟙 C ⟶ f′ ≫ g` is a unit. Read literally, `f′` is already a left adjoint, which is narrower than part (1) (there `g′` is any 1-morphism) and narrower than the source: Kerodon, Cor. 6.1.3.7 takes "another 1-morphism" `f′` (Kerodon line 50856). The route (apply (1), (2) in the 1-cell opposite) proves the general form. Instance that separates the two readings: in `Cat` with `g = ι : ℤ → ℝ` and `f = ⌈−⌉`, the functor `f′(x) = ⌈x⌉ + 1` is not a left adjoint of `ι`, yet `η′ : x ≤ ⌈x⌉ + 1` factors uniquely through `β : ⌈x⌉ ≤ ⌈x⌉ + 1`, which is not invertible, so `η′` is not a unit: the general statement says something here and the narrow one is silent.

The smallest change: "The same for another 1-morphism `f′ : C ⟶ D`".

## C03 — The two locators of §6.2.2 assert the contractibility informally and prove nothing

An implementer who opens the locators of §6.2.2 (line 934) to find a proof finds none. Kerodon, Warning 6.2.1.20 says that several kinds of data are "essentially equivalent" without a precise statement (Kerodon line 51666 on), and HTT, Rem. 5.2.2.2 announces that the right adjoint is determined "up to a contractible ambiguity" as something to be seen later (HTT line 16146). The precise statement (the full simplicial subset of the comma on the units is empty or a contractible Kan complex) and its proof are the roadmap's own, through §6.2.1, which already says "no numbered statement in the sources". The statement is true; I checked the route: the morphism space of `A_F` out of `(G, η)` is the homotopy fibre of the map that §3.1.1 makes an equivalence for the adjunction `G^* ⊣ F^*` of §2.2.4 (2).

The smallest change: at §6.2.2, and in the docstrings of `rightAdjointsWithUnit_contractible`, say what §6.2.1 says: the sources state this informally at these locators and the proof is the one through §6.2.1.

## C04 — The suppliers call this Part AdjunctionsAndLocalizations, and the README never says so

"Scope and ownership" (line 1821) says that Part CartesianFibrations assigns the lemma on locally cartesian edges to this roadmap. Opening that Part at its head, the reader finds the lemma (Kerodon, Lemma 6.2.5.6, tag 05Q8) assigned "to Part AdjunctionsAndLocalizations" (its "Scope and ownership"), and the family index lists the fourth Part under that name; Straightening and InfinityCategoryFoundations name it the same way among their consumers. AdjunctionsAndLocalizations is also the folder name of the other family's roadmap that the README describes four paragraphs later, so the two can be confused.

Would the author add one clause where the assignment is quoted: "(the family's index and its three Parts name this Part AdjunctionsAndLocalizations)"? Renaming in the suppliers is not this package's to do.

## N01 — One line of `Suggested.lean` is 101 characters long

Line 210 (the docstring of `commaEdge`) exceeds 100 characters by one.

## N02 — The manifest's note on Kerodon points to a file a reader of the roadmap does not have

`sources.toml`, `version_note` of the Kerodon entry: "target.md cites further chapter 6 numbers". The README is what cites them; say "the README". The same note calls the `locator` list "the representative set": the README's References entry is the complete account, so nothing is lost.

## N03 — The first Check of §9.1.4 names a warning and computes nothing

"Composites of localization functors need not be localization functors (Kerodon, Warning 6.3.3.14)" (line 1324) gives no instance, so it cannot be evaluated against §9.1.4 (3). The warning has a four-vertex graph as its example; stating that instance, with the two collections of edges, would make the Check one that could fail.

## Questions for the author

- §7.1.5 (Kerodon, Thm 6.2.7.10) is one of the three statements the source calls a theorem in this chapter, and "Downstream consumers" names it as what a later Part needs, but it is not in the list of headline sections (line 54) and is not in `Suggested.lean`. Was it left out deliberately? Stating it would need `S`-optimal factorizations and `C^short` as definitions on Tau Ceti's slices and morphism spaces; I did not try to write them.
- §8.2.7 lists Part InfinityCategoryFoundations §14.1.8 (`Ex^∞` preserves smallness) in its *Needs:* line; the route as written uses §14.2.2, §14.2.4 and §8.2.4 only. Is §14.1.8 used?

## Verified sound

**Elaboration.** `lake env lean` on `packages/AdjointFunctorsAndLocalizations/Suggested.lean` from the content repository: 15 warnings "declaration uses `sorry`" (lines 123, 135, 173, 179, 191, 235, 245, 265, 285, 293, 301, 327, 352, 375, 381), no error, no other warning. No `set_option`, no `variable`, no sorried data: the 21 definitions have real bodies. The file has no section variables, so each declaration carries its own binders; I compared the 36 elaborated types with the README statements and found the same generality in each (quasicategory instances exactly where the README says ∞-category; `isLocalization_of_fiberwise` and `IsUniversallyLocalizing` for arbitrary simplicial sets, as Kerodon states them).

**Padding probe.** On a copy of the file each of the 15 `sorry` was replaced by `first | rfl | simp | infer_instance | tauto | (constructor <;> intro h <;> exact h) | (unfold …; simp) | exact? | sorry`. All 15 fell through to `sorry` (15 `sorry` warnings again, no theorem closed). No declaration restates a definition, mirrors a Check or computes a value.

**Headline theorems.** The README's list (line 54) against the Lean file: §2.2.1 `compatibleUpToHomotopy_iff_exists_adjunction`, `hasRightAdjoint_iff_isLeftAdjoint`; §4.2.4 `hasLeftAdjoint_ι_iff_isReflective`, `hasRightAdjoint_ι_iff_isCoreflective`; §5.1.3 `isLeftAdjointTo_iff_exists_bicartesianFibration`; §6.2.2 `rightAdjointsWithUnit_contractible`, `leftAdjointsWithUnit_contractible`; §6.2.3 `exists_homotopyEquiv_core_leftAdjointFunctors`; §9.1.3 `exists_fullyFaithful_rightAdjoint_iff`, `isLocalization_invertedEdges_of_fullyFaithful_rightAdjoint`, `exists_fullyFaithful_leftAdjoint_iff`; §9.2.5 `isLocalizing_tfae`; §11.1.4 `isLocalization_of_fiberwise`; §13.2.4 `exists_isUniversallyLocalizing_nerve`, `exists_isUniversallyLocalizing_nerve_of_finite`. All nine sections stated. The module docstring names the three clauses not stated (relative-join clause and uniqueness of §5.1.3; counit forms of §6.2.2; the trivial Kan fibrations of §6.2.3); its reason for the first holds: neither pinned library has a relative join of simplicial sets (searched both for the object, no declaration). Every backticked name the README gives as its own (36) is declared; every Lean name occurs in the README.

**Library names at the pins.** 135 Mathlib and Tau Ceti names cited in the README were checked against the pinned libraries: 133 elaborate under `#check`, and two were read in the source, their modules not being among those I imported: `Bicategory.Adjunction.precomp` in `TauCeti/CategoryTheory/Bicategory/Adjunction/Precomp.lean` and `TauCeti.not_contractibleSpace_sphere` in `TauCeti/AlgebraicTopology/Sphere/Contractible.lean` (stated for every finite-dimensional real normed space). All resolve. Signatures the text relies on, as elaborated: `Bicategory.Adjunction.homEquiv₂ : (g ≫ l ⟶ h) ≃ (g ⟶ h ≫ r)` (§1.1.2 (1)); `homEquiv₁ : (g ⟶ l ≫ h) ≃ (r ≫ g ⟶ h)` (§1.1.3 (2)); `LeftLift.IsAbsKan.adjunction : (t : LeftLift u (𝟙 a)) → t.IsAbsKan → Adjunction t.lift u`; `ExactPairing X Y` with `coevaluation' : 𝟙 ⟶ X ⊗ Y`, `evaluation' : Y ⊗ X ⟶ 𝟙` (the Conventions on duals); `MonoidalSingleObj` with `comp X Y := tensorObj X Y` (§1.4.1); `postcomp_counit_app : (adj.postcomp c).counit.app q = (α_ q g f).hom ≫ q ◁ adj.counit ≫ (ρ_ q).hom` (§1.3.3); `SSet.IsLocalization.comp_iff` with both targets quasicategories (§8.1.3 (5) says so); `SSet.IsLocalization` = (edges of `W` invertible in `hD`) and (precomposition a categorical equivalence onto `functorsInverting W E` for every quasicategory `E`), as the supplier contract describes; `SSet.IsWeaklyContractible K` = the constant-maps map `Z → Fun(K, Z)` a homotopy equivalence for every Kan complex `Z`, which fails for `K = ∅`, `Z = ∂Δ[1]` (so §12.1.5 at `n = 0` is right).

**Duplication by object.** Searched the pinned libraries for adjunctions of quasicategories, reflective subcategories of simplicial sets, local objects, universally localizing maps, closure properties of nonsingular simplicial sets, and for the 319 Kerodon tags the README cites among the libraries' `@[kerodon …]` attributes: the only hits are the definitions and instances the README already attributes to Mathlib (`SSet.Nonsingular`, `of_mono`, the nerve instance). Tau Ceti's bicategory adjunction files (`Basic`, `Mate`, `Postcomp`, `Precomp`, `Pseudofunctor`, `FullyFaithful`) contain none of §1.1.2–§1.4.2. Nothing to cite instead of state.

**Adversarial table** (values computed by me on each side).

| statement | instance | computed | result |
|---|---|---|---|
| Conventions, direction of `F ⊣ G` | `ℤ ⊆ ℝ`, `x = 1/2` | `⌈1/2⌉ = 1 ≤ n ⇔ 1/2 ≤ n` for `n ∈ ℤ`; with floor: `⌊1/2⌋ = 0 ≤ 0` but `1/2 ≰ 0` | ceiling is the left adjoint; agrees |
| Conventions, duals | endofunctors of `Type`, `A = Bool` | `(− × A) ⊣ (A → −)` gives `coev : 𝟭 → (−×A) ⋙ (A→−)`, i.e. `ExactPairing (−×A) (A→−)`; `(Bool → 1 ⊔ 1)` has 4 elements, `(Bool → 1) ⊔ (Bool → 1)` has 2 | agrees; the reversed pairing fails |
| Conventions, localization ≠ reflective | poset `{z<x, z<y}` → `[1]` | quotient of `Λ[2,0]` by the edge `z→y` is `Δ[1]`; a right adjoint needs a greatest element, `x`, `y` incomparable | agrees |
| §1.2.1 (1) and Layer 1 example | `g′(n) = n + 1` | `x ≤ ⌈x⌉ + 1` holds; `β : n ≤ n+1` not invertible; `1/2 ≤ g′(0) = 1` but `⌈1/2⌉ = 1 ≰ 0` | not a unit, as stated |
| §1.3.1 (3) and its Check | `{1} ⊆ [1]` and `{0} ⊆ [1]` | `const ⊣ i₁`: unit `0 ≤ 1` not iso, counit id; `i₀ ⊣ const`: unit id, counit `0 ≤ x` not iso | agrees; one invertible side does not give an equivalence |
| §1.3.3 (2′) ⇒ (1) | general | `(g◁η▷f) ≫ (ε ▷ (g≫f)) = id = (g◁η▷f) ≫ ((g≫f) ◁ ε)`; with `g◁η` iso both are its inverse, so `(g≫f)◁ε` iso | implication sound |
| §1.3.3, comonoid lemma | invertible `A`, counit `u`, section `m′` with `m′u = 1` | `e = u m′` idempotent in `End(A) ≅ End(𝟙)`, `u = u e′` gives `1 = m′u e′ = e′` | counit invertible; Kerodon Prop. 2.1.5.23 is this statement for algebras |
| §1.4.1 against §1.1.3 | `g = X`, `f = Y` in `MonoidalSingleObj` | §1.1.3 (1) becomes `(c ⟶ d ⊗ X) → (c ⊗ Y ⟶ d)` = §1.4.1 (2); §1.1.3 (2) becomes `(c ⟶ Y ⊗ d) → (X ⊗ c ⟶ d)` = §1.4.1 (1) | cross-references correct |
| §2.1.1, Lean `CompatibleUpToHomotopy` | faces | `δ₂ σ = (ihom C).map F η : F → FGF`, `δ₀ σ = pre F ε : FGF → F`, `δ₁ σ = s₀ F`; `δ₂ τ = pre G η : G → GFG`, `δ₀ τ = (ihom D).map G ε` | (Z1), (Z2) as in Kerodon Def. 6.2.1.1; matches Mathlib's `η ▷ f`, `f ◁ ε` |
| §2.3.2 Check | `K(ℤ, 2)` | `π₁ = 0` so `hX ≃ *` and `id` is a unit for `hF ⊣ hG`; `π₂ = ℤ ≠ 0` so `F` is no homotopy equivalence | hypothesis needed, as stated |
| §4.1.1 Check | `1/2 ≤ 1` in `ℝ`, `C′ = ℤ` | local: `1 ≤ n ⇔ 1/2 ≤ n`; colocal fails at `n = 1`: `1 ≤ 1`, `1 ≰ 1/2` | agrees |
| §4.1.2, third API bullet | groupoid on `{a, b}`, `C′ = {a}` | `a → b` is an isomorphism, `b ∉ C′` | the added clause "and `Y` lies in `C′`" is needed (see Source issues) |
| §4.2.4 (Lean) | `P = ⊥`; `C = ∅` | `P = ⊥`, `C ≠ ∅`: no map `C → ∅`, and no reflection: both sides false; `C = ∅`: both true | no degenerate failure |
| §4.3.3 Check | `L(x) = x + 1` on `ℝ` | `η_{L x} : x+1 ≤ x+2` not iso | (1) fails, agrees |
| §5.1.3 Check | `{1} : Δ[0] → Δ[1]` | relative join = poset `{a, 0, 1}`, `a < 1`, `0 < 1`; no morphism `a → 0`; `Hom(1, 0) = ∅ ≠ *` | no cartesian lift, no right adjoint |
| §5.1.3 (Lean), (2) ⇒ (1) | — | `i₁ F i₀⁻¹` is a covariant and `i₀ G i₁⁻¹` a contravariant transport, adjoint by §5.1.2; conjugating by equivalences keeps adjointness | equivalence true in the stated form |
| §5.2.1 Check | `{x, y, z}`, `x<z`, `y<z` over `[2]` | `Hom(x, y) = ∅`, `Hom(x, z) ×_{Hom(0,2)} Hom(0,1) = *`; over `{1<2}` the edge `y→z` is cartesian | locally cartesian, not cartesian; `U` not cocartesian |
| §6.1.4 Check | `D = {⊥, d, e, x, y}`, `G` to `[1]` | `F(0) = ⊥`, `F(1) = min{e, x, y} = e`; slice at `d`: `{⊥, d} → {0}`, left adjoint `0 ↦ ⊥`; coslice at `d`: `{d, x, y} → [1]`, `F′(1)` would be `min{x, y}`, none | theorem holds for slices only |
| §6.2.1 Check | `F = {1} : Δ[0] → Δ[1]` | `A_F` is a point; a counit needs an edge `1 → 0` | initial but not a unit |
| §6.2.2 Check | `C = D = N(Bℤ/2)`, `F = id` | component of `id` in `Fun^≃` has `π₁ = Z(ℤ/2) = ℤ/2` | right adjoints alone not contractible |
| §6.2.2 (Lean) | `F` without right adjoint | subcomplex empty: Kan, `IsEmpty` holds, `Nonempty ↔ HasRightAdjoint` false ↔ false | no vacuity |
| §7.1.2, §7.1.5 Checks | `C = Δ[2]`, `S` = identities, `0→1`, `1→2` | `C^short` = spine; `Λ[2,1]` unfilled in it; spine ⊆ `Δ[2]` is `Λ[2,1] ⊆ Δ[2]` | agrees |
| §7.1.3 (a), (b) | path category, `f` of length `n` | `f = s ∘ g`, `s` an edge or identity: `ℓ(g) ∈ {n−1, n}`; optimal: `s` the last edge, `ℓ(g) = n − 1` | agrees with Kerodon Lemma 6.2.7.13 |
| §8.1.4 Check | `N(ℕ)`, `∂Δ[2]` | `N(ℕ)` has an initial vertex; `∂Δ[2]` not weakly contractible (Tau Ceti) | agrees |
| §8.2.2 Check | circle `Δ[1]/∂Δ[1]` | `Δ[1] → S¹` not mono; quotient `Δ[0]`; `S¹ → Δ[0]` not a weak equivalence | hypothesis needed |
| §8.2.3, §8.2.4 | `Q = Δ[3]/(02, 13)` | 15 nondegenerate simplices of `Δ[3]` minus 4 vertices and 2 edges, plus 2 points = 11; `0→2`, `1→3` invertible force all edges invertible (two-out-of-six) | "eleven" correct |
| §9.2.3 Check | `W = {⌈x⌉ = ⌈y⌉}`, `W′ = {⌊x⌋ = ⌊y⌋}` on `ℝ` | `W`-local = `ℤ` (`c ∉ ℤ`: `⌈c⌉ ≤ c` false, `c ≤ c` true); `W′`: `c + δ ≤ c` false, so no local object; `W′`-colocal = `ℤ` | agrees |
| §9.2.5 (Lean), clause (d) | faces of a 2-simplex | `δ₀ σ = v`, `δ₂ σ = u`, `δ₁ σ = w`: `v ∈ W → (u ∈ W ↔ w ∈ W)` | is (2⁻) of Kerodon Lemma 6.2.4.1 |
| §9.2.6 Check | `N([1])`, `W` = all | local: `Hom(1, z) ≃ Hom(0, z)` only for `z = 1`; colocal only `z = 0` | agrees |
| §10.1.1 | `N([1]) × C → N([1])`, `C′ = {1}` | local equivalences for `{1} × C`: `C`-component invertible = cocartesian edges; every edge of `[1]` is `{1}`-local | "if and only if" agrees on the instance |
| §11.1.4 Check | `W = ∅`, all `W_C = ∅` | `W⁻ ∪ W⁺ = ∅`, conclusion: categorical equivalence | recovers the cocartesian fibrewise equivalence theorem |
| §12.1.1 API | `X → Δ[0]` | ⇐: §8.1.4 with `D = Δ[0]` and §8.3.1; ⇒: a localization is a weak equivalence | agrees with Kerodon Rem. 6.3.5.7 |
| §12.1.5 | `n = 0, 1, 2` | `∂Δ[0] = ∅` (not weakly contractible by Tau Ceti's definition, `Z` two points), `∂Δ[1]` two points, `∂Δ[2]` Tau Ceti | true for all `n ≥ 0` |
| §13.1.1 Check | `S = Δ[1]` | `λ : {0} ↦ 0`, `{1}, {0,1} ↦ 1`; the only nondegenerate edge with degenerate image is `{1} ⊂ {0,1}`; collapsing it gives `Δ[1]` | agrees |
| §13.2.4 (Lean) | universes | `A : Type u` for `S : SSet.{u}`; `[S.Finite]`, `Finite A` | as Kerodon Thm 6.3.6.1, Variant 6.3.6.17 |

**Sources: the seeded sample.** Every Kerodon citation of the README and of the Lean docstrings was checked mechanically against the PDF of 25 June 2026: 274 distinct triples (kind of statement, number, tag) all agree with the text. The ten HTT locators agree with the revised version, with the printed page read from the running head: Rem. 5.2.1.6, Def. 5.2.2.1, Rem. 5.2.2.2 on p. 340; Prop. 5.2.2.8 p. 343; Prop. 5.2.4.2 p. 350; Prop. 5.2.6.2 p. 360; Def. 5.2.7.2 and Prop. 5.2.7.4 p. 365; Prop. 5.2.7.8 p. 367; Prop. 5.2.7.12 p. 368. For the fifteen sampled sections I read the statements at their locators and compared hypotheses and conclusions:

- §1.2: Cor. 6.1.3.3, Cor. 6.1.3.7 (C02), Notation 6.1.3.5. §1.3: Prop. 6.1.4.1, Cor. 6.1.4.2, 6.1.4.4, Warning 6.1.4.5, Prop. 6.1.4.6, Prop. 6.1.4.7 with all six conditions, Prop. 2.1.5.23. The whiskerings are transposed correctly into Mathlib's diagrammatic order (Kerodon's `id_f ∘ η` is `η ▷ f`, its `η ∘ id_g` is `g ◁ η`).
- §2.1: Def. 6.2.1.1, 6.2.1.2 (through the Lean definitions). §2.3: Prop. 6.2.1.13, 6.2.1.14, Warning 6.2.1.16.
- §4.2: Rem. 6.2.2.21, Lemma 6.2.2.22, Prop. 6.2.2.23 (three conditions and the clause on counits), Prop. 6.2.2.18; with Prop. 6.2.2.15 and Variant 6.2.2.13 (`n ≥ −1`) from §4.1, §4.4.
- §5.1: Lemma 6.2.5.1, Cor. 6.2.5.2, Prop. 6.2.5.4, HTT Def. 5.2.2.1 and Prop. 5.2.2.8; with Cor. 6.2.5.5, Lemma 6.2.5.6, Prop. 6.2.5.7 of §5.2.
- §7.1: Def. 6.2.7.1, 6.2.7.4, Rem. 6.2.7.8, 6.2.7.9, Notation 6.2.7.12, Lemma 6.2.7.13, Notation 6.2.7.14, Lemma 6.2.7.15 (four conditions), Thm 6.2.7.10.
- §8.2: Prop. 6.3.2.4, Cor. 6.3.2.5, 6.3.2.7, 6.3.2.8, 6.3.2.9, Prop. 6.3.2.11, Cor. 6.3.2.12, Prop. 6.3.2.13 (uncountable κ). §8.3: Prop. 6.3.4.6; §8.3.2 is the roadmap's own statement and says so.
- §9.1: Def. 6.3.3.1, Rem. 6.3.3.2, Prop. 6.3.3.3, Def. 6.3.3.4, Prop. 6.3.3.7, Rem. 6.3.3.8, Variant 6.3.3.9, Warning 6.3.3.10, Ex. 6.3.3.11, Rem. 6.3.3.13, Warning 6.3.3.14. §9.2: Prop. 6.2.3.9, Cor. 6.2.3.10, Def. 6.2.3.11, Prop. 6.2.3.14, Cor. 6.2.3.15, 6.2.3.16, Warning 6.2.3.18, Lemma 6.2.4.1.
- §10.1: Prop. 6.2.4.2, 6.2.4.3 with Rem. 6.2.4.4, Prop. 6.2.4.5 with Warning 6.2.4.6 and Rem. 6.2.4.7, Cor. 6.2.4.8, 6.2.4.9, Ex. 6.2.4.10.
- §12.1: Def. 6.3.5.1, Ex. 6.3.5.2, Prop. 6.3.5.3 (hypotheses (a)–(d)), Prop. 6.3.5.4, Cor. 6.3.5.5, Rem. 6.3.5.6–6.3.5.8, Prop. 6.3.5.9, 6.3.5.10, 6.3.5.11, Cor. 6.3.5.12, Prop. 6.3.5.13, 6.3.5.14 (hypotheses (a)–(c)).
- §13.1: Prop. 6.3.6.2, Rem. 6.3.6.3, Variant 6.3.6.4, Cor. 6.3.6.5. §13.2: Rem. 6.3.6.10–6.3.6.12, Cor. 6.3.6.13, Prop. 6.3.6.14, Lemma 6.3.6.15, Rem. 6.3.6.16, Thm 6.3.6.1, Variant 6.3.6.17.
- Also the theorem of §11.1.4 (Thm 6.3.4.1, four hypotheses, `W⁻ ∪ W⁺`), Cor. 6.3.4.3, Prop. 6.3.4.4, Prop. 6.3.1.13, Rem. 6.3.1.20, Prop. 6.3.1.21, Cor. 6.3.1.23, Cor. 6.2.6.2, Cor. 6.2.6.6.

In each case the source supports the statement as written; the author flagged no locator as unverified. The README departs from the source in three places, each time correctly (Source issues below).

**Supplier-order audit.** Output of the dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. The suppliers are Mathlib and Tau Ceti at the pins, the Parts InfinityCategoryFoundations, CartesianFibrations and Straightening (new folders of the open pull request #5273, head `bd807f5`), and Part KanQuillen of the ModelCategoryTheory family (new folder of the open pull request #5440, head `c25c312`; the family is on main and its README already gives the citation form `Part KanQuillen §2.2.2`). No gap, no "must provide", and `additions.json` is empty: the two statements that belong to a supplier still in a pull request (§5.2.1, which CartesianFibrations assigns here, and §12.1.5) are stated in this roadmap with a sentence saying where they belong, as the rule for such suppliers asks.

All 325 distinct citations of the three Parts in the README (Needs lines, routes, Checks and contracts) were resolved against the Parts at that head: each cited label or section exists, and each cited tag stands inside the cited unit. For the Needs lines the table follows; I read in full the units behind 45 of these citations (among them InfinityCategoryFoundations §1.3.6, §1.3.7, §1.3.13, §1.3.15, §2.1.13, §6.2.3, §6.2.10, §7.2.20, §7.9.1, §7.9.8, §8.2.31, §8.3.10, §10.3.9, §10.4.9, §10.4.10, §11.3.1, §11.3.8, §11.3.11, §11.3.12, §11.3.15, §12.1.8, §12.1.9, §13.3.7, §14.1.2, §14.3.6; CartesianFibrations §1.2.3, §1.2.7, §1.2.12, §2.2.3, §3.1.9, §3.2.7, §3.2.10, §3.2.11, §3.2.15, §6.1.6, §6.3.1, §7.4.3; Straightening §1.4.2, §5.7.3, §5.7.8, §7.0.1; KanQuillen §2.2.2, §2.2.3) and for the others the unit's opening statement, which in every case is the subject the citing section uses.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2.1 | InfinityCategoryFoundations §7.9.1 (02BZ, 02C0) | yes | yes | homotopy category of ∞-categories… |
| §2.2.3 | InfinityCategoryFoundations §1.1 (00U2), §7.9.1 (01DY), §7.9.5 (01E2) | yes | yes | Kan fibrations; homotopy category of ∞-categories…; … |
| §2.2.4 | InfinityCategoryFoundations §5.2, §7.9.1 (01HA) | yes | yes | Inner anodyne maps and exponentiation…; homotopy category of ∞-categories… |
| §2.3.1 | InfinityCategoryFoundations §7.2 (01DK), §7.3 (01DY) | yes | yes | Cores; Equivalences |
| §2.3.2 | InfinityCategoryFoundations §7.2 (01DK), §7.9.4 (01P0) | yes | yes | Cores; the nerve induces a fully faithful… |
| §3.1.1 | InfinityCategoryFoundations §10.1 (01J5, 01JA, 01JD), §10.4 (01PQ, 01TP) | yes | yes | Morphism spaces and relative morphism…; Pinched morphism spaces and the… |
| §3.1.2 | InfinityCategoryFoundations Layer 3, §11.2 (05EC) | yes | yes | Connectivity; Truncated objects and truncated… |
| §4.1.1 | InfinityCategoryFoundations §10.1 (01J5), §10.4 (01PQ, 01TP), §7.2 (01H3) | yes | yes | Morphism spaces and relative morphism…; Pinched morphism spaces and the…; … |
| §4.1.2 | InfinityCategoryFoundations §10.1 (01JB, 01JD), §11.3 (02HM) | yes | yes | Morphism spaces and relative morphism…; Final |
| §4.1.3 | InfinityCategoryFoundations §5.6 (018K), §7.6 (01G7), §10.4.9 (02LL) | yes | yes | Slices of ∞-categories and of left and…; The Joyal model structure; … |
| §4.1.3 | CartesianFibrations §2.3 (0285, 028C) | yes | yes | Equivalences of inner fibrations over a… |
| §4.1.4 | InfinityCategoryFoundations §5.6 (01NT) | yes | yes | Slices of ∞-categories and of left and… |
| §4.2.1 | InfinityCategoryFoundations §7.2 (01DK) | yes | yes | Cores |
| §4.2.2 | CartesianFibrations §1.2.3 (01TQ), §1.3.1 (01UA), §3.1.3 (019N), §3.1.6 (01VS) | yes | yes | criterion over a partially ordered set; cartesian and cocartesian fibrations; … |
| §4.2.3 | InfinityCategoryFoundations §7.2 (01DK), §10.1 (01JD), §12.1 (01JH) | yes | yes | Cores; Morphism spaces and relative morphism…; … |
| §4.3.1 | InfinityCategoryFoundations §12.1 (01JH, 06S2), §12.3 (01K0) | yes | yes | Essential surjectivity; Recognition of equivalences of… |
| §4.3.2 | InfinityCategoryFoundations §7.2 (01DK), §12.1.7 (01JN) | yes | yes | Cores; a fully faithful functor of… |
| §4.3.3 | InfinityCategoryFoundations §7.2 (01H3) | yes | yes | Cores |
| §4.4.1 | Straightening §3.1 (0209, 020D, 020F) | yes | yes | The ∞-category QC and the ∞-bicategory… |
| §4.4.1 | InfinityCategoryFoundations §7.2 (01D8) | yes | yes | Cores |
| §4.4.1 | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes | yes | `Ex^∞(X)` Kan; `X → Ex^∞(X)` a weak equivalence |
| §4.4.2 | InfinityCategoryFoundations §3.3.19 (055H), §10.5 (01LE), §12.3 (058M), §13.1 (058S, 059P) | yes | yes | universal property of `n`-truncations; Morphism spaces of homotopy coherent…; … |
| §4.4.2 | Straightening §3.1 (020D, 020F) | yes | yes | The ∞-category QC and the ∞-bicategory… |
| §5.1.1 | CartesianFibrations §1.2.3 (01TQ), §1.3.1 (01UA), §3.1.3 (019N), §3.1.8 (01VN) | yes | yes | criterion over a partially ordered set; cartesian and cocartesian fibrations; … |
| §5.1.2 | CartesianFibrations §1.2.3 (01TQ), §3.1.6 (01VS), §3.1.9 (019X) | yes | yes | criterion over a partially ordered set; existence and uniqueness of covariant…; … |
| §5.1.3 | CartesianFibrations §3.1.6 (01VS), §3.1.9 (019X), §3.2.1 (0242), §3.2.10 (024J), §3.2.15 (024P) | yes | yes | existence and uniqueness of covariant…; existence and uniqueness of…; … |
| §5.2.1 | CartesianFibrations §1.1.4 (01TE), §1.2.1 (01TL), §1.2.3 (01TQ), §1.2.7 (01TX), §1.2.12 (01U8), §1.3.1 (01UA) | yes | yes | cartesian edges are detected after base…; morphism-space criterion; … |
| §5.2.2 | CartesianFibrations §2.1.1 (01UX), §3.1.3 (019N), §3.1.8 (01VN) | yes | yes | locally cartesian and locally…; covariant transport along an edge; … |
| §6.1.1 | CartesianFibrations §1.2.3 (01TQ), §3.2.7 (024F), §3.2.11 (024K) | yes | yes | criterion over a partially ordered set; formula for morphism spaces in a…; … |
| §6.1.2 | InfinityCategoryFoundations §10.4 (01PQ) | yes | yes | Pinched morphism spaces and the… |
| §6.1.3 | Straightening §4.2.1 (028V), §5.7.1 (038A), §5.7.3 (02FR), §5.7.4 (038H), §5.7.8 (02J8), §5.7.9 (038J) | yes | yes | (Kerodon; corepresentable functors; … |
| §6.1.3 | CartesianFibrations §7.3 (02GX) | yes | yes | Parametrized transport and the… |
| §6.1.3 | InfinityCategoryFoundations §5.6 (018K), §11.3 (02HM) | yes | yes | Slices of ∞-categories and of left and…; Final |
| §6.1.4 | InfinityCategoryFoundations §11.3.11 (02HG) | yes | yes | final objects lift to final objects of… |
| §6.2.1 | InfinityCategoryFoundations §5.6 (018K), §10.3.9 (01KU), §10.4.10 (02R3), §11.3.1 (02H7), §11.3.9 (02HN), §12.1.8 (046S), §12.1.9 (05P5) | yes | yes | Slices of ∞-categories and of left and…; the slice and coslice diagonal…; … |
| §6.2.2 | InfinityCategoryFoundations §11.3.8 (02HM) | yes | yes | final objects form a contractible Kan… |
| §6.2.3 | InfinityCategoryFoundations §1.3.15 (00ZP), §5.6 (018K), §7.1 (01H0), §7.2.20 (01F4) | yes | yes | characterization of trivial Kan…; Slices of ∞-categories and of left and…; … |
| §7.1.1 | InfinityCategoryFoundations §10.1 (01J5), §10.4 (01PQ) | yes | yes | Morphism spaces and relative morphism…; Pinched morphism spaces and the… |
| §7.1.4 | InfinityCategoryFoundations §5.6 (02LJ) | yes | yes | Slices of ∞-categories and of left and… |
| §7.1.5 | InfinityCategoryFoundations §1.1 (03X4), §5.2 (01BP), §14.0 (03QV) | yes | yes | Kan fibrations; Inner anodyne maps and exponentiation…; … |
| §8.1.1 | InfinityCategoryFoundations §7.2 (01DK, 02BY), §7.9.4 (01P0) | yes | yes | Cores; the nerve induces a fully faithful… |
| §8.1.2 | InfinityCategoryFoundations §7.3 (01DY, 01E8), §7.9.4 (01P0), §12.3 (01K0) | yes | yes | Equivalences; the nerve induces a fully faithful…; … |
| §8.1.3 | InfinityCategoryFoundations §7.7.5 (01EF), §7.9.8, §8.2.16 (01HK) | yes | yes | characterization of categorical…; closure properties of equivalences of…; … |
| §8.1.4 | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes | yes | `Ex^∞(X)` Kan; `X → Ex^∞(X)` a weak equivalence |
| §8.1.4 | InfinityCategoryFoundations §7.2.13 (01DA), §7.9.8 | yes | yes | the core commutes with exponentiation…; closure properties of equivalences of… |
| §8.1.5 | InfinityCategoryFoundations §8.2.17 (01HJ) | yes | yes | equivalences are stable under base… |
| §8.2.1 | InfinityCategoryFoundations §8.2.10 (033J), §8.2.12 (033M), §8.2.14 (033P, 033R), §8.2 (01F7) | yes | yes | transitivity; (Kerodon; … |
| §8.2.2 | InfinityCategoryFoundations §8.2.31 (01FF, 01FJ) | yes | yes | criterion for squares containing a… |
| §8.2.3 | Straightening §1.4.2 (0051) | yes | yes | two-out-of-six property of isomorphisms |
| §8.2.4 | InfinityCategoryFoundations §8.2.31 (01FJ), §14.1.2 (03S6) | yes | yes | criterion for squares containing a…; small simplicial sets are closed under… |
| §8.2.5 | InfinityCategoryFoundations §5.2.3 (01BQ) | yes | yes | functorial replacement of a simplicial… |
| §8.2.6 | InfinityCategoryFoundations §13.3.7 (06T2, 01HH) | yes | yes | stability under filtered colimits |
| §8.2.7 | InfinityCategoryFoundations §14.1.8 (05P8), §14.2.2, §14.2.4 (03SN) | yes | yes | `Ex^∞` preserves smallness; invariance of essential smallness under…; … |
| §8.3.1 | InfinityCategoryFoundations §7.2 (01DK) | yes | yes | Cores |
| §8.3.2 | Straightening §3.1.1 (0209), §7.0.1 (00L4, 00KZ) | yes | yes | simplicial category `QCat` and the…; natural transformation of homotopy… |
| §9.1.3 | InfinityCategoryFoundations §7.2 (01DK) | yes | yes | Cores |
| §9.1.4 | InfinityCategoryFoundations §12.1 (01JH) | yes | yes | Essential surjectivity |
| §9.2.1 | InfinityCategoryFoundations §10.1 (01J5, 01JB), §10.4 (01PQ, 02R3) | yes | yes | Morphism spaces and relative morphism…; Pinched morphism spaces and the… |
| §10.1.1 | CartesianFibrations §1.1.3 (01TB), §1.2.1 (01TL), §1.2.4 (01TS), §1.3.1 (01UA) | yes | yes | isomorphisms are the cartesian edges…; morphism-space criterion; … |
| §10.1.1 | InfinityCategoryFoundations §2.1.13, §10.4.5 (01PK) | yes | yes | criterion for squares with a weak…; Segal condition for chains |
| §10.1.2 | CartesianFibrations §1.2.3 (01TQ), §1.2.9 (01U5), §3.1.6 (01VS) | yes | yes | criterion over a partially ordered set; uniqueness of locally cartesian lifts; … |
| §10.1.2 | InfinityCategoryFoundations §1.3.13 (00ZN), §10.1.9, §10.4.5 (01PK) | yes | yes | fiberwise criterion for weak homotopy…; an inner fibration of ∞-categories…; … |
| §10.1.3 | CartesianFibrations §1.2.3 (01TQ), §3.1.9 (019X) | yes | yes | criterion over a partially ordered set; existence and uniqueness of… |
| §10.1.4 | CartesianFibrations §7.4.3 (0478) | yes | yes | the projections of an oriented fiber… |
| §10.1.4 | InfinityCategoryFoundations §2.1.2 (010B), §10.3.1 (01KF), §11.3.12 (02J2) | yes | yes | homotopy fiber product; oriented fiber product; … |
| §10.1.5 | CartesianFibrations §1.1.1 (01T7), §7.4.3 (0478) | yes | yes | `q`-cartesian and `q`-cocartesian edges; the projections of an oriented fiber… |
| §11.1.1 | CartesianFibrations §1.3.12 (02R5), §2.3.10 (028B), §6.1.6 (0472), §6.1.7 (0473), §7.3.3 (02RR) | yes | yes | stability under passage to full…; fiberwise criterion for equivalences of…; … |
| §11.1.1 | InfinityCategoryFoundations §8.3.10 (046N) | yes | yes | relative exponential `Fun(C/B |
| §11.1.3 | CartesianFibrations §1.1.3 (01TB), §1.3.9 (01UM), §6.1.4 (025H), §6.1.6 (0472), §6.3.1 (029E) | yes | yes | isomorphisms are the cartesian edges…; characterization of right fibrations; … |
| §11.1.3 | InfinityCategoryFoundations §5.2.3 (01BQ), §8.3.10 (046N) | yes | yes | functorial replacement of a simplicial…; relative exponential `Fun(C/B |
| §11.1.4 | CartesianFibrations §1.3.3 (01UF) | yes | yes | stability under base change |
| §12.1.2 | InfinityCategoryFoundations §2.1.19 (0111), §2.1.21 (01GN), §8.2 (01F7) | yes | yes | homotopy invariance; stability under passage to summands; … |
| §12.1.3 | InfinityCategoryFoundations §8.2.31 (01FF), §6.1 | yes | yes | criterion for squares containing a…; Finite simplicial sets and exactness of… |
| §12.1.5 | InfinityCategoryFoundations §6.2.3 (0142), §6.2.10 (012Z) | yes | yes | Milnor's theorem in Kerodon's form; Milnor's comparison of homotopy… |
| §12.1.9 | InfinityCategoryFoundations §8.2.31 (01FF) | yes | yes | criterion for squares containing a… |
| §13.1.1 | InfinityCategoryFoundations §1.3 | yes | yes | Subdivision |
| §13.1.2 | InfinityCategoryFoundations §1.3.6 (04HN, 04HQ) | yes | yes | comparison `ψ_X : N(Δ_X) ⟶ Sd(X)` from… |
| §13.2.1 | InfinityCategoryFoundations §1.3.7 (00YL), §5.5 | yes | yes | the subdivision of a braced simplicial…; Joins and slices of simplicial sets |
| §13.2.3 | InfinityCategoryFoundations §11.3.15 | yes | yes | a simplicial set with an initial or a… |

**Roadmaps and ownership.** Searched the open roadmap pull requests and main, by object, for universally localizing maps, classes of short morphisms, localizing collections, weak duals, and the Kerodon numbers of the main results (6.1.3.3, 6.1.4.6–7, 6.2.2.18, 6.2.5.4, 6.2.6.1, 6.3.4.1, 6.3.6.1). The only other text that plans them is AdjunctionsAndLocalizations of the other InfinityCategoryTheory family (pull request #2270), which the README names as an alternative plan (see "For the human reviewers"). GeneralizedCohomology §2.11 on main plans adjunctions "by the corresponding representable mapping-space pairing" with their "contractible space of choices", and that "a fully faithful right adjoint exhibits localization" (its lines 1605–1611); the README's boundary paragraph quotes these accurately, leaves that form to §2.11 and keeps §2.1.2, §6.2.2, §9.1.3, §8.2.5–§8.2.6 as variants with one clause each saying how they differ. I checked each clause against the two texts: the differences are real (definition by units and counits against the pairing; localization in Kerodon's sense at `W_F` with the converse; filtered colimits only). No declaration of `Suggested.lean` has the fully qualified name of a declaration of a roadmap I could read.

Overlap check: read AdjunctionsAndLocalizations (#2270: scope and layer headings), InfinityCategoryFoundations, CartesianFibrations, Straightening and the family index (#5273), GeneralizedCohomology §2.11, EnhancedDerivedSheaves §E0.3 and MatesDoubleCategories (main); adjunctions by the mapping-space pairing, their contractible choices and HTT Prop. 5.2.7.12 in its form: GeneralizedCohomology §2.11 (this roadmap keeps declared variants); adjunctions of ∞-categories by units and counits, reflective subcategories and localizations beyond Tau Ceti's: this roadmap within its family, and AdjunctionsAndLocalizations within the other family (one of the two families merges; a human decides); mates in bicategories: Mathlib and MatesDoubleCategories, not restated here; `SSet.fullEnhancedSubcategory`, `SSet.core`, `SSet.IsLocalization`: Tau Ceti, cited.

**Completeness and form.** Every labelled statement (98 labels) has a locator or says that the sources have none (§6.2.1, §8.3.2, §12.1.5), its hypotheses, and a *Needs:* line; every layer ends with Examples and Dependencies. No machine path, no pull-request number, no process narrative, no LaTeX delimiter, no `lemma`. The Checks I evaluated (all those in the table) are true and each separates the stated notion from a named wrong variant, except the one of N03.

**Copyright and arrangement.** The README's statements are paraphrases in the family's own notation; lists of equivalent conditions correspond to the source's condition by condition, which the mathematics forces, and I found no sentence of either source reproduced (computed over the whole README against chapter 6: 31 runs of ten or more consecutive shared tokens, letters of formulas counted as tokens; the longest has 17, the defining clause of a weak right dual in §1.4.2 against Def. 6.1.6.13, the next have 14, such as "is the unit of an adjunction between F and G if and only if"; all are defining or formulaic clauses of about a dozen words that can hardly be written otherwise; against HTT §5.2 the longest is 8). Arrangement against the contents of Kerodon chapter 6, by number: Layer 1 ↔ §6.1 (its sections ↔ 6.1.2, 6.1.3, 6.1.4, 6.1.6; 6.1.1 and 6.1.5 are Mathlib's); Layers 2, 3 ↔ 6.2.1; Layer 4 ↔ 6.2.2; Layer 5 ↔ 6.2.5; Layer 6 ↔ 6.2.6 with the roadmap's own §6.2; Layer 7 ↔ 6.2.7; Layer 8 ↔ 6.3.1, 6.3.2 and Prop. 6.3.4.6; Layer 9 ↔ 6.3.3 with 6.2.3; Layer 10 ↔ 6.2.4; Layer 11 ↔ 6.3.4; Layer 12 ↔ 6.3.5; Layer 13 ↔ 6.3.6. The mapping is not one to one (two layers for one subsection, two layers merging two subsections each) and not in the source's order (6.2.3 and 6.2.4 come after 6.3.3, because the classification of §9.2 uses §9.1.3, which the source reaches only by a forward reference). The runs that do share the source's order are forced by the dependency lines: §5.1.1 needs §4.2.2, §6.1.1 needs §5.1.2, §9.1.3 needs §8.1.2, §10.1.1 needs §9.2.4, §12.1.1 needs §11.1.2, §13.1.1 needs §12.1.4. Nothing is taken over as it stands (no table, figure or exercise list).

Source independence: about 100 passages compared with 2 sources (90 statements and 6 proofs of Kerodon, 10 statements of HTT), none shared; largest share Kerodon, 270 of 280 distinct numbered locators; contents compared with Kerodon chapter 6: same scope as the chapter, own grouping and order (pairs above), order forced by the Needs lines where it coincides.

Research link: The headline targets are the statements of J. Lurie, Kerodon (2026), chapter 6, and of J. Lurie, Higher Topos Theory (2009), §5.2: adjunctions, reflective localizations and localization of ∞-categories, the standing prerequisites of presentable ∞-categories and ∞-topoi in current homotopy theory and derived geometry; rests on the README's sources and on the two texts as read.

Downstream use: §2.2.1 (the comparison with the homotopy 2-category; the README's first headline), 6 clauses: ∞-categories `C`, `D` → Mathlib `SSet.QCat`; functors → 1-morphisms of `SSet.QCat.bicategory`; natural transformations `η`, `ε` → edges of Mathlib's internal hom with Tau Ceti `SSet.ihomObj₀Equiv`; compatible up to homotopy → §2.1.1 (`CompatibleUpToHomotopy`); adjunction in the bicategory → Mathlib `Bicategory.Adjunction`; the class `[η]` → `twoMorphismOfEdge` through Tau Ceti `SSet.QCat.homEquiv_eq_mk`. Stated in `Suggested.lean`; elaborates with no instance or hypothesis beyond the README's.
Downstream use: §13.2.4 with §12.1.1 (what the consumers section says a later Part needs for cofinality), 5 clauses: simplicial set `S` → Mathlib `SSet`; partially ordered set and its nerve → Mathlib `PartialOrder`, `CategoryTheory.nerve`; base change → Mathlib `pullback.snd`; localization at some set of edges → Tau Ceti `SSet.IsLocalization`; finiteness → Mathlib `SSet.Finite`, `Finite`. Stated in `Suggested.lean`.
Downstream use: §5.2.1 (the lemma Part CartesianFibrations hands to this Part), 4 clauses: cocartesian fibration of simplicial sets → Tau Ceti `SSet.CoCartesianFibration`; edge `g` → Mathlib `SSet.Edge`; `U`-cartesian → Tau Ceti `SSet.Edge.IsCartesian`; locally `U`-cartesian → Part CartesianFibrations §1.2.7 (pullback along the image edge; no pinned declaration). Not in `Suggested.lean` and not a headline; its last clause has a README provider only.

## Not verifiable

- The proofs in Kerodon were read only where a route cites a step from inside a proof (Prop. 6.2.2.15, 6.2.5.4, 6.2.5.7, 6.3.5.10, 6.2.6.6 and the proof of Prop. 6.1.4.7); the other routes were checked for inputs and direction, not line by line.
- The three Parts and Part KanQuillen were read at the heads named above; they are open pull requests and their numbering can still move.
- Of the 325 supplier citations, the units behind 45 were read in full; for the rest I verified the label, the tag and the unit's opening statement.
- Ownership against open pull requests was checked through the search over their heads and by reading the texts named in the overlap line, not by reading every open roadmap.

## Source issues

- **Misprint** in Kerodon at Cor. 6.2.6.6 (tag 02KD), p. 1378: the source says that the induced functor is one of coslice ∞-categories while writing and using slices over `u`; it should be slice ∞-categories, the coslice statement being false (the poset example of the Check of §6.1.4); affects nothing.
- **Misprint** in Kerodon at Rem. 6.2.4.7 (tag 05Z8), p. 1370: the source says it is in the situation of Prop. 6.2.4.3 and that `u` admits the factorization; it should be the situation of Prop. 6.2.4.5 and the morphism `w`; affects nothing.
- **Error** in Kerodon at Ex. 6.2.2.9 (tag 02F9), p. 1353: the source says that for `X` in the subcategory a morphism out of `X` is a reflection exactly when it is an isomorphism; it should add that the target lies in the subcategory, which is automatic only for replete subcategories; affects nothing.
- **Misprint** in Kerodon at Cor. 6.1.3.7 (tag 02DB), p. 1329: the source says `f` and `g` are 2-morphisms of the bicategory; it should be 1-morphisms; affects nothing.

## For the human reviewers

- Scope/ownership: pull requests #2270 and #5273 each add an InfinityCategoryTheory family with the same folder names; this package cites #5273's Parts only, and #2270 has its own AdjunctionsAndLocalizations on the same subject (README lines 1863–1865). Which family merges is undecided.
- Naming: the family index and the three Parts at the head of #5273 call the fourth Part AdjunctionsAndLocalizations; this roadmap is named AdjointFunctorsAndLocalizations (C04).
- Scope: one source carries 270 of 280 numbered locators (Kerodon, chapter 6, the author's online text); seven of thirteen layers have the scope of one subsection of it each (4, 5, 7, 10, 11, 12, 13), in an order the Needs lines force.
- Wording: the route sketches marked "(Kerodon's)" name the same inputs in the same sequence as the source's proofs, with citations moved to the family's numbering (for instance §4.1.3 against the proof of Prop. 6.2.2.15); statements are paraphrased.
- Ownership on main: GeneralizedCohomology §2.11 plans adjunctions and "fully faithful right adjoint exhibits localization" in another form; this roadmap keeps four declared variants (README lines 1867–1884) and does not consume §2.11.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9194eb8e1a1bd2cd533d91fa7da1aef6340df2aa", "job": "REV-PKG-AdjointFunctorsAndLocalizations", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
