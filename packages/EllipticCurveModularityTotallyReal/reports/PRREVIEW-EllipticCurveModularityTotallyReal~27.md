# Review of EllipticCurveModularityTotallyReal (pull request #7218 at 13f16e0)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `6898535`: the Silverman94 reference entry now says that the book states the Grössencharacter and Deuring's theorem for curves whose endomorphism ring is the maximal order, and that §4.3 treats every order through ComplexMultiplicationAndExplicitReciprocity §4.1. That answers the one question of the previous review, and the part of the sentence about this roadmap and its supplier is true as checked; accepted, with no finding, no small correction and no format note. The book itself could not be read, and nothing is left for a human to decide.

## Previous findings

- none: the previous report (of `6898535`) had no finding, small correction or format note. Its question on Silverman94 is answered at this head: "Silverman states these for a curve whose endomorphism ring is the maximal order of the CM field; §4.3 treats every order".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Silverman94 entry: "§4.3 treats every order and takes its Hecke character from ComplexMultiplicationAndExplicitReciprocity §4.1" | §4.3 statement and *Needs:*; supplier §4.1 on main | §4.3 assumes only "geometrically CM"; §4.1 takes `E ⊂ End⁰_k(A)` and transports the elliptic character to nonmaximal orders by the CM isogeny | true | none |
| §4.3 (cited by the changed entry), on a nonmaximal order | `y² = x³ − 11x + 14`, `j = 287496 = 66³`, order `ℤ[2i]`; against `y² = x³ − x`, order `ℤ[i]` | `a_p` for p = 3, 5, 7, 13, 17, 29: `0, −2, 0, 6, 2, −10` on both; `−2 = (−1+2i)+(−1−2i)`, norm 5; `6 = (3+2i)+(3−2i)`, norm 13 | one Hecke character of `ℚ(i)` serves both orders, as §4.3 needs | none |
| §4.3, `T ⊄ K` | K = ℚ, `T = ℚ(i)` | `[KT:K] = 2`; `a_p = 0` at the inert p = 3, 7 | consistent with induction from KT | none |

The rows of the previous review for the untouched statements stand as in that review, of `6898535`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| References, Silverman94 entry (for §4.3) | ComplexMultiplicationAndExplicitReciprocity §4.1 | yes (main), "4.1 Attached character, coefficient components and Frobenius" | yes: the algebraic Hecke character of a CM abelian variety, with nonmaximal orders in dimension one, and the one-dimensional Tate components | the same citation as §4.3's own *Needs:* |

- Source locators checked against the text: 0 (the one source the change bears on, Silverman94, is cited by locator alone and was not read).
- Cross-roadmap citations resolved: 1 (ComplexMultiplicationAndExplicitReciprocity §4.1 on main; that folder is unchanged by this pull request).
- Library declarations opened: none; the change touches no Lean statement, and `Suggested.lean` is unchanged since `6898535`.
- Elaboration: `lake env lean` on `Suggested.lean`: one warning, `declaration uses sorry`, on `three_five_switch`.
- Automatic checks: the worker's all passed; my own run reported the same except for the line set aside below. The note on the bare `import Mathlib` is about form and raises no remark.
- Dependency check: `depcheck: 42 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record and pull-request text: no heading, layer or Lean declaration changed; nothing outside the folder changed since `6898535`. The description's sentence on §4.3 and Silverman's Chapter II, §10, still describes the head; the added qualification changes nothing it states.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared by the change. Another open pull request (on the preprint dependence of the three modularity roadmaps) now conflicts with this one in this README; the description's paragraph on shared folders states the rule (the second to merge is rebased onto the first).

Source independence: changed passages only; 1 passage (the added sentence of the Silverman94 entry) compared with 1 supplier section, none shared, and with 0 sources, Silverman94 not being readable; largest share LeHung26, about 18 of 55 locators; contents not compared (no layer added, removed or reordered).

Research link: §4.4 is the totally real modularity theorem of Le Hung (2026, Theorem 1.1), extending Freitas–Le Hung–Siksek (2015, real quadratic fields) and Breuil–Conrad–Diamond–Taylor (2001, ℚ); §§2.4–2.5 are FLHS15 Theorem 3, which EllipticCurveModularity uses over ℚ; rests on the README overview and LeHung26 p.2.

Scope: mainstream mathematics — the change adds no section or target; its new citations are Silverman94 (Springer GTM 151, 1994, not opened) and BCDT01 (J. Amer. Math. Soc., per the running head of the author version). The headline rests on LeHung26, a 2026 draft, with refereed FLHS15 (Invent. Math. 201, 2015) and Kisin09 (Ann. of Math. 170, 2009).

## Not verifiable

- Silverman94, Chapter II, §§9–10: the new sentence says the book states its results for the maximal order. The book is behind the publisher's paywall and is cited by locator alone; not read, so that half of the sentence is not verified against the text. No statement or proof route of §4.3 rests on it.

Automatic checks set aside as false positives: my own run of the checks reported the two files of the EllipticCurveModularity folder as changes outside the roadmap's folder that are not supplier additions; that folder is this pull request's own second roadmap, with its own review, so the report is dropped.

## Source issues

- none

## For the human reviewers

- none
