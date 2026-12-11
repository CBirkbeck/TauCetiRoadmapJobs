# Review of CartesianFibrations (pull request #5273 at f0bcaf7)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/CartesianFibrations/`
**Verdict:** needs changes

**Summary.** Changes are needed, for the same two reasons as in the previous review, which read this same commit: the folder has not changed since, so neither is repaired. The smallness clause of the extension theorem §6.3.1, over a base that is not itself `κ`-small, has no proof route inside the roadmap (the remark of Cisinski–Nguyen it cites argues through the universal cocartesian fibration of Part Straightening), and the mapping-cylinder headline §3.2.15 can be stated against the pinned libraries and is neither stated nor named as not statable. No stated result was found false: every sampled statement agrees with its source at its locator and the file elaborates. There are two small corrections and one format note, none blocking; the ownership between this family and GeneralizedCohomology §2.11 is left to the human reviewers.

Previous review (of this folder at f0bcaf7, the same head), finding by finding. R01 (smallness clause of §6.3.1) not repaired: the route still reads "the hypothesis on `L` is removed by Cisinski–Nguyen, Rem. 3.6, which reduces the statement to lifting problems against trivial cofibrations between countable simplicial sets". R02 (§3.2.15 statable and absent) not repaired: the file has no statement from §3.2 and the docstring still excludes only "the classification of mapping cylinders (§3.2.14)". C01 (locators of §4.3.15 (a)) not repaired: "(Kerodon, Rem. 5.3.0.2, tag 035C; HTT, Prop. 3.2.5.18, p. 203)". N01 ("proper" and "smooth" in §6.2.3) not repaired. The question on §6.2.5 for `κ = ℵ₀` is withdrawn: the statement holds there too (row §6.2.5 of the table).

## R01 (P2) — The smallness clause of §6.3.1 over a base that is not `κ`-small rests on an argument the roadmap does not own

An implementer who follows the `*Needs:*` line of §6.3.1 can prove the extension `q`, and can keep its pullbacks to simplices `κ`-small when `L` is `κ`-small, but cannot reach the clause as stated (and as `exists_isPullback_coCartesianFibration_of_categoricalEquivalence_of_hasCardinalLT` states it), where `L` is arbitrary. The route says only (line 3152): "the hypothesis on `L` is removed by Cisinski–Nguyen, Rem. 3.6, which reduces the statement to lifting problems against trivial cofibrations between countable simplicial sets". In the source (Cisinski–Nguyen line 480) that remark is about `q_univ : Cat_{κ,•} → Cat_κ`: it says that the general form of Cor. 2.5 means that `q_univ` is an isofibration, which can be tested on trivial cofibrations between countable simplicial sets; Cor. 2.5 itself (line 278) assumes `L` `κ`-small. The universe and its fibrancy are Part Straightening §6.2.2 to §6.2.4, which cite §6.3.1 and §6.3.3 of this roadmap, so the route as cited goes through a later Part, and without the universe "lifting problems" has no object here. Part Straightening §6.8.2 applies §6.3.1, with small fibers, to an arbitrary monic categorical equivalence, so the general clause is used.

The clause is true and has a route with what the suppliers already state; the smallest change is to write it and list its inputs. For instance: choose an inner anodyne `L → L′` with `L′` an ∞-category; `K → L′` is a monic categorical equivalence into an ∞-category, hence a categorical anodyne extension (Part InfinityCategoryFoundations §7.5.1, §7.6.3; ModelCategoryTheory, Part CylinderModelStructures §2.1.4), hence a retract, under `K`, of a transfinite composite of pushouts of the generators of Part InfinityCategoryFoundations §7.4.4, whose targets are countable. Extensions with `κ`-small pullbacks to simplices pass through each step: over a generator it is the case of a `κ`-small base, already in the route; over a pushout the two fibrations glue and the result is a cocartesian fibration by §1.3.4; a union is a union; a retract is a pullback. Then restrict from `L′` to `L`. Otherwise state the clause for `κ`-small `L` here and leave the general form to Part Straightening after its §6.2.4.

## R02 (P2) — The mapping-cylinder headline (§3.2.15) can be stated at the pins and is neither stated nor named as not statable

