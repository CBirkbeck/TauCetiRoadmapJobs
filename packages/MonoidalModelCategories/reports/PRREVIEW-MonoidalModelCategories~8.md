# Review of MonoidalModelCategories (pull request #5440 at 73d024a)
Folder: `TauCetiRoadmap/ModelCategoryTheory/MonoidalModelCategories/`
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. Neither is a false statement in the mathematics: every Check and every Lean statement recomputes. First, six statements of Layer 4 cite Part AccessibleLimits §5.2.2 for the local presentability of their categories of algebras, but that section proves only accessibility; the missing steps are other sections of the same supplier on main. Second, one half of the first headline theorem, that the homotopy category of a `V`-model category is a closed module over the homotopy category of `V`, is statable at the pins but neither stated in `Suggested.lean` nor named there as unstatable. There are two small corrections and no format notes. Three facts are left for the human reviewers: Hovey's book could not be read, an open roadmap family cites a Part that no longer exists for objects this roadmap owns, and GeneralizedCohomology plans part of §5.1.1 for its own Kan–Quillen structure.

## R01 (P2) — Part AccessibleLimits §5.2.2, cited for the local presentability of modules, monoids and commutative monoids, proves only their accessibility

§4.2.1, §4.2.2, §4.2.3, §4.2.4, §4.3.1 and §4.5.3 need their categories of algebras to be locally presentable. Part ModelCategories §5.1.3 needs this to make a right-induced structure combinatorial, and the cylinder criterion of Part ModelCategories §5.2.1, which §4.2.4 uses, needs it for the category of right modules. An implementer who follows the *Needs:* lines finds no section that proves it. The contract line reads "Part AccessibleLimits §5.2.2 (local presentability of categories of algebras)". On main, §5.2.2 assumes the standing hypothesis `(κ, λ)` and that `T` preserves κ-presentable objects. It proves that algebras for `T` are κ-accessible and have colimits of λ-indexed chains, and it says nothing about limits or colimits. Part AccessibleLimits gets local presentability in two more steps, as in the Example of its Layer 7: the forgetful functor creates limits (§5.1.3), and a complete accessible category is cocomplete (§7.1.3). Its §6.1.1 is the cardinal-free form of §5.2.2 for accessible monads, so no choice of `κ` is left to the reader.

The smallest repair is in the six *Needs:* lines and in the contract line. Cite Part AccessibleLimits §6.1.1, §5.1.3 and §7.1.3, with §5.2.2 or in place of it. Change the contract's parenthetical to say what these sections give: accessibility of algebras for accessible monads, limits created by the forgetful functor, and complete accessible categories being locally presentable. The monads here are `A ⊗ −`, `− ⊗ A`, `A ⊗ − ⊗ B` and the free monoid and free commutative monoid monads. They are accessible because `⊗` preserves colimits in each variable, and one clause in the proof route of §4.2.1 would say so.

## R02 (P2) — The closed module structure on the homotopy category of a `V`-model category is a statable headline that `Suggested.lean` neither states nor names as unstatable

Without it, the acceptance test covers only half of the first headline in the overview. The other half, "the homotopy category of a `V`-model category is a closed module over it (§2.3, §3.2)", is not tested. For §3.2.1 the file states only that the action has a left derived bifunctor (`hasLeftDerivedFunctor₂_action`). The list of headlines not stated in the module docstring names "the enrichment of §3.2.1". The reason it gives is "they need the derived natural transformations of composites of derived bifunctors". That reason does not apply to the module structure in the existential form that `exists_monoidalCategory_localization` already uses for §2.3.1. Written in that form in a file that imports this module, with type binders for `V`, `M`, `DV`, `DM`, the module statement elaborates with `sorry` as the only warning:

