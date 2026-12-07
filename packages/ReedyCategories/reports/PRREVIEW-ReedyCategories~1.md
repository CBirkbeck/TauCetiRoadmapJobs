# Review of ReedyCategories (pull request #4661 at 634967e)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ReedyCategories/`
**Verdict:** needs changes

**Summary.** Changes are needed: six findings, all P2. Three concern the mathematics of stated targets: the bifunctor theorems §4.2.1 and §6.2.2 fail for the supplier's notion of left Quillen bifunctor, which does not ask for colimit preservation (counterexample below); the "exactly when" of §4.2.2 is false for a fixed model category; and the generating set of §5.1.4 has the wrong variance. The other three: §6.2.3 uses `V`-model categories, which only a later Part defines; the limit half of §2.1.1 restates Mathlib's weighted limits; and `Suggested.lean` states no headline theorem although the strict Reedy model structure is statable at the pins. There are seven small corrections and one format note, and two points for the human reviewers (a second open plan of the strict Reedy model structure, and the main source being an unpublished preprint).

## R01 (P2) — §4.2.1 and §6.2.2 are false for a left Quillen bifunctor that does not preserve colimits in each variable

Both targets take "a left Quillen bifunctor" from Part ModelCategories §2.4.1, which asks only for the pushout-product conditions. The sources cited here ask for more: Riehl's Theorem 5.9 is for a left Leibniz bifunctor, cocontinuous in each variable (Def. 3.9 (i)), and HTT Prop. A.2.9.26 uses Def. A.3.1.1, whose clause (b) is preservation of small colimits in each variable. Without it the statement fails, so an implementer who states §4.2.1 against the supplier's definition states something false.

Take sets with cofibrations the injections, fibrations the surjections and all maps weak equivalences, and `F(k, l) = T(k) × l` with `T(∅) = ∅`, `T(k) = ∗` otherwise. `T` preserves injections, so pushout-products of injections are injections and `F` satisfies §2.4.1. Let `A` have objects `0, 1, 1'`, maps `0 ⟶ 1`, `0 ⟶ 1'`, degrees `1, 0, 0` (strict, every map degree-decreasing). The weight `W` on `Aᵒᵖ` with `W(1) = W(1') = ∗`, `W(0)` two points, the two maps hitting different points, is Reedy cofibrant (its latching map at `0` is a bijection), and `∂A^0 ⟶ A^0` is a Reedy cofibration of `A ⥤ Set` (latching objects are empty, the components are injective). The coend of `F(W, ∂A^0)` has two points, that of `F(W, A^0)` is `T(W(0)) = ∗`, and `F(∅, −) = ∅`; so the pushout-product of `∅ ⟶ W` with `∂A^0 ⟶ A^0` is the map from two points to one, not a cofibration.

