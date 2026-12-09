# Review of MatroidZetaFunctions (pull request #4817 at fd0f8f3)

**Verdict:** accepted

**Summary.** Accepted: no finding. This incremental re-review covers the 5 README lines changed since `d7a3463`: the [JKU] reference entry and the credits paragraph. The format note of the previous review is repaired in both places, and the change touches no statement, locator or supplier citation. There are no small corrections and no format notes; three points remain for the human reviewers.

## Previous findings

- N01 — repaired: the [JKU] entry now ends "All locators refer to v1. The published JLMS version has DOI 10.1112/jlms.12386."; the closing paragraph reads "Authorship: Jin-Cheng Guu. Original drafting assistance: sol 6.1."

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 constant-shift invariance (`initial_base_shift`; the changed [JKU] entry is its source, Definitions 2.5–2.8) | `U_(1,2)`, `w = (0,1)`, `c = 5`; `U_(1,1) ⊕ loop`, `w = (0,7)`, `c = −3` | base weights `0, 1` → `5, 6`, maximiser `{b}` both sides; single base `{a}`, weight `0` → `−3`, maximiser `{a}` both sides | agree; every base gains `c·r`, so the order of weights is unchanged, loops included | none |
| [JKU] entry, published version | DOI 10.1112/jlms.12386 | "The motivic zeta functions of a matroid", Jensen, Kutler, Usatine, J. London Math. Soc. 103 (2021), 604–632, as resolved in the previous review | the DOI is that article; the entry no longer makes any claim about its numbering | none |

The rows of the previous reviews for the untouched statements (1.2, 2.1, 2.2, 2.3, the Checks and the other two Lean theorems) stand as in the previous review, of `d7a3463`.

- Source locators checked against the text: none new; the diff changes no locator. The text read is arXiv v1 of JKU, as the entry says. The seeded sample (1.1, 1.2, 2.1, 2.2, 2.3) does not fall in the changed passages.
- Library declarations opened at the pin: none new; the diff changes no statement and no library citation.
- Cross-roadmap citations resolved: none added or changed; MatroidOptimization 1.1–1.2 and TuttePolynomialAndArrangements 2.1 stand as resolved before.
- Dependency check: `depcheck: 37 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/MatroidZetaFunctions/Suggested.lean`: three `sorry` warnings, nothing else; the file is unchanged, so the five signatures stand as compared before. No change outside the folder.
- Pull request text: the description names this head, says the revision changes the README only, and states this round's change (the work-status clause removed from the reference, drafting credit kept separate from sources); nothing in it is contradicted by this head.

Overlap check: read TuttePolynomialAndArrangements, MatroidOptimization, SwitchingGamesForestCountsAndBracedGrids, SequencingAndScheduling, MatroidHodgeTheory and MobiusFunctionsOfLattices (scopes as in the previous review; the diff moves no ownership); integral matroid Chow ring and Poincaré duality — owner this roadmap (2.2), cited by MatroidHodgeTheory; weight of a set and bases of maximum weight — owner MatroidOptimization 1.1, cited; characteristic polynomial — owner TuttePolynomialAndArrangements 2.1, cited; the two reduced characteristic-polynomial summation identities — owner this roadmap (2.3).

Source independence: changed passages only; 2 passages compared with 1 source (JKU), none shared (a bibliographic entry and a credit line); largest share JKU, about 19 of 25 locators; the diff adds, removes or reorders no layer, so the contents comparison stands: independent.

Research link: the headline targets are Theorems 3.1, 1.6 and 1.11 of Jensen–Kutler–Usatine (2019), extending motivic Igusa zeta functions of hyperplane arrangements to all matroids, using the Poincaré duality of Adiprasito–Huh–Katz (2018) and the basis of Feichtner–Yuzvinsky (2004), and answering van der Veer's questions; rests on JKU's introduction.

## Not verifiable

- Chambert-Loir–Nicaise–Sebag, Chapter 7 Proposition 3.1.4: a Birkhäuser book with no open copy; the README marks it secondary and 2.3 gives its own construction.
- The numbering of the published version of [JKU] (J. London Math. Soc. 103): paywalled; the README cites arXiv v1 throughout and says so.

## Source issues

- none

## For the human reviewers

- Scope: every JKU locator is to arXiv:1910.01291v1; the README names the published version (J. London Math. Soc. 103 (2021), 604–632, DOI 10.1112/jlms.12386) and its numbering was not compared with v1.
- The README ends with a credits paragraph ("Authorship and sources", last three lines) naming the author and an AI system as drafting assistance; whether that belongs in a roadmap is yours to decide.
- The open roadmap MatroidHodgeTheory cites 2.2 of this roadmap as the owner of the integral Chow ring and Poincaré duality (its foundations table), so it depends on this pull request merging first.