```lean
theorem probe_module [IsMonoidalModelCategory V] [IsModelCategoryOver V M]
    (LV : V ⥤ DV) [LV.IsLocalization (weakEquivalences V)]
    (LM : M ⥤ DM) [LM.IsLocalization (weakEquivalences M)] (T : DV ⥤ DV ⥤ DV)
    (β : (((Functor.whiskeringLeft₂ DV).obj LV).obj LV).obj T ⟶
      curriedTensor V ⋙ (Functor.whiskeringRight V V DV).obj LV)
    (hT : T.IsLeftDerivedFunctor₂ β (weakEquivalences V) (weakEquivalences V)) (A : DV ⥤ DM ⥤ DM)
    (α : (((Functor.whiskeringLeft₂ DM).obj LV).obj LM).obj A ⟶
      MonoidalLeftAction.curriedAction V M ⋙ (Functor.whiskeringRight M M DM).obj LM)
    (hA : A.IsLeftDerivedFunctor₂ α (weakEquivalences V) (weakEquivalences M)) :
    ∃ (_ : MonoidalCategory DV) (_ : MonoidalLeftAction DV DM),
      Nonempty (curriedTensor DV ≅ T) ∧ Nonempty (MonoidalLeftAction.curriedAction DV DM ≅ A) ∧
      (∀ K, (MonoidalLeftAction.actionLeft DM K).IsLeftAdjoint) ∧
      ∀ X, (MonoidalLeftAction.actionRight DV X).IsLeftAdjoint := by sorry
```

The repair is to state this next to `hasLeftDerivedFunctor₂_action`, with the closedness hypotheses that Hovey's Thm 4.3.4 uses: the two instances of `exists_monoidalCategory_localization` for `V`, and the instances `(MonoidalLeftAction.actionLeft M K).IsLeftAdjoint` and `(MonoidalLeftAction.actionRight V X).IsLeftAdjoint` that the docstring of `IsModelCategoryOver` names. Then add a line to §3.2.1 naming the theorem. The coherence with the constraints of `V` and the enrichment can stay in the docstring's list.

## C01 — The description does not say that this pull request adds MonoidalModelCategories as a new roadmap

A reader of #5440 learns what it adds only by opening #4661–#4667. The description names no roadmap. It says the pull request "collects the state of these pull requests when they were approved and merged". For this folder that is true: the folder is the one approved in #4665, unchanged. A sentence such as this one would make the change visible: "Adds Part MonoidalModelCategories (`ModelCategoryTheory/MonoidalModelCategories`) as a new roadmap, as approved in #4665, together with its entry in the family index `ModelCategoryTheory/README.md`." The other six roadmaps it adds could be listed the same way.

## C02 — The overview states the realization headline for every simplicial model category, but §5.2.2 assumes the category accessible

The fourth headline of the overview (line 28) says the realization "of a simplicial object of a simplicial model category computes its homotopy colimit on Reedy cofibrant objects". §5.2.2 states it for "an accessible simplicial model category `M` with small limits and colimits", which is the setting in which Part ModelCategories §6.2.2 defines homotopy colimits. The statement is true more generally, so nothing false is asserted. Still, the overview should carry the hypotheses of the layer it summarises. Write "of an accessible simplicial model category".

## Previous findings

