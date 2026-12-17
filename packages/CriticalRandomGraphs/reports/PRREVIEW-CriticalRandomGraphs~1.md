# Review of CriticalRandomGraphs (pull request #6679 at 2734bfa)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result of the sampled sections 1.1–4.3 was recomputed (the walks and surplus counts of the Checks, the fluid equation and its two branches, the critical bound, the variance count of the coupling, the drift, the late-mass and rank-tail bounds, the ranking and regularity of excursions, the sampling lemma) and the Lean statements agree with the README. There are one small correction and two format notes, none blocking. For the humans: Aldous's 1997 paper, which carries six of the eleven source locators, could not be read from a legal copy, so its locators and its table of contents are unchecked.

## C01 — The Summary's limit for the mean component size of a uniform vertex is stated in no layer

The Summary ends its account of the window with the sentence "Dividing this random conditional mean by n¹ᐟ³ gives the squared norm of the rescaled sizes. It therefore converges in distribution to the sum of squared excursion lengths." The identity is right (`n⁻¹ ∑ |C|² / n^(1/3) = ∑ (|C|/n^(2/3))²`) and the limit does follow from §4.3 by continuity of the squared norm on ℓ², but §4.3 states only `critical_limit` and `size_window`, so a reader looking for this consequence with its hypotheses finds it nowhere below the overview. One sentence in §4.3 would do: for every fixed λ, `n^(−4/3) ∑_C |C|²` converges in distribution to `∑ᵢ Lᵢ²`, by the continuous mapping theorem applied to the ℓ² coordinate of `critical_limit`.

## N01 — `Suggested.lean` imports the Lean file of another roadmap

The header imports the module of BranchingProcessesAndRandomGraphs to share `edgeProb`, `componentSize` and `maxComponentSize`, and opens with a bare `import Mathlib`. The house form is the Mathlib modules needed and individual `TauCeti.*` modules only; the three definitions are one line each and could be restated in this file's namespace, as that roadmap does for the definitions it takes from PopulationDynamics.

## N02 — "Prototype" and commit-pinned links in the supplier contracts

