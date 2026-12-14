# Review of HopfieldNetworks (pull request #2955 at 9ecc77d)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the design note states the energy change of a flip, and its sign, with no symmetry hypothesis, and the roadmap's own Check of 1.3 refutes it as written. Every theorem, route and Check of Layers 1 to 5 was recomputed and holds, and every locator into Ramsauer et al. and MacKay was read at its place. There are three small corrections and one format note, none blocking; two facts are left for the human reviewers (the kind of sources, and two definitions whose shape coincides with an outside formalization).

## R01 (P2) — The design note gives the energy change `2 s_i h_i − 2 W i i` of a flip, and its negativity for `W i i ≥ 0`, without assuming `W` symmetric, and that is false

In the design note, under "Why keep on a tie" (README lines 75–77), the text says that the energy "then changes by exactly `2 s_i h_i − 2 W i i`, which is negative when `W i i ≥ 0`". The Conventions make `W` an arbitrary real matrix, with symmetry a hypothesis "where it is needed", and the design note is announced as fixed "before any target", so a reader takes the sentence for all `W`. For a general `W` the change is `s_i Σ_(j≠i) (W i j + W j i) s_j + 2 θ_i s_i`, which equals the stated value only when `W` is symmetric.

The roadmap's own Check "Symmetry is needed" in 1.3 is the counterexample: `W 1 2 = 1`, `W 2 1 = −1`, zero diagonal, `θ = 0`, both spins `1`, unit 2. There `s_2 h_2 = −1`, so the sentence predicts a change of `−2`, while the energy is `0` on all four configurations and the change is `0`. Section 1.1 states the same formula correctly ("when `W` is symmetric").

The smallest change: insert "for symmetric `W`" in that sentence ("and for symmetric `W` the energy then changes by exactly …").

## C01 — The description calls QuantumOptimization an open pull request; it is on main

The description says "QuantumOptimization 1.1 (open, …)" and lists that pull request under "Depends on (suppliers still open; they merge first)". QuantumOptimization is on main (its pull request was merged on 2026-11-23), and its 1.1 and `Suggested.lean` carry `spin` and `ising` with the bodies copied here. The text that would be right: "QuantumOptimization 1.1 (on main) owns spin configurations and the Ising energy", with no open dependency. The description also still says nothing of the *Prior formalization* section the last commit added to the README; one sentence naming Cipollina, Karatarakis and Wiedijk would tell a reader that 1.3, 2.2 and the case `d = 0` of 4.2 have a published formal proof in another setting.

## C02 — At the Tau Ceti commit that main pins, `spin` and `ising` are library declarations, so the copies become unnecessary once main is merged

The module docstring of `Suggested.lean` and the Conventions say that `spin` and `ising` are copied because QuantumOptimization's Lean file cannot be imported. That is right at this branch's pin (Tau Ceti `2fd255d`, which has neither). Main pins Tau Ceti `f98bd9c`, where `TauCeti/Combinatorics/Optimization/QuadraticBinary/Basic.lean` declares `TauCeti.spin` and `TauCeti.ising` with the same bodies (`if x i then -1 else 1`, and the double sum over ordered pairs plus the field term). After merging main, the two copies can be replaced by an import of that module and `open TauCeti (spin ising)`, and the README can cite the declarations under "From Tau Ceti" instead of saying "copied verbatim"; the statements do not change.

## C03 — Two pointers in *Prior formalization* are inexact: a file path lacks its first directory, and the convexity of log-sum-exp is on another carrier

The paragraph places `error_correction_guarantee` in `Papers/Hopfield82/ContentAddressableMemory.lean` of or4nge19/HopfieldNet at commit b21acdc. No file has that path at that commit; the file is `HopfieldNet/Papers/Hopfield82/ContentAddressableMemory.lean`. What the README says of it is accurate: the theorem's proof is the structure field `completion_guarantee` applied to its arguments.

