# Review of PropositionalSatisfiability (pull request #6528 at d4f0f67)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `ff1922b`: the source paragraph of 1.4 and a new entry under References. The change repairs the three points of the previous review that concerned this pull request's own text (the unlocated citation of Beame, Impagliazzo, Pitassi and Segerlind, the outside declaration name in code font, and the description's unlocatable module), and introduces no new problem. Accepted with no finding; one small correction and three format notes are carried, none blocking. The scope question about 1.4 stays with the human reviewers.

## C01 — Carried, untouched text: the first Check of 4.1 lists two of the three literals the added clause propagates

In the first Check of 4.1 (README line 523), after `{¬z, ¬x}` is added to `{{x}, {¬x, y}, {¬y, z}}`, the literals `x, y, z` are propagated, so `{¬z, ¬x}` gives `¬x` and `¬z`, and then `{¬y, z}` with `¬z` gives `¬y` as well. The sentence names only `¬x` and `¬z`. Not part of this change: for a separate pull request, "makes `¬x`, `¬z` and `¬y` propagated as well".

## N01 — Carried: two names in 1.4 do not point where the text says

`CNF.restrict_eq_of_agree_on_boundary` (line 171) is in code font but is declared neither in `Suggested.lean` nor in the pinned libraries, so a reader who searches for it finds nothing: call it a proposed name in prose. "`CNF.restrict` from 1.2" (line 169) is the pinned `TauCeti.Propositional.CNF.restrict`; 1.2 names no declaration.

## N02 — Carried: "fixed-order clausal search" (line 177) is not defined

The description says "backtracking search" and "clausal search"; either, or one defining clause, would do in the README.

## N03 — Carried, untouched text: six works credited by name and year have no entry under References

Tseitin 1968, Plaisted and Greenbaum 1986, Robinson 1965, Lee 1967, Davis and Putnam 1960, Kullmann 1999. For a separate pull request.

## Previous findings

- The previous report (of `ff1922b`) had no finding (no R item). Its other remarks:
- previous C01 (description, "staged finite-set module") — repaired: the description now opens "This README-only amendment" and says the port `RestrictionBoundary.lean` is "separate" and "held in the author's research archive"; it is still unlinked (see Not verifiable).
- previous C02 (citation without locator or References entry) — repaired: "describe caching residual formulas during DPLL backtracking (2010, §2 and Fig. 3). The membership argument above gives the finite-set equality"; References entry added.
- previous C03 (outside declaration name in code font) — repaired: "Ilakkuvaselvi Manoharan checked a list-based version over `ℕ` in Lean", with the pinned link; the name is gone.
- previous C04 (first Check of 4.1) — not repaired, untouched text: C01 above.
- previous N01, N02, N03 — not repaired: N01, N02, N03 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 equality `F.restrict Mτ = F.restrict Mσ` (cited by the changed paragraph), against the pinned `restrict` (filter clauses disjoint from `M`, then remove negations of `M`) | `F = {{x,y},{z,w}}`, `U = {x,z,w}`; `(x,z,w)` = (F,T,F) and (F,F,T); `U = ∅`; `U ⊇` all variables | `{{y}}` and `{{y}}`; `M = ∅` gives `F` on both sides; no boundary, both satisfy all clauses, `∅` on both sides | holds | none |
| 1.4 Checks, negative controls | (F,F,F); (T,T,F) against (F,T,F) | `{{y}, ∅}` (`{z,w}` falsified, hypothesis fails); `∅` against `{{y}}` (boundary `x` differs) | each hypothesis needed | none |
| Changed sentence: caching of residual formulas, "2010, §2 and Fig. 3" | article text from an author's page | §2 heading on the sixth page of the file (BIPS10 line 244); Fig. 3, the basic caching algorithm, line 273; cache of unsatisfiable residuals, lines 244–264 | supported; the article states no equality of 1.4, and the README no longer suggests it does | none |
| New References entry | running foot and citation line of the article | "Vol. 1, No. 3, Article 9, Pub. date: March 2010"; DOI 10.1145/1714450.1714452 (BIPS10 lines 51, 62) | agrees | none |
| Changed sentence: list-based version over `ℕ` checked in Lean, linked at line 48 | the linked file at commit `a4b6be7` | `Literal := Nat × Bool`, `CNF := List Clause`; `residual_eq_of_agree_on_boundary` begins at line 48, hypotheses: both assignments survive, agree on the boundary | true | none |
| Description against the head | diff against the base | 1 file (README), 35 insertions, 0 deletions, 1 heading added (1.4), `Suggested.lean` unchanged, no layer removed or retitled | "README-only amendment proposes §1.4" true; pins `f98bd9c` as stated | none |

Statements of the README not listed stand as in the previous review, of `ff1922b`.

- Source locators checked against the text: 3 (BIPS10 §2, Fig. 3, the journal data of the new entry).
- Library declarations opened at the pin: `TauCeti.Propositional.CNF.restrict` and `mem_restrict` (`TauCeti/Logic/Propositional/Restriction.lean`), `Clause.vars` (`TauCeti/Logic/Propositional/Clause.lean`).
- Cross-roadmap citations: the changed passages make none (1.4 needs 1.1 and 1.2 of this roadmap), so the table `| section | cites | found | states what is used? | note |` has no row. No open pull request changes this roadmap or drops an id it cites.
- Record against the merge base: 35 lines added, none removed; six layers, none removed, retitled or added.
- Dependency check: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass except the one undeclared code-font name of N01 (a real hit, a format note). Elaboration of `TauCetiRoadmap/PropositionalSatisfiability/Suggested.lean`: 30 `sorry` warnings and nothing else. The diff changes no Lean statement.
- Title "Specify boundary agreement for CNF restriction": describes the change.

Overlap check: read SatisfiabilityComplexity, SequentCalculusAndCutElimination, ModalLogicCompleteness, LovaszLocalLemma; nothing shared (as in the previous review; the closest-roadmap lists are unchanged).

Source independence: changed passages only; 2 passages (the source paragraph of 1.4, the References entry) compared with 1 source (BIPS10 §2), none shared; largest share unchanged (Nieuwenhuis–Oliveras–Tinelli 2006, 17 of 32 locators as counted in the previous review; this change adds one locator, to BIPS10); contents not compared again, since no layer is added, removed or reordered.

Research link: Layers 4 and 5 are the abstract DPLL systems of Nieuwenhuis, Oliveras and Tinelli 2006 as formalised by Blanchette, Fleury, Lammich and Weidenbach 2018; Layer 6 is Järvisalo, Heule and Biere 2012 and Wetzler, Heule and Hunt 2014; 1.4 names formula caching (Beame, Impagliazzo, Pitassi and Segerlind 2010). Rests on the README's sources.

## Not verifiable

- The finite-set port `RestrictionBoundary.lean` of the description, its Apache-2.0 header and its check on Lean 4.37.0-rc2: the description says it is held in the author's archive and gives no link.

## Source issues

- none

## For the human reviewers

- Scope: the only source for the equality of 1.4 is the pull request author's own list-based Lean file (now credited by name in README line 181) and a preprint on the author's site; the 2010 article gives context only (§2), and no roadmap cites 1.4.
- Licence: the hypotheses of 1.4 follow `residual_eq_of_agree_on_boundary` in `ilakkmanoharan/LemmaPilot-evidence` (`research/pnp-resolution-replay/SatBoundary.lean`, line 48), which the README links; that repository's licence was not read, and the Apache-2.0 port the description mentions is not public.
