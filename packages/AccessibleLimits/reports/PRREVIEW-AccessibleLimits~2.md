# Review of AccessibleLimits (pull request #4658 at 3dc8034)
Folder: `TauCetiRoadmap/ModelCategoryTheory/AccessibleLimits/`
**Verdict:** needs changes

**Summary.** Needs changes, for one finding: the two Lean statements of the preimage theorem (§6.2.1) lose the hypothesis that the subcategory is accessibly embedded when they are elaborated, so they assert more than the README or any cited source proves. All four findings and all nine lesser remarks of the previous review are repaired at this head, and the README's mathematics checked out everywhere I could compute or read it. There are four small corrections and one format note, none blocking; the relation to the earlier ModelCategoryTheory pull request is again left to the human reviewers.

## R01 (P2) — Both Lean statements of the preimage theorem drop "accessibly embedded": the cardinal `κ` and the closure instance are section variables that neither statement mentions

An implementer who takes `isAccessibleCategory_inverseImage` and `exists_isClosedUnderCardinalFilteredColimits_inverseImage` as the acceptance test for §6.2.1 is asked to prove a different theorem. The section `Preimage` of `Suggested.lean` declares `(κ : Cardinal.{w}) [Fact κ.IsRegular] [P.IsClosedUnderCardinalFilteredColimits κ]` as variables (line 246), but neither statement mentions `κ`, so Lean includes neither `κ` nor the instance that depends on it. `#check @isAccessibleCategory_inverseImage` at the pins prints binders ending with `(P : ObjectProperty M) [P.IsClosedUnderIsomorphisms] [IsAccessibleCategory P.FullSubcategory]` and then the conclusion; the second theorem is the same. No closure hypothesis on `P` remains.

As elaborated, the second statement with `F = 𝟭` says that every replete full subcategory of an accessible category that is itself an accessible category is closed under `μ`-filtered colimits for some `μ`: that is the hypothesis §6.2.1 assumes, turned into a conclusion. The route of §6.2.1 needs it (the inclusion of `P` must be an accessible functor before §6.1.1 applies), and Adámek–Rosický's remark and HTT, Cor. A.2.6.7 both assume it. I did not construct a counterexample to the stronger statements; they are simply not what the README states or what its sources support.

Smallest change: carry the binders in each signature. The following elaborates at the pins with `sorry` as the only warning, and `#check` shows `κ` and the closure instance among its binders:

```lean
theorem isAccessibleCategory_inverseImage (κ : Cardinal.{w}) [Fact κ.IsRegular]
    [P.IsClosedUnderCardinalFilteredColimits κ] :
    IsAccessibleCategory.{w} (P.inverseImage F).FullSubcategory := by
  sorry
```

and likewise for the second theorem (or merge the two into one conjunction).

## C01 — `Functor.isIsofibration_ι` holds by unfolding the definition

The statement that the inclusion of a replete full subcategory is an isofibration closes in two lines (`intro a b i; exact ⟨⟨b, P.prop_of_iso i a.property⟩, P.isoMk i, rfl, by ext; simp⟩` elaborates at the pins), so as a target it asks an implementer for nothing. It is the one statement that uses `Functor.IsIsofibration`, and it is the instance §6.2.1 uses; if it is kept as a sanity check on the definition, its docstring could say so.

## C02 — The left-adjoint half of §7.1.2 assumes the target is locally presentable, and the README's own route does not use it

The route for "preserves colimits implies left adjoint" builds `c_d` in `C` from a dense small subcategory of `C` and uses of `D` only that the diagram of pairs `(a, F a ⟶ d)` is small, that is, that `D` is locally small. The Check of §7.1 then says of the contravariant power set functor into `Setᵒᵖ` that "§7.1.2 does not apply to it", although the route proves exactly that case. Either state the left-adjoint half (README and `isLeftAdjoint_iff_preservesColimitsOfSize`) for `C` locally presentable and `D` locally small, or keep the statement and reword the Check to say that the stated form does not cover it while its proof does.

## C03 — "Downstream consumers" omits Part EnrichedCategories and one section Part ModelCategories uses

