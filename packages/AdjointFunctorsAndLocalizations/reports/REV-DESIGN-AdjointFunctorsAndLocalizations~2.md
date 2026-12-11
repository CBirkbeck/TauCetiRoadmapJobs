<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31198#issuecomment-7628356845 -->
Review (claude) of 9662834

Verdict: needs_changes

**Source independence:** 18 passages compared with 2 sources, none shared beyond forced statements of about a dozen words; largest share Kerodon, 232 of about 245 locators; contents compared with Kerodon chapter 6: not one to one, coinciding runs forced by the dependency lines named above.

**Research link:** Layers 2–6 are the adjunction theory of Lurie (Higher Topos Theory, 2009, §5.2) in the unit–counit form of Lurie's Kerodon, chapter 6; Layers 8–13 are Kerodon's localization theory, which its chapters 7 and 8 use for cofinality and the Yoneda embedding. This rests on the README's Downstream consumers and on Kerodon and HTT as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) §6.1.4 is false as stated: a right adjoint induces right adjoints on slices, not on coslices

   An implementer who takes §6.1.4 as written will try to prove a false statement, and the plan gives it the name `SSet.QCat.isRightAdjoint_coslice`. The section says: if `G : D → C` admits a left adjoint and `u : K → D` is a diagram, "the induced functor `D_{u/} → C_{(G ∘ u)/}` admits a left adjoint", with `SSet.coslice` in its *Needs:* line (design README, §6.1.4, line 827; the same sentence in the plan's target 6.1.4).

   A counterexample in posets. Let `D = {⊥, d, e, x, y}` with `⊥` least, `d, e < x, y`, and `d, e` (and `x, y`) incomparable; let `C = {0 < 1}` and `G(⊥) = G(d) = 0`, `G(e) = G(x) = G(y) = 1`. Then `G` has the left adjoint `F(0) = ⊥`, `F(1) = e` (the least element of `{e, x, y}`), so `N(G)` admits a left adjoint (§2.2.1 Check). Take `u` the vertex `d`. The coslice functor is `{d, x, y} → {0, 1}`, `d ↦ 0`, `x, y ↦ 1`; a left adjoint would send `1` to the least element of `{x, y}`, which does not exist. The slice functor `{⊥, d} → {0}` has the left adjoint `0 ↦ ⊥`.

   The source agrees with the slice form. Kerodon, Cor. 6.2.6.6 (tag 02KD; Kerodon line 52664) writes the functor with slice notation, `D_{/u} → C_{/(G∘u)}`, and its proof identifies the relevant fiber product with "the slice ∞-category `(D ×_C C_{X/})_{/u}`" and applies Cor. 4.7.3.19 (tag 02HG); only the word "coslice" in its first sentence is a slip (see Source issues). The README's route says the same ("which are slices of `D ×_C C_{X/}`"), and the section it cites, Part InfinityCategoryFoundations §11.3.11, gives exactly "an initial vertex of `C` lifts to `C_{/f}` and every lift is initial". So the route proves the slice statement and the heading states the other one.

   The smallest change: in §6.1.4 write "adjoints pass to slices" and `D_{/u} → C_{/(G ∘ u)}`, replace `SSet.coslice` by `SSet.slice` in the *Needs:* line, and change the plan's target 6.1.4 (name, statement, hypothesis, prerequisite) with it. The dual form, if wanted, is for left adjoints: if `F : C → D` admits a right adjoint, `C_{u/} → D_{(F ∘ u)/}` admits a right adjoint (on the instance above, with `u = 1`: `{1} → {e, x, y}` has the right adjoint constant at `1`). The poset above would make a good negative-control Check.

**Summary.** The repairs of the first round all hold: the ownership finding is settled by naming GeneralizedCohomology §2.11 as owner of its forms, and the author's dispute of the earlier remark on `SSet.relativeCellComplex` is right. Reading the sampled targets against Kerodon turned up one statement that is false as written: §6.1.4 says that a right adjoint induces right adjoints on coslices, where the theorem (and the README's own route) is about slices. That one finding blocks; there are two small corrections and one format note.

## Repairs of the first round

