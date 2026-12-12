# Review of CountableMarkovChainErgodicTheoremAndCLT (pull request #3333 at f98019e)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 29 lines changed since `a63dbf5`, and all four points of the previous review are repaired without a new problem. The route of 3.1 now bounds the random-index difference by blocks on both sides of `m_n` with the two-sided Kolmogorov bound `2ε E V_0²/δ²`, and the formal 3.2 now assumes convergence of the partial sums, as the README does. There are no findings, no small corrections and no format notes; the three points left for the human reviewers stand as before.

## Previous findings

- R01 — repaired: "the sum of at most `εn` consecutive `V_j` on one side of index `m_n`: those with `m_n ≤ j < N_n − 1` when `N_n − 1 ≥ m_n`, those with `0 ≤ j < m_n` and `j ≥ N_n − 1` otherwise", bound `2εn E V_0²/(δ²n)`.
- C01 — repaired: `hs : Tendsto (fun n : ℕ => ∑ k ∈ range n, ∫ w, … (f (w (k + 1)) − …) ∂(markovChainLaw π κ)) atTop (𝓝 s)`; README 3.2: "the partial sums `Σ_{1≤k≤n} γ_k` tend to `s`".
- C02 — repaired: the contract line for `TauCeti.Probability.markovChainLaw_map_prefix_apply_singleton` now reads "the finite path masses, for every initial measure".
- N01 — repaired: "Exercise 3.4.6 (p. 148, the random index central limit theorem)".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.1 route, second bullet | `N_n − 1 = m_n − 1`, `V_{m_n−1} = 5`, other `V_j = 0`; `N_n − 1 = m_n + 2`; `N_n = 0`; `N_n − 1 = m_n` | difference `−5`, backward block's first partial sum `5`, so `5 ≤ 5`; difference `V_{m_n} + V_{m_n+1}`, a forward partial sum; backward block of `m_n ≤ εn` terms; both sides `0` | true on both sides of `m_n` | none |
| 3.1 route, probability bound | forward block and backward block `V_{m_n−1}, …, V_0` (finite, i.i.d., centred, `m_n` deterministic) | Kolmogorov for each: `εn E V_0²/(δ²n)`; union `2ε E V_0²/δ²`, which tends to `0` with `ε` | true | none |
| 3.2, partial-sum hypothesis | two-state chain; path `a–b–c`, `f = 1_a − 1_c`; exchange chain; index shift in the Lean sum | `Σ_{1≤k≤n} (6/25)(1/6)ᵏ → 6/125`, `6/25 + 12/125 = 42/125 = σ²`; partial sums `0`, `γ_0 = 1/2 = σ²`; partial sums `−1/4, 0, −1/4, …` do not converge, hypothesis fails; `∑ k ∈ range n` of lag `k + 1` is `Σ_{1≤k≤n} γ_k` | true; README and Lean agree | none |
| 3.2 route under convergence only | route step `Σ_{k<n} γ_k = ⟨f̄, ĝ_x⟩ − ⟨f̄, Pⁿ ĝ_x⟩` | uses the limit of the partial sums and Cesàro means only; no rearrangement, so no absolute convergence needed | consistent with the new hypothesis | none |
| Contract `markovChainLaw_map_prefix_apply_singleton` | declaration read at the pin, `TauCeti/Probability/Process/MarkovChain.lean` | binders `[MeasurableSingletonClass α] (n) (w)`, arbitrary `ν`; `[SFinite ν]` only on the private helper | contract line exact | none |

The rows for the untouched statements stand as in the previous review, of `a63dbf5`.

No changed section cites another roadmap: the `*Needs:*` lines of 3.1 and 3.2 are unchanged and name this roadmap's own sections, Tau Ceti and Mathlib declarations only, so there is no row for a table of supplier citations.

- Source locators checked against the text: 1 (Durrett, Exercise 3.4.6, printed page 148 read from the running head; Durrett-PTE5 lines 7448–7449). The exercise has the i.i.d., centred, finite-variance hypotheses and the random index `N_n/a_n → 1` in probability that the route of 3.1 uses.
- Library declarations opened at the pin: 1 in Tau Ceti (`TauCeti.Probability.markovChainLaw_map_prefix_apply_singleton` and its private s-finite helper, `Probability/Process/MarkovChain.lean`).
- Cross-roadmap citations: none in the changed passages; the tools list none found nowhere, no dropped id and no other open pull request changing this folder.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: eight `sorry` warnings, nothing else. The elaborated type of `regenerativeVariance_eq_add_two_mul` carries `Tendsto (fun n => ∑ k ∈ range n, …) atTop (𝓝 s)` and every standing hypothesis. One-tactic probe of that theorem on a copy (`simp`, `rfl`, `simp` with the four definitions unfolded, `simpa using hs`): none closes.
- Automatic checks: all passed. No file outside the folder differs from the base.
- Pull request text: title and description read against this head; the description's "the autocovariance series converges" (3.2) agrees with the repaired hypothesis, and nothing it says is contradicted by the change. The summary's sentence on 3.2 ("and that series converges") likewise.

Overlap check: read MCMCAsymptoticVariance, MarkovChainMonteCarloGuarantees, MartingaleCentralLimitTheorem, MarkovChainsAndRenewal, MarkovChainMixing, HittingAndCoverTimes, RandomWalkFluctuationTheory; nothing shared (as in the previous review; the change adds or moves no object, and the lists of closest roadmaps are the same).

Source independence: changed passages only; 3 passages compared with 1 source (the two route sentences of 3.1 and the hypothesis sentence of 3.2 against Durrett-PTE5, Exercise 3.4.6 and its hint), none shared; largest share Durrett-PTE5, 12 of 14 locators; the change adds, removes and reorders no layer, so the contents were not compared again: independent as before.

Research link: The headline targets are the countable-state regenerative forms of the Markov chain strong law and central limit theorem, set as Exercises 5.6.5–5.6.7 in Durrett (2019), whose general-state-space versions Jones (2004) surveys (Theorems 1 and 4); the README names Markov chain Monte Carlo error analysis as the use. Rests on the README and both texts.

## Not verifiable

- The README's "Related formal work" account of `or4nge19/MCMC`, `cslib-community/cslib-frontier` and StochBench (arXiv:2609.09264), and the description's account of the same and of `facebookresearch/atlas-lean`: outside repositories, not opened (untouched by the change).

## Source issues

- **Misprint** in Durrett-PTE5 at Exercise 5.6.7, p. 317: the source says the count `N_n(z)` is the number of `m ≤ n` with `X_n = z`; it should be the number of `m ≤ n` with `X_m = z`; affects nothing.

## For the human reviewers

- Scope: the three sourced headline results are cited to exercises of a graduate textbook (Durrett, Exercises 5.6.5–5.6.7); 2.1–2.4 and 3.2 carry "proved here" and no literature locator.
- Licence: Durrett's text carries 12 of the 14 locators and is not recorded in this roadmap's source manifest, which lists Jones2004 only; it was read from the copy other roadmaps' manifests certify from the author's page.
- Licence: the README says nothing is taken from `or4nge19/MCMC` and the other repositories named in "Related formal work"; those repositories were not opened in this review.
