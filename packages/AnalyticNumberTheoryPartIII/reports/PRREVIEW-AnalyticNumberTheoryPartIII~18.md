# Review of AnalyticNumberTheoryPartIII (pull request #6696 at 7ef63cc)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review accepted (`9fa97cc`), and this round read the pull request's title and description, rewritten since, against the head. Every sentence of the description about this roadmap agrees with the head, so the previous small correction is repaired and no finding exists: the folder is accepted. One small correction (the title still leads with an area whose folder this pull request no longer changes) and one format note carried from the previous review remain, neither blocking; nothing is left for a human to decide.

## C01 — The title leads with "Zeros of L-functions", but the head no longer changes that roadmap

The title reads "Zeros of L-functions and analytic number theory: 4 published theorems in three roadmaps". At this head `TauCetiRoadmap/ZerosOfLFunctions/` is identical to `main` (the diff against `main` touches nine files in five other folders), and none of the four added sections (ArithmeticDirichletSeriesPartII §§0.1b and 4.1a, ExplicitNumberFields §0.7, InductionRestriction §6.2) is a statement about zeros. A reader who opens the pull request from its title looks for a change to ZerosOfLFunctions and finds none; the description, which lists the five roadmaps changed, is right. A title such as "Analytic number theory and representation theory: 4 published theorems in three roadmaps (part of #3027)" would describe the head. This does not concern the folder's text.

## N01 — README.md still gives locators as lines of a text extraction (untouched text)

At least 35 lines of the README cite a source by a line of an extraction, for example "kontorovichtao-pntplus lines 3096–3101 (Theorems 8.1.1–8.1.2)" (13.1, line 1174) and "helfgottplatt2013 lines 27–31" (13.2, line 1268). A reader holding the published text cannot find such a line; where the theorem number is already given it alone would do (for Helfgott–Platt, "§1"). For a separate pull request.

## Previous findings

