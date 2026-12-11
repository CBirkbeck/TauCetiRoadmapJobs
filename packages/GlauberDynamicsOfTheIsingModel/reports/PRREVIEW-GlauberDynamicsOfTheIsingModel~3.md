# Review of GlauberDynamicsOfTheIsingModel (pull request #2979 at 2e99f32)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed on small instances (all numbers printed in the Checks agree exactly), every locator into Levin–Peres was read at its place, every cited Tau Ceti and Mathlib declaration exists at the pins with the hypotheses the README gives, and the path-coupling route of 3.1 was elaborated on Hamming space against the pinned library. The previous review's small correction and two format notes are repaired. There is one small correction (two of the five tree lemmas in `Suggested.lean` close in one step) and one format note, neither blocking; three scope facts are left for the human reviewers.

## C01 — Two of the tree lemmas of 4.2 hold in one step from the library, so as targets they ask an implementer for nothing

In `Suggested.lean`, `baryDepth_le` is closed by `Nat.find_le j.isLt` (the witness `k` is the one `baryDepth` is defined with), and `pow_le_card_baryTree` by `simp [Finset.sum_range_succ]` (`b^k` is the last term of the sum). Both were tried on a copy of the file and elaborate. The other three tree lemmas (`baryTree_adj_iff`, `baryTree_parent_eq_iff`, `baryDepth_eq_add_one`) do not close under `simp` or `omega` and are real, if small, targets.

If the two are kept as sanity checks on `baryDepth` and on the vertex count, would a word in their docstrings saying so serve? Otherwise they can stand in the README alone, where 4.2 already states them among the facts the route uses.

## N01 — The docstrings of the two copied definitions carry the section label 1.3, where neither is used

In `Suggested.lean`, `backwardMap` and `backwardCoalescenceTime` open with "1.3 (copied verbatim from CouplingFromThePast …)". Section 1.3 of the README defines the update and proves its law and monotonicity; the backward composition and its coalescence time first occur in 3.3. Would "3.3" be the label meant?

## Previous findings

