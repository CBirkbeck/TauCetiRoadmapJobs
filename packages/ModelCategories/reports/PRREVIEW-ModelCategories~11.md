# Review of ModelCategories (pull request #4660 at 1d4f7ae)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ModelCategories/`
**Verdict:** needs changes

**Summary.** Changes are still needed: this head differs from the one reviewed before (`d6824a2`) by an empty commit, so the folder is unchanged and the one finding of that review stands: the model structure on `Under X` that §2.1.2 asks to prove is the instance `ModelCategory.under` of the pinned Mathlib, and must be cited instead of planned. The two small corrections (the description, the *Needs:* line of §4.1.3) also stand; there is no format note. The relation to pull request #2269 and the unread books remain for a human.

## R01 (P2) — The model structure on `Under X` of §2.1.2 is an instance of the pinned Mathlib, so the README plans, and claims as its own, a second construction of it

An implementer who follows §2.1.2 (lines 187–198) builds a `ModelCategory (Under X)` from `ModelCategory.over` on `Over (op X)` in `Cᵒᵖ`, `Over.opEquivOpUnder`, the structure on opposites and `opOpEquivalence`, beside the instance Mathlib already places on the same type; §3.3.1, §3.3.2 and the Parts that cite §2.1.2 then cannot tell which structure is meant, and the work is done twice.

At the pinned Mathlib, `Mathlib/AlgebraicTopology/ModelCategory/Over.lean` declares `instance ModelCategory.under [ModelCategory C] : ModelCategory (Under S)` (namespace `HomotopicalAlgebra`) for every object `S`, and the same file has `cofibrations (Under S) = (cofibrations C).under`, `fibrations (Under S) = (fibrations C).under` and `weakEquivalences (Under S) = (weakEquivalences C).under`, each by `rfl`: exactly the classes "that the forgetful functor sends to such". The README still says the opposite in two places: "Scope and ownership" lists, as already in the library, only "its model structures on `Cᵒᵖ` and `Over X`" (line 843), and states "§2.1.2 is the model structure on `Under X` for every model category" (lines 851–852).

Smallest change: in §2.1.2 replace the first sentence and the proof route by a citation of Mathlib's `ModelCategory.under`, keeping the clauses on Quillen adjunctions (identities, composites, opposites, `Over` and `Under`, pushout along `x`); in its *Needs:* line and in "From Mathlib" put `ModelCategory.under` in place of `Over.opEquivOpUnder` and `opOpEquivalence`, which nothing else uses (`ModelCategory.transport` stays, for §6.2.2); in "Scope and ownership" read "its model structures on `Cᵒᵖ`, `Over X` and `Under X`" and, in the paragraph on GeneralizedCohomology, "Mathlib's `ModelCategory.under` is the model structure on `Under X` for every model category".

## C01 — Three sentences of the description describe an earlier head

"Stacked on #4659 (base `mct/02-weak-factorization-systems`); to be retargeted to `main` once that merges": the pull request is based on `main`, which contains Part WeakFactorizationSystems and Part AccessibleLimits. "Besides its own directory it touches only `TauCetiRoadmap/ModelCategoryTheory/README.md`": the head also changes one line of `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/README.md` (the sections Part ModelCategories uses, §4.1.1 in place of §3.3.2). The paragraph "Tau Ceti declarations not yet at the pinned revision `2fd255d`": the pinned Tau Ceti has `isLeftDerivedFunctor_comp`, `isRightDerivedFunctor_comp` and `isLeftDerivedFunctor₂_comp` in `TauCeti/CategoryTheory/Localization/DerivabilityStructure/Derives.lean`, and the README says "At the pinned revision".

Text that would be right: "Based on `main`. Besides its own directory it touches the family index `TauCetiRoadmap/ModelCategoryTheory/README.md` and the line of Part WeakFactorizationSystems' downstream consumers that names this Part." and no paragraph on the pin. The description also does not say that §4.1.3 and its headline are stated for combinatorial model categories only; one sentence would tell a reader of the series.

## C02 — The *Needs:* line of §4.1.3 does not list what makes a class of maps with a right lifting property accessible

The route says the fibrations and the trivial fibrations, having the right lifting property against a small set, are "hence closed under filtered colimits of large enough rank and accessible", and its *Needs:* line (line 502) lists only Part AccessibleLimits §6.2.1. A map has the right lifting property against `i : A ⟶ B` exactly when `Hom(B, X) ⟶ Hom(B, Y) ×_{Hom(A, Y)} Hom(A, X)` is surjective, so the class is the intersection, over the small set, of preimages of the surjections of `Arrow (Type w)` under accessible functors: this uses Part AccessibleLimits §6.2.2 (small intersections) and the accessibility of the surjections, which is a Check of its §6.2 and not a target. Would you add §6.2.2 to the *Needs:* line and to the contract, and name the surjections as the input?

