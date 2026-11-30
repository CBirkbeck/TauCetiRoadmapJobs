# Review of DescentSplittingAndPathFollowingMethods (pull request #3231 at 540018b)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the four lines changed since `e441923`: no finding, new or carried. The format note of the previous review is repaired (the overview now says NonlinearProgrammingOptimality "owns" the optimality conditions). Its one small correction is not: the route of the weak-convergence headline of Layer 7 still places the PDHG metric at display (5.7), and the sentence added to the References does not settle it; it is carried as one small correction, which does not block. The three Springer books that carry most locators remain unread and are left to the human reviewers.

## C01 — The metric of the PDHG route is display (5.6), p. 212; "(5.7), p. 213" is the three-term problem, in the journal numbering too as far as it can be checked

In the route of the weak-convergence headline of Layer 7 (README line 462) the text still reads "with the metric M of (5.7), p. 213". The change answers this in the References (line 778) with "display numbers and pages are those of the journal version", which suggests that the journal numbers the metric differently from the open copy. The evidence is against that. In the authors' HAL deposit, which is typeset in the journal's layout with pages 1–159 (journal page = printed page + 160), the metric `M` is (5.6), directly under (5.5) on the page of Algorithm 6 (chambollepock2016 lines 2312–2320), and (5.7) on the next page is the problem `min f(Kx) + g(x) + h(x)` (line 2341). The paper itself refers back to "M in (5.6)" (line 2483). Every other Chambolle–Pock locator of the README agrees with this copy at the same offset: (3.12) p. 178, Theorems 4.3–4.4 p. 187, (5.5) p. 212, Theorem 5.1 with (5.9) p. 213 and (5.10) p. 214; a journal numbering in which `M` were (5.7) while (5.5), (5.9) and (5.10) keep their numbers would need a display inserted between two consecutive ones and another removed. The journal's own pages could not be opened here (see Not verifiable).

Write "in the form (5.5) with the metric M of (5.6), p. 212". If the printed journal does carry the metric as (5.7), say so at line 462 itself, since a reader with the open copy lands on a minimization problem.

## Questions for the author

- 6.2, forward–backward (line 425): does Bauschke–Combettes, Theorem 26.14(ii), assume `inf θₙ > 0` for `Cxₙ → Cz`? The book was not readable here. The statement is true without it (previous review), so if the source has the extra hypothesis the item is an adaptation and should carry its route.
- 6.2, Douglas–Rachford (line 432): is the weak convergence of the shadow sequence `J(γB)yₙ` within "Theorem 26.11(i)–(iii)", or a later item of that theorem? Same obstacle.

## Previous findings

The previous report (of `e441923`) had no finding; its two remarks:

- C01 — not repaired: line 462 still reads "with the metric M of (5.7), p. 213"; the References now add "display numbers and pages are those of the journal version". Carried as C01 above.
- N01 — repaired: line 26 reads "NonlinearProgrammingOptimality owns the optimality conditions that the methods target", in agreement with line 670 ("owns the Karush–Kuhn–Tucker theory; nothing of it is consumed").

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Layer 7 ergodic gap (`pdhg_gap_le`), cited by the changed References line | 1-D: `g = x²/2`, `f = abs`, K=2, start (3, −0.7); τ=σ=½ and τ=¼, σ=½; k=1,2,5,50,400; grid of (x,y) | max of lhs − rhs: −0.0397 at `τσK² = 1`; −0.0773 at `τσK² = ½`; iterates → (0,0) | true; matches (5.10) |
| Layer 7 route of `pdhg_weakTendsto` (C01) | displays (5.5)–(5.7); metric at K=2 | `det M = 1/(τσ) − K²`: 0 at τ=σ=½, 4 at τ=¼, σ=½; M at (5.6), journal p. 212; (5.7) is a minimization problem, p. 213 | mathematics true; locator wrong |
| Overview, line 26 (N01) | NonlinearProgrammingOptimality on main; Scope line 670; supplier contracts | main README: Fritz John and multiplier theorems; no `### From NonlinearProgrammingOptimality`; no `*Needs:*` names it | "owns" correct, no supplier edge |

