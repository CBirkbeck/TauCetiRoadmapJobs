# Review of LogicFibrations (pull request #3576 at 5e48f3c)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. Layer 0.1–0.2 plans the reindexing functors of a fibration, their coherence isomorphisms and the pseudofunctor of fibres as this roadmap's own, and FunctorOfPoints on main already owns them (its 1.1 and 1.2). And Lawvere's theorem of 3.3 is statable in `Suggested.lean` with the definitions the file already has, while the module docstring says it is not. The previous review's finding (admitted definitions) and its five corrections and two notes are all repaired, and every statement and Check I computed is true. There are three format notes and no small correction. None of the cited texts could be read from a legal place; that is left to the human reviewers.

## R01 (P2) — The reindexing functors, their identity and composition isomorphisms and the pseudofunctor of fibres already have an owner on main, FunctorOfPoints 1.1–1.2

Two roadmaps would each build the same functor on Mathlib's `Functor.IsFibered`, and an implementer of either cannot tell which is the library's. FunctorOfPoints 1.1 ("Fibred categories and cartesian pullback", `TauCetiRoadmap/FunctorOfPoints/README.md` lines 190–199 on main) asks for the pullback functors supplied by a choice of cartesian lifts, their identity and composition isomorphisms, the coherence laws, independence of the choices up to coherent isomorphism, and cartesian functors over the base; its 1.2 (lines 201–211) asks for the pseudofunctor a choice of lifts gives and the equivalence over the base with `Pseudofunctor.CoGrothendieck`. Here 0.1 (line 104) defines `reindex p u` with uniqueness and independence of the choice, 0.2 (line 143) constructs `reindexId`, `reindexComp`, the unit and associativity laws, the pseudofunctor `LocallyDiscrete Bᵒᵖ ⥤ᵖ Cat` and the equivalence with its `CoGrothendieck`, and 0.4 compares morphisms of fibrations over a fixed base with cartesian based functors. The scope section then says "This roadmap owns everything specified in Layers 0–6" (line 1254), and the supplier contracts say "every statement about fibres and reindexing in Layer 0 is a target of this roadmap" (lines 1359–1360). FunctorOfPoints is cited nowhere in the README.