At the heads of the stacked pull requests, Part EnrichedCategories cites `Part AccessibleLimits §5.2.2` (its §7.2.2 and one further place), and the supplier contracts of Part ModelCategories list §6.2.2 beside §6.2.1. The paragraph names neither. Add "Part EnrichedCategories uses §5.2.2" and §6.2.2 to the list for Part ModelCategories.

## C04 — The locator of §1.1.2 points at a proof that does not contain the argument

§1.1.2 cites "(Pos, proof of Cor. 9.2, p. 28)" for the fact that a λ-indexed chain is a λ-filtered diagram when λ is regular. The proof of Cor. 9.2 is one sentence referring to Thm 9.1 (Pos line 1213); the fact is used there silently, when a λ-accessible category is taken to have colimits of λ-indexed chains. The statement of §1.1.2 is true and its route is complete as the README gives it. Write "implicit in the deduction of Cor. 9.2 from Thm 9.1, p. 28", or drop the locator and let the route stand.

## N01 — The Example of Layer 7 says the category of small categories is locally ℵ₁-presentable "by §5.2.2"; §5.2.2 gives ℵ₁-accessibility and the presentable objects, and cocompleteness comes from §5.1.3 with §7.1.3. Cite those too.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, sets | `X×X`, `X^ℕ`; κ = ℵ₀, ℵ₁ | finite×finite finite; `2^ℕ` uncountable; `X^ℕ` commutes with ℵ₁-filtered, not sequential colimits | true | none |
| Conventions, subcategories | torsion-free groups; finite sets | ℵ₁-filtered colimit of finite sets: countably many distinct points lift to one stage, so finite; ℕ = union of finite subsets | true (previous R03 repaired) | none |
| Conventions, pseudopullback | point into walking isomorphism, same / different objects | strict: point / empty; pseudo: point / point | true | none |
| 1.1.1 | Pos Prop. 1.2, p. 6 (line 222) | K κ-accessible, S ⊂ κ-presentables; four conclusions agree | supported | none |
| 1.1.2 | λ regular, ordinal λ | subset of size < λ bounded in λ, so λ-directed; Pos proof of Cor. 9.2 is one line | true; locator loose | C04 |
| 1.1.3 + Check | Pos Prop. 2.1, p. 7; countable power of sets, κ = ℵ₀ | Hom out of (1)ₙ is `∏ Yₙ`, not finitary | supported | none |
| 1.2.2 | X = colim Xᵢ preserved by F | `F ιᵢ` jointly epi, `φ` and `ψ` agree after each | true | none |
| 1.2.3–1.2.5 + Checks | Pos Prop. 3.2 (pp. 7–8), Thm 3.1 (p. 7), Rem. 3.3 (pp. 8–9); sets with endomorphism | L κ-accessible, F preserves presentables, G not; equifier (endo, id) = identity-endomorphism sets | supported | none |
| 2.1.1 | Pos Prop. 4.2, pp. 9–10 | now assumes K, L have and F, G preserve κ-filtered colimits (previous C01) | supported | none |
| 2.1.2–2.1.5 + Checks | Pos Lemma 4.5 (p. 10), Props 4.3, 4.4 (p. 10), Thm 4.1 (p. 9), Rem. 4.6 (p. 17); `(ℕ, succ)` | free on one generator, finitely presented, ℕ infinite; comma = inserter on a product | supported | none |
| 3.1.1, 3.1.2 | Pos Cor. 5.1 (p. 17), Rem. 5.2 (pp. 18–19) | both functors preserve presentables; quadruples then joint equifier of two pairs | supported | none |
| 3.2.1, 3.2.2 + Checks | Joyal–Street Thm 1 (p. 154); `Inserter.proj`, `π₁`; point into walking isomorphism | lift `(Y, F(i⁻¹) ≫ φ ≫ G(i))`; `(a', c, F(i)⁻¹ ≫ θ)`; comparison empty ⟶ point | true; JS states "iff" | none |
| `Functor.IsIsofibration`, `isIsofibration_ι` | two-line term at the pins | elaborates without error | definition agrees with §3.2.1; theorem by unfolding | C01 |
| 4.1.1 + Checks | Pos Thm 6.1, p. 19; walking arrow; discrete ℵ₁, κ = ℵ₁ | constant point = ℵ₁-directed union of countably supported subfamilies, identity does not factor | supported | none |
| 5.1.1–5.1.3 | Mathlib `Inserter.hom : F.obj obj ⟶ G.obj obj`; GKR proof of Lemma 2.11, p. 7 | algebras `Inserter T 𝟭`, coalgebras `Inserter 𝟭 T`; GKR: isofibrations, creation of (co)limits | supported | none |
| 5.2.1, 5.2.2 + Checks | counit, coassociativity, unit, associativity laws; list monad | sources `U`, `U`, `U`, `U ⋙ T ⋙ T`; countable monoid = countably presented | true (previous C06 repaired) | none |
| 6.1.1 | Pos Cor. 9.2, p. 28; Mathlib `uniformization_of_small` | gives κ with categories κ-accessible, functors κ-accessible and preserving presentables; (κ, λ) then holds | supported | none |
| 6.2.1 README | F accessible, P closed under κ-filtered colimits | inclusion of P preserves them, so accessible; preimage closed where F preserves and P is closed | true | none |
| 6.2.1 Lean (two theorems) | `#check` of both at the pins | binders stop at `[IsAccessibleCategory P.FullSubcategory]`; `κ` and closure instance absent | not the README's statement | R01 |
| 6.2.2 + Checks | diagonal into a small product; arrows of sets | intersection = preimage of the product; `f` mono iff diagonal onto | true | none |
| 7.1.1 | fields; `infer_instance` probe | no initial object; probe fails to synthesize | true, not in Mathlib | none |
| 7.1.2 | new route; Ab ⟶ Grp; power set | `F c ⟶ d` factors through `F c_d ⟶ d`; Mathlib general adjoint functor theorem needs `HasLimitsOfSize.{w,w}`, `LocallySmall.{w}` on the source | true; D's hypothesis unused | C02 |
| 7.1.3, 7.1.4 | `SolutionSetCondition.of_isCardinalAccessible`; presheaf instance | needs both categories accessible, functor accessible; presheaf instance needs `HasPullbacks` | routes owned | none |
| Ranked Lean theorems (equifier, inserter, pullback) | `#check` at the pins | `hl`, `hlκ`, chain and presentable-preservation instances all present; conclusions as Pos Thm 3.1, 4.1, Cor. 5.1 | agree with README | none |
| Six (co)algebra Lean theorems | `#check`; `infer_instance` on inserter | `[IsAccessibleCategory C]` retained; probe fails | agree with §6.1.1 | none |