The Summary lists "a cocartesian fibration of ∞-categories over `Δ[1]` is the mapping cylinder of its transport functor" among the headline theorems, and §3.2.15 states it without any categorical pushout square: "the map `(C × Δ[1]) ⊔_{C × {1}} D → M` induced by `h` and the inclusion of `D` is a categorical equivalence" (this is Kerodon, Cor. 5.2.4.2, as cited). `Suggested.lean` has no statement from §3.2, and its docstring excludes only §3.2.14, "it needs categorical pushout squares". With `categoricalEquivalences`, which the file already defines, Tau Ceti's `SSet.CoCartesianTransport` and Mathlib's pushout, the following elaborates at the pin with `sorry` as its only warning (appended to a copy of the file, this round again):

```lean
theorem categoricalEquivalences_pushoutDesc_coCartesianTransport {M : SSet.{u}} [Quasicategory M]
    (U : M ⟶ Δ[1]) [CoCartesianFibration U] {s t : Δ[1] _⦋0⦌} (hst : s ≠ t) {e : Edge s t}
    (T : CoCartesianTransport U e) :
    categoricalEquivalences
      (pushout.desc (f := (ι₁ : (fiber U s : SSet) ⟶ (fiber U s : SSet) ⊗ Δ[1])) (g := T.functor)
        T.homotopy (fiber U t).ι T.ι₁_homotopy) := by
  sorry
```

The smallest change is to state it (under whatever name the author prefers) and to list §3.2.15 among the statements of the docstring. The README itself reads the square of §3.2.12 as "equivalently the comparison map […] is a categorical equivalence"; in that reading §3.2.14 is statable in the same way, so its item in the docstring would either state it so or say that the square formulation is deliberately kept for Part InfinityCategoryFoundations §8.2.

## C01 — Neither locator of §4.3.15 states clause (a)

A reader who looks up the Quillen equivalence `holim→ ⊣ wTr` finds it in neither place. HTT, Prop. 3.2.5.18 (1) (HTT line 9620, printed p. 203) is clause (b), the adjunction with the relative nerve; Kerodon, Rem. 5.3.0.2 (Kerodon line 41875) describes the dictionary between left fibrations and diagrams of Kan complexes and refers to Heuts and Moerdijk for the model-categorical form. Clause (a) is proved by the route given, which reads correctly; the locator would say so ("(a) is proved here; compare Heuts–Moerdijk, *Left fibrations and homotopy colimits*"), and the headline list at line 95 would carry the same wording.

## C02 — §5.1.3 cites a section that gives local presentability without a rank for "locally finitely presentable"

The route of §5.1.3 says "The presheaf category is locally finitely presentable (ModelCategoryTheory, Part AccessibleLimits §7.1.4)" and then applies `CategoryTheory.Adjunction.isCardinalLocallyPresentable` at `κ = ℵ₀`, which needs the rank. Part AccessibleLimits §7.1.4 reads "for a small category `C` and a locally presentable `K`, `C ⥤ K` is locally presentable", with no cardinal. The rank form is in the pinned Mathlib: the instance of `IsCardinalLocallyPresentable (Cᵒᵖ ⥤ A) κ` for `IsCardinalLocallyPresentable A κ` in `Mathlib/CategoryTheory/Presentable/Presheaf.lean`. Citing that instance at `κ = ℵ₀` in the route and the `*Needs:*` line (beside or instead of §7.1.4) makes the step checkable; nothing else changes.

## N01 — "proper" and "smooth" in §6.2.3 are Nguyen's words, and the HTT statement cited beside them uses the other one

