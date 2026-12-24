Triage (claude) of REPORT-ExpanderGraphsPartII~1 at b3fb53d
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/ExpanderGraphsPartII/README.md`, Layer 3, §3.2, "Step 0: exposing the matching", item (a) (line 135 on main, unchanged since the reporter's read) says, for disjoint pairs π_1, …, π_m ⊆ P with |P| = ND and σ a uniform perfect matching of P:

    Pr[π_1, …, π_m ∈ σ] = 1/((ND−1)(ND−3)⋯(ND−2m+1)) ≤ (ND−2m)^{-m}.

The only quantification is "for disjoint pairs", so m ranges over 0 ≤ m ≤ ND/2, and the chain is asserted for all of them, including a full prescription 2m = ND. The item is prose only: `TauCetiRoadmap/ExpanderGraphsPartII/Suggested.lean` pins no statement of Step 0(a) (its §3.2 part has `pairingGraph`, `allPairings`, `goodPairings`, four sanity lemmas and `random_regular_graphs_expand`).

Checked by me.

- The equality is right for every 0 ≤ m ≤ ND/2: the matchings containing m given disjoint pairs are the matchings of the remaining ND−2m elements, so the probability is (ND−2m−1)‼/(ND−1)‼ = 1/∏_{j=1}^{m}(ND−2j+1), every factor being an odd positive integer (ND is even).
- The inequality holds when 2m < ND: each factor satisfies ND−2j+1 ≥ ND−2m+1 > ND−2m > 0, so the product is at least (ND−2m)^m > 0. It also holds trivially at m = 0 (both sides are 1, including ND = 0).
- At 2m = ND with m ≥ 1 the right-hand side is 0^{-m}. As mathematics this is undefined (the bound has no content); under the real-number conventions of the pinned Mathlib (x⁻¹ = 0 at x = 0, so `1 / (0:ℝ)^m = 0` and `(0:ℝ)^(-(m:ℤ)) = 0` for m ≥ 1) it is false, since the left-hand side is 1/(ND−1)‼ > 0.
- The reporter's instance, verified by hand: N = 2, D = 3, ND = 6, m = 3. The six half-edges have 5·3·1 = 15 perfect matchings; three disjoint pairs cover P, so exactly one matching contains them, probability 1/15 = 1/(5·3·1), which agrees with the exact formula. The stated bound would be (6−6)^{-3} = 0^{-3}.
- The only use of the bound, §3.2 Step 4, is unaffected: there m = m_u with m_u ≤ Du/2 (otherwise the probability is 0, as that step says) and u ≤ N/4, so 2m ≤ Du ≤ ND/4 < ND, and the step's own inequality ND−2m ≥ D(N−u) ≥ 3DN/4 > 0 follows. So the route and the target `random_regular_graphs_expand` stand; only the range of validity of the inequality in Step 0(a) is misstated.

Taken from the reporter. That the formal development proved the exact formula for all prescriptions and the power bound only under 2m < ND (the merged commit touches `TauCeti/Combinatorics/Enumerative/PerfectMatching.lean` and `TauCeti/Combinatorics/Enumerative/PerfectMatching/Completion.lean`; I listed its files but did not rest the verdict on its declarations). The verdict rests on the hand computation above.

Kind: the report is filed as `false-statement`; in substance it is a missing hypothesis on the second half of the displayed chain. Right in substance but imprecise, hence confirmed.

## Correction

Item changed: `TauCetiRoadmap/ExpanderGraphsPartII/README.md`, Layer 3, §3.2, Step 0(a). No other item and no statement in `TauCetiRoadmap/ExpanderGraphsPartII/Suggested.lean` changes.

Step 0(a) should separate the two assertions and give each its range:

- Exact formula. For disjoint pairs π_1, …, π_m ⊆ P (so 0 ≤ m ≤ ND/2, a full prescription 2m = ND included), Pr[π_1, …, π_m ∈ σ] = 1/((ND−1)(ND−3)⋯(ND−2m+1)), the empty product being 1.
- Bound. If moreover 2m < ND, then Pr[π_1, …, π_m ∈ σ] ≤ (ND−2m)^{-m}. (The case m = 0 holds trivially; for 2m = ND with m ≥ 1 the right-hand side is not defined and no bound is claimed.)

Optionally, Step 4 can say where the hypothesis comes from when it invokes Step 0(a): 2m_u ≤ Du ≤ ND/4 < ND for u ≤ N/4. Its existing inequality ND−2m ≥ D(N−u) ≥ 3DN/4 already implies this, so that addition is a clarification, not a repair.
