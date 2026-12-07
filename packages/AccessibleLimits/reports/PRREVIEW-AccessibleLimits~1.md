# Review of AccessibleLimits (pull request #4658 at c68855e)
Folder: `TauCetiRoadmap/ModelCategoryTheory/AccessibleLimits/`
**Verdict:** needs changes

**Summary.** Needs changes: four findings, none of which touches the truth of a numbered target. The README says Mathlib already proves the accessibility of inserters in a file that the pinned Mathlib does not have; the route of §7.1.2 for the left adjoint rests on well-copoweredness of locally presentable categories, which nobody supplies; one Check (free abelian groups) asserts something that is not a theorem of ZFC; and `Suggested.lean` omits most of the README's headline theorems although they are statable at the pins. There are six small corrections and three format notes; two questions of ownership against the earlier ModelCategoryTheory pull request are left to the human reviewers.

## R01 (P2) — The pinned Mathlib has no `CategoryTheory/Inserter/Accessible.lean`, and the pinned Tau Ceti has no pasting or symmetry of categorical pullbacks

An implementer who reads "Scope and ownership" (lines 463–464) concludes that Layer 2 is already in Mathlib and only needs its names matched: "Mathlib's `CategoryTheory/Inserter/Accessible.lean` proves the accessibility of the inserter along the argument of §2.1." The supplier contracts repeat it (line 492, "the accessibility statements of `Accessible.lean`"). At the pin, `Mathlib/CategoryTheory/Inserter/` contains `Basic.lean` and `Limits.lean` only; no file of Mathlib mentioning `Inserter` mentions `IsAccessibleCategory`, and the module docstring of `Inserter/Basic.lean` lists the accessibility of `Inserter F G` under "Future work". So Layer 2 is this roadmap's own work at the pin, and the two sentences are false.

The same paragraph (lines 460–461) credits Tau Ceti with "pasting, symmetry and equivalence invariance of categorical pullbacks". The pinned Tau Ceti has one file on categorical pullbacks, `TauCeti/CategoryTheory/Limits/Shapes/Pullback/Categorical/Equivalence.lean` (`sndEquiv`, `isEquivalence_π₂`): equivalence invariance only. Mathlib's `Categorical/Basic.lean` lists the pasting calculus as a TODO.

Smallest change: delete the paragraph at lines 463–464 and the clause "and the accessibility statements of `Accessible.lean`"; in line 460–461 keep only what `Equivalence.lean` has. No target uses pasting or symmetry, so nothing else moves.

## R02 (P2) — The route of §7.1.2 for the left adjoint needs well-copoweredness of locally presentable categories, which no target, supplier or pinned declaration provides

§7.1.2 proposes, for a colimit-preserving functor between locally presentable categories, "the special adjoint functor theorem through a strong generator, or the dual argument through §7.1.1 and well-copoweredness". The pinned form of the special adjoint functor theorem, `isLeftAdjoint_of_preservesColimits_of_isSeparating` in `Mathlib/CategoryTheory/Adjunction/AdjointFunctorTheorems.lean`, assumes `[WellPowered.{w} Cᵒᵖ]`. Mathlib gives well-poweredness from a detector and pullbacks (`wellPowered_of_isDetecting`, `Generator/Basic.lean`), but nothing in `Presentable/` or in Tau Ceti gives well-*co*poweredness of a locally presentable category; that is a theorem of its own (in Adámek–Rosický, §1.D; I could not open the text to give the number) and it is not a target here. Both alternatives of the route therefore stop at an unowned input, and `isLeftAdjoint_of_preservesColimitsOfSize` in `Suggested.lean` is one of the five stated theorems.