- The previous review, of `c733371`, had no finding (no R-numbered remark).
- C01 (scope paragraph did not name CurieWeissModel) — repaired: "the low-temperature slow mixing on the complete graph (`α > 1`) and the mean-field free energy are CurieWeissModel (5.1 and 1.2)". Both sections exist on main with those subjects.
- N01 (a Check of 1.2 stated no value) — repaired: the Check now gives the row of the path at `e^β = 2` from the all-plus configuration, "`72/85` at `x`, `1/15` at each configuration with one end reversed and `1/51` at the configuration with the middle reversed"; recomputed, all three agree.
- N02 ("as soon as `ε < 1/n`") — repaired: "for `c < 0` its right side is `0` for every `ε ≤ n`, and for `c = 0` for every `ε`".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 The Ising law | one edge at `e^β = 2`; coupling `−A` instead of `−½A`; `V` empty | `Z = 5`, agreement `4/5`; with `−A`: `Z = 17/2`; `TauCeti.ising` sums ordered pairs, `gibbs ∝ exp(−βU)`; one configuration, mass 1 | definition is the law of LPW Chapter 15 | none |
| 1.2 Heat-bath formula | 7 graphs × `e^β ∈ {1, 3/2, 2, 1/2}`; path row at `e^β = 2`; `V` empty | formula row = conditional-law row exactly in all 28 cases; `72/85, 1/15, 1/51`; both sides `⊤ • 0 = 0` | true for every real `β` | none |
| 1.3 Monotone grand coupling | `x ≤ y` with `β ≥ 0`; one edge, `β < 0`, `p(x,v) < u ≤ p(y,v)`; Lean body `decide (p < u)` | `S(y,v) ≤ S(x,v)`, `p(y) ≤ p(x)`; images `(−,+)` and `(+,−)` incomparable; `true` (spin −1) iff `u > p` | monotone iff stated hypothesis; Lean = README | none |
| 2.1 Chen's theorem | two points, rows `(½,½)`; swap kernel; `S` empty; `z` with constant eigenvector | `θ = 0`, eigenvalues `1, 0`; `W₁ = d`, needs `θ ≥ 1`, eigenvalue `−1`; empty spectrum; constant vector forces `z = 1` | true without `θ < 1`; source proof (LPW p. 180) never uses it | none |
| 2.2 One-step coupling | one edge `e^β = 6/5`; one edge `e^β = 1/2`; no edge, `n = 2` | coupling mean `36/61` = bound, Lipschitz lower bound `36/61`; row TV `1/2` four times vs bound `1/5`; `1/2 = 1/2` | bound attained; false for `β < 0` as the Check says | none |
| 3.1 Fast mixing (both forms) | `n = 1`; 5 graphs × `e^β ∈ {1, 11/10, 5/4}`, `t ≤ 5`; `C₄` at `e^β ∈ {2,3,5}`; edge at `e^β = 1/3`; path at `e^{2β} = 3` | gap `1 = c/n`; gap ≥ `c/n` (e.g. triangle `0.2706 ≥ 0.2700`), `d(t) ≤ n(1−c/n)^t` all 15; `C₄` gap `= c_e/4` exactly (`1/34`); `d(1) = 9/20 > 1/5`, eigenvalues `1, 9/10, 1/10, 0`; `Z = 32/3`, `d(0) = 31/32` | true; each negative control fails as printed | none |
| 3.2 Complete graph | `n = 1`; `n = 2`, `e^{α/2} = 5/4`; `n = 2`, `e^β = 1/3` | `t_mix = 1` for `ε < ½`, bound `⌈log(1/ε)/(1−α)⌉₊ ≥ 1`; `tanh = 9/41`, `c = 32/41 ≥ 1 − α ≈ 0.554`; bound `2`, `d(2) = 81/200 > 1/4` | true; `α ≥ 0` needed | none |
| 3.3 Coalescence bound | `V` empty; `c ≤ 0`; one vertex; one edge `e^β = 1/3`, `t = 1` | both sides `0`; right side `≥ 2n² ≥ 1`; bound `0` for `t ≥ 1`, `T ≤ 1`; `P(T>1) = 1 > 4/5` | true with no `c > 0` or nonemptiness hypothesis, as stated in Lean | none |
| 4.1 The cycle | `n ∈ {3,4,5}` × `e^β ∈ {1,2,3}`; triangle `e^β = 1/2`; `cycleGraph 2` at `e^β = 3` | computed gap = `(1−tanh 2β)/n` in all 9 (e.g. `2/51`, eigenvalue `49/51`); eigenvalue `83/102`, gap `19/102 < 32/51`; `cycleGraph 2` is one edge (`decide`), gap `1/10 ≠ 1/82` | true; `β ≥ 0` and `n ≥ 3` both needed | none |
| 4.2 The tree | `b = 0`; `b = 1`; `(b,k) = (2,1)` at `e^β ∈ {1, 6/5, 5/4}`; `(2,2)` at `β = 0`; `(2,1)` at `e^β = 1/3` | one vertex, `N = 1`; path, parent `j−1`, depth `j`; `t_mix(¼) = 3,4,4` vs `10,19,25`, `t_mix(1/100) = 11,15,16` vs `19,39,50`; `10` vs `31`; `19 > 3` | true; tree lemmas hold incl. `b = 0` (both sides false) | C01 |
| 4.3 Removing edges | `G' = G` one edge `e^β = 1/3`; edge → no edge at `e^β = 2`; `V` empty; path → three isolated vertices | `γ = 1/10 > 1/90`; `γ = 1/5`, `γ' = 1/2 ≤ 64/5`; both gaps `sInf ∅ = 0`; `γ ≥ e^{−12β}/3` | true for `β ≥ 0`; factor `e^{2βr}·e^{2β(Δ+r)}` matches the library's comparison theorem | none |
| `baryDepth_le`, `pow_le_card_baryTree` (C01) | one-step probes on a copy | `Nat.find_le j.isLt` closes the first; `simp [Finset.sum_range_succ]` the second | hold by one library step | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | QuantumOptimization 1.1 | yes (main) | yes: `spin` (−1 on `true`), `ising` over ordered pairs | realised by Tau Ceti `QuadraticBinary/Basic.lean` |
| Conventions, 1.1 | SimulatedAnnealing 3.1 | yes (main) | yes: `gibbs U β` with mass `exp(−βU)/Σ` | realised by Tau Ceti `Gibbs/Basic.lean` |
| Conventions | MarkovChainMixing 6.1 | yes (main) | yes: `glauber` | Tau Ceti `Kernel/Glauber.lean` |
| 1.2, 2.1, 3.1 (Checks) | MarkovChainMixing 5.3 | yes (main) | yes: `hypercubeWalk n`, bound `n(1−1/n)^t` on the separation distance | Checks only |
| 1.3 | CouplingFromThePast Conventions | yes (main) | yes: jointly measurable `f` with `ρ.map (f x) = κ x` | |
| 3.3 | CouplingFromThePast 1.1, 2.1 | yes (main) | yes: `backwardMap`, `backwardCoalescenceTime`; copies agree character for character | |
| 3.3 | CouplingFromThePast 3.2 | yes (main) | yes: `P(T>t) ≤ height(⊤)·d̄(t)` for a monotone representation on a finite bounded partial order | `V → Bool` has `⊥`, `⊤`; height `n` |

