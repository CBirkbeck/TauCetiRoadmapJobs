# Review of MatroidZetaFunctions (pull request #4817 at d7a3463)

**Verdict:** accepted

**Summary.** Accepted: no finding. This incremental re-review covers the 12 README lines changed since `5c9250d`: the reason given in 1.1 for repeating the maximum-weight predicate, the ownership sentence of 2.3, the note on the published version of [JKU] and the credits paragraph. Both format notes of the previous review are repaired, the DOI added for [JKU] is the right article, and the two identities of 2.3 that the changed sentence refers to were read again in the source and recomputed. There is one format note, not blocking; three points remain for the human reviewers.

## N01 — Two of the new sentences describe the state of the work, not the mathematics

In the [JKU] entry of "Sources and ownership", "its theorem numbering has not been checked" (line 207) reports an open task; "All locators refer to v1" already says what a reader needs, and the DOI can stand beside it without the clause. In the closing paragraph, "for the original roadmap campaign" (lines 234–235) is likewise a remark about how the text came about. Both would read better without those clauses.

## Previous findings

- N01 — repaired: 1.1 now says the two declarations "are repeated in the Lean file because a roadmap’s declarations cannot be imported", which agrees with the module docstring's "absent at the pins".
- N02 — repaired: 2.3 says "This roadmap proves both."; the closing paragraph separates "Authorship: Jin-Cheng Guu, with sol 6.1 assistance …" from "Mathematical sources: the articles and explicitly qualified textbook citation above."

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.3 first identity, `χ̄_M = [r]_q − Σ_F χ̄_(M/F)` (the changed sentence says this roadmap proves it) | `U_(2,3)`; `U_(1,m)` | `q−2 = (q+1) − 3·1`; `1 = 1 − 0` | agree; JKU Corollary 2.3 (JKU lines 284–289), loopless as stated | none |
| 2.3 second identity, `Σ_F |F| χ̄_(M/F) = |E|[r−1]_q` | `U_(2,3)`; `U_(1,1) ⊕ loop` | `3·1 = 3·[1]_q = 3`; with the loop `1·1 ≠ 2·[0]_q = 0` | agrees for loopless `M`; JKU Corollary 2.4 (JKU lines 290–300) | none |
| [JKU] entry, published version | DOI 10.1112/jlms.12386 in Crossref | "The motivic zeta functions of a matroid", Jensen, Kutler, Usatine, J. London Math. Soc. 103 (2021), 604–632 | the DOI is that article | none |

The rows of the previous reviews for the untouched statements (1.1, 1.2, 2.1, 2.2, the remaining formulas of 2.3, the Checks and the three Lean theorems) stand as in the previous review, of `5c9250d`.

- Source locators checked against the text: 3 (JKU Proposition 2.2, Corollaries 2.3 and 2.4, JKU lines 267–300); the text read is arXiv v1 (JKU line 5), as the new sentence says. The seeded sample (1.1, 1.2, 2.1, 2.2, 2.3) falls in the changed passages at 1.1 (a sentence of commentary, no statement) and 2.3.
- Library declarations opened at the pin: none new; the diff changes no statement and no library citation.
- Cross-roadmap citations resolved: none added or changed; MatroidOptimization 1.1–1.2 and TuttePolynomialAndArrangements 2.1 stand as resolved in the previous review.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/MatroidZetaFunctions/Suggested.lean`: three `sorry` warnings, nothing else; the file is unchanged since `26d1540`, so the five signatures stand as compared there. No change outside the folder.
- Pull request text: the description names this head, says the revision changes the README only, and states the three changes of this round (the import reason, the owned identities, the v1 locators and the separated credit); nothing in it is contradicted by this head.

Overlap check: read TuttePolynomialAndArrangements, MatroidOptimization, SwitchingGamesForestCountsAndBracedGrids, SequencingAndScheduling, MatroidHodgeTheory and MobiusFunctionsOfLattices (scopes as in the previous review; the diff moves no ownership); integral matroid Chow ring and Poincaré duality — owner this roadmap (2.2), cited by MatroidHodgeTheory; weight of a set and bases of maximum weight — owner MatroidOptimization 1.1, cited; characteristic polynomial — owner TuttePolynomialAndArrangements 2.1, cited; the two reduced characteristic-polynomial summation identities — owner this roadmap (2.3).

Source independence: changed passages only; 4 passages compared with 1 source (JKU), none shared; largest share JKU, about 19 of 25 locators; the diff adds, removes or reorders no layer, so the contents comparison stands: independent.

Research link: the headline targets are Theorems 3.1, 1.6 and 1.11 of Jensen–Kutler–Usatine (2019), extending motivic Igusa zeta functions of hyperplane arrangements to all matroids, using the Poincaré duality of Adiprasito–Huh–Katz (2018) and the basis of Feichtner–Yuzvinsky (2004), and answering van der Veer's questions; rests on JKU's introduction.

## Not verifiable

- Chambert-Loir–Nicaise–Sebag, Chapter 7 Proposition 3.1.4: a Birkhäuser book with no open copy; the README marks it secondary and 2.3 gives its own construction.
- The numbering of the published version of [JKU] (J. London Math. Soc. 103): paywalled; the README cites arXiv v1 throughout and says so.

## Source issues

- none

## For the human reviewers

- Scope: every JKU locator is to arXiv:1910.01291v1; the README now names the published version (J. London Math. Soc. 103 (2021), 604–632, DOI 10.1112/jlms.12386) and says its numbering was not compared.
- The README ends with a credits paragraph ("Authorship and sources", lines 232–236) naming the author and an AI system as assistance; whether that belongs in a roadmap is yours to decide.
- The open roadmap MatroidHodgeTheory cites 2.2 of this roadmap as the owner of the integral Chow ring and Poincaré duality (its foundations table), so it depends on this pull request merging first.
