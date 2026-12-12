# Review of AdjointFunctorsAndLocalizations (pull request #5464 at 25f76eb)

**Verdict:** needs changes

**Summary.** The mathematics holds up. The fifteen sampled sections match Kerodon and HTT at their locators, every worked example and Check I computed is correct, and `Suggested.lean` elaborates with all ten headline sections stated at the README's generality. One finding blocks acceptance. AdjunctionsAndLocalizations, in open pull request #2270, states the same theorems on the same carriers: HTT Props. 5.2.2.8, 5.2.4.2, 5.2.7.4, 5.2.7.8 and 5.2.7.12, and the localization `C[W⁻¹]`. The README says that neither roadmap supplies the other. There are also two small corrections and one format note. The corrections: the description claims there is no prerequisite outside main although the README rests on #5273 and #5440, and one HTT locator is labelled "on cores". The choice between the two competing ∞-category families is left to the human reviewers.

## R01 (P2) — The adjunction and localization theorems this roadmap shares with AdjunctionsAndLocalizations have two owners

With two owners, two open roadmaps plan the same theorems on the same Lean carriers, and an implementer cannot tell which statement Tau Ceti will be tested against. The project allows one owner per object.

AdjunctionsAndLocalizations at the head of #2270 (`TauCetiRoadmap/AdjunctionsAndLocalizations/README.md`) defines adjunctions as adjunctions in `SSet.QCat.bicategory`, which §2.2.1 here identifies with this roadmap's notion. It states, with the same locators:

