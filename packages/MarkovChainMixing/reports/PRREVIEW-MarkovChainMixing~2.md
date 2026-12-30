# Review of MarkovChainMixing (pull request #10482 at f5166ff)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `527337b`. The change rewrites one Check of 4.3 (reversibility of the lazy cycle walk at `p = 1`); the new text was recomputed in exact arithmetic for `n = 1, …, 8` and is true in each of its four assertions, where the sentence it replaces was false at `n = 1` and `n = 2`; the cited source was read at its locator and the title, description and fingerprint record agree with the head. Accepted: no finding. There are one small correction and two format notes, all three in untouched text and carried from the previous review, none blocking. One licence point is left for the human reviewers.

## C01 — Untouched text: `TauCetiRoadmap/MarkovChainMixing/README.md`, the *Needs:* line of 6.4, omits two inputs of the stated route for the deviation bound

An implementer following the route of the second item ("compares the law of `X_r` with `π` in total variation and applies Chebyshev's inequality to the stationary chain") needs more than the line lists. The event concerns the whole block `(X_r, …, X_{r+t−1})`, so the route uses (a) that the path seen from time `r` has law `markovChainLaw ((κ ^ r) ∘ₘ ν) κ`, which is Tau Ceti's `MeasureTheory.Measure.markovChainLaw_map_shift_iterate` (`TauCeti/Probability/MarkovChain/MarkovProperty.lean`, present at the pin), and (b) that two path laws with the same kernel are no further apart in total variation than their initial laws. The listed `markovChainLaw_map_eval` gives only the one-time marginal.

This pull request did not write that line and is not asked to change it. For a separate pull request: add the shift lemma to the *Needs:* line and to the Tau Ceti contracts, and state (b) as a bullet of 1.2 or name it in 6.4 as proved there.

## N01 — Untouched text: `TauCetiRoadmap/MarkovChainMixing/README.md`, Conventions, "State spaces" counts one countable statement of 4.1 where there are two

"two statements (1.1 and the first of 4.1) do not use it": in 4.1 both the first bullet and the coupling inequality are stated on a countable `S`. For a separate pull request: "1.1 and the first two of 4.1".

## N02 — Untouched text: `TauCetiRoadmap/MarkovChainMixing/README.md`, first Check of 2.1, needs `p, q > 0`

The two-state chain is introduced in 1.2 with `p + q > 0` only, and the eigenfunction `f₂ = (√(p/q), −√(q/p))` needs both positive. For a separate pull request: add "for `p, q > 0`".

## Verified sound

Previous review (of the pull request that added the roadmap, now on `main`): it had no finding, so there is none to check for repair. Its small correction on the 6.4 *Needs:* line and its two format notes are still in the text, which this change does not touch or affect; they are C01, N01 and N02 above. Its remark on that earlier pull request's description does not concern this one.

Adversarial table (exact rational arithmetic on the matrix `½ I + ½ (p·shift₊ + (1 − p)·shift₋)` on `ZMod n`, uniform `π`, `t` from `0` to `4n² + 4`).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.3 Check, `p = 1`, `n ≥ 3`: detailed balance fails | `n = 3, …, 8` | `P(0,1) = 1/2`, `P(1,0) = 0`; `π(0)P(0,1) = 1/(2n) ≠ 0`; matrix not symmetric for every `n` in range | true | none |
| 4.3 Check, "the bound still holds" at `p = 1` | `n = 3, …, 8`, also `p = 0`, `1/10` | max of `4t·d(t)`: `4/3, 3, 9/2, 27/4, 255/28, 3107/256` against `n² = 9, …, 64` | true | none |
| 4.3 Check, `n = 2`, `p = 1` | all four entries | each `1/2` (the Bernoulli law on `x + 1 = x − 1` is a point mass for every `p`); `π(x)P(x,y) = 1/4` on both sides | true; reversible | none |
| 4.3 Check, `n = 1` | the one entry | `P(0,0) = 1`; detailed balance is `1 = 1` | true; reversible | none |
| 4.3 Check replaced ("`p = 1`: the walk is not reversible") | `n = 1`, `n = 2` | symmetric matrices `(1)` and all-`1/2` | false on `main` at `n ≤ 2`; the change corrects it | none |
| 4.3 theorem `4t·d(t) ≤ n²` (cited by the Check, unchanged) | `n = 1, …, 8`, `p ∈ {0, 1/10, 1/2, 1}` | `p = 1/2`: `0, 0, 2/3, 1, 11/5, 27/8, 255/56, 729/128`; all 32 cases `≤ n²`; `n = 6`: `t_mix(1/4) = 4` | true; LPW line 3526–3553 | none |
| 4.3 Lean `cycleWalk` against the Check | `bernoulliMeasure (x+1) (x−1) p` at `p = 1` | Mathlib gives mass `p` to the first point, so the row is `½δ_x + ½δ_{x+1}`, as the Check says | agrees | none |
| Untouched Checks on the same object (2.4 last Check, 3.2: biased walk on the `6`-cycle not reversible) | `n = 6`, `p = 1/10`, `p = 1` | matrix not symmetric; consistent with `n ≥ 3` | no contradiction | none |

