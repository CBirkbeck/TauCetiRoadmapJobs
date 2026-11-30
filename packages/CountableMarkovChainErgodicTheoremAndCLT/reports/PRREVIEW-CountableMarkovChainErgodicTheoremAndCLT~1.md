# Review of CountableMarkovChainErgodicTheoremAndCLT (pull request #3333 at 04f2279)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement and every Check was recomputed (exact rational arithmetic for the finite chains, by hand for the infinite ones) and all agree; the eight Durrett locators were read at the text and support the statements as attributed. There are two small corrections (the formal statement of 3.2 assumes unconditional summability where the README assumes a convergent series; one loose sentence in the route of 3.1) and two format notes, none blocking. Three points are left for the human reviewers (scope, the source copy read, and the unverified description of outside formal work).

## C01 — The formal statement of 3.2 assumes more than the README: `HasSum` over `ℕ` in `ℝ` is absolute summability, while the README assumes only that the series converges

An implementer who proves `regenerativeVariance_eq_add_two_mul` as written has proved 3.2 only for absolutely summable autocovariances, and a reader of the README ("it is the convergence of the series that is assumed", and the docstring's "have a convergent series") expects the conditional form, which is what the route proves: it uses only that the partial sums `Σ_{k<n} γ_k = ⟨f̄, ĝ_x⟩_π − ⟨f̄, Pⁿ ĝ_x⟩_π` converge. In `TauCetiRoadmap/CountableMarkovChainErgodicTheoremAndCLT/Suggested.lean`, line 175, the hypothesis is `HasSum (fun k : ℕ => …) s`; at the pinned Mathlib `HasSum` is summation along the unconditional filter, and for real families `summable_abs_iff` makes that equivalent to absolute summability.

The smallest change: replace the hypothesis by convergence of the partial sums, `Tendsto (fun n : ℕ => ∑ k ∈ range n, ∫ w, … (f (w (k + 1)) − …) ∂(markovChainLaw π κ)) atTop (𝓝 s)`. Alternatively keep `HasSum` and say "absolutely convergent" in 3.2, in the summary and in the docstring; the first keeps the theorem the route proves.

## C02 — In the route of 3.1 the block of `V_j` between `N_n − 1` and `m_n` may lie before `m_n`, not only after it

The second bullet (README line 364) says the difference "is at most the largest partial sum of at most `εn` consecutive `V_j` from index `m_n`". When `N_n − 1 < m_n` the difference is `Σ_{N_n−1 ≤ j < m_n} V_j`, a block ending at `m_n`. The maximal inequality applies to that block read backwards, so the bound becomes `2εn E V_0²/(δ²n)` over the two blocks; the conclusion is unchanged. Saying "on either side of `m_n`" and doubling the bound makes the sentence exact.

## N01 — The sentence on Tau Ceti "after the pinned version" is dated

In "Related formal work" (README lines 520–524) the files `Probability/MarkovChain/Invariant.lean` and `Recurrence.lean` are described as later than the pin; they are indeed absent at the pin (the directory holds `MarkovProperty`, `Period`, `Product`, `Simulation`, `StrongMarkov`, `Visits`). The sentence becomes wrong the day the pin moves, when those declarations become supplier citations for the first three steps of the route of 1.1. Would read better without the reference to the pin's date, or moved to the pull request description.

## N02 — Two locators in the References lack their page

Theorem 5.5.11 is on p. 306 and Exercise 3.4.6 on p. 148 of the edition cited; the other six carry pages.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 ratio limit | SRW on ℤ, counting measure; biased walk (2/3 right); `g = 1_0 − 1_1`; `μ{x} = 0`, `μ{x} = ∞`; one state | SRW ratio → 1 = μ-ratio; biased: path `0,1,2,1,2,3` gives 1/2 ≠ 1; difference walk is mean-zero, upward skip-free, hits 1 infinitely often; `μ{x} ∈ {0, ∞}` forces `∫ g dμ = 0` | true; hypotheses needed | none |
| 1.2 strong law in `ℝ≥0∞` | success-run chain `f(j) = j`, `f(j) = 2ʲ` at `p = 1/2`; `f = ∞` at one state; identity kernel; exchange chain; `n = 0` | `Σ j(1−p)pʲ = p/(1−p)`; `Σ 2^{−j−1}2ʲ = ∞`; `f(y) = ∞`: both sides `∞` since `π{y} > 0`; `0⁻¹ · 0 = 0` irrelevant to limit; exchange → 1/2 | true | none |
| 2.1 Poisson solution | two-state `(1/3, 1/2)`; success-run; path `a–b–c`; four-state periodic chain | `ĝ_a = (0, −6/5)`, `ĝ_b = (6/5, 0)`; `ĝ_0 = (0, −1, …)`, `P ĝ_0 ≡ −p`; `ĝ − Pĝ = f̄` exactly at every reference state in all four chains | true | none |
| 2.2 harmonic constant | two exchange copies; SRW on ℤ, `u(y) = y`; integrability of `u` under `κ y` | non-constant harmonic indicator when reducible; `u = id` harmonic, no invariant probability; `∫|u| dκ(y) ≤ ∫|u| dπ/π{y}` | true; hypotheses needed | none |
| 2.3 regenerative variance | two-state; path `a–b–c` (`f = 1_a`, `f = 1_a − 1_c`); success-run; four-state | definition, first form, second form all equal: 42/125 (both x); 1/8 and 1/2 (all three x); `p(1−p)`; 7552899/5180116 at all four x | true | none |
| 2.4 vanishing criterion | coboundary chain `f = (0,1,−1)`; `f = 1_a` there; 3-cycle; descending chain `j⁻³` | `σ² = 0` at all x, `ĝ_a = (0,0,−1)` is `u`; 8/125; 0; junk `σ² = 0` but `1 − π{0} = π{0} j` for all `j` impossible | true; square integrability needed | none |
| 3.1 CLT | success-run `f = 1_0`; path `a–b–c` from `a`; identity kernel; descending chain `j⁻³`; `σ² = 0` | i.i.d. Bernoulli(`1−p`) variance `p(1−p) = σ²_0`; `⌊(n−1)/2⌋/(4n) → 1/8 = σ²_b`; `±√n/2` diverges; `E J² = Σ j⁻¹ = ∞`; `gaussianReal 0 0` is Dirac | true | C02 (route wording) |
| 3.2 autocovariances | two-state; path `a–b–c`, `f = 1_a − 1_c`; exchange chain; success-run; descending chain `j⁻⁴` | `(6/25)(1 + 2/5) = 42/125`; `P f̄ = 0`, `γ_0 = 1/2 = σ²_b`; `γ_k = (−1)ᵏ/4` divergent, `σ² = 0`; `γ_k = 0`, `γ_0 = p(1−p)`; `Σ j² P(J ≥ j) = ∞` with `E J³` | true; Lean hypothesis stronger than README | C01 |
| `(M_x)` forces `π`-integrability | `f` not integrable | `f̄ = f` (junk mean 0); `E_x Σ_{k<T}|f| = ∫|f| dπ/π{x} = ∞` contradicts second moment | true | none |
| Scope: finite-state identification with MCMCAsymptoticVariance 2.1 | two-state chain; shift `g ↦ g + c` | both give 42/125; shift changes `E_π[g² − (Pg)²]` by `2c E_π f̄ = 0` | consistent | none |
| `firstReturn` copy | compared with MarkovChainsAndRenewal `Suggested.lean` line 50 | body identical: `hittingAfter (fun n w => w n) {x} 1` | consistent | none |

- Source locators checked against the text: 8 in Durrett (Theorems 5.5.7 p. 302, 5.5.9 p. 304, 5.5.11 p. 306, 5.6.1 p. 310; Exercises 5.6.5 and 5.6.6 p. 316, 5.6.7 p. 317, 3.4.6 p. 148; Durrett2019 lines 14696, 14812, 14890, 15116, 15374, 15394, 15409, 7449), 2 in Jones2004 (lines 129, 305).
- Library declarations opened at the pins: 15 Mathlib (elaborated with `#check`), 9 Tau Ceti (read in source: `Process/MarkovChain.lean` 161, 340, 357; `MarkovChain/MarkovProperty.lean` 157; `StrongMarkov.lean` 250; `Visits.lean` 235; `Process/Excursion/MarkovChain.lean` 346, 365; `Kernel/Reachability.lean` 126).
- Cross-roadmap citations resolved: MarkovChainsAndRenewal 2.2, 2.4, 3.2 and its three declarations (main); MarkovChainMixing 6.3 (main); MartingaleCentralLimitTheorem 4.1 (main); MCMCAsymptoticVariance 2.1–2.4 (open head).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: eight `sorry` warnings, nothing else. `#check @name` types compared with the README for all 13 declarations: the five definitions keep only the binders their types mention and need no others; the eight theorems carry every standing hypothesis; nothing changed.
- One-tactic probe (`first | rfl | infer_instance | simp`) on a copy: none of the eight theorems closes. No padding.
- Headline theorems (ratio limit, strong law, Poisson equation, harmonic constancy, variance formula, vanishing criterion, CLT, autocovariance series): all eight statable and stated.
- Automatic checks: all passed; no change outside the folder.

Overlap check: read MCMCAsymptoticVariance, MarkovChainMonteCarloGuarantees, HittingAndCoverTimes, MarkovChainsAndRenewal, MartingaleCentralLimitTheorem, ElectricalNetworksAndRandomWalks (scope sections), and searched every open head and main by object (ratio limit, regeneration, Poisson equation, harmonic functions, null recurrence, countable central limit theorem); RandomWalkFluctuationTheory and PerfectSamplingAndMixingTimes by that search only; nothing shared. The Poisson equation and asymptotic variance for finite chains stay with MCMCAsymptoticVariance, Gordin's finite-state theorem with MartingaleCentralLimitTheorem, the cycle measure for sets and Kac's formula with MarkovChainsAndRenewal; this roadmap owns the countable-state regenerative statements, which none of them states.

Source independence: 15 passages compared with 2 sources, none shared; largest share Durrett2019, 14 of 16 locators; contents compared with Durrett2019 (§§5.5–5.6): independent (Layer 1 meets three exercises of §5.6, Layers 2 and 3.2 have no counterpart there).

Research link: The headline targets are the countable-state, regenerative forms of the Markov chain strong law and central limit theorem whose general-state versions Jones (2004) surveys (Jones2004 lines 129, 305) and which Durrett (2019) sets as Exercises 5.6.5–5.6.7; the README's downstream section names Markov chain Monte Carlo error analysis. Rests on the README and both texts.

## Not verifiable

- The README's and the description's account of `or4nge19/MCMC`, `cslib-community/cslib-frontier`, `facebookresearch/atlas-lean` and StochBench (arXiv:2609.09264): outside repositories, not opened.
- The statement that Tau Ceti later than the pin has `Probability/MarkovChain/Invariant.lean` and `Recurrence.lean` with the cycle measure and uniqueness: only their absence at the pin was checked.
- The description's attribution of MarkovChainsAndRenewal to a named author: not checked.

## Source issues

- **Misprint** in Durrett2019 at Exercise 5.6.7, p. 317: the source says the count `N_n(z)` is the number of `m ≤ n` with `X_n = z`; it should be the number of `m ≤ n` with `X_m = z`; affects nothing.

## For the human reviewers

- Scope: the three sourced headline results are cited to exercises of a graduate textbook (Durrett2019, Exercises 5.6.5–5.6.7); 2.1–2.4 and 3.2 carry "proved here" and no literature locator (README lines 206, 236, 267, 305, 412).
- Licence: Durrett's text was read from the cached copy that other roadmaps' manifests record as certified from the author's page; the sources service declined to record the same address for this roadmap's manifest.
- Licence: the README's "Related formal work" paragraph says nothing is taken from `or4nge19/MCMC` and the other repositories named; those repositories were not opened in this review.