The smallest repair: cite FunctorOfPoints 1.1 for the pullback functors, the two coherence isomorphisms with their laws, independence of the choice and cartesian functors over a fixed base, and 1.2 for the pseudofunctor of fibres and the comparison with `CoGrothendieck`; add a `### From FunctorOfPoints` contract saying what is assumed of them; and keep in 0.1–0.4 only what that roadmap does not state. As far as I can see that is: the form for an arbitrary `HasFibers` instance and the comparison between two instances, the hom-set bijection of 0.1, reflection of isomorphisms by the fibre inclusion, `reindexCongr` and `reindexSquare` with their pasting, all of 0.3, and morphisms of fibrations and change of base over a varying base. The two sentences quoted above, and "which supply the fibrations and their fibres but no reindexing functors" in the summary, then need the owner named. The definitions with bodies in `Suggested.lean` can stay as what the headline statements need (FunctorOfPoints's Lean file declares no reindexing functor, so no name collides). The description should name the new supplier; it is on main, so it adds no merge dependency.

## R02 (P2) — Lawvere's theorem of 3.3 is statable at the pins with the definitions `Suggested.lean` already has, and the docstring says it is not

3.3 is one of the six headline theorems of the summary, and the acceptance test omits it for a reason that does not hold. The docstring says it "needs the equality predicate `Eq(J)` of 3.2 … and the simple coproduct along `snd I J` … neither transport is constructed here". No transport is needed: the coproduct along `fst J I` already lands over `J`, and `Eq(J)` reindexed to `J ⊗ I` is one application of `reindex` to `Eq_{𝟙, J} ⊤`. Inserted before `end Frobenius` in a copy of the file, the following elaborates with `sorry` as the only warning:

```lean
theorem nonempty_coproductAlong [IsRegularFibration p] {I J : 𝒮} (u : I ⟶ J) :
    Nonempty (CoproductAlong p u) := sorry
theorem isFrobenius_coproductAlong [IsRegularFibration p] {I J : 𝒮} {u : I ⟶ J}
    (c : CoproductAlong p u) : c.IsFrobenius := sorry
theorem lawvere_formula [IsRegularFibration p] {I J : 𝒮} (u : I ⟶ J)
    (c : CoproductAlong p (fst J I)) (e : CoproductAlong p (paramDiag (𝟙_ 𝒮) J)) :
    Nonempty ((reindex p (snd J I) ⋙
      tensorRight ((reindex p (lift (lift (toUnit _) (snd J I ≫ u)) (fst J I))).obj
        (e.functor.obj (𝟙_ _))) ⋙ c.functor) ⊣ reindex p u) := sorry
```

The first two are 3.3's "so that `p` has coproducts along every map, and that these coproducts satisfy Frobenius", which 4.1 repeats as the first item of its basic theory; the third is the formula `∃ i. (u(i) = j ∧ X(i))` itself, with `j` first. Add the first two at least (they need no new definition), the third if the formula is wanted in the test, and drop the 3.3 item from the docstring's list of theorems not stated. The names are mine.

## N01 — 2.2 calls the comparison the mate of `reindexSquare`, 2.3 and the Lean file the mate of its inverse

In 2.2 (line 420) `bc_∐` is "the mate of `reindexSquare`"; 2.3 (line 469) says "a mate of the inverse of `reindexSquare`", and `CoproductAlong.bcMap` applies `mateEquiv` to `(reindexSquare p w).inv`. The explicit description that follows in 2.2 is the right one; say "of the inverse" there too.

## N02 — `Over.map` is in `Mathlib/CategoryTheory/Comma/Over/Basic.lean`

The supplier contracts (lines 1332–1333) give `Comma/Arrow.lean` and `Comma/Over/Pullback.lean` for `Arrow`, `Arrow.rightFunc`, `Over.map`, `Over.pullback`, `Over.mapPullbackAdj`; `Over.map` is defined in `Comma/Over/Basic.lean`.

## N03 — `Formula.IsRegular.isCoherent` is in code font in the API of 6.1 and is no longer declared

The Lean file dropped it; the Conventions cover it as a proposed name, but beside `Formula.IsRegular` and `Formula.IsCoherent`, which are declared, a reader will look for it. "The implication from regular to coherent" in prose would do.

## Verified sound

Earlier findings at this head: R01 (six admitted definitions) repaired: `reindex`, `reindexId`, `reindexComp`, `reindexSquare`, both `bcMap` and `frobeniusMap` have bodies, and the only `sorry` are four theorems. C01 repaired: "From Tau Ceti" names only `Adjunction/Mates.lean`, whose four cited theorems are there, and "Tau Ceti has no directory `TauCeti/CategoryTheory/FiberedCategory/`" is true at the pin. C02 repaired: the `Powerset` section is gone. C03 repaired: "the sequent `∀ ⊤ ⊢_[] ∃ ⊤` in the empty context … is not derivable". C04 repaired: "Hurewicz, Serre and Kan fibrations are a different notion and share no declarations with this roadmap". C05 repaired in the description. N01, N02 repaired (no dead link, no "prototype").

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.2 `reindexComp`, `reindexSquare` | types for `r ≫ u = v ≫ s` | `u^* ⋙ r^*`, `s^* ⋙ v^*` both `E_J ⥤ E_K`; Lean `(reindexComp r u).symm ≪≫ congr ≪≫ reindexComp v s` | consistent | R01 (owner) |
| 0.3 thin fibres ↔ faithful | discrete 2 over walking arrow; `f, g` over one `u` | both factor through `u̅_Y` by vertical maps, equal by thinness; `ι` faithful gives converse; Lean keeps `[p.IsFibered]` | true | none |
| 1.1 fibred finite products, `X ⊠ Y` | `B × C ⥤ B`; `Fam(H)` | reindexing is `𝟭 C`; `(i, j) ↦ X i ⊓ Y j`; `Δ^*(X ⊠ Y) = X ⊓ Y` | true | none |
| 1.2 distributivity | `M₃`, `N₅`; thin fibre | `a ∧ (b ∨ c) = a`, `(a∧b) ∨ (a∧c) = ⊥` in `M₃`; `X ∧ ⊥ ≈ ⊥` always | true | none |
| 1.3 exponentials; interior fibration | `Y = {0}`, `Z = ∅` | `interior(ℝ∖{0}) = ℝ∖{0}`; `∅ ⇒ ∅ = ℝ`; interior preserves `∩`, `univ` | Check true | none |
| 2.1 coproducts, products | `f : Empty → Unit`; `u` iso | `∀_f ∅ = univ`, `∃_f ∅ = ∅`; `(u⁻¹)^*` is both adjoints | true | none |
| 2.2 comparisons | `r = v = 𝟙`, `u = s = f`, `X = {i}` | `X ⊊ f⁻¹(f X)`; preorder forms `u^*∃_s X ≤ ∃_r v^* X`, `∀_v r^* Y ≤ s^* ∀_u Y` | true | N01 |
| 2.3 mates (headline) | `mateEquiv cs.adj cr.adj` | `s^* ⋙ v^* ⟶ u^* ⋙ r^*` ↔ `v^* ⋙ ∐_r ⟶ ∐_s ⋙ u^*`; proved in the file | true | none |
| 2.4 Frobenius | `Bool → Unit`, `{true}`, `{false}` | `f''(∅) = ∅` against `univ ∩ univ = univ`; `frobeniusMorphism : tensorLeft (F A) ⋙ L ⟶ L ⋙ tensorLeft A` | true | none |
| 2.5 Frobenius ↔ exponentials (headline) | interior fibration, `X = ℝ`, `Y = {0}` | `interior{0} ∩ ℝ = ∅` against `{0}`; left adjoint of interior is inclusion; proved in the file | true | none |
| 2.6 simple quantification | `(projectionSquare u J).symm` | new `u`-role `fst I J`, `v`-role `fst K J`: `u^* ∏_{fst I J} ⟶ ∏_{fst K J} (u ▷ J)^*` | README = Lean | none |
| 3.1 equality | powerset; diagonal square | pullback of `δ_{I,J}` along `(u⊗𝟙)⊗𝟙` is `K ⊗ J`; `Eq X = {((i,j),j)}` | true | none |
| 3.2 formula, functionality | `u : I → 𝟙` in the diagonal square | `Eq_{I,J} ⊤ ≈ e^* Eq(J)` by Beck–Chevalley; `Δ_I ≫ (u⊗u) = u ≫ Δ_J` | true | none |
| 3.3 Lawvere's formula (headline) | both directions; powerset | (⇐) replacement at `(fst ≫ u, snd)`; (⇒) reindex along `lift 𝟙 u`, `⊤ ≤ Eq(u,u)`; `u '' X` | true; absent from Lean | R02 |
| 3.4 Eq-fibrations | `WithTop ℤ`, `δ` of `Bool`; lattice with `⊥` | adjoint's value at `(true,false)` below every `Y(true,false)`: no least element; `y ⊓ ⊥ = ⊥` | Checks true | none |
| 4.1 classes | `Fam(N₅)`, `Bool → Unit` | `y ⊓ (a ⊔ b)` against `(y⊓a) ⊔ (y⊓b)` fails in `N₅`; equality Frobenius holds by `⊥` | true | none |
| 4.2 recognition | `Type × Type` via `×`; base the terminal category | product functor preserves pullbacks; over a point every meet-semilattice with top passes (1) | true | none |
| 4 Examples | Klein four-group; closed subsets of `[0,1]` | `Sub(V₄) = M₃`; any closed set containing all `[1/n,1]` is `[0,1]`, meets `{0}` | true | none |
| 5.3 citation of BicategoriesOfRelations 4.1 | `f = s`, `g = u`, `f' = v`, `g' = r` | their `IsPullback f' g' f g` is `IsPullback v r s u`, the flip of `IsPullback r v u s`; equality matches | resolves | none |
| 5.4 codomain fibration | `Type`, `u : I → J` | both sides of Frobenius `Σ i, Y (u i) × X i` over `J`; fibre over `PUnit` is `Type` | true | none |
| 5 Examples | `X = Ioo 0 1 ∪ Ioo 1 2` | `¬X = (−∞,0) ∪ (2,∞)`, `¬¬X = Ioo 0 2` | true | none |
| 6.1 syntax | `∃x.(x = x)`, `∀x.⊤` | `IsRegular = True`; `IsCoherent = False`; head binder matches `⟦s :: Γ⟧ = M s ⊗ ⟦Γ⟧` | consistent | N03 |
| 6.2 Checks | `Γ = []`, `Γ = [s]` | `[]`: `univ ⊄ ∅` with sort `Empty`; `[s]`: `∀φ ⊢ φ[x] ⊢ ∃φ` derivable | true | none |
| 6.5 soundness | sort ↦ `Empty`; `R ↦ Ioo 0 1` in `Fam(Opens ℝ)` | `⟦∀⊤⟧ = univ`, `⟦∃⊤⟧ = ∅`; `Ioo 0 1 ∪ (−∞,0) ∪ (1,∞)` omits `0`, `1` | Checks true | none |

- Source locators checked against the text: 0 of 44. Indirectly, the cached arXiv:2608.00913v2 cites Jacobs for the same items: Definition 4.2.1 (lines 1463, 1933, 1958), §1.9 (lines 820–829, 916), §§3.4–3.5 (line 1067), §4.3 (line 1962), §1.8 (line 1618).
- Library declarations opened at the pin: `frobeniusMorphism`, `expComparison`, `frobeniusMorphism_mate`, `frobeniusMorphism_iso_of_expComparison_iso`, `expComparison_iso_of_frobeniusMorphism_iso` (`Monoidal/Closed/Functor.lean`); `iterated_mateEquiv_conjugateEquiv`, `conjugateEquiv_of_iso` (`Adjunction/Mates.lean`); `IsCartesianDistributive` (`Distributive/Cartesian.lean`, needs `HasBinaryCoproducts`); `ExponentiableMorphism`; `Subobject.exists_iso_map`; `Regular.exists_inf_pullback_eq_exists_inf`; `HasFibers.Fib.hom_ext`, `Fib.isoMk`; `Set.kernImage`; `Types.subobjectEquivSet`. Mathlib has no `Regular (Type u)`, no `CartesianMonoidalCategory` on a product category. Tau Ceti `Adjunction/Mates.lean`: all four cited theorems present.
- Cross-roadmap citations resolved: BicategoriesOfRelations 4.1 and 4.4 (open, a new roadmap; both state what 5.3 cites); DoubleCategoricalQuantification (open, consumer; every section it cites exists here); FunctorOfPoints 1.1, 1.2 (main; R01).
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean`: succeeds; four `sorry` warnings (lines 173, 349, 359, 371), all theorems, nothing else. `#check @name` types compared with the README: `[p.IsFibered]` is present from `reindex` on; `IsPreorderFibration` and the classes of 2.6 and 3.1 carry only what they mention; no hypothesis of a README statement is missing.
- One-tactic probe: none of the four sorried theorems closes by `simp`, `infer_instance` or `constructor <;> simp_all`. The theorems of 2.3 and 2.5 are proved in the file from Mathlib, as its docstring says.
- Downstream use: recognition theorem 4.2 (3), as DoubleCategoricalQuantification applies it, 10 clauses: preorder fibration → 0.3; chosen finite products on `B₁ × B₂` → 4.2; fibred finite products → 1.1; coproducts along every map → 2.1; Frobenius → 2.4; Beck–Chevalley for pullback squares → 2.2; distributive fibred coproducts → 1.2; fibred exponentials → 1.3; products along every map → 2.1; first-order fibration → 4.1. Stated in Lean.
- Downstream use: soundness 6.5, 5 clauses: signature → 6.1; derivable sequent → 6.2; structure and `⟦−⟧` → 6.3; the three classes → 4.1; "holds" → 6.3. Not in Lean; the docstring's reason (a derivability relation with substitution and a recursive interpretation) stands. Downstream use: Lawvere 3.3, 4 clauses: regular fibration → 4.1; `Eq(J)` → 3.2; simple coproduct → 2.6; adjunction → 2.1; statable (R02).

Overlap check: read DoubleCategoricalQuantification, BicategoriesOfRelations, DoubleCategoriesOfRelations, Equipments, CartesianDoubleCategories, SequentCalculusAndCutElimination, MatesDoubleCategories, Forcing, and FunctorOfPoints. Reindexing functors, their coherence and the pseudofunctor of fibres: owner FunctorOfPoints 1.1–1.2 (R01). The Beck–Chevalley equality for `Subobject.exists` and `Regular (Type u)`: owner BicategoriesOfRelations 4.1, 4.4, cited here. FunctorOfPoints 1.4 states base change for pseudofunctors valued in adjunctions, a different carrier from 2.2. Nothing else shared.

Source independence: 0 passages compared with 0 sources (no cited text could be read legally); largest share Jacobs 1999, 38 of 44 locators; contents not opened. By the README's own locators the layers do not follow a run of its sections (Layer 0 ↔ §§1.3–1.5, 1.7, 1.10; Layer 1 ↔ §§1.8, 9.2, 4.2; Layer 5 ↔ §§1.1, 1.2, 1.10, 4.4, 4.5; Layer 6 ↔ §§4.1–4.3 after §4.2 in Layer 4), and the order of Layers 1–4 is forced by the Needs lines of 2.4, 3.1 and 4.1.

Research link: the classes of 4.1 and soundness (6.5) are the fibred semantics of predicate logic of Jacobs 1999 after Lawvere 1969, 1970; Lambert (arXiv:2608.00913) proves double categories of relations are regular, coherent and first-order fibrations in the sense of Jacobs's Definition 4.2.1. Rests on the README and that preprint.

## Not verifiable

- Jacobs, *Categorical Logic and Type Theory* (1999): all 38 locators, including every sampled target; the publisher's copy is paywalled and the author's page for the book did not answer.
- Lawvere, *Equality in hyperdoctrines* (1970): 5 locators (2.4, 2.5, 3.2, 3.3, 5.2); the publisher's page refused access.
- Lawvere, *Adjointness in foundations* (reprint): background reference only; the reprint's host is in no licence class of the sources service.
- Gran 2021: cited only as the reference of Mathlib's `Regular`; the text was not read.

## Source issues

- none

## For the human reviewers

- Not tested: Jacobs 1999 carries 38 of 44 locators and could not be read legally; wording and arrangement were not compared with it. The description says item numbers after Definition 4.2.1 were not checked by the author either.
- Licence: the folder has no source manifest; Jacobs 1999 and Lawvere 1970 are behind paywalls, and the reprint of Lawvere 1969 is on a journal host the sources service does not classify.
- Scope: the subject is categorical logic (fibrations for first-order logic); the README's sources are a 1999 monograph and papers of 1969–1970, and its one named consumer is an open roadmap by the same author.
