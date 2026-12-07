# Review of DoubleCategoriesOfRelations (pull request #3575 at 701491c)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 13 lines changed since `61b302b` (the predicate of 0.1 renamed to `IsDiscreteObject` in both files, and three citations of Carboni–Walters given by item), and no finding remains. The rename is consistent between the README and the Lean file and the file still elaborates with 18 `sorry` and nothing else; both small corrections of the previous review are repaired in the description. There is one small correction, to the description's line count, and no format note. Four facts are left for the human reviewers.

## C01 — The description gives the README's length as 1197 lines; it is 1196

Under the known weaknesses the description says "The README is 1197 lines, above the 600 to 1000 line guideline." The last change shortened the reference entry for [CW] by one line, so `TauCetiRoadmap/DoubleCategoriesOfRelations/README.md` now has 1196 lines. The text that would be right: "The README is 1196 lines".

## Previous findings

The previous report, of `61b302b`, had no finding (no R item) and no format note; its two small corrections are accounted for here.

- C01 — repaired: the description now reads "It builds on Equipments, which is on main, and on two open roadmaps", gives the order "#3573, #3574, then this pull request, then #3577" and says "Two of the three supplier roadmaps are still open pull requests".
- C02 — repaired: the description now adds "In 5.3 the converse of [LP, Theorem A.1] is this roadmap's own, and the proof of the theorem itself avoids a pullback the source does not construct."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 `IsDiscreteObject x` (renamed; body unchanged): `Δ^* ⊙ Δ_! ≅ δ₁_! ⊙ δ₂^*` | relations on a set `X`; `X` empty; `X` a point | left: `(a,b)~(c,d)` iff `a=b=c=d`; right: `(a,b,b)=(c,c,d)` iff `a=c=b=d`; equal. Empty: both empty. Point: both total | holds, agrees with the Check of 0.1 | none |
| 0.1 `IsDoubleCategoryOfRelations` (field renamed `isDiscreteObject`) | elaborated type of the predicate | `{D} [Category D] [PseudoDoubleCategory D] [HasFiniteProducts D] [IsEquipment D] → D → Prop`; class extends `IsFlat`, `IsEquipment`, `IsCartesian` | README's "flat cartesian equipment, every object discrete" | none |
| 0.1 negative control: spans of sets | `SpanDbl (Type u)`, `X` with two elements | Frobenius isomorphism holds (both apexes `X`); two distinct cells between parallel spans exist, so not flat | not a double category of relations, as the Check says | none |
| 2.1: functional completeness is [CW, Definition 3.1] | [HN, Definition 4.3.1, Remark 4.3.2] | HN attributes its Definition 4.3.1 to that item of CW and compares the two notions in Remark 4.3.2 (HN lines 3249–3259) | locator supported by a second source | none |
| 1.3: [CW, Theorem 2.4, Remarks 2.9(ii)] | [La22, proof after Lemma 2.9], [La26, Proposition 10.2] | La22 cites item 2.9(ii) of CW for the modular law (La22 line 523) and Theorem 2.4 (line 518); La26 cites Theorem 2.4 (lines 1353, 1368) | item numbers supported; the plural heading is CW's own, not readable here | none |
| Description: "18 `sorry`, all in theorems" | elaboration at the pin | 18 warnings `declaration uses sorry`, each at a `theorem`; no error | agrees | none |
| Description: "The README is 1197 lines" | line count at the head | 1196 | out of date by one | C01 |

The rows for the untouched statements stand as in the previous review, of `61b302b`.

- Folder: 13 lines changed since `61b302b` (6 insertions, 7 deletions) in `README.md` and `Suggested.lean`; no file changed outside the folder; the roadmap is not on main, so there is no second copy.
- Rename: no occurrence of the old name remains in either file; the README's one backticked use (API of 0.1) matches the Lean declaration; the name is declared in neither pinned library; BicategoriesOfRelations declares a predicate of the same short name in its own namespace `TauCetiRoadmap.BicategoriesOfRelations`, so no fully qualified name is shared.
- Source locators checked: 2 changed locators into [CW], each against the two readable sources that cite the item (La22, La26, HN); the remaining [CW] locators (Definition 2.1, Theorem 3.5) are likewise as HN gives them (HN lines 999, 3246, 3265).
- Cross-roadmap citations: none found unresolved; no citation changed.
- Dependency check: `depcheck: 51 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 18 `sorry` warnings and nothing else; the single `import Mathlib`; no `set_option`; no sorry'd data.
- Description read against the head sentence by sentence: suppliers and merge order, the departures from the sources, the Lean paragraph (46 declarations, 18 `sorry`), the list of headlines not stated; only the line count is off.

Overlap check: read DoubleCategoricalQuantification, CartesianDoubleCategories, BicategoriesOfRelations, LogicFibrations, Equipments, MatesDoubleCategories (scopes as in the previous review; nothing in them changed what is shared); pseudo double categories, companions and restriction are owned by Equipments, tabulators, unit-purity and comonoid homomorphisms by CartesianDoubleCategories, relations in a regular category and discreteness of an object of a cartesian bicategory by BicategoriesOfRelations, all cited; discreteness in a cartesian equipment, division, powers and double ologs are owned here.

Source independence: changed passages only; 3 passages compared with 3 sources (La22, La26, HN), none shared (the changes are a declaration name and locators); largest share La22, as in the previous review; no layer was added, removed or reordered, so the contents were not compared again. CW, GP99 and FS could not be read.

Research link: The headline is Lambert's characterization of `Rel(E)` (2022), refined by Hoshino–Nasu (2025); Layer 1 supplies the modular laws and Frobenius reciprocity that Lambert (2026, preprint) uses for regular fibrations of loose arrows; Layer 5 is the double ologs of Lambert–Patterson (2025). Rests on the README and the four texts read.

## Not verifiable

- [CW] Carboni–Walters: recorded as uncertified (paywalled). The item numbers 2.1, 2.4, 2.9(ii), 3.1 and 3.5 agree with what La22, La26 and HN cite; whether the heading of 2.9 is "Remarks", and the locators §1, Theorem 1.6 and Lemma 2.5, could not be read.
- [GP99] Grandis–Paré and [FS] Freyd–Scedrov: not read; untouched by this round.

Automatic checks set aside as false positives: the three reports that `companion`, `conjoint` and `prodLoose` choose their datum (the choice is real, and the module docstring states it and why no statement depends on it); the note that 44 declarations look to have lost a section binder (the elaborated types carry every binder their statements use; the renamed predicate carries `[IsEquipment D]` in its own signature).

## Source issues

- none

## For the human reviewers

- **Licence/scope.** [La26] (arXiv:2608.00913v2) is an unpublished preprint; it is the only source for 1.4 and a source of 1.2 and 1.3 (README, the *Reference* lines of 1.2–1.4).
- **Licence.** The description says the [CW] item numbers "were checked by the model against an OCR text of a scanned copy, not the publisher's version"; where that scan came from is not stated.
- **Not tested.** [CW], cited as the origin of the calculus of Layer 1, could not be read here; five of its item numbers agree with La22, La26 and HN, three locators (§1, Theorem 1.6, Lemma 2.5) are unchecked.
- **Scope.** The roadmap, two of its three suppliers and its consumer are open pull requests by one author (Equipments is on main); `Suggested.lean` here carries its own copy of the pseudo double category classes, in its own namespace.