HTT, Prop. 4.1.2.15 (printed p. 234) calls a cocartesian fibration smooth for the property that §6.2.3, with Nguyen, Cor. 4.46, calls proper; and "with respect to `(Δ[1], ∅)`" is Nguyen's homotopical datum, not introduced here. One clause saying whose terminology is used would do; the explicit statement after the colon is right.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.3 (Kerodon, Cor. 5.1.4.11, Prop. 5.1.4.17, Lemma 5.1.4.19, Prop. 5.1.4.21, Cor. 5.1.4.22, read; Lean §1.3.4, §1.3.9, §1.3.11) | `X = ∅`; `S = Δ[0]`; `S` a Kan complex | Both sides of §1.3.9 true for `∅`. Over a point cartesian = isomorphism. Source hypotheses (isofibration `F₁`, full `X′`) all present | Agrees | none |
| §2.2 (Kerodon, Thm 5.1.6.1 and its corollaries, by number and tag) and `isCategoricalEquivalence_iff_fiberwise` | `C = ∅`, `C′ = D = D′ = Δ[0]` | `F` not an equivalence; fiber map `∅ → Δ[0]` not one: both sides false | Agrees | none |
| §2.3.2, §2.3.10 and Layer 2 examples | poset `a<b<u<x`, `a<t<x` over `[1]×[1]`; `Chain[[2]]`; one vertex of the contractible groupoid | `t→x` not `r`-cartesian (`b≤x`, `b≰t`); `{a,b,t}` has no largest element; `{0}⊆{0,2}` over the same edge; empty fiber | Agrees | none |
| §3.2.10, §3.2.12, §3.2.15 (Kerodon, Cor. 5.2.4.2, Rem. 5.2.4.3, read) | `F = id_C`; `F` not monic; trial Lean statement | `C ⋆_C C = C × Δ[1]`. Comparison map injective iff `F` is. Trial statement elaborates, one `sorry` warning | Agrees; statable and absent | R02 |
| §3.3 (Kerodon, Constr. 5.2.5.2, 5.2.5.7, Ex. 5.2.5.9, by number and tag) | `C = Δ[0]`; projection `C × A → C`; Kan fibration | `hTr` is the object `E`; constant at `A`; values in `hKan^≃`, variance exchanged by inversion | Agrees | none |
| §4.3 (Kerodon, Rem. 5.3.0.2, read; HTT, Prop. 3.2.5.18, p. 203, read) | span `A₀ ← A → A₁`; `{0} ⊆ Δ[1]` | Two cylinders against one. `wTr(0) = ∅`, fiber a point. HTT (1) is the relative-nerve adjunction, clause (b) | Agrees; (a) has no locator | C01 |
| §5.1 (Nguyen, 4.19–4.24, read; Mathlib presheaf instance; Part AccessibleLimits §7.1.4) | `(X × Y)^♭` against `X^♭ × Y^♭` | Edge `(a, b)` degenerate iff both are: isomorphism. §7.1.4 has no rank; Mathlib instance has `κ` | Agrees; citation short of the rank | C02 |
| §5.2 (Nguyen, Lemma 4.26, Def. 4.27, 4.32, Lemmas 4.33–4.35, Prop. 4.37, Cor. 4.38, 4.39, Lemmas 4.41, 4.42, Def. 4.43, read) | (A1)⊠(1), (A2)⊠(2) for `n = 0, 1`; (A2)⊠(1); `r(m, i)` | Isomorphisms for `n ≥ 1`; `n = 0` gives (A2); diagonal marked by one (B1). `r` monotone, `{0}×Δ[n] ↦ d₁`, preserves marks | Agrees; README has `n ≥ 1`, source omits it | none |
| §5.3 and the three existence statements (Nguyen, Thm 4.29, Def. 4.30; Part CylinderModelStructures §2.1.4, §2.2.1, §2.2.2, §3.1.1, read) | `S = ∅`; `{0}^♯ → (Δ[1])^♯` against itself | Slice over `∅^♯` trivial, fibrancy clause vacuous and true. Marked right fibration with no retraction: not right anodyne | Agrees | none |
| §5.5 | `(Δ[1])^♭ → Δ[0]`; `C^♭`, `C^♯`, `C^♮` | Not a cocartesian equivalence (`Δ[1] → Δ[0]` not categorical). `C^♭` fibrant iff isomorphisms degenerate; `C^♯` iff Kan | Agrees | none |
| §6.2.2, §6.2.3 (Nguyen, Thm 4.45, Cor. 4.46; Cisinski–Nguyen, Lemma 1.13; HTT, Prop. 4.1.2.15, p. 234; Kerodon, Cor. 7.2.3.11, read) | terminology on each side | Nguyen: cocartesian fibrations proper; HTT: smooth, same pullback property (right anodyne maps) | Statement right, two names | N01 |
| §6.2.5 (Cisinski–Nguyen, Lemma 2.3, read) | `κ = ℵ₀`; `A = {0}`, `∂Δ[1]`, `∂Δ[2]` in a simplex | Fiber of `θ` longer than `d·2ⁿ + 1` forces a common degeneracy: nondegenerate simplices of bounded dimension, finitely many | Holds for every infinite regular `κ` | question withdrawn |
| §6.2.4, §6.2.7 to §6.2.9 (Nguyen C, Prop. 2.12, Thm 3.2, Cor. 3.3, 3.4, Thm 4.9; Cisinski, Prop. 3.6.2; Part InfinityCategoryFoundations §7.6.5; all read) | class `W`; `h : J × A → A` from `id` to `s ∘ p` | Source: trivial fibrations between ∞-categories; route treats all trivial fibrations, which suffices. `R p^* R s^* ≅ id ≅ R s^* R p^*` | Agrees | none |
| §6.3 (Kerodon, Prop. 5.6.7.2, Cor. 5.6.7.7, 5.6.7.8; Cisinski–Nguyen, Thm 2.4, Cor. 2.5, Prop. 2.7, Rem. 3.6, read) and its Lean statements | `L` `κ`-small; `L` arbitrary; gluing over a pushout | Cor. 2.5 assumes `L` `κ`-small; Rem. 3.6 uses `q_univ`. Kerodon has no smallness clause. Glued map cocartesian by §1.3.4 | Statements agree; smallness route unowned | R01 |
| §6.4 (HTT, Thm 3.1.5.1 to Prop. 3.1.5.6, pp. 163–167, pages checked) and `exists_localizedCoCartesianModelCategory` | `(Δ[1])^♭ → (Δ[1])^♯`; lifting against `∂I ⊠ (♭ → ♯)` | Underlying isomorphism, not a cocartesian equivalence, a localized one. Lift exists when all edges marked | Agrees | none |
| §7.2 (Kerodon, Thm 5.2.7.1, read; Cor. 5.2.7.3 to 5.2.7.6 by number and tag) | hypotheses on each side | Kerodon: semilocally simply connected. README adds locally path connected, as the pinned declaration requires | Agrees | none |
| §7.5 (Kerodon, Prop. 4.9.8.10, Variant 4.9.8.11, Cor. 5.3.8.9, 5.3.8.10, Prop. 5.3.8.11, Rem. 5.3.8.12, read) and `exists_isMinimalInnerFibration` | `Eℤ/2 → Bℤ/2`; `E = ∅` | Minimal Kan fibration, minimal base, source with two isomorphic objects not minimal. `E₀ = ∅` | Agrees | none |
| Conventions | the witnesses of each bullet | `{0} ⊆ Δ[1]` right fibration (only edge into `0` is degenerate). `lastEdgeHornι 0` is `{1}^♯ → (Δ[1])^♯` | Agrees | none |
| `Suggested.lean` at the pin | one-tactic probe on the 29 sorried theorems (`rfl`, `trivial`, `assumption`, `infer_instance`, `simp`) | None closes: 16 fall through to `sorry`, 13 left unsolved goals after `simp`. The two sanity checks are marked as such | no padding | none |