- **F01 (two owners with GeneralizedCohomology §2.11): repaired.** "Scope and ownership" now reads "GeneralizedCohomology §2.11 owns each of them in its own form; the sections named below are kept variants, each differing as its clause says, and this roadmap does not consume §2.11", and each bullet names the difference (units and counits against the mapping-space pairing, with §3.1.1 and §6.1.2 as the bridge; `W_F` and the converse in §9.1.3; filtered colimits only in §8.2.5, §8.2.6). I read the paragraph of §2.11 on main ("Using the preceding slice/join cone … Define adjunctions by the corresponding representable mapping-space pairing … contractible space of choices. Prove a fully faithful right adjoint exhibits localization …", `TauCetiRoadmap/GeneralizedCohomology/README.md`) and HTT Prop. 5.2.7.12 (HTT line 17500, printed p. 368, which localizes at all `f` with `Lf` an equivalence): the clauses describe both correctly.
- **C01 (HTT locator of §5.1.2): repaired.** Now "in HTT it is the definition of an adjunction, Def. 5.2.2.1, read with the correspondence associated to a functor, Rem. 5.2.1.6, p. 340"; both stand on printed p. 340 (HTT lines 16131, 16140, running head at line 16126).
- **C02 (`SSet.relativeCellComplex`): the dispute is right, no change needed.** `Mathlib/AlgebraicTopology/SimplicialSet/Skeleton.lean` declares, inside `namespace SSet`, `noncomputable abbrev relativeCellComplex`, the cell structure of `⊥ ⟶ X` with cells `∂Δ[n] ⊆ Δ[n]`, one per nondegenerate simplex. It is what §12.1.3, §13.1.1 and §13.2.3 induct on.
- **C03 (Layer 1 example): repaired.** "For a monotone `g′ : ℤ → ℝ` with `x ≤ g′(⌈x⌉)` … exactly when `g′ = ι` …; `g′(n) = n + 1` satisfies the inequality and is no right adjoint"; recomputed below.
- **N01–N05: repaired** (the parenthesis in the Check of §6.2.2 is gone; §8.2.5 cites tag 01BQ only; `SSet.KanComplex` is listed under Mathlib in §3.1.1, §6.2.2 and the contracts; §2.2.1 carries the headline sentence; the manifest's author field is a list).

## C01 — Three whiskerings in §1.3.2 and §1.3.3 are written in Kerodon's order inside a layer that declares Mathlib's

Layer 1 says composition is diagrammatic "as in Mathlib (`f ≫ g` is Kerodon's `g ∘ f`)", but §1.3.2 (line 207) has "`f ◁ η : f ≫ 𝟙 D ⟶ f ≫ g ≫ f`" and "`η ▷ g : g ⟶ g ≫ f ≫ g`", repeated in §1.3.3 (2), (2′), and the route of §1.3.3 has the counit of `postcomp f ⊣ postcomp g` at `d : T ⟶ D` as "`ε ▷ d`". With `η : 𝟙 C ⟶ f ≫ g`, `f : C ⟶ D`, `g : D ⟶ C`, none of these typechecks: Mathlib's `f ◁ θ` needs `θ` between 1-morphisms out of the target of `f`. The intended 2-morphisms are `η ▷ f : 𝟙 C ≫ f ⟶ (f ≫ g) ≫ f`, `g ◁ η : g ≫ 𝟙 C ⟶ g ≫ f ≫ g` and `d ◁ ε` (Kerodon's `id_f ∘ η`, `η ∘ id_g`, Prop. 6.1.4.6 and 6.1.4.7). The statements are right once read that way; someone writing the signatures from the README would be stopped. Swap the three (and `(η ▷ g)⁻¹` in the route of §1.3.2 becomes `(g ◁ η)⁻¹`; `ε ▷ g` there is correct). In the same vein, the route of §1.1.2 calls the target of the right adjunct "the inverse right unitor of `g`", which is Kerodon's `ρ_g⁻¹`; in the layer's convention the 2-morphism `g ⟶ 𝟙 D ≫ g` is the inverse left unitor.

## C02 — The second example of Layer 11 cites §11.1.2 for a case it does not cover

"The projection `C × K → C` for a weakly contractible `K` is a localization at the edges with degenerate image in `C` (§11.1.2)". §11.1.2 is about cocartesian fibrations, and `C × K → C` is one only when `K` is an ∞-category. The statement is true for every weakly contractible simplicial set `K`, by §8.1.4 (`K → Δ[0]` is a localization at all edges) and §8.3.1 (products); cite those, or say "weakly contractible ∞-category `K`".