Smallest change, either of: (a) add well-copoweredness of locally presentable categories as a target of Layer 7 with its locator and list it in the *Needs* of §7.1.2; or (b) replace the route by one that avoids it. One such route: let `A` be a small dense subcategory of κ-presentable objects of `C`; for `d` in `D` let `c_d` be the colimit in `C` of the small diagram of pairs `(a, F a ⟶ d)` with `a` in `A`; since `F` preserves that colimit there is a map `F c_d ⟶ d`, and every `F c ⟶ d` factors through it because `c` is the colimit of its canonical diagram over `A`. This is the solution-set condition for `F.op`, and the general adjoint functor theorem (`isRightAdjoint_of_preservesLimits_of_solutionSetCondition`) applies since `Cᵒᵖ` is complete. Its inputs are Mathlib's `Presentable/Dense.lean` and `AdjointFunctorTheorems.lean` only.

## R03 (P2) — The Check that the free abelian groups are not accessibly embedded is not a theorem of ZFC, and its stated reason proves less

In the Conventions (lines 74–75): "the free abelian groups are not accessibly embedded, since ℚ is a filtered colimit of copies of ℤ". The README defines accessibly embedded as closed under κ-filtered colimits *for some* regular κ. The example with ℚ refutes closure under ℵ₀-filtered colimits only.

For large κ the claim depends on set theory. Let κ be regular and `G` a κ-filtered colimit of free abelian groups `A_i`. A subgroup `H ≤ G` with fewer than κ elements lifts to a subgroup `H'` of some `A_j`; the fewer than κ elements of the kernel of `H' ⟶ G` are all killed by one transition map `A_j ⟶ A_k`; the image of `H'` in `A_k` is then isomorphic to `H` and is a subgroup of a free group, so `H` is free. Hence `G` is κ-free. If κ is strongly compact, every κ-free abelian group is free (Eklof–Mekler), so the free abelian groups are closed under κ-filtered colimits and are accessibly embedded in the README's sense. Under V = L the Check's claim holds. So the sentence cannot be proved as it stands.

Smallest change: say what the example shows, "the free abelian groups are not closed under filtered colimits, since ℚ is a filtered colimit of copies of ℤ", and drop "not accessibly embedded"; or replace the example by one that fails for every κ.

## R04 (P2) — `Suggested.lean` states the cardinal-free forms of three of the README's headline theorems and omits the others, all of which are statable at the pins

The README's headline list has: the ranked forms for equifier and inserter with detection of κ-presentable objects (§1.2.4, §2.1.4) and for the pseudopullback (§3.1.1); coalgebras and algebras for accessible copointed/pointed endofunctors and (co)monads (§5.2); the preimage theorem (§6.2.1); completeness and the adjoint functor theorems (§7.1). The Lean file states `IsAccessibleCategory` for equifier, inserter and pseudopullback, completeness, and one direction of one adjoint functor theorem. Its docstring says it "states some of its theorems" and names no headline as not statable. The ranked statements are what the Summary says the roadmap is for ("with an explicit rank and with the presentable objects detected on underlying objects"), and no Lean statement mentions a cardinal.

I elaborated the following against the pinned Mathlib, each with `sorry` as the only warning, so each is statable now:

```lean
theorem coalg {C : Type u} [Category.{v} C] [IsAccessibleCategory.{w} C] (G : Comonad C)
    [G.toFunctor.IsAccessible.{w}] : IsAccessibleCategory.{w} G.Coalgebra
theorem ranked {K : Type u} [Category.{v} K] {L : Type u'} [Category.{v'} L] (F G : K ⥤ L)
    (κ l : Cardinal.{w}) [Fact κ.IsRegular] (hl : Cardinal.aleph0 ≤ l) (hlκ : l < κ)
    [IsCardinalAccessibleCategory K κ] [IsCardinalAccessibleCategory L κ]
    [HasColimitsOfShape l.ord.ToType K] [HasColimitsOfShape l.ord.ToType L]
    [F.IsCardinalAccessible κ] [G.IsCardinalAccessible κ]
    [PreservesColimitsOfShape l.ord.ToType F] [PreservesColimitsOfShape l.ord.ToType G]
    [F.PreservesCardinalPresentable κ] :
    IsCardinalAccessibleCategory (Inserter F G) κ ∧
      ∀ X : Inserter F G, IsCardinalPresentable X κ ↔ IsCardinalPresentable X.obj κ
```

