# Review of PropositionalSatisfiability (pull request #6528 at ff1922b)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `ff1922b`; this round reads the pull request's title and description against the head. They agree with the head in every sentence that describes the change; the one point is that the description rests part of its evidence on a "staged finite-set module" that is neither in the pull request nor linked. Accepted with no finding; four small corrections (one on the description, three carried from the previous review because the folder did not change) and three carried format notes, none blocking. The scope question about 1.4 stays with the human reviewers.

## C01 — The description cites a "staged finite-set module" that a reader cannot find

The second paragraph under "Sources and implementation scope" says "The staged finite-set module directly imports Tau Ceti's native `Restriction` module and proves the result", that it "carries an Apache-2.0 header", and that it and "the four finite examples" were checked on Lean 4.37.0-rc2. The pull request changes one file, the README (31 lines added); `Suggested.lean` is unchanged and no module is added, and none of the description's links leads to a finite-set module (the linked Lean file is the list-based one over natural numbers). A reader takes the sentence as saying the finite-set proof is part of, or checkable from, this pull request.

Smallest change: link the module at a commit, or say "a finite-set module, not part of this pull request and held in <place>, proves …". It would also help to say in the first paragraph that the change is to the README only and that `Suggested.lean` gains no declaration.

## C02 — Carried (previous C01): 1.4 cites Beame, Impagliazzo, Pitassi and Segerlind without a locator and without a References entry

The README is unchanged (lines 179–181: a bare DOI link beside "Formula caching in DPLL is studied by …"). The description now gives the locator the README lacks, and I read it: Section 2 of the article introduces the cache of unsatisfiable residual formulas in backtracking search, and Figure 3 is the basic caching algorithm (BIPS10 lines 244–264, 273). The article does not state the equality of 1.4, so the sentence should say what it is cited for.

Smallest change: add the entry under References and write, for instance, "residual formulas are cached in backtracking search by Beame, Impagliazzo, Pitassi and Segerlind (Section 2, Figure 3); the equality is proved here."

## C03 — Carried (previous C02): `SatBoundary.residual_eq_of_agree_on_boundary` reads like a library declaration

Unchanged at README line 180: the name is in the code font the README keeps for the pinned libraries and its own Lean file, and "available" suggests it can be imported; it is a theorem over lists of naturals in a repository outside the project. Say "a list-based version over `ℕ` is proved in the author's repository (link)", or leave the credit to the description, which has it.

## C04 — Carried (previous C03), untouched text: the first Check of 4.1 lists two of the three literals the added clause propagates

README line 523, not part of this change: after `{¬z, ¬x}` is added, `{¬y, z}` propagates `¬y` as well. For a separate pull request.

## N01 — Carried: two names in 1.4 do not point where the text says

`CNF.restrict_eq_of_agree_on_boundary` (line 171) is in code font but declared neither in `Suggested.lean` nor in the pinned libraries: call it a proposed name in prose. "`CNF.restrict` from 1.2" (line 169) is the pinned `TauCeti.Propositional.CNF.restrict`; 1.2 names no declaration.

## N02 — Carried: "fixed-order clausal search" (lines 176–177) is not defined

The description says "backtracking search" and "clausal search"; either, or one defining clause, would do in the README.

## N03 — Carried, untouched text: six works credited by name and year have no entry under References

Tseitin 1968, Plaisted and Greenbaum 1986, Robinson 1965, Lee 1967, Davis and Putnam 1960, Kullmann 1999. For a separate pull request.

## Previous findings