## N01 — "by the criterion of Part CartesianFibrations §1.2.3 and §3.1.1" in §5.1.2 reads as two sections of that Part

The second is this roadmap's own §3.1.1 (it is in the *Needs:* line, and it is the step Kerodon's proof takes from Prop. 6.2.1.17); Part CartesianFibrations §3.1.1 is about transport for ordinary categories. "by §3.1.1 and the criterion of Part CartesianFibrations §1.2.3" removes the ambiguity.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 1 example (repaired) | `g′ = ι`; `g′(n) = n + 1` | `ι`: `⌈x⌉ ≤ n ⇔ x ≤ n`; `n + 1`: `x ≤ ⌈x⌉ + 1` holds, at `x = 1/2`, `n = 0`: `1/2 ≤ 1` true, `⌈1/2⌉ = 1 ≤ 0` false | true as restated | none |
| §1.2.1 (sample 1.2) | Kerodon Prop. 6.1.3.1, Variant 6.1.3.2, Cor. 6.1.3.3, Cor. 6.1.3.7 (lines 50704–50864); `⌈−⌉ ⊣ ι` | (1) `β : g ⟶ g′`, (2) `γ : g′ ⟶ g` with `ε′ = γ ▷ f ≫ ε`: directions agree with the source; in the poset case `β : ι ≤ g′` is `x = n` | supported | none |
| §1.2.2 (sample 1.2) | Notation 6.1.3.5, 6.1.3.8 | `f ↦ fᴿ` contravariant, `LHom(C, D) ⥤ RHom(D, C)ᵒᵖ` | supported | none |
| §1.3.1–§1.3.3 (sample 1.3) | Kerodon Prop. 6.1.4.1, Cor. 6.1.4.2, 6.1.4.4, Prop. 6.1.4.6, 6.1.4.7 (lines 50876–51070); `[1]` | `const ⊣ incl₁`: unit `0 ≤ 1`, counit `id`; `incl₀ ⊣ const`: unit `id`, counit `0 ≤ 1`; six conditions (1)–(3′) match; whiskerings mis-typed | statements supported | C01 |
| Conventions, duals | endofunctors of `Type`, `A = Bool`; Kerodon Def. 6.1.6.1 | `coev : 𝟙 → Y ⊗ X`, `ev : X ⊗ Y → 𝟙` is `ExactPairing Y X`; `(Bool → Unit ⊔ Unit)` has 4 elements, the coproduct of two `(Bool → Unit)` has 2 | correct | none |
| §2.1.1, §2.1.2 (sample 2.1) | Kerodon Def. 6.2.1.1, Notation 6.2.1.3, Rem. 6.2.1.5–6.2.1.7 (lines 51460–51515); `N(⌊−⌋)` | (Z1) in `Fun(C, D)`, (Z2) in `Fun(D, C)`; `ηᵒᵖ` a counit with `Gᵒᵖ` the left adjoint; `1/2 ≤ ⌊1/2⌋ = 0` false | supported | none |
| §2.2.1 (headline) | Rem. 6.2.1.4; Mathlib `Bicategory.Adjunction` header: `η : 𝟙 a ⟶ f ≫ g`, `ε : g ≫ f ⟶ 𝟙 b` | `𝟙 C ⟶ F ≫ G` is `id_C → G ∘ F` | directions agree | none |
| §2.2.4 (2) | posets, `F ⊣ G` | `H G ≤ K ⇒ H ≤ H G F ≤ K F`; `H ≤ K F ⇒ H G ≤ K F G ≤ K` | `G^* ⊣ F^*` | none |
| §3.1.1, §3.1.2 (sample 3.1) | Kerodon Prop. 6.2.1.17, Cor. 6.2.1.21 and the paragraph before (lines 51625–51709) | composite `Hom_D(F X, Y) → Hom_C(G F X, G Y) → Hom_C(X, G Y)`; the `π₀` clause is the sentence through Variant 6.1.2.11 | supported | none |
| §4.1.1–§4.1.4 (sample 4.1) | Kerodon Def. 6.2.2.1 – Cor. 6.2.2.17 (lines 51712–51880); `ℤ, ℚ ⊆ ℝ` | `1/2 ≤ 1`: local (`1 ≤ n ⇔ 1/2 ≤ n`), not colocal (`n = 1`); (5) is `Λ[n, 0]`, `n ≥ 2`; §4.1.4 is about slices `C_{/q}` with `q : K → C′` | supported | none |
| §4.2.3 (3) ⇒ (1) | general | `g ↦ η_Z⁻¹ L(g) L(η_X) = g ∘ (η_{L X}⁻¹ L(η_X))`, precomposition with an automorphism, so `− ∘ η_X` is bijective | condition (3) suffices | none |
| §4.4.1, §4.4.2 (sample 4.4) | Kerodon Ex. 6.2.2.3, 6.2.2.11, 6.2.2.12, Variant 6.2.2.13; `Δ[1] → Δ[0]` | weak homotopy equivalence, so `𝒮`-local; cores `{0, 1} → pt` not an equivalence, so not colocal; `n ≥ −1` in (2) as in the source | supported | none |
| §5.1.1–§5.1.3 (sample 5.1) | Kerodon Lemma 6.2.5.1 – Prop. 6.2.5.4 (lines 52463–52520); HTT Def. 5.2.2.1; `{1} : Δ[0] → Δ[1]` | relative join `{a, 0, 1}`: `a → d` iff `1 ≤ d`, so no edge `a → 0`, no cartesian lift at `0` | supported | N01 |
| §5.2.1, §5.2.2 (sample 5.2) | Kerodon Cor. 6.2.5.5, Lemma 6.2.5.6, Prop. 6.2.5.7; poset `x, y < z` over `[2]` | `Hom(x, y) = ∅`, `Hom(x, z) ×_{Hom(0, 2)} Hom(0, 1) = pt` | supported; Check correct | none |
| §6.1.1–§6.1.3 (sample 6.1) | Kerodon Prop. 6.2.6.1, Cor. 6.2.6.2, 6.2.6.5 (lines 52584–52660) | conditions agree; in (3) the initial object of `D ×_C C_{X/}` is `(F X, η_X)` | supported | none |
| §6.1.4 (sample 6.1) | `D = {⊥, d, e, x, y}`, `C = {0 < 1}`, `u = d` | coslices `{d, x, y} → {0, 1}`: no least element of `{x, y}`; slices `{⊥, d} → {0}`: left adjoint `0 ↦ ⊥` | false for coslices, true for slices | R01 |
| §6.2.1 (route changed) | `A_F` for `G^* ⊣ F^*`, `E = C`, `X = id_C`, `Y = G′`; `B_G` for `F_* ⊣ G_*`, `K = C` | `Hom(G, G′) → Hom(id_C, G′ F)` is the map of §3.1.1 with unit `η` at `id_C`; the comma is a strict pullback along a left fibration, so §12.1.9 then §12.1.8 of the Foundations Part give the homotopy pullback of morphism spaces | applies | none |
| §6.2.2, §6.2.3 (headlines) | `F = id` on `N(B(ℤ/2))`; fibers of `Adj^≃ → LFun^≃` | component of `id` has `π₁ = Z(ℤ/2) = ℤ/2`; fiber over `F` is `A_F^{unit}`, a contractible Kan complex, nonempty on `LFun` | pairs, not adjoints alone; trivial Kan fibrations | none |
| §8.2.1–§8.2.7 (sample 8.2) | Kerodon Prop. 6.3.2.4 – 6.3.2.13 (lines 53560–53712); `Q`; the circle | `Q`: `2 + 4 + 4 + 1 = 11` nondegenerate simplices; `e` is the edge `1 → 2`; circle: quotient `Δ[0]`, localization has `π₁ = ℤ` | supported | none |
| §8.3.1, §8.3.2 (sample 8.3) | Kerodon Prop. 6.3.4.6 (line 54034) | marked edges `(e′, e″)`, `e′` degenerate, `e″ ∈ W`; postcomposition acts on the full subcomplex since membership is tested on vertices | supported; own statement consistent | none |
| §9.1.1–§9.1.4 (sample 9.1) | Kerodon Def. 6.3.3.1 – Warning 6.3.3.14 (lines 53716–53842); 1-cell opposite | in `ℬᵒᵖ` the pair is `gᵒᵖ ⊣ fᵒᵖ` with the same counit, and §1.3.3 (3) there is "precomposition with `F` fully faithful"; (3) of §9.1.4: the right adjoint of `G` is `F ∘ R`, `R e` being `W_F`-local | supported | none |
| §9.2.1–§9.2.6 (sample 9.2) | Kerodon Def. 6.2.3.1 – Warning 6.2.3.18, Lemma 6.2.4.1; `W`, `W′` on `ℝ`; `N([1])` | `W`-local = `ℤ` (`c ≤ ⌈c⌉` excludes non-integers); `W′`: `c ≤ c + δ` excludes every `c`; `W′`-colocal = `ℤ`; `N([1])`: local `{1}`, colocal `{0}` | supported | none |
| §10.1.1–§10.1.5 (sample 10.1) | Kerodon Prop. 6.2.4.2 – Ex. 6.2.4.10 (lines 52243–52455); `Δ[1] × N([1])` with `E′ = Δ[1] × {1}` | local equivalences are the `(i, a) → (i, b)`: `U(w)` invertible, fiber edge local, as §10.1.3 says; `Isom(C)`: local iff `ev₁` invertible | supported | none |
| §11.1.4 (headline) | Kerodon Thm 6.3.4.1 (line 53851) | hypotheses (1)–(4) and `W⁻ ∪ W⁺` agree | supported | none |
| Layer 11 example | `K` weakly contractible, not an ∞-category | `C × K → C` is not an inner fibration; the claim follows from §8.1.4 and §8.3.1 | true, wrong pointer | C02 |
| §13.1.1, §13.1.2 (sample 13.1) | Kerodon Prop. 6.3.6.2, Variant 6.3.6.4, Cor. 6.3.6.5 (lines 54336–54400); `S = Δ[1]` | section `i ↦ {0, …, i}`, `P ⊆ {0, …, max P}`; `λ`: `{0} ↦ 0`, `{1}, {0, 1} ↦ 1`, marked edge `{1} ⊂ {0, 1}` | supported | none |
| §13.2.4 (headline) | Kerodon Thm 6.3.6.1 | poset `A`, universally localizing `N(A) → S` | supported | none |