The rows for all other statements stand as in the previous review, of `e441923`: the diff changes no statement and `Suggested.lean` is unchanged.

- Source locators checked against the text: 9 in Chambolle–Pock ((3.12), (3.15), Theorems 4.3 and 4.4, Algorithm 6, (5.5), (5.6), (5.7), Theorem 5.1 with (5.9)–(5.10)), each with its journal page computed from the HAL page; 1 wrong (C01). Of the seeded sample, only Layer 7's neighbours fall in the changed passages; the sampled targets themselves are untouched.
- Library declarations opened at the pin: none new; pins unchanged (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`), as the description says.
- Cross-roadmap citations resolved: NonlinearProgrammingOptimality on main (the one the change touches); no citation found nowhere; the five Lean names listed as occurring nowhere in the libraries are this roadmap's own declarations in `Suggested.lean`.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks rerun on this head: all pass.
- Elaboration of `Suggested.lean` at the pins: 38 `sorry` warnings and nothing else.
- Pull request text against this head: title and description unchanged and still accurate (new roadmap, four suppliers on main, 43 headlines, 38 `sorry`, 5 proved checks, pins); the change alters nothing they describe.
- Headline theorems and padding: unchanged since the previous review (38 stated, none declared not statable; the five proved statements are marked as checks).

Overlap check: read InteriorPointMethods, FirstOrderOptimization, NewtonAndQuasiNewtonMethods (main), NewtonTypeMethodsAndAlgorithmicDifferentiation, VariationalAnalysisAndMetricRegularity, ManifoldOptimization (open); nothing shared. No open pull request changes this roadmap, drops an id it cites, or is close in the results it names; the scopes stand as read in the previous review, and the change touches no ownership statement other than the wording of line 26.

Source independence: changed passages only; 2 passages compared with 1 source (chambollepock2016), none shared; largest share Nesterov 2018, 19 of 53 source mentions; contents not compared again (the diff adds, removes or reorders no layer; Nesterov's text and contents remain unreadable here).

Research link: Layer 7 is Theorem 5.1 of Chambolle–Pock 2016, which rests on Chambolle–Pock 2011 and 2015 (chambollepock2016 lines 2377–2378); Layer 4 is the pair of lower bounds of Nesterov that Chambolle–Pock restate as Theorems 4.3–4.4 (lines 1120–1148); Layer 8 is Nesterov's path-following theory, per the README's locators. Rests on the README and chambollepock2016.

## Not verifiable

- The journal pages of Chambolle–Pock, *Acta Numerica* 25: the sources service reads the DOI only from the authors' HAL deposit and classes the publisher's host as no legal source, so the new sentence "display numbers and pages are those of the journal version" was checked only through the HAL copy and the paper's internal cross-references.
- Every locator into Nocedal–Wright 2006, Nesterov 2018 and Bauschke–Combettes 2017 (the sampled targets of 2.2, 3.1, 3.2, 4.1, 4.2, 5.1, 6.1, 6.2 and 8.1–8.7): Springer books, paywalled, no copy in the sources cache; unchanged from the previous review, which checked the mathematics independently.
- The two source misprints the README reports (Nocedal–Wright, Theorem 3.6; Nesterov, p. 382): the printed text was not seen, so neither is entered under Source issues.
- Boumal, Lemma 6.15, "p. 130": the author's copy says its page numbering differs from the printed book.

## Source issues

- none

## For the human reviewers

- Not tested: Nesterov 2018 has the largest share of locators (19 of 53), then Nocedal–Wright 2006 (15) and Bauschke–Combettes 2017 (13); none could be read, so wording and arrangement were compared only against Chambolle–Pock and Boumal.
- Licence: the README (Prior formalization) names the pull request author's repository lean-NASC, `NASC/Optimization.lean`, with sorried analogues of six targets; it was not fetched, and the declaration names listed there differ from those in `Suggested.lean`.