- Source locators checked against the text: 20 in Pos (arXiv v3), 2 in GKR (arXiv v1), 2 in HTT, 1 in Joyal–Street; all agree, one loose (C04).
- Library declarations opened at the pin: 31 in Mathlib (`CategoryTheory/Presentable/`, `Inserter/Basic.lean`, `Inserter/Limits.lean`, `Limits/Shapes/Pullback/Categorical/Basic.lean`, `Adjunction/AdjointFunctorTheorems.lean`, `Adjunction/Opposites.lean`, `Monad/Limits.lean`, `ObjectProperty/IsClosedUnderCardinalFilteredColimits.lean`, `ObjectProperty/Basic.lean`), 2 in Tau Ceti (`CategoricalPullback.sndEquiv`, `isEquivalence_π₂`); all exist as cited. Mathlib has no isofibration, no equifier and no accessibility of `Inserter`.
- Previous review: R01–R04, C01–C06, N02, N03 repaired; N01 settled by `isIsofibration_ι` and the (co)pointed statements. R04's repair introduced R01 above.
- Cross-roadmap citations resolved: this README names Parts WeakFactorizationSystems, ModelCategories, CylinderModelStructures, MonoidalModelCategories, EnrichedHomotopyTheory, BousfieldLocalization as consumers only; 28 citations of this roadmap at their heads all point at sections that exist here; none cites the dropped §6.1.2.
- Dependency check: `depcheck: 47 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder: the family index only (`ModelCategoryTheory/README.md`, `Suggested.lean`, `metadata.toml`).
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 19 `sorry` warnings, nothing else. `#check @name` compared with the README for every theorem: the two preimage theorems lost a hypothesis (R01); no other statement did (the other flagged binders are present as instance arguments).
- One-tactic probe: `infer_instance` fails on `hasLimitsOfSize_of_isLocallyPresentable`, both directions of the adjoint statements, `hasLimitsOfSize_iff_hasColimitsOfSize` and `isAccessibleCategory_inserter`; `isIsofibration_ι` closes in two lines (C01).
- Downstream use: `Clov(L)`, `Clov(R)` locally presentable with adjoint isofibration forgetful functors (GKR Lemma 2.11; Part WeakFactorizationSystems §3.3.2), 6 clauses: category → §5.1.2; accessible → §6.1.1; (co)limits created → §5.1.3; locally presentable → §7.1.3 with Mathlib `IsCardinalLocallyPresentable`; adjoints → §7.1.2; isofibration → §5.1.3.
- Downstream use: preimage theorem §6.2.1 (Parts ModelCategories, EnrichedHomotopyTheory, BousfieldLocalization), 5 clauses: accessible functor → Mathlib `Functor.IsAccessible`; replete → `IsClosedUnderIsomorphisms`; accessible subcategory → `IsAccessibleCategory P.FullSubcategory`; accessibly embedded → `IsClosedUnderCardinalFilteredColimits` (lost in Lean, R01); preimage → `ObjectProperty.inverseImage`. The repaired statement elaborates in a probe copy.