- C01 of the review of #4665 at `ccc1187` (the description named a stack base, "Stacked on #4664 (base `mct/07-enriched-categories`)"): no longer applies. This pull request targets main, and its description names no stack base.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, pushout-product Check (product of sets) | `(∅→∗)□(∅→∗)`; `(∅→∗)□(∗⊔∗→∗)` | domain `∅ ⊔_∅ ∅ = ∅`, map `∅→∗`; domain `2 ⊔_∅ ∅ = 2`, map the fold `2→1` | true | none |
| Conventions, surjective–injective structure | surjections `i`, `j`; unit | `(b,y)` is hit by `(a,y)`, so `i□j` is surjective; `∅→∗` is not surjective, so the unit is not cofibrant; `Q𝟙=∅`, unit axiom only at `X=∅` | true | none |
| Conventions, `V`-model over sets with the trivial structure | fold `2→∗` □ `j : X→Y` | `Y ⊔_X Y → Y`; trivial part by 2-of-3 (`Y → Y⊔_X Y` is a pushout of `j`); injective–surjective: `2→1` is not injective | true, both directions | none |
| Layer 1 Check, initial-object condition needed | `G(∅)=2`, `G(S)=1` for `S≠∅` | every pushout-product is the identity of `G(Y)`; `F(∗,−)` sends `∅→∗` to `2→1`, not injective | true; negative control for `cofibration_map` | none |
| `IsLeftQuillenBifunctor.cofibration_map` | `(∅→A)□j` | domain `F(A,X) ⊔_{F(∅,X)} F(∅,Y) = F(A,X)` when `F(∅,−)` is initial, so `□` gives `F(A,j)` | true | none |
| `isCofibrant_tensor` | `(∅→X)□(∅→Y)` | `∅⊗Y ⊔ X⊗∅ = ∅ → X⊗Y` | true; not one tactic (no library lemma on this structure) | none |
| `IsMonoidalModelCategory` vs Hovey's unit axiom | all w.e. `q : Q→𝟙`, `Q` cofibrant, vs one replacement `q'` | lift `Q→Q'` against trivial fibration `q'`; `Q⊗X→Q'⊗X` w.e. by §2.1.2 | equivalent | none |
| `exists_monoidalCategory_localization` | sets, injective–surjective; `k`-modules, trivial | localization of sets at all maps is contractible, trivial monoidal; `Ho = V`, `T ≅ ⊗` | true in both | none |
| §2.3.2 Check, `ℤ/2` | `(ℤ →2 ℤ) → ℤ/2`, tensored with `ℤ/2` | `(ℤ/2 →0 ℤ/2)`: cohomology `ℤ/2` in two degrees vs one | not a quasi-iso, so `IsMonoidal` fails | none |
| §3.1 Check, diagonal of fibrations | fold `⋔ p` for `p : E→B`; `p : 2→1` (inj–surj) | `E → E×_B E`; `2 → 4`, not surjective | true | none |
| §3.3 Check, `Over k` for `k`-vector spaces | closed action vs `(k,𝟙)→(0,0)` | closed action gives `Hom(X,Y) ≅ Hom(k, M(X,Y)) ∋ 0`; in `Over k`, `k→0→k ≠ 𝟙` | no closed action; unit-terminal hypothesis needed | none |
| §3.3.1, direction of comparison maps | sets, `K = 2` | from `G` enriched: `F(X⊔X) → FX⊔FX`, iso for a left adjoint; HTT writes the opposite way (see Source issues) | README direction correct | none |
| `MonoidAxiom` vs SS Def. 2.2 (arXiv) | smallest closed class `S` vs `∃ W` | `S ⊆ W ⊆` w.e.; retracts harmless (w.e. closed under retracts); wrong one-sided variant excluded (both `X◁f`, `f▷X`) | equivalent | none |
| §4.1.2 vs HA Lemma 4.1.8.11 | `f = f₀⊗A`, `g = g₀⊗B` | `f∧g = (f₀∧g₀)⊗(A⊗B)` | matches | none |
| §4.2.1, `exists_modelCategory_mod` | `A = 𝟙`; sets inj–surj | `Mod V 𝟙 ≅ V`; `A`-sets with surjective fibrations | true | none |
| §4.2.1, local presentability | Needs → AccessibleLimits §5.2.2 | §5.2.2: κ-accessible under `(κ,λ)`; no (co)completeness; AL Example uses §5.1.3, §7.1.3 | unsupported as cited | R01 |
| §4.2.4 vs HKRS Thm 2.2.3 | HKRS Thm 2.2.1 (1)–(3) | `ε_N`, `Qf` are (1), (2); `Cyl(𝟙)⊙N` is (3); all objects cofibrant gives `Q = 𝟙` | matches | none |
| §4.3.1, `exists_modelCategory_mon_of_*` | sets inj–surj; HA Prop. 4.1.8.3 | monoids, surjective homomorphisms as fibrations; HA hypotheses = README's two cases | true | none |
| §4.4.1 vs HA Lemma 4.1.8.13 | uses of ∞-siftedness in its proof | steps (3) constant diagrams, (5) `LF(X⊗Y) ≃ LF X ⊗ LF Y` = README's two hypotheses | matches | none |
| §4.5 Check, sets not freely powered | injective `f : X→Y`, `y ∉ X` | complement of image of `f∧f` is `(Y∖X)²` ∋ `(y,y)`, fixed by the transposition | not Σ₂-free | none |
| §4.5 Check, `𝔽₂` complexes | disk `⟨x, dx⟩` | `d(x²) = 2x·dx = 0`, `d(x·dx) = (dx)²`; `[x²] ≠ 0` | `Sym²` not acyclic | none |
| §5.1.1, `isMonoidalModelCategory_sSet` | monos, Kan fibrations | `hcof`, `hfib` fix trivial cofibrations `= J.rlp.llp`; mono □ anodyne anodyne (Mathlib) | true | none |
| `isCofibrant_and_monoidAxiom_sSet` | `∅→X`; `X×f` | mono; trivial cofibration for `X` cofibrant, so the generated class ⊆ trivial cofibrations | true | none |
| §5.1.3 vs HTT Prop. A.3.1.7 | hypotheses | every object cofibrant, filtered colimits, pushout-product, `Δ[n]⊙X→X` | matches | none |
| Layer 5 Checks | constant `cX`; constant cosimplicial `Δ[0]` | latching at `n≥1` = `X` (connected), realization `colim Δ[•] ⊙ X = X`; latching at `[1]` = fold `Δ[0]⊔Δ[0]→Δ[0]` | true | none |
| §5.2.4 vs Riehl Cor. 9.3 (ii), HTT Cor. A.2.9.30 | `A = Δᵒᵖ`, `W = Δ[•]` | injective `W`, projective Reedy diagrams; `W→𝟙` between levelwise cofibrant (Reedy §5.2.2) | matches; Check recovers §5.2.2 | none |
| Headline: closed module (§3.2.1) | existential form, probe file | elaborates; docstring names only "enrichment" | statable, absent | R02 |
| Overview, realization headline | overview vs §5.2.2 | "simplicial model category" vs "accessible ... with small limits and colimits" | hypothesis dropped | C02 |

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1.1 | ModelCategories §2.4.1 | yes, main | yes | left Quillen bifunctor; partial functors left Quillen |
| §1.1.2 | WeakFactorizationSystems §1.2.1 | yes, main | yes | generators suffice |
| §1.1.3 | ModelCategories §1.3.1 | yes | yes | derived bifunctor on cofibrant pairs |
| §1.1.3 | ModelCategories §2.1.3 | yes | yes | |
| §1.1.3 | ModelCategories §2.4.1 | yes | yes | |
| §2.1.2 | ModelCategories §1.1.1 | yes | yes | K. Brown |
| §2.1.2 | ModelCategories §2.4.1 | yes | yes | |
| §2.1.3 | ModelCategories §2.1.1 | yes | yes | |
| §3.1.1 | KanQuillen §1.2.1 | yes, this PR | yes | |
| §3.1.1 | EnrichedCategories §4.2.1 | yes, this PR | yes | closed actions = tensored, cotensored |
| §3.1.2 | ModelCategories §2.1.2 | yes | yes | Over, Under |
| §3.1.2 | ModelCategories §6.1.1 | yes | yes | products |
| §3.2.1 | EnrichedCategories §4.2.1 | yes | yes | |
| §3.2.2 | ModelCategories §1.1.1 | yes | yes | |
| §3.2.2 | ModelCategories §1.1.4 | yes | yes | |
| §3.3.1 | EnrichedCategories §1.3.1 | yes | yes | |
| §3.3.1 | EnrichedCategories §2.2.1 | yes | yes | |
| §3.3.1 | EnrichedCategories §4.2.1 | yes | yes | |
| §3.3.1 | EnrichedCategories §4.2.2 | yes | yes | comparison `K⊙GY → G(K⊙Y)` |
| §3.3.2 | ModelCategories §2.2.1 | yes | yes | |
| §4.1.1 | ModelCategories §4.1.1 | yes | yes | |
| §4.1.3 | ModelCategories §3.2.5 | yes | yes | all legs cofibrations |
| §4.2.1 | ModelCategories §5.1.3 | yes | yes | given local presentability |
| §4.2.1 | AccessibleLimits §5.2.2 | yes, main | no | R01 |
| §4.2.2 | ModelCategories §5.1.3 | yes | yes | |
| §4.2.2 | AccessibleLimits §5.2.2 | yes | no | R01 |
| §4.2.3 | ModelCategories §5.1.3 | yes | yes | |
| §4.2.3 | AccessibleLimits §5.2.2 | yes | no | R01 |
| §4.2.4 | ModelCategories §1.1.1 | yes | yes | |
| §4.2.4 | ModelCategories §5.2.1 | yes | yes | three hypotheses |
| §4.2.4 | AccessibleLimits §5.2.2 | yes | no | R01 |
| §4.3.1 | ModelCategories §4.1.1 | yes | yes | |
| §4.3.1 | ModelCategories §5.1.3 | yes | yes | |
| §4.3.1 | AccessibleLimits §5.2.2 | yes | no | R01 |
| §4.3.2 | ModelCategories §3.3.1 | yes | yes | |
| §4.3.3 | ModelCategories §2.2.1 | yes | yes | |
| §4.4.1 | ModelCategories §3.1.4 | yes | yes | |
| §4.4.1 | ModelCategories §6.1.2 | yes | yes | |
| §4.4.1 | ModelCategories §6.2.2 | yes | yes | |
| §4.5.1 | ModelCategories §6.1.2 | yes | yes | Σₙ-objects |
| §4.5.2 | ModelCategories §6.1.3 | yes | yes | generators `D(d,−)·i` |
| §4.5.3 | ModelCategories §5.1.3 | yes | yes | |
| §4.5.3 | AccessibleLimits §5.2.2 | yes | no | R01 |
| §5.1.1 | KanQuillen §1.2.1 | yes | yes | |
| §5.1.1 | KanQuillen §1.2.2 | yes | yes | every object cofibrant |
| §5.1.1 | KanQuillen §2.3.2 | yes | yes | trivial cofibrations = anodyne |
| §5.1.1 | KanQuillen §3.3.2 | yes | yes | filtered colimits |
| §5.1.2 | KanQuillen §1.3.2 | yes | yes | |
| §5.1.3 | ModelCategories §3.3.1 | yes | yes | |
| §5.1.3 | ModelCategories §3.3.5 | yes | yes | one-leg gluing |
| §5.1.3 | KanQuillen §2.3.2 | yes | yes | |
| §5.1.4 | ModelCategories §1.1.4 | yes | yes | |
| §5.2.1 | ReedyCategories §4.1.3 | yes, this PR | yes | |
| §5.2.1 | ReedyCategories §4.2.1 | yes | yes | (ii) |
| §5.2.1 | ModelCategories §2.4.1 | yes | yes | |
| §5.2.2 | ModelCategories §1.1.1 | yes | yes | |
| §5.2.2 | ModelCategories §2.4.1 | yes | yes | |
| §5.2.2 | ModelCategories §3.1.4 | yes | yes | |
| §5.2.2 | ModelCategories §6.1.2 | yes | yes | |
| §5.2.2 | ModelCategories §6.2.2 | yes | yes | |
| §5.2.2 | ModelCategories §6.2.6 | yes | yes | projective × injective |
| §5.2.2 | ReedyCategories §4.1.4 | yes | yes | projective ⇒ Reedy cofibrant |
| §5.2.2 | ReedyCategories §4.2.1 | yes | yes | |
| §5.2.3 | KanQuillen §1.4.3 | yes | yes | |
| §5.2.3 | ReedyCategories §4.2.3 | yes | yes | Reedy = injective |
| §5.2.4 | ReedyCategories §5.2.2 | yes | yes | `(D→)` |
| §5.2.4 | ReedyCategories §6.1.3 | yes | yes | |
| §5.2.4 | ReedyCategories §6.1.4 | yes | yes | |
| §5.2.4 | ReedyCategories §6.2.3 | yes | yes | Riehl Cor. 9.3 (ii) |
| §5.2.4 | ModelCategories §1.1.1 | yes | yes | |
| §5.2.4 | ModelCategories §2.4.1 | yes | yes | |
| §5.2.4 | ModelCategories §3.1.4 | yes | yes | |
| §5.2.4 | ModelCategories §6.1.2 | yes | yes | |
| §5.2.4 | ModelCategories §6.2.2 | yes | yes | |
| §5.2.4 | ModelCategories §6.2.6 | yes | yes | |
| Scope | GeneralizedCohomology §G2.1, §G2.4, §G2.11 | yes, main | yes | KQ base; ring spectra; A.3.1.10 criterion |
| Scope | KanQuillen §6.1.1 | yes | yes | same model structure |