| AdjunctionsAndLocalizations (#2270) | This roadmap | Shared result |
|---|---|---|
| §2.3.1, line 718; Lean `exists_leftAdjoint_fullSubcategoryι_iff` | §4.2.4, line 637; `hasLeftAdjoint_ι_iff_isReflective` | HTT Prop. 5.2.7.8 |
| §2.4.4, line 883 | last clause of §9.1.3, line 1327 | HTT Prop. 5.2.7.12 |
| §1.6.1, line 468; Lean `exists_rightAdjoint_iff` | §6.1.3, line 872 | HTT Prop. 5.2.4.2 |
| §1.3.2, line 360 | §5.1.3 and §6.1.2 | HTT Prop. 5.2.2.8 with Kerodon Cor. 6.2.6.5 |
| §2.3.2, line 743 | §4.2.3 and §4.3.3 | HTT Prop. 5.2.7.4 |
| §2.4.1–§2.4.2 | Layer 8 | the localization `C[W⁻¹]` |

Scope and ownership (lines 1907–1909) acknowledges the overlap and leaves it unresolved: "The two are alternative plans of one subject for two foundations; neither supplies the other." The two foundations use the same Lean model, quasicategories with `SSet.QCat.bicategory` and Tau Ceti's `SSet.IsLocalization`.

The repair is to give each shared theorem one owner and say which in Scope and ownership. Either option would work:

- **Cite #2270's statements.** Cite AdjunctionsAndLocalizations §1.3.2, §1.6.1, §2.3.1, §2.3.2, §2.4 and §2.4.4 for these statements. Keep here what it does not state: the unit/counit definition with its comparisons, the space of adjoints (§6.2), short morphisms, fibrations and fiberwise and universal localization (Layers 7 and 10–13).
- **Record the decision between the families.** #2270 is HTT-based and #5273 Kerodon-based, and they add folders of the same names. Replace the quoted sentence with the decision, and hold this pull request until it is made.

## C01 — The description says no prerequisite lies outside main, but the README rests on two open pull requests

The description reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README's suppliers InfinityCategoryFoundations, CartesianFibrations and Straightening exist only at the head of #5273. All 343 distinct citations of them resolve there, and none resolves on main. Part KanQuillen §2.2.2–§2.2.3 of ModelCategoryTheory exists only at the head of #5440. The merge-order paragraph names neither pull request.

Text that would be right: "The README cites InfinityCategoryFoundations, CartesianFibrations and Straightening as added by #5273, and Part KanQuillen of ModelCategoryTheory as added by #5440; both must merge before this one."

## C02 — HTT Prop. 5.2.6.2 is cited "on cores", but it states the equivalence of the full functor ∞-categories

The current wording makes a reader look in HTT for a statement about cores that is not there. In §6.2.3 (line 970) and in the docstring of `exists_homotopyEquiv_core_leftAdjointFunctors` (Suggested.lean, line 267), the locator reads "(HTT, Prop. 5.2.6.2, p. 360, on cores)". HTT Prop. 5.2.6.2 (p. 360) states that `Fun^L(C, D)` and `Fun^R(D, C)ᵒᵖ` are equivalent ∞-categories, as this README's own Scope paragraph says (line 1891). "(the restriction to cores of HTT, Prop. 5.2.6.2, p. 360)" would say what is meant.

## N01 — `leftAdjointFunctors` and `rightAdjointFunctors` are plain `def`s, so instance search does not see them as ∞-categories

The planned consumer's statement `LFun(C, D) ≃ RFun(D, C)ᵒᵖ` fails with "failed to synthesize `(leftAdjointFunctors C D).toSSet.Quasicategory`". It elaborates after `unfold leftAdjointFunctors`. Declaring both as `abbrev`s (Suggested.lean, lines 116 and 121), or adding the two instances, would let the consumer state it directly.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.4.1–§1.4.2 duals (sample; Kerodon Prop. 6.1.6.5, Def. 6.1.6.13, Prop. 6.1.6.15) | `End(Type)` with `⊗ = ⋙`, `X = (A → −)`, `Y = (− × A)`, `A = Bool`; `Vect_k` | `ExactPairing Y X` is `(−×A) ⊣ (A→−)`, holds; reverse fails: `Bool→(1⊔1)` has 4 elements, `(Bool→1)⊔(Bool→1)` has 2 | holds | none |
| §2.1.1–§2.1.2 units (sample; Def. 6.2.1.1, Rem. 6.2.1.5) | faces of (Z1), (Z2) against the Lean `δ`; `ℤ ⊆ ℝ` | Kerodon `(d₀,d₁,d₂) = (εF, id_F, Fη)` equals Lean `δ 0, δ 1, δ 2`; `⌊1/2⌋ = 0 < 1/2`, so `x ≤ ⌊x⌋` fails | holds | none |
| §2.2.1 comparison (sample, headline; Rem. 6.2.1.4) | Mathlib `Bicategory.Adjunction F G`; nerve of `⌈−⌉ ⊣ ι` | unit `𝟙 ⟶ F ≫ G` and counit `G ≫ F ⟶ 𝟙` match `η`, `ε` types; `⌈x⌉ ≤ n ⇔ x ≤ n` | holds | none |
| §1.3.1 Check | `{1}`, `{0} ⊆ [1]` | unit `0 ≤ 1` not invertible, counit `id₁`; dual has invertible unit; neither functor an equivalence | holds | none |
| §2.3.2 Check (Warning 6.2.1.16) | `X = K(ℤ, 2)` | `π₁ = 0` so `hF ⊣ hG`; `π₂ = ℤ ≠ 0` so `F` is no homotopy equivalence | holds | none |
| Conventions witnesses | `x = 1/2`; `{z<x, z<y} → Δ[1]` | `⌈1/2⌉ = 1`, `⌊1/2⌋ = 0`; collapsing `z≤y` gives `Δ[1]`; no top element, so no right adjoint | holds | none |
| §4.1.1–§4.1.2 Checks | `1/2 ≤ 1` in `ℝ`; groupoid `{a ≅ b}`, `C′ = {a}` | ℤ-local (`⌈⌉` equal), not colocal (`0 ≠ 1`); `a → b` local but `b ∉ C′` | holds | none |
| §4.2.4 headline (Prop. 6.2.2.18; HTT Prop. 5.2.7.8, p. 367) | `P` empty with `C ≠ ∅`; `C = ∅` | both sides false (no map `C → ∅`); both true | holds | none |
| §4.3 (sample; Cor. 6.2.2.25, Rem. 6.2.2.26, Cor. 6.2.2.27–28, Ex. 6.2.2.29) | `{1} ⊆ N([1])`; `L(x) = x+1` on `ℝ` | counit `id₁` iso, unit `0 ≤ 1`; `η_{Lx}: x+1 ≤ x+2` not iso | holds | none |
| §5.1 and §5.1.3 headline (sample; Lemma 6.2.5.1, Cor. 6.2.5.2, Prop. 6.2.5.4; HTT Def. 5.2.2.1, p. 340) | relative join of `{1}: Δ[0] → Δ[1]`; `C = D = ∅` | `Hom(a,0) = Hom(1,0) = ∅`, no cartesian lift of `0`; `M = ∅` satisfies (2) | holds | none |
| §5.2 (sample; Lemma 6.2.5.6, Cor. 6.2.5.5, Prop. 6.2.5.7) | poset `x < z > y` over `[2]` | `Hom(x,y) = ∅` against `Hom(x,z) ×_{Hom(0,2)} Hom(0,1) = pt`; locally cartesian, not cartesian | holds | none |
| §6.1 (sample; Prop. 6.2.6.1, Cor. 6.2.6.2–6.2.6.6) | `D = {⊥,d,e,x,y}`, `C = [1]` | `F(0)=⊥`, `F(1)=e`; at `u=d`, `{x,y}` has no least element; slice adjoint `0 ↦ ⊥` | holds | none |
| §6.2.1–§6.2.2 headline (sample; Warning 6.2.1.20; HTT Rem. 5.2.2.2, p. 340) | `F: Δ[0] → Δ[1]` at `1`; `N(BG₀)`, `G₀ = ℤ/2` | `A_F = pt`, but `Hom(1,0) = ∅`, so no counit; right adjoints alone have `π₁ = Z(ℤ/2) = ℤ/2` | holds | none |
| §6.2.3 headline | `C ≠ ∅`, `D = ∅` | `Fun(C,∅) = ∅`; `RFun(∅,C)` is empty, since there is no `C → ∅`; both cores are empty | holds | none |
| §7.1.5 headline (Thm 6.2.7.10) | `[n]` with steps `i → i+1`; `Δ[2]`, `S` = identities, `01`, `12` | `C^short` is the spine; optimal factorization of `0→2` is through `1`; `Λ[2,1] ⊆ Δ[2]` | holds | none |
| §8.1 (sample; Def. 6.3.1.9, Prop. 6.3.1.13, 6.3.1.21–22) | `N(ℕ) → Δ[0]`; `∂Δ[2] → Δ[0]` | first is a localization at all edges (initial vertex); second is not (not weakly contractible) | holds | none |
| §8.2 (sample; Prop. 6.3.2.4–6.3.2.13) | `Q = Δ[3]/(02, 13)`; circle `Δ[1]/∂Δ[1]` | `15 − 6 + 2 = 11` nondegenerate simplices; collapsing the circle gives `Δ[0]` but `π₁ = ℤ`; `κ` uncountable | holds | none |
| §8.3 (sample; Prop. 6.3.4.6) | `K × Δ[1] → K` | marked edges `(degenerate, w)` match `W_K` | holds | none |
| §9.1.3 headline (Prop. 6.3.3.7, Var. 6.3.3.9; HTT Prop. 5.2.7.12, p. 368) | `{z<x, z<y} → Δ[1]`; `N([1]) → Δ[0]` | localization without right adjoint; left adjoint `0↦z, 1↦x` fully faithful; `Δ[0]` has adjoints `0`, `1` | holds | none |
| §9.1.4 Check (Warning 6.3.3.14) | poset `p<q>r<s`; bicyclic `⟨x, y ∣ yx = 1⟩` | `0→2 ↦ yx = 1` invertible; `xy ≠ 1`, so neither `x` nor `y` is invertible | holds | none |
| §9.2.5 headline (Prop. 6.2.3.14) | `ℝ`, `W: ⌈x⌉=⌈y⌉`, `W′: ⌊x⌋=⌊y⌋`; `Δ[0]` with `W = ∅` | `W`-local objects are `ℤ`; `W′` has none (`c ≤ c+δ`); `W = ∅` fails (1), (a), (b) | holds | none |
| §10.1 (sample; Prop. 6.2.4.2–Ex. 6.2.4.10) | `N([1]) × C`; `Isom(C) ⊆ Fun(Δ[1], C)` | reflection `(0,X) → (1,X)`; local iff `ev₁` iso, colocal iff `ev₀` iso | holds | none |
| §11.1.4 headline (sample; Thm 6.3.4.1, Props. 6.3.4.2, 6.3.4.4) | `C = C′`, `F̄ = id`, `W = ∅` | reduces to §11.1.1; Lean `W⁻ ∪ W⁺` equals Kerodon's union | holds | none |
| §13.1 (sample; Prop. 6.3.6.2, Var. 6.3.6.4, Cor. 6.3.6.5) | `Sd(Δ[1])` | `λ: {0}↦0`, `{1}, {0,1} ↦ 1`; only `{1}⊂{0,1}` has degenerate image; collapsing it gives `Δ[1]` | holds | none |
| §13.2 and §13.2.4 headline (sample; Thm 6.3.6.1, Var. 6.3.6.17) | `Δ[1]/∂Δ[1]`; `Δ[n]` | circle singular (edge not mono); `A = Chain[n]`; Lean `nerve A`, `Finite A` | holds | none |
| R01 shared theorems | #2270 AdjunctionsAndLocalizations §1.3.2, §1.6.1, §2.3.1, §2.3.2, §2.4, §2.4.4 | same HTT Props. 5.2.2.8, 5.2.4.2, 5.2.7.4, 5.2.7.8, 5.2.7.12; both via `SSet.QCat.bicategory` | two owners | R01 |
| C02 HTT Prop. 5.2.6.2 | HTT p. 360 | states `Fun^L(C,D) ≃ Fun^R(D,C)ᵒᵖ` as ∞-categories; says nothing of cores | locator wording misleads | C02 |

Supplier citations. Every citation is checked against the head of #5273 (InfinityCategoryFoundations, CartesianFibrations, Straightening) and the head of #5440 (Part KanQuillen). None of these roadmaps is on main. For every row, "states what is used" is judged from the cited unit's statement line and its Kerodon tag. For InfinityCategoryFoundations §7.9.1, §7.9.5, §12.1.8 and Part KanQuillen §2.2.2–§2.2.3 it is also judged from the full text.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 Dependencies | InfinityCategoryFoundations §1.1 | yes (tags 00U2 present) | yes | Kan fibrations, covering maps and homotopy equivalences |
| Layer 2 Dependencies | InfinityCategoryFoundations §5.2 | yes | yes | Inner anodyne maps and exponentiation for inner fibrations |
| Layer 2 Dependencies | InfinityCategoryFoundations §7.2 | yes (tags 01DK present) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| Layer 2 Dependencies | InfinityCategoryFoundations §7.3 | yes | yes | Equivalences, categorical equivalences and isofibrations |
| Layer 2 Dependencies | InfinityCategoryFoundations §7.9.1 | yes | yes | Construct the homotopy category of ∞-categories `hQCat` |
| Layer 2 Dependencies | InfinityCategoryFoundations §7.9.3 | yes | yes | Prove that the nerve embeds the bicategory of categories into `h |
| Layer 2 Dependencies | InfinityCategoryFoundations §7.9.4 | yes | yes | Prove that the nerve induces a fully faithful functor from the 1 |
| Layer 2 Dependencies | InfinityCategoryFoundations §7.9.5 | yes | yes | Prove that the homotopy category of Kan complexes `hKan` of §1.1 |
| §2.2.1 | InfinityCategoryFoundations §7.9.1 | yes (tags 02BZ, 02C0 present) | yes | Construct the homotopy category of ∞-categories `hQCat` |
| §2.2.1 | InfinityCategoryFoundations §7.9.3 | yes (tags 02C2 present) | yes | Prove that the nerve embeds the bicategory of categories into `h |
| §2.2.3 | InfinityCategoryFoundations §1.1 | yes (tags 00U2 present) | yes | Kan fibrations, covering maps and homotopy equivalences |
| §2.2.3 | InfinityCategoryFoundations §7.9.1 | yes (tags 01DY present) | yes | Construct the homotopy category of ∞-categories `hQCat` |
| §2.2.3 | InfinityCategoryFoundations §7.9.5 | yes (tags 01E2 present) | yes | Prove that the homotopy category of Kan complexes `hKan` of §1.1 |
| §2.2.4 | InfinityCategoryFoundations §5.2 | yes | yes | Inner anodyne maps and exponentiation for inner fibrations |
| §2.2.4 | InfinityCategoryFoundations §7.9.1 | yes (tags 01HA present) | yes | Construct the homotopy category of ∞-categories `hQCat` |
| §2.3.1 | InfinityCategoryFoundations §7.2 | yes (tags 01DK present) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §2.3.1 | InfinityCategoryFoundations §7.3 | yes (tags 01DY present) | yes | Equivalences, categorical equivalences and isofibrations |
| §2.3.2 | InfinityCategoryFoundations §7.2 | yes (tags 01DK present) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §2.3.2 | InfinityCategoryFoundations §7.9.4 | yes (tags 01P0 present) | yes | Prove that the nerve induces a fully faithful functor from the 1 |
| Layer 3 | InfinityCategoryFoundations Layer 10 | yes | yes | Morphism spaces and their comparison theorems |
| Layer 3 Dependencies | InfinityCategoryFoundations §3.3 | yes | yes | Fundamental `n`-groupoids and `n`-truncations |
| Layer 3 Dependencies | InfinityCategoryFoundations §10.1 | yes | yes | Morphism spaces and relative morphism spaces |
| Layer 3 Dependencies | InfinityCategoryFoundations §10.4 | yes | yes | Pinched morphism spaces and the composition law |
| Layer 3 Dependencies | InfinityCategoryFoundations §11.2 | yes | yes | Truncated objects and truncated morphisms |
| §3.1.1 | InfinityCategoryFoundations §10.1 | yes (tags 01J5, 01JA, 01JD present) | yes | Morphism spaces and relative morphism spaces |
| §3.1.1 | InfinityCategoryFoundations §10.1.1 | yes (tags 01JA present) | yes | Construct the basic isomorphisms of morphism spaces |
| §3.1.1 | InfinityCategoryFoundations §10.4 | yes (tags 01PQ, 01TP present) | yes | Pinched morphism spaces and the composition law |
| §3.1.2 | InfinityCategoryFoundations §3.3.9 | yes (tags 054P present) | yes | Define `n`-truncated Kan complexes |
| §3.1.2 | InfinityCategoryFoundations §3.3.10 | yes (tags 06QJ present) | yes | Prove that truncatedness passes to homotopy retracts |
| §3.1.2 | InfinityCategoryFoundations §11.2 | yes (tags 05EC present) | yes | Truncated objects and truncated morphisms |
| Layer 4 Dependencies | CartesianFibrations §1.2.3 | yes | yes | Prove the criterion over a partially ordered set |
| Layer 4 Dependencies | CartesianFibrations §1.3.1 | yes | yes | Define cartesian and cocartesian fibrations |
| Layer 4 Dependencies | CartesianFibrations §2.3 | yes | yes | Equivalences of inner fibrations over a base |
| Layer 4 Dependencies | CartesianFibrations §3.1.3 | yes | yes | Define covariant transport along an edge |
| Layer 4 Dependencies | CartesianFibrations §3.1.6 | yes | yes | Prove existence and uniqueness of covariant transport |
| Layer 4 Dependencies | InfinityCategoryFoundations §3.3 | yes | yes | Fundamental `n`-groupoids and `n`-truncations |
| Layer 4 Dependencies | InfinityCategoryFoundations §5.6 | yes | yes | Slices of ∞-categories and of left and right fibrations |
| Layer 4 Dependencies | InfinityCategoryFoundations §7.2 | yes | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| Layer 4 Dependencies | InfinityCategoryFoundations §7.6 | yes | yes | The Joyal model structure |
| Layer 4 Dependencies | InfinityCategoryFoundations §10.1 | yes | yes | Morphism spaces and relative morphism spaces |
| Layer 4 Dependencies | InfinityCategoryFoundations §10.4 | yes | yes | Pinched morphism spaces and the composition law |
| Layer 4 Dependencies | InfinityCategoryFoundations §10.5 | yes | yes | Morphism spaces of homotopy coherent and differential graded ner |
| Layer 4 Dependencies | InfinityCategoryFoundations §11.3 | yes | yes | Final, subterminal and discrete objects and monomorphisms |
| Layer 4 Dependencies | InfinityCategoryFoundations §12.1 | yes | yes | Essential surjectivity, fullness and faithfulness |
| Layer 4 Dependencies | InfinityCategoryFoundations §12.3 | yes | yes | Recognition of equivalences of ∞-categories |
| Layer 4 Dependencies | InfinityCategoryFoundations §13.1 | yes | yes | `n`-categories and homotopy `n`-categories |
| Layer 4 Dependencies | Straightening §3.1 | yes | yes | The ∞-category QC and the ∞-bicategory 𝐐𝐂 |
| §4.1.1 | InfinityCategoryFoundations §7.2 | yes (tags 01H3 present) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §4.1.1 | InfinityCategoryFoundations §10.1 | yes (tags 01J5 present) | yes | Morphism spaces and relative morphism spaces |
| §4.1.1 | InfinityCategoryFoundations §10.4 | yes (tags 01PQ, 01TP present) | yes | Pinched morphism spaces and the composition law |
| §4.1.2 | InfinityCategoryFoundations §10.1 | yes (tags 01JB, 01JD present) | yes | Morphism spaces and relative morphism spaces |
| §4.1.2 | InfinityCategoryFoundations §11.3 | yes (tags 02HM present) | yes | Final, subterminal and discrete objects and monomorphisms |
| §4.1.3 | CartesianFibrations §2.3 | yes (tags 0285, 028C present) | yes | Equivalences of inner fibrations over a base |
| §4.1.3 | InfinityCategoryFoundations §5.6 | yes (tags 018K present) | yes | Slices of ∞-categories and of left and right fibrations |
| §4.1.3 | InfinityCategoryFoundations §7.6 | yes (tags 01G7 present) | yes | The Joyal model structure |
| §4.1.3 | InfinityCategoryFoundations §10.4.9 | yes (tags 02LL present) | yes | Prove the description of precomposition through coslices |
| §4.1.4 | InfinityCategoryFoundations §5.6 | yes (tags 01NT present) | yes | Slices of ∞-categories and of left and right fibrations |
| §4.2.1 | InfinityCategoryFoundations §7.2 | yes (tags 01DK present) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §4.2.2 | CartesianFibrations §1.2.3 | yes (tags 01TQ present) | yes | Prove the criterion over a partially ordered set |
| §4.2.2 | CartesianFibrations §1.3.1 | yes (tags 01UA present) | yes | Define cartesian and cocartesian fibrations |
| §4.2.2 | CartesianFibrations §3.1.3 | yes (tags 019N present) | yes | Define covariant transport along an edge |
| §4.2.2 | CartesianFibrations §3.1.6 | yes (tags 01VS present) | yes | Prove existence and uniqueness of covariant transport |
| §4.2.3 | InfinityCategoryFoundations §7.2 | yes (tags 01DK present) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §4.2.3 | InfinityCategoryFoundations §10.1 | yes (tags 01JD present) | yes | Morphism spaces and relative morphism spaces |
| §4.2.3 | InfinityCategoryFoundations §12.1 | yes (tags 01JH present) | yes | Essential surjectivity, fullness and faithfulness |
| §4.3.1 | InfinityCategoryFoundations §12.1 | yes (tags 01JH, 06S2 present) | yes | Essential surjectivity, fullness and faithfulness |
| §4.3.1 | InfinityCategoryFoundations §12.3 | yes (tags 01K0 present) | yes | Recognition of equivalences of ∞-categories |
| §4.3.2 | InfinityCategoryFoundations §7.2 | yes (tags 01DK present) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §4.3.2 | InfinityCategoryFoundations §12.1.7 | yes (tags 01JN present) | yes | Prove that a fully faithful functor of ∞-categories is conservat |
| §4.3.3 | InfinityCategoryFoundations §7.2 | yes (tags 01H3 present) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §4.4.1 | InfinityCategoryFoundations §7.2.13 | yes (tags 01DA present) | yes | Prove that the core commutes with exponentiation by a Kan comple |
| §4.4.1 | Straightening §3.1 | yes (tags 0209, 020D, 020F present) | yes | The ∞-category QC and the ∞-bicategory 𝐐𝐂 |
| §4.4.2 | InfinityCategoryFoundations §3.3.19 | yes (tags 055H present) | yes | Prove the universal property of `n`-truncations |
| §4.4.2 | InfinityCategoryFoundations §10.5 | yes (tags 01LE present) | yes | Morphism spaces of homotopy coherent and differential graded ner |
| §4.4.2 | InfinityCategoryFoundations §12.3 | yes (tags 058M present) | yes | Recognition of equivalences of ∞-categories |
| §4.4.2 | InfinityCategoryFoundations §13.1 | yes (tags 058S, 059P present) | yes | `n`-categories and homotopy `n`-categories |
| §4.4.2 | Straightening §3.1 | yes (tags 020D, 020F present) | yes | The ∞-category QC and the ∞-bicategory 𝐐𝐂 |
| Layer 5 Dependencies | CartesianFibrations §1.1.4 | yes | yes | Prove that cartesian edges are detected after base change to sim |
| Layer 5 Dependencies | CartesianFibrations §1.2 | yes | yes | The morphism-space criterion, transitivity and locally cartesian |
| Layer 5 Dependencies | CartesianFibrations §1.3.1 | yes | yes | Define cartesian and cocartesian fibrations |
| Layer 5 Dependencies | CartesianFibrations §2.1.1 | yes | yes | Define locally cartesian and locally cocartesian fibrations |
| Layer 5 Dependencies | CartesianFibrations §3.1 | yes | yes | Covariant and contravariant transport |
| Layer 5 Dependencies | CartesianFibrations §3.2 | yes | yes | The relative join and cocartesian fibrations over `Δ[1]` as mapp |
| §5.1.1 | CartesianFibrations §1.2.3 | yes (tags 01TQ present) | yes | Prove the criterion over a partially ordered set |
| §5.1.1 | CartesianFibrations §1.3.1 | yes (tags 01UA present) | yes | Define cartesian and cocartesian fibrations |
| §5.1.1 | CartesianFibrations §3.1.3 | yes (tags 019N present) | yes | Define covariant transport along an edge |
| §5.1.1 | CartesianFibrations §3.1.8 | yes (tags 01VN present) | yes | Define contravariant transport along an edge |
| §5.1.2 | CartesianFibrations §1.2.3 | yes (tags 01TQ present) | yes | Prove the criterion over a partially ordered set |
| §5.1.2 | CartesianFibrations §3.1.6 | yes (tags 01VS present) | yes | Prove existence and uniqueness of covariant transport |
| §5.1.2 | CartesianFibrations §3.1.9 | yes (tags 019X present) | yes | Prove existence and uniqueness of contravariant transport |
| §5.1.3 | CartesianFibrations §3.1.6 | yes (tags 01VS present) | yes | Prove existence and uniqueness of covariant transport |
| §5.1.3 | CartesianFibrations §3.1.9 | yes (tags 019X present) | yes | Prove existence and uniqueness of contravariant transport |
| §5.1.3 | CartesianFibrations §3.2 | yes | yes | The relative join and cocartesian fibrations over `Δ[1]` as mapp |
| §5.1.3 | CartesianFibrations §3.2.1 | yes (tags 0242 present) | yes | Construct the relative join |
| §5.1.3 | CartesianFibrations §3.2.10 | yes (tags 024J present) | yes | Prove that every functor is a covariant transport functor |
| §5.1.3 | CartesianFibrations §3.2.15 | yes (tags 024P present) | yes | Prove that a cocartesian fibration over `Δ[1]` is the mapping cy |
| §5.2.1 | CartesianFibrations §1.1.4 | yes (tags 01TE present) | yes | Prove that cartesian edges are detected after base change to sim |
| §5.2.1 | CartesianFibrations §1.2.1 | yes (tags 01TL present) | yes | Prove the morphism-space criterion |
| §5.2.1 | CartesianFibrations §1.2.3 | yes (tags 01TQ present) | yes | Prove the criterion over a partially ordered set |
| §5.2.1 | CartesianFibrations §1.2.7 | yes (tags 01TX present) | yes | Define locally `q`-cartesian and locally `q`-cocartesian edges |
| §5.2.1 | CartesianFibrations §1.2.12 | yes (tags 01U8 present) | yes | Prove the morphism-space criterion for locally cartesian edges |
| §5.2.1 | CartesianFibrations §1.3.1 | yes (tags 01UA present) | yes | Define cartesian and cocartesian fibrations |
| §5.2.2 | CartesianFibrations §2.1.1 | yes (tags 01UX present) | yes | Define locally cartesian and locally cocartesian fibrations |
| §5.2.2 | CartesianFibrations §3.1.3 | yes (tags 019N present) | yes | Define covariant transport along an edge |
| §5.2.2 | CartesianFibrations §3.1.8 | yes (tags 01VN present) | yes | Define contravariant transport along an edge |
| Layer 6 Dependencies | CartesianFibrations §1.2.3 | yes | yes | Prove the criterion over a partially ordered set |
| Layer 6 Dependencies | CartesianFibrations §3.2.7 | yes | yes | Prove the formula for morphism spaces in a relative join |
| Layer 6 Dependencies | CartesianFibrations §3.2.11 | yes | yes | Prove that every functor is a contravariant transport functor |
| Layer 6 Dependencies | CartesianFibrations §7.3 | yes | yes | Parametrized transport and the `hKan`-enriched transport represe |
| Layer 6 Dependencies | InfinityCategoryFoundations §1.3.15 | yes | yes | Prove the characterization of trivial Kan fibrations among Kan f |
| Layer 6 Dependencies | InfinityCategoryFoundations §5.6 | yes | yes | Slices of ∞-categories and of left and right fibrations |
| Layer 6 Dependencies | InfinityCategoryFoundations §7.1 | yes | yes | Isofibrations of ∞-categories and lifting of isomorphisms |
| Layer 6 Dependencies | InfinityCategoryFoundations §7.2 | yes | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| Layer 6 Dependencies | InfinityCategoryFoundations §10.3 | yes | yes | Oriented fiber products and the slice diagonal |
| Layer 6 Dependencies | InfinityCategoryFoundations §10.4 | yes | yes | Pinched morphism spaces and the composition law |
| Layer 6 Dependencies | InfinityCategoryFoundations §11.3 | yes | yes | Final, subterminal and discrete objects and monomorphisms |
| Layer 6 Dependencies | InfinityCategoryFoundations §12.1 | yes | yes | Essential surjectivity, fullness and faithfulness |
| Layer 6 Dependencies | Straightening §4.2.1 | yes | yes | Define |
| Layer 6 Dependencies | Straightening §5.7 | yes | yes | Corepresentable functors and corepresented left fibrations |
| §6.1.1 | CartesianFibrations §1.2.3 | yes (tags 01TQ present) | yes | Prove the criterion over a partially ordered set |
| §6.1.1 | CartesianFibrations §3.2.7 | yes (tags 024F present) | yes | Prove the formula for morphism spaces in a relative join |
| §6.1.1 | CartesianFibrations §3.2.11 | yes (tags 024K present) | yes | Prove that every functor is a contravariant transport functor |
| §6.1.2 | InfinityCategoryFoundations §10.4 | yes (tags 01PQ present) | yes | Pinched morphism spaces and the composition law |
| §6.1.3 | CartesianFibrations §7.3 | yes (tags 02GX present) | yes | Parametrized transport and the `hKan`-enriched transport represe |
| §6.1.3 | InfinityCategoryFoundations §5.6 | yes (tags 018K present) | yes | Slices of ∞-categories and of left and right fibrations |
| §6.1.3 | InfinityCategoryFoundations §11.3 | yes (tags 02HM present) | yes | Final, subterminal and discrete objects and monomorphisms |
| §6.1.3 | Straightening §4.2.1 | yes (tags 028V present) | yes | Define |
| §6.1.3 | Straightening §5.7.1 | yes (tags 038A present) | yes | Define corepresentable functors |
| §6.1.3 | Straightening §5.7.3 | yes (tags 02FR present) | yes | Define corepresentable `hKan`-enriched functors |
| §6.1.3 | Straightening §5.7.4 | yes (tags 038H present) | yes | Prove |
| §6.1.3 | Straightening §5.7.8 | yes (tags 02J8 present) | yes | Prove |
| §6.1.3 | Straightening §5.7.9 | yes (tags 038J present) | yes | Prove the existence and uniqueness of corepresentable functors |
| §6.1.4 | InfinityCategoryFoundations §11.3.11 | yes (tags 02HG present) | yes | Prove that final objects lift to final objects of coslices |
| §6.2 | InfinityCategoryFoundations §10.3.9 | yes (tags 01KU present) | yes | Prove that the slice and coslice diagonal morphisms are equivale |
| §6.2.1 | InfinityCategoryFoundations §5.6 | yes (tags 018K present) | yes | Slices of ∞-categories and of left and right fibrations |
| §6.2.1 | InfinityCategoryFoundations §10.3.9 | yes (tags 01KU present) | yes | Prove that the slice and coslice diagonal morphisms are equivale |
| §6.2.1 | InfinityCategoryFoundations §10.4.10 | yes (tags 02R3 present) | yes | Prove the description of morphism spaces of a coslice as homotop |
| §6.2.1 | InfinityCategoryFoundations §11.3.1 | yes (tags 02H7 present) | yes | Prove the comparison of final and initial objects with the morph |
| §6.2.1 | InfinityCategoryFoundations §11.3.9 | yes (tags 02HN present) | yes | Prove uniqueness of final objects up to isomorphism |
| §6.2.1 | InfinityCategoryFoundations §12.1.8 | yes (tags 046S present) | yes | Prove the criterion for homotopy fiber products |
| §6.2.1 | InfinityCategoryFoundations §12.1.9 | yes (tags 05P5 present) | yes | Prove that for an inner fibration of ∞-categories `U : E → C` an |
| §6.2.2 | InfinityCategoryFoundations §11.3.8 | yes (tags 02HM present) | yes | Prove that final objects form a contractible Kan complex |
| §6.2.3 | InfinityCategoryFoundations §1.3.15 | yes (tags 00ZP present) | yes | Prove the characterization of trivial Kan fibrations among Kan f |
| §6.2.3 | InfinityCategoryFoundations §5.6 | yes (tags 018K present) | yes | Slices of ∞-categories and of left and right fibrations |
| §6.2.3 | InfinityCategoryFoundations §7.1 | yes (tags 01H0 present) | yes | Isofibrations of ∞-categories and lifting of isomorphisms |
| §6.2.3 | InfinityCategoryFoundations §7.2.20 | yes (tags 01F4 present) | yes | Prove that exponentiation of isofibrations induces Kan fibration |
| Layer 7 Dependencies | InfinityCategoryFoundations §1.1 | yes | yes | Kan fibrations, covering maps and homotopy equivalences |
| Layer 7 Dependencies | InfinityCategoryFoundations §5.2 | yes | yes | Inner anodyne maps and exponentiation for inner fibrations |
| Layer 7 Dependencies | InfinityCategoryFoundations §5.6 | yes | yes | Slices of ∞-categories and of left and right fibrations |
| Layer 7 Dependencies | InfinityCategoryFoundations §10.1 | yes | yes | Morphism spaces and relative morphism spaces |
| Layer 7 Dependencies | InfinityCategoryFoundations §10.4 | yes | yes | Pinched morphism spaces and the composition law |
| Layer 7 Dependencies | InfinityCategoryFoundations §14.0 | yes | yes | Prerequisites: ordinals, cardinals and small sets |
| §7.1.1 | InfinityCategoryFoundations §10.1 | yes (tags 01J5 present) | yes | Morphism spaces and relative morphism spaces |
| §7.1.1 | InfinityCategoryFoundations §10.4 | yes (tags 01PQ present) | yes | Pinched morphism spaces and the composition law |
| §7.1.4 | InfinityCategoryFoundations §5.6 | yes (tags 02LJ present) | yes | Slices of ∞-categories and of left and right fibrations |
| §7.1.5 | InfinityCategoryFoundations §1.1 | yes (tags 03X4 present) | yes | Kan fibrations, covering maps and homotopy equivalences |
| §7.1.5 | InfinityCategoryFoundations §5.2 | yes (tags 01BP present) | yes | Inner anodyne maps and exponentiation for inner fibrations |
| §7.1.5 | InfinityCategoryFoundations §14.0 | yes (tags 03QV present) | yes | Prerequisites: ordinals, cardinals and small sets |
| Layer 8 Dependencies | InfinityCategoryFoundations §5.2.3 | yes | yes | Construct the functorial replacement of a simplicial set by an ∞ |
| Layer 8 Dependencies | InfinityCategoryFoundations §7.2 | yes | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| Layer 8 Dependencies | InfinityCategoryFoundations §7.3 | yes | yes | Equivalences, categorical equivalences and isofibrations |
| Layer 8 Dependencies | InfinityCategoryFoundations §7.7.5 | yes | yes | Prove the characterization of categorical equivalences by functi |
| Layer 8 Dependencies | InfinityCategoryFoundations §7.9 | yes | yes | Equivalences of ∞-categories and the homotopy category `hQCat` |
| Layer 8 Dependencies | InfinityCategoryFoundations §8.2 | yes | yes | Categorical pullback and pushout squares |
| Layer 8 Dependencies | InfinityCategoryFoundations §11.3.15 | yes | yes | Prove that a simplicial set with an initial or a terminal vertex |
| Layer 8 Dependencies | InfinityCategoryFoundations §12.3 | yes | yes | Recognition of equivalences of ∞-categories |
| Layer 8 Dependencies | InfinityCategoryFoundations §13.3.7 | yes | yes | Prove stability under filtered colimits |
| Layer 8 Dependencies | InfinityCategoryFoundations §14.1.2 | yes | yes | Prove that small simplicial sets are closed under small colimits |
| Layer 8 Dependencies | InfinityCategoryFoundations §14.2 | yes | yes | Essential smallness of simplicial sets and Kan complexes |
| Layer 8 Dependencies | Straightening §1.4.2 | yes | yes | Prove the two-out-of-six property of isomorphisms |
| Layer 8 Dependencies | Straightening §3.1.1 | yes | yes | Define the simplicial category `QCat` and the ∞-category of ∞-ca |
| Layer 8 Dependencies | Straightening §7.0.1 | yes | yes | Construct the natural transformation of homotopy coherent nerves |
| §8.1.1 | InfinityCategoryFoundations §7.2 | yes (tags 01DK, 02BY present) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §8.1.1 | InfinityCategoryFoundations §7.9.4 | yes (tags 01P0 present) | yes | Prove that the nerve induces a fully faithful functor from the 1 |
| §8.1.2 | InfinityCategoryFoundations §7.3 | yes (tags 01DY, 01E8 present) | yes | Equivalences, categorical equivalences and isofibrations |
| §8.1.2 | InfinityCategoryFoundations §7.9.4 | yes (tags 01P0 present) | yes | Prove that the nerve induces a fully faithful functor from the 1 |
| §8.1.2 | InfinityCategoryFoundations §12.3 | yes (tags 01K0 present) | yes | Recognition of equivalences of ∞-categories |
| §8.1.3 | InfinityCategoryFoundations §7.7.5 | yes (tags 01EF present) | yes | Prove the characterization of categorical equivalences by functi |
| §8.1.3 | InfinityCategoryFoundations §7.9.8 | yes | yes | Prove the closure properties of equivalences of ∞-categories. Le |
| §8.1.3 | InfinityCategoryFoundations §8.2.16 | yes (tags 01HK present) | yes | Prove |
| §8.1.4 | InfinityCategoryFoundations §7.2.13 | yes (tags 01DA present) | yes | Prove that the core commutes with exponentiation by a Kan comple |
| §8.1.4 | InfinityCategoryFoundations §7.9.8 | yes | yes | Prove the closure properties of equivalences of ∞-categories. Le |
| §8.1.4 | InfinityCategoryFoundations §11.3.15 | yes | yes | Prove that a simplicial set with an initial or a terminal vertex |
| §8.1.5 | InfinityCategoryFoundations §8.2.17 | yes (tags 01HJ present) | yes | Prove that equivalences are stable under base change along isofi |
| §8.2.1 | InfinityCategoryFoundations §8.2 | yes (tags 033J, 033M, 033R present) | yes | Categorical pullback and pushout squares |
| §8.2.1 | InfinityCategoryFoundations §8.2.10 | yes (tags 033J present) | yes | Prove transitivity |
| §8.2.1 | InfinityCategoryFoundations §8.2.12 | yes (tags 033M present) | yes | Prove |
| §8.2.1 | InfinityCategoryFoundations §8.2.14 | yes (tags 033P, 033R present) | yes | Prove the criterion for squares containing an isofibration |
| §8.2.2 | InfinityCategoryFoundations §8.2.31 | yes (tags 01FF, 01FJ present) | yes | Prove the criterion for squares containing a monomorphism |
| §8.2.3 | Straightening §1.4.2 | yes (tags 0051 present) | yes | Prove the two-out-of-six property of isomorphisms |
| §8.2.4 | InfinityCategoryFoundations §8.2.31 | yes (tags 01FJ present) | yes | Prove the criterion for squares containing a monomorphism |
| §8.2.4 | InfinityCategoryFoundations §14.1.2 | yes (tags 03S6 present) | yes | Prove that small simplicial sets are closed under small colimits |
| §8.2.5 | InfinityCategoryFoundations §5.2.3 | yes (tags 01BQ present) | yes | Construct the functorial replacement of a simplicial set by an ∞ |
| §8.2.6 | InfinityCategoryFoundations §13.3.7 | yes (tags 01HH, 06T2 present) | yes | Prove stability under filtered colimits |
| §8.2.7 | InfinityCategoryFoundations §14.2.2 | yes | yes | Prove invariance of essential smallness under categorical equiva |
| §8.2.7 | InfinityCategoryFoundations §14.2.4 | yes (tags 03SN present) | yes | Prove that κ-small simplicial sets are essentially κ-small |
| §8.3.1 | InfinityCategoryFoundations §7.2 | yes (tags 01DK present) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §8.3.2 | Straightening §3.1.1 | yes (tags 0209 present) | yes | Define the simplicial category `QCat` and the ∞-category of ∞-ca |
| §8.3.2 | Straightening §7.0.1 | yes (tags 00KZ, 00L4 present) | yes | Construct the natural transformation of homotopy coherent nerves |
| Layer 9 Dependencies | InfinityCategoryFoundations §7.2 | yes | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| Layer 9 Dependencies | InfinityCategoryFoundations §7.6.2 | yes | yes | Prove that every categorical anodyne extension, and in particula |
| Layer 9 Dependencies | InfinityCategoryFoundations §10.1 | yes | yes | Morphism spaces and relative morphism spaces |
| Layer 9 Dependencies | InfinityCategoryFoundations §10.4 | yes | yes | Pinched morphism spaces and the composition law |
| Layer 9 Dependencies | InfinityCategoryFoundations §12.1 | yes | yes | Essential surjectivity, fullness and faithfulness |
| §9.1.3 | InfinityCategoryFoundations §7.2 | yes (tags 01DK present) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §9.1.4 | InfinityCategoryFoundations §7.6.2 | yes | yes | Prove that every categorical anodyne extension, and in particula |
| §9.1.4 | InfinityCategoryFoundations §12.1 | yes (tags 01JH present) | yes | Essential surjectivity, fullness and faithfulness |
| §9.2.1 | InfinityCategoryFoundations §10.1 | yes (tags 01J5, 01JB present) | yes | Morphism spaces and relative morphism spaces |
| §9.2.1 | InfinityCategoryFoundations §10.4 | yes (tags 01PQ, 02R3 present) | yes | Pinched morphism spaces and the composition law |
| §9.2.1 | InfinityCategoryFoundations §10.4.10 | yes (tags 02R3 present) | yes | Prove the description of morphism spaces of a coslice as homotop |
| Layer 10 Dependencies | CartesianFibrations §1.1 | yes | yes | Cartesian edges and their elementary calculus |
| Layer 10 Dependencies | CartesianFibrations §1.2 | yes | yes | The morphism-space criterion, transitivity and locally cartesian |
| Layer 10 Dependencies | CartesianFibrations §1.3.1 | yes | yes | Define cartesian and cocartesian fibrations |
| Layer 10 Dependencies | CartesianFibrations §3.1.6 | yes | yes | Prove existence and uniqueness of covariant transport |
| Layer 10 Dependencies | CartesianFibrations §3.1.9 | yes | yes | Prove existence and uniqueness of contravariant transport |
| Layer 10 Dependencies | CartesianFibrations §7.4.3 | yes | yes | Prove that the projections of an oriented fiber product are fibr |
| Layer 10 Dependencies | InfinityCategoryFoundations §1.3.13 | yes | yes | Prove the fiberwise criterion for weak homotopy equivalences of  |
| Layer 10 Dependencies | InfinityCategoryFoundations §2.1 | yes | yes | Homotopy fiber products and homotopy pullback squares |
| Layer 10 Dependencies | InfinityCategoryFoundations §10.1 | yes | yes | Morphism spaces and relative morphism spaces |
| Layer 10 Dependencies | InfinityCategoryFoundations §10.3 | yes | yes | Oriented fiber products and the slice diagonal |
| Layer 10 Dependencies | InfinityCategoryFoundations §10.4 | yes | yes | Pinched morphism spaces and the composition law |
| Layer 10 Dependencies | InfinityCategoryFoundations §11.3 | yes | yes | Final, subterminal and discrete objects and monomorphisms |
| §10.1.1 | CartesianFibrations §1.1.3 | yes (tags 01TB present) | yes | Prove that isomorphisms are the cartesian edges over isomorphism |
| §10.1.1 | CartesianFibrations §1.2.1 | yes (tags 01TL present) | yes | Prove the morphism-space criterion |
| §10.1.1 | CartesianFibrations §1.2.4 | yes (tags 01TS present) | yes | Prove the two-out-of-three property for composites |
| §10.1.1 | CartesianFibrations §1.3.1 | yes (tags 01UA present) | yes | Define cartesian and cocartesian fibrations |
| §10.1.1 | InfinityCategoryFoundations §2.1.13 | yes | yes | Prove the criterion for squares with a weak homotopy equivalence |
| §10.1.1 | InfinityCategoryFoundations §10.4.5 | yes (tags 01PK present) | yes | Prove the Segal condition for chains |
| §10.1.2 | CartesianFibrations §1.2.3 | yes (tags 01TQ present) | yes | Prove the criterion over a partially ordered set |
| §10.1.2 | CartesianFibrations §1.2.9 | yes (tags 01U5 present) | yes | Prove uniqueness of locally cartesian lifts |
| §10.1.2 | CartesianFibrations §3.1.6 | yes (tags 01VS present) | yes | Prove existence and uniqueness of covariant transport |
| §10.1.2 | InfinityCategoryFoundations §1.3.13 | yes (tags 00ZN present) | yes | Prove the fiberwise criterion for weak homotopy equivalences of  |
| §10.1.2 | InfinityCategoryFoundations §10.1.9 | yes | yes | Prove that an inner fibration of ∞-categories induces Kan fibrat |
| §10.1.2 | InfinityCategoryFoundations §10.4.5 | yes (tags 01PK present) | yes | Prove the Segal condition for chains |
| §10.1.3 | CartesianFibrations §1.2.3 | yes (tags 01TQ present) | yes | Prove the criterion over a partially ordered set |
| §10.1.3 | CartesianFibrations §3.1.9 | yes (tags 019X present) | yes | Prove existence and uniqueness of contravariant transport |
| §10.1.4 | CartesianFibrations §7.4.3 | yes (tags 0478 present) | yes | Prove that the projections of an oriented fiber product are fibr |
| §10.1.4 | InfinityCategoryFoundations §2.1.2 | yes (tags 010B present) | yes | Construct the homotopy fiber product |
| §10.1.4 | InfinityCategoryFoundations §10.3.1 | yes (tags 01KF present) | yes | Define the oriented fiber product |
| §10.1.4 | InfinityCategoryFoundations §11.3.12 | yes (tags 02J2 present) | yes | Prove the characterization of isomorphisms as final and initial  |
| §10.1.5 | CartesianFibrations §1.1.1 | yes (tags 01T7 present) | yes | Define `q`-cartesian and `q`-cocartesian edges |
| §10.1.5 | CartesianFibrations §7.4.3 | yes (tags 0478 present) | yes | Prove that the projections of an oriented fiber product are fibr |
| Layer 11 | CartesianFibrations §2.2.3 | yes | yes | Prove the fiberwise equivalence theorem |
| Layer 11 Dependencies | CartesianFibrations §1.1.3 | yes | yes | Prove that isomorphisms are the cartesian edges over isomorphism |
| Layer 11 Dependencies | CartesianFibrations §1.3.3 | yes | yes | Prove stability under base change, with cartesian edges |
| Layer 11 Dependencies | CartesianFibrations §1.3.9 | yes | yes | Prove the characterization of right fibrations |
| Layer 11 Dependencies | CartesianFibrations §1.3.12 | yes | yes | Prove stability under passage to full simplicial subsets |
| Layer 11 Dependencies | CartesianFibrations §2.2.3 | yes | yes | Prove the fiberwise equivalence theorem |
| Layer 11 Dependencies | CartesianFibrations §2.3.10 | yes | yes | Prove the fiberwise criterion for equivalences of fibrations |
| Layer 11 Dependencies | CartesianFibrations §6.1.4 | yes | yes | Prove that cartesian and cocartesian fibrations of ∞-categories  |
| Layer 11 Dependencies | CartesianFibrations §6.1.6 | yes | yes | Prove that `Fun(C/B, D) → B` is a cartesian fibration |
| Layer 11 Dependencies | CartesianFibrations §6.1.7 | yes | yes | Prove the description of contravariant transport for relative ex |
| Layer 11 Dependencies | CartesianFibrations §6.3.1 | yes | yes | Prove the extension of cocartesian fibrations along categorical  |
| Layer 11 Dependencies | CartesianFibrations §7.3.3 | yes | yes | Prove that parametrized transport is functorial in the fibration |
| Layer 11 Dependencies | InfinityCategoryFoundations §5.2.3 | yes | yes | Construct the functorial replacement of a simplicial set by an ∞ |
| Layer 11 Dependencies | InfinityCategoryFoundations §8.3.10 | yes | yes | Construct the relative exponential `Fun(C/B, D)` |
| §11.1.1 | CartesianFibrations §1.3.12 | yes (tags 02R5 present) | yes | Prove stability under passage to full simplicial subsets |
| §11.1.1 | CartesianFibrations §2.3.10 | yes (tags 028B present) | yes | Prove the fiberwise criterion for equivalences of fibrations |
| §11.1.1 | CartesianFibrations §6.1.6 | yes (tags 0472 present) | yes | Prove that `Fun(C/B, D) → B` is a cartesian fibration |
| §11.1.1 | CartesianFibrations §6.1.7 | yes (tags 0473 present) | yes | Prove the description of contravariant transport for relative ex |
| §11.1.1 | CartesianFibrations §7.3.3 | yes (tags 02RR present) | yes | Prove that parametrized transport is functorial in the fibration |
| §11.1.1 | InfinityCategoryFoundations §8.3.10 | yes (tags 046N present) | yes | Construct the relative exponential `Fun(C/B, D)` |
| §11.1.3 | CartesianFibrations §1.1.3 | yes (tags 01TB present) | yes | Prove that isomorphisms are the cartesian edges over isomorphism |
| §11.1.3 | CartesianFibrations §1.3.9 | yes (tags 01UM present) | yes | Prove the characterization of right fibrations |
| §11.1.3 | CartesianFibrations §6.1.4 | yes (tags 025H present) | yes | Prove that cartesian and cocartesian fibrations of ∞-categories  |
| §11.1.3 | CartesianFibrations §6.1.6 | yes (tags 0472 present) | yes | Prove that `Fun(C/B, D) → B` is a cartesian fibration |
| §11.1.3 | CartesianFibrations §6.3.1 | yes (tags 029E present) | yes | Prove the extension of cocartesian fibrations along categorical  |
| §11.1.3 | InfinityCategoryFoundations §5.2.3 | yes (tags 01BQ present) | yes | Construct the functorial replacement of a simplicial set by an ∞ |
| §11.1.3 | InfinityCategoryFoundations §8.3.10 | yes (tags 046N present) | yes | Construct the relative exponential `Fun(C/B, D)` |
| §11.1.4 | CartesianFibrations §1.3.3 | yes (tags 01UF present) | yes | Prove stability under base change, with cartesian edges |
| §11.1.4 | CartesianFibrations §2.2.3 | yes | yes | Prove the fiberwise equivalence theorem |
| Layer 12 Dependencies | InfinityCategoryFoundations §2.1 | yes | yes | Homotopy fiber products and homotopy pullback squares |
| Layer 12 Dependencies | InfinityCategoryFoundations §6.1 | yes | yes | Finite simplicial sets and exactness of geometric realization |
| Layer 12 Dependencies | InfinityCategoryFoundations §6.2 | yes | yes | Weak homotopy equivalences, Milnor's theorem and Serre fibration |
| Layer 12 Dependencies | InfinityCategoryFoundations §8.2 | yes | yes | Categorical pullback and pushout squares |
| §12.1.2 | InfinityCategoryFoundations §2.1.19 | yes (tags 0111 present) | yes | Prove homotopy invariance |
| §12.1.2 | InfinityCategoryFoundations §2.1.21 | yes (tags 01GN present) | yes | Prove stability under passage to summands |
| §12.1.2 | InfinityCategoryFoundations §8.2 | yes (tags 01F7 present) | yes | Categorical pullback and pushout squares |
| §12.1.3 | InfinityCategoryFoundations §6.1 | yes | yes | Finite simplicial sets and exactness of geometric realization |
| §12.1.3 | InfinityCategoryFoundations §8.2.31 | yes (tags 01FF present) | yes | Prove the criterion for squares containing a monomorphism |
| §12.1.5 | InfinityCategoryFoundations Layer 6 | yes | yes | Comparison with topological spaces |
| §12.1.5 | InfinityCategoryFoundations §6.2.3 | yes (tags 0142 present) | yes | Prove Milnor's theorem in Kerodon's form |
| §12.1.5 | InfinityCategoryFoundations §6.2.10 | yes (tags 012Z present) | yes | Prove Milnor's comparison of homotopy categories |
| §12.1.9 | InfinityCategoryFoundations §8.2.31 | yes (tags 01FF present) | yes | Prove the criterion for squares containing a monomorphism |
| Layer 13 Dependencies | InfinityCategoryFoundations §1.3 | yes | yes | Subdivision, Ex^∞ and the fiberwise criteria |
| Layer 13 Dependencies | InfinityCategoryFoundations §5.5 | yes | yes | Joins and slices of simplicial sets |
| Layer 13 Dependencies | InfinityCategoryFoundations §11.3.15 | yes | yes | Prove that a simplicial set with an initial or a terminal vertex |
| §13.1.1 | InfinityCategoryFoundations §1.3 | yes | yes | Subdivision, Ex^∞ and the fiberwise criteria |
| §13.1.2 | InfinityCategoryFoundations §1.3.6 | yes (tags 04HN, 04HQ present) | yes | Construct the comparison `ψ_X : N(Δ_X) ⟶ Sd(X)` from the nerve o |
| §13.2.1 | InfinityCategoryFoundations §1.3.7 | yes (tags 00YL present) | yes | Prove that the subdivision of a braced simplicial set is the ner |
| §13.2.1 | InfinityCategoryFoundations §5.5 | yes | yes | Joins and slices of simplicial sets |
| §13.2.3 | InfinityCategoryFoundations §11.3.15 | yes | yes | Prove that a simplicial set with an initial or a terminal vertex |
| Conventions | CartesianFibrations §3.1 | yes (tags 01VS present) | yes | Covariant and contravariant transport |
| Conventions | InfinityCategoryFoundations §7.9.1 | yes | yes | Construct the homotopy category of ∞-categories `hQCat` |
| Conventions | InfinityCategoryFoundations §10.1 | yes | yes | Morphism spaces and relative morphism spaces |
| Conventions | InfinityCategoryFoundations §10.4 | yes (tags 01PQ present) | yes | Pinched morphism spaces and the composition law |
| Conventions | InfinityCategoryFoundations Layer 14 | yes | yes | Smallness, essential smallness and the recognition theorem |
| Conventions | InfinityCategoryFoundations §14.3.6 | yes | yes | Define locally small ∞-categories and compare with the library |
| Conventions | Straightening §5.7.9 | yes | yes | Prove the existence and uniqueness of corepresentable functors |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.1.1 | yes | yes | Define `q`-cartesian and `q`-cocartesian edges |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.1.3 | yes | yes | Prove that isomorphisms are the cartesian edges over isomorphism |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.1.4 | yes | yes | Prove that cartesian edges are detected after base change to sim |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.2.1 | yes | yes | Prove the morphism-space criterion |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.2.3 | yes | yes | Prove the criterion over a partially ordered set |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.2.4 | yes | yes | Prove the two-out-of-three property for composites |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.2.7 | yes | yes | Define locally `q`-cartesian and locally `q`-cocartesian edges |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.2.9 | yes | yes | Prove uniqueness of locally cartesian lifts |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.2.12 | yes | yes | Prove the morphism-space criterion for locally cartesian edges |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.3.1 | yes | yes | Define cartesian and cocartesian fibrations |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.3.3 | yes | yes | Prove stability under base change, with cartesian edges |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.3.9 | yes | yes | Prove the characterization of right fibrations |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.3.12 | yes | yes | Prove stability under passage to full simplicial subsets |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §2.1.1 | yes | yes | Define locally cartesian and locally cocartesian fibrations |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §2.2.3 | yes | yes | Prove the fiberwise equivalence theorem |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §2.3 | yes | yes | Equivalences of inner fibrations over a base |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.1.3 | yes | yes | Define covariant transport along an edge |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.1.6 | yes | yes | Prove existence and uniqueness of covariant transport |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.1.8 | yes | yes | Define contravariant transport along an edge |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.1.9 | yes | yes | Prove existence and uniqueness of contravariant transport |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.2.1 | yes | yes | Construct the relative join |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.2.7 | yes | yes | Prove the formula for morphism spaces in a relative join |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.2.10 | yes | yes | Prove that every functor is a covariant transport functor |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.2.11 | yes | yes | Prove that every functor is a contravariant transport functor |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.2.15 | yes | yes | Prove that a cocartesian fibration over `Δ[1]` is the mapping cy |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §6.1.4 | yes | yes | Prove that cartesian and cocartesian fibrations of ∞-categories  |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §6.1.6 | yes | yes | Prove that `Fun(C/B, D) → B` is a cartesian fibration |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §6.1.7 | yes | yes | Prove the description of contravariant transport for relative ex |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §6.3.1 | yes | yes | Prove the extension of cocartesian fibrations along categorical  |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §7.3 | yes | yes | Parametrized transport and the `hKan`-enriched transport represe |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §7.4.3 | yes | yes | Prove that the projections of an oriented fiber product are fibr |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §1.1 | yes | yes | Kan fibrations, covering maps and homotopy equivalences |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §1.3 | yes | yes | Subdivision, Ex^∞ and the fiberwise criteria |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §1.3.6 | yes | yes | Construct the comparison `ψ_X : N(Δ_X) ⟶ Sd(X)` from the nerve o |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §1.3.7 | yes | yes | Prove that the subdivision of a braced simplicial set is the ner |
| From TauCetiRoadmap.Straightening | Straightening §1.4.2 | yes | yes | Prove the two-out-of-six property of isomorphisms |
| From TauCetiRoadmap.Straightening | Straightening §3.1 | yes | yes | The ∞-category QC and the ∞-bicategory 𝐐𝐂 |
| From TauCetiRoadmap.Straightening | Straightening §4.2.1 | yes | yes | Define |
| From TauCetiRoadmap.Straightening | Straightening §5.7.1 | yes | yes | Define corepresentable functors |
| From TauCetiRoadmap.Straightening | Straightening §5.7.3 | yes | yes | Define corepresentable `hKan`-enriched functors |
| From TauCetiRoadmap.Straightening | Straightening §5.7.4 | yes | yes | Prove |
| From TauCetiRoadmap.Straightening | Straightening §5.7.8 | yes | yes | Prove |
| From TauCetiRoadmap.Straightening | Straightening §5.7.9 | yes | yes | Prove the existence and uniqueness of corepresentable functors |
| From TauCetiRoadmap.Straightening | Straightening §7.0.1 | yes | yes | Construct the natural transformation of homotopy coherent nerves |
| §4.4.1 | ModelCategoryTheory, Part KanQuillen §2.2.2 | yes (at #5440) | yes | `exInfty.obj X` is a Kan complex |
| §4.4.1 | ModelCategoryTheory, Part KanQuillen §2.2.3 | yes (at #5440) | yes | `toExInfty.app X` is a monomorphism and a weak homotopy equivalence |
| §8.1.4 | ModelCategoryTheory, Part KanQuillen §2.2.2 | yes (at #5440) | yes | `exInfty.obj X` is a Kan complex |
| §8.1.4 | ModelCategoryTheory, Part KanQuillen §2.2.3 | yes (at #5440) | yes | `toExInfty.app X` is a monomorphism and a weak homotopy equivalence |
| Layer 4 Dependencies | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes (at #5440) | yes | as above |
| Layer 8 Dependencies | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes (at #5440) | yes | as above |
| From TauCetiRoadmap.ModelCategoryTheory | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes (at #5440) | yes | as above |

- Source locators checked against the text: about 190 numbered Kerodon statements, covering §6.1.4, §6.1.6, §6.2.1–§6.2.7, §6.3.1–§6.3.6, Cor. 7.2.1.11–12 and Cor. 8.3.4.10. All ten HTT locators and their printed pages (pp. 340–368) were also checked. Cached texts: Kerodon PDF of 25 June 2026 and HTT of April 2017.
- Library declarations opened at the pin: 34 in Tau Ceti and 18 in Mathlib. Tau Ceti examples: `SSet.IsLocalization`, `SSet.IsFullyFaithful`, `SSet.comma`, `SSet.coslice.homEquiv`, `SSet.fullEnhancedSubcategory`, `SSet.mappingSpace.comp`, `SSet.rightMappingSpace.postcomp`, `SSet.IsWeakHomotopyEquivalence`, `TauCeti.Bicategory.Co`. Mathlib examples: `SSet.Edge.mk'`, `SSet.Nonsingular.of_mono`, `Bicategory.postcomp`, `tensorRightHomEquiv`. Neither library has a relative join, which confirms the docstring.
- Cross-roadmap citations resolved: about 490 occurrences, 343 distinct section–unit pairs, all found at #5273 with their tags. Part KanQuillen §2.2.2–§2.2.3 resolves at #5440. GeneralizedCohomology §2.11 was read on main and at #5273.
- Automatic checks: all passed. Dependency check output: `depcheck: 27 roadmaps, 117 edges, 0 problem(s)`, with no UPWARD or CYCLE line. That check does not read citations of the form "Part <Name> §n", so the dependency on #5273 and #5440 was established by hand.
- Elaboration: `lake env lean` on `Suggested.lean` gives 16 `sorry` warnings and nothing else. The `#check @` output of all 40 declarations matches the README statements, quasicategory binders included. One-tactic probes (`simp`, `exact?`) close no theorem.
- Overlap check: read Straightening, CartesianFibrations and InfinityCategoryFoundations (#5273 heads); AdjunctionsAndLocalizations and LimitsAndKanExtensions (#2270 head); EnhancedDerivedSheaves, MatesDoubleCategories and GeneralizedCohomology (main). Owners of what is shared:
  - Adjunctions, reflective subcategories, reflective localizations and `C[W⁻¹]` with AdjunctionsAndLocalizations: no single owner (R01).
  - Kerodon Lemma 6.2.5.6: CartesianFibrations assigns it to this roadmap, so this roadmap owns it.
  - Mapping-space adjunctions, HTT 5.2.7.12 in its unit-map form, and relative localization with its colimit property: GeneralizedCohomology §2.11 owns them; this roadmap states declared variants and does not consume §2.11.
  - Coherent mates: EnhancedDerivedSheaves §E3.4 owns them, and this roadmap excludes them.
  - Nothing else is shared.

Downstream use: LimitsAndKanExtensions' cofinality theorem (Kerodon Cor. 7.2.1.12; README Downstream consumers), 4 clauses: simplicial set → Mathlib `SSet`; poset → `PartialOrder` and Mathlib `nerve`; universally localizing map → §13.2.4 `exists_isUniversallyLocalizing_nerve`; universally localizing implies left cofinal → Kerodon Cor. 7.2.1.11, owned by that planned consumer.

Downstream use: AccessibleAndPresentable's local-object reflection (README Downstream consumers), 6 clauses: ∞-category → `SSet.Quasicategory`; set of morphisms → `Set (C _⦋1⦌)`; local objects → §9.2.1 `IsLocalObject`; full subcategory → Tau Ceti `SSet.fullEnhancedSubcategory`; reflective → §4.1.2 `IsReflective`; inclusion has a left adjoint → §4.2.4 `hasLeftAdjoint_ι_iff_isReflective`. The 3-line probe elaborates.

Downstream use: YonedaEmbedding's `LFun(C, D) ≃ RFun(D, C)ᵒᵖ` (README Downstream consumers and Scope), 5 clauses: `LFun`, `RFun` → §2.1.2 `leftAdjointFunctors`, `rightAdjointFunctors`; quasicategory structure → Tau Ceti instance on `fullEnhancedSubcategory`, found only after unfolding (N01); opposite → Mathlib `SSet.opFunctor`; equivalence → Tau Ceti `SSet.QCat.IsCategoricalEquivalence`; the map `F ↦ Fᴿ` → §2.2.2 (3) and §6.2.3.

Source independence: 16 passages compared with 2 sources (Kerodon, HTT), sharing no wording beyond forced mathematical phrasing. The largest share is Kerodon's, about 270 of 300 numbered locators. Contents compared with Kerodon chapter 6: the layers follow its section order (L1↔§6.1.2–6.1.4, 6.1.6; L2–L3↔§6.2.1; L4↔§6.2.2; L5↔§6.2.5; L6↔§6.2.6 plus §6.2; L7↔§6.2.7; L8↔§6.3.1–6.3.2; L9↔§6.3.3+§6.2.3; L10↔§6.2.4; L11↔§6.3.4; L12↔§6.3.5; L13↔§6.3.6). *Needs:* lines force that order except for the placement of L7 and L8. One split and two merges break one-to-one correspondence, so the arrangement is close to the source's but not a copy.

Research link: Layers 2–6 and 8–9 are the adjunction and localization theory of Lurie's Higher Topos Theory §5.2 (2009) and Kerodon chapter 6. They are prerequisites of HTT's presentable ∞-categories and Bousfield localization, and of Kerodon's cofinality results (Cor. 7.2.1.11–12). This rests on the README's Downstream consumers and on HTT §5.2.

## Not verifiable

- none. All sampled locators were read in the cached Kerodon and HTT texts, and the supplier and overlapping roadmaps were read at their pull-request heads through the roadmap tool.

## Source issues

- **Misprint** in Kerodon at Prop. 6.2.1.14, proof (p. 1348): the source writes the chosen unit as `id_C → F∘G′` and the whiskered map as `id_F∘γ : F∘G′ → F∘G`; it should be `G′∘F` and `γ∘id_F : G′∘F → G∘F`; affects nothing.
- **Misprint** in Kerodon at Ex. 6.2.1.9, second bullet (p. 1347): the source gives a counit with target `id_C` and calls its nerve "the unit"; it should be target `id_D` and "the counit"; affects nothing.
- **Error** in Kerodon at Ex. 6.2.2.9 (p. 1353): the source says that for `X` in `C′`, `u : X → Y` exhibits a `C′`-reflection iff `u` is an isomorphism; this fails when `Y ∉ C′` and `C′` is not replete; it should assume `Y ∈ C′` or `C′` replete; affects nothing.
- **Misprint** in Kerodon at Rem. 6.2.2.26 (p. 1359): the source says `ε` is compatible with `ε` up to homotopy; it should be compatible with `η`; affects nothing.
- **Misprint** in Kerodon at Lemma 6.2.4.1 and its proof (p. 1366): the conclusion says reflective in `E`, and the proof invokes condition (0) to choose `v_X`, `v_Y`; it should say reflective in `C` and invoke condition (3); affects nothing.
- **Misprint** in Kerodon at Rem. 6.2.4.7 (p. 1370): the source refers to Proposition 6.2.4.3 and factors `u`; it should refer to Proposition 6.2.4.5 and factor `w`; affects nothing.
- **Misprint** in Kerodon at Cor. 6.2.6.6 (p. 1378): the source calls `D_{/u} → C_{/(G∘u)}` a functor of coslice ∞-categories; it should say slice; affects nothing.
- **Misprint** in Kerodon at Prop. 6.3.2.4, proof (p. 1403): the diagram has `Fun(C[W⁻¹], D)`; it should be `Fun(C[W⁻¹], E)`; affects nothing.
- **Misprint** in Kerodon at Cor. 6.3.2.7, proof (p. 1404): the source cites Corollary 6.3.1.20; it should cite Remark 6.3.1.20; affects nothing.
- **Misprint** in Kerodon at Lemma 6.3.6.15, proof (p. 1426): the source says `S_α` is nondegenerate; it should say nonsingular; affects nothing.

## For the human reviewers

- Open pull requests #2270 (HTT-based) and #5273 (Kerodon-based) each add folders named InfinityCategoryFoundations, CartesianFibrations, Straightening and InfinityCategoryTheory. This roadmap's 343 supplier citations resolve only against #5273's versions, and its Part KanQuillen citations only against #5440.
- Licence: the layers cover nearly every numbered result of Kerodon chapter 6 absent from the libraries, in Kerodon's section order except where *Needs:* lines force a change (pairs under Source independence); Kerodon is recorded as an author-page source.