Overlap check: read WeakFactorizationSystems (#4659), ModelCategories (#4660) and the ModelCategories of the earlier family (#2269); preimages and intersections of accessible subcategories are stated both here (§6.2) and in #2269 ModelCategories §5.4 (presentable ambient category only): owner AccessibleLimits, which is in the merge order and has the general statement; nothing else shared.

Source independence: 18 passages compared with 4 sources, none shared; largest share Pos, 20 of 31 locators; contents compared with Pos: Layers 1, 2, §3.1 and Layer 4 correspond to its §§1–3, 4, 5, 6, with Layer 1 merging three of its sections and the order after Layer 1 forced by the *Needs* lines (§2.1.5 on §1.1.3; §3.1.1 and §4.1.1 on §1.2.5 and Layer 2), while §3.2 and Layers 5–7 have no counterpart: independent. Adámek–Rosický and Makkai–Paré could not be read.

Research link: The ranked limit theorems are Positselski (2023), refining the Makkai–Paré limit theorem (1989); §3.2, Layer 5 and §7.1 are the inputs of Garner–Kędziorek–Riehl (2020) on lifting accessible model structures; §6.2 is the classical form of Lurie's HTT A.2.6. Rests on the README's references and the texts read.

## Not verifiable

- Adámek–Rosický, Cor. 1.28, Thm 1.66, Cor. 2.47, Rem. 2.50, Thm 2.78: no legal copy; the five locators were not checked against the text (in particular whether Thm 1.66 contains the left-adjoint half of §7.1.2).
- Makkai–Paré, Thm 5.1.6: no legal copy; GKR's proof of Lemma 2.11 (GKR line 343) quotes the same number for the same statement.
- Whether the Lean statements of R01, without the closure hypothesis, are refutable: no counterexample found.
- Ownership against the board's packages: the index of packages under review was empty.

## Source issues

- **Misprint** in Pos at proof of Prop. 1.2, p. 6: the source says the hypothesis concerns morphisms from κ-presentable objects into K, and that the morphism v factorizes; it should be morphisms into E, and the morphism w; affects nothing.
- **Misprint** in Pos at proof of Cor. 5.1, p. 18: the source says the inserter category is κ-presentable; it should be κ-accessible; affects nothing.
- **Misprint** in Pos at Rem. 5.2, p. 18: the source says the functors F and G preserve the colimits and presentable objects; it should be the functors P and Q of the remark; affects nothing.

## For the human reviewers

- **Scope / ownership.** Pull request #2269 (another author) also adds `TauCetiRoadmap/ModelCategoryTheory/README.md` and states preimages and intersections of accessible subcategories (its ModelCategories §5.4). This description says the series "will eventually supersede #2269"; which lands is yours to decide.
- **Not tested.** Adámek–Rosický (5 of 31 locators) and Makkai–Paré (1) could not be read; wording and locators were not compared with them.
- **Licence.** HTT was read from its author's page (version of 9 April 2017), as the README cites it.