- Downstream use: Hovey Thm 4.3.2 (§2.3.1; overview headline 1), 6 clauses: monoidal model `V` → §2.1.1 `IsMonoidalModelCategory`; closedness → instances `tensorLeft`/`tensorRight` `IsLeftAdjoint`; localization → Mathlib `Functor.IsLocalization`; derived tensor → §1.1.3, Part ModelCategories §1.3.1, Mathlib `IsLeftDerivedFunctor₂`; monoidal structure and unit → `exists_monoidalCategory_localization`; closed → §1.1.3.
- Downstream use: `Ho(M)` closed module over `Ho(V)` (§3.2.1; headline 1), 5 clauses: `V`-model `M` → `IsModelCategoryOver`; derived action → `hasLeftDerivedFunctor₂_action`; monoidal structure on `Ho(V)` → §2.3.1; module structure and its closedness → no Lean statement (R02); enrichment for symmetric `V` → EnrichedCategories §4.2.1.
- Downstream use: SS Thm 4.1 (1), (3) (§4.2.1, §4.3.1; headline 2), 7 clauses: combinatorial → `IsCombinatorialModel`, Part ModelCategories §4.1.1; monoidal model → §2.1.1; monoid axiom → `MonoidAxiom`; `Mod V A`, `Mon V` → Mathlib; right induction → Part ModelCategories §5.1.3; local presentability → Part AccessibleLimits §5.2.2 gives accessibility only (R01); acyclicity → §4.1.1.
- Downstream use: §5.1.1 for Parts EnrichedHomotopyTheory and BousfieldLocalization, 5 clauses: Kan–Quillen structure → KanQuillen §1.2.1; cofibrations, fibrations → `hcof`, `hfib`, KanQuillen §2.3.2; pushout-product → Mathlib `SSet.anodyneExtensions_pushoutObjObjι`; filtered colimits → KanQuillen §3.3.2; monoid axiom → §4.1.1. The README's "Downstream consumers" list matches those two Parts' citations exactly (12 and 7 sections).
- Source locators checked against the text: 21 of HTT (A.3.1.1–A.3.1.10, the paragraph after A.3.1.8, A.2.9.21, A.2.9.27–A.2.9.31), 18 of Higher Algebra (§4.1.7 p. 485, Ex. 4.1.7.6, 4.1.8.1–4.1.8.3, 4.1.8.10–4.1.8.13, 4.3.3.15–16, 4.5.4.1–4.5.4.6, 4.5.4.10–11), 6 of Hovey 1998 (the text after Def. 1.2, Thm 2.1, Cor. 2.2, Prop. 2.8, Thms 3.1, 3.3), 6 of Schwede–Shipley (arXiv v1: Defs 2.1, 2.2, Lemma 2.3, Thm 3.1 (1)–(3), Thm 3.3, mapping as the README states), 3 of HKRS, 3 of Riehl.
- Library declarations opened at the pins: Mathlib `IsCardinalAccessibleCategory.uniformization` (`Presentable/Uniformization.lean`), the pushout-product files `Monoidal/PushoutProduct.lean` and `Monoidal/Arrow.lean` (the instance is the Cartesian closed braided case, as §2.2.1 says), `SSet.anodyneExtensions_pushoutObjObjι`, `Mod`, `Mon`, `CommMon`, `Functor.LeftLinear`, `MorphismProperty.IsMonoidal`, `ModelCategory.over`; Tau Ceti `CategoryTheory.SimplicialObject.diag`. Nothing in the pinned libraries states a monoidal model category, a left Quillen bifunctor or the monoid axiom.
- Cross-roadmap citations resolved: every row of the table above, at main or at this head; GeneralizedCohomology §G2.11 does plan the Kan–Quillen excellence properties and the HTT Prop. A.3.1.10 criterion with the comparison `F(K⊗V) → K⊗F(V)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives `sorry` as the only warning (10 theorems); `#check @` for all 16 declarations in one file keeps every `Category`, `ModelCategory`, `MonoidalCategory` and closedness binder; no `set_option`, no sorry'd data; no declaration closes in one tactic.
- Automatic checks: all passed (the only note is the bare `import Mathlib`, not a remark). Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the pull request's own folders.
- Overlap check: read ModelCategories, WeakFactorizationSystems, AccessibleLimits, GeneralizedCohomology (main); InfinityCategoryFoundations, PresentableInfinityCategories, LimitsAndKanExtensions, DerivedInfinityCategories, Straightening, CartesianFibrations, AdjunctionsAndLocalizations (#2270), LocalizationOfDGCategories (#3788). Left Quillen bifunctors and both gluing lemmas: owner Part ModelCategories, cited. Kan–Quillen monoidal axiom and filtered colimits: GeneralizedCohomology §G2.11 for its structure, §5.1.1 here, related through Part KanQuillen §6.1.1 as Scope and ownership says. Ring-spectrum transfers: GeneralizedCohomology §G2.4, general form here. Monoidal and simplicial model categories: owned here; #2270 cites them from a Part SimplicialCategories that is neither on main nor open.
- Source independence: 16 passages compared with 6 sources (HTT, Higher Algebra, Hovey 1998, Schwede–Shipley, HKRS, Riehl), none shared beyond phrases the mathematics forces; largest share Hovey, *Model Categories*, about 25 of 86 locators, text not readable; contents compared only through the numbering the README cites (§4.1–§4.3): Layers 1–3 each draw on both §4.2 and §4.3 and Layers 4–5 on other sources; the order of Layers 1–3 is forced by §2.1.1 → §1.1.1 and §3.1.2, §3.2.1 → §2.1.3, §2.3.1: independent as far as checked.
- Research link: Layer 4 states the model structures of Schwede–Shipley (2000), Hovey (1998) and Lurie, Higher Algebra (2017) §4.1.8, §4.5.4, the inputs to rectification of algebras; §4.2.4 is Hess–Kędziorek–Riehl–Shipley (2017), Thm 2.2.3; §5.2.4 extends Riehl (2017), Cor. 9.3. Rests on the sources read and the README.

## Not verifiable

- Hovey, *Model Categories* (1999): no legal copy; its locators (§4.1–§4.3, about 25) were not checked against the text.
- Schwede–Shipley, journal numbering (Def. 3.3, Lemma 3.5, Thms 4.1, 4.3): the journal text is paywalled; the arXiv v1 statements were read and match the README's mapping.
- Schwede–Shipley II, Def. 3.6: cited by locator only; not read.
- HKRS: the arXiv version (v2) was read; the journal's pagination was not checked.

Automatic checks set aside as false positives: the lead that thirteen declarations lost a section binder (their elaborated types keep every instance); two phantom declarations read from the words "whose" and "on" after "structure" at the start of docstring lines; the lead that `IsLeftQuillenBifunctor.cofibration_map` is found nowhere (this `Suggested.lean` declares it).

## Source issues

- **Error** in HTT at §A.3.1, the paragraph after Rem. A.3.1.8, p. 854: the source says the comparison `S⊗FX → F(S⊗X)` is built from a map `Map(X, GY) → Map(FX, FGY)`; it should use only `G`'s enrichment, which gives a comparison `F(S⊗X) → S⊗FX`; affects a stated result (the hypothesis of Prop. A.3.1.10).
- **Error** in Higher Algebra at Notation 4.1.8.10, p. 495: the source says the pushout product makes arrows of any monoidal category with pushouts monoidal; it should assume `⊗` preserves pushouts and initial objects in each variable (for `(Set, ⊔)` every pushout product is invertible, so no unit exists); affects a stated result.
- **Misprint** in HKRS at the proof of Thm 2.2.3, arXiv v2 p. 9: the source says the cylinder object proves condition (2) of Thm 2.2.1, with only (1) holding by hypothesis; it should be condition (3), with (1) and (2) holding by hypothesis (Terminology 2.2.2); affects nothing.

## For the human reviewers

- Not tested: Hovey, *Model Categories* (1999) carries the largest share of the locators (about 25 of 86) and could not be read legally; wording and arrangement were not compared with its text.
- InfinityCategoryTheory (#2270, open) cites "ModelCategoryTheory, Part SimplicialCategories" §1.2–§1.3 for monoidal and simplicial model categories (PresentableInfinityCategories README line 142; DerivedInfinityCategories README line 155); that Part is neither on main nor open, and this roadmap's Layers 2, 3 and 5 state those objects.
- GeneralizedCohomology §G2.11 (main) plans the monoidal model axiom and filtered-colimit stability for its Kan–Quillen structure; §5.1.1 states them for every model structure with those cofibrations and fibrations; Scope and ownership (README lines 614–628) explains why both are kept.