## Duplication and overlap

Library: the names the repair touched were opened at the pins (`SSet.KanComplex` in `Mathlib/AlgebraicTopology/SimplicialSet/KanComplex.lean`; `SSet.relativeCellComplex` in `Mathlib/AlgebraicTopology/SimplicialSet/Skeleton.lean`), and I reread `SSet.IsLocalization` and `SSet.functorsInverting` (`TauCeti/AlgebraicTopology/Quasicategory/Localization.lean`: two fields, `E : SSet.{u}` a quasicategory), `SSet.comma` (`TauCeti/AlgebraicTopology/SimplicialSet/Comma.lean`, the pullback of the coslice projection), `Bicategory.Equivalence.mkOfAdjointifyCounit` (it changes the counit and keeps the unit, as the route of §1.3.1 needs) and `SSet.coslice.restrictionMap`. A sweep of the 109 dotted library names of the README found a declaration with each final component at the pins. Nothing Mathlib or Tau Ceti has is restated.

Roadmaps: GeneralizedCohomology §2.11 (main) is now named as owner of its forms. The other family in an open pull request (#2270) has an AdjunctionsAndLocalizations planning adjunctions, reflective localizations and `C[W⁻¹]` on its own foundations; the two families add the same three foundation folders, so one of them merges and the other does not, and that choice is not a fix this design can make (last section). No id this README cites is dropped by an open pull request; no other open pull request changes this roadmap.

Overlap check: read AdjunctionsAndLocalizations (#2270), InfinityCategoryFoundations, CartesianFibrations, Straightening and the family index (#5273), GeneralizedCohomology §2.11, EnhancedDerivedSheaves §E0.3 and MatesDoubleCategories (main); adjunctions of ∞-categories by the mapping-space pairing, their contractible choices and HTT Prop. 5.2.7.12 in its form: GeneralizedCohomology §2.11, the unit–counit variants here; localization of a simplicial set at edges: Tau Ceti; locally cartesian edges of cocartesian fibrations (§5.2.1): this roadmap, assigned by CartesianFibrations ("Scope", the sentence on Lemma 6.2.5.6); mates in bicategories: MatesDoubleCategories and Mathlib, cited not planned; the subject as a whole is planned a second time by #2270's family.

## Supplier order

    candidate: AdjointFunctorsAndLocalizations is not in the merge order yet; checked as if placed after WeakFactorizationOfBirationalMaps (the intake inserts it when its design is accepted)
    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD or CYCLE line, no gap, no supplier addition. Citations of the sections the repair changed, resolved at the heads of the open pull requests that add the Parts (ICF, CF: #5273; KanQuillen: #5440):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.2.1 | ICF §12.1.8 (tag 046S) | yes | yes (read) | full faithfulness into `C₀ ×^h_C C₁` iff the squares of morphism spaces are homotopy pullbacks |
| §6.2.1 | ICF §12.1.9 (tag 05P5) | yes | yes (read) | `C′ ×_C E → C′ ×^h_C E` fully faithful for an inner fibration `U`; the coslice projection is a left fibration |
| §6.2.1 | ICF §10.4.10 (tag 02R3) | yes | yes (read) | coslice morphism spaces as homotopy fibers of precomposition |
| §6.2.1 | ICF §10.3.9 (tag 01KU) | yes | tag matches | slice and coslice diagonal equivalences |
| §6.2.1 | ICF §11.3.1 (tag 02H7), §11.3.9 (tag 02HN) | yes | tag matches | initial objects by morphism spaces; uniqueness |
| §6.2.1, §6.2.2 | ICF §5.6 (tag 018K), §11.3.8 (tag 02HM) | yes | tag matches | left fibrations of coslices; contractible Kan complex of final objects |
| §6.1.4 (R01) | ICF §11.3.11 (tag 02HG) | yes | yes (read): the slice form | "an initial vertex of `C` lifts to `C_{/f}`" |
| §8.2.5 | ICF §5.2.3 (tag 01BQ) | yes | yes (read) | functorial replacement by an inner anodyne map, preserving filtered colimits |
| §2.2.1 | ICF §7.9.1 (tags 02BZ, 02C0) | yes | tag matches | `h₂QCat` as `SSet.QCat.bicategory` |
| §3.1.1 | ICF §10.1 (tags 01J5, 01JA, 01JD), §10.4 (tags 01PQ, 01TP) | yes | tag matches | morphism spaces and the composition law |
| §5.1.2 | CF §1.2.3 (tag 01TQ), §3.1.6 (tag 01VS), §3.1.9 (tag 019X) | yes | tag matches | criterion over a poset; covariant and contravariant transport |
| §4.4.1, §8.1.4 (unchanged, open question of round 1) | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes | yes (read) | `exInfty.obj X` is a Kan complex; `toExInfty.app X` a monomorphism and weak homotopy equivalence |

## Completeness, headline theorems and downstream use

This is a design: there is no `Suggested.lean`, and this lane does not elaborate. Every labelled statement keeps its hypotheses, locator and *Needs:* line; the nine headline theorems (§2.2.1, §4.2.4, §5.1.3, §6.2.2, §6.2.3, §9.1.3, §9.2.5, §11.1.4, §13.2.4) agree between the guide, the layers and the plan's `headline` flags. The plan has no gap entry and no machine path; the README has none either.

## Copyright and sources

Wording: I set the README beside Kerodon at each sampled locator (rows above: 15 groups of statements) and beside HTT at three (Rem. 5.2.1.6 with Def. 5.2.2.1; Prop. 5.2.2.8; Prop. 5.2.7.12). The statements are restated in the README's own conventions (Mathlib's diagrammatic order, its own labels for conditions); lists of equivalent conditions (§6.1.3, §9.2.5) agree with the source in content, as the mathematics forces, and in no run of prose beyond a dozen words. The passages the repair added (the scope paragraph, the route clause of §6.2.1, the Layer 1 example) are the author's own. No table, figure or exercise list is taken over.

Arrangement: Kerodon has 232 tagged locators against ten of HTT. Its chapter 6 against the layers: Layer 1 ↔ 6.1; Layers 2, 3 ↔ 6.2.1 (split); Layer 4 ↔ 6.2.2; Layer 5 ↔ 6.2.5; Layer 6 ↔ 6.2.6 plus the README's own §6.2; Layer 7 ↔ 6.2.7; Layer 8 ↔ 6.3.1, 6.3.2 and Prop. 6.3.4.6; Layer 9 ↔ 6.3.3 with 6.2.3 and Lemma 6.2.4.1; Layer 10 ↔ 6.2.4; Layers 11–13 ↔ 6.3.4–6.3.6. Not one to one: one section split, three merged into one layer, two moved behind the localization layer. The runs that agree are forced: §3.1.1 needs §2.2.1, §4.2.3 needs §3.1.1, §5.1.1 needs §4.2.2, §6.1.1 needs §5.1.2, §9.1.1 needs §8.1.1, §10.1.1 needs §9.2.4, §12.1.1 needs §11.1.2, §13.1.1 needs §12.1.4, §12.1.8, §12.1.9. No layer is named after a chapter.

Source independence: 18 passages compared with 2 sources, none shared beyond forced statements of about a dozen words; largest share Kerodon, 232 of about 245 locators; contents compared with Kerodon chapter 6: not one to one, coinciding runs forced by the dependency lines named above.

Research link: Layers 2–6 are the adjunction theory of Lurie (Higher Topos Theory, 2009, §5.2) in the unit–counit form of Lurie's Kerodon, chapter 6; Layers 8–13 are Kerodon's localization theory, which its chapters 7 and 8 use for cofinality and the Yoneda embedding. This rests on the README's Downstream consumers and on Kerodon and HTT as read.

## Verified sound

- All eight applied repairs of the first round, each read at its place (section above); the one dispute upheld at the pin.
- Kerodon: 232 number-and-tag pairs of the README matched against the text of the PDF of 25 June 2026, all present; the fifteen sampled targets read at their locators statement by statement (rows above), one of them wrong in the README (R01).
- HTT: the ten locators and their printed pages (340, 343, 350, 360, 365, 367, 368) read from the running heads.
- Twelve groups of supplier citations resolved at the suppliers' heads (table above), six read in full.
- Fourteen Checks and worked examples recomputed (rows above); none false.
- Downstream use: the comparison §2.2.1, 6 clauses: `C`, `D` ∞-categories → Mathlib `SSet.QCat`; `F`, `G` → 1-morphisms of Mathlib `SSet.QCat.bicategory`; `η`, `ε` as edges of `Fun(C, C)`, `Fun(D, D)` → Mathlib `ihom`, Tau Ceti `SSet.ihomObj₀Equiv`; the 2-simplices (Z1), (Z2) → Mathlib `SSet.Edge.CompStruct` (§2.1.1); `[η]`, `[ε]` → Tau Ceti `SSet.QCat.homEquiv_eq_mk`; the adjunction → Mathlib `Bicategory.Adjunction`.
- Downstream use: §9.1.3, 5 clauses: right adjoint → §2.1.2; fully faithful → Tau Ceti `SSet.IsFullyFaithful`; localization → Tau Ceti `SSet.IsLocalization`; "at some collection" and `W_F` → §9.1.1; isomorphisms → Mathlib `SSet.Edge.IsEquivalence`.
- Downstream use: §13.2.4, 4 clauses: `S` → Mathlib `SSet`; nerve of a partial order → Mathlib's nerve; universally localizing → §12.1.1 over Tau Ceti `SSet.IsLocalization`; finiteness → Part InfinityCategoryFoundations §6.1.

## Not verifiable

- Elaboration: not available in this lane, and a design has no Lean file.
- The supplier sections not touched by the repair were not reread in full this round; the first round's table records for each whether the statement or only the tag was read.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Kerodon at Corollary 6.2.6.6 (tag 02KD), printed p. 1378: the source says the induced functor is one of coslice ∞-categories while writing it between slices; it should say slice ∞-categories, as its notation and proof do; affects nothing.
- **Misprint** in Kerodon at Remark 6.2.4.7 (tag 05Z8), printed p. 1370: the source says the remark is in the situation of Proposition 6.2.4.3 and that the morphism u admits the factorization; it should be Proposition 6.2.4.5, and the morphism w; affects nothing.

## For the human reviewers

- Scope/ownership: two open pull requests (#2270, #5273) each add an InfinityCategoryTheory family with the same folder names; this design cites #5273's Parts only, and #2270 carries its own AdjunctionsAndLocalizations. Which family merges is undecided.
- Ownership: GeneralizedCohomology §2.11 on main keeps its adjunction and localization statements; the design now declares its own as variants. Whether §2.11 should instead cite this roadmap is a revision of a roadmap on main.
- Naming: the family index at the head of #5273 lists the fourth Part as "AdjunctionsAndLocalizations (planned)"; this roadmap is named AdjointFunctorsAndLocalizations.
- Scope: 232 of about 245 locators are to Kerodon chapter 6 (an online text by one author, not a refereed publication); HTT (2009) is cited for ten statements.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9662834e65819b9fec2c26ab43d176fc6bf9ceb9", "job": "REV-DESIGN-AdjointFunctorsAndLocalizations~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
