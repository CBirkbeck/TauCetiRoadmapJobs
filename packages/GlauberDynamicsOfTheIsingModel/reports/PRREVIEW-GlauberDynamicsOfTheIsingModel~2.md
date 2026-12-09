# Review of GlauberDynamicsOfTheIsingModel (pull request #2979 at c733371)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the four lines changed since `3b52933`: the Tau Ceti module that holds `Kernel.toMatrix` is now cited and imported as `TauCeti.Probability.Kernel.Matrix.Basic`, which is where the declaration is at the pin, and `Suggested.lean` elaborates with `sorry` the only warning. The previous review had no finding; its two format notes stand, and there is one new small correction (the scope paragraph does not name CurieWeissModel, now on main, as the owner of two items it lists as not treated). Two scope questions remain for the human reviewers.

## C01 — The scope paragraph lists slow mixing on the complete graph and the mean-field free energy as "not treated here" without naming the roadmap on main that treats them

In the last paragraph of "Scope and ownership" (README lines 558–563), "the low-temperature slow mixing on the complete graph (`α > 1`) and the mean-field free energy" stand in a list with topics no roadmap owns. CurieWeissModel, on main, proves exactly that slow-mixing bound in its 5.1 (`exists_ceil_mul_exp_le_mixingTime_glauber_curieWeiss`, LPW Theorem 15.4(ii)), defines the free energy, and in its own scope lists "fast mixing of the Glauber dynamics at high temperature" as not treated; its Conventions identify `curieWeiss N β 0` with the Ising law of the complete graph at `β/N`, the law of 3.2 here at `α = β`. A reader of this README cannot tell that the two halves of LPW Theorem 15.4 are split between the two roadmaps. Would a clause such as "slow mixing on the complete graph (`α > 1`) and the mean-field free energy are CurieWeissModel (5.1 and its free-energy layers)" serve? Nothing is shared: the two roadmaps state disjoint results.

## N01 — The third Check of 1.2 reports that a comparison was made but states no value

In the Checks of 1.2 (README lines 128–132) the bullet says the formula "was compared exactly" with the conditional-law definition on seven graphs at four temperatures; a reader can recompute nothing from it. One computed row would do, for example the path with three vertices at `e^β = 2`, all spins `+1`: the middle vertex has `S = 2` and `p = (1 + tanh 2β)/2 = 16/17 = e^{2β}/(e^{2β} + e^{−2β})`.

## N02 — In 3.1, "as soon as `ε < 1/n`" is sufficient but is not the threshold

In the paragraph after the two items of 3.1 (README lines 281–284): for `c < 0` the right side of the mixing-time bound is `0` for every `ε ≤ n`, and for `c = 0` for every `ε`. Would "for every `ε ≤ n`" serve?

## Previous findings

- The previous review, of `3b52933`, had no finding (no R-numbered remark).
- N01 (format note) — not repaired: "The formula was compared exactly with `glauber` of the Ising law … at `e^β ∈ {1, 3/2, 2, 1/2}`"; written again above as N01.
- N02 (format note) — not repaired: "that of the third is `0` as soon as `ε < 1/n`"; written again above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `transitionMatrix` (the definition the changed contract line and import serve), copied from MarkovChainMixing 2.1 | two points, rows `(½,½)`; swap kernel; a kernel with an infinite row | `Kernel.toMatrix κ a b = (κ a {b}).toNNReal` at the pin: entries `½`; permutation matrix, eigenvalues `1, −1`; junk entry `⊤.toNNReal = 0` | body `κ.toMatrix.map (↑)` identical to MarkovChainMixing's on main (its line 89); `P x y = κ x {y}` for finite kernels | none |
| 3.2 complete graph against CurieWeissModel's convention (C01) | `n = 2`, one edge, coupling `−½A` over ordered pairs | weight `exp(β σ₁σ₂)` here; CurieWeissModel: `exp((β'/N) Σ_{i<j} σ_i σ_j)` with `β'/N = α/n` | same law at `α = β'`; this roadmap states `α < 1`, CurieWeissModel `β' > 1` | none |

The rows for the untouched statements stand as in the previous review, of `3b52933`.

- Changed passages: 2 (the contract line for `Kernel.toMatrix` in "From Tau Ceti", README line 601; the third import of `Suggested.lean`). Both name `TauCeti/Probability/Kernel/Matrix/Basic.lean`, which exists at the pin and defines `ProbabilityTheory.Kernel.toMatrix`; the former `Kernel/Matrix.lean` is now a directory of six modules.
- Library declarations opened at the pin: `Kernel.toMatrix`, `toMatrix_apply`, `coe_toMatrix_apply` (`TauCeti/Probability/Kernel/Matrix/Basic.lean`); `TauCeti.wassersteinEDist`, `wassersteinEDist_le`, `wassersteinEDist_dirac_dirac` still in `TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Basic.lean`.
- Cross-roadmap citations: the four suppliers (MarkovChainMixing, SimulatedAnnealing, QuantumOptimization, CouplingFromThePast) are now on main; the cited sections (MarkovChainMixing 2.1; SimulatedAnnealing 3.1; QuantumOptimization 1.1; CouplingFromThePast 1.1, 2.1, 3.2) and the eight cited declarations are present there.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates; 13 warnings, all `declaration uses sorry`, nothing else.
- Automatic checks: all passed at this head. Against the merge base the pull request changes only this folder (README, `Suggested.lean`, `metadata.toml`).
- Pull request text: title and description agree with the head; the description already names `TauCeti.Probability.Kernel.Matrix.Basic`. The seeded sample does not fall in the changed passages (no source locator changed).

Overlap check: read CurieWeissModel, MarkovChainMixing, CouplingFromThePast, GibbsMeasuresAndTheIsingModel (on main); the open HopfieldModelThermodynamics, PerfectSamplingAndMixingTimes, HopfieldNetworks, MeanFieldAndBeliefPropagation and LumpabilityAndKemenyConstant are not among the heads whose files were available, so ownership against them was not checked; nothing shared. CurieWeissModel owns slow mixing on the complete graph at `β > 1` and leaves high-temperature fast mixing untreated; this roadmap owns the complete graph at `α < 1` (C01 asks for the citation). MarkovChainMixing owns the Glauber dynamics of an arbitrary law and is cited for it.

Source independence: changed passages only; 2 passages compared with 1 source (LPW), none shared (both are library file names); largest share LPW, 17 of 17 locators; no layer added, removed or reordered, so the arrangement stands as judged in the previous review: independent, flagged to the human reviewers.

Research link: the targets are the high-temperature fast-mixing theory of Ising Glauber dynamics as LPW Chapter 15 presents it, resting on Chen (1998), Bubley–Dyer (1997) and Propp–Wilson coupling from the past; LPW p. 215 describes the slow/fast mixing transition as active since the late 1980s. Rests on the README References and LPW.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope: every locator (17 of 17) is to one textbook, Levin–Peres, *Markov Chains and Mixing Times*, 2nd ed. (AMS 2017), Chapters 3, 12, 13, 15, 22, 25; no research article is cited directly.
- Scope: README sections 3.1, 3.2, 4.1, 4.2, 4.3 follow LPW Sections 15.1–15.4 in order; Layers 1–2 and 3.3 do not. The arrangement was judged independent; a human may weigh it differently.
