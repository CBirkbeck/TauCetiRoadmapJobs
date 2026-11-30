# Review of CardinalInvariantsOfTopologicalSpaces (pull request #3348 at 680fadc)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the false sentence on outer bases in the route of 3.1) is repaired, and the repaired sentence is true in both of its halves. The small correction and the two format notes of that review are also repaired, and the change introduces no new problem; this review has no finding, no small correction and no format note. The three facts left for the human reviewers stand as before: one source carries every locator, three primary papers are cited unread, and three outside Lean repositories were not opened.

## Previous findings

- R01 — repaired: "A family as above for `{p}` is a neighbourhood basis of `p` (and the interiors of the members of any neighbourhood basis of `p` form such a family), so the hypothesis gives `χ({p}) ≥ κ`" (README lines 295–297).
- C01 — repaired: "Juhász's tract adds `ω` to the density, cellularity, Lindelöf degree and spread" (README line 50); 1.1 now reads "(Definitions 1.6–1.9 with the convention of adding `ω`)" (line 73).
- N01 — repaired: "notes to Chapters 2 and 3 (p. 153)" (README line 496).
- N02 — repaired: "defines networks (its `IsNetwork`)" (README line 425).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.1, repaired sentence of the route, first half (an outer family of `{p}` is a neighbourhood basis) | `[0, 1]`, `p = 0`, `𝒱 = {[0, 1/n)}`; one point; empty `𝒱` | Members open and contain `p`, so lie in `𝓝 p`; each neighbourhood contains an open `U ∋ p`, hence a member. `𝒱 = ∅` excluded: `U = X` needs a member. One point: `𝒱 = {X}`. | true | none |
| 3.1, repaired sentence, second half (interiors of a basis form an outer family) | `[0, 1]`, `p = 0`, basis `{[0, 1/n]}` (no open member) | Interiors `[0, 1/n)` are open, contain `0`; open `U ∋ 0` contains some `[0, 1/n]`, hence its interior. Family size ≤ basis size. | true | none |
| 3.1, use of the sentence: `χ({p}) ≥ κ` | Lean hypothesis `h` of `two_pow_le_mk_of_forall_hasBasis` | A least outer family is a `HasBasis` family `B`, so `κ ≤ #B = χ({p})`; a nonempty closed `F` with `χ(F) < κ` is no singleton. | sound | none |
| Conventions on the source's `+ ω` | Definitions 1.6, 1.7, 1.8, 1.9, 1.14, 1.15 | `+ ω` printed for `d`, `c`, `L`, `s` (Juhasz1983 lines 297, 301, 305, 309); absent for `χ`, `ψ` (lines 335–338, 344–348). README now names exactly the four. | matches | none |
| References, notes locator | printed pages 153, 154 | Notes to Chapters 2 and 3 at Juhasz1983 lines 4534–4562, all on printed p. 153; p. 154 opens with Chapter 4. | matches | none |

The rows for the untouched statements (1.1–1.4, 2.1–2.5, 3.2, 3.3, Erdős–Rado as used) stand as in the previous review, of `c72c261`; the diff changes no statement and does not touch `Suggested.lean`.

- Source locators checked against the text: 7 (Definitions 1.6–1.9, 1.14, 1.15 and the notes page), those the changed passages cite; 1.21 was also opened (hereditary version of a cardinal function, Juhasz1983 lines 424–430).
- Library declarations opened at the pins: none new; the change names none. `IsNetwork` remains absent from the pinned Mathlib and Tau Ceti, as the reworded sentence implies.
- Cross-roadmap citations resolved: none changed; HanfNumbers 0.4 is on main as before.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at this head: no error, `sorry` the only warning (11 theorems); the file is unchanged since `c72c261`.
- Automatic checks: all passed. Changes outside the roadmap folder: none.
- Pull request text read against this head: no sentence contradicted; the change (four wording corrections in the README, no statement, section or supplier changed) leaves nothing it must state.

Overlap check: read SorgenfreyLineAndClassicalCounterexamples, RingsOfContinuousFunctions, MetrizationTheorems, ScatteredSpacesAndCantorBendixsonRank, CantorSetAndCompactMetricSpaces (open) and HanfNumbers (main); nothing shared. The lists are unchanged since the previous review, whose reading of these scopes stands (ScatteredSpacesAndCantorBendixsonRank does not state the theorem of 3.2; HanfNumbers owns Erdős–Rado, cited here).

Source independence: changed passages only; 4 passages compared with 1 source (the Conventions sentence and the parenthesis of 1.1 against Juhasz1983 lines 297–348, the sentence of 3.1 against lines 332–338, the notes locator against lines 4534–4562), none shared; largest share Juhasz1983, all 17 locators; contents not compared again (no layer added, removed or reordered; independent in the previous review).

Research link: The headline bounds are those of Čech–Pospíšil (1938), Hajnal–Juhász (1967) and Arhangel'skii (1969) as stated in Juhász (1983); Juhasz1983 lines 1028–1035 ties the last to the open problem on Lindelöf spaces with points `G_δ` (Shelah 1978), which the README scope names. Rests on the source text and the README scope.

## Not verifiable

- The three outside Lean repositories of the prior-formalization paragraph (formal-conjectures, pibase-lean, Math-Formalization) were not opened: what the README says they contain, and that nothing was taken from them, was not checked.
- Arhangel'skii (1969), Čech–Pospíšil (1938) and Hajnal–Juhász (1967) were not read; the README cites them through Juhász.
- Ownership against open pull requests rests on the previous review's search and on the unchanged overlap lists; the open heads were not read again.

## Source issues

- none

## For the human reviewers

- **Scope.** Every source locator is into one text (Juhasz1983, Mathematical Centre Tracts 123); the headline theorems date from 1938–1969. The three primary papers are listed in References as cited from Juhász and were not read by the author or by this review.
- **Licence.** The README names three public Lean repositories (Apache-2.0 as it reports) and says an implementer may reuse the network lemmas of two for 3.3. This review did not open them, so the declarations of `Suggested.lean` were not compared with theirs.
- **Licence.** Juhasz1983 was read from the CWI institutional repository, which the sources service classed as institutional; the tract carries a 1983 copyright notice of the Mathematisch Centrum (Juhasz1983 line 24).
