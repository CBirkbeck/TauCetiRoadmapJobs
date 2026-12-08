# Review of EnrichedCategories (pull request #4664 at 4133f05)

**Verdict:** needs changes

**Summary.** Changes are still needed: the roadmap folder is byte-for-byte what the previous review read (the new head differs only in the rebased AccessibleLimits commits beneath it), so the three findings of that review stand unrepaired. The `V`-natural transformations are still identified with Mathlib's `EnrichedNatTrans`, which is a natural transformation of underlying functors; the category of small `V`-categories is still cited from a Tau Ceti file that is not at the pin; and `Suggested.lean` still states no headline theorem although the fourth is statable. The six small corrections and two format notes also stand, none blocking; Kelly's book remains unread and is left to the human reviewers.

## R01 (P1) — Mathlib's `EnrichedNatTrans` is a natural transformation of underlying functors, not a `V`-natural transformation, so the Conventions and §1.1.1 are false at the pin

Everything from §1.1.1 on (the 2-category, `V`-adjunctions in §1.3.1, the underlying category of `[C, D]` in §3.2.1) is built on the 2-cells, and an implementer who follows the Conventions (line 57) and takes `EnrichedNatTrans` gets the wrong ones. At the pinned Mathlib, `CategoryTheory/Enriched/Basic.lean` has `structure EnrichedNatTrans (F G : EnrichedFunctor V C D) where out : F.forget ⟶ G.forget` (I rebuilt one from an arbitrary `a : F.forget ⟶ G.forget` as `⟨a⟩` at this head), and the bicategory `EnrichedCat` uses it for its 2-cells. So the sentence "Mathlib's `EnrichedNatTrans`, a family of maps `𝟙_ V ⟶ (F X ⟶[V] G X)` with the `V`-naturality square. It is not a natural transformation of the underlying ordinary functors" misdescribes the declaration, and the bijection of §1.1.1 (line 72) between `EnrichedNatTrans`, `GradedNatTrans` at the unit and unit-graded transformations fails. An instance: `V` graded vector spaces over a field `k` with the Koszul braiding, `A = k[x]/x²` with `x` in degree 1, `B = M₂(k) ⊗ A`, both one-object `V`-categories, `F = G : A ⥤ B` sending `x` to `e₁₁ ⊗ x`. The underlying category of `A` has endomorphisms `k`, so `EnrichedNatTrans F F` is all of `B⁰ = M₂(k)`, of dimension 4; a unit-graded transformation must commute with `e₁₁ ⊗ x`, which leaves the diagonal matrices, of dimension 2.

