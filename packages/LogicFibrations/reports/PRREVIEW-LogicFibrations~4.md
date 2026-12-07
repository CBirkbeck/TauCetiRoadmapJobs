# Review of LogicFibrations (pull request #3576 at 73a443f)

**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of the 24 lines changed since `9c9a4cf`. The previous review had no findings; its small correction (two redundant hypotheses of 4.2 (3)) and its format note (`Eq(J)` in the codomain fibration) are both repaired, and the restated part (3) is true and agrees between the README and `Suggested.lean`. There is one small correction, to a line count in the pull request's description, and no format note. As before, no cited text could be read from a legal place, which is left to the human reviewers.

## C01 — The description gives the README's length as 1419 lines; at this head it is 1422

Under "Known weaknesses" the description says "The README is 1419 lines". The rewording of 4.2 (3) added three lines, so the file is 1422 lines long. "The README is 1422 lines" (or "about 1400 lines") would be right. Nothing else in the title or the description is changed by this head: the description names the three parts of the recognition theorem without their hypotheses, and the count of seven admitted theorems stands.

## Previous findings

- none — the previous report (of `9c9a4cf`) had no finding R01, R02, …. Its small correction C01 is repaired: 4.2 (3) now reads "Frobenius and distributivity are not hypotheses of (3): they follow from the fibred exponentials, as in 4.1", and `hF`, `hD` are gone from `isFirstOrderFibration_of_coproductAlong`. Its format note N01 is repaired: the first Check of 5.4 reads "The coproduct of `⊤` along `Δ_J` in the codomain fibration is `Δ_J : J ⟶ J ⊗ J`".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2 (3), README and `isFirstOrderFibration_of_coproductAlong` | each clause of `IsFirstOrderFibration` from the remaining hypotheses; `Fam(N₅)`; `Fam(H)`, `H` a frame | Frobenius: `c.isFrobenius_iff_isIso_expComparison.2 fun Y => PreservesFibredExponentials.isIso_expComparison u Y` elaborates; distributivity: `IsCartesianDistributive.of_isMonoidalLeftDistrib` elaborates on a `MonoidalClosed` fibre | true without `hF`, `hD` | none |
| 4.2 (3), the other clauses | projection, diagonal and transposed projection squares | all three are pullbacks, so `hBC` gives simple coproducts and equality; 2.3 turns coproduct Beck–Chevalley of the flipped square into product Beck–Chevalley | true | none |
| 4.2 (3) against 4.1's second Check | `Fam(N₅)`, `Bool → Unit` | `N₅` is not distributive, hence not Heyting: the fibred-exponentials hypothesis fails, so (3) does not make `Fam(N₅)` first-order; no contradiction with Frobenius failing there | consistent | none |
| 4.2 proof-route sentence | 2.5, 1.2's first Check, 2.3 | 2.5 states Frobenius ⇔ preservation of exponentials; 1.2's first Check is "cartesian closed with finite coproducts is distributive"; 2.3 is the mate correspondence | citations resolve | none |
| 5.4, first Check | `C = Type`, `J = Bool` | `⊤` of `Over J` is `𝟙 J`; `Over.map Δ_J` sends it to `Δ_J`; its image is `{(j, j') ∣ j = j'}`, the value `Eq(J)(j, j') = ⨆ (_ : j = j'), ⊤` of 5.2 | true | none |

The rows for the untouched statements stand as in the previous review, of `9c9a4cf`.

- Elaboration of `Suggested.lean`: succeeds; seven `sorry` warnings (lines 175, 351, 361, 376, 389, 394, 412), all theorems; one `import Mathlib`, no `set_option`, no admitted definition.
- `#check @isFirstOrderFibration_of_coproductAlong` on a probe copy: binders `[HasFibers p] [p.IsFibered]`, chosen products on the fibres and on the base, `MonoidalClosed` fibres, `[IsPreorderFibration p] [HasFibredFiniteProducts p] [HasFibredFiniteCoproducts p] [PreservesFibredExponentials p]`, then `h`, `hBC`, `hP`; equal to the README's hypotheses of (3).
- One-tactic probe of the changed theorem: `infer_instance`, `simp`, `constructor <;> simp_all` and the anonymous constructor all fail (no `IsCoherentFibration p` instance).
- Library declarations opened at the pin: `IsCartesianDistributive.of_isMonoidalLeftDistrib` (`CategoryTheory/Distributive/Cartesian.lean`), `MonoidalClosed.isMonoidalLeftDistrib` (`CategoryTheory/Distributive/Monoidal.lean`).
- Texts that cite 4.2 read against the new (3): the overview, 5.2 (`Fam(H)` for a frame is first-order "by 4.2": Heyting fibres and products along every map are stated there), 5.3 (coherent case, part (2), unchanged), and the consumer paragraph for DoubleCategoricalQuantification; none names the dropped hypotheses.
- Dependency check: `depcheck: 50 roadmaps, 218 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder. The worker's automatic checks all passed.
- Source locators checked against the text: 0 (the changed passages add no locator; 4.2's reference, Jacobs Definition 4.2.1 and §4.2, is unchanged and unreadable, as below).

Overlap check: read DoubleCategoricalQuantification, BicategoriesOfRelations, DoubleCategoriesOfRelations, CartesianDoubleCategories, Equipments, SequentCalculusAndCutElimination and FunctorOfPoints as in the previous review; the change touches no shared object. Reindexing functors and the pseudofunctor of fibres: owner FunctorOfPoints 1.1–1.2, cited. The Beck–Chevalley equality for `Subobject.exists` and `Regular (Type u)`: owner BicategoriesOfRelations 4.1, 4.4, cited. Nothing else shared.

Source independence: changed passages only; 2 passages compared with 0 sources (no cited text could be read legally); largest share Jacobs 1999, 38 of 44 locators; contents not opened, and the diff adds, removes or reorders no layer.

Research link: the classes of 4.1 and soundness (6.5) are the fibred semantics of predicate logic of Jacobs 1999 after Lawvere 1969, 1970; Lambert (arXiv:2608.00913) proves that double categories of relations are regular, coherent and first-order fibrations in the sense of Jacobs's Definition 4.2.1. Rests on the README and that preprint.

## Not verifiable

- Jacobs, *Categorical Logic and Type Theory* (1999): all 38 locators, including every sampled target and the reference of 4.2; paywalled, no other legal copy found.
- Lawvere, *Equality in hyperdoctrines* (1970): 5 locators (2.4, 2.5, 3.2, 3.3, 5.2); the publisher's page refused access.
- Lawvere, *Adjointness in foundations* (reprint): background reference only; its host is in no licence class of the sources service.
- Gran 2021: cited only as the reference of Mathlib's `Regular`; not read.

## Source issues

- none

## For the human reviewers

- Not tested: Jacobs 1999 carries 38 of 44 locators and could not be read legally; wording and arrangement were not compared with it. The description says item numbers after Definition 4.2.1 were not checked by the author either.
- Licence: the folder has no source manifest; Jacobs 1999 and Lawvere 1970 are behind paywalls, and the reprint of Lawvere 1969 is on a journal host the sources service does not classify.
- Scope: the subject is categorical logic (fibrations for first-order logic); the README's sources are a 1999 monograph and papers of 1969–1970, and its one named consumer is an open roadmap by the same author.
