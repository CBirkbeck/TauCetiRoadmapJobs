# Review of WeakFactorizationSystems (pull request #4659 at 638a8c1)
Folder: `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/`
**Verdict:** needs changes

**Summary.** Needs changes: the headline theorems and their Lean statements are sound and every GKR, HKRS, Rosický, Beke and HTT A.1.2.5 locator checks, but five sentences must change. Target §1.1.1 is already in the pinned Mathlib clause by clause; the distributive law of §5.1.1 is written in the wrong direction; a proof route (§2.1.3) and two Checks (Layer 2, §3.3) assert something false. There are five small corrections and one format note, none blocking, and two points are left for a human (the overlap with the open family in #2269, and an unpublished source).

## R01 (P2) — Every clause of §1.1.1 is already a declaration of the pinned Mathlib, and the cited proposition of HTT states something else

An implementer asked to "prove" §1.1.1 has nothing to prove, and the three downstream Parts that cite §1.1.1 cite a restatement of the library. At the pin, in `Mathlib/CategoryTheory/MorphismProperty/LiftingProperty.lean` and `Mathlib/CategoryTheory/SmallObject/TransfiniteCompositionLifting.lean`:

| clause of §1.1.1 | Mathlib at the pin |
|---|---|
| `W.llp` stable under small coproducts | `llp_isStableUnderCoproductsOfShape`, instance `IsStableUnderCoproducts.{w} T.llp` |
| `I.rlp.llp` contains coproducts, pushouts, retracts of maps of `I` | `coproducts_le_llp_rlp`, `pushouts_le_llp_rlp`, `retracts_le_llp_rlp` |
| … and transfinite composites | `transfiniteCompositions_le_llp_rlp` |
| `I.rlp.llp.rlp = I.rlp` | `rlp_llp_rlp` (the target's own *Needs:* line names it) |
| `I ≤ J.rlp.llp → I.rlp.llp ≤ J.rlp.llp` | `antitone_llp (by simpa [rlp_llp_rlp] using antitone_rlp h)` elaborates |

I elaborated the first, fourth and fifth rows against the pin; all close as shown. The parenthesis "the parts not in Mathlib" therefore covers nothing. Separately, HTT Prop. A.1.2.3 says that a weakly saturated class contains the isomorphisms and is closed under composition (HTT line 36645); it does not state any clause of §1.1.1. The stability of `(⊥A)⊥` is the unnumbered sentence before Prop. A.1.2.5.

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

Riehl's Lemma 3.10 (in her §3) is the equivalence of the three Leibniz conditions for a two-variable adjunction and three given weak factorization systems. The reduction to generators that §1.2.1 states is her Remark 3.11 (with Prop. 2.4). Cite "Riehl, Lemma 3.10 and Rem. 3.11".

## C02 — The small-category form of §5.2.2 is HKRS Remark 3.1.5, not Prop. 3.1.4

HKRS Prop. 3.1.4 is stated for a set of arrows `J`; the extension to a small category of arrows, with lifts natural in its morphisms, is Remark 3.1.5 (HKRS lines 804 and 821). Add the remark to the locator.

## C03 — The module docstring of `Suggested.lean` does not say that the third headline is left out, or why

The README lists three headline theorems; the file states "the roadmap's headline theorems of Layers 2–4" and is silent on the third (accessible exactly when it underlies an accessible algebraic weak factorization system, §5.2.3). Mathlib at the pin has no algebraic weak factorization system and no coalgebras for a copointed endofunctor, so the statement would need the definition of §5.1.1. Add one sentence naming the headline and the missing carrier.

## C04 — The supplier contract for Part AccessibleLimits does not match the *Needs:* lines

§3.3.2 and §4.1.2 need Part AccessibleLimits §7.1.3 (an accessible category is complete exactly when cocomplete), which the contract (lines 439–442) does not list. Conversely the contract lists §5.2.1 and §5.2.2, which no *Needs:* line or proof route uses (they are reached only through §6.1.1). Add §7.1.3; drop or justify §5.2.1 and §5.2.2.

## C05 — §2.1.4 and §4.2.4 leave their ambient hypothesis to the section heading

§2.1.4 does not say that the category is locally presentable, and §4.2.4 does not say that `C` is (it speaks of "the right-lifted system on `C`", which exists by §4.2.3 only under that hypothesis). Since each labelled statement is cited alone as one target, add the three words to each.

## N01 — Locators and references

§1.1.2, §2.1.2, §3.2.3 and §4.2.4 carry no locator (each is a short consequence; "(standard)" or a pointer would do). "Rosický–Tholen" in §3.1.2 has no entry under References (GKR attributes Lemma 3.1 to their Theorem 2.4).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, lifting classes Check | Set, `I={∅→∗}`, `I={∗⊔∗→∗}` | rlp = surjections / injections; llp = injections / surjections (lift `h(f a)=u a` well defined) | true | none |
| Conventions, WFS Check | (inj,surj), (surj,inj), (bij,all), (inj,inj) on Set | first three factor and lift; `∗⊔∗→∗` has no inj∘inj factorization | true | none |
| Conventions, factorization Check | `X→X⊔Y→Y` | `s(y)=inl x` if `y=f x`, else `inr y`; exists iff `f` injective | true | none |
| Conventions, lifting directions Check | Grp→Set forgetful; free functor, `1→ℤ` | right class surjective homs; `V(A⊂B)=F(A)→F(A)∗F(B∖A)` | true | none |
| §1.1.1 | each clause against the pin | all five rows close from Mathlib (table in R01) | duplicate | R01 |
| §1.1.2 | adjunction transposition | `F i ⧄ p ⟺ i ⧄ G p`; not at the pin (searched `rlp`/`inverseImage`/`map`) | true, new | none |
| §1.1.3 | `Over X`, retract argument | `f` with llp against created `R` is a retract of its left factor over `X` | true | none |
| §1.2.1 and Checks | Set, generators `∅→∗`, `∗⊔∗→∗` | `∅→∗ □ ∅→∗ = ∅→∗`; `∅→∗ □ 2→1 = 2→1`; inj □ surj surjective | true | C01 |
| §2.1.1 / `hasSmallObjectArgument_of_isLocallyPresentable` | fields of `IsCardinalForSmallObjectArgument`; `infer_instance`, `simp`, `exact?` | `LocallySmall.{w}` comes from `HasCardinalFilteredGenerator`; no tactic closes it | true, not padding | none |
| §2.1.3 route | Set, `I={∅→ℕ}`, κ=ℵ₀ | squares = `Hom(ℕ,B)`, not finitary | route sentence false | R05 |
| §2.1.4 | HTT A.1.2.5 (2) | hypothesis "each `C_i`, `D_i` κ-compact", conclusion κ-filtered colimits: same | true | C05 |
| Layer 2 Check 1 | Set, `I={∅→∗}` | one step `X⊔Y`; (inj, surj) | true | none |
| Layer 2 Check 2 | `I` = all maps of Set | rlp = bijections, llp = all; `𝟙≫f` has `p=f` not bijective; `f≫𝟙` works | false as written | R04 |
| §3.2.1 / `IsAccessibleWFS` | drop the WFS conjunct; `I=∅` | `FunctorialFactorizationData ⊤ ⊤` always exists, so the conjunct is needed; `I=∅`: `Z=dom`, accessible | intended object | none |
| §3.2.2 / `isAccessibleWFS_of_isSmall` | `simp [IsAccessibleWFS]`, `exact?` | goal left: local presentability ∧ WFS ∧ accessible `Z` | true, not padding | none |
| §3.3.1 | unfold coalgebra for `ε=(𝟙,p_f)`, algebra for `η=(i_f,𝟙)` | `f≫s=i_f`, `s≫p_f=𝟙`; `i_g≫r=𝟙`, `r≫g=p_g` | matches GKR (2.9) | none |
| §3.3 Check 1 | `∅→∗` to `𝟙_∗` | `inr ∗ ≠ inl ∗`: square not a coalgebra map | false as written | R03 |
| §3.3 Check 2 | `f=𝟙≫f` | `s` inverse of `f`; `r=𝟙` | true | none |
| §3.3.3 | Set, injections | `(𝟙,g)` is a pullback square when `g` injective | consistent with R03's description | none |
| §4.1.1 | adjunction | `L.inverseImage V = (R.map G).llp`, an llp class | true | none |
| §4.2.3 / `isAccessibleWFS_leftLifted`, `_rightLifted` | `simp_all [IsAccessibleWFS]`; `K` = point | goal left: WFS ∧ accessible `Z`; same `w` for `C` and `K`; equals GKR Thm 2.6 | true, not padding | none |
| §4.2.4 and Check | Set→Grp | `(I.map F).rlp = I.rlp.inverseImage U`; `F(∅→∗)=1→ℤ` | true | C05 |
| §5.1.1 | types of `δ_f`, `μ_f` | `(δ_f,μ_f): i_{p_f} ⟶ p_{i_f}` | direction reversed | R02 |
| §5.2.3 | route via dense `J ⊂ Clov(L)` | natural lifts against `J` extend along colimits to all cloven maps; right class `R` | true; Rosický proof of 4.3 | none |
| Layer 5 Check 1 | `ℤ/6`-modules, `V=ℤ/2⊗−` | free ∧ 2-torsion ⟹ 0; `V(ℤ/6)=ℤ/2` summand of `ℤ/6` | true; GKR Ex. 3.14 | none |
| Layer 5 Check 2 | `{1,e}`-sets | `∗` retract of `M` via `∗↦e`; trivial action free only on `∅` | true; GKR Ex. 3.15 | none |

Downstream use: the lifting theorem (GKR Thm 2.6; README headline 2), 6 clauses: accessible WFS on `M` → §3.2.1 / `IsAccessibleWFS`; `K`, `C` locally presentable → Mathlib `IsLocallyPresentable`; left/right adjoint → Mathlib `Functor.IsLeftAdjoint`, `IsRightAdjoint`; lifted classes → Mathlib `inverseImage`, `llp`, `rlp` (Conventions); lifted pair is a WFS → §4.2.2; it is accessible → §4.2.3. Stated in Lean as written; no extra hypothesis appeared.
Downstream use: small object argument and accessibility (headline 1), 4 clauses: small set → Mathlib `IsSmall`; locally presentable → Mathlib; admits the argument → Mathlib `HasSmallObjectArgument`, §2.1.1; generated system accessible → §2.1.3, §3.2.2. Stated in Lean.
Downstream use: accessible ⟺ underlies an accessible algebraic system (headline 3), 3 clauses: accessible WFS → §3.2.1; algebraic WFS → §5.1.1 (no carrier at the pin); accessible algebraic → §5.2.1. Not in Lean; docstring silent (C03).

- Source locators checked against the text: 33 (GKR 25, Rosický 4, HKRS 3 with one corrected, Beke 1, Riehl 1 corrected, HTT 2 of 3 with A.1.2.3 not supporting); printed pages of GKR agree with the README's.
- Library declarations opened at the pin: 19, in `MorphismProperty/LiftingProperty.lean`, `WeakFactorizationSystem.lean`, `Factorization.lean`, `RetractArgument.lean`, `SmallObject/Basic.lean`, `IsCardinalForSmallObjectArgument.lean`, `TransfiniteCompositionLifting.lean`, `Presentable/LocallyPresentable.lean`, `CardinalFilteredPresentation.lean`, `Basic.lean`, `Comma.lean`.
- Cross-roadmap citations resolved: 11 sections of Part AccessibleLimits (§3.1.1, §3.2.1, §3.2.2, §5.1.2, §5.1.3, §5.2.1, §5.2.2, §6.1.1, §7.1.1, §7.1.2, §7.1.3), all present with the cited subject.
- Dependency check: `depcheck: 50 roadmaps, 217 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else. Elaborated types compared with the README: every binder present, nothing lost; no `set_option`, no sorried data.
- One-tactic probe on the four theorems: none closes.
- Changes outside the folder: the family index only.
- Automatic checks: all passed.

Overlap check: read ModelCategories, AccessibleLimits, ReedyCategories (open, same series); nothing shared with them (AccessibleLimits hands weak factorization systems and the small object argument to this Part; the other two cite it). The small object argument for a locally presentable category is also stated by ModelCategories §1.4.1 of the open family in #2269, which this series is declared to replace: left to the human reviewers. Nothing on main states these objects.

Source independence: 14 passages compared with 6 sources (GKR, HKRS, Rosický, Beke, Riehl, HTT), none shared beyond statements the mathematics forces; largest share GKR, 25 of 38 locators; contents compared with GKR: independent (Layers 1–2 have no counterpart; Layer 3 draws on its §2.1, §2.2 and Lemma 3.1; §5.3 merges its §3.2 and §4; the order cloven maps → lifting → algebraic form is forced by the *Needs:* lines of §4.1.2 and §5.3.2).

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
