# Review of AnalysisOnTheSierpinskiGasket (pull request #6617 at 7b54b93)

**Verdict:** accepted

**Summary.** An incremental re-review of the 39 lines changed since `e942623`. Both findings of the previous review are repaired and the repairs are correct: step 2 of the route of 6.3 now rests on the degrees of the non-exit points only, and the contract for the pinned strong Markov property carries the hypothesis that the event lies in the σ-algebra of the stopping time. The Barlow page numbers now agree with the author's copy. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- R01 — repaired: step 2 of the route of 6.3 now says the maps "need not preserve the degrees of the exits" and that the stopped law "depends only on the steps taken from the points of `U(y)` that are not exits"; the counterexample given (`n = 1`, `y = q₁`) is right.
- R02 — repaired: the contract under "From Tau Ceti" reads "a stopping time `τ` of the coordinate filtration and a set `A` of the σ-algebra of `τ`", which is the hypothesis `hA` of the pinned theorem; step 3 of 6.3 names the events it is applied to.
- C01 — repaired: pages 14, 15, 16 in 6.2, 6.3, 6.4, 6.5, 6.6, 6.7, 6.8 and in the reference entry, as printed in the author's copy.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.3 route, step 2 (rewritten) | `n = 1`, `y = q₁`; degrees in `G₂` | `deg p₀ = 2`, `deg q₂ = 4`, `deg q₁ = 4`; neighbours of `q₁` in `G₁` have degrees `2, 2, 4, 4` in `G₂`; non-exit points `F_w(q)` all of degree 4 | example and argument true | none |
| 6.3 `map_skeleton_durations_succ` | `n = 1` (6 points) and `n = 2` (15 points), every `y ∈ V_n`, `d ≤ 10`, exact rationals | exit at neighbour `z` at time `d` has probability `ν{d}/deg_n(y)`, `ν{d} = (1/4)(3/4)^(d−2)`; no other exit | holds | none |
| 6.3 route, step 3 (events named) | `{s_j = y_j, D_(j−1) = d_(j−1), j ≤ k}` | `s_j` is the position at `σ_j`, `D_(j−1) = σ_j − σ_(j−1)`; both measurable for the σ-algebra of `σ_j`, contained in that of `σ_k` as `σ_j ≤ σ_k` | sentence true | none |
| Strong Markov contract | pinned signature | `hA : MeasurableSet[hτ.measurableSpace] A`, `[IsFiniteMeasure ν]`, event `A ∩ {τ ≠ ⊤}`; the control `A = {ω (τ+1) = z}` is now excluded | agrees with the pin | none |
| Barlow pages (6.2–6.8, References) | Bar98 lines 482–606 | printed 14: Def. 2.14 (line 506), Lemma 2.15 (516); 15: (2.9) (535), Lemma 2.16 and proof (540); 16: (2.10) (562), mean and limit, (2.11) (582), Prop. 2.17 (588), `E = 5^n` | all agree | none |

The rows for the untouched statements stand as in the previous review, of `e942623`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.7 | PopulationDynamics 1.5 | yes, on main | yes | only the Barlow page of 6.7 changed; the citation is as in the previous review |

- Source locators checked against the text: 9 in Barlow's notes (author's copy), with their printed pages; all agree. Seeded targets 6.2, 6.3, 6.4, 6.5 fall in changed lines and are covered; the others lie in untouched text.
- Library declarations opened at the pin: 1 (`MeasureTheory.Measure.markovChainLaw_restrict_map_stoppedValue_shift_iterate`, `TauCeti/Probability/MarkovChain/StrongMarkov/Basic.lean`).
- Elaboration of `TauCetiRoadmap/AnalysisOnTheSierpinskiGasket/Suggested.lean` (unchanged since `e942623`): 25 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 36 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed; nothing outside the folder differs from the base.
- Pull request text: unchanged claims (sections 21 → 30, theorems 17 → 25, the supplier PopulationDynamics 1.5) hold at this head; its "§2, pp. 14–16" now agrees with the README.
- Overlap check: read CoverTimeBoundsByEffectiveResistance, ElectricalNetworksAndRandomWalks, MetastabilityAndCapacitiesOfMarkovChains; nothing shared (as in the previous review; the change touches no owned object). The one other open pull request touching this roadmap merges cleanly with this head.
- Source independence: changed passages only; 3 passages compared with 1 source (Barlow's notes), none shared; largest share Kig93, 37 of 47 lines carrying a source key; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 6 is the crossing-time branching structure with which Barlow (1998, §2, Lemma 2.15 to Theorem 2.18) constructs Brownian motion on the gasket; Layers 1 to 5 are the gasket case of Kigami's harmonic calculus (1993). Rests on the README's sources and on Barlow's text as read.

## Not verifiable

- The pages of the published Springer volume (Lecture Notes in Mathematics 1690): only the author's copy was read; the README says its numbering and pages are those of that copy.

## Source issues

- none

## For the human reviewers

- none
