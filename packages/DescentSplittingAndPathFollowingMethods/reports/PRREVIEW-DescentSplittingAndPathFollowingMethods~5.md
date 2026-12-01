# Review of DescentSplittingAndPathFollowingMethods (pull request #3231 at a58153f)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the four lines changed since `3546cc5`: no finding, new or carried, and no small correction or format note. The change turns the name of VariationalAnalysisAndMetricRegularity in the last ownership boundary into a link; that roadmap is on main, its §2.4 is where Moreau envelopes and proximal maps under epi-convergence are stated, and the description already says so. The three Springer books that carry most locators, and the journal numbering of Chambolle–Pock, could still not be read and are left to the human reviewers.

## Questions for the author

- 6.2, forward–backward (line 425): does Bauschke–Combettes, Theorem 26.14(ii), assume `inf θₙ > 0` for `Cxₙ → Cz`? The book was not readable here. The statement is true without it (review of `e441923`), so if the source has the extra hypothesis the item is an adaptation and should carry its route.
- 6.2, Douglas–Rachford (line 432): is the weak convergence of the shadow sequence `J(γB)yₙ` within "Theorem 26.11(i)–(iii)", or a later item of that theorem? Same obstacle.

## Previous findings

The previous report (of `3546cc5`) had no finding, no small correction and no format note; there is nothing to account for. Its two questions for the author are repeated above, since the change does not bear on them.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Boundary sentence changed at lines 675–676: VariationalAnalysisAndMetricRegularity §2.4 owns Moreau envelopes and proximal maps under epi-convergence | that README on main: heading 2.4 at line 294, items at lines 306–319 | envelope `e_λ f` with gradient `(z − P_λ f z)/λ`, `P_λ` cited from FirstOrderOptimization 3.2; epi-convergence ⟺ convergence of `P_λ(f n)` and one envelope value | section and subject as cited; the link target exists on main |
| "there is no overlap", against 5.2 here (`resolvent_subdifferential_eq_prox`, soft-threshold Check, line 390) | `f = \|x\|`, λ = γ = 1, z = 3 and z = ½ | z = 3: resolvent point x = 2 (3 − 2 = 1 ∈ ∂\|·\|(2)), prox = 2, envelope 2 + ½ = 5/2, gradient 1; z = ½: both 0, envelope 1/8, gradient ½ | the two roadmaps agree on the object; §2.4 states no resolvent, Minty or iteration target |

The rows for all other statements stand as in the previous review, of `3546cc5`: the diff changes no statement and `Suggested.lean` is unchanged.

- Source locators checked against the text: none; the changed passage carries no source locator and no target of the seeded sample falls in it.
- Library declarations opened at the pin: none new; the pins are unchanged.
- Cross-roadmap citations resolved: 1 (VariationalAnalysisAndMetricRegularity §2.4, on main); no citation is found nowhere; the five Lean names listed as occurring in neither library are this roadmap's own declarations in `Suggested.lean`.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks rerun on this head: all pass.
- Elaboration of `Suggested.lean` at the pins: 38 `sorry` warnings and nothing else.
- Pull request text against this head: title and description accurate (new roadmap, four suppliers on main, 43 headlines, 38 `sorry`, 5 proved checks, pins); its sentence that VariationalAnalysisAndMetricRegularity is "on main, §2.4 … linked in Scope" is what the head shows.
- Headline theorems and padding: unchanged since the previous review.

Overlap check: read InteriorPointMethods, FirstOrderOptimization, NewtonAndQuasiNewtonMethods (main), NewtonTypeMethodsAndAlgorithmicDifferentiation, ManifoldOptimization, HypergradientsAndBilevelOptimization (open), and VariationalAnalysisAndMetricRegularity §2.4 (main) for the changed sentence; nothing shared. No open pull request changes this roadmap or drops an id it cites, and none is close in the results it names.

Source independence: changed passages only; 1 passage compared with 0 sources (the changed sentence cites a roadmap, not a source; its wording differs from that roadmap's §2.4), none shared; largest share Nesterov 2018, 19 of 53 source mentions; contents not compared again (the diff adds, removes or reorders no layer; Nesterov's text and contents remain unreadable here).

Research link: Layer 7 is Theorem 5.1 of Chambolle–Pock 2016, which rests on Chambolle–Pock 2011 and 2015 (chambollepock2016 lines 2377–2378); Layer 4 is the pair of lower bounds of Nesterov that Chambolle–Pock restate as Theorems 4.3–4.4 (lines 1120–1148); Layer 8 is Nesterov's path-following theory, per the README's locators. Rests on the README and chambollepock2016.

## Not verifiable

- The journal numbering of Chambolle–Pock, *Acta Numerica* 25 (that the display of Algorithm 7 is (5.6) and the metric (5.7), p. 213): only the authors' HAL deposit is readable here.
- Every locator into Nocedal–Wright 2006, Nesterov 2018 and Bauschke–Combettes 2017 (the sampled targets of 2.2, 3.1, 4.2, 5.1, 6.1, 6.2 and 8.1–8.7): Springer books, paywalled, no copy in the sources cache; unchanged from the earlier reviews, which checked the mathematics independently.
- The two source misprints the README reports (Nocedal–Wright, Theorem 3.6; Nesterov, p. 382): the printed text was not seen, so neither is entered under Source issues.
- Boumal, Lemma 6.15, "p. 130": the author's copy says its page numbering differs from the printed book.

## Source issues

- none

## For the human reviewers

- Not tested: Nesterov 2018 has the largest share of locators (19 of 53), then Nocedal–Wright 2006 (15) and Bauschke–Combettes 2017 (13); none could be read, so wording and arrangement were compared only against Chambolle–Pock and Boumal.
- Licence: the README (Prior formalization) names the pull request author's repository lean-NASC, `NASC/Optimization.lean`, with sorried analogues of six targets; it was not fetched, and the declaration names listed there differ from those in `Suggested.lean`.
- Not tested: README lines 463–464 state how the printed *Acta Numerica* article numbers displays (5.6)–(5.7); only the HAL copy was read, where the numbering differs as the README says.
