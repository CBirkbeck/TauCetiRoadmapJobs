# Review of HeavyTrafficLimitsOfSingleServerQueues (pull request #8414 at 5d72d6f)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 107 lines changed since `099981c`: the repaired Lindeberg bound of 2.2, the restricted traffic-intensity sentence, the `n ≥ 1` and `0 < ε ≤ 1`, `u ≥ 0` qualifications, the reworded Check of 3.5 and the paragraph on Tau Ceti's reflection map were each recomputed or opened and are true; no statement of `Suggested.lean` changed. There is one small correction (what StochasticCalculus §6.6 says about the form of the map) and no format note. Left to the human reviewers: Whitt's book, newly cited in 1.1, was read neither by the author nor here.

## C01 — StochasticCalculus §6.6 names the one-sided reflection map but gives it no form

A reader who follows the new sentence of 1.1, "The one-sided reflection map is asked for by StochasticCalculus §6.6, in the signed form used here: it is defined on every path, negative starts included" (line 74), to §6.6 finds only "Prove the one-sided and two-sided Skorokhod reflection maps": no formula, no domain and nothing about the sign of the start. The signed form is that of the implementation the next sentence names: on Tau Ceti's main branch, `TauCeti.Cadlag.skorokhodReflection x` is `t ↦ x t + sup_{s ≤ t} (x s)⁻` for every path `x` (`TauCeti/Probability/Process/SkorokhodSpace/Reflection.lean`), which is `reflect`.

The smallest change: "The one-sided reflection map is asked for by StochasticCalculus §6.6, which gives it no formula. Tau Ceti implements it in the signed form used here, defined on every path, negative starts included, as `TauCeti.Cadlag.skorokhodReflection`, …". The pull request's description already says it this way under **Boundaries**.

## Previous findings

- none: the previous report (of `099981c`) had no finding. Its small correction C01 is repaired: 3.3 reads "Boon–Janssen–van Leeuwaarden, §1, equation (2)" and the Kingman entry "§1, [18, 19]"; the description follows. Its format note N01 is repaired: the `*Needs:*` line of 1.1 ends with a full stop, and 3.2 names `MeasureTheory.tendsto_integral_of_dominated_convergence`.
- The previous question on Whitt's Theorem 13.5.1 is answered by the new citation in 1.1 (see `## Not verifiable`); the one on Asmussen's Theorem X.7.1 was left out by the author, and nothing depends on it.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.2 route, Lindeberg bound | `aₙ = A = 1`, `S ∈ {3/4, 5/4}`; `E A = 0` with `A = 0` a.s., `aₙ = 5` | centred increment `±1/4`, square `1/16 ≤ G = 2·(1/16) + 0 = 1/8` (unsquared `1/4 > 1/8`); square `(S−ES)² ≤ 2(S−ES)² = G`, `M = 0` | true; on `{ε√n ≤ |·|}` square `≥ ε²n`, so `G ≥ ε²n` | none |
| 2.2 traffic-intensity sentence | `S = A = 1`, `a₁ = 0`; `aₙ = 2` | row 1 excluded (`aₙ E A = 0`); mean gap `2`, `ρ = 1/2`, `2 − 1 = 1 = (1 − 1/2)·2` | true on rows with `aₙ E A > 0` | none |
| 2.1 Check and route, row zero | `c = 1`, `n = 0`; `n ≥ 1` | `√0·m₀ = 0 ≠ −1`, both sums empty; `√n·(−c/√n) = −c`, variance `σ²` | true with `n ≥ 1`; limits unaffected | none |
| 3.3 Check, `±1` step | `ε = 1/2`; `ε = 1`; `ε = 2`; `u = −1` | `p = 1/4`, `r = p/(1−p) = 1/3 = (1−ε)/(1+ε)`; `r = 0`, `π = δ₀`; `p = −1/2`, replaced by `δ_{−2}`, `max(0 − 2, 0) = 0` so `δ₀` invariant; `P = 1` vs `r^{negative} > 1` | true for `0 < ε ≤ 1`, `u ≥ 0`; `(u/ε) log r → −2u` | none |
| 3.5 Check, `u = 0` | mean `−ε < 0`, fixed `ε`; `ε → 0+` | `ruinProb(0) < 1` by RuinTheory §1.3 (its Check: `2/3` for `p = 0.4`); limit `e^{−2·0/σ²} = 1` | true | none |
| 1.1 `reflect` against `skorokhodReflection` | `x ≡ −1`; `x ≡ 1` | `−1 + sup (x s)⁻ = −1 + 1 = 0 = −1 + max(1, 0)`; `1 + 0 = 1` on both | agree; factor-2 bound and time-change identity are `dist_skorokhodReflection_le`, `skorokhodReflection_timeChange` | C01 on the attribution |

