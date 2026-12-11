# Review of CountableMarkovChainErgodicTheoremAndCLT (pull request #3333 at a63dbf5)

**Verdict:** needs changes

**Summary.** Changes are needed for one sentence: the route of 3.1 bounds the difference of two random-index sums by a block of `V_j` that starts at `m_n`, which is false when the random index falls short of `m_n`, and the probability bound it then states is the one-sided one. All eight statements, every Check and every supplier citation were recomputed or opened at the pins and agree; nothing else blocks. There are two small corrections (the formal 3.2 assumes unconditional summability where the README assumes a convergent series; one supplier-contract line states a hypothesis the declaration does not have) and one format note. Three points are left for the human reviewers.

## R01 (P2) — In the route of 3.1 the block of `V_j` separating `N_n − 1` from `m_n` may end at `m_n` instead of starting there, so the stated pathwise bound is false and the stated probability bound covers one side only

An implementer who follows the second bullet of the route (README lines 373–376) proves the estimate only on the event `N_n − 1 ≥ m_n`. The sentence says that, outside `{|N_n − 1 − m_n| > εn}`, the difference "is at most the largest partial sum of at most `εn` consecutive `V_j` from index `m_n`". Take `N_n − 1 = m_n − 1`, `V_{m_n − 1} = 5` and `V_j = 0` for `j ≥ m_n`: the difference `Σ_{j<N_n−1} V_j − Σ_{j<m_n} V_j` is `−5`, while every partial sum from index `m_n` is `0`. When `N_n − 1 < m_n` the difference is `−Σ_{N_n−1 ≤ j < m_n} V_j`, a block that ends at `m_n`. The bound `εn E V_0²/(δ²n)` that follows is Kolmogorov's inequality for the forward block alone.