The smallest repair: in the Conventions take `GradedNatTrans` at the unit of the centre (Tau Ceti's `UnitGradedNatTrans` for braided `V`) as the `V`-natural transformations, and say that Mathlib's `EnrichedNatTrans`, `EnrichedFunctor.category` and the bicategory `EnrichedCat` have natural transformations of underlying functors as morphisms. In §1.1.1 replace the three-way bijection by: unit-graded transformations embed in `EnrichedNatTrans` by `UnitGradedNatTrans.toOrdinary`, bijectively when `𝟙_ V` is a separator. In the Scope paragraph (line 398) the bicategory `EnrichedCat` is then not "already in the library" for this purpose: the 2-category of §1.1.1 is a new object, and §1.3.1 and §3.2.1 should name it.

## R02 (P1) — The category of small `V`-categories is cited from Tau Ceti, but neither the file nor the declaration exists at the pinned Tau Ceti

Layer 7 has nothing to stand on: §7.1.1 needs "Tau Ceti `EnrichedCat.category`" (line 314), the Scope paragraph lists it as already in the library (line 400), and the supplier contracts give `TauCeti/CategoryTheory/Enriched/EnrichedCat.lean`: `CategoryTheory.EnrichedCat.category` (line 429). At the pinned Tau Ceti (the pin did not move with this head) the directory `TauCeti/CategoryTheory/Enriched/` contains `NaturalTransformation.lean`, `OppositeFunctor.lean` and `TensorProduct.lean` only, and the string `EnrichedCat` occurs nowhere in the library. The pinned Mathlib has the bundled type `CategoryTheory.EnrichedCat` with a `Bicategory` instance and no `Category` instance.

The smallest repair: make the 1-category a target of §7.1.1 ("define the category of small `V`-categories on Mathlib's `EnrichedCat V`, with `EnrichedFunctor` as morphisms"), and drop the Tau Ceti line from the Scope paragraph and the contracts; or, if the declaration has landed in Tau Ceti since, move the pin so that the citation resolves.

## R03 (P2) — `Suggested.lean` states no headline theorem, and its docstring names none as not statable; the fourth headline is statable at the pin

The file is the roadmap's acceptance test and tests nothing: it holds one definition, `IsEnrichedFullyFaithful`, used by no statement, and its docstring does not say which of the four headline theorems of the README cannot be stated or what each lacks. The fourth can be stated now. The following elaborates against the pinned Mathlib at this head, with only the two `sorry` warnings:

```lean
instance (V : Type v) [Category.{w} V] [MonoidalCategory V] :
    Category (EnrichedCat.{w, v, u} V) where
  Hom C D := EnrichedFunctor V C D
  id C := EnrichedFunctor.id V C
  comp F G := EnrichedFunctor.comp V F G
  id_comp F := by change EnrichedFunctor.comp V (EnrichedFunctor.id V _) F = F
                  cases F; simp [EnrichedFunctor.comp, EnrichedFunctor.id]
  -- comp_id in the same way; assoc by `simp [EnrichedFunctor.comp]` after `change`
theorem hasColimits_enrichedCat (V : Type (u + 1)) [Category.{u} V] [MonoidalCategory V]
    [HasColimits V] [∀ X : V, PreservesColimits (tensorLeft X)]
    [∀ X : V, PreservesColimits (tensorRight X)] :
    HasColimits (EnrichedCat.{u, u + 1, u} V) := sorry
theorem isLocallyPresentable_enrichedCat (V : Type (u + 1)) [Category.{u} V]
    [MonoidalCategory V] [MonoidalClosed V] [IsLocallyPresentable.{u} V] :
    IsLocallyPresentable.{u} (EnrichedCat.{u, u + 1, u} V) := sorry
```

The repair: state §7.2.1 and §7.2.2 in this form (names at the author's choice), and say in the module docstring that the functor `V`-category and Yoneda (§3.2, §3.3), the closed-action comparison (§4.2) and the Kan adjoints (§6.2) are not statable at the pin because the functor `V`-category `[C, D]` and the tensor and cotensor classes are constructions of this roadmap. `IsEnrichedFullyFaithful` may stay if a stated theorem uses it.

## C01 — In §1.1.2 the separator hypothesis is attached to injectivity, which holds without it

A `V`-natural transformation and its underlying natural transformation have the same components `𝟙_ V ⟶ (F X ⟶[V] G X)`, so the passage is injective for every `V` (line 77). What a separator gives is surjectivity. Write "injective, and bijective when `𝟙_ V` is a separator".

## C02 — In §1.2.1 "the opposite is an involution" stands under "for braided `V`", where it fails

For a braided, non-symmetric `V` the composition of `(Cᵒᵖ)ᵒᵖ` is that of `C` twisted by the double braiding: for graded vector spaces with braiding `a ⊗ b ↦ q^{|a||b|} b ⊗ a` and a one-object `C` with algebra `A`, the product of `(Aᵒᵖ)ᵒᵖ` is `q^{2|a||b|} ab`, which is that of `A` only when `q² = 1`. Put the involution clause (line 86) under "for symmetric `V`".

## C03 — The first clause of §8.1.4 holds by definition

At the pin, `TauCeti/CategoryTheory/DG/Basic.lean` has `abbrev DGCategory R C := EnrichedCategory (CochainComplex (ModuleCat R) ℤ) C`, so "`V`-categories are Tau Ceti's `DGCategory`" (line 375) asks an implementer for nothing. Say that the first clause is the definition; the content is the comparison of `[C, D]` with the `DGCategory` instance on `DGFunctor R C D` and of §3.3.1 with `TauCeti.dgYoneda`.

## C04 — The locator "HTT, Rems A.3.1.8, A.3.1.9" in §4.2.2 does not point at the comparison maps

Remark A.3.1.8 is about mapping spaces from cofibrant to fibrant objects, and Remark A.3.1.9 says the map is a weak equivalence for simplicial sets, which §4.2.2 does not state. The maps `S ⊗ F X ⟶ F (S ⊗ X)` are constructed in the unnumbered passage between the two remarks, for the left adjoint `F` of an enriched functor `G`. Cite "HTT, §A.3.1, the discussion before Rem. A.3.1.9" (line 211) and say that the construction there is for an adjoint.

## C05 — The description says the supplier contracts cite nothing else from the series, and the README's own contract says "None", but §7.2.2 uses AccessibleLimits §5.2.2

"Its supplier contracts cite nothing else from this series" is contradicted by line 335 (`*Needs:* … ModelCategoryTheory, Part AccessibleLimits §5.2.2`) and by line 438, "None. §7.2.2 uses ModelCategoryTheory, Part AccessibleLimits §5.2.2." The description should say "Its only supplier in this series is AccessibleLimits (§5.2.2, for §7.2.2)", and line 438 should open a `From TauCetiRoadmap.ModelCategoryTheory` entry in place of "None". (At this head AccessibleLimits §5.2.2 still states the accessibility of categories of algebras that §7.2.2 uses; its own list of downstream consumers does not name this roadmap.)

## C06 — The docstring of `Suggested.lean` describes a declaration the file does not contain

It says the file "suggests a form for `V`-adjunctions between `V`-functors (README §1.3.1)"; the file declares only `V`-full faithfulness. Describe what is there.

## N01 — Three papers are cited whole

Wolff and Kelly–Lack (§7.1.1, §7.2.1, §7.2.2) are cited with no theorem or section; a theorem number for cocompleteness and for local presentability would let a reader find them. `[0]_V` in §7.2.3 (line 338) is named and not defined.

## N02 — Two bookkeeping lines

The Dependencies of Layer 7 list Layer 4, which no target of the layer uses, and omit AccessibleLimits. §5.2.3 and §8.1.1 both state that weighted limits over sets are Mathlib's.

## Questions for the author

- Is "Kelly, §1.10" the right place for change of base in §1.2.2 (line 92)? I could not open the text to check.
- §8.1.5 speaks of tensors and cotensors of pointed simplicial sets and of symmetric spectra constructed in Tau Ceti, and the contracts list no declaration for them. Which declarations are meant?

## Previous findings

- R01 — not repaired: line 57 still reads "`EnrichedNatTrans`, a family of maps `𝟙_ V ⟶ (F X ⟶[V] G X)` with the `V`-naturality square"; line 72 keeps the three-way bijection. Raised again as R01.
- R02 — not repaired: line 314 "*Needs:* Tau Ceti `EnrichedCat.category`", lines 400 and 429 unchanged; the file is absent at the unchanged pin. Raised again as R02.
- R03 — not repaired: `Suggested.lean` still declares only `IsEnrichedFullyFaithful`; the docstring names no headline. Raised again as R03.
- Small corrections C01–C06 and format notes N01–N02 of the previous report: none applied; written again above under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions, `V`-natural transformations; §1.1.1 | graded `k`-spaces, `A = k[x]/x²`, `B = M₂(k) ⊗ A`, `F = G: x ↦ e₁₁x`; `⟨a⟩ : EnrichedNatTrans F G` from any `a : F.forget ⟶ G.forget` elaborates | `EnrichedNatTrans F F = M₂(k)`, dim 4; unit-graded = diagonal, dim 2 | false at the pin | R01 |
| §7.1.1, carrier of Layer 7 | pinned Tau Ceti `CategoryTheory/Enriched/`; pinned Mathlib `Enriched/EnrichedCat.lean` | Tau Ceti: 3 files, 0 occurrences of `EnrichedCat`; Mathlib: `Bicategory` instance only | citation does not resolve | R02 |
| §7.2.1, §7.2.2; headline 4 | probe elaborated at this head | `HasColimits (EnrichedCat V)`, `IsLocallyPresentable (EnrichedCat V)` elaborate over a 17-line `Category` instance; 2 `sorry` warnings, no error | statable, absent | R03 |
| §7.2.2 supplier (AccessibleLimits §5.2.2, changed below this head) | `T` a κ-accessible monad preserving κ-presentables | §5.2.2 at this head: algebras κ-accessible, forgetful functor preserves κ-filtered colimits; with §7.2.1 cocompleteness gives local presentability | citation still resolves | C05 |
| §1.1.2 | any `V` | components of `α` and of its underlying transformation are the same maps | injective always | C01 |
| §1.2.1 | `q`-braided graded spaces, one-object `A` | `(Aᵒᵖ)ᵒᵖ` product `q^{2|a||b|}ab` vs `ab` | involution needs `q² = 1` | C02 |

The rows for the untouched statements stand as in the previous review, of `1fa5f48`.

- The folder at this head is identical to the folder at `1fa5f48` (0 changed lines); the pins of Mathlib and Tau Ceti are unchanged; the pull request changes nothing outside the folder against its base.
- Source locators checked against the text in this round: 0 (no passage changed); the 9 of the previous review stand.
- Library declarations opened at the pin in this round: 3 (Mathlib `EnrichedNatTrans` in `CategoryTheory/Enriched/Basic.lean`, `EnrichedCat.bicategory` in `CategoryTheory/Enriched/EnrichedCat.lean`; the Tau Ceti directory `CategoryTheory/Enriched/`).
- Cross-roadmap citations resolved: 1 (ModelCategoryTheory, Part AccessibleLimits §5.2.2, read at this head after its revision).
- Dependency check: `depcheck: 47 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with no message; the elaborated type of `IsEnrichedFullyFaithful` carries all four instance binders (they are instance arguments of its type; nothing lost).
- One-tactic probe: no sorried theorem in the file, nothing to probe.

Overlap check: read EnrichedHomotopyTheory, MonoidalModelCategories, BousfieldLocalization (they cite this roadmap and plan none of it), SimplicialCategories and ModelCategories of the older open series, and GeneralizedCohomology on main; tensors and cotensors (§4.1.1 here, §8.2.1 of the older ModelCategories) are planned in both, owner this roadmap once the older series is withdrawn as the description announces; nothing else shared.

Source independence: changed passages only: 0 passages compared (the folder did not change); largest share Kelly, 23 of 37 locators; contents not compared with Kelly, whose text and table of contents could not be read; the arrangement was not compared again since no layer was added, removed or reordered.

Research link: Layer 7 (bifibration over sets, pushouts along free functors, local presentability) is what Muro 2015 and Lurie's HTT §A.3.2 use for the Dwyer–Kan model structure on enriched categories, with Kelly–Lack 2001; Layers 1–6 are Kelly's enriched category theory. Rests on the README's references and on Muro §2, §5 and HTT §A.3.2 as read.

## Not verifiable

- Kelly, all cited sections: no copy readable through the project's source service.
- Kelly–Lack: not readable through the source service; the README gives no locator inside the paper.
- Hovey, Defs 4.1.6, 4.1.12, 4.1.13: no legal copy found.
- Wolff; Dwyer–Kan, §7: paywalled, recorded as uncertified.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kelly, *Basic Concepts of Enriched Category Theory*, carries 23 of 37 locators; its text and contents could not be read (reprint host of Theory and Applications of Categories unclassified), so wording and arrangement were not compared with it.
- **Licence.** The Kelly reprint and the Kelly–Lack article are on the journal's own site, `tac.mta.ca`; whether that host counts as a publisher open archive for the project is yours to decide.
- **Scope.** The older open series containing ModelCategories §8.2.1 also plans tensors and cotensors; the description says this series will supersede it. Which of the two is withdrawn is a decision for the maintainers.