`## Exact supplier contracts` calls `Suggested.lean` "the prototype" (a word the README does not define) and links the supplier roadmaps at one fixed commit of the roadmap repository; the citations by roadmap name and section already identify them and do not age.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 restart times and reflection (`exploration_state`) | path 0–1–2; edgeless; K₄; n = 0, 1 | path: S = (0,0,0,−1), R = (0,0,0,0), one block; edgeless Sₖ = −k; K₄: R₁ = 2 = S₁ − min; `|U₀|` = n−1 | holds | none |
| 1.2 components and surplus (`blocks_components`, `largest_eq`) | edges {0,2},{1,3}; K₄; n = 0 | blocks [0,2),[2,4); K₄ walk (0,2,1,0,−1), surplus 2+1 = 3 = 6 − 3 edges; n = 0: 0 = 0 | holds | none |
| 1.3 adaptive exposure (`history_iff`, `transition`) | k = 0, k = n−1, null histories, k > n | trials n−1 at k = 0; `|U_{n−1}|` = −R forces 0 trials; tested pairs all have a processed endpoint; both sides 0 on null history | holds | none |
| 1.4 surplus law (`surplus_factorization`) | triangle vs star on 3 vertices; padded rank | both walks (0,1,0,−1); opportunities R₁+R₂ = 1; P(walk) = p²; padded rank: Bin(0,p){x} = 1 iff x = 0, matches LHS | holds | none |
| 2.1 fluid curve (`fluid`, `fluid_limit`) | c = 0, 1, c > 1; t = a; n = 0 | c=0: −t; c=1: −t²/2; left/right slope at a both c(1−a)−1; a ≥ 1−1/c so f decreases after a; agrees with [C] parabola ½(c(2−a−t)−2)(t−a) | holds | none |
| 2.2 critical upper bound (`critical_upper`) | n = k = 1; k > n; n = 0; k ≤ n | n=k=1: probability 1, needs C ≥ 1; Borel mass ≤ (2π)^(−1/2) j^(−3/2) by Stirling lower bound; comparison term 2C₁√k/n ≤ 2C₁/√k for k ≤ n | holds | none |
| 2.3 noise coupling (`noise_coupling`) | flip fractions; variance sum to T h² | P(X=1) = pₙ both cases; E(X−Y)² = O(1/(nh)+1/n²); Σ variance ≤ C₁T h + O(T²h⁴/n) = O(h) since h⁴/n = h | holds | none |
| 2.4 drift and functional limit (`drift_limit`, `exploration_limit`) | λ = 0, i = 0; scaling of each term | drift λ/h − pₙ(i+1+Rᵢ) = −1/n; kλ/h² = λt; pₙk(k+1)/(2h) → t²/2; ΣRᵢpₙ/h = O(T h²/n) → 0; Donsker factor √m/h → √T | holds | none |
| 2.5 late components (`late_bound`, `rank_tail_le`) | connected graph, m = 1; edgeless n = 3, K = 1, m = 0, 3; n = 0 | 1−(n−m)pₙ ≈ (T−λ)/h; n·2h/((T−λ)h⁴) = 2/(T−λ); edgeless: 1/h⁴ ≤ 3/h⁴ and ≤ 9/h⁴; n = 0: 0 ≤ 0 | holds | none |
| 3.1 measurable enumeration (`ranked`, `measurable_ranked`) | constant path; two equal triangles; one triangle; two unequal excursions | no `Ranks` in each (range of a strictly decreasing sequence is infinite), default (0,0); triangle area 1/2 | holds | none |
| 3.2 regularity (`Regular.ranks`, `drifted_regular`) | long excursion starting late; time 0 as a contact; drop for all δ | start l ≥ t₀ with x(l+δ/2) < x(l) contradicts positivity inside; (B(t+δ)−B(t))/t → 0 gives slope −δ; no r > 0 with min 0 | holds | none |
| 3.3 matching (`match_blocks`) | block limits l < r; size-zero indices; mean scaling | polygon drop exactly 1/h between boundaries gives x(l) = x(r), both at the minimum; pₙΣRᵢ = n pₙ · h⁻³ΣRᵢ → area | holds | none |
| 3.4 square summability (`excursion_tail`) | starts > T vs block starts ≥ ⌊T h²⌋; early excursions | Fatou: bound 2/(T−λ) passes to the limit; early excursions contribute ≤ T² plus one straddler | holds | none |
| 4.1 ranked limit (`ranked_limit`, `ranked_sizes_api`) | vectors with m entries 1/√m; tail threshold b | coordinates → 0, squared norm 1; P(tail > b) ≤ P(lateMass > b/2) ≤ 4/((T−λ)b) when T²/K ≤ b/2 | holds | none |
| 4.2 sampling (`draw`, `marks_law`, `draw_limit`) | mₙ = 0; r = 0; mₙ = 1, pₙ = r without pₙ → 0 | both samples 0; Poisson(0) = δ₀, only upper threshold; Bin(1,r) ≠ Poisson(r), so the hypothesis pₙ → 0 is needed and present | holds | none |
| 4.3 marked window (`critical_limit`, `size_window`) | λ = 0 against 2.2; fixed rank | `criticalProb 0 n` = clip(1/n) = `edgeProb 1 n`; P(zero surplus given X) = exp(−Aᵢ) ∈ (0,1); open-set bound needs only 0 < Lᵢ < ∞ | holds | none |
| Summary: mean component size of a uniform vertex (C01) | identity; where stated | n⁻¹Σ|C|²/n^(1/3) = Σ(|C|/n^(2/3))²; limit follows from 4.3, stated in no layer | true, unstated below | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | BranchingProcessesAndRandomGraphs §2.1 | yes, on main | yes | `componentSize` of a vertex, as that section uses it |
| 1.2 | BranchingProcessesAndRandomGraphs §3.1 | yes, on main | yes | `maxComponentSize`, 0 at n = 0 |
| 2.1 | BranchingProcessesAndRandomGraphs §3.2 | yes, on main | yes | `G(n, c/n)` through `edgeProb` |
| 2.2 | BranchingProcessesAndRandomGraphs §1.2 | yes, on main | yes | `k P(T = k) = ν^{*k}{k−1}`, k ≥ 1 |
| 2.2 | BranchingProcessesAndRandomGraphs §2.1 | yes, on main | yes | cluster tail ≤ Bin(n,p) progeny tail, all n, p, k |
| 2.2 | BranchingProcessesAndRandomGraphs §2.4 | yes, on main | yes | bound `n p² Σ_{s<k} P_Po(T ≥ s)`, all n, p, k |
| 2.2 | BranchingProcessesAndRandomGraphs §3.1, §3.2 | yes, on main | yes | definitions only |
| 2.4 | StochasticCalculus §1.5 | yes, on main | yes | Donsker on C([0,1]), finite variance, σ ≥ 0 |
| 2.4 | SkorokhodSpace §2.2 | yes, on main | yes | Polish space, realisation on [0,1] |
| 2.4 | MathematicalStatisticsAsymptotic §1.1 | yes, on main | yes | Slutsky on varying spaces, a.e.-measurable Yᵢ |
| 3.4 | SkorokhodSpace §2.2 | yes, on main | yes | applied to `C(ℝ≥0, ℝ)`, Polish at the pin |
| Scope | RandomGraphs §0.2 | yes, on main | yes | disjoint finite patterns, restriction law |