The same paragraph says SpinGlass proves the derivative of log-sum-exp "and its convexity on `EuclideanSpace ℝ ι`". At commit dc1d382, `hasFDerivAt_logSumExp` is about `EuclideanSpace ℝ ι`, but `convexOn_log_sum_exp` in `LogSumExpConvex.lean` is `ConvexOn ℝ univ` for functions `x : α → ℝ`. "The derivative on `EuclideanSpace ℝ ι` and the convexity on `α → ℝ`" is exact.

## N01 — Several sentences narrate how the text was written or reviewed

A README is read as a timeless statement, and these sentences are about its history: in *Prior formalization*, "which should have said so from the start", "Its drafting did not use these developments", "was read at commit …", and "M. Cipollina has stated on this pull request that … that work could not be checked here"; in 1.3 and 3.1, "his paper was not consulted" and "no paper of theirs was consulted, so the hypotheses above are not compared with a published statement"; and "Proved here" after each route, which a reader may take for "formalized". Would the credits read as facts about the cited developments (what each proves, at which commit, in which file), the attributions as plain attributions, and the remark on the unpublished formalization move to the pull request's description?

## Questions for the author

- 3.1 carries no locator: the period-two theorem is attributed to "Goles and coauthors" with no paper named. Is the intended source Goles-Chacc, Fogelman-Soulié and Pellegrin, *Decreasing energy functions as a tool for studying threshold networks*, Discrete Applied Mathematics 12 (1985), 261–277? I could not open it (the publisher's page is paywalled), so I cannot say which theorem number, or whether its hypotheses on the diagonal and the tie rule are those of 3.1. The route in the README is complete and I checked it, so nothing rests on the answer except the citation.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Design note, flip formula | `W12 = 1`, `W21 = −1`, spins `(1,1)`, unit 2 | formula `−2`; true change `0` (energy `≡ 0`) | false without symmetry | R01 |
| 1.1 local field and energy | one unit `(w), t`; two units off-diagonal `1` | `E = −w/2 − ts`, flip `2ts`; `E = −s₁s₂`: `−1, 1`; Lean value `½+½ = 1` at `(false,true)` | holds | none |
| 1.2 update, stability | `W = 0, θ = 1`; two units `x = (false,true)` | spin `1` stable, `−1` not; fields `(−1,1)`, sync gives `(true,false)` (elaborated) | holds | none |
| 1.3 energy descent | general flip; `W=(−1)`; nonsymmetric pair; all cases `n ≤ 3`, entries `−2..2` | `ΔE = 2s_ih_i − 2W_ii`; `E ≡ ½` with perpetual flips; 4-cycle; max `ΔE = −2` | holds; both hypotheses needed | none |
| 2.1 at most `2ⁿ − 1` changes | `n = 0`; `n=1`; `n=2`, `θ=(0,−2)`; `n=3`, `θ=(−3,−1,1)`; search `{−1,0,1,2}` | `2⁰−1 = 0`; energies `1,−1`; `3,1,−1,−3`; `6,4,2,0,−2,−4,−6`; maxima `1,2,4` | holds; parity argument for `n ≥ 3` checked | none |
| 2.2 convergence, fair schedule | `W=0, θ=(1,1)`, unit 1 only | stops at `(1,−1)`, unit 2 field `1` against spin `−1` | holds; fairness needed | none |
| 3.1 period one or two | `L(t+1) − L(t)`; 3-cycle `W`; `W=(−1)`; all symmetric `n ≤ 3`, entries `−2..2` | `−Σ(s_i(t+1) − s_i(t−1))h'_i`, terms `0` or `2|h'|`; period 3; period 2; no orbit of other period | holds for any diagonal | none |
| 4.1 alignment margin | `p=1`; `p=n`; Hadamard orders 2, 4, 8, all subsets | `n−2d−1` attained; `hebb = 0`, bound `−2nd`; 2099232 cases, 0 violations, 21548 equalities | holds | none |
| 4.2 retrieval | non-orthogonal triple on 4 units; `p=n=4`; exhaustive cases with `p(2d+1) < n` | fields `(3,3,3,1)`, unit 4 flips; zero fields; synchronous retrieval in every case | holds | none |
| 5.1 energy and update | patterns `±1`; `N=0`; `N=1` | `tanh(βξ)`, `−β⁻¹ log cosh βξ + ξ²/2 + ½`; `‖ξ‖²/2`, update `0` (elaborated); `½(ξ−x)²` | holds; lower bound `½(‖ξ‖−M)²` rederived | none |
| 5.2 derivative | `β=0`, patterns `1,0`; `N=0` | true derivative `ξ`, stated `ξ − ½`; `⟨ξ,·⟩` with update `0` | holds for `β ≠ 0` | none |
| 5.3 descent | `η = fξ` in Jensen bound; `β=−1`, `ξ=1`; `β=0`; `N=1` | gain `−½‖fξ−ξ‖²`; `1.43 < 2.05`; `¾ > ½`; equality | holds for `β > 0`, sharp | none |
| 5.4 global convergence | `β=0`; `β=−3`, `ξ₀=a`; `N=0` | constant orbit; 2-cycle `±a`, `a ∈ (0.99,1)`; iterates `0` | holds for `β ≥ 0` | none |
| 5.5 one-step retrieval | `±1`, `β=3`, `ξ=1`; `N=1`; `β=−1`, patterns `1,0`, `ξ=−3` | `0.0049452 ≤ 0.0049575`; `0 ≤ 0`; `0.0474 > 0.0018` | holds for `β ≥ 0` | none |
| 5.6 stored patterns | `±1`, `β=3`, `r=0.2`; ten orthonormal, `β=10`; `r=0`; `β=0` | `ε=e^(−4.8)`, `2ε=0.016`, `L=0.099`; `18e^(−8)=0.006`, `L=0.12`; `f(1)=tanh 3 ≠ 1`; mean within `2M(N−1)/N ≤ r` | holds; `r ≥ 0` forced since `M ≥ ‖X i‖` | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1, Layer 1 Dependencies | QuantumOptimization 1.1 | yes, on main | yes: `spin`, `ising`, bodies identical in its `Suggested.lean` | C01, C02 |
| Scope | MarkovChainMixing 6.1 | yes, on main | yes: Glauber kernel of a measure on configurations, reversibility | not used |
| Scope | SimulatedAnnealing 3.1 | yes, on main | yes: `gibbs U β` on a finite set | not used |
| Scope | PotentialGamesAndPriceOfAnarchy 1.2 | yes, on main | yes: `hasFiniteImprovementProperty_iff` | not used |
| Scope | FirstOrderOptimization 1.1 | yes, on main | yes: sufficient decrease `η(1 − Kη/2)`; needs `K ≤ 1` at `η = 1` | not used |
| Scope | PolicyGradientMethods 3.1 | yes, on main | yes: softmax parametrization | not used |
| Scope | OnlineLearningAndLittlestoneDimension Layer 3; UniversalApproximation | yes, on main | yes: perceptron; one-hidden-layer networks | not used |

- Source locators checked against the text: 16 into Ramsauer et al. (RAMSAUER20 lines 64, 118–161, 170–216, 660–712, 809–833, 892, 932, 2733–3302, 3332–3340, 3404–3412) and 5 into MacKay, chapter 42 (printed pp. 506, 507, 508, 520, 521); all agree.
- Library declarations opened at the pin: the 12 Mathlib names of the supplier contracts, each in the file the README gives, and the two Tau Ceti names in `TauCeti/Analysis/SpecialFunctions/Log/SumExp.lean` (namespace `Finset`); all present with the stated content.
- Cross-roadmap citations resolved: 8, all on main (table above). Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed, including the targeted build. One-tactic probe: each of the 12 theorems fails under `simp` and under `rfl`; none is padding. Elaborated types compared with the README for all 24 declarations: `spin` and `hebb` do not carry `[Fintype ι]`, which neither needs; no hypothesis is lost.
- Headline theorems (1.3, 2.1, 2.2, 3.1, 4.1, 4.2, 5.2, 5.3, 5.4 twice, 5.5, 5.6): all statable and stated; README and Lean generality agree.
- Outside-formalization credits opened at the commits named: HNBM `Core.lean`, `aux.lean`, `Main.lean`, `HNquivHebbian.lean`, its licence file; NeuralNetworks `Basic.lean`, `Energy.lean`, `Convergence.lean`; SpinGlass `LogSumExp.lean`; HopfieldNet `ContentAddressableMemory.lean`. The named declarations exist and say what the README reports (C03 for one path).
- Duplication by object: nothing on Hopfield dynamics, Hebbian weights or the modern energy in Mathlib or Tau Ceti at either pin; RestrictedBoltzmannMachines, GlauberDynamicsOfTheIsingModel, SoftmaxCrossEntropyAndAttention and GibbsMeasuresAndTheIsingModel (main) name HopfieldNetworks as the owner of these objects.
- Downstream use: asynchronous convergence (2.2, the first headline of the Summary), 7 clauses: finite type of units → Mathlib; configurations and spins → QuantumOptimization 1.1; symmetric `W` → Mathlib `Matrix.IsSymm`; nonnegative diagonal, fair schedule → stated inline; trajectory → 2.1; stability → 1.2.
- Downstream use: global convergence of the modern network (5.4), 6 clauses: inner product space, iterates, cluster points, compact, connected → Mathlib; energy and update → 5.1; `β ≥ 0` → stated. Downstream use: `hopfieldEnergy (hebb ξ) 0` as used by HopfieldModelThermodynamics (open), 2 clauses: energy → 1.1; weights → 4.1; value `PN/2 − ½ Σ_μ ⟨σ^μ, s⟩²` recomputed.

Overlap check: read HopfieldModelThermodynamics (open), MeanFieldAndBeliefPropagation, ReinforcementLearningConvergence, RestrictedBoltzmannMachines, GlauberDynamicsOfTheIsingModel, CurieWeissModel; nothing shared (HopfieldModelThermodynamics consumes 1.1 and 4.1 of this roadmap and owns the positive-temperature model; spins and the Ising energy are QuantumOptimization's).

Source independence: 11 passages compared with 2 sources, none shared; largest share RAMSAUER20, 16 of 21 locators; contents compared with RAMSAUER20 (Section 2 and Appendix A.1): independent (5.5 and 5.6 reverse the paper's Theorems 4 and 5, the capacity theorems are left out, and the order 5.1 → 5.3 → 5.4 and 5.5 → 5.6 is forced by the *Needs:* lines).

Research link: Layer 5 states Theorems 2, 4 and 5 of Ramsauer et al. (2020, ICLR 2021) in sharpened forms; Layers 1–2 are the energy argument of Hopfield (1982), formalized by Cipollina, Karatarakis and Wiedijk (2026); HopfieldModelThermodynamics builds on 1.1 and 4.1. Rests on the README and RAMSAUER20.

## Not verifiable

- Hopfield (1982) and the Goles papers: the publishers' pages are paywalled or refused the request; the README cites neither for a statement and marks both as named only.
- The brute-force Check of 3.1 for four units and the third Check of 2.2 (round-robin schedules) were not recomputed; the same searches for up to three units were.

## Source issues

- **Misprint** in RAMSAUER20 at Theorem A9, eq. (405), p. 57: the source says the quantity ε is at most `e (N − 1) M exp(−β Δ_i)`; it should be `e (N − 1) exp(−β Δ_i)`, the factor `M` entering only through eq. (403); affects nothing.

## For the human reviewers

- **Scope.** The cited sources are a machine-learning conference paper (Ramsauer et al., ICLR 2021) and one chapter of MacKay's textbook; Hopfield (1982) and Goles are named without being read. Layers 1–4 are proved in the README itself.
- **Licence.** `asyncUpdate` and `IsStableState` in `Suggested.lean` have the same body shape as `updateState` and `isFixedPoint` of or4nge19/NeuralNetworks, `NeuralNetworks/Hopfield/Basic.lean` (Apache-2.0, commit 15b2e42). The README says so and states that the development was not used.
- **Licence.** The README reports a statement made by M. Cipollina on this pull request about an unpublished formalization of Ramsauer et al.; whether that sentence belongs in the roadmap is yours to decide.