- Source locators read against the text: 1 (LPW, Section 5.3.2, printed pp. 63–64): the lazy biased walk with holding probability `1/2`, the coupling with a fair coin choosing the walker, absorption time of mean `k(n − k)`, `d(t) ≤ n²/(4t)`, `t_mix ≤ n²`; supports 4.3 as written. The source says nothing on reversibility there; the Check is the roadmap's own computation.
- Library declarations opened at the pin: `ProbabilityTheory.Kernel.IsReversible` (`Mathlib/Probability/Kernel/Invariance.lean`; set form of detailed balance, which on a finite type with measurable singletons is the pointwise form the Check uses), `bernoulliMeasure` (`Mathlib/Probability/Distributions/Bernoulli.lean`), `Measure.uniformOfFinset`, `Kernel.ofFunOfCountable`, Tau Ceti `MeasureTheory.Measure.markovChainLaw_map_shift_iterate`.
- Cross-roadmap citations: the changed section cites no other roadmap (its *Needs:* is 4.1 and three Mathlib declarations), so no citation table is owed. The citations of 4.3 from MarkovChainMonteCarloGuarantees (three places, the bound and `cycleWalk`) do not use the Check that changed.
- Record kept: no layer, section or item removed or renumbered; no heading changed; `Suggested.lean` unchanged; nothing changed outside the folder but the pull request's own fingerprint record.
- Fingerprint record: one unit, `MarkovChainMixing.4.3`, recorded `strengthened`. The Check drops a false assertion at `n ≤ 2` and gains two assertions (reversibility at `n = 2` and `n = 1`), so it is not a pure rewording; the kind stands.
- Automatic checks: all passed. Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 527337b22492 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates; 38 warnings, each `declaration uses sorry`; no error.
- The pull request's text: title and each sentence of the description read against the head and the computations above; all true (rows `(1/2, 1/2)` and products `1/4` at `n = 2`, probability one at `n = 1`, `1/2` against `0` for `n ≥ 3`, record `strengthened`, no Lean change).
- Filed text: none found.

Duplication audit: the change adds no object. The other open pull request that touches this roadmap (the one adding HittingAndCoverTimes, RandomWalksOnFiniteGroups, ComparisonOfMarkovChains and MarkovChainsAndRenewal changes) carries 4.3 as `main` has it and merges cleanly with this head.

Overlap check: read GlauberDynamicsOfTheIsingModel, MarkovChainMonteCarloGuarantees, PerfectSamplingAndMixingTimes (main) and HittingAndCoverTimes, RandomWalksOnFiniteGroups, ComparisonOfMarkovChains (open) for the cycle walk; nothing shared: `cycleWalk` is declared only here, and the roadmaps on main cite it by name and section.

Source independence: changed passages only: 1 passage compared with 1 source (the new Check of 4.3 against LPW Section 5.3.2), none shared; largest share LPW, every locator of the README (the change adds none); contents not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap states the conductance bound of Sinclair–Jerrum (1989) and Lawler–Sokal (1988) and the path coupling theorem of Bubley–Dyer (1997), applied to rapid mixing of the colouring sampler; rests on the attributions in LPW (Theorems 13.10 and 14.6), which the README does not repeat.

Scope: mainstream mathematics — the change is a correction of one Check and adds no section, target or source; the roadmap's headline targets are stated in Levin–Peres, *Markov chains and mixing times*, 2nd ed., American Mathematical Society, 2017, probability; title and authors read from the authors' copy, which carries no imprint, so the publisher is the book's known published record and was not re-read at the publisher's page.

## Filed text

Filed text: none found.

## Not verifiable

- The description's link to a run of checks in the author's own repository: not opened; the same checks were run here on this head instead.

## Source issues

- none

## For the human reviewers

- **Licence.** LPW was read from the copy on the personal page of D. A. Levin (University of Oregon), classed as an author page; the URL names him by account name only, which I supplied as such. The book is an AMS publication.
