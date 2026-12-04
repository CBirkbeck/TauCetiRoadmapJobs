# Review of StableHomotopyKTheory (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** An incremental re-review of the five lines changed since `80333b9`, and of the pull request's title and description against this head. The change repairs the one small correction of the previous review: "Downstream consumers" and "Scope and ownership" no longer name the roadmap HomotopyTheoryOfCategories, which exists nowhere, and the sentence that replaces the ownership claim is true. The title and description agree with this head for this folder. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review, of `80333b9`, had no finding (no R01).

- Its C01 (the roadmap HomotopyTheoryOfCategories named at README lines 2758, 2768 and 2786) — repaired: the preamble of the consumer table names two consumers, the table has no row for it, and line 2785 reads "Theorem A for an arbitrary basic localizer … are outside this roadmap."

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| Scope paragraph, line 2785: the localizer forms "do not imply" the explicit homotopies, equivalences and contractibility of §§1.10–1.12 and 2.31 | the basic localizer of all functors; the functor ∅ → pt | ∅ → pt lies in that localizer; B∅ = ∅ has 0 components, B(pt) has 1, so B∅ is not contractible and the map is no homotopy equivalence | true: membership in a class gives none of the three conclusions |
| Same paragraph, the sections it cites | §§1.10, 1.11, 1.12 and 2.31 at this head (lines 175, 183, 191, 839) | 1.10 a homotopy from a natural transformation; 1.11 BL, BR homotopy inverse; 1.12 contractibility, with the empty category excluded; 2.31 Theorem A | each section states what the sentence attributes to it |
| Preamble of the consumer table, line 2758: two roadmaps named as consumers | the rows of the table at this head | 5 rows for GeneralAlgebraicKTheory, 1 for GeometryOfNumbersAndQuadraticArithmetic, 0 for any other roadmap | sentence and table agree |
| The removed name HomotopyTheoryOfCategories | this head; main; the merge order; the open roadmap pull requests | 0 occurrences in the folder at this head; no folder of that name on main or at an open head; 0 lines in the merge order; main's only mentions are the three removed lines | no citation left dangling, none broken elsewhere |
| Removed row's content (§§1.21, 2.26, 2.29, 2.30, 2.34) | headings at this head; the GeneralAlgebraicKTheory §§1.1–1.4 row | all five headings present (lines 263, 779, 817, 831, 863); Theorem B "in both comma forms" still stated as owned in the first row | no ownership statement lost with the row |
| Description, "Prose fixes to 18 roadmap READMEs", "three `Suggested.lean` files", "the diff (21 files)" | diff of main against this head | 21 files: 18 READMEs and the `Suggested.lean` of ExpanderGraphs, LinearFormsInLogarithms and LocalVariationalFieldTheory | agrees |
| Description, S7 row, the sentence on this roadmap (repaired link (1); the two sections no longer name the roadmap; the table loses its row; the scope paragraph) | the folder's diff against main | 3 insertions, 4 deletions: the link to the archived OrthogonalSpinGroups, the preamble, the row, the scope paragraph | agrees; every change to the folder is stated |
| Description, "removes no target of a README", for this folder | headings and Lean declarations at the merge base and at this head | 0 headings removed or added; 0 declarations removed, added or restated; 7 layers at both | agrees |

The rows of the previous reviews for untouched statements stand as in the previous review, of `80333b9`.

- Source locators checked against the text: none. The changed passages carry no locator, and the seeded sample lies wholly in untouched text.
- Library declarations opened at the pins: none; the change names no declaration and `Suggested.lean` is unchanged since `80333b9`.
- Cross-roadmap citations resolved: the changed passages cite GeneralAlgebraicKTheory and GeometryOfNumbersAndQuadraticArithmetic, both on main; HomotopyTheoryOfCategories is no longer cited.
- Pull request's text: the title and the quoted description were read against this head; no sentence about this folder is contradicted and no change to this folder is unstated.
- Automatic checks: all passed at this head for this folder; the only lines of a re-run are the files of the other seventeen folders this pull request owns, and nothing changes outside the eighteen folders. Dependency check output: `depcheck: 22 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins with 11 `sorry` warnings and nothing else.
- Record: against the merge base the README loses no layer, heading or item; the removed table row and paragraph belong to "Downstream consumers" and "Scope and ownership", not to a layer, and no other roadmap cites them.
- Overlap check: read GeneralAlgebraicKTheory, GeneralizedCohomology, AlgebraicTopology; nothing shared with respect to the change. No roadmap on main or at an open head states Theorem A for a basic localizer, so declaring it outside this roadmap hands it to no second owner.
- Source independence: changed passages only. Two passages compared (the preamble sentence and the scope paragraph, both ownership prose with no source wording) with 0 sources, none shared; largest share W IV, as an earlier review counted (109 of about 234 lines carrying a locator, not recounted); contents not compared, since no layer is added, removed or reordered.
- Research link: the roadmap is the homotopy foundation of Quillen–Waldhausen algebraic K-theory: Quillen's Theorems A and B and the plus and S⁻¹S constructions (Quillen 1973), Waldhausen's K-theory (1985), and, in §7.31, Pstrągowski's synthetic spectra (2018). This rests on the README's overview and references.

## Not verifiable

- Seeded sample targets 1.18, 1.22, 1.25, 1.27, 1.31, 2.9, 2.12, 3.7, 4.2, 4.12, 5.12, 5.19, 6.2, 7.7 and 7.21: they lie in text unchanged since `80333b9`, so this incremental re-review did not open their locators.
- The description's clause that the pull request of HomotopyTheoryOfCategories "was closed without merging": only its absence from main, the merge order and the open roadmap pull requests was checked, not the closed pull request itself.
- The description beyond the point where its quotation is cut was not read in this round.

## Source issues

- none

## For the human reviewers

- none
