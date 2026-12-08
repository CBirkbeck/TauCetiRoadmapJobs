# Review of ReedyCategories (pull request #4661 at c84c487)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ReedyCategories/`
**Verdict:** needs changes

**Summary.** Changes are needed: this head differs from the one reviewed before (`634967e`) only by a rebase onto its base, the folder itself is unchanged, and so the six findings of the previous review (all P2) stand as they were. The mathematical ones first: §4.2.1 and §6.2.2 fail for the supplier's notion of left Quillen bifunctor, which does not ask for colimit preservation; the "exactly when" of §4.2.2 is false for a fixed model category; the generators of §5.1.4 have the wrong variance. Then: §6.2.3 uses `V`-model categories that no supplier defines, the limit half of §2.1.1 restates Mathlib's weighted limits, and `Suggested.lean` states no headline theorem although the strict Reedy model structure is statable. Seven small corrections and one format note are carried, none blocking; the two points for the human reviewers are unchanged.

## R01 (P2) — §4.2.1 and §6.2.2 are false for a left Quillen bifunctor that does not preserve colimits in each variable

Both targets take "a left Quillen bifunctor" from Part ModelCategories §2.4.1, which at this head still asks only for the pushout-product conditions ("the pushout-product … of a cofibration of `C₁` with a cofibration of `C₂` is a cofibration, and a trivial cofibration if one of the two is"). Riehl's Theorem 5.9 is for a bifunctor cocontinuous in each variable (Def. 3.9 (i)), and HTT Def. A.3.1.1 (b) asks for preservation of small colimits in each variable. An implementer who states §4.2.1 against the supplier's definition states something false.

Recomputed for this review. Sets with cofibrations the injections, fibrations the surjections, all maps weak equivalences; `F(k, l) = T(k) × l` with `T(∅) = ∅` and `T(k) = ∗` otherwise. The pushout-product of injections `k ⟶ k'`, `l ⟶ l'` is `∅ ⟶ ∅`, or `l ⟶ l'` (when `k = ∅ ≠ k'`), or the identity of `l'`: always an injection, so `F` satisfies §2.4.1. Let `A` have objects `0, 1, 1'`, maps `0 ⟶ 1`, `0 ⟶ 1'`, degrees `1, 0, 0`. The weight `W` on `Aᵒᵖ` with `W(1) = W(1') = ∗`, `W(0)` two points, the two maps hitting different points, is Reedy cofibrant (latching map at `0`: two points to two points, a bijection). `∂A^0 ⟶ A^0` has values `∅ ⟶ ∗` at `0` and identities of `∗` at `1, 1'`, and all latching objects in `A ⥤ Set` are empty, so it is a Reedy cofibration. The coend of `F(W, ∂A^0)` is two points (the terms at `1` and `1'`, nothing identified since the term at `0` is empty), that of `F(W, A^0)` is `T(W(0)) = ∗`, and `F(∅, −) = ∅`. The pushout-product of `∅ ⟶ W` with `∂A^0 ⟶ A^0` is therefore the map from two points to one, not a cofibration.