- The previous report (of `ff1922b`) had no finding (no R item). Its small corrections C01–C03 and format notes N01–N03 are not repaired, since the folder did not change; they are C02–C04 and N01–N03 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 Checks (cited by the description: "a concrete equality … what fails when either hypothesis is dropped") | `F = {{x,y},{z,w}}`, `U = {x,z,w}`; `(x,z,w)` = (F,T,F), (F,F,T), (F,F,F), (T,T,F), by hand | `{{y}}`, `{{y}}`; `{{y}, ∅}` (`{z,w}` unsatisfied); `∅` against `{{y}}` (boundary `x` differs) | description and Checks agree | none |
| Description: "one milestone, §1.4" | diff against the base | 1 file, 31 insertions, 0 deletions; one heading added; `Suggested.lean` unchanged | true | C01 (say README only) |
| Description: "`CNF.restrict` and `Clause.vars` at the roadmap pin" | manifest pin; library files | pin `f98bd9c`, toolchain 4.37.0-rc1; `restrict` in `Logic/Propositional/Restriction.lean`, `Clause.vars` in `Logic/Propositional/Clause.lean` | true | none |
| Description: checked at Tau Ceti `c363497` on Lean 4.37.0-rc2 | that commit in the Tau Ceti repository | commit exists; toolchain 4.37.0-rc2; `CNF.restrict` there | consistent; the module itself not locatable | C01 |
| Description: BIPS §2 and Figure 3 supply the context | article text from an author's page | §2 heading on article page 9:6; cache of unsatisfiable residual formulas; Fig. 3 on 9:7 | true; no equality of 1.4 in the article | C02 |
| Description: parallel CSLib proposal, Lean 4.33.1, `[propext, Quot.sound]` | the linked issue | title on boundary agreement under CNF restriction; links the same file at `a4b6be7`; 4.33.1; those axioms for the equality | true | none |
| Description: preprint Appendix D | the linked page | Appendix D lists Lean modules; entry for the list-based residual result and a bounded-width SAT entry | true | none |

Statements of the README not listed stand as in the previous review, of `ff1922b`.

- Source locators checked against the text: 2 (BIPS10 Section 2 and Figure 3; BIPS10 lines 244–264, 273). The description's page link `#page=6` is the file page that carries Section 2.
- Library declarations opened at the pin: `TauCeti.Propositional.CNF.restrict` (`TauCeti/Logic/Propositional/Restriction.lean`), `TauCeti.Propositional.Clause.vars` (`TauCeti/Logic/Propositional/Clause.lean`).
- Cross-roadmap citations: 1.4 makes none, so the table `| section | cites | found | states what is used? | note |` has no row; no overlap with an open pull request was reported, and none changes this roadmap.
- Record against the merge base: 31 lines added, none removed; six layers, none removed, retitled or added.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`.
- Automatic checks: all pass except the one name of N01 (a real hit, a format note). Elaboration of `TauCetiRoadmap/PropositionalSatisfiability/Suggested.lean`: 30 `sorry` warnings and nothing else.
- Title "Specify boundary agreement for CNF restriction": describes the change.

Overlap check: read SatisfiabilityComplexity, SequentCalculusAndCutElimination, ModalLogicCompleteness, LovaszLocalLemma; nothing shared (as in the previous review; the folder and the closest-roadmap lists are unchanged in kind).

Source independence: changed passages only; the folder has none. 1 passage (the source paragraph of 1.4) compared with 1 source newly readable (BIPS10 §2), none shared; largest share unchanged (Nieuwenhuis–Oliveras–Tinelli 2006, 17 of 32 locators); contents not compared, since no layer is added.

Research link: Layers 4 and 5 are the abstract DPLL systems of Nieuwenhuis, Oliveras and Tinelli 2006 as formalised by Blanchette, Fleury, Lammich and Weidenbach 2018; Layer 6 is Järvisalo, Heule and Biere 2012 and Wetzler, Heule and Hunt 2014; 1.4 names formula caching (Beame, Impagliazzo, Pitassi and Segerlind 2010). Rests on the README's sources.

## Not verifiable

- The "staged finite-set module" of the description, its Apache-2.0 header and its check on Lean 4.37.0-rc2: no link is given and it is not in the pull request.
- The last ninth of the linked preprint page was not read (the page was read up to its first 100,000 characters, which include Appendix D).

## Source issues

- none

## For the human reviewers

- Scope: the only source for the equality of 1.4 is the pull request author's own list-based Lean file and a preprint on the author's site that says it makes no peer-review claim; the 2010 article gives context only (Section 2), and no roadmap cites 1.4.
- Licence: the name and hypotheses of 1.4 follow `SatBoundary.residual_eq_of_agree_on_boundary` in `ilakkmanoharan/LemmaPilot-evidence` (`research/pnp-resolution-replay/SatBoundary.lean`, line 48); that repository's licence was not read, and the Apache-2.0 module the description mentions could not be located.
