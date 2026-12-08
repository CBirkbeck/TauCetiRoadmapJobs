# Review of WeakFactorizationSystems (pull request #4659 at b53929f)
Folder: `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/`
**Verdict:** needs changes

**Summary.** Needs changes: this head differs from the one reviewed before only by the rebase onto the revised Part AccessibleLimits; the folder itself is unchanged, so the five findings of the previous review stand as written there and are repeated below (§1.1.1 restates the pinned Mathlib; the distributive law of §5.1.1 is in the wrong direction; a proof route in §2.1.3 and two Checks, in Layer 2 and §3.3, assert something false). Every section of Part AccessibleLimits that this roadmap cites still exists with the cited subject after that Part's revision. The five small corrections and the format note also stand, none blocking; two points remain for a human.

## R01 (P2) — Every clause of §1.1.1 is already a declaration of the pinned Mathlib, and the cited proposition of HTT states something else

An implementer asked to "prove" §1.1.1 (lines 79–83) has nothing to prove, and the downstream Parts that cite §1.1.1 cite a restatement of the library. At the pin, in `Mathlib/CategoryTheory/MorphismProperty/LiftingProperty.lean` and `Mathlib/CategoryTheory/SmallObject/TransfiniteCompositionLifting.lean`:

| clause of §1.1.1 | Mathlib at the pin |
|---|---|
| `W.llp` stable under small coproducts | `llp_isStableUnderCoproductsOfShape`, instance `IsStableUnderCoproducts.{w} T.llp` |
| `I.rlp.llp` contains coproducts, pushouts, retracts of maps of `I` | `coproducts_le_llp_rlp`, `pushouts_le_llp_rlp`, `retracts_le_llp_rlp` |
| … and transfinite composites | `transfiniteCompositions_le_llp_rlp` |
| `I.rlp.llp.rlp = I.rlp` | `rlp_llp_rlp` (the target's own *Needs:* line names it) |
| `I ≤ J.rlp.llp → I.rlp.llp ≤ J.rlp.llp` | `antitone_llp (by simpa [rlp_llp_rlp] using antitone_rlp h)` elaborates |

I elaborated rows one, three, four and five again against the pin at this head; all close as shown. The parenthesis "the parts not in Mathlib" therefore covers nothing. Separately, HTT Prop. A.1.2.3 says that a weakly saturated class contains the isomorphisms and is closed under composition; it states no clause of §1.1.1.

Smallest change: move these names to "From Mathlib" (two are missing there: `transfiniteCompositions_le_llp_rlp` and the coproduct-stability instance), and reduce §1.1.1 to the monotonicity clause, or remove it and let the consumers cite the Mathlib names. §1.1.2 and §1.1.3 are not at the pin and stay.

## R02 (P2) — The distributive law of §5.1.1 is written in the direction in which no canonical map exists

In §5.1.1 (line 309) the transformation is `Lfun ⋙ Rfun ⟶ Rfun ⋙ Lfun`. With `⋙` in Mathlib's diagrammatic order, `(Lfun ⋙ Rfun) f = Rfun (Lfun f) = p_{i_f} : Z(i_f) ⟶ Z f` and `(Rfun ⋙ Lfun) f = Lfun (Rfun f) = i_{p_f} : Z f ⟶ Z(p_f)`. The comultiplication gives `δ_f : Z f ⟶ Z(i_f)` and the multiplication `μ_f : Z(p_f) ⟶ Z f`, so the pair `(δ_f, μ_f)` is a square from `i_{p_f}` to `p_{i_f}`, that is `Rfun ⋙ Lfun ⟶ Lfun ⋙ Rfun`. Nothing built from `δ` and `μ` goes the other way. GKR Def. 3.2 and HKRS Def. 3.1.2 write `LR ⇒ RL` in applicative order, which is the same thing. Replace by `Rfun ⋙ Lfun ⟶ Lfun ⋙ Rfun`, or write "`L ∘ R ⟹ R ∘ L`, with components `(δ_f, μ_f) : Lfun (Rfun f) ⟶ Rfun (Lfun f)`".

## R03 (P2) — In the Check of §3.3, `Clov(L)` for `X ⟶ X ⊔ Y ⟶ Y` is not the category of injections: its morphisms are the pullback squares only

The first Check of §3.3 (lines 222–225) concludes "so `Clov(L)` is the category of injections" and then contrasts it with `Clov(R)`, "its forgetful functor is not full". The forgetful functor of `Clov(L)` is not full either. Take `f : ∅ ⟶ ∗` and `f' = 𝟙 : ∗ ⟶ ∗`, with the unique square `(u, v) : f ⟶ f'`. The cleavages are `s(∗) = inr ∗` and `s'(∗) = inl ∗`; then `Z(u,v)(s ∗) = inr ∗ ≠ inl ∗ = s'(v ∗)`, so the square is not a morphism of coalgebras. In general a square `(u, v)` between injections is a morphism exactly when `v` sends the complement of the image of `f` into the complement of the image of `f'`, that is when the square is a pullback. A reader who takes the Check at its word would test an implementation of `Clov(L)` against the wrong category. Say: "the objects of `Clov(L)` are the injections and its morphisms are the pullback squares between them; neither forgetful functor is full".

## R04 (P2) — The second Check of Layer 2 factors through the wrong side, and does not show what its first words claim

The Check (lines 161–163) takes `I` = all maps of sets, gets `I.rlp` = bijections and `I.rlp.llp` = all maps (both correct), and says this system "is realized by the functorial factorization `f = 𝟙 ≫ f`". In `f = 𝟙 ≫ f` the second factor is `f`, which must lie in the right class, the bijections; that fails for `∗ ⊔ ∗ ⟶ ∗`. The factorization for (all maps, bijections) is `f = f ≫ 𝟙`. (`𝟙 ≫ f` is the factorization for (isomorphisms, all maps), as the second Check of §3.3 uses it correctly.) Also, the Check opens "The set `I` must be small" and then exhibits a class that is not small for which the conclusion holds, so it shows that smallness is not necessary, not that it is needed. Correct the factorization to `f ≫ 𝟙` and reword the opening ("Smallness is sufficient, not necessary: …"), or replace the example by one where the conclusion fails.

## R05 (P2) — The proof route of §2.1.3 calls the functor of squares κ-accessible; it is only κ′-accessible

Lines 142–145: with κ chosen in §2.1.1 so that the *sources* are κ-presentable, "the set of such squares is a κ-accessible functor of the arrow, because sources and targets of the maps of `I` are κ′-presentable for some κ′ ≥ κ". The reason gives κ′, not κ. In sets take `I = {∅ ⟶ ℕ}` and κ = ℵ₀: the source is finitely presentable, the squares from the generator to `f : A ⟶ B` are `Hom(ℕ, B)`, and `Hom(ℕ, −)` does not preserve filtered colimits (ℕ is the directed union of its finite subsets and the identity factors through none). So the step functor is ℵ₁-accessible and not ℵ₀-accessible. The statement of §2.1.3 is unaffected, and §2.1.4 has the right hypothesis. Replace "κ-accessible" by "κ′-accessible" (the iteration of length κ is then a colimit of κ′-accessible functors).

## C01 — The Riehl locator of §1.2.1 points at a different statement

Riehl's Lemma 3.10 is the equivalence of the three Leibniz conditions for a two-variable adjunction and three given weak factorization systems. The reduction to generators that §1.2.1 states is her Remark 3.11 (with Prop. 2.4). Cite "Riehl, Lemma 3.10 and Rem. 3.11".

## C02 — The small-category form of §5.2.2 is HKRS Remark 3.1.5, not Prop. 3.1.4

HKRS Prop. 3.1.4 is stated for a set of arrows `J`; the extension to a small category of arrows, with lifts natural in its morphisms, is Remark 3.1.5. Add the remark to the locator.

## C03 — The module docstring of `Suggested.lean` does not say that the third headline is left out, or why

The README lists three headline theorems; the file states "the roadmap's headline theorems of Layers 2–4" and is silent on the third (accessible exactly when it underlies an accessible algebraic weak factorization system, §5.2.3). Mathlib at the pin has no algebraic weak factorization system, so the statement would need the definition of §5.1.1. Add one sentence naming the headline and the missing carrier.

## C04 — The supplier contract for Part AccessibleLimits does not match the *Needs:* lines, nor that Part's own list of what this roadmap uses

§3.3.2 and §4.1.2 need Part AccessibleLimits §7.1.3 (an accessible category is complete exactly when cocomplete), which the contract (lines 439–442) does not list. Conversely the contract lists §3.1.1, §3.2.1, §5.2.1 and §5.2.2, which no *Needs:* line or proof route here uses directly (they are reached through §3.2.2 and §6.1.1). Part AccessibleLimits at this head now says, under its Downstream consumers, that this roadmap uses §3.2.2, §5.1.2, §5.1.3, §6.1.1, §7.1.1, §7.1.2 and §7.1.3, which is exactly the union of the *Needs:* lines here. Make the contract that list.

## C05 — §2.1.4 and §4.2.4 leave their ambient hypothesis to the section heading

§2.1.4 does not say that the category is locally presentable, and §4.2.4 does not say that `C` is (it speaks of "the right-lifted system on `C`", which exists by §4.2.3 only under that hypothesis). Since each labelled statement is cited alone as one target, add the three words to each.

## N01 — Locators and references

§1.1.2, §2.1.2, §3.2.3 and §4.2.4 carry no locator (each is a short consequence; "(standard)" or a pointer would do). "Rosický–Tholen" in §3.1.2 has no entry under References.

## Previous findings

- R01 — not repaired: §1.1.1 still reads "Prove: for a class `W`, `W.llp` is stable under small coproducts, … (HTT, Prop. A.1.2.3; the parts not in Mathlib.)"; R01 above.
- R02 — not repaired: §5.1.1 still has "`Lfun ⋙ Rfun ⟶ Rfun ⋙ Lfun` built from the comultiplication and the multiplication"; R02 above.
- R03 — not repaired: the Check of §3.3 still says "so `Clov(L)` is the category of injections … `Clov(R)` … its forgetful functor is not full"; R03 above.
- R04 — not repaired: the Check of Layer 2 still says "The set `I` must be small: … realized by the functorial factorization `f = 𝟙 ≫ f`"; R04 above.
- R05 — not repaired: §2.1.3 still says "the set of such squares is a κ-accessible functor of the arrow, because sources and targets … are κ′-presentable for some κ′ ≥ κ"; R05 above.
- C01–C05, N01 of the previous review — not repaired: the passages are unchanged; written again above (C04 extended by the supplier's revised consumer list).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1.1 | each clause against the pin, at this head | `rlp_llp_rlp I`; `inferInstance : IsStableUnderCoproducts.{w} T.llp`; `transfiniteCompositions_le_llp_rlp I`; monotonicity by `antitone_llp`, `antitone_rlp`: all elaborate | duplicate of Mathlib | R01 |
| §5.1.1 | types of `δ_f`, `μ_f` | `δ_f : Z f ⟶ Z(i_f)`, `μ_f : Z(p_f) ⟶ Z f`; square `i_{p_f} ⟶ p_{i_f}` | direction reversed | R02 |
| §3.3 Check 1 | `∅ ⟶ ∗` to `𝟙_∗`; general square of injections | `(u ⊔ v)(inr ∗) = inr ∗ ≠ inl ∗ = s'(v ∗)`; morphism iff `v` maps complement to complement | false as written | R03 |
| Layer 2 Check 2 | `I` = all maps of sets, `∗ ⊔ ∗ ⟶ ∗` | rlp = bijections, llp = all; in `𝟙 ≫ f` the right factor `f` not bijective; `f ≫ 𝟙` works | false as written | R04 |
| §2.1.3 route | sets, `I = {∅ ⟶ ℕ}`, κ = ℵ₀ | squares to `f : A ⟶ B` = `Hom(ℕ, B)`; `𝟙_ℕ` factors through no finite subset | route sentence false | R05 |
| §3.3.2, §4.1.2 against the revised Part AccessibleLimits | §6.1.1, §7.1.2, §7.1.3, §3.2.2 at this head | §6.1.1 still gives accessibility of (co)algebras for accessible (co)pointed endofunctors, cardinal-free; §7.1.3 complete ⟺ cocomplete, now with its own route; §3.2.2 unchanged in statement | citations hold | none (C04) |

The rows for the untouched statements stand as in the previous review, of `638a8c1`.

- Change since `638a8c1`: none in the folder; the base (Part AccessibleLimits) was revised. Changes of this pull request outside the folder: the family index only (five lines, this Part's entry).
- Cross-roadmap citations resolved again at this head: 11 sections of Part AccessibleLimits (§3.1.1, §3.2.1, §3.2.2, §5.1.2, §5.1.3, §5.2.1, §5.2.2, §6.1.1, §7.1.1, §7.1.2, §7.1.3), all present with the cited subject; the section that Part dropped (§6.1.2) is not cited here.
- Source locators read again: HTT Prop. A.1.2.3 (HTT line 36645), Riehl Lemma 3.10 and Rem. 3.11 (Riehl lines 490, 506), HKRS Prop. 3.1.4 and Rem. 3.1.5 (HKRS lines 804, 821); each as R01, C01, C02 describe.
- Library declarations opened at the pin: 8, in `MorphismProperty/LiftingProperty.lean` (`llp_isStableUnderCoproductsOfShape`, the `IsStableUnderCoproducts` instance, `rlp_llp_rlp`, `antitone_rlp`, `antitone_llp`, `pushouts_le_llp_rlp`, `retracts_le_llp_rlp`) and `SmallObject/TransfiniteCompositionLifting.lean` (`transfiniteCompositions_le_llp_rlp`).
- Dependency check: `depcheck: 47 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else; elaborated types as in the previous review (every binder present; the "dropped" `Category` binders are present as `inst`).
- Automatic checks: all passed.
- Title and description read against this head: no sentence contradicted; the folder and the family index are the only files the pull request changes.

Overlap check: read ModelCategories, AccessibleLimits, ReedyCategories (open, same series); nothing shared with them (AccessibleLimits hands weak factorization systems and the small object argument to this Part; the other two cite it). The small object argument for a locally presentable category is also stated by ModelCategories §1.4.1 of the open family in #2269, which this series is declared to replace: left to the human reviewers. Nothing on main states these objects.

Source independence: changed passages only: none changed, no new passage to compare; as in the previous review, 14 passages compared with 6 sources (GKR, HKRS, Rosický, Beke, Riehl, HTT), none shared; largest share GKR, 25 of 38 locators; contents compared with GKR: independent.

Research link: Layer 4 is the lifting theorem of Garner–Kędziorek–Riehl (2020), which repairs the proof of Hess–Kędziorek–Riehl–Shipley (2017) for induced model structures; Layers 3 and 5 are Rosický's accessible weak factorization systems (2017) and the Bourke–Garner recognition theorem (2016). Rests on the sources read.

## Not verifiable

- Hovey, Lemma 4.2.4 (§1.2.1): no legal copy found through the sources service; the statement was checked by direct argument only.
- Garner 2009 and Bourke–Garner 2016 (§5.1.4, §5.2.2): cited by locator only in the README; not read.
- GKR Thm 3.6, condition (ii): the two squares are a diagram that the text extraction does not carry; the README's wording of them (§5.1.4) was not compared with the source.

## Source issues

- **Misprint** in GKR at proof of Lemma 2.11, p. 7: the source says the category of cloven left maps is complete and that of cloven right maps cocomplete; it should be cocomplete and complete respectively, as creation of colimits and limits gives; affects nothing.
- **Misprint** in GKR at Proposition 2.3 (2), p. 5: the source says the left-lifted model structure exists on `C`; it should be on `K`; affects nothing.
- **Misprint** in GKR at proof of Proposition 4.5, p. 18: the source refers to hypothesis (i) of Theorem 2.6; it should be Theorem 3.6; affects nothing.

## For the human reviewers

- **Scope.** The open family in #2269 states the same theorem under the same Lean name (`hasSmallObjectArgument_of_isLocallyPresentable`, its ModelCategories §1.4.1) and has its own family index; the description says this series will supersede it. Which lands is yours.
- **Licence.** Riehl, *Inductive presentations of generalized Reedy categories*, is an unpublished preprint read from the author's own page; HTT was read from the author's PDF.
