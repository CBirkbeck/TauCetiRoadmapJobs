# Review of VariationalAnalysisAndMetricRegularity (pull request #2978 at ce03997)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 15 lines changed since `9f89fd2`. Both small corrections of the previous review are repaired: the sufficiency route of the Mordukhovich criterion in 5.4 now works on the intersection of the graph with a closed ball, so that Ekeland's principle and the sum rule of 5.3 apply as stated, and the page of Rockafellar–Wets' Exercise 7.32 is now 266. There is no finding, no small correction and no format note. The four books other than Rockafellar–Wets and Hoffman's paper remain unread, which with three licence questions is left to the human reviewers.

## Previous findings

The previous report had no finding (R); its two small corrections are accounted for here.

- C01 (sum rule applied to the indicator of a graph that is only locally closed) — repaired: "fix a closed ball `B` about `(x₀, y₀)` on which the graph is closed, and let `G` be the intersection of the graph with `B`; `G` is complete and its indicator is lower semicontinuous on the whole space".
- C02 (page of Exercise 7.32) — repaired: "by Rockafellar–Wets, Ex 7.32(c), p. 266".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.4 sufficiency route: `G` = graph ∩ closed ball `B`; indicator of `G` lower semicontinuous | `F x = {x}` for `x < 1`, empty otherwise, at `(0,0)`, `B` of radius `1/2` | graph `{(t,t) : t < 1}` not closed, its indicator fails lower semicontinuity at `(1,1)`; `G = {(t,t) : |t| ≤ 1/(2√2)}` compact | hypotheses of Ekeland and of `limitingSubdiff_add_subset` (both summands lower semicontinuous, never `⊥`) hold for `G` | none |
| 5.4 "at points interior to `B` the limiting normals to `G` are those to the graph" | same `F`; interior point `(t,t)`, endpoint `t = 1/(2√2)` | interior: both cones the line `a + b = 0`; endpoint: `N_G = {a + b ≥ 0}`, larger than the graph's line | true at interior points, false on the boundary: the clause "interior to `B` for large `k`" is needed and present | none |
| 5.4 normal `(a k, -w k)` from Fermat's rule and the sum rule | first summand `‖y - z k‖ + ‖(x,y) - (x̃ k, ỹ k)‖ / k` at `ỹ k ≠ z k` | subgradients `(0, u)` with `‖u‖ = 1` plus a ball of radius `1/k`: `‖a k‖ ≤ 1/k`, `1 - 1/k ≤ ‖w k‖ ≤ 1 + 1/k` | bounds as stated; criterion on the example: `(0, -w)` on the line forces `w = 0`, and `F` is regular at `(0,0)` | none |
| 5.4 criterion, non-regular control | `F x = {x²}` at `(0,0)`, `z k = -ε` | minimum of `|y + ε|` on `G` at `(0,0)`; normal `(0, 1)`, so `0 ∈ D*F(0|0)(w)` with `w ≠ 0` | route detects the failure of regularity | none |
| 2.4 `(a) ⇒ (c)`, equicoercivity for large `n` from Ex 7.32(c) | printed page = page of the cached file − 8 | the exercise begins on cached page 274 (rockafellar-wets line 13537), part (c) at lines 13543–13545: printed p. 266 | locator and use (convex functions epi-converging to a level-bounded limit) agree | none |

The rows for the untouched statements stand as in the previous review, of `9f89fd2`; `Suggested.lean` is unchanged since that head.

- Source locators checked against the text: 1 (Rockafellar–Wets Ex 7.32, number, page and part (c) read); the proof of sufficiency of Thm 9.40 (pp. 382–383) reopened to compare the changed route. The sampled sections other than 2.4 have no changed passage.
- Library declarations opened: `limitingSubdiff_add_subset` in `TauCetiRoadmap/VariationalAnalysisAndMetricRegularity/Suggested.lean` lines 474–480 (both functions `LowerSemicontinuous` on the whole space, as the repaired route now supplies).
- Cross-roadmap citations resolved on main: ConvexAnalysisAndDuality 4.4 (uniqueness of the potential, README lines 754–756) and FirstOrderOptimization 3.2 (README line 328), both named in the changed paragraph of 2.4.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no upward or cyclic edge. No file outside the folder is changed.
- Automatic checks on this head: all passed. Elaboration of `Suggested.lean` at the pins: 38 `sorry` warnings, no error, no other warning.
- Pull request text read against this head: the change touches a proof route and a page number only; the supplier list, the counts (38 `sorry`s) and the imports still agree with the head; nothing to correct.
- Duplication: the change adds no object. A search of the roadmaps on main and at the open heads for coderivatives, the Aubin property, limiting normal cones, Clarke's gradient, Lyusternik–Graves and Painlevé–Kuratowski convergence finds no other owner (only the Beyond list of ConvexAnalysisAndDuality, which hands them to this roadmap).
- Overlap check: read ConvexAnalysisAndDuality, NonlinearProgrammingOptimality, FirstOrderOptimization; one shared object, the uniqueness of a closed convex function from its subdifferential, owner ConvexAnalysisAndDuality 4.4, cited and not restated; the proximal map (FirstOrderOptimization 3.2) and the directional derivative (ConvexAnalysisAndDuality 3.1) are cited as before.

Source independence: changed passages only; 2 passages (the localisation sentences of the sufficiency route of 5.4, the locator sentence of 2.4) compared with 1 source, Rockafellar–Wets, none shared (its proof of sufficiency goes through its Thm 9.13 and uses neither Ekeland's principle nor a sum rule); Mordukhovich, whose proof the route adapts, could not be read; largest share Rockafellar–Wets, about 43 of 78 locators; the change adds, removes or reorders no layer, so the arrangement was not compared again (previous result, by chapter numbers: not one to one).

Research link: Layers 4 and 5 state the regularity and coderivative theory of Rockafellar–Wets (1998), Mordukhovich (2006), Dontchev–Rockafellar (2009) and Ioffe (2017); Layers 1–2 serve OptimalTransport §10.6 and Layer 5 extends VariationalMethods §2.1. Rests on the README's references and downstream section, and on Rockafellar–Wets Chs. 7, 9 and 12 as read.

## Not verifiable

- Mordukhovich 2006 (Thm 4.1, pp. 378–381, Thm 4.5, pp. 382–383, and Lemma 2.32, p. 214, named in the route of 5.4 that the change edits): paywalled; not in the sources cache.
- Clarke 2013, Dontchev–Rockafellar 2009 and Ioffe 2017: paywalled; not in the sources cache; whether the Dontchev–Rockafellar numbers are those of the 2009 printing was not checked.
- Hoffman 1952: the journal's host is in no licence class known to the sources service.
- The README flags no locator as unverified.

## Source issues

- none

## For the human reviewers

- **Not tested.** Rockafellar–Wets (about 43 of 78 locators) was read for locators and for the changed passages only; its table of contents was compared with the layers only through chapter numbers. No other cited text was read.
- **Licence.** The copy of Rockafellar–Wets read is the one in the worker's sources cache, taken from the first author's university page (an address with his initials only); whether that page is an acceptable place is yours to confirm.
- **Licence.** Hoffman 1952 resolves to the journal's government host, which the sources service does not classify.
- **Licence.** The README's section on prior formalization names the author's own repository lean-CKMA for 3.1 and part of 3.5; `clarkeDirDeriv` and `clarkeSubdiff` were not compared with that file, and its licence was not read.
