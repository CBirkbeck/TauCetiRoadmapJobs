# Review of DescentSplittingAndPathFollowingMethods (pull request #3231 at 3546cc5)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the three lines changed since `540018b`: no finding, new or carried, and no small correction or format note. The one small correction of the previous review is repaired: the route of the weak-convergence headline of Layer 7 now says at the locator itself how the journal and the authors' HAL copy number the PDHG metric, and the HAL half of that sentence agrees with the text. The journal half, and the three Springer books that carry most locators, could not be read and are left to the human reviewers.

## Questions for the author

- 6.2, forward–backward (line 425): does Bauschke–Combettes, Theorem 26.14(ii), assume `inf θₙ > 0` for `Cxₙ → Cz`? The book was not readable here. The statement is true without it (review of `e441923`), so if the source has the extra hypothesis the item is an adaptation and should carry its route.
- 6.2, Douglas–Rachford (line 432): is the weak convergence of the shadow sequence `J(γB)yₙ` within "Theorem 26.11(i)–(iii)", or a later item of that theorem? Same obstacle.

## Previous findings

The previous report (of `540018b`) had no finding; its one remark:

- C01 — repaired: lines 462–464 read "the metric M of (5.7), p. 213 … (The journal numbers Algorithm 7 as (5.6) and M as (5.7); the authors' preprint on HAL numbers M as (5.6) and the three-term problem as (5.7).)"

The HAL half is verified: `M` is (5.6) (chambollepock2016 line 2319) and `min f(Kx) + g(x) + h(x)` is (5.7) (line 2341). The journal half is coherent with that copy: there the display of Algorithm 7 is (5.8) (line 2333), so a journal that numbers it (5.6) shifts `M` to (5.7) and the three-term problem to (5.8), and leaves (5.5), (5.9) and (5.10), the other displays the README cites, unchanged. This answers the objection of the previous review, which had not considered the algorithm's display moving. A reader with the open copy is now told where to look. The repair introduces no new problem: no other passage of the README cites (5.6), (5.7) or (5.8).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Route of `pdhg_weakTendsto` (lines 459–464): metric `M = [[1/τ, −K*], [−K, 1/σ]]` positive definite for `τσ‖K‖² < 1` | 1-D, K = 2: (τ, σ) = (¼, ½), (½, ½), (0.2, 1.25) | `det M = 1/(τσ) − K²`: 4 at τσK² = ½ (positive definite); 0 at τσK² = 1 in both other cases (degenerate) | true; strictness needed for the metric, as stated |
| `pdhg_weakTendsto` on the Check's data (`f = u²/2`, `g = (x − 1)²/2`, K = 2) | start (3, −0.7), 400 steps, the three step pairs above | iterates → (0.2, 0.4) in all three; saddle point solves `x − 1 + 2y = 0`, `y = 2x`: (1/5, 2/5) | agrees |
| Locator sentence added at lines 463–464 | HAL copy, displays (5.5)–(5.10) | (5.5) line 2312, `M` (5.6) line 2319, three-term problem (5.7) line 2341, Algorithm 7 display (5.8) line 2333, (5.9) line 2365, (5.10) line 2372 | HAL half true; journal half consistent, unread |

The rows for all other statements stand as in the previous review, of `540018b`: the diff changes no statement and `Suggested.lean` is unchanged.

- Source locators checked against the text: 6 displays of Chambolle–Pock in the HAL copy ((5.5)–(5.10)) and its Algorithm 7; of the seeded sample no target falls in the changed passage.
- Library declarations opened at the pin: none new; the pins are unchanged.
- Cross-roadmap citations resolved: none touched by the change; no citation is found nowhere; the five Lean names listed as occurring in neither library are this roadmap's own declarations in `Suggested.lean`.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks rerun on this head: all pass.
- Elaboration of `Suggested.lean` at the pins: 38 `sorry` warnings and nothing else.
- Pull request text against this head: title and description still accurate (new roadmap, four suppliers on main, 43 headlines, 38 `sorry`, 5 proved checks, pins); the change alters nothing they describe.
- Headline theorems and padding: unchanged since the previous review.

Overlap check: read InteriorPointMethods, FirstOrderOptimization, NewtonAndQuasiNewtonMethods (main), NewtonTypeMethodsAndAlgorithmicDifferentiation, ManifoldOptimization, HypergradientsAndBilevelOptimization (open); nothing shared. No open pull request changes this roadmap or drops an id it cites, none is close in the results it names, and the change touches no ownership statement; the scopes stand as read in the earlier reviews.

Source independence: changed passages only; 1 passage compared with 1 source (chambollepock2016), none shared; largest share Nesterov 2018, 19 of 53 source mentions; contents not compared again (the diff adds, removes or reorders no layer; Nesterov's text and contents remain unreadable here).

Research link: Layer 7 is Theorem 5.1 of Chambolle–Pock 2016, which rests on Chambolle–Pock 2011 and 2015 (chambollepock2016 lines 2377–2378); Layer 4 is the pair of lower bounds of Nesterov that Chambolle–Pock restate as Theorems 4.3–4.4 (lines 1120–1148); Layer 8 is Nesterov's path-following theory, per the README's locators. Rests on the README and chambollepock2016.

## Not verifiable

- The journal numbering of Chambolle–Pock, *Acta Numerica* 25 (that the display of Algorithm 7 is (5.6) and the metric (5.7), p. 213): only the authors' HAL deposit is readable here, so the journal half of the added sentence rests on the author's reading of the printed version.
- Every locator into Nocedal–Wright 2006, Nesterov 2018 and Bauschke–Combettes 2017 (the sampled targets of 2.2, 3.1, 3.2, 4.1, 4.2, 5.1, 6.1, 6.2 and 8.1–8.7): Springer books, paywalled, no copy in the sources cache; unchanged from the earlier reviews, which checked the mathematics independently.
- The two source misprints the README reports (Nocedal–Wright, Theorem 3.6; Nesterov, p. 382): the printed text was not seen, so neither is entered under Source issues.
- Boumal, Lemma 6.15, "p. 130": the author's copy says its page numbering differs from the printed book.

## Source issues

- none

## For the human reviewers

- Not tested: Nesterov 2018 has the largest share of locators (19 of 53), then Nocedal–Wright 2006 (15) and Bauschke–Combettes 2017 (13); none could be read, so wording and arrangement were compared only against Chambolle–Pock and Boumal.
- Licence: the README (Prior formalization) names the pull request author's repository lean-NASC, `NASC/Optimization.lean`, with sorried analogues of six targets; it was not fetched, and the declaration names listed there differ from those in `Suggested.lean`.
- Not tested: README lines 463–464 state how the printed *Acta Numerica* article numbers displays (5.6)–(5.7); only the HAL copy was read, where the numbering differs as the README says.
