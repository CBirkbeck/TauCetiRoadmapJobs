# Review of PropositionalSatisfiability (pull request #6528 at ff1922b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 31 changed lines since `b2acf25`. The new section 1.4 was checked in full: its statement was re-derived by hand and written against the pinned `TauCeti.Propositional.CNF.restrict`, where it elaborates, and the four residual formulas of its two Checks were evaluated there and agree with the text. Accepted with no finding; three small corrections (two on how 1.4 cites its sources, one in untouched text) and three format notes, none blocking. Whether a lemma whose only source is the author's own unpublished Lean file, and which no roadmap consumes, belongs in the roadmap is left to the human reviewers.

## C01 — The paragraph on sources in 1.4 cites Beame, Impagliazzo, Pitassi and Segerlind without a locator, without a References entry and for no statement

A reader cannot tell whether the equality of 1.4 is being attributed to that article or whether it is named only as the place where residual formulas are cached. In the paragraph after the statement (README lines 179–181) the article appears as a bare DOI link beside the sentence "Formula caching in DPLL is studied by Beame, Impagliazzo, Pitassi and Segerlind"; every other source of the README has an entry under References and is cited with a theorem or section number. The DOI does resolve to that article (ACM Trans. Comput. Theory 1 (3), 2010), and the statement of 1.4 does not depend on it: it follows from 1.1 and 1.2 by the route the section gives, which I checked.

Smallest change: add the entry under References in the form of the others, and say in 1.4 what the article is cited for, with its section number (for instance "the residual formulas cached there are restrictions in the sense of 1.2 (Section n)"), ending the sentence with "(Proved here.)" as the other units of Layer 1 do.

## C02 — `SatBoundary.residual_eq_of_agree_on_boundary` is written like a library declaration, but it lives in an external personal repository

"A checked list-based version of the equality is available as `SatBoundary.residual_eq_of_agree_on_boundary`" (README line 180) uses the code font the README reserves for declarations of Lean core, Mathlib, Tau Ceti and its own Lean file, and "available" suggests an implementer can import it. Neither pinned library contains that name; it is a theorem over `Nat`-indexed lists in the linked file of a repository outside the project (I opened it at the linked commit, line 48: it has the two satisfaction hypotheses and the boundary agreement, as the description says). A README that is the record of the library should not read as if that file were part of it.

Smallest change: say where it is, for example "a list-based version over `ℕ` is proved in the author's repository (link)", without the code-font name; or keep the credit in the pull request's description, which already has it.

## C03 — Untouched text: README, first Check of 4.1 (line 523), lists two of the three literals that the added clause makes propagated

This is not part of the change and needs no repair here. After `{¬z, ¬x}` is added to `S = {{x}, {¬x, y}, {¬y, z}}`, the clause `{¬y, z}` propagates `¬y` as well once `¬z` is propagated, so the closure is all six literals; the text names `¬x` and `¬z` only. The conclusion drawn is right. For a separate pull request: "makes `¬x`, `¬z` and then `¬y` propagated as well".

## N01 — Two names in 1.4 do not point where the text says

`CNF.restrict_eq_of_agree_on_boundary` (line 171) is in code font but is declared neither in `Suggested.lean` nor in the pinned libraries, so a reader who searches for it finds nothing: call it a proposed name in prose. "Use `CNF.restrict` from 1.2" (line 169): 1.2 defines the restriction by `M` in prose and names no declaration; the name is the pinned `TauCeti.Propositional.CNF.restrict`, and saying so (with its namespace) fixes the pointer.

## N02 — "fixed-order clausal search" is not defined

The last sentence of the statement paragraph (lines 176–177) uses a term the README does not define and its sources' vocabulary (the transition systems of Layers 4 and 5) does not contain. One clause saying what is meant, or "in backtracking search", would do.

## N03 — Untouched text: six works credited by name and year have no entry under References

