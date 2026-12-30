# Review of RandomWalksOnFiniteGroups (pull request #10406 at c864401)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `48c660c`. Accepted: no finding. The one changed statement, the distinguishing-statistic bound among the inputs of 3.3, was recomputed with and without the new hypothesis and read against Levin–Peres, Proposition 7.9, p. 93; the hypothesis that the means differ is needed, is sufficient, and holds where the route of 3.3 applies the bound. There are no small corrections and no format notes; one misprint-level gap in the source is recorded, and nothing is left for a human to decide.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.3 distinguishing-statistic bound, as on `main` (no hypothesis on the means) | `μ = ν`, `f` constant, `r = 4` | `σ⋆ = 0`, `|E_μ f − E_ν f| = 0 ≥ 4·0`; left side `‖μ − ν‖ = 0`, right side `1 − 8/16 = 1/2` | false, as the change says |
| 3.3 the bound at this head, `σ⋆ = 0` and means differ | `μ = δ_a`, `ν = δ_b`, `f(a) ≠ f(b)`; general case | `f` is a.s. constant under each law with different constants, so the supports are disjoint: `‖μ − ν‖ = 1 ≥ 1 − 8/r²` | holds |
| 3.3 the bound at this head, `σ⋆ > 0` | `A = {f > E_μ f + rσ⋆/2}` with `E_μ f ≤ E_ν f` | Chebyshev: `μ(A) ≤ 4/r²`, `ν(A) ≥ 1 − 4/r²`; difference `≥ 1 − 8/r²`; `r ≤ √8` gives a bound `≤ 0` | holds |
| 3.3 the bound, means equal and `σ⋆ > 0` (excluded case) | any | `0 ≥ rσ⋆ > 0` fails, so the new hypothesis removes only instances with `σ⋆ = 0` | no loss |
| 3.3 route: the bound applied to the Hamming weight | `n = 1`; `n = 2, 3, 10`, `t = 0, 1, 5` | mean gap `(n/2)(1 − 1/n)^t`: `1, 0.5, 0.031`; `1.5, 1, 0.198`; `5, 4.5, 2.95`, all `> 0` for `n ≥ 2`; `r = √n (1 − 1/n)^t`. `n = 1`, `t ≥ 1`: gap `0`, but the route uses the bound only for `n ≥ 2` | new hypothesis met; target `le_tvToStationary_hypercubeWalk` unaffected |
| 3.3 normalisation | `‖μ − ν‖` against the Conventions | `‖μ − ν‖ = max_A |μ A − ν A| = tvDist μ ν / 2 ∈ [0, 1]`; the counterexample and the bound are in that scale | consistent |

- Source locators checked against the text: 1 (LevinPeres2017 line 5038, Proposition 7.9, printed p. 93; its proof at line 5069). The source states the bound without the hypothesis on the means.
- Library declarations opened at the pin: Mathlib `ProbabilityTheory.variance` and `ProbabilityTheory.meas_ge_le_variance_div_sq` (`Mathlib/Probability/Moments/Variance.lean`), the two names on the needs line of 3.3.
- Cross-roadmap citations of the changed section: none (3.3 needs 3.1 and Mathlib only), so no citation table is owed. 4.3 was read as a possibly affected passage: it takes Lemma 7.13 from 3.3 and uses Markov's and Chebyshev's inequalities directly, not the changed bound.
- Record against the merge base: no layer, section, heading or Lean declaration removed, renamed or added; `Suggested.lean` unchanged.
- Fingerprint change: `RandomWalksOnFiniteGroups.3.3` recorded as editorial. The targets of the section are word for word the same; the changed input gains a hypothesis, so the head's statement follows from the base's and a completion of the base text is a completion of the head's. The kind stands.
- Overlap check: read MarkovChainMixing, ComparisonOfMarkovChains, HittingAndCoverTimes; nothing shared by the change (no roadmap on main or open states a variance lower bound for total variation). The other open pull request that touches this folder merges cleanly with this one.
- Dependency check: `depcheck: 157 roadmaps, 1081 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`. Automatic checks, the targeted build included: all passed. No change outside the folder other than the pull request's own fingerprint record.
- Pull request text: the title and the three sentences of the description agree with the head (`0 ≥ 1/2` recomputed above; no target changed).
- Filed text: none found.

Source independence: changed passages only; 1 passage compared with 1 source (LevinPeres2017), none shared (the added clause and its counterexample are not in the source); arrangement not compared, since the change adds, removes or reorders no layer.

Research link: The headline targets are the Diaconis–Shahshahani (1981) upper bound lemma with the cutoff of random transpositions at `(1/2) n log n`, and the hypercube cutoff of Levin–Peres (2017, Proposition 7.14, Theorem 18.3); rests on the README's statement of purpose and references and on the Levin–Peres text read.

Scope: mainstream mathematics — the change is a correction that adds no section, target or source. The headline sources are Levin–Peres, *Markov chains and mixing times*, 2nd ed., AMS 2017 (title page read in the authors' copy) and Saloff-Coste's survey, Springer EMS 110, 2004 (venue as the README gives it, not opened).

## Filed text

Filed text: none found.

## Not verifiable

- The description's reference to a Tau Ceti proof of the bound with this hypothesis: the pinned Tau Ceti has no such declaration (no file on variance under `TauCeti/MeasureTheory/Measure/TotalVariation/`), so the comparison "as in Tau Ceti's proof" was not checked at the pin. The roadmap's text does not depend on it.
- The previous AI review on record was of the pull request that added this roadmap; it had no findings, so there was nothing to check as repaired.

## Source issues

- **Gap** in LevinPeres2017 at Proposition 7.9, printed p. 93: the source says a mean gap of at least `r σ⋆` forces total variation at least `1 − 8/r²`, with no condition when `σ⋆ = 0`; it should be assumed in addition that the two means differ (or `σ⋆ > 0`); affects a stated result.

## For the human reviewers

- none
