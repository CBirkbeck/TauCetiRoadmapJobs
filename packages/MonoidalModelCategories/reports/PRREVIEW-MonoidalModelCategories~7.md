# Review of MonoidalModelCategories (pull request #4665 at ccc1187)
Folder: `TauCetiRoadmap/ModelCategoryTheory/MonoidalModelCategories/`
**Verdict:** accepted

**Summary.** Accepted: no finding. The change since the previous review repoints the gluing lemma used by the recognition theorem §5.1.3 from Part ModelCategories §3.2.5 to §3.3.5, which is correct: §3.2.5 there now asks for all legs to be cofibrations, and §5.1.3 needs the form with one leg a cofibration. There is one small correction, on the description's account of the stack, and no format note. Hovey's book and the older plan in #2269 remain for the human reviewers.

## C01 — The description says the pull request is stacked on #4664 with base `mct/07-enriched-categories`, but this head is built directly on the KanQuillen branch

A reader who follows the description to see what the diff is relative to looks at the wrong branch. At this head the commits of this roadmap sit on the head of `mct/06-kan-quillen`, whose history already contains the EnrichedCategories commit below the KanQuillen commits; `mct/07-enriched-categories` is not an ancestor of this head. Against `mct/06-kan-quillen` the pull request changes exactly this folder and the family index, as the description says.

The sentence to change is "Stacked on #4664 (base `mct/07-enriched-categories`); to be retargeted to `main` once that merges": it would read "Stacked on #4663 (base `mct/06-kan-quillen`)", and the Series list would place EnrichedCategories where the stack now has it, before KanQuillen.

## Previous findings

- none: the previous report, of `d138105`, had no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.1.3 *Needs:* Part ModelCategories §3.3.1, §3.3.5 | skeletal step of HTT Prop. A.3.1.7: span `∐ Δ[n] ⊙ X ← ∐ ∂Δ[n] ⊙ X → sk_{n-1}K ⊙ X` | left leg a cofibration (pushout-product hypothesis, `X` cofibrant); right leg the attaching map, not a cofibration; all objects cofibrant | needs the one-leg form: §3.3.5 (spans of cofibrant objects, legs toward one side cofibrations); §3.2.5 would not apply | none |
| §4.1.3 *Needs:* Part ModelCategories §3.2.5 (kept) | domain of `f □ g`, `f : A ⟶ B`, `g : X ⟶ Y` cofibrations of cofibrant objects | span `A ⊗ Y ← A ⊗ X → B ⊗ X`: both legs cofibrations, three objects cofibrant | all-legs form §3.2.5 suffices | none |
| Supplier contract line for Part ModelCategories | titles at the supplier's head | §3.2.5 "gluing lemma for cofibrant spans" (Cisinski Cor. 2.3.17); §3.3.1 `IsLeftProper`; §3.3.5 "gluing lemma" (Cisinski Cor. 2.3.29) | parentheticals match | none |

Rows for the untouched statements stand as in the previous review, of `d138105`.

- Cross-roadmap citations resolved: all 21 sections of Part ModelCategories that this README cites exist at this head with the cited subject (the supplier changed since `d138105`; §6.1.1, §6.1.3, §6.2.6 changed in notation or dropped a hypothesis, their uses in §3.1.3, §4.5.2, §5.2.2 still fit); §3.3.5 is identical at the head of the supplier's own pull request.
- Source locators checked against the text: none new; the diff changes no locator.
- Elaboration: `Suggested.lean` is unchanged and elaborates with `sorry` as the only warning (10 theorems); no `set_option`, no sorry'd data.
- Automatic checks: all pass, the targeted build included. Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder against the base: only the family index (this Part's entry and the bullet on chain complexes), as the description says.
- Overlap check: read GeneralizedCohomology (main), ModelCategories, KanQuillen (this series, at this head); the changed passages share nothing new: both gluing lemmas are owned by Part ModelCategories (§3.2.5, §3.3.5) and cited; the other shared objects and their owners stand as in the previous review.
- Source independence: changed passages only; the diff adds section numbers and two parenthetical labels, no prose taken from a source (0 passages to compare); largest share Hovey's book, 22 of 77 locators at the earlier count, not readable; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 4 states the model structures of Schwede–Shipley (2000), Hovey (1998) and Lurie, Higher Algebra §4.1.8, §4.5.4, the inputs to rectification of algebras; §4.2.4 is Hess–Kędziorek–Riehl–Shipley (2017); §5.2.4 extends Riehl (2017). Rests on the sources read.

## Not verifiable

- Hovey, *Model Categories* (1999): no legal copy; its locators were not checked against the text.
- Schwede–Shipley in the journal's numbering: only the arXiv version was read at an earlier review; untouched here.
- The uses that "Downstream consumers" attributes to Parts EnrichedHomotopyTheory and BousfieldLocalization: their files were not read.

Automatic checks set aside as false positives: the list of files changed outside the folder since the previous head (the stack was rebuilt on a newer base; against its base the pull request touches only this folder and the family index); the lead that thirteen declarations lost a section binder (the file is unchanged and its elaborated types keep every instance); three phantom declarations read from the words "whose", "on" and "holds," at the start of docstring lines; the lead that `IsLeftQuillenBifunctor.cofibration_map` is found nowhere (this roadmap's `Suggested.lean` declares it).

## Source issues

- none

## For the human reviewers

- Scope overlap: the older open pull request #2269 plans monoidal, enriched and simplicial model categories in `ModelCategoryTheory/SimplicialCategories` Layer 1. The description says this series supersedes it; which plan stands is yours to decide.
- Not tested: Hovey's book carries the largest share of the locators (22 of 77 at the earlier count) and could not be read legally; wording and arrangement were not compared with it.