- Source locators checked against the text: 17 of 17, all LPW (Section 3.3.5 and (3.8); Section 12.2, p. 163; Theorem 13.1, p. 180; Example 13.4, p. 181; (15.1), p. 215; Theorem 15.1 with (15.2)–(15.7), pp. 215–216; Lemma 15.3, p. 216; (15.10)–(15.12), pp. 216–217; Theorem 15.4(i), p. 218; Theorem 15.5, (15.15), (15.17), pp. 219–220; Theorem 15.6, (15.19), pp. 220–221; Proposition 15.8, pp. 221–222; Example 22.2, pp. 305–306; Section 25.2, pp. 350–351). The three primary references were checked against Crossref: titles, containers, years and pages agree.
- Library declarations opened at the pin: 36 of Tau Ceti in 13 files (all present; hypotheses of the three path-coupling theorems, the Dirichlet comparison, `glauber`, `gibbs`, `ising`, `absSpectralGap`, `spectralGap`, `wassersteinEDist` read) and 27 of Mathlib (all present in the files named). No Chen-type theorem and no Ising Glauber statement exists at the pin; `exact?` on 2.1 finds only the roadmap's own declaration.
- Cross-roadmap citations resolved: 7 supplier citations (table above) and 12 boundary citations in the scope section (CurieWeissModel 5.1, 1.2; GibbsMeasuresAndTheIsingModel 3.1, 4.1, 4.2, 5.2; ConstructiveFieldTheoryPhi4 3.1, 2.1; MarkovRandomFieldsAndAutoModels 3.2; DimerModelsAndLozengeTilings Layer 4; MarkovChainMixing sections; SimulatedAnnealing Layers 1, 3), all on main with the stated subject.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates; 18 warnings, all `declaration uses sorry`. Elaborated types compared with the README statements for all 25 declarations: generality agrees; the three definitions that drop section binders (`isingGibbs`, `neighbourSum`, `isingUpdate`) do not need them; casts of `maxDegree` and of the edge count are real.
- Route probe: on `Hamming fun _ : V ↦ Bool` with `V` finite and nonempty, `Kernel.wassersteinEDist_apply_le_mul_edist` (with `E` the pairs at distance 1), `Kernel.tvToStationary_le_pow_mul_diam`, `Hamming.one_le_dist_of_ne`, `Hamming.exists_dist_add_dist_eq_of_dist_ne_one` and `Hamming.diam_univ_le_card` combine to `d(t) ≤ c^t · n` with every instance found automatically, as 3.1 says.
- Automatic checks: all passed at this head. The pull request changes only this folder (README, `Suggested.lean`, `metadata.toml`). Title and description agree with the head (18 theorems, 7 definitions, 2 copied; suppliers as listed).
- Downstream use: fast mixing (Summary, first headline; LPW Theorem 15.1(i)), 6 clauses: graph and `Δ` → Mathlib `SimpleGraph.maxDegree`; Ising law → 1.1; chain → Tau Ceti `Measure.glauber` with 1.2; `β ≥ 0`, `Δ tanh β < 1` → hypotheses of 3.1; gap, `d(t)`, `t_mix` → Tau Ceti `absSpectralGap`, `tvToStationary`, `mixingTime`; nonempty `V` → 3.1.
- Downstream use: exact sampling (Summary, fourth headline), 5 clauses: update → 1.3 `isingUpdate`; noise law and independence → Mathlib `uniformOfFinset`, `volume` on `unitInterval`, `iIndepFun`, `HasLaw`; coalescence time → CouplingFromThePast 2.1 (copied); monotone-update bound → CouplingFromThePast 3.2; `d(t)` → 3.1.