and likewise `IsAccessibleCategory.{w} T.Algebra` for `T : Monad C` with `T.toFunctor` accessible; the preimage theorem with `P.inverseImage F`, `[P.IsClosedUnderIsomorphisms]`, `[IsAccessibleCategory.{w} P.FullSubcategory]` and closure under κ-filtered colimits written with `P.IsClosedUnderColimitsOfShape`; and `F.IsRightAdjoint ↔ F.IsAccessible.{w} ∧ Nonempty (PreservesLimitsOfSize.{w, w} F)`.

Smallest change: add these statements (the ranked form also for the equifier and the pseudopullback; the copointed and pointed cases use the structure already declared), and name in the module docstring the headline that needs a carrier the file does not have: the equivalence of §3.2.2, which needs the strict pullback of two functors as a category.

## C01 — §2.1.1 lists the hypotheses it uses and leaves out that `F` preserves κ-filtered colimits; without it the statement fails

§2.1.1 reads "if `G` preserves κ-filtered colimits and `F X` is κ-presentable, then `(X, ψ)` is κ-presentable". Under the standing hypothesis of the Conventions this is true, but its neighbours say "under `(κ, λ)`" when they mean it and Positselski's proof remarks that the λ-assumptions are not needed, so the item reads as a list of exactly what is used. With `F` arbitrary it is false: for `K = L` sets, `F = (−)^ℕ`, `G = 𝟭`, κ = ℵ₀, the object `(1, 𝟙)` has `1` and `F 1 = 1` finitely presentable, yet it is not finitely presentable among sets with one ω-ary operation `α`. Take `A_n` presented by generators `x_0, x_1, …` with relations `x_0 = … = x_n` and `α(x_0, x_1, …) = x_0`; no `A_n` has an element `a` with `α(a, a, …) = a` (normal forms), while the colimit of the chain `A_0 ⟶ A_1 ⟶ …` has one, the common class of the `x_i`. Add "`K` and `L` have κ-filtered colimits and `F`, `G` preserve them" to the sentence (Pos, §4, p. 9 has it as a standing assumption).

## C02 — The route of §6.1.1 covers accessible categories only once §1.1.2 says that a λ-accessible category has colimits of λ-indexed chains

§6.1.1 is stated for accessible categories and so are the three Lean theorems, but §1.1.2 gives the chain hypothesis for locally presentable categories only ("a locally presentable category has colimits of λ-indexed chains"), and §6.1.1 ends with "for locally presentable categories the hypotheses of chains are automatic", a clause about hypotheses that the cardinal-free statement does not have. The missing step is short and is how Positselski's Cor. 9.2 (p. 28) argues: for regular λ the ordinal λ is λ-directed, so a λ-accessible category has colimits of λ-indexed chains and λ-accessible functors preserve them; then take κ sharply above λ by uniformization. Add that sentence to §1.1.2 and drop or reword the final clause of §6.1.1.

## C03 — The second Check of §1.2 cites §5.2.1 for an equifier whose source functor is an identity; in §5.2.1 that is the inserter, not the equifier

