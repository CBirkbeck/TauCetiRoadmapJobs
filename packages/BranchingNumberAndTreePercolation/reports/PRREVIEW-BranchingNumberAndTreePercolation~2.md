# Review of BranchingNumberAndTreePercolation (pull request #6478 at a4c2f33)

**Verdict:** accepted

**Summary.** Accepted: no finding. The two remarks of the previous review are repaired, and the whole roadmap was reviewed again: every statement was recomputed on the one-vertex tree, finite trees, the ray, the binary tree, the comb and the `n!` tree, the author's own routes (max-flow min-cut by the decreasing recursion, the spherically symmetric case, the subtrees at the root, the second-moment bound, Lyons's theorem from the two moment bounds) were re-derived, and every Lyons–Peres locator agrees with the authors' text. There is no small correction and one format note, not blocking. Left for a human: Lyons (1990) was not read, and one of the four outside Lean repositories is named without a licence.

## N01 — Two facts about the open cluster are proved three times inside other proofs

In `Suggested.lean` the prefix-closure of the open cluster and "infinite exactly when it meets every level" (the first bullet of 3.1) are proved inline in `percolationProb_mono`, in `antitone_tendsto_reachLevel` and in `ofReal_percolationProb_le_cutset`, and the measurability of the level events twice. Since these proofs are meant to be moved to the library, stating the two facts once as theorems would shorten the file by about sixty lines and give 3.3 the same facts by name.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Rays | finite tree; ray; comb | finite: no ray (a ray is injective); ray: `r n = 1ⁿ`; comb: spine is the only ray | iff holds both ways; proof has no `sorry` | none |
| 1.2 Cutsets cut off a whole level | ray `C = {[1,1,1]}`; binary `T_n`; binary "last letter 1" | `U = {[], [1], [1,1]}`, `N = 3`; `N = n`; ray `[2], [2,2], …` avoids it | Checks true | none |
| 1.3 Max-flow min-cut on a tree | finite tree; root without child; binary `c ≡ 1`; ray `c = 2^(−n)`; recursion `K_N` | finite: `∅` gives inf `0`, level sums force strength `0`; binary `2 = 2`; ray `0 = 0`; `φ(y) ≤ K(y) ≤ c(y)`, strength `lim ∑ K_N([j]) ≥ inf` | true; inf always finite (`T_1` or `∅`), so the maximum is in `ℝ≥0` | none |
| 2.1 The branching number | `t = 0`, `t = ∞`; one-vertex; ray | `t = 0`: sum `∞` iff `C ≠ ∅`; `t = ∞`: sum `0`; finite: `sSup ∅ = 0`; ray: `I(1) = 1`, `I(t) ≤ t^(−n) → 0` | `br`: `0`, `0`, `1` | none |
| 2.2 Branching number and lower growth | finite; comb; binary; `n = 0` term of the liminf | `0 ≤ 0`; `1 ≤ √2`; `2 ≤ 2`; `1^(0⁻¹) = 1`, irrelevant to the liminf | holds; proof has no `sorry` | none |
| 2.3 Flows and the branching number | `t = 0` in `ℝ≥0`; finite; infinite | `(0^n)⁻¹ = 0` forces strength `0`, so `0` is excluded on the flow side; finite: both sets empty, `0 = 0`; infinite: both contain `1` | suprema agree | none |
| 2.4 Spherically symmetric trees | `b`-ary, `b = 0, 1, 2`; 2–3 tree; `n!` tree; comb | `0, 1, 2`; `6^k`, `2·6^k`, `√6`; `∞ = ∞`; flow `c/|T_n|`: children sum `c/|T_k|`, strength `c`; comb `d([1]) = 2 ≠ 0 = d([2])` | equality | none |
| 2.5 The subtrees at the root | root without child; root with one leaf; comb; binary ∨ ternary | `⨆ ∅ = 0`; `0 = 0`; `max(1, 0) = 1`; `max(2, 3) = 3`; `I_T(t) = t⁻¹ ∑ min(1, I_(T_j)(t))` re-derived | holds; pinned `child j` is the subtree at `[j]` | none |
| 2.6 A tree whose branching number is below its growth | degree rule at `[]`, `[2]`, `1ⁿ2v`; levels `m = 0…8` | `2`, `0`, children iff length `≤ 2n`; `1 + ∑ 2^(m−1−n) = 2^⌊(m+1)/2⌋`: `1,2,2,4,4,8,8,16,16`; below `1⁷2` at most length `15` | `br = 1`, `gr = √2` | none |
| 3.1 Percolation and its monotonicity | `p = 0`; `p = 1` on the ray; finite tree | cluster `{[]}`, `θ = 0`; `θ = 1`; `θ ≡ 0`; level events decrease to the infinite-cluster event | Checks true; both proofs have no `sorry` | none |
| 3.2 The first-moment bound | binary `p = 1/2`; ray `C = {1ⁿ}` | flow `2^(−n)` of strength `1` bounds every cutset sum below by `1`, `T_1` gives `1`; `pⁿ → 0` | true; proof has no `sorry` | none |
| 3.3 The weighted second moment | binary `t = 2`, `s = 1`, `p = 7/10`, `n = 6`; `s = 0`; control `t = 1/10` | bound `0.4/1.4 = 2/7`; reach `T_6`: `0.822469`; `E X² = 1.650393`, inverse `0.6059`; `s = 0`: `0 ≤ θ`; control `−19/−18 = 19/18 > 1` | `2/7 ≤ 0.606 ≤ 0.822`; `E X² ≤ 1 + 1/(s(tp − 1))` re-derived | none |
| 3.4 Lyons's theorem | ray; binary `p = 2/3`; comb; finite; `br = ∞`; `br = 1` | `p_c = 1`; roots of `4s² − 5s + 1`: `1/4, 1`, `θ = 3/4`; `p_c = 1`; finite: `p_c = 1 ≠ ∞`; `{θ = 0} = {0}`, `p_c = 0`; `[0,1) ⊆ {θ = 0}`, sup `1` | three clauses true on infinite trees | none |
| Headline: max-flow min-cut (`isGreatest_strength`) | elaborated type against 1.3 | capacities `ℝ≥0`, strengths cast to `[0, ∞]`, infimum over `IsCutset`; flows constrained at non-root vertices only | README = Lean | none |
| Headline: Lyons's theorem (`criticalProb_eq_inv_branchingNumber`) | elaborated type against 3.4 | `¬T.IsFinite`; products `ofReal p * br T` in `[0, ∞]`, `0 · ∞ = 0`; `ofReal p_c = (br T)⁻¹`, `∞⁻¹ = 0` | README = Lean | none |
| Headline: `br ≤ gr`, equality, comb | as 2.2, 2.4, 2.6 | as above | README = Lean | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 (Check) | BranchingProcessesAndRandomGraphs §5.1 | yes, on main | yes: positive exactly when `b p > 1`, or `b = 1` and `p = 1`; so `θ = 0` at `b = 2`, `p = 1/2` | Check only, no `*Needs:*` edge |
| 3.4 (Check) | BranchingProcessesAndRandomGraphs §5.1 | yes, on main | yes: the criterion `b p > 1` | Check only |
| Scope | BienaymeGaltonWatsonTrees §3.1 | yes, on main | yes: defines `bgwLaw ν` | named as what an excluded result would need |