Overlap check: read CurieWeissModel, MarkovChainMixing, CouplingFromThePast, GibbsMeasuresAndTheIsingModel (main) and HopfieldModelThermodynamics, PerfectSamplingAndMixingTimes, HopfieldNetworks, MeanFieldAndBeliefPropagation, MetastabilityAndCapacitiesOfMarkovChains (open, read at their heads through the roadmap search); nothing shared. CurieWeissModel owns slow mixing at `α > 1`, this roadmap the complete graph at `α < 1`; HopfieldModelThermodynamics 4.2 extends the bounds of 3.1 to real couplings and names this roadmap as owner of the graph case and of the heat-bath formula; PerfectSamplingAndMixingTimes lists the Ising model as not treated.

Source independence: 9 passages compared with 1 source (LPW: proofs of Theorems 13.1, 15.1, 15.4(i), 15.5, 15.6, Lemma 15.3, Proposition 15.8, Example 22.2, Section 25.2), none shared beyond formulas; largest share LPW, 17 of 17 locators; contents compared with LPW Chapter 15 (Sections 15.1–15.6): sections 3.1, 3.2, 4.1, 4.2 take results from 15.1–15.4 in that order, but each with a different scope (3.2 is half of Theorem 15.4, 4.1 the relaxation time only, 4.2 one of two theorems, 4.3 a proposition of 15.4), with 3.3 between them and Layers 1–2 drawn from Chapters 3, 13, 22, 25 and from the proof of 15.1: independent, flagged to the human reviewers.

Research link: the targets are the high-temperature fast-mixing theory of Ising Glauber dynamics as LPW Chapter 15 presents it, resting on Chen (1998), Bubley–Dyer (1997) and Propp–Wilson (1996); LPW p. 215 describes the slow/fast mixing transition as active since the late 1980s. Rests on the README References and LPW.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope: every locator (17 of 17) is to one textbook, Levin–Peres, *Markov Chains and Mixing Times*, 2nd ed. (AMS 2017); Chen 1998, Bubley–Dyer 1997 and Propp–Wilson 1996 are listed as attributions and not cited by locator.
- Scope: README sections 3.1, 3.2, 4.1, 4.2 take their results from LPW Sections 15.1–15.4 in that order, each with a narrower scope; Layers 1–2 and 3.3 do not. Judged independent; a human may weigh it differently.
- Scope: the open roadmap HopfieldModelThermodynamics (4.2) states the `d(t)` and `t_mix` bounds of 3.1 for arbitrary real couplings; this README lists fast mixing under a general Dobrushin condition as not treated.