Smallest change: in §4.2.1 and §6.2.2 (and in the overview's statement of the latter) add "that preserves colimits in each variable", or take the left adjoint of a two-variable adjunction.

## R02 (P2) — The "exactly when" of §4.2.2 is false for a fixed model category

§4.2.2 still reads "`colim : (A ⥤ M) ⥤ M` is left Quillen for the Reedy structure exactly when the constant weight on `Aᵒᵖ` is Reedy cofibrant". With `M` fixed the "only if" fails: for `M` the terminal category `colim` is left Quillen for every `A`, while for `A` the opposite of the simplex category the constant weight is the constant cosimplicial set, whose latching map in degree 1 is two points to one point, so it is not Reedy cofibrant. Riehl's Ex. 5.13 gives the equivalence of the connectedness condition with cofibrancy of the weight, and only the implication to "left Quillen". The second Check ("For simplicial objects it is not") is true for `M` simplicial sets and false for the terminal `M`.

Smallest change: "when" for "exactly when", or quantify the converse over all model categories `M` (or state it for simplicial sets), and name `M` in the Check.

## R03 (P2) — The generators of §5.1.4 are maps of `Aᵒᵖ ⥤ M`, not of `A ⥤ M`

§5.1.4 generates the projective Reedy weak factorization system on `A ⥤ M` by "the Leibniz tensors of the boundary inclusions `∂A_a ⟶ A_a` with the maps of `J`". By §3.1.1 `∂A_a = sk_{n−1} A(−, a)` is contravariant, so these tensors are maps of diagrams on `Aᵒᵖ`. The right class is defined by the relative matching maps, formed with `∂A^a ⟶ A^a`; the adjunction gives the generators `(∂A^a ⟶ A^a)` tensor `j`, in agreement with §2.2.1 (`A^a · i`) and the cells of §3.3.1. Replace `∂A_a ⟶ A_a` by `∂A^a ⟶ A^a`.

## R04 (P2) — The second sentence of §6.2.3 rests on `V`-model categories and a unit, which no supplier of this roadmap defines

"For an accessible `V`-model category `M` and a weight in `V^{Aᵒᵖ}` … levelwise weakly equivalent to the unit" cannot be stated from this roadmap's suppliers: Part ModelCategories has left Quillen bifunctors only (§2.4.1), and `V`-model categories belong to Part MonoidalModelCategories, which is later in the series and consumes this roadmap, so it cannot be cited. The locator does not carry the claim either: Riehl's Cor. 9.3 gives invariance of the weighted colimit under levelwise weak equivalences between suitably cofibrant diagrams; identifying the value with a homotopy colimit needs the comparison of the weight with the constant weight at the unit, hence a unit axiom or a cofibrant unit.

Smallest change: keep the first sentence of §6.2.3 and state the second as Cor. 9.3 does, for the bifunctor of §6.2.2; the identification with the homotopy colimit belongs to the Part that owns `V`-model categories, and the Scope paragraph can say so.

## R05 (P2) — The limit half of §2.1.1 restates Mathlib's weighted limits

§2.1.1 defines `{W, X}_A` as an end of powers and plans its functoriality, that it turns colimits of weights into limits, and the representable formula, with *Needs:* "Mathlib `coend`, `end_`" only. The pinned Mathlib has these in `Mathlib/CategoryTheory/Limits/Weighted/HasWeightedLimit.lean` (`Limits.HasWeightedLimit`, `Functor.weightedLimObjObj`, `Functor.weightedLim`, `Functor.weightedLimObjCoyonedaObjIso`) and `Weighted/PreservesLimit.lean`. The Scope paragraph's list of what is "already in the library" omits them, and so does "From Mathlib".

Smallest change: cite these declarations in §2.1.1 and under "From Mathlib", drop the limit-side targets they cover, and keep what is new: weighted colimits, the comparison with the end formula if that form is wanted, and the adjunction.

## R06 (P2) — `Suggested.lean` states none of the four headline theorems, and the strict Reedy model structure is statable at the pins

The file still declares only `ReedyData`, `ActsFreelyOnDecreasing` and `ActsFreelyOnIncreasing`; its docstring says it "is not exhaustive" and names no headline as not statable. §4.1.3 is statable against Mathlib alone. Elaborated again at this head's pins, with `sorry` the only warning:

```lean
variable {J : Type w} [SmallCategory J] {A : Type u'} [Category.{v'} A]
  [HasLimitsOfSize.{w, w} A] [HasColimitsOfSize.{w, w} A] {W₁ W₂ : MorphismProperty J}
noncomputable def lMap (W₂ : MorphismProperty J) (X : J ⥤ A) (j : J) (P : ObjectProperty (Over j) :=
    fun f ↦ W₂ f.hom ∧ ¬ identities J f.hom) : colimit ((P.ι ⋙ Over.forget j) ⋙ X) ⟶ X.obj j :=
  colimit.desc _ (X.mapCocone ((Over.forgetCocone j).whisker P.ι))
def rCof [ModelCategory A] (W₂ : MorphismProperty J) : MorphismProperty (J ⥤ A) := fun X Y f ↦
  ∀ j, ∀ g : pushout (lMap W₂ X j) (colimMap (Functor.whiskerLeft _ f)) ⟶ Y.obj j,
    pushout.inl _ _ ≫ g = f.app j → pushout.inr _ _ ≫ g = lMap W₂ Y j → cofibrations A g
-- `mMap`, `rFib` dually, with `Under`, `limit`, `pullback`
theorem exists_strict_reedy [ModelCategory A] [W₁.IsMultiplicative] [W₂.IsMultiplicative]
    {α : Type*} [LinearOrder α] [OrderBot α] [SuccOrder α] [WellFoundedLT α]
    (r : ReedyStructure W₁ W₂ α) : ∃ m : ModelCategory (J ⥤ A),
      @cofibrations _ _ m.categoryWithCofibrations = rCof W₂ ∧
      @fibrations _ _ m.categoryWithFibrations = rFib W₁ ∧
      @weakEquivalences _ _ m.categoryWithWeakEquivalences = (weakEquivalences A).functorCategory J
```

Smallest change: state §4.1.3 in this or a better form (and §1.1.4, which compares `ReedyData` with `ReedyStructure`), and say in the docstring which headlines are not stated and what each lacks: for §6.1.3 and §6.2.2 the accessible model categories and Quillen bifunctors of Part ModelCategories, for §3.3.1 weighted colimits.

## C01 — Degrees are allowed in any well-founded linear order, but several statements are written for ℕ

§3.1.1, §3.1.4 and §3.3.1 use `sk_{n−1}`, and §1.1.2 gives a product "degree the sum", while the Conventions and `ReedyData` take degrees in a well-founded linear order. At a limit degree `n − 1` does not exist, and ordinal sum is not strictly monotone (`0 + ω = 1 + ω`). Write the boundary as the maps of degree less than `n`, the stage before `n` as the colimit of the earlier ones, and give the product its degree in the lexicographic product or restrict that clause to ℕ.

## C02 — Several locators point at the neighbouring statement

"(Riehl, Def. 2.1.)" in the Conventions and "Defs 2.1, …, Prop. 2.4" in §2.1.1: Def. 2.1 and Prop. 2.4 are the Leibniz construction and belong to §2.3.1; weighted limits and colimits are Defs 2.6, 2.7, the adjunction Rem. 2.12. §2.1.2 has no locator (Riehl, Ex. 2.11). In §4.1.2 the statement is Riehl's Lemma 5.7; Lemmas 5.2, 5.3 belong to §4.1.3.

## C03 — The supplier contracts and the *Needs:* lines name different sections of Part WeakFactorizationSystems

The contract lists §1.1.1, §1.2.1, §3.2.1, §4.2.3; the *Needs:* lines use §1.1.2 (in §5.1.4) and §4.2.3, §4.2.4 (in §2.2.1), and never §1.1.1 or §3.2.1. Likewise §2.1.1, §2.4.1, §4.1.1 and §6.1.4 of Part ModelCategories are in the contract and in no *Needs:* line. Make the two agree.

## C04 — "From Tau Ceti: None" overlooks the matching maps of simplicial objects

The pinned Tau Ceti has `CategoryTheory.SimplicialObject.matchingMap`, `matchingCone`, `isLimitMatchingCone` and `matchingObjectZeroIso` in `TauCeti/AlgebraicTopology/SimplicialObject/Matching.lean`. They are a special case of §3.2.1, not a duplicate; name them under "From Tau Ceti" and say that §3.2.1 for the opposite of the simplex category agrees with them.

## C05 — The functor tensor product of a bifunctor is used and not defined

§2.1.1 defines the set-weighted colimit and "the functor tensor product over a groupoid"; §2.3.3, §4.2.1, §5.2.3 and §6.2.2 use the functor tensor product of an arbitrary bifunctor over an arbitrary `A`. Define it in §2.1.1 as the coend of `F(W(a), X(a'))`.

## C06 — The Lean names of the two halves of dualizability do not appear in the README, which calls them classes

§1.1.5 and the Conventions speak of `(D←)`, `(D→)` and "separate `Prop` classes"; the file declares plain definitions `ActsFreelyOnDecreasing` and `ActsFreelyOnIncreasing`. Name them in §1.1.5 and say "predicates", or make them classes.

## C07 — The Scope paragraph says the roadmap's order is that of one source

"Terminology, context and order of this roadmap are those of Riehl's …". The organisation is in fact the roadmap's own (Layer 1 gathers material of Riehl's §4 and §8 with Berger–Moerdijk's examples; Layers 5 and 6 regroup §§6–9 by the hypothesis used). The sentence would better credit what is taken: the notation, and the presentation of diagrams through the cell decomposition of the hom bifunctor.

## N01 — Small points of form

In §1.1.4 Mathlib's `ReedyStructure` also needs `OrderBot α` and `SuccOrder α`, which `ReedyData` does not carry; say where they come from. §6.1.1 and §6.1.2 could say "projective Reedy trivial cofibration" once defined.

## Previous findings

- R01 — not repaired: "for a left Quillen bifunctor `K × L ⥤ M` and a strict Reedy category `A`, the functor tensor product … is a left Quillen bifunctor"; the supplier's §2.4.1 still has no cocontinuity.
- R02 — not repaired: "`colim : (A ⥤ M) ⥤ M` is left Quillen for the Reedy structure exactly when the constant weight on `Aᵒᵖ` is Reedy cofibrant".
- R03 — not repaired: "generated by the Leibniz tensors of the boundary inclusions `∂A_a ⟶ A_a` with the maps of `J`".
- R04 — not repaired: "For an accessible `V`-model category `M` and a weight in `V^{Aᵒᵖ}` that is cofibrant for one of the two Reedy structures and levelwise weakly equivalent to the unit".
- R05 — not repaired: §2.1.1 still plans `{W, X}_A` with "*Needs:* Mathlib `coend`, `end_`"; no mention of Mathlib's weighted limits in the Scope paragraph or under "From Mathlib".
- R06 — not repaired: `Suggested.lean` declares `ReedyData`, `ActsFreelyOnDecreasing`, `ActsFreelyOnIncreasing` and no theorem; the docstring names no headline as not statable.

The small corrections C01–C07 and the format note N01 of the previous review are likewise unaddressed and are written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.2.1, §6.2.2 | `F = T(k) × l` on sets; span `A`, degrees `1, 0, 0` | pushout-products of injections: `∅⟶∅`, `l⟶l'`, `id`; coends 2 points and 1 point | false without cocontinuity | R01 |
| §4.2.2 | `M` terminal, `A = Δᵒᵖ` | `colim` left Quillen; constant cosimplicial set, latching map in degree 1: 2 points ⟶ 1 | "only if" false | R02 |
| §5.1.4 | type of `(∂A_a ⟶ A_a)` tensor `j` | `A_a = A(−, a)` contravariant: a map of `Aᵒᵖ ⥤ M` | wrong variance | R03 |
| §6.2.3 | suppliers of "`V`-model category", "unit" | Part ModelCategories §2.4.1: bifunctors only; no unit | not statable from suppliers | R04 |
| §2.1.1 | `{A^a, X}_A` | `X(a)`; Mathlib `weightedLimObjCoyonedaObjIso` states it | duplicated | R05 |
| §4.1.3, headline 2 | scratch statement at the pins | elaborates; only warning `sorry` | statable, absent | R06 |

The rows for the statements no remark touches stand as in the previous review, of `634967e`.

- Change since `634967e`: 0 lines in the folder; the base branch (Part AccessibleLimits) moved; no file outside the folder and the family index is changed by this pull request against its base (the index gains 4 lines, this Part's entry).
- Suppliers re-read at this head: Part ModelCategories §2.4.1 (unchanged, no cocontinuity), Part WeakFactorizationSystems and Part ModelCategories folders unchanged since `634967e`; the library pins unchanged.
- Library declarations opened at the pin: `Mathlib/CategoryTheory/Limits/Weighted/HasWeightedLimit.lean` (`HasWeightedLimit`, `weightedLimObjCoyonedaObjIso`), `Weighted/PreservesLimit.lean` (present), Tau Ceti `AlgebraicTopology/SimplicialObject/Matching.lean` (present).
- Elaboration: `Suggested.lean` elaborates with no message. Elaborated types of the three declarations compared with the README: no binder lost. No theorem, so no one-tactic probe applies.
- Dependency check output: `CYCLE through open pull requests: ReedyCategories (#4661) cites ModelCategories; EnrichedLocalization (#2269) cites ModelCategoryTheory (no merge order exists while all of these stand)`; `CYCLE through open pull requests: ReedyCategories (#4661) cites WeakFactorizationSystems; WeakFactorizationSystems (#4659) cites ModelCategoryTheory (no merge order exists while all of these stand)`; `depcheck: 47 roadmaps, 199 edges, 2 problem(s)`. No UPWARD line.
- Pull request text: the title and description agree with this head (a new roadmap; besides the folder only the family index).
- Source locators: none re-read; no passage changed.

Overlap check: read MonoidalModelCategories, ModelCategories and BousfieldLocalization of this series, ModelCategories and SimplicialCategories of #2269, WeakFactorizationSystems, and MatesDoubleCategories, GeneralizedCohomology, StableHomotopyKTheory on main; within the series nothing is shared (`V`-model categories: MonoidalModelCategories, see R04); the strict Reedy model structure is also planned by #2269 ModelCategories §7.4–§7.7, and the description says this series is to supersede that pull request: owner to be settled by the human reviewers; nothing shared with main.

Source independence: changed passages only: none changed, 0 passages compared; as in the previous review, largest share Riehl, about 62 of about 90 statement numbers; contents compared there with Riehl §§2–9: independent, with C07.

Research link: Layer 6 is the generalized Reedy model structure of Berger–Moerdijk 2011 (Thm 1.6), used there for dendroidal sets and Γ-spaces; Layers 3 and 5–6 follow Riehl 2017 and Riehl–Verity 2014; Layer 4 is HTT Prop. A.2.9.19. Rests on the README's references and the texts read in the previous review.

## Not verifiable

- Hovey, *Model Categories*, Thm 5.2.5 (§4.1.3): not read; the statement is covered by Riehl Thm 5.8 and HTT Prop. A.2.9.19.
- Riehl, Lemma 6.10: the variance in R03 was settled by typing, not by reading the source's sub- and superscripts.

Automatic checks set aside as false positives: the two reported cycles through open pull requests. Both arise because every member of the family names the family folder in its supplier headings, and because another open pull request carries a folder of the same name `ModelCategories`; no roadmap cited here cites this one. The three "lost section binder" leads: the category instance is present in each elaborated type.

## Source issues

- none

## For the human reviewers

- Ownership: #2269 (another author) plans the strict Reedy model structure in its `ModelCategoryTheory/ModelCategories` §7.4–§7.7 and states `exists_reedy` in its Lean file; this description says the series will supersede #2269. Which lands is yours to decide.
- The generated "Depends on" block lists #2269 as a supplier that merges first, against the description's own sentence that the series supersedes it.
- Scope: the source with the largest share, Riehl's *Inductive presentations of generalized Reedy categories*, is an unpublished preprint of 15 February 2017 on the author's page; the main theorems are also in Berger–Moerdijk (Math. Z. 2011) and HTT.