- Previous review: C01 (six results called "not a target") repaired, the six places and the module docstring now say the proof "is given in `Suggested.lean` … to be moved to the library with the definitions"; N01 (the docstring sentence on drafting) repaired, the sentence is gone.
- Source locators checked against the authors' text of Lyons–Peres (version of 19 August 2026), pages read from the running heads: 18, all correct ((1.1) and Examples 1.1, 1.2, p. 4; Example 1.3, p. 5; Exercise 1.2, p. 17; Theorem 3.1 and its proof, p. 78; Exercise 3.3, the definition of `br` and (3.4), p. 81; Theorem 3.5, p. 82; Proposition 5.8, p. 139; the standard coupling and (5.6), p. 140; Corollary 5.10, p. 141; Proposition 5.11, p. 142; (5.11), p. 143; Theorem 5.14, p. 144; Theorem 5.15, p. 145).
- Library declarations opened at the pins: `TauCeti.LocallyFiniteTree`, `IsVertex`, `rootDegree`, `child`, `IsFinite`, `generationSize`, `isVertex_append_singleton`, `IsVertex.of_append`, `isVertex_cons`, `isVertex_prune`, `prune`, `finite_setOf_isVertex_length`, `natCast_generationSize`, the `b`-ary generation count (`TauCeti/Combinatorics/Tree/LocallyFinite.lean`); `map_preimage_setBernoulli`, `setBernoulli_setOf_subset`, `stochasticLE_setBernoulli` (`TauCeti/Probability/Distributions/SetBernoulli.lean`); `TauCeti.StochasticLE.measure_le`; the finite max-flow min-cut (`TauCeti/Combinatorics/Network/ShortestAugmentation.lean`); the lattice `percolationProb`; the seven Mathlib names of the supplier contracts, each in the file named. No ray, cutset to infinity, branching number or tree percolation at the pins.
- Outside Lean developments: the six files named under "Prior formalization" were read at the commits the description gives; all 12 declaration names exist with the hypotheses the README states (`k ≥ 1`, `k p > 1 ∨ p = 1`; `k ≥ 2` at `k p = 1`; `d ≥ 2`, `0 < λ < d − 1`; `χ < ∞ ⟺ β < log 2`); none of the six files mentions a branching number or a cutset, and none declares a name of this `Suggested.lean`.
- Dependency check: `depcheck: 35 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every `*Needs:*` item is a section of this roadmap or a pinned declaration. Nothing changes outside the folder. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates at the pins with `sorry` as the only warning (7 declarations); no `set_option`, no sorried data, no `lemma`. The elaborated types were compared with the README statements: no binder lost. The proved theorems checked for axioms depend on `propext`, `Classical.choice`, `Quot.sound` only.
- One-tactic probe on a scratch copy (`rfl`, `simp`, `infer_instance`, `simp_all`) on the 7 sorried theorems: none closes. No padding found.
- Downstream use: Lyons's theorem (§3.4, the README's first headline; the README names no consumer), 6 clauses: locally finite tree → pinned `TauCeti.LocallyFiniteTree`; infinite → pinned `IsFinite`; `θ_T(p)` → §3.1; `br T` → §2.1; `p · br T` in `[0, ∞]` → Conventions; `p_c(T)` → §3.4. Stated in `Suggested.lean` as `criticalProb_eq_inv_branchingNumber`; it elaborates with no further hypothesis.
- Overlap check: read BranchingProcessesAndRandomGraphs, BienaymeGaltonWatsonTrees, BernoulliPercolation, ElectricalNetworksAndRandomWalks, KestenStigumAndCriticalBranching, CoverTimeBoundsByEffectiveResistance; nothing shared (the first three leave percolation on general trees out in the sentences the README quotes; ElectricalNetworksAndRandomWalks has cutsets of finite networks only and, like CoverTimeBoundsByEffectiveResistance, leaves infinite networks out; KestenStigumAndCriticalBranching mentions neither percolation nor cutsets; the `b`-ary tree of BranchingProcessesAndRandomGraphs §5.1 stays there on its own carrier). No open roadmap pull request states the branching number of a tree, cutsets to infinity or percolation on a general tree.

Source independence: 9 passages compared with 1 source (Conventions on flows, routes of 1.2, 1.3, 2.2, 2.4, 2.5, 3.2, 3.3, 3.4 against Lyons–Peres §1.2, §3.1, §3.2, §5.2, §5.3), none shared; largest share Lyons–Peres, all 18 locators (Lyons 1990 is named without a locator); contents compared with Lyons–Peres: independent (Layer 1 draws on its §3.1, Layer 2 on §1.2 and §3.2, Layer 3 on §§5.2–5.3; the order 1.3 → 2.3 → 3.4 is forced by the `*Needs:*` lines, and 1.3, 2.4–2.6, 3.3 and the route of 3.4 are not the source's).

Research link: The headline is Lyons's theorem `p_c(T) = 1/br T` (Lyons 1990; Lyons–Peres 2016, Theorem 5.15), which Lyons–Peres use for the branching number of Galton–Watson trees (Corollary 5.10) and pair with biased random walks on trees (Theorem 3.5); rests on the README and the Lyons–Peres text read.

## Not verifiable

- R. Lyons, *Random walks and percolation on trees*, Ann. Probab. 18 (1990): not read; the README cites it only as the origin, through Lyons–Peres, with no locator of its own.
- "None of them defines the branching number or cutsets to infinity" (README, end of "Prior formalization"): checked for the six files named, not for the whole of the four repositories.

## Source issues

- none

## For the human reviewers

- **Licence.** The description names four outside Lean repositories; three with Apache-2.0, facebookresearch/atlas-lean with no licence stated. `Suggested.lean` shares no declaration name with the six files named, and works on another carrier.
- **Not tested.** Lyons (1990), named in the References as the origin of Theorem 5.15, was not read; every locator of the README is into Lyons–Peres, read in the authors' copy.