Tseitin 1968, Plaisted and Greenbaum 1986, Robinson 1965, Lee 1967, Davis and Putnam 1960 and Kullmann 1999 (README lines 325, 373, 399, 427, 845 and Layer 2) are credited in the text and absent from the References. Not part of this change; for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 equality of restrictions | derivation by cases; `U = ∅`; `∅ ∈ F`; tautological clause; statement written against pinned `CNF.restrict` | clause with vars ⊆ `U`: meets `Mτ` and `Mσ`, deleted twice; mixed clause: `C ∩ Mτ = C ∩ Mσ`, same erased literals; `U = ∅`: both sides `F`; `∅ ∈ F`: hypothesis unsatisfiable | holds; elaborates with `sorry` only | none |
| 1.4 boundary definition | `F = {{x,y},{z,w}}`, `U = {x,z,w}` | `x` shares `{x,y}` with `y ∉ U`; `z,w` lie only in `{z,w} ⊆ U`; boundary `{x}` | holds | none |
| 1.4 Check 1 | `(x,z,w) = (F,T,F)` and `(F,F,T)` on `Fin 4`, by `decide` | both restrictions `{{y}}` | holds | none |
| 1.4 Check 2 | `(F,F,F)`; `(T,T,F)` against `(F,T,F)`, by `decide` | `{{y}, ∅}` (clause `{z,w}` unsatisfied); `∅` against `{{y}}` (boundary `x` differs) | holds; each hypothesis shown necessary | none |
| 1.2 restriction by `M` (cited by 1.4) | README wording against `CNF.restrict` at the pin | filter `Disjoint · M`, then `· \ M.image negate`: deletes clauses meeting `M`, erases literals with negation in `M` | agree | N01 |
| List version in the linked file | hypotheses at its line 48 against 1.4 | `survives` for both assignments, agreement on `boundary`; residual drops assigned literals of surviving clauses, all false there | same hypotheses, as the description says | C02 |
| 4.1 first Check (untouched) | closure after adding `{¬z, ¬x}` | `x,y,z,¬x,¬z,¬y`: six literals, text lists five | conclusion right, list short | C03 |

- Source locators checked: the DOI of 1.4 against Crossref (title, four authors, ACM Trans. Comput. Theory 1 (3), 2010, pp. 1–33); the linked Lean file opened at its commit, lines 1–74. The article's text was not readable.
- Library declarations opened at the pin: `TauCeti.Propositional.CNF.restrict`, `mem_restrict`, `models_restrict_iff` (`TauCeti/Logic/Propositional/Restriction.lean`), `Clause.vars`, `CNF.vars`, `Satisfies` (`TauCeti/Logic/Propositional/Clause.lean`); no declaration on boundary agreement in `TauCeti/Logic/Propositional` or in Mathlib.
- Cross-roadmap citations: 1.4 makes none, so the table `| section | cites | found | states what is used? | note |` has no row. No roadmap on main or at an open head cites 1.4; the object search (formula caching, residual formula, boundary agreement) found no other owner.
- Record against the merge base: 31 lines added, none removed; all six layers and every unit keep id and text; 1.4 follows 1.3 at the end of Layer 1, before its Examples; no list line and no file outside the folder changed.
- Dependency check: `depcheck: 35 roadmaps, 132 edges, 0 problem(s)`.
- Elaboration of `TauCetiRoadmap/PropositionalSatisfiability/Suggested.lean` (unchanged by the pull request): 30 `sorry` warnings and nothing else. The probe statement of 1.4 against `TauCeti.Logic.Propositional.Restriction` needed `[DecidableEq V]` only.
- Pull request text against the head: one section added, Tau Ceti's `CNF.restrict` and `Clause.vars` at pin `f98bd9c`, the list version under the same hypotheses: each agrees with the head.
- Previous review (of the pull request that added the roadmap): no findings; its small correction and format note concern untouched text and are C03 and N03 here.

Overlap check: read SatisfiabilityComplexity, SequentCalculusAndCutElimination, ModalLogicCompleteness, LovaszLocalLemma; nothing shared (SatisfiabilityComplexity cites this roadmap's 1.2 for restriction and states no agreement lemma; none of the four owns restriction of clause sets).

Source independence: changed passages only; 2 passages compared with 1 source (the linked Lean file and its docstring), none shared; the Beame–Impagliazzo–Pitassi–Segerlind article could not be read; largest share unchanged (Nieuwenhuis–Oliveras–Tinelli 2006, 17 of 32 locators); contents not compared, since the change adds no layer.

Research link: Layers 4 and 5 are the abstract DPLL systems of Nieuwenhuis, Oliveras and Tinelli 2006 as formalised by Blanchette, Fleury, Lammich and Weidenbach 2018; Layer 6 is Järvisalo, Heule and Biere 2012 and Wetzler, Heule and Hunt 2014; 1.4 names formula caching (Beame, Impagliazzo, Pitassi and Segerlind 2010). Rests on the README's sources.

## Not verifiable

- Beame, Impagliazzo, Pitassi and Segerlind, *Formula caching in DPLL*: the publisher's page refused access and no copy in a legal place was found, so whether it states the equality of 1.4 or a form of it was not checked; the statement was verified directly.

## Source issues

- none

## For the human reviewers

- Scope: the only source for the statement of 1.4 is the pull request author's own Lean file in a personal repository; no refereed source is cited for it with a locator, and no roadmap on main or open cites 1.4.
- Licence: the proposed name and hypotheses of 1.4 follow `SatBoundary.residual_eq_of_agree_on_boundary` in `ilakkmanoharan/LemmaPilot-evidence` (`research/pnp-resolution-replay/SatBoundary.lean`, line 48); that repository's licence was not read.
- Not tested: the wording of 1.4 was not compared with the Beame–Impagliazzo–Pitassi–Segerlind article, which could not be read.