"The hypothesis on `F` cannot be moved to `G`: the statement is used in §5.2.1 with `F` an identity functor and `G` arbitrary." In §5.2.1 the inserter is that of `(𝟭, T)`; the equifiers there are between functors out of the inserter and their source is the forgetful functor (the README's own route says so). The sentence also shows a use, not a necessity. Point it at §2.1.4 and §5.2.1 for the inserter, or cite Positselski's Rem. 9.3 for the asymmetry, which the Conventions already do.

## C04 — §7.1.3 lists §7.1.2 as a need, the layer's dependency lines say it uses Layer 6, and neither fits

"How to read the build" says Layer 7 is independent of Layers 1–6 "except for §7.1.3", and the layer's Dependencies say "§7.1.3 uses Layer 6 through §7.1.2 only"; but §7.1.2 needs only §7.1.1 and Mathlib, and §7.1.3 lists §7.1.1 and §7.1.2. Moreover §7.1.2 is about functors between locally presentable categories, and in the direction "complete implies cocomplete" the category is not yet known to be locally presentable. The usual argument uses instead the restricted Yoneda embedding into presheaves on the κ-presentable objects, Mathlib's `SolutionSetCondition.of_isCardinalAccessible` and the general adjoint functor theorem. Give §7.1.3 a route and a *Needs* line that match, and make the two dependency sentences agree with it. "Downstream consumers" also omits §7.1.3, which Part WeakFactorizationSystems and Part ModelCategories cite at their heads.

## C05 — Three definitions carry one name in the README and another in `Suggested.lean`

`Equifier φ ψ` (§1.2.1) is `equifier`; `Functor.IsIsofibration P` (§3.2.1) is `IsIsofibration` in the roadmap namespace; `PointedEndofunctor.Algebra R η` (§5.1.2) is `PointedEndofunctorAlgebra`; `CopointedEndofunctor.Coalgebra L ε` is declared nowhere. A reader cannot match the prose to the formal statement by name. Use one name for each, or write the undeclared one in prose as a proposed name.

## C06 — In the route of §5.2.2 the source functor of the unit law is the forgetful functor, not its composite with `T`

"the joint equifier whose source functors are the forgetful functor composed with `T` and with `T ⋙ T`": the unit law compares `η_X ≫ a` with `𝟙_X`, two transformations from the forgetful functor `U` to itself; associativity has source `U ⋙ T ⋙ T`. The hypothesis needed is unchanged. Correct the sentence.

## N01 — `IsIsofibration` and `PointedEndofunctorAlgebra` are used by no statement of `Suggested.lean`; they earn their place once the statements of R04 that need them are added.

## N02 — Joyal–Street is listed as "cited by locator only" with no locator; the article is open on Numdam, and the statement used in §3.2.2 is its Theorem 1.

## N03 — The second Check of §4.1 (a countable discrete `C`, finitely presentable) is at κ = ℵ₀, which `(κ, λ)` excludes; a discrete `C` with ℵ₁ objects at κ = ℵ₁ tests the bound inside the hypothesis.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, sets | `X×X`, `X^ℕ`, κ = ℵ₀, ℵ₁ | finite×finite finite; `2^ℕ` uncountable so `(−)^ℕ` fails ℵ₁-presentables; `X^ℕ` commutes with ℵ₁-filtered, not sequential colimits | true | none |
| Conventions, subcategories | torsion-free, free abelian groups | torsion-free closed under filtered colimits; free: ℚ = colim ℤ kills ℵ₀ only; κ strongly compact gives closure | Check not provable | R03 |
| Conventions, pseudopullback | walking isomorphism, same and different objects | strict: point / empty; pseudo: point / point | true | none |
| 1.1.1 | Pos Prop. 1.2 p. 6 | hypotheses and four conclusions agree | supported | none |
| 1.1.3 + Check | Pos Prop. 2.1 p. 7; countable product of sets, κ = ℵ₀ | Hom out of (1)ₙ is `∏ Yₙ`, not finitary | true | none |
| 1.2.2–1.2.5 | Pos Thm 3.1, Prop. 3.2, Rem. 3.3, pp. 7–9; sets with endomorphism | equifier of (endo, id) = identity-endomorphism sets; `F X = colim F Xᵢ` gives closure | supported | C03 on the second Check |
| 2.1.1 | `(−)^ℕ`, `𝟭`, κ = ℵ₀, object `(1, 𝟙)` | Hom into `A_n` empty for all n, Hom into colimit nonempty | false without `F` preserving κ-filtered colimits; true under standing hypothesis | C01 |
| 2.1.2–2.1.5 + Checks | Pos Lemma 4.5 (pp. 10–13), Props 4.3, 4.4 (10, 13–16), Thm 4.1 p. 9, Rem. 4.6 p. 17; `(ℕ, succ)` | free ℕ-set on one generator, finitely presented, ℕ infinite | supported | none |
| 3.1.1, 3.1.2 | Pos Cor. 5.1 p. 17, Rem. 5.2 pp. 18–19 | inserter on `A×C ⟶ B×B`, equifier sources `F a`, `G c`: both need presentables preserved | supported | none |
| 3.2.1, 3.2.2 + Checks | identity; point ⟶ walking iso; groups ⟶ sets; Joyal–Street Thm 1 | lift exists / fails / exists; comparison empty ⟶ point not an equivalence | true | N02 |
| 4.1.1 + Checks | Pos Thm 6.1 p. 19; walking arrow; countable discrete | Mathlib `Arrow` instance needs no chains; constant point functor not finitary | supported | N03 |
| 5.1.1–5.1.3 | Mathlib `Inserter` has `hom : F.obj obj ⟶ G.obj obj`; GKR Lemma 2.11 p. 7 | algebras = `Inserter T 𝟭`, coalgebras = `Inserter 𝟭 T` | direction right | none |
| 5.2.1, 5.2.2 + Checks | `(−)×A`, list monad, κ = ℵ₁ | equifier sources `U`, `U⋙T⋙T`; countably presented monoid = countable | true | C06 |
| 6.1.1 | category ω (accessible, no ω-chain colimit) | λ = ℵ₁ chains in ω are eventually constant; in general λ := rank works | true; route incomplete for accessible | C02 |
| 6.1.2 | Pos Thms 8.1–8.3 pp. 24–26 | oplax: no presentable-preservation; lax, pseudo: with it | supported | none |
| 6.2.1, 6.2.2 + Checks | HTT Cor. A.2.6.7; bijections in arrows of sets; indiscrete `M`, one-object `P` | `f` mono iff diagonal surjective; non-replete preimage is an arbitrary full subcategory | true | R04 (absent from Lean) |
| 7.1.1 | fields; empty and terminal category | fields: no initial object, accessible | true; not by `infer_instance` | none |
| 7.1.2 | Ab ⟶ Grp; power set to `Setᵒᵖ`; pinned SAFT | SAFT needs `WellPowered Cᵒᵖ`, not provided | true; route unowned | R02 |
| 7.1.3, 7.1.4 | Mathlib presheaf instance needs `HasPullbacks` | 7.1.4 follows from 7.1.1 + Mathlib; 7.1.3 route absent | true | C04 |
| `isAccessibleCategory_equifier` | `F = 𝟭`, `G = X ⊔ X` on nonempty sets | equifier empty; empty category is accessible in Mathlib's sense | true | none |
| `isAccessibleCategory_inserter`, `_categoricalPullback` | `infer_instance` probe | fails to synthesize | not padding | none |
| `IsIsofibration` | README §3.2.1 | same quantifiers; `i = P.mapIso j ≪≫ eqToIso h` | agrees | C05 |

- Source locators checked against the text: 18 in Positselski (arXiv v3), 2 in GKR (arXiv v1), 2 in HTT, 1 in Joyal–Street; all agree.
- Library declarations opened at the pin: about 25 in Mathlib (`Presentable/`, `Inserter/`, `Adjunction/AdjointFunctorTheorems.lean`, `Limits/Shapes/Pullback/Categorical/Basic.lean`, `Monad/Limits.lean`, `Generator/Basic.lean`), 2 in Tau Ceti; one cited file absent (R01).
- Cross-roadmap citations resolved: Part WeakFactorizationSystems and Part ModelCategories §4.1 at the heads of their pull requests (#4659, #4660); no supplier citation.
- Dependency check: `depcheck: 50 roadmaps, 217 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: five `sorry` warnings, nothing else. `#check`-level comparison of the eight elaborated signatures with the README: no hypothesis lost (the flagged `[Category]` binders are present as instance arguments).
- One-tactic probe (`infer_instance`) on the five theorems: none closes.
- Downstream use: coalgebras for an accessible copointed endofunctor on a locally presentable category are locally presentable with left adjoint isofibration forgetful functor (GKR Lemma 2.11, consumed by Part WeakFactorizationSystems), 6 clauses: category → §5.1.2; accessible → §5.2.1, §6.1.1; cocomplete → §5.1.3; locally presentable → Mathlib `IsCardinalLocallyPresentable`; left adjoint → §7.1.2 (R02); isofibration → §5.1.3.
- Downstream use: preimage theorem §6.2.1 (consumed by Part ModelCategories), 5 clauses: accessible functor → Mathlib `Functor.IsAccessible`; replete → `IsClosedUnderIsomorphisms`; accessible subcategory → `FullSubcategory` + `IsAccessibleCategory`; accessibly embedded → `IsClosedUnderColimitsOfShape`; preimage → `ObjectProperty.inverseImage`. Elaborates in a probe copy; absent from `Suggested.lean` (R04).

Overlap check: read WeakFactorizationSystems (#4659), ModelCategories (#4660) and the ModelCategories of the earlier family (#2269); preimages and intersections of accessible subcategories are stated both here (§6.2) and in #2269 ModelCategories §5.4 (presentable ambient category only): owner AccessibleLimits, which is in the merge order and has the general statement; nothing else shared.

Source independence: 23 passages compared with 4 sources, none shared; largest share Pos, 18 of 27 locators; contents compared with Pos: Layers 1, 2, 3.1, 4 and §6.1.2 correspond to its §§1–3, 4, 5, 6, 8 in the same order, the order of Layers 3 and 4 after 1 and 2 being forced by their *Needs* lines, while §3.2 and Layers 5–7 have no counterpart: independent. Adámek–Rosický and Makkai–Paré could not be read.

Research link: The ranked limit theorems are Positselski (2023), refining the Makkai–Paré limit theorem (1989); §3.2, §5 and §7.1 are the inputs of Garner–Kędziorek–Riehl (2020) on lifting accessible model structures; §6.2 is the classical form of HTT A.2.6. Rests on the README's references and the texts read.

## Not verifiable

- Adámek–Rosický, Cor. 1.28, Thm 1.66, Cor. 2.47, Rem. 2.50, Thm 2.78: no legal copy found; the five locators were not checked against the text.
- Makkai–Paré, Thm 5.1.6: no legal copy found (the publisher's page refused access); GKR's proof of Lemma 2.11 quotes the same theorem number for the same statement.
- Ownership against the board's packages: the index of packages under review was empty.

## Source issues

- **Misprint** in Pos at proof of Prop. 1.2, p. 6: the source says the hypothesis concerns morphisms from κ-presentable objects into K, and that the morphism v factorizes; it should be morphisms into E, and the morphism w; affects nothing.
- **Misprint** in Pos at proof of Cor. 5.1, p. 18: the source says the inserter category is κ-presentable; it should be κ-accessible; affects nothing.
- **Misprint** in Pos at Rem. 5.2, p. 18: the source says the functors F and G preserve the colimits and presentable objects; it should be the functors P and Q of the remark; affects nothing.

## For the human reviewers

- **Scope / ownership.** Pull request #2269 (another author) also adds `TauCetiRoadmap/ModelCategoryTheory/README.md` and states preimages and intersections of accessible subcategories (its ModelCategories §5.4). This description says the series "will eventually supersede #2269"; which lands is yours to decide.
- **Not tested.** Adámek–Rosický (5 of 27 locators) and Makkai–Paré (1) could not be read; wording and locators were not compared with them.
- **Licence.** HTT was read from its author's page (version of 9 April 2017), as the README cites it.