Supplier citations of the sections (every section is new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1.6 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2 | yes | yes, heads read | main |
| §5.1.3 | ModelCategoryTheory, Part AccessibleLimits §7.1.4 | yes | partly: local presentability, no rank | main; C02 |
| §5.2.1 | ModelCategoryTheory, Part CylinderModelStructures §1.1.1 | yes | yes, head read | open head of the pull request adding that Part |
| §5.1.6, §5.2.1 | Part CylinderModelStructures §1.1.4 | yes | yes, read | same |
| §5.3.1 | Part CylinderModelStructures §1.1.5, §1.2.4 | yes | yes, heads read | same |
| §5.2.2, §5.2.4 | Part CylinderModelStructures §1.2.1, §1.2.3 | yes | yes, heads read | same |
| §5.3.4, §6.2.2 | Part CylinderModelStructures §1.3.4 | yes | yes, head read | same |
| §5.3.4 | Part CylinderModelStructures §2.1.2, §2.1.3, §2.1.4 | yes | yes, §2.1.4 read in full | same |
| §5.3.1, §6.4.2 | Part CylinderModelStructures §2.2.1, §3.1.1 | yes | yes, read | same |
| §5.3.1 | Part CylinderModelStructures §2.2.2 | yes | yes, read | same |
| §4.3.15, §5.4.2, §6.2.1, §6.2.9, §6.4.3 | Part CylinderModelStructures §2.2.4 | yes | yes, read | same |
| §6.2.2 | Part CylinderModelStructures §3.2.2, §3.3.2 | yes | yes, heads read | same |
| §4.2.9, §5.2.8, §5.4.5 | ModelCategoryTheory, Part KanQuillen §1.2.1 | yes | yes, head read | open head of the pull request adding that Part |
| §4.2.5, §4.2.10 | Part KanQuillen §3.5.3 | yes | yes, head read | same |
| §5.4.2 | ModelCategoryTheory, Part ModelCategories §1.1.1 | yes | yes, head read | open head of the pull request adding that Part |
| §4.2.9, §4.3.15, §5.5.2, §6.2.1, §6.4.1, §6.4.3 | Part ModelCategories §2.1.1 | yes | yes, head read | same |
| §6.2.1 | Part ModelCategories §2.1.3 | yes | yes, head read | same |
| §4.3.15 | Part ModelCategories §2.1.4 | yes | yes, head read | same |
| §4.3.15, §5.5.2, §6.2.7, §6.2.8, §6.4.1, §6.4.3 | Part ModelCategories §2.2.1 | yes | yes, head read | same |
| §4.2.10 | Part ModelCategories §3.1.1 | yes | yes, head read | same |
| §4.2.9, §4.3.15 | Part ModelCategories §6.1.2, §6.1.3 | yes | yes, heads read | same |
| §4.2.8 | Part ModelCategories §6.2.6 | yes | yes, head read | same |
| §5.4.5, §5.5.3 | ModelCategoryTheory, Part MonoidalModelCategories §3.1.1 | yes | yes, head read | open head of the pull request adding that Part |
| §5.4.5 | Part MonoidalModelCategories §5.1.1 | yes | yes, head read | same |
| §1.3.18 | InfinityCategoryFoundations §7.4.3, §7.4.4, §7.5.1 | yes | yes, read | this pull request |
| §1.3.18 | InfinityCategoryFoundations §7.4.5 | yes | label present; not reread | this pull request |
| §2.3.2 | InfinityCategoryFoundations §7.4.2 | yes | label present; not reread | this pull request |
| §2.3.2, §4.2.9, §5.5.2, §6.4.1 | InfinityCategoryFoundations §7.6.1 | yes | label present; not reread | this pull request |
| §2.3.2 | InfinityCategoryFoundations §7.6.3 | yes | yes, read | this pull request |
| §6.2.8 | InfinityCategoryFoundations §7.6.5 | yes | yes, read | this pull request |
| §5.5.3 | InfinityCategoryFoundations §7.7.2 | yes | label present; not reread | this pull request |
| §7.0.1 | InfinityCategoryFoundations §2.0.2 | yes | label present; not reread | this pull request |
| §6.2.7 | InfinityCategoryFoundations §9.1.4, §9.5.4 | yes | labels present; not reread | this pull request |
| §4.2.9, §4.3.15, §6.4.2, §6.4.3 | InfinityCategoryFoundations §9.1.5 | yes | label present; not reread | this pull request |
| §4.2.9 | InfinityCategoryFoundations §9.1.7, §9.4.1 | yes | labels present; not reread | this pull request |
| §6.4.2 | InfinityCategoryFoundations §9.2.2 | yes | label present; not reread | this pull request |
| §2.3.11, §4.3.15 | InfinityCategoryFoundations §9.2.3 | yes | label present; not reread | this pull request |
| §4.3.15 | InfinityCategoryFoundations §9.4.4, §9.6.1 | yes | labels present; not reread | this pull request |
| §1.3.17 | InfinityCategoryFoundations §9.5.6 | yes | label present; not reread | this pull request |
| §3.1.12, §3.1.14, §3.2.12, §7.2.5, §7.2.6, §7.3.7 | InfinityCategoryFoundations §1.1 | yes | tagged statement in the section | tag checked in the section, statement not read one by one |
| §2.2.2, §2.3.4, §2.3.5, §3.1.13 | InfinityCategoryFoundations §1.2 | yes | tagged statement in the section | same |
| §1.2.1, §1.2.3, §1.2.4, §1.2.6, §2.2.1 | InfinityCategoryFoundations §2.1 | yes | tagged statement in the section | same |
| §4.2.4 | InfinityCategoryFoundations §2.2 | yes | tagged statement in the section | same |
| §1.3.2, §3.3.5, §7.1.2, §7.2.3 | InfinityCategoryFoundations §4.1 | yes | tagged statement in the section | same |
| §1.1.1, §1.2.6, §1.3.4, §1.3.12, §1.4.2, §2.3.1, §3.2.6 | InfinityCategoryFoundations §5.1 | yes | tagged statement in the section | same |
| §1.3.18, §1.4.3, §2.3.1, §3.2.14, §4.1.1, §4.1.2, §4.3.5, §4.3.9, §5.2.3, §5.4.1, §6.3.2 and others | InfinityCategoryFoundations §5.2 | yes | tagged statement in the section | same |
| §2.3.9, §3.1.11, §3.1.13, §3.1.14, §3.3.5, §4.1.1, §4.3.6, §7.2.1, §7.2.3, §7.2.4 and others | InfinityCategoryFoundations §5.3 | yes | tagged statement in the section | same |
| §3.1.13, §3.2.12, §4.1.1, §4.1.7, §4.2.9, §4.3.6, §5.2.8, §6.2.7 and others | InfinityCategoryFoundations §5.4 | yes | tagged statement in the section | same |
| §3.2.1, §3.2.5 | InfinityCategoryFoundations §5.5 | yes | tagged statement in the section | same |
| §1.1.5, §1.3.13, §1.3.14, §1.3.15, §1.3.17, §2.1.7, §3.2.12, §4.3.6, §4.3.9 and others | InfinityCategoryFoundations §5.6 | yes | tagged statement in the section | same |
| §1.1.3, §1.3.5, §1.3.9, §2.1.6, §2.3.3, §2.3.9, §3.2.6, §3.2.14, §4.3.14 and others | InfinityCategoryFoundations §7.1 | yes | tagged statement in the section | same |
| §1.2.5, §2.2.1, §2.2.3, §2.2.4, §2.3.4, §2.3.7, §2.3.8, §3.2.16, §4.3.7, §5.4.1, §6.2.4, §7.2.5, §7.5.6 and others | InfinityCategoryFoundations §7.2 | yes | tagged statement in the section | same |
| §1.3.16, §1.3.17, §2.2.1, §2.3.1, §2.3.2, §2.3.3, §2.3.8, §2.3.9, §4.3.1, §6.3.1, §6.3.3 and others | InfinityCategoryFoundations §7.3 | yes | tagged statement in the section | same |
| §1.3.16, §2.3.8, §3.2.14, §3.2.15, §4.1.7, §6.1.3, §6.3.2 and one more | InfinityCategoryFoundations §7.6 | yes | tagged statement in the section | same |
| §5.5.2, §6.1.5, §6.4.1 | InfinityCategoryFoundations §7.7 | yes | tagged statement in the section | same |
| §2.2.5, §2.3.4, §2.3.9, §3.3.2, §3.3.3, §3.3.6, §5.4.2 and others | InfinityCategoryFoundations §7.9 | yes | tagged statement in the section | same |
| §2.3.4, §4.3.1, §4.3.9, §4.3.12, §7.4.9 | InfinityCategoryFoundations §7.10 | yes | tagged statement in the section | same |
| §7.5.1 to §7.5.6 | InfinityCategoryFoundations §8.1 | yes | tagged statement in the section | same |
| §2.2.3, §2.2.5, §2.3.4, §2.3.7, §2.3.8, §3.2.12 to §3.2.16, §4.3.9, §4.3.12 to §4.3.14, §6.2.8 and others | InfinityCategoryFoundations §8.2 | yes | tagged statement in the section | same |
| §2.3.4, §4.3.8, §6.1.4, §6.1.5, §6.3.4, §7.4.6 | InfinityCategoryFoundations §8.3 | yes | tagged statement in the section | same |
| §1.2.11, §2.1.11, §2.2.2, §2.3.5, §3.2.7, §7.3.1 | InfinityCategoryFoundations §10.1 | yes | tagged statement in the section | same |
| §3.2.12, §7.4.4 | InfinityCategoryFoundations §10.2 | yes | tagged statement in the section | same |
| §2.3.6, §7.3.5, §7.4.1, §7.4.2, §7.4.4, §7.4.5 and one more | InfinityCategoryFoundations §10.3 | yes | tagged statement in the section | same |
| §1.2.1, §1.2.3, §1.2.4, §1.2.11, §2.1.3, §3.2.7 and others | InfinityCategoryFoundations §10.4 | yes | tagged statement in the section | same |
| §2.1.11 | InfinityCategoryFoundations §11.1 | yes | tagged statement in the section | same |
| §4.1.1, §4.1.8, §4.2.9, §6.1.1, §7.4.9 | InfinityCategoryFoundations §11.3 | yes | tagged statement in the section | same |
| §2.1.11, §2.1.12 | InfinityCategoryFoundations §11.4 | yes | tagged statement in the section | same |
| §2.2.1, §2.2.2, §2.2.3 | InfinityCategoryFoundations §12.1 | yes | tagged statement in the section | same |
| §2.1.11, §2.2.2 | InfinityCategoryFoundations §12.2 | yes | tagged statement in the section | same |
| §2.2.3, §2.3.4, §2.3.5, §2.3.10 | InfinityCategoryFoundations §12.3 | yes | tagged statement in the section | same |
| §4.2.17 | InfinityCategoryFoundations §13.1, §13.2 | yes | tagged statement in the section | same |
| §3.2.12, §4.2.6, §4.2.18, §4.3.9, §6.1.2, §6.1.3 | InfinityCategoryFoundations §13.3 | yes | tagged statement in the section | same |
| §7.5.9 | InfinityCategoryFoundations §14.0 | yes | tagged statement in the section | same |
| §6.3.1, §7.5.8, §7.5.9 | InfinityCategoryFoundations §14.1 | yes | tagged statement in the section | same |
| §2.1.9, §6.3.6, §7.5.8 | InfinityCategoryFoundations §14.2 | yes | tagged statement in the section | same |
| §2.1.8, §2.1.9, §2.1.10, §7.5.8 | InfinityCategoryFoundations §14.4 | yes | tagged statement in the section | same |

- Source locators checked against the text: all 365 pairs of a Kerodon number and its tag in the README and the Lean docstrings found in the PDF of 25 June 2026 with the cited kind of statement, about 20 Kerodon statements read this round; all 62 HTT number-and-page pairs right (printed page = page of the file − 18), 3 HTT statements read; 23 numbered items of Nguyen, 8 statements of Cisinski–Nguyen, all 5 cited statements of Nguyen C and 10 of Cisinski's book read.
- Library declarations opened at the pin: `SSet.CoCartesianTransport` and its fields (`CoCartesian/Basic.lean`), `SSet.coCartesianFunctors` (`CoCartesian/Functors.lean`), `SSet.ihomOver` (`InternalHom/Basic.lean`), `SSet.evalAt`, `SSet.constMaps` (`WeaklyContractible.lean`), `SSet.CartesianFibration.comp`, `SSet.Edge.IsCartesian.comp`, Mathlib's presheaf instances of `IsCardinalLocallyPresentable`; no Quillen adjunction, homotopy or categorical pushout square, relative join, weighted nerve, locally cartesian edge, oriented fiber product, existence of transport, or statement of any of the 29 theorems in either library.
- Cross-roadmap citations resolved: 234 pairs of a section of Part InfinityCategoryFoundations and a tag, every tag in the section cited; every three-level label of that Part cited exists; 32 labels of ModelCategoryTheory (3 on main, 29 at the open heads of the pull requests adding Parts ModelCategories, CylinderModelStructures, KanQuillen, MonoidalModelCategories), all present and their heads read; Part Straightening §6.2.3, §6.2.4, §6.8.2 read for their use of §6.3.1.
- Automatic checks: the targeted build passes; the dependency check prints `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`, no UPWARD or CYCLE line; outside `TauCetiRoadmap/InfinityCategoryTheory/` the pull request changes only `TauCetiRoadmap/GeneralizedCohomology/README.md`, one added paragraph. The title and description agree with the head.
- Elaboration: `lake env lean` on a copy of the file with the trial statement of R02 appended: the trial statement elaborates with one `sorry` warning. The file has no `variable` line, so no declaration can lose a binder; the 46 elaborated types the worker lists were compared with the README statements and agree.
- Downstream use: classification over `N(C)` (§4.3.12; Summary, and Part Straightening generalizes it), 5 clauses: diagrams of ∞-categories → Mathlib `Functor`, `SSet.Quasicategory`; levelwise equivalence → §4.3.8; weighted nerve → §4.2.11 (in neither library: not statable, as the docstring says); cocartesian fibration → Tau Ceti `SSet.CoCartesianFibration`; equivalence over the base → §2.3.1, `IsEquivalenceOverBase`.
- Downstream use: the cocartesian model structure over `S^♯` (§5.3.1, §5.3.2; Summary, Part Straightening, GeneralizedCohomology §2.11), 4 clauses: marked simplicial sets over `S^♯` → Tau Ceti `TauCeti.MarkedSSet`, `MarkedSSet.sharp`, Mathlib `Over`; model structure → Mathlib `HomotopicalAlgebra.ModelCategory`; cofibrations → `MarkedSSet.forget`, `Mono`; fibrant objects → `SSet.CoCartesianFibration`, `SSet.Edge.IsCoCartesian`. Stated as `exists_coCartesianModelCategory`.
- Downstream use: extension along monic categorical equivalences with small fibers (§6.3.1; Part Straightening §6.2.3, §6.8.2, §6.9.6), 5 clauses: monic categorical equivalence → `categoricalEquivalences` (copy of Part InfinityCategoryFoundations §7.3.3); cocartesian fibration → Tau Ceti; pullback square → Mathlib `IsPullback`; `κ`-small pullbacks → `HasCardinalLT` (Part InfinityCategoryFoundations §14.1.1); proof of the smallness clause for arbitrary `L` → no provider (R01).

Overlap check: read the scope sections of Part InfinityCategoryFoundations and Part Straightening of this pull request and GeneralizedCohomology §2.11 on main ("Marked fibrations and Kan extensions") with the paragraph this pull request adds to it; Part KanQuillen and Part CylinderModelStructures of ModelCategoryTheory at their open heads and AccessibleLimits on main were read at the labels cited; LimitsAndKanExtensions, PresheavesAndCompletions, AdjunctionsAndLocalizations and AccessibleInfinityCategories of #2270 and EnhancedDerivedSheaves were not reread. The folder itself is shared with #2270, which the description says is to be rebased on this pull request or closed; the marked model structures, marked anodyne extensions and fibration criteria: planned by GeneralizedCohomology §2.11 on main and stated here, with §2.11 citing them by the added paragraph (for the human reviewers); the diagonal of the simplicial replacement: owner Part KanQuillen §3.5.3, cited; the universal cocartesian fibration: owner Part Straightening, used by the route of §6.3.1 (R01); nothing shared with AccessibleLimits or EnhancedDerivedSheaves.

Source independence: about 60 passages compared with 6 sources (Kerodon, HTT, Nguyen, Nguyen C, Cisinski–Nguyen, Cisinski), no sentence copied; theorem statements keep the source's letters and order of hypotheses (longest shared runs 8 to 9 words, in §3.2.15 against Kerodon, Cor. 5.2.4.2 and §7.5.8 against Prop. 4.9.8.10); largest share Kerodon, 365 of about 500 locators; contents compared with Kerodon chapter 5: not a one-to-one run (§1.1–§4.3 ↔ 5.1.1–5.3.5 with 5.1.2+5.1.3, 5.2.3+5.2.4, 5.3.2+5.3.3, 5.3.4+5.3.5 merged, 5.2.1 moved into Layer 1 and 5.2.6–5.2.8 into Layer 7; Layers 5 and 6 from Nguyen, HTT and Cisinski–Nguyen), the order inside Layers 1 to 4 forced by §1.3.1 needing §1.2.9, §1.4.4 needing §1.3.6 and §1.3.7, §3.2.14 needing §2.2.3, §4.2.8 needing §4.1.1 and §4.3.2 needing §4.1.11.

Research link: Layers 1 to 4 and 7 are the fibration theory of Lurie, *Kerodon* §5.1–§5.3 and *Higher Topos Theory* (2009); Layers 5 and 6 are the cocartesian model structure of Nguyen (2019, 2022) and the base change and extension results that Cisinski–Nguyen (2022) use for the universal cocartesian fibration; rests on the README's references and the texts read.

## Not verifiable

- Heuts–Moerdijk, named in C01, was not opened.
- Whether Kerodon's current web numbering agrees with the PDF of 25 June 2026: only that PDF was read; the tags are the stable part of each locator.
- The statements of Kerodon and HTT that were located by number (and tag or page) and not read.

Automatic checks set aside as false positives: the 145 reports of TeX-only syntax are subscripts such as `X_{e/}` inside code spans that continue over a line break.

## Source issues

- **Misprint** in Kerodon at Remark 5.3.1.16 (tag 035R), printed page 1106: the source says conditions (4) and (5) hold for each object `X` of the base `C`, with `α_X` in the fiber `E_X`; it should be each object `X` of `E′`, with `α_X` in the fiber of `E` over `U′(X)`; affects nothing.
- **Gap** in Nguyen at Lemma 4.33 (proof), printed page 24: the source says the pushout-product of `J^♭ → J^♯` with every flat boundary inclusion is an isomorphism; it should be an isomorphism for `n ≥ 1` and the map `J^♭ → J^♯` itself for `n = 0`; affects nothing.

## For the human reviewers

- **Scope.** GeneralizedCohomology §2.11 on main plans the marked model structures, marked anodyne extensions and fibration criteria; this roadmap states them and the pull request makes §2.11 cite it (README lines 3873–3890: §1.2.1, §2.2.3, §5.4.5 "the same statements"). Ownership passes from a roadmap on main to a new one.
- **Scope.** Pull request #2270 adds the same three folders with other texts; the description says it "is to be rebased on this PR or closed"; its other Parts cite sections of its own CartesianFibrations.
- **Licence.** Kerodon was read in a cached copy of the PDF of 25 June 2026 from kerodon.net, a host the sources service does not classify. Theorem statements and proof routes in Layers 1 to 4 and 7 follow Kerodon's statements and proofs closely (same letters, same order of hypotheses and steps), with no sentence copied.