## Previous findings

- R01 — not repaired: "**2.1.2.** Prove: for an object `X` of a model category `C`, `Under X` is a model category whose weak equivalences, cofibrations and fibrations are the maps that the forgetful functor sends to such." Raised again as R01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.1.2, model structure on `Under X` | Mathlib `ModelCategory.under` at the pin, for every model category `C` and object `S` | README classes: maps the forgetful functor sends to cofibrations, fibrations, weak equivalences; Mathlib: `(cofibrations C).under`, `(fibrations C).under`, `(weakEquivalences C).under` by `rfl` | same object; duplicate of the library | R01 |
| §4.1.3, route for fibrations and trivial fibrations | `I = {∅ ⟶ pt}` on sets | `I.rlp` = surjections: the map `Hom(pt, X) ⟶ Hom(pt, Y) ×_{Hom(∅, Y)} Hom(∅, X) = Y` surjective; closed under filtered colimits in `Arrow Set` | statement sound; route needs AccessibleLimits §6.2.2 | C02 |

The rows for the untouched statements stand as in the previous review, of `d6824a2`.

- Change since `d6824a2`: the folder changed by 0 lines and nothing changed outside it (the head adds an empty commit).
- Source locators checked against the text: none new (no passage changed); the 61 of the previous review stand.
- Library declarations opened at the pins: `HomotopicalAlgebra.ModelCategory.under` and the three `_under_def` equalities in `Mathlib/AlgebraicTopology/ModelCategory/Over.lean`; the three lemmas of `TauCeti/CategoryTheory/Localization/DerivabilityStructure/Derives.lean`.
- Cross-roadmap citations resolved: Part AccessibleLimits and Part WeakFactorizationSystems are on main; no citation of the README is found nowhere.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else. Every automatic check passed.
- Dependency check: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Outside the folder the pull request changes the family index (12 lines) and one line of Part WeakFactorizationSystems' downstream consumers, as before.

Overlap check: read MonoidalModelCategories, ReedyCategories, EnrichedHomotopyTheory, SimplicialCategories and the ModelCategories folder of #2269 (open), WeakFactorizationSystems, AccessibleLimits and the family index (main), as in the previous review; nothing changed in this folder. Quillen functors, properness, homotopy colimit cocones, accessible and combinatorial model categories, induced and diagram structures: owner this Part. Accessible weak factorization systems: owner WeakFactorizationSystems. The model structure on `Under X`: owner Mathlib (R01). Main has no ModelCategories folder: no second copy.

Source independence: changed passages only: no passage changed, so none compared at this head; the previous review compared 12 passages with 6 sources, none shared; largest share Cisinski, 34 of 96 locators; contents compared with Cisinski and HTT: independent. Hovey and Hirschhorn could not be read.

Research link: The headlines are Smith's recognition theorem (Beke 2000), the acyclicity theorem for induced model structures (Hess–Kędziorek–Riehl–Shipley 2017; Garner–Kędziorek–Riehl 2020) and accessible model categories (Rosický 2017), prerequisites of the model-categorical foundations of higher category theory (Lurie 2009; Cisinski 2019). Rests on the README's references and the texts read.

## Not verifiable

- Hovey, *Model Categories* (15 locators) and Hirschhorn (Prop. 8.5.4, Thm 11.6.1): no legal copy; as in the previous review.
- Joyal–Tierney, *Strong stacks*; Rezk's note; Crans; Joyal's CRM notes: not read; as in the previous review.
- Simpson, Thm 8.7.3 of the printed book: only the arXiv numbering (Thm 9.9.7) was read.
- HTT, Prop. A.2.3.1 (diagram lost in the text read) and Def. A.2.6.1 (not opened).

## Source issues

- **Misprint** in GKR at Proposition 2.3 (2), arXiv version: the source says the left-lifted model structure exists on `C`; it should be on `K`, the source of the left adjoint `V`; affects nothing.
- **Gap** in Rosicky at Remark 5.2 (2), arXiv v2: the source says the weak equivalences of an accessible model category are accessible and accessibly embedded, as a pullback of the trivial fibrations; it should justify that the trivial fibrations are closed under sufficiently filtered colimits; affects nothing.

## For the human reviewers

- **Scope.** Open pull request #2269 adds the same folder and conflicts with this one in `ModelCategories/README.md`, `ModelCategories/Suggested.lean` and the family index; the description says this series "will eventually supersede #2269". Which text merges is decided in neither.
- **Licence.** Cisinski and HTT were read from their authors' pages; Rezk's note and Joyal's CRM notes are unpublished and are cited for §4.3.2 and §2.3.2.
- **Not tested.** Hovey (15 locators) and Hirschhorn could not be read: wording and arrangement were not compared with them. The source with the largest share, Cisinski, was read.