Smallest change: in §4.2.1 and §6.2.2 add "that preserves colimits in each variable" (as §6.2.2's headline in the overview then also needs), or take the left adjoint of a two-variable adjunction.

## R02 (P2) — The "exactly when" of §4.2.2 is false for a fixed model category

§4.2.2 says `colim : (A ⥤ M) ⥤ M` is left Quillen for the Reedy structure exactly when the constant weight on `Aᵒᵖ` is Reedy cofibrant. With `M` fixed, as in §4.1.1, the "only if" fails: for `M` the terminal category `colim` is left Quillen for every `A`, while for `A` the opposite of the simplex category the weight is not Reedy cofibrant (the Check of the same section computes the two cofaces `[0] ⟶ [1]`). Riehl's Ex. 5.13 has the equivalence between the connectedness condition and Reedy cofibrancy of the weight, and only the implication to "left Quillen". The second Check ("for simplicial objects it is not") inherits the problem: it is true for `M` simplicial sets (`∂Δ¹ ⟶ Δ¹`, as simplicial objects in discrete simplicial sets, goes to the map from two points to one) and false for the terminal `M`.

Smallest change: write "when" for "exactly when", or quantify the converse ("if `colim` is left Quillen for every model category `M`", or for simplicial sets), and name `M` in the Check.

## R03 (P2) — The generators of §5.1.4 are maps of `Aᵒᵖ ⥤ M`, not of `A ⥤ M`

§5.1.4 generates the projective Reedy weak factorization system on `A ⥤ M` by the Leibniz tensors of `∂A_a ⟶ A_a` with the maps of `J`. By the Conventions `A_a = A(−, a)` is the contravariant representable, so these tensors are maps of diagrams on `Aᵒᵖ`. The right class is defined by the relative matching maps, which §3.2.1 forms with `∂A^a ⟶ A^a`; the adjunction therefore gives the generators `(∂A^a ⟶ A^a)` tensor `j`, in agreement with §2.2.1 (`A^a · i`) and with the cells of §3.3.1. Replace `∂A_a ⟶ A_a` by `∂A^a ⟶ A^a`.

## R04 (P2) — The second sentence of §6.2.3 rests on `V`-model categories and a unit, which no supplier of this roadmap defines

"For an accessible `V`-model category `M` and a weight in `V^{Aᵒᵖ}` … levelwise weakly equivalent to the unit" cannot be stated from this roadmap's suppliers: Part ModelCategories has left Quillen bifunctors only (§2.4.1), and `V`-model categories are defined in Part MonoidalModelCategories §3.1.1, which is later in the family and itself consumes §4.1.3, §4.2.1 and §4.2.2 here, so it cannot be cited. The locator does not carry the claim either: Riehl's Cor. 9.3 says the weighted colimit preserves levelwise weak equivalences between suitably cofibrant diagrams; identifying its value with a homotopy colimit needs the comparison of the weight with the constant weight at the unit, hence the unit axiom or a cofibrant unit (HTT Cor. A.2.9.30 does this for simplicial sets, where the unit is cofibrant).

Smallest change: keep the first sentence of §6.2.3 and state the second as Cor. 9.3 does, for the bifunctor of §6.2.2 (invariance under levelwise weak equivalences); the identification with the homotopy colimit belongs to the Part that owns `V`-model categories, and the Scope paragraph can say so.

## R05 (P2) — The limit half of §2.1.1 restates Mathlib's weighted limits

§2.1.1 defines `{W, X}_A` as an end of powers and plans its functoriality in both variables, that it turns colimits of weights into limits, and `{A^a, X}_A = X(a)`, with *Needs:* Mathlib `coend`, `end_` only. The pinned Mathlib has all of this in `Mathlib/CategoryTheory/Limits/Weighted/HasWeightedLimit.lean` (`Limits.HasWeightedLimit`, `Functor.weightedLimObjObj`, the bifunctor `Functor.weightedLim`, `Functor.weightedLimObjCoyonedaObjIso`) and `Weighted/PreservesLimit.lean` (colimits of weights go to limits). The Scope paragraph lists ends, coends and Kan extensions as "already in the library" and omits it.

Smallest change: cite these declarations in §2.1.1 and under "From Mathlib", drop the limit half of the targets they cover, and keep what is new: weighted colimits, the comparison of Mathlib's weighted limit with the end formula if the end form is wanted, and the adjunction.

## R06 (P2) — `Suggested.lean` states none of the four headline theorems, and the strict Reedy model structure is statable at the pins

The file declares `ReedyData` and the two freeness predicates and no theorem; its docstring says it "is not exhaustive" and names no headline as not statable. The second headline (§4.1.3) is statable against Mathlib alone. A scratch file elaborated at the pins with only `sorry` warnings:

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

It uses the colimit form of the latching object that §3.1.3 proves. Smallest change: state §4.1.3 in this or a better form (and §1.1.4, which makes `ReedyData` comparable with `ReedyStructure`), and say in the docstring which headlines are not stated and what each lacks: for §6.1.3 and §6.2.2 the accessible model categories and Quillen bifunctors of Part ModelCategories, for §3.3.1 weighted colimits.

## C01 — Degrees are allowed in any well-founded linear order, but several statements are written for ℕ

The Conventions and `ReedyData` take degrees in a well-founded linear order `α` (Berger–Moerdijk, Rem. 1.5 supports this). §3.1.1 defines boundaries as `sk_{n−1}`, §3.1.4 and §3.3.1 use `sk_{n−1}`, and §1.1.2 gives a product "degree the sum". At a limit degree `n − 1` does not exist, and `α` has no sum (for ordinals the ordinary sum fails: `0 + ω = 1 + ω`). Write the boundary as the maps of degree less than `n` (as §3.1.3 already does), the stage before `n` in §3.3.1 as the colimit of the earlier ones, and give the product its degree in the lexicographic product, or restrict that clause to ℕ.

## C02 — Several locators point at the neighbouring statement

"Weighted colimits … (Riehl, Def. 2.1)" in the Conventions and "Defs 2.1, …, Prop. 2.4" in §2.1.1: Def. 2.1 and Prop. 2.4 are the Leibniz construction and belong to §2.3.1; weighted limits and colimits are Defs 2.6, 2.7, and the adjunction is Rem. 2.12. §2.1.2 has no locator (Riehl, Ex. 2.11 has the Kan extension formula). In §4.1.2 the statement is Riehl's Lemma 5.7; Lemmas 5.2, 5.3 (lifting, factorization) belong to §4.1.3.

## C03 — The supplier contracts and the *Needs:* lines name different sections of Part WeakFactorizationSystems

The contract lists §1.1.1, §1.2.1, §3.2.1, §4.2.3; the *Needs:* lines use §1.1.2 (§5.1.4), §1.2.1, §4.2.3 and §4.2.4 (§2.2.1), and never §1.1.1 or §3.2.1. Likewise §2.1.1, §2.4.1, §4.1.1 and §6.1.4 of Part ModelCategories are in the contract and in no *Needs:* line (§4.2.1 and §6.2.2 use left Quillen bifunctors, §6.1.1 accessible model categories). Make the two agree.

## C04 — "From Tau Ceti: None" overlooks the matching maps of simplicial objects

The pinned Tau Ceti has `CategoryTheory.SimplicialObject.matchingMap`, `matchingCone`, `isLimitMatchingCone` and `matchingObjectZeroIso` (`TauCeti/AlgebraicTopology/SimplicialObject/Matching.lean`), the matching object of a simplicial object as a coskeleton, with the value `X_0 × X_0` in degree 1 that the Check of §3.2 computes. They are a special case and no duplicate, but a reader is told the library has nothing. Name them under "From Tau Ceti" and say that §3.2.1 for the opposite of the simplex category agrees with them (a comparison Part KanQuillen will need).

## C05 — The functor tensor product of a bifunctor is used and not defined

§2.1.1 defines the set-weighted colimit and "the functor tensor product over a groupoid". §2.3.3, §4.2.1, §5.2.3 and §6.2.2 use the functor tensor product `K^{Aᵒᵖ} × L^A ⥤ M` of an arbitrary bifunctor over an arbitrary `A`. Define it in §2.1.1 as the coend of `F(W(a), X(a'))`, with the weighted colimit as the case of the copower.

## C06 — The Lean names of the two halves of dualizability do not appear in the README, which calls them classes

§1.1.5 and the Conventions speak of `(D←)`, `(D→)` and "separate `Prop` classes"; the file declares plain definitions `ActsFreelyOnDecreasing` and `ActsFreelyOnIncreasing`. Name them in §1.1.5 and say "predicates", or make them classes.

## C07 — The Scope paragraph says the roadmap's order is that of one source

"Terminology, context and order of this roadmap are those of Riehl's …". A roadmap's organisation is its own, and here it is: Layer 1 gathers Riehl's Def. 4.1, Lemma 4.4 and Def. 8.2 with Berger–Moerdijk's examples, Layer 3 adds the finality lemma and the inductive extension from Berger–Moerdijk and HTT, and Layers 5 and 6 regroup §§6–9 by the hypothesis used. The sentence would better credit what is taken: the notation, and the presentation of diagrams through the cell decomposition of the hom bifunctor.

## N01 — Small points of form

In §1.1.4 Mathlib's `ReedyStructure` also needs `OrderBot α` and `SuccOrder α`, which `ReedyData` does not carry; say where they come from. §6.1.1 and §6.1.2 could say "projective Reedy trivial cofibration" once defined.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, Reedy category / `ReedyData` | finite sets; group; two-object groupoid | constant map: one factorization through `{1}`; identity: two, swapped; iso through either object | agrees with Riehl Def. 4.1 | none |
| §1.1 (sample) | `{1,2} ⟶ {1}` in finite sets | 1 factorization in degree 1, 4 through `{1,2}`, none in degree 0 | Check true | none |
| §1.1.4 | strict structure, iso `e` | `deg X ≤ deg Z ≤ deg X`, so factors are identities; `W₁ ⊓ W₂ = identities` proved in scratch | holds both ways | N01 |
| §1.1.5, dualizability | finite sets; orbit category, degree the order | surjection `f`, `f ≫ θ = f` gives `θ = 𝟙`; `G/1 ⟶ G/G` fixed by all of `G` | `(D←)` holds, `(D→)` fails | C06 |
| §1.1.2 | ordinal degrees `0 + ω`, `1 + ω` | both `ω` | sum not strictly monotone | C01 |
| §2.1 (sample) | `W` representable, constant | `X(a)`; colimit, limit | Riehl Defs 2.6, 2.7; Mathlib has the limit half | R05, C02 |
| §2.2 (sample) | generators `A^a · i` | evaluation right adjoint to `m ↦ A^a · m` | Riehl Ex. 3.7 | none |
| §2.3 (sample) | `∅ ⟶ S` tensor `i`; `G`-sets | coproduct of `S` copies of `i`; free complement | Riehl 3.10, 3.13, 3.16, 3.17; Shulman 8.4 | none |
| §3.1 (sample) | `f : a ⟶ x` of degree `deg a` | first factor degree-preserving, so iso, `f ∈ A→` | Lemma 4.11, Prop. 4.13 | C01 |
| §3.2 (sample) | cosimplicial, simplicial, degree 1; group | `X⁰ ⊔ X⁰`, `X⁰`; `X_0`, `X_0 × X_0`; `∅`, `∗` | Checks true | C04 |
| §3.3 (sample), headline 1 | variance of cell and layer | cell uses `∂A^n` (covariant), layer `∂A_n` | Cor. 4.21, Rem. 8.1, (8.4) | C01 |
| §4.1 (sample), headline 2 | span with degrees `1,0,2` and `0,1,2` | cofibrant: leg `X(0) ⟶ X(2)` cofibration; projective | Thm 5.8; HTT A.2.9.19, A.2.9.22 | R06 |
| §4.2.1 (sample) | `F = T(k) × l` on sets, span `A` | pushout-product: 2 points ⟶ 1 point | false without cocontinuity | R01 |
| §4.2.2 (sample) | `M` terminal, `A = Δᵒᵖ`; `Δ`, `n ≥ 1` | `colim` left Quillen, weight not cofibrant; `[n] ⟶ [0]` terminal | iff false; cosimplicial Check true | R02 |
| §5.1 (sample) | type of `(∂A_a ⟶ A_a)` tensor `j` | a map of `Aᵒᵖ ⥤ M` | wrong variance in §5.1.4; 5.1.1–5.1.3 match 6.7–6.9 | R03 |
| §5.2 (sample) | `A = G`; which half of 8.2 each proof uses | latching `∅`, classes projective/injective; 8.3 (i) uses 8.2 (ii) | hypotheses `(D→)`, `(D←)` placed correctly | none |
| §6.1 (sample), headline 3 | projective needs fibration half only | cofibration half by Prop. 6.14, fibration half by 8.3 (ii) | `(D←)` suffices; B–M Thm 1.6, Shulman 8.10 | none |
| §6.2 (sample), headline 4 | `A = G`, constant weight | `∅ ⟶ ∗` injective left, projective left only for `G = 1` | Check true; Thms 9.1, 9.2 | R01, R04 |

- Source locators checked against the text: about 79 (Riehl 55, Berger–Moerdijk 13, HTT 8, Shulman 3); 4 misplaced (C02), 1 with the wrong variance in the README (R03).
- Library declarations opened at the pin: `Mathlib/AlgebraicTopology/Reedy/Basic.lean` (`ReedyStructure`, `degHom`, `mapFactorizationData`), `Limits/Weighted/HasWeightedLimit.lean`, `Weighted/PreservesLimit.lean`, `LiftingProperties/ParametrizedAdjunction.lean`, `AlgebraicTopology/ModelCategory/Basic.lean` (`ModelCategory.mk'`), Tau Ceti `SimplicialObject/Matching.lean`.
- Cross-roadmap citations resolved at the heads of the series: Part WeakFactorizationSystems §1.1.1, §1.1.2, §1.2.1, §3.2.1, §4.2.3, §4.2.4; Part ModelCategories §2.1.1, §2.4.1, §3.1.4, §3.2.1, §4.1.1, §6.1.2, §6.1.4: all exist with the cited subject.
- Elaboration: `Suggested.lean` elaborates with no message; the targeted build succeeds. `#check` of the three declarations: no binder lost. No theorem, so no one-tactic probe applies.
- Dependency check output: `CYCLE through open pull requests: ReedyCategories (#4661) cites ModelCategories; EnrichedLocalization (#2269) cites ModelCategoryTheory` and `CYCLE through open pull requests: ReedyCategories (#4661) cites WeakFactorizationSystems; WeakFactorizationSystems (#4659) cites ModelCategoryTheory`; `depcheck: 50 roadmaps, 217 edges, 2 problem(s)`. No UPWARD line.
- Downstream use: strict Reedy model structure (§4.1.3; consumers KanQuillen, MonoidalModelCategories, BousfieldLocalization), 5 clauses: strict Reedy category → Mathlib `ReedyStructure`, §1.1.4; model category → Mathlib `ModelCategory`; limits, colimits → Mathlib; classes → §3.2.1, §4.1.1; structure → `ModelCategory.mk'`. In Lean: statable, absent (R06).
- Downstream use: projective Reedy model structure (§6.1.3), 5 clauses: Reedy category → §1.1.1 `ReedyData`; `(D←)` → §1.1.5; accessible model category → Part ModelCategories §4.1.1; projective structure on `M^{G(n)}` → §6.1.2 there; classes → §3.2.2, §5.1.1, §6.1.1. In Lean: needs another roadmap's definition; the docstring does not say so (R06).
- Downstream use: Reedy Quillen bifunctor (§6.2.2), 4 clauses: left Quillen bifunctor → Part ModelCategories §2.4.1, lacking cocontinuity (R01); dualizable → §1.1.5; functor tensor product → not defined (C05); the two structures → §6.1.3.

Overlap check: read MonoidalModelCategories, ModelCategories and BousfieldLocalization of this series, ModelCategories, KanQuillen and SimplicialCategories of #2269, WeakFactorizationSystems, and MatesDoubleCategories, GeneralizedCohomology, StableHomotopyKTheory on main; within the series nothing is shared (`V`-model categories: MonoidalModelCategories, see R04); the strict Reedy model structure is also planned by #2269 ModelCategories §7.4–§7.7 (`exists_reedy`), and the description says this series is to supersede that pull request: owner to be settled by the human reviewers; nothing shared with main.

Source independence: 14 passages compared with 4 sources, none shared beyond statements of a dozen forced words; largest share Riehl, about 62 of about 90 statement numbers in the References; contents compared with Riehl §§2–9: Layers 2–6 follow the same dependency order (weights, cells, strict case, factorization systems, model structures) but not one to one (Layer 1 from §4 and §8, Layer 3 with material of §6, §8 and Berger–Moerdijk, Layers 2, 5, 6 each two sections); independent, with C07.

Research link: Layer 6 is the generalized Reedy model structure of Berger–Moerdijk 2011 (Thm 1.6), used there for dendroidal sets and Γ-spaces; Layers 3 and 5–6 follow Riehl 2017 and Riehl–Verity 2014; Layer 4 is HTT Prop. A.2.9.19. Rests on the README's references and the texts read.

## Not verifiable

- Hovey, *Model Categories*, Thm 5.2.5 (§4.1.3): the book was not read; the statement is also covered by Riehl Thm 5.8 and HTT Prop. A.2.9.19, both read.
- Berger–Moerdijk was read in arXiv version 1; the README cites "the arXiv version" without a version number.
- Riehl, Lemma 6.10: the text extraction loses sub- and superscripts, so the variance in R03 was settled by typing, not by reading the source.

Automatic checks set aside as false positives: the two reported cycles through open pull requests. Both arise because every member of the family names the family folder in its supplier headings, and because another open pull request carries a folder of the same name `ModelCategories`; no roadmap cited here cites this one. The three "lost section binder" leads: the category instance is present in each elaborated type.

## Source issues

- **Misprint** in Riehl at Proposition 5.4 (ii), p. 21: the source says the relative matching maps of a map that is Reedy in the right class lie in the left class; it should be the right class; affects nothing.
- **Misprint** in Riehl at Definition 2.7, p. 7: the source says the weighted colimit is both a functor tensor product and a functor cotensor product; it should be the weighted limit that is the cotensor product; affects nothing.
- **Misprint** in Riehl at Definition 3.8 (ii), p. 10: the source says the right adjoint preserves the left classes; it should be the right classes; affects nothing.
- **Misprint** in Riehl at Lemma 6.5, p. 25: the source names the target of the natural map from the latching functor `R•X`; it should be the matching functor `M•X`; affects nothing.
- **Gap** in Riehl at Proposition 4.13, proof, p. 17: the source says the top map of the square is a pointwise monomorphism by a section and a remark whose references are unresolved; it should give the argument (orbits of a stable subset inject); affects the proof.
- **Gap** in Riehl at Example 5.13, p. 23: the source says the connectedness condition holds exactly when constants are (co)fibrant and concludes one implication to "Quillen"; it should not be read as an equivalence for a fixed model category; affects a stated result.
- **Misprint** in Berger–Moerdijk (arXiv v1) at Lemma 6.2, proof, p. 19: the source says the latching category is cofinal in the comma category over objects of degree at most `n`; it should be degree less than `n`; affects nothing.

## For the human reviewers

- Ownership: #2269 (another author) plans the strict Reedy model structure in its `ModelCategoryTheory/ModelCategories` §7.4–§7.7 and states `exists_reedy` in its Lean file; this description says the series will supersede #2269. Which lands is yours to decide.
- The generated "Depends on" block lists #2269 as a supplier that merges first, against the description's own sentence that the series supersedes it.
- Scope: the source with the largest share, Riehl's *Inductive presentations of generalized Reedy categories*, is an unpublished preprint of 15 February 2017 on the author's page, with unresolved internal references; the main theorems are also in Berger–Moerdijk (Math. Z. 2011) and HTT.
