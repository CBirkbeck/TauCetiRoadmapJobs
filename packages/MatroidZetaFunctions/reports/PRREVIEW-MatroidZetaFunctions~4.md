# Review of MatroidZetaFunctions (pull request #4817 at 5c9250d)

**Verdict:** accepted

**Summary.** Accepted: no finding. This incremental re-review covers the 44 lines changed since `26d1540`: the two reduced characteristic-polynomial identities that 2.3 now states and owns were read in the source and recomputed on `U_(1,m)`, `U_(2,3)`, `U_(3,4)` and `U_(1,1) ⊕ loop`, and they hold as stated, with looplessness needed for the second. The small correction and both format notes of the previous review are repaired. There are two format notes, none blocking; two points remain for the human reviewers.

## N01 — The README and the Lean docstring now give different reasons for repeating the maximum-weight predicate

In 1.1 the README says `basisWeight` and `InitialBase` "are repeated in the Lean file as construction interfaces to the supplier" (line 38); the module docstring of `TauCetiRoadmap/MatroidZetaFunctions/Suggested.lean` still says they are repeated "because those supplier declarations are absent at the pins". The docstring's reason is the informative one (a roadmap's module cannot be imported); the README sentence would be clearer if it said the same in timeless words, for example "because a roadmap's declarations cannot be imported".

## N02 — Two sentences of bookkeeping read oddly

In 2.3, "These are zeta-specific owned consequences, not identities asserted supplied by the incidence API" (lines 169–170) would read better as "This roadmap proves both". The closing line "Authorship: Jin-Cheng Guu, sol 6.1, and the articles and explicitly qualified textbook citation above" lists the sources as authors; "Sources: the articles … above" as a separate sentence would be exact.

## Previous findings

- C01 — repaired: 2.3 states both identities "For loopless M, prove here …", derived "from the flats formula of TuttePolynomialAndArrangements §2.1 and Mathlib incidence Möbius inversion", with "[JKU] Proposition 2.2 and Corollaries 2.3–2.4"; the table names Mathlib `IncidenceAlgebra`.
- N01 — repaired: "Theorem 6.19 (integral Poincaré duality), proved with Theorem 6.18 through Lemmas 6.20–6.21 (the latter gives the injectivity/independence step)".
- N02 — repaired: the table says "MatroidOptimization" and "TuttePolynomialAndArrangements" without "main"; the heading is "Construction interfaces"; "Annals of Mathematics 188", "Mathematicae 155", "Mathematics 325, Birkhäuser 2018" are spaced; the credits paragraph is one line (N02 above).

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.3 first identity, `χ̄_M = [r]_q − Σ_F χ̄_(M/F)` | `U_(1,m)`; `U_(2,3)`; `U_(3,4)` | `1 = 1 − 0`; `q−2 = (q+1) − 3·1`; `q²−3q+3 = (q²+q+1) − (4(q−2)+6·1)` | agree | none |
| 2.3 second identity, `Σ_F |F| χ̄_(M/F) = |E|[r−1]_q` | `U_(1,m)`; `U_(2,3)`; `U_(3,4)` | `0 = m·0`; `3·1 = 3·1`; `4(q−2)+6·2 = 4q+4 = 4(1+q)` | agree | none |
| 2.3 identities with a loop (negative control) | `U_(1,1) ⊕ loop`, proper nonempty flat `{l}`, `M/{l} = U_(1,1)` | first: `0 = 1 − 1`; second: `1·1 ≠ 2·[0]_q = 0` | second fails; "For loopless M" is stated | none |
| 2.3 derivation of the second from the first | `M/cl(e)`, loopless of rank `r−1` | first identity there: `Σ_(cl(e) ⊆ F ⊊ E) χ̄_(M/F) = [r−1]_q`; summing over `e` counts each `F` `|F|` times | route sound (JKU lines 296–300) | none |
| Table row, Möbius inversion | Mathlib at the pin | `IncidenceAlgebra.mu`, `moebius_inversion_top`, `moebius_inversion_bot` in `Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean` | exist | none |

The rows of the previous review for the untouched statements (1.1, 1.2, 2.1, 2.2, the remaining formulas of 2.3, the Checks and the three Lean theorems) stand as in the previous review, of `26d1540`.

- Source locators checked against the text: 3 (JKU Proposition 2.2, Corollaries 2.3 and 2.4, JKU lines 267–300: loopless hypothesis, sum over proper nonempty flats, `[n]_q` as at JKU line 261). The seeded sample (1.1, 1.2, 2.1, 2.2, 2.3) falls in the changed passages only at 2.3.
- Library declarations opened at the pin: `IncidenceAlgebra.mu`, `IncidenceAlgebra.moebius_inversion_top`, `IncidenceAlgebra.moebius_inversion_bot` (Mathlib `Combinatorics/Enumerative/IncidenceAlgebra.lean`).
- Cross-roadmap citations resolved on main: TuttePolynomialAndArrangements 2.1 (Whitney form; for loopless `M` the sum over flats with the Möbius function). Contractions `M/F` by flats are loopless, so the formula applies where 2.3 uses it.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/MatroidZetaFunctions/Suggested.lean`: three `sorry` warnings, nothing else; the file is unchanged since `26d1540`, so the five signatures stand as compared there. No change outside the folder.
- Pull request text: the description states the two owned identities, the AHK locator change, that this revision changes the README only and that the pull request adds the three files of the folder; nothing in it is contradicted by this head.

Overlap check: read TuttePolynomialAndArrangements, MatroidOptimization, SwitchingGamesForestCountsAndBracedGrids, SequencingAndScheduling (as in the previous review), and at their open heads MatroidHodgeTheory and MobiusFunctionsOfLattices; integral matroid Chow ring, order-filter rings, pullback and Gysin maps and Poincaré duality — owner this roadmap (2.2); MatroidHodgeTheory cites 2.2 for them and says it assigns itself no second construction; weight of a set and bases of maximum weight — owner MatroidOptimization 1.1, cited; characteristic polynomial — owner TuttePolynomialAndArrangements 2.1, cited; the two reduced characteristic-polynomial summation identities — owner this roadmap (2.3), built on that section and Mathlib's Möbius inversion.

Source independence: changed passages only; 3 passages compared with 1 source (JKU), none shared (the two identities are formulas the mathematics forces); largest share JKU, about 19 of 25 locators; the diff adds, removes or reorders no layer, so the contents comparison stands: independent.

Research link: the headline targets are Theorems 3.1, 1.6 and 1.11 of Jensen–Kutler–Usatine (2019), extending motivic Igusa zeta functions of hyperplane arrangements to all matroids, using the Poincaré duality of Adiprasito–Huh–Katz (2018) and the basis of Feichtner–Yuzvinsky (2004), and answering van der Veer's questions; rests on JKU's introduction.

## Not verifiable

- Chambert-Loir–Nicaise–Sebag, Chapter 7 Proposition 3.1.4: a Birkhäuser book with no open copy; the README marks it secondary and 2.3 gives its own construction.

## Source issues

- none

## For the human reviewers

- Scope: every JKU locator is to arXiv:1910.01291v1; the article is published (J. London Math. Soc., DOI 10.1112/jlms.12386) and the README does not cite that version; agreement of numbering was not checked.
- The README ends with a one-line credits paragraph ("Authorship and sources") naming the author and an AI system; whether that belongs in a roadmap is yours to decide.
- The open roadmap MatroidHodgeTheory cites 2.2 of this roadmap as the owner of the integral Chow ring and Poincaré duality (its foundations table), so it depends on this pull request merging first.
