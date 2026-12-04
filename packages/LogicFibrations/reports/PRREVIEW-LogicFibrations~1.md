# Review of LogicFibrations (pull request #3576 at ceee31a)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: `TauCetiRoadmap/LogicFibrations/Suggested.lean` declares six definitions whose body is `sorry` (the reindexing functor, its two coherence isomorphisms, the two Beck–Chevalley comparisons and the Frobenius comparison), and its one headline theorem is stated about them. The mathematics of the README survived the adversarial pass: every statement and Check I computed is true, apart from one Check in 6.2 that needs its context pinned. There are five small corrections and two format notes, none blocking. None of the three cited texts could be read from a legal place, so no locator was checked against its source; that, and the fact that 38 of the 44 locators go to one book, is left to the human reviewers.

## R01 (P1) — Six definitions of `Suggested.lean` have `sorry` as their body, and the only headline theorem stated there is about them

An acceptance test must not contain admitted data: a statement about a `sorry`-valued functor says nothing about the construction of Layer 0.1, whatever the module docstring promises. The definitions are `reindex` (line 43), `reindexId` (47), `reindexComp` (51), `CoproductAlong.bcMap` (91), `ProductAlong.bcMap` (97) and `CoproductAlong.frobeniusMap` (111); the theorem `isIso_coproduct_bcMap_iff_isIso_product_bcMap` (104), the classes `HasFibredFiniteProducts` and `HasFibredFiniteCoproducts` and the structures `CoproductAlong` and `ProductAlong` all mention `reindex`. A second consequence is visible in the elaborated types: because the body of `reindex` is `sorry`, Lean drops the section hypothesis `[p.IsFibered]`, so `reindex`, both classes and both structures are declared for every functor with a `HasFibers` instance, where no reindexing functor exists (the README's own Check in 0.3, the two-object discrete category over the walking arrow, is such a functor).

The smallest repair is one of two. Either give the six definitions real bodies: `reindex` with `obj` from `HasFibers.mkPullback` and `map` from `HasFibers.inducedMap` (the functor laws may be `sorry`, being propositions), the two isomorphisms from the universal property, and the comparisons as mates through `mateEquiv` and `conjugateEquiv`. Or remove them and everything that mentions them, and let the module docstring say that the headline theorems of 2.3, 2.5, 3.3, 4.2 and 6.5 are not statable at the pins because the reindexing functor of 0.1 is missing; at present the docstring names 4.1 and 6.3–6.5 only. In the second case `isPreorderFibration_iff_faithful`, which uses only `HasFibers.Fib` and keeps `[p.IsFibered]`, stays, and the Beck–Chevalley identity of 5.3 for `Subobject.exists` and `Subobject.pullback` along `IsPullback r v u s` in a `Regular` category would be a statement on native carriers that the file could carry.

## C01 — The first Tau Ceti supplier file, and the Tau Ceti directory the scope section describes, do not exist at the pinned Tau Ceti

The supplier contracts say that `TauCeti/CategoryTheory/FiberedCategory/Fiber.lean` supplies the instance that `Fiber.fiberInclusion` reflects isomorphisms, used in 0.1; the scope section describes files under `TauCeti/CategoryTheory/Grothendieck/`. At the pinned commit of Tau Ceti there is no `CategoryTheory/FiberedCategory` and no `CategoryTheory/Grothendieck` directory, and no file under `TauCeti/CategoryTheory` mentions `fiberInclusion` or `HasFibers`; Mathlib's `FiberedCategory/Fiber.lean` has no such instance either. (The second supplier, `TauCeti/CategoryTheory/Adjunction/Mates.lean`, is there, with `mateEquiv_adjunction_id` and `homEquiv_conjugateEquiv`.) The pull request's description says as much; the README should not depend on it. Either list "the inclusion of a fibre reflects isomorphisms" in the API of 0.1, or keep the contract and bump the pin so that the file is there; the paragraph on the Grothendieck files should describe the pin or be dropped.

## C02 — The `Powerset` section of `Suggested.lean` and `Formula.IsRegular.isCoherent` are proved Checks, and one of them is a Mathlib lemma

They ask an implementer for nothing. `image_preimage_inter_eq` is `Set.image_preimage_inter` verbatim (`exact Set.image_preimage_inter f A B` closes it), which the README already cites in 2.4. The two Beck–Chevalley identities for sets and the four `example`s restate the Checks of 2.1, 2.2, 2.3 and 2.4, and `Formula.IsRegular.isCoherent` (which has no docstring) is a structural induction. Mark the section as sanity checks of the conventions, or keep these as the README Checks they already are; the Mathlib duplicate should be cited, not restated.

## C03 — The second Check of 6.2 does not say for which context and formula `∀ φ ⊢_Γ ∃ φ` is underivable

As written it reads as a claim for every `Γ`, and that is false when `Γ` contains the sort: for `Γ = [s]` the variable of `Γ` can be substituted for the bound one, giving `∀ φ ⊢_Γ φ[x]` from the two-way rule for `∀` and `φ[x] ⊢_Γ ∃ φ` from the first Check, hence a derivation; in the structure with the sort interpreted by `Empty`, `⟦[s]⟧` is empty and the sequent holds. The countermodel of 6.5 is for `Γ = []` and `φ = ⊤`, where `⟦∀ ⊤⟧ = Set.univ` and `⟦∃ ⊤⟧ = ∅`. Write "`∀ ⊤ ⊢_[] ∃ ⊤` is not derivable".

## C04 — The scope section attributes Hurewicz, Serre and Kan fibrations to GeneralizedCohomology, whose README mentions none

In "It does not own", the last bullet says these fibrations are "used by" GeneralizedCohomology. That README on main speaks of cofibration pairs and of the Hurewicz map, and of no fibration. The disclaimer is sound without the attribution: drop the clause, or name a roadmap that does use them.

## C05 — The description says the roadmap builds on Tau Ceti's Grothendieck-construction files, and does not say that six definitions are admitted

"It builds on Mathlib's `CategoryTheory/FiberedCategory` and on Tau Ceti's fibre and Grothendieck-construction files" contradicts the README's scope section, which says those files "are not reindexing infrastructure for `IsFibered` and are not extended here", and its supplier contracts, which name a fibre file and a mates file. Text that would be right: "It builds on Mathlib's `CategoryTheory/FiberedCategory` and mate calculus, and on Tau Ceti's `CategoryTheory/Adjunction/Mates.lean`." The sentence on `Suggested.lean` ("compiles … with 8 `sorry`", which is correct) should say that six of the eight are bodies of definitions, until R01 is repaired.

## N01 — The two links to DoubleCategoricalQuantification point at a folder that is not on main

In the summary and under "Downstream consumers" the relative link is dead until that roadmap merges. Cite it by name without the link, or say that it is a roadmap under review.

## N02 — Process words

The module docstring of `Suggested.lean` calls the file a "prototype" and says what is "not prototyped"; the README has "at implementation time" and "Mathlib's former `CartesianClosed` is deprecated" (true at the pin, in `Mathlib/CategoryTheory/Monoidal/Closed/Cartesian.lean`, but it will date).

## Questions for the author

- Every theorem cites Jacobs by section only (2.5, 3.3, 4.2, 6.5 among them), and the description says item numbers after Definition 4.2.1 were not checked against the text. Was the book in hand when the statements were written, and can the item numbers be given for the headline theorems? I could not read the book from a legal place, so I could neither supply nor check them.
- 3.3 says Beck–Chevalley for all pullback squares "is a further property, not a consequence". I believe it (change of base of the powerset fibration along a finite-product-preserving functor that does not preserve a pullback, such as connected components of locally connected spaces, should give a first-order fibration failing it), but I did not work the example through. Would a Check with a witness be worth adding?

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.2 pseudofunctoriality, `reindexSquare` | types of both sides for `r ≫ u = v ≫ s` | `u^* ⋙ r^*` and `s^* ⋙ v^*` both `E_J ⥤ E_K`; Lean `reindexComp : (u ≫ v)^* ≅ v^* ⋙ u^*` agrees | consistent | none |
| 0.3 thin fibres ↔ faithful | parallel pair over walking arrow (not fibered); discrete 2 over walking arrow | first: fibres trivial, `p` not faithful, so `IsFibered` needed and kept in the theorem; second: faithful, thin, no lift | true | none |
| 0.4 `H` equivalence from `K`, `H_I` equivalences | hom over `u` | `Hom_u(X,Y) ≅ Hom(X,u^*Y) ≅ Hom(HX,(Ku)^*HY)`; essential surjectivity by reindexing along an iso | true | none |
| 1.2 distributivity | `M₃`, `N₅`; thin fibre | `a∧(b∨c)=a`, `(a∧b)∨(a∧c)=⊥` in `M₃`; `X∧⊥≈⊥` in any preorder | Checks true | none |
| 1.3 interior fibration | `Y={0}`, `Z=∅` | `interior(ℝ∖{0}) = ℝ∖{0}`; `∅ ⇒ ∅ = ℝ` in `Opens ℝ`; interior preserves `∩`, `univ` | Check true | none |
| 2.1 coproduct ↔ cocartesian lifts | `f : Empty → Unit` | `∀_f ∅ = univ`, `∃_f ∅ = ∅`; Mathlib `IsCocartesian` is the weak universal property, which is the adjunction | true | none |
| 2.2 comparisons | `r=v=𝟙`, `u=s=f` non-injective, `X={i}` | `X ⊊ f⁻¹(f X)`; projection square is a pullback | Checks true | none |
| 2.3 mates | adjoint pairs | `v^*⋙∐_r ⊣ r^*⋙∏_v`, `∐_s⋙u^* ⊣ ∏_u⋙s^*`; conjugate of `∐_r v^* ⟶ u^*∐_s` is `s^*∏_u ⟶ ∏_v r^*`; Lean binders `cr:r, cs:s, pu:u, pv:v` | true; Lean rests on admitted data | R01 |
| 2.4 Frobenius | `Bool → Unit`, `{true}`, `{false}` | `f''(∅)=∅` against `univ ∩ univ`; `Regular.exists_inf_pullback_eq_exists_inf` has the stated shape | true | none |
| 2.5 Frobenius ↔ exponentials | Yoneda in `Z`; interior fibration `X=ℝ`, `Y={0}` | both hom-sets biject with `Hom(X, −)`; `interior{0} ∩ ℝ = ∅` against `{0}`; left adjoint of interior is inclusion | true | none |
| 2.6 simple quantification | `J = Empty` | `∀ ∅ = univ`; transposed projection square has projections horizontal, as products need | true | none |
| 3.1 equality | diagonal square; powerset | pullback of `δ_{I,J}` along `(u⊗𝟙)⊗𝟙` is `K⊗J`; `Eq X = {((i,j),j') ∣ (i,j)∈X, j=j'}` | true | none |
| 3.2 equality predicate | each of the eight laws | unit: `δ^*Eq X ≈ X ∧ δ^*Eq ⊤ ≈ X` by Frobenius; replacement: `δ ≫ b = 𝟙`; functionality: `Δ_I ≫ (u⊗u) = u ≫ Δ_J`; one-element frame gives `Eq(u,v)=⊤` for `u≠v` | true | none |
| 3.3 Lawvere's formula | both directions of `∃_u ⊣ u^*`; powerset | (⇐) replacement; (⇒) reindex along `lift 𝟙 u`, `Eq(u,u) ≥ ⊤`; `{j ∣ ∃ i∈X, u i = j} = u '' X` | true | none |
| 3.4 Eq-fibrations | `WithTop ℤ`, diagonal of `Bool` | value at `(true,false)` would be below every element: no least element | Check true | none |
| 4.1 classes; `∀_u` formula; `N₅` | both directions of `u^* ⊣ ∀_u`; `Bool → Unit` | formula gives `{j ∣ ∀ i, u i = j → i ∈ X}`; Frobenius is `y⊓(a⊔b)=(y⊓a)⊔(y⊓b)`, fails in `N₅` | true | none |
| 4.2 recognition | `Type × Type` via `(I,J) ↦ I × J`; Klein four-group; closed subsets of `[0,1]` | product functor preserves pullbacks; `Sub(V₄)=M₃`; `sup [1/n,1] = [0,1]` meets `{0}` | true | none |
| 5.1 indexed preorders | constant `P` | `∫P ≅ B × H` over `B` | true | none |
| 5.2 family fibrations | pullback square of types | fibres `{k ∣ r k = i}` and `{l ∣ s l = u i}` biject, so both suprema agree | true | none |
| 5.3 coherent, Heyting categories | distributivity from Frobenius | `A∧(B∨C) = ∃_a(a^*B ∨ a^*C) = (A∧B)∨(A∧C)` | true | none |
| 5 Examples | `X = Ioo 0 1 ∪ Ioo 1 2` | `¬X = (−∞,0)∪(2,∞)`, `¬¬X = Ioo 0 2` | true | none |
| 6.1 syntax | `∃x.(x=x)`, `∀x.⊤` | `IsRegular = True`; `IsCoherent = False`; head binder matches `⟦s :: Γ⟧ = M s ⊗ ⟦Γ⟧` and `snd` | consistent | none |
| 6.2 Check on `∀ φ ⊢ ∃ φ` | `Γ = []`, `Γ = [s]` | underivable for `[]`, `φ=⊤`; derivable for `[s]` | context missing | C03 |
| 6.4 substitution lemma | `φ = ∃ψ` | needs `⟦θ⟧^*∐_snd ≈ ∐_snd(𝟙⊗⟦θ⟧)^*`: Beck–Chevalley of 2.6 for arbitrary `u`, `snd` variant | true | none |
| 6.5 soundness | sort ↦ `Empty`; `R ↦ Ioo 0 1` in `Fam(Opens ℝ)` | `univ ⊄ ∅`; `Ioo 0 1 ∪ ((−∞,0)∪(1,∞))` omits `0`, `1` | Checks true | none |

- Source locators checked against the text: 0 of 44 (see Not verifiable).
- Library declarations opened at the pin: 70 Mathlib names of the supplier contracts, all present; 69 in the file named, `Over.map` in `Comma/Over/Basic.lean` and not `Comma/Over/Pullback.lean` (among them `HasFibers.mkPullback`, `HasFibers.pullbackMap`, `HasFibers.inducedMap` in `FiberedCategory/HasFibers.lean`; `mateEquiv_vcomp`, `conjugateIsoEquiv` in `Adjunction/Mates.lean`; `Regular.exists_inf_pullback_eq_exists_inf` in `RegularCategory/Basic.lean`; `prodMonoidal` in `Monoidal/Category.lean`); no `CartesianMonoidalCategory` instance on a product category, no reindexing functor for `IsFibered`, no coherent or Heyting category in Mathlib or Tau Ceti, as the README says. Tau Ceti: 1 of 2 supplier files present (C01).
- Cross-roadmap citations resolved: GeneralizedCohomology (on main, C04), DoubleCategoricalQuantification (open, a consumer; the sections it cites, 0.3, 0.4, 1.1–1.3, 2.1–2.6, 3.1, 3.4, 4.1, 4.2, 6.5, all exist here).
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean`: succeeds, 8 `sorry` warnings and nothing else; 6 of them are bodies of definitions (R01). `#check @name` types compared with the README: `[p.IsFibered]` is absent from `reindex`, `reindexId`, `reindexComp`, both classes, both structures and the three comparison maps; present in `isPreorderFibration_iff_faithful`.
- One-tactic probe: `image_preimage_inter_eq` closes by `exact Set.image_preimage_inter f A B` (C02); the two sorried theorems do not close in one tactic.
- Downstream use: recognition theorem 4.2 (3), as DoubleCategoricalQuantification applies it, 10 clauses: preorder fibration → 0.3; chosen finite products on `B₁ × B₂` → 4.2; fibred finite products → 1.1; coproducts along every map → 2.1; Frobenius → 2.4; Beck–Chevalley for pullback squares → 2.2; distributive fibred coproducts → 1.2; fibred exponentials → 1.3; products along every map → 2.1; first-order fibration → 4.1.
- Downstream use: soundness 6.5, 5 clauses: signature → 6.1; derivable sequent → 6.2; structure and `⟦−⟧` → 6.3; regular, coherent, first-order fibration → 4.1; "holds" → 6.3. Neither statement is in the Lean file; the docstring's reason (the classes need the reindexing functor with its laws) is right at the pins.

Overlap check: read DoubleCategoricalQuantification, Equipments, CartesianDoubleCategories, SequentCalculusAndCutElimination, MatesDoubleCategories, Forcing; nothing shared. DoubleCategoricalQuantification imports these layers by section and owns none of them; the Beck–Chevalley conditions of Equipments and CartesianDoubleCategories are for extensions in a double category; SequentCalculusAndCutElimination is classical and single-sorted on Mathlib's `FirstOrder.Language`, while Layer 6 is many-sorted and intuitionistic; MatesDoubleCategories owns the bicategorical mate isomorphism, which 2.2–2.3 only use through Mathlib's `mateEquiv`.

Source independence: 0 passages compared with 0 sources (no cited text could be read legally); largest share Jacobs 1999, 38 of 44 locators; contents not opened. By the README's own locators the layers do not follow a run of its sections (Layer 0 ↔ §§1.3–1.5, 1.7, 1.10; Layer 5 ↔ §§1.1, 1.2, 1.10, 4.4, 4.5; Layer 6 puts §4.1 after §4.2), and the order of Layers 1–4 is forced by the Needs lines of 2.4, 3.1 and 4.1.

Research link: the classes of 4.1 and soundness (6.5) are the fibred semantics of predicate logic of Jacobs 1999 after Lawvere 1969 and 1970; the open roadmap DoubleCategoricalQuantification applies 4.2 and 6.5 to double categories of relations. Rests on the README and that roadmap's text; no source was read.

## Not verifiable

- Jacobs, *Categorical Logic and Type Theory* (1999): all 38 locators, including every sampled target (0.2, 0.4, 1.2, 1.3, 2.1, 2.3, 2.5, 3.1, 3.2, 3.3, 4.1, 5.1, 6.1, 6.4, 6.5); the sources service found no legal copy.
- Lawvere, *Equality in hyperdoctrines* (1970): 5 locators (2.4, 2.5, 3.2, 3.3, 5.2); the publisher's page refused access and no open copy was found.
- Lawvere, *Adjointness in foundations* (reprint): background reference only; the reprint's host is in no licence class of the sources service.
- Gran 2021: cited only as the reference of Mathlib's `Regular`; confirmed in that file's module documentation, the text itself not read.

Automatic checks set aside as false positives: the library search matched `Formula.IsRegular` to Mathlib's `IsRegular`, which is regularity of an element under multiplication, a different notion.

## Source issues

- none

## For the human reviewers

- Not tested: Jacobs 1999 carries 38 of 44 locators and could not be read legally; wording and arrangement were not compared with it. The description says its item numbers were not checked by the author either.
- Licence: the folder has no source manifest; Jacobs 1999 and Lawvere 1970 are behind paywalls, and the reprint of Lawvere 1969 is on a journal host the sources service does not classify.
- Scope: the subject is categorical logic (hyperdoctrines and fibrations for first-order logic); the README's sources are a 1999 monograph and papers of 1969–1970, and its one named consumer is an open roadmap by the same author.