The smallest change: say "consecutive `V_j` on either side of index `m_n`" and replace the bound by `2εn E V_0²/(δ²n)` (Kolmogorov's inequality for the forward block, and for the backward block read from `m_n − 1` downwards, which is again a sum of i.i.d. centred variables). The conclusion of the bullet and the statement of 3.1 are unchanged. The previous round raised the same sentence; it stands as it was.

## C01 — The formal statement of 3.2 assumes unconditional summability, the README a convergent series

`regenerativeVariance_eq_add_two_mul` (`Suggested.lean`, line 166) takes `HasSum (fun k : ℕ => …) s`. For a real family indexed by `ℕ` this is summation along the unconditional filter, hence absolute summability, while 3.2 says "it is the convergence of the series that is assumed" and its route uses only that the partial sums `Σ_{k<n} γ_k = ⟨f̄, ĝ_x⟩_π − ⟨f̄, Pⁿ ĝ_x⟩_π` converge. The formal theorem is true but is the README's statement under a stronger hypothesis, so proving it does not prove 3.2 as written. The previous round raised this; the hypothesis is unchanged.

The smallest change: replace the hypothesis by `Tendsto (fun n : ℕ => ∑ k ∈ range n, ∫ w, … ∂(markovChainLaw π κ)) atTop (𝓝 s)`. Alternatively keep `HasSum` and write "absolutely convergent" in 3.2, in the summary and in the docstring.

## C02 — The supplier contract for the finite path masses states an s-finiteness hypothesis the declaration does not have

Under "From Tau Ceti" (README lines 581–582) `TauCeti.Probability.markovChainLaw_map_prefix_apply_singleton` is described as holding "for an s-finite initial measure". At the pin (`TauCeti/Probability/Process/MarkovChain.lean`) the public declaration takes an arbitrary measure `ν`; only its private helper `markovChainLaw_map_prefix_apply_singleton_of_sFinite` assumes `[SFinite ν]`. Dropping "for an s-finite initial measure" makes the line exact. The use in 2.4 (a probability initial law) is unaffected.

## N01 — One locator in the References lacks its page

Exercise 3.4.6 is on p. 148 of the edition cited; the other five Durrett locators carry pages.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 ratio limit | SRW on ℤ, counting measure; walk with 2/3 right, path `0,1,2,1,2,3`; `g = 1_0 − 1_1`; `μ{x} ∈ {0, ∞}` | SRW: both sides 1; biased: visits 1 and 2, ratio 1/2 ≠ 1; excursion increment of `N(0) − N(1)` has mean `1 − 1 = 0`, steps ≤ +1; `μ{x} = ∞` forces `∫ g dμ = 0` | true; hypotheses needed | none |
| 1.2 strong law in `ℝ≥0∞` | success-run chain, `f(j) = j`, `f(j) = 2ʲ` at `p = 1/2`; `f = ∞` at one state; identity kernel; exchange chain; `n = 0` | `p/(1−p)`; `Σ 2^{−j−1}2ʲ = ∞`; both sides `∞` since `π{y} > 0`; `1` or `0` vs `1/2`; `1/2`; `⊤ · 0 = 0` | true | none |
| 2.1 Poisson solution | two-state `(1/3, 1/2)`; success-run; path `a–b–c`; four-state chain | `ĝ_a = (0, −6/5)`, `ĝ_b = (6/5, 0)`; `ĝ_0 = (0, −1, …)`, `P ĝ_0 ≡ −p`; `ĝ − Pĝ = f̄` exactly at all reference states (exact rationals) | true | none |
| 2.2 harmonic constant | two exchange copies; SRW `u(y) = y`; `∫|u| dκ(y)` | non-constant harmonic indicator; harmonic, no invariant probability; `≤ ∫|u| dπ/π{y}` | true; hypotheses needed | none |
| 2.3 regenerative variance | two-state; path, `f = 1_a` and `1_a − 1_c`; success-run; four-state; coboundary chain `1_a` | definition, form 1, form 2 equal at every `x`: 42/125; 1/8; 1/2; `p(1−p)`; 7552899/5180116 (`π = (38, 71, 54, 55)/218`); 8/125 | true | none |
| 2.4 vanishing criterion | coboundary chain `f = (0,1,−1)`; 3-cycle `f = (3, −7, 1/2)`; descending chain `j⁻³` | `σ² = 0` at all `x`, `ĝ_a = (0,0,−1)`; `σ² = 0`; `E J² = Σ j⁻¹/ζ(3) = ∞`, `1 − π{0} = π{0} j` for all `j` impossible | true; square integrability needed | none |
| 3.1 CLT | success-run `1_0`; path from `a`; identity kernel; `σ² = 0`; route bullet 2 with `N_n − 1 = m_n − 1`, `V_{m_n−1} = 5` | Bernoulli variance `p(1−p) = σ²_0`; `⌊(n−1)/2⌋/(4n) → 1/8`; `±√n/2`; Dirac limit; difference `−5` vs forward block `0` | statement true; route sentence false | R01 |
| 3.2 autocovariances | two-state; path `1_a − 1_c`; path `1_a`; exchange; success-run; descending chain `j⁻⁴` | `γ_k = (6/25)(1/6)ᵏ`, sum 42/125; `γ_k = 0`, `γ_0 = 1/2 = σ²`; `γ_k = ∓1/16` divergent, `σ² = 1/8`; `(−1)ᵏ/4`, `σ² = 0`; `γ_0 = p(1−p)`; `Σ j² P(J ≥ j) = ∞` | true; Lean hypothesis stronger | C01 |
| `(M_x)` forces `π`-integrability | `f` not integrable | `E_π f = 0` junk, `f̄ = f`; `E_x Σ_{k<T}|f| = ∫|f| dπ/π{x} = ∞` against the second moment | true | none |
| Scope: finite-state identification | two-state; shift `g ↦ g + c` | both variances 42/125; `(g+c)² − (Pg+c)² − (g² − (Pg)²) = 2c f̄`, mean 0 | consistent with `asymptoticVariance_eq_of_sub_transitionMatrix_mulVec_eq` | none |
| Supplier contract `markovChainLaw_map_prefix_apply_singleton` | elaborated type at the pin | binders `(ν : Measure α) (κ) [IsMarkovKernel κ] [MeasurableSingletonClass α]`, no `SFinite` | contract line over-restrictive | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership | MCMCAsymptoticVariance 2.2 | yes, on main | yes: limit of `Var(S_n)/n`, finite irreducible | comparison only, not a `*Needs:*` item |
| Scope and ownership | MCMCAsymptoticVariance 2.3 | yes, on main | yes: autocovariance series, aperiodic | comparison only |
| Scope and ownership | MCMCAsymptoticVariance 2.4 | yes, on main | yes: `σ²(f) = 0` iff coboundary along transitions | comparison only |
| Scope and ownership | ClassicalErgodicTheory (no section) | yes, on main | named as not used | no dependency |

- Downstream use: consistency of a countable-state Markov chain Monte Carlo estimate (Downstream consumers), 6 clauses: countable `S` with measurable singletons → Conventions; Markov kernel, irreducible → Mathlib `Kernel.IsIrreducible`; path law from `ν` → Tau Ceti `markovChainLaw`; invariant probability `π` → Mathlib `Kernel.Invariant`; `f` `π`-integrable → hypothesis; almost sure limit `E_π f` → 1.1 (`g = 1`) and 1.2.
- Downstream use: size of its error (Downstream consumers), 5 clauses: `(M_x)` → Conventions, `cycleSum`; variance `σ²_x(f)` → 2.3 `regenerativeVariance`; Gaussian limit → Mathlib `gaussianReal`, `HasLaw`, `TendstoInDistribution`; every initial law → 3.1; Poisson form of the variance → 2.1, 2.3. Both are stated in `Suggested.lean` and elaborate.
- Source locators checked against the text: 6 in Durrett (Theorems 5.5.7 p. 302, 5.5.9 p. 304; Exercises 5.6.5 and 5.6.6 p. 316, 5.6.7 p. 317, 3.4.6 p. 148; Durrett-PTE5 lines 14696, 14812, 15374, 15394, 15409, 7449), 2 in Jones2004 (lines 129, 305). Exercise 5.6.6 has the moment hypothesis of `(M_x)`.
- Library declarations opened at the pins: 15 Mathlib and 28 Tau Ceti names elaborated with `#check` (all resolve); read in source: `Kernel.IsRecurrent`, `IsRecurrent.ae_forall_infinite_setOf_eq` (`MarkovChain/Recurrence.lean`), `cycleOccupation`, `lintegral_cycleOccupation`, `Invariant.eq_smul_cycleOccupation`, `Invariant.isPositiveRecurrent` (`MarkovChain/Invariant.lean`), `Invariant.apply_singleton_pos` (`Kernel/Reachability.lean`), `Occupation/Ergodic.lean` whole, `poisson_iff`, `transitionMatrix_mulVec_eq_self_iff`, both Gordin theorems, `asymptoticVariance`. The pin proves the strong law only for finite `S`; no target is proved at its stated generality.
- Dependency check: `depcheck: 28 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: eight `sorry` warnings, nothing else. Elaborated types compared with the README for all 12 declarations: the four definitions keep only `[MeasurableSpace S]` (or nothing) and need no more; the eight theorems carry every standing hypothesis. One-tactic probe (`rfl`, `infer_instance`, `simp`, `simp` with the four definitions unfolded) on a copy: none of the eight closes. All eight headline theorems are stated; no padding.
- Earlier remarks: the sentence on files later than the pin is gone and the route now cites the pinned declarations (repaired); Theorem 5.5.11 is no longer cited; the `HasSum` hypothesis (C01), the route sentence of 3.1 (R01) and the page of Exercise 3.4.6 (N01) are unchanged.
- Pull request text: title and description agree with the head (new roadmap, 8 theorems, 4 definitions, recurrence through `Kernel.IsRecurrent`, the copied return time removed). Automatic checks: all passed; no change outside the folder.

Overlap check: read MCMCAsymptoticVariance, MarkovChainMonteCarloGuarantees, MartingaleCentralLimitTheorem, MarkovChainsAndRenewal, MarkovChainMixing, HittingAndCoverTimes, RandomWalkFluctuationTheory (scope sections, and MarkovChainsAndRenewal 2.4, MarkovChainMixing 6.3); nothing shared. Those own finite-state statements (fundamental matrix, asymptotic variance, Gordin's theorem, the finite ergodic theorem) or occupation frequencies and Kac's formula on countable spaces; MartingaleCentralLimitTheorem and MarkovChainMonteCarloGuarantees both list chains on infinite state spaces as not treated. Open pull requests whose files were available: none concerns Markov chains.

Source independence: 11 passages compared with 2 sources, none shared; largest share Durrett-PTE5, 12 of 14 locators; contents compared with Durrett-PTE5 §§5.5–5.6: independent (Layer 1 meets three exercises of §5.6 and two theorems of §5.5; Layers 2 and 3.2 have no counterpart there).

Research link: The headline targets are the countable-state regenerative forms of the Markov chain strong law and central limit theorem, set as Exercises 5.6.5–5.6.7 in Durrett (2019), whose general-state-space versions Jones (2004) surveys (Theorems 1 and 4); the README names Markov chain Monte Carlo error analysis as the use. Rests on the README and both texts.

## Not verifiable

- The README's "Related formal work" account of `or4nge19/MCMC`, `cslib-community/cslib-frontier` and StochBench (arXiv:2609.09264), and the description's account of the same and of `facebookresearch/atlas-lean`: outside repositories, not opened.

## Source issues

- **Misprint** in Durrett-PTE5 at Exercise 5.6.7, p. 317: the source says the count `N_n(z)` is the number of `m ≤ n` with `X_n = z`; it should be the number of `m ≤ n` with `X_m = z`; affects nothing.

## For the human reviewers

- Scope: the three sourced headline results are cited to exercises of a graduate textbook (Durrett, Exercises 5.6.5–5.6.7); 2.1–2.4 and 3.2 carry "proved here" and no literature locator (README lines 211, 242, 276, 315, 422).
- Licence: Durrett's text carries 12 of the 14 locators and is not recorded in this roadmap's source manifest, which lists Jones2004 only; it was read from the copy other roadmaps' manifests certify from the author's page.
- Licence: the README says nothing is taken from `or4nge19/MCMC` and the other repositories named in "Related formal work"; those repositories were not opened in this review.