The rows for the nine statements stand as in the previous review, of `099981c`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SkorokhodSpace §1.2 | yes | yes | `Cadlag.tendsto_iff_exists_orderIso`; line changed in punctuation only |
| 1.1 (prose) | StochasticCalculus §6.6 | yes | names the map only | C01 |
| 2.1 | SkorokhodSpace §§1.2, 1.4, 4.1, 4.3 | yes | yes | §1.2 metrizable and separable, with its time changes; §1.4 evaluations Borel; §4.1 step paths; §4.3 `tendstoInDistribution_stepPath_levy` with `k n = n`; route changed for `n ≥ 1` only |
| 2.1 | LevyProcesses §1.1 | yes | yes | `IsLevyProcess X P`; its first Check is Brownian motion with drift, the limit used here |
| 2.2 | QueueingTheory §§0.1, 2.1, 2.2 | yes | yes | route changed, needs unchanged |
| 2.2 | LindleyRecursionAndQueueRuinDuality §1.1 | yes | yes | |
| 2.2 | SkorokhodSpace §4.1 | yes | yes | |
| 3.2 | LindleyRecursionAndQueueRuinDuality §3.1 | yes | yes | Mathlib name added to the line |
| 3.4 | LindleyRecursionAndQueueRuinDuality §3.1 | yes | yes | `lindleyKernel m` and its invariant probability measures, for any probability measure `m`; route re-wrapped only |
| 3.5 (Check) | RuinTheory §1.3 | yes | yes | `ruinProb P Y u < 1` for `u ≥ 0` under negative mean, any integrable i.i.d. increments |
| 3.5 | LindleyRecursionAndQueueRuinDuality §3.3 | yes | yes | `π (Ioi u) = ruinProb P ξ u` |

- Source locators checked against the text: 0 new (Whitt not readable); the BJvL locator of 3.3 now agrees with what the previous review read.
- Library declarations opened: 2 at the pins (`TauCeti.Cadlag.finite_setOf_jumpSize_gt` in `TauCeti/Probability/Process/SkorokhodSpace/Basic.lean`, whose second conjunct is `IsCompact (closure (x '' Set.Iic T))`, so "compact closure" is right; `MeasureTheory.tendsto_integral_of_dominated_convergence` in `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean`, along `ℕ`); 5 on Tau Ceti's main branch (`skorokhodRegulator`, `skorokhodReflection`, `skorokhodReflection_apply`, `dist_skorokhodReflection_le`, `skorokhodReflection_timeChange`; no J1 continuity there; absent from the pin).
- Cross-roadmap citations resolved on main: StochasticCalculus §6.6, RuinTheory §1.3, and the headings of the 12 other sections cited.
- Automatic checks: all passed; dependency check `180 roadmaps, 1073 edges, 0 problem(s)`; section check `0 finding(s)`. Elaboration: 9 `sorry` warnings, nothing else. No change outside the folder.
- Pull request's text against this head: no sentence contradicted; Whitt, the `§1` locator, the temporary `reflect` and the proofs that differ from the sources (3.2, 3.3) are stated.
- Overlap check: read LindleyRecursionAndQueueRuinDuality, SkorokhodSpace, QueueingTheory (and StochasticCalculus §6.6, RuinTheory §1.3); the one-sided reflection map belongs to StochasticCalculus §6.6, and this roadmap keeps `reflect` only as a definition to state 1.1 and says so; the J1 continuity is stated in no other roadmap, on main or open; nothing else shared.
- Filed text: none found.

Source independence: changed passages only: 4 passages compared with 2 texts (RuinTheory §1.3; the docstrings of Tau Ceti's `Reflection.lean`), none shared; largest share BJvL, 2 of the 5 source citations in the layers (Whitt, Harrison and Varma et al. one each); arrangement not compared again (no layer added, removed or reordered). Whitt's text could not be read.

Research link: Layer 2 is the functional heavy-traffic limit of Iglehart–Whitt (1970); Layer 3 is Kingman's limit (1962), in the transform-method form of Hurtado-Lange–Maguluri as presented by Varma et al. (2026, §2.3) and Boon–Janssen–van Leeuwaarden (2022, Theorem 1). Rests on the README's sources and the two texts read.

Scope: mainstream mathematics — Kingman, J. Roy. Statist. Soc. B 24 (1962) 383–392 (publisher's page read); Iglehart–Whitt, Adv. Appl. Probab. 2 (1970) (Part I per the README); the added source is Whitt, Springer 2002 (DOI prefix resolved); probability; the diff adds no target; no cited author matches the pull request's author.

## Not verifiable

- Whitt, *Stochastic-Process Limits*, pp. 439–440, Lemmas 13.5.1–13.5.2 and Theorem 13.5.1 (new in 1.1 and the References): the book resolves only to the publisher's paywalled page and no copy on the author's own page was found; the pages, the lemma numbers and "by the same argument on finite intervals" were not checked.
- Harrison, *Brownian Motion and Stochastic Flow Systems*, Chapter 2, §2, pp. 19–21: no legal copy found, as before.
- Kingman (1962) and Iglehart–Whitt (1970) themselves: paywalled, as before.

## Source issues

- none

## For the human reviewers

- Not tested: the locator of Whitt's book in 1.1 (README lines 70–72) was supplied in a human review of this pull request; the description says the author did not read the book, and this review could not open it either.
- Licence: the description says Harrison's book was read "in a web-archive copy of the author's Stanford page"; I could not classify that host, and the sources service found no legal copy.
- Not tested: the README cites Kingman (1962) and Iglehart–Whitt (1970) for its two headline theorems without their texts having been read (the References say so); the hypotheses of 2.1 and 3.3 are the roadmap's own, proved in the README.
