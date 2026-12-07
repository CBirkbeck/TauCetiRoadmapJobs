# Review of DoubleCategoriesOfRelations (pull request #3575 at 61b302b)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of 0 changed lines since `61b302b`, whose subject was the pull request's title and description read against the head; no finding remains. The numbers the previous review asked the description to correct are now right (18 `sorry`, 1197 lines, the citation of CartesianDoubleCategories 4.3, the list of headlines not stated). There are two small corrections, both to the description and neither blocking: it still calls Equipments an open pull request although Equipments is on main, and its list of departures from the sources leaves out the two that 5.3 records. Three facts are left for the human reviewers.

## C01 — The description calls Equipments an open pull request, but it is on main

A reader deciding when this can merge is told there are three suppliers to wait for; there are two. The description says "It builds on three open roadmaps: Equipments (#3572), CartesianDoubleCategories (#3573) and BicategoriesOfRelations (#3574)", gives the merge order "#3572, #3573, #3574, then this pull request", and under the known weaknesses says "Every supplier citation is to a roadmap that is itself an open pull request". `TauCetiRoadmap/Equipments/README.md` is on main, with every section this README cites (0.1, 0.3, 0.4, 1.1–1.5, 2.1–2.5, 3.1, 3.3–3.6, 4.1, 4.2) under the cited number; the description's own dependency list already ticks it.

The text that would be right: "It builds on Equipments, which is on main, and on two open roadmaps, CartesianDoubleCategories (#3573) and BicategoriesOfRelations (#3574) … The merge order is #3573, #3574, then this pull request, then #3577", and in the weaknesses "Two of the three supplier roadmaps are still open pull requests".

## C02 — The description's list of departures from the sources omits those of 5.3

The description says "Three statements differ from the printed sources" and names one statement as the roadmap's own (3.5 on hom-categories). The README records two more, in 5.3 (lines 1008–1018): the proof that the left leg of the tabulator of a partial map is monic replaces the source's argument, which "forms a pullback of `l` along itself without establishing that it exists", and the converse is marked "this roadmap's own statement", [LP, Theorem A.1] being the first item only. A human approver reading the description for what is not in the literature would miss both. Adding one sentence would do: "In 5.3 the converse of [LP, Theorem A.1] is this roadmap's own, and the proof of the theorem itself avoids a pullback the source does not construct."

## Previous findings

The previous report, of `61b302b`, had no finding (no R item) and no format note; its one small correction is accounted for here.

- C01 — repaired: the description now reads "compiles against the repository pin with 18 `sorry`", lists "(1.1, the equivalence of 1.2, 3.1–3.2, 3.4–3.5, Layer 5)" as not stated, gives 1197 lines and cites CartesianDoubleCategories 4.3 in 1.6.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.4, normality of `G` is needed (the departure from [La22, Theorem 6.5] the description cites) | `D` over `Type u` with one loose arrow per pair and one cell per frame | cells `F(s) ⇒ m`: one; cells `s ⇒ G(m)`: `s ≤ (f × g)^* ⊤`, one; `G(U_a) = ⊤ ≠ Δ` for `|a| ≥ 2`; cell `U_a ⇒ U_b` for `f ≠ g` | adjunction exists, `G` not normal, `D` not unit-pure: the Check holds | none |
| Description: "18 `sorry`, all in theorems" | elaboration at the pin | 18 warnings `declaration uses sorry`, each at a `theorem`; no error, no other warning | agrees | none |
| Description: headlines not stated | module docstring of `Suggested.lean` | docstring lists 1.1, 1.2 (equivalence), 3.1–3.2, 3.4–3.5, Layer 5; description lists the same | agrees | none |
| Description: suppliers open | main | Equipments on main; CartesianDoubleCategories, BicategoriesOfRelations, DoubleCategoricalQuantification open, not on main | description out of date | C01 |
| Description: statements that are the roadmap's own | README 3.5, 5.3 | 3.5 hom-categories (line 818) and the converse in 5.3 (line 1018); description names the first only | incomplete | C02 |

The rows for the statements of the folder stand as in the previous review, of `61b302b`: the folder did not change.

- Folder: 0 lines changed since `61b302b`; no file changed outside the folder; the roadmap is not on main, so there is no second copy.
- Description checked against the head sentence by sentence: the six layer bullets against the 43 headings, the three stated departures against README 3.3 (line 697), 3.4 (line 737) and 4.2 (line 875), the Lean paragraph against the 46 declarations, the README length (1197 lines), "uses no Tau Ceti declaration" against the contract "From Tau Ceti".
- Cross-roadmap citations: every Equipments section cited resolves on main under its number; the citations of the two open suppliers resolve at their heads, none found nowhere.
- Dependency check: `depcheck: 50 roadmaps, 217 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 18 `sorry` warnings and nothing else; the single `import Mathlib`; no `set_option`; no sorry'd data.
- Source locators: none newly checked (no passage changed); the sampled targets stand as checked in the earlier reviews.

Overlap check: read DoubleCategoricalQuantification, CartesianDoubleCategories, BicategoriesOfRelations, LogicFibrations, Equipments, MatesDoubleCategories (the scopes as in the previous review; Equipments now on main); pseudo double categories, companions and restriction are owned by Equipments, tabulators, unit-purity and comonoid homomorphisms by CartesianDoubleCategories, relations in a regular category by BicategoriesOfRelations, all cited; division, powers and double ologs are owned here.

Source independence: changed passages only; no passage of the folder changed, so 0 passages compared; largest share La22, as in the previous review; no layer was added, removed or reordered, so the contents were not compared again. CW, GP99 and FS could not be read.

Research link: The headline is Lambert's characterization of `Rel(E)` (2022), refined by Hoshino–Nasu (2025); Layer 1 supplies the modular laws and Frobenius reciprocity that Lambert (2026, preprint) uses for regular fibrations of loose arrows; Layer 5 is the double ologs of Lambert–Patterson (2025). Rests on the README and the four texts read.

## Not verifiable

- [CW] Carboni–Walters: recorded as uncertified (paywalled); cited by the item numbers [La22] and [La26] give and otherwise by section.
- [GP99] Grandis–Paré and [FS] Freyd–Scedrov: not read; untouched by this round.

Automatic checks set aside as false positives: the three reports that `companion`, `conjoint` and `prodLoose` choose their datum (the choice is real, and the module docstring states it and why no statement depends on it); the note that 44 declarations look to have lost a section binder (the elaborated types carry every binder their statements use, as the previous review checked).

## Source issues

- none

## For the human reviewers

- **Licence/scope.** [La26] (arXiv:2608.00913v2) is an unpublished preprint; it is the only source for 1.4 and a source of 1.2 and 1.3 (README, the *Reference* lines of 1.2–1.4).
- **Not tested.** [CW], cited as the origin of the calculus of Layer 1, could not be read; its item numbers are those [La22] and [La26] give, and two locators are by section only.
- **Scope.** The roadmap, two of its three suppliers and its consumer are open pull requests by one author (Equipments is on main); `Suggested.lean` here carries its own copy of the pseudo double category classes, in its own namespace.