- C01 of the previous report (the description announced §8.2a and called the files byte-identical to the parent's) — repaired: "AnalyticNumberTheoryPartIII adds no section. Its Scope cites RiemannHypothesisStatementsAndConsequences §3.2a … which no target of the roadmap uses"; "the other six differ from theirs".
- N01 of the previous report (extraction-line locators in untouched text) — not repaired: the folder is unchanged; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (left vs right) | Result | Change |
|---|---|---|---|---|
| 13.2 interval transfer, which the description says `Suggested.lean` drops because the pin proves it (`TauCeti.oddGoldbachUpTo_of_primeGaps`) | Bertrand case `Δ = 2`, `x₀ = 2`, `H = 10` | bound `(10 − 4)·2 + 4 = 16`; `7 = 2+2+3`, `9 = 3+3+3`, `11 = 3+3+5`, `13 = 3+3+7`, `15 = 3+5+7`; odd range to `x₀ + 4 = 6` vacuous | pin's binders and conclusion equal the README's | none |
| Description: "adds no section"; "drops the Layer 13 statements" | folder diff against `main` | headings 0 removed, 0 added; six declarations removed (three definitions, three theorems), all of the former Layer 13 block; 26 `sorry` theorems remain | true | none |
| Description: "Of the 9 files … the other six differ"; "§8.2a … which #3027 still carries" | diff of the whole pull request; the parent pull request's README of this roadmap | 9 files, 5 folders, 4 `Suggested.lean`; parent README has "### 8.2a" (its line 536), Robinson and Titchmarsh Ch. XIV; head has none; 86 differing lines | true | none |
| Description: Scope citations (three-circles, Fejér means) | the two roadmaps on `main` | RiemannHypothesisStatementsAndConsequences has "### 3.2a Hadamard's three-circles theorem"; ToeplitzOperators has "### 1.2 Analytic model, least majorants and uniqueness" in Layer 1 | resolve | none |
| Title | diff against `main` by folder | ZerosOfLFunctions: 0 lines; 4 added sections in 3 roadmaps | count right, area name stale | C01 |

The rows of the previous review for the untouched statements stand as in that review, of `9fa97cc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, "Not owned here" (three-circles) | RiemannHypothesisStatementsAndConsequences §3.2a | yes, on `main` | yes, as in the previous review | unchanged text; a boundary, no target uses it |
| Scope, "Not owned here" (Fejér means) | ToeplitzOperators §1.2 | yes, on `main` | yes, as in the previous review | unchanged text |

- **The change since `9fa97cc`:** 0 lines in the folder. Outside it, `TauCetiRoadmap/ZerosOfLFunctions/` returned to its text on `main`; nothing outside the pull request's five folders differs from `main`.
- **Source locators checked against the text:** 0 new (no passage changed); the seeded sample lies wholly in untouched text.
- **Library declarations opened at the pin:** 8: the four three-circles names (`TauCeti/Analysis/Complex/Annulus/ThreeCircles.lean`), `Nat.factorialFactorCount_sq_sub_isLittleO`, `Nat.factorialFactorCount_self_sub_isLittleO` (`TauCeti/NumberTheory/FactorialFactorization/Asymptotics.lean`), `TauCeti.oddGoldbachUpTo_of_primeGaps`, `TauCeti.EvenGoldbachUpTo.oddGoldbachUpTo_add_three` (`TauCeti/NumberTheory/Goldbach.lean`).
- **Cross-roadmap citations resolved:** 2 (table above). The three `Erdos392.v1.*` names the citation scan cannot find are declarations of the cited IEANTN file, not of the pinned libraries, as the README says.
- **Automatic checks.** The worker's run passed. The dependency check printed `depcheck: 39 roadmaps, 142 edges, 0 problem(s)`: no UPWARD, CYCLE or `moved:` line.
- **Elaboration.** `lake env lean` on `Suggested.lean`: 26 "declaration uses `sorry`" warnings and nothing else; no `set_option`, no `lemma`.
- **Overlaps.** The parent pull request changes this README and conflicts with it; the description states the order (this part first, then `main` merged into the parent). The marking of core roadmaps merges cleanly. No id is dropped; the ids two pull requests add are in other folders.

Overlap check: read ZerosOfLFunctions, ArithmeticDirichletSeriesPartII and AnalyticNumberTheoryPartI (the closest by vocabulary; the third list is empty); nothing shared beyond what the previous review recorded: Hadamard's three-circles theorem is owned by RiemannHypothesisStatementsAndConsequences §3.2a and only cited here.

Source independence: changed passages only; the folder has no changed passage since `9fa97cc`, so 0 passages were compared in this round and the previous comparison stands (5 passages with 3 sources, none shared; largest share `kontorovichtao-pntplus`, about 29 of 100 source citations). No layer was added, removed or reordered, so the contents were not compared again.

Research link: 10.2 is Ingham's transfer from a zero-free region of width `η` to the error `exp(−c ω(x))`, made explicit by Platt–Trudgian (2020). 13.2 is the prime-ladder step behind the verification of ternary Goldbach (Helfgott–Platt 2013, §1). 13.1 is Erdős problem 392 (Alexeev et al. 2025 for the neighbouring problem). Rests on the README and these sources.

## Not verifiable

- The sampled targets 7.1, 7.2, 7.3, 7.4, 8.1, 8.1b, 8.2, 9.1, 9.4, 10.1, 10.2, 10.3, 11.4, 12.1 and 13.2 lie in text unchanged since the accepted head; in this incremental round they were not verified again.
- `montgomeryvaughan2007`, `titchmarsh1986`, `iwanieckowalski2004`, `tenenbaum2015`, `apostol1976`, `hardy1949`, `katznelson2004`, `brown1967`: settled as uncertified; not opened.
- The description's sentences about the other four folders and about roadmaps outside this part were not checked here; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