- Downstream use: `critical_limit` (Summary and §4.3), 7 clauses: graph law → Mathlib `SimpleGraph.binomialRandom` with `criticalProb`; polygon → §2.4; ranked sizes in ℓ² → §1.2, §4.1, Mathlib `lp`; ranked surplus → §1.2; limit path → `TauCeti.wienerMeasure`, `drifted`; ranked lengths → §§3.1–3.2; Poisson marks → §4.2, Tau Ceti quantile. Stated in Lean; the Borel structure on `lp` is a local instance a consumer restates.
- Downstream use: `fluid_limit` (Summary and §2.1), 3 clauses: law `G(n, c/n)` → supplier `edgeProb`; walk → §1.1; curve → §2.1 `fluid`. Stated in Lean.
- Downstream use: `critical_upper` (Summary and §2.2), 2 clauses: law at `edgeProb 1 n`; `maxComponentSize` → supplier. Stated in Lean.
- Source locators checked against the text: 5 of 11 (all of [C]: §7.1 with (7.1), Propositions 7.1–7.2, Theorem 7.3, §7.3.2, Proposition 8.5; printed pages 104–108, 112–113, 122 agree).
- Library declarations opened at the pins: 18 (Mathlib 9a422c5, Tau Ceti f98bd9c), all present with the cited files; `PolishSpace` and `BorelSpace` on `C(ℝ≥0, ℝ)` are found by instance search; `lp` has no second-countability instance, as §4.1 assumes.
- Cross-roadmap citations resolved: 12 rows above, all on main; the supplier's and Tau Ceti's Galton–Watson kernel and extinction probability have the same bodies.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning; `#check` of the 24 theorems compared with the README, no binder lost (the only section variable is `{n : ℕ}`); none of the 24 closes by `simp` or by `rfl`.
- Dependency check output: `depcheck: 37 roadmaps, 131 edges, 0 problem(s)`; no change outside the folder.
- Duplication: no exploration walk, critical-window statement or component-size definition in the pinned libraries; the pull-request text agrees with the head (four suppliers, all on main).

Overlap check: read BranchingProcessesAndRandomGraphs, LocalWeakConvergenceOfGraphs, RandomGraphConnectivity, StableSupremumLadder, GrowthFragmentations, and SpectrallyPositiveLevyProcesses, GraphSearchStructure, StochasticCalculus §6.6; nothing shared (the first excludes the critical window from its scope; the one-sided reflection of StochasticCalculus §6.6 is cited by no statement here and `reflected` is a one-line definition on all continuous paths).

Source independence: 6 passages compared with 1 source ([C] §7.1, Proposition 7.1, proof of Theorem 7.3, §7.3.2, §8.3.2, proof of Proposition 8.5), none shared; largest share [A], 6 of 11 locators, text and table of contents not readable; contents compared with [C] Chapters VII–VIII: independent (Layer 2 alone spans §7.2, §7.3.2 and §8.3.2, Layers 3–4 have no counterpart).

Research link: The final target is the joint limit of component sizes and surpluses in the critical window of Aldous (1997), Corollary 2 and Theorem 3, with the exploration and fluid limit of Curien (2024), Theorem 7.3 and Proposition 8.5; rests on the README's citations and on [C] as read.

## Not verifiable

- [A, §1.1, (1)–(3), pp. 812–813], cited in §3.1: the paper could not be read (publisher page gives no file; the author's page no longer serves it).
- [A, §1.3, (4)–(7), pp. 814–816], cited in §1.2 and §1.4: same.
- [A, Theorem 3, p. 816], cited in §2.4: same.
- [A, Lemma 25, p. 843], cited in §3.4 for finite expectation of the full squared sum: same.
- [A, Corollary 2, p. 814], cited in §4.3: same.

## Source issues

- none

## For the human reviewers

- **Not tested.** Aldous (1997), Annals of Probability 25, carries 6 of the README's 11 source locators; no legal copy was readable, so its locators, wording and table of contents were not compared.
- **Scope.** The second source, Curien, arXiv:2412.19752v1, is a set of unpublished lecture notes; the statements taken from it (Theorem 7.3, Proposition 8.5) were read there.
