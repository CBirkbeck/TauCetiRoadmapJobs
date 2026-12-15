# Review of HopfieldNetworks (pull request #2955 at 64eeffe)

**Verdict:** accepted

**Summary.** Accepted: every statement, route and Check was recomputed and holds, including the retrieval condition of 4.2 weakened to `p(2d + 1) ≤ n`, the cited Tau Ceti and Mathlib declarations exist at the pins with the stated hypotheses, and all locators into Ramsauer et al. and MacKay match the texts. The four remarks of the previous review are repaired. There are no findings, one small correction and one format note, neither blocking. The scope, the on-screen-only licence of MacKay's text and the coincidence of some definitions with public formalizations are left to the human reviewers.

## C01 — The list of coinciding shapes leaves out the closest one

The paragraph *Prior formalization* says "Some shapes coincide" and names NeuralNetworks and HNBM (README lines 584–586). A reader who wants to know which public definitions the Lean file resembles is not told that the nearest is velvetmonkey/hopfield-lean, which the README cites further down only for its theorems. At commit 38d296f its `Hopfield/Defs.lean` declares `localField` (the field, with the threshold subtracted), `asyncUpdate` (`Function.update s i (if 0 < localField … then 1 else if localField … < 0 then -1 else s i)`) and `IsFixedPoint` (`∀ i, asyncUpdate W θ s i = s`): the first two under the names used here, all three with the bodies of `localField`, `asyncUpdate` and `IsStableState`, on `Fin N → ℝ` instead of `ι → Bool`. Adding to the sentence "and the names localField and asyncUpdate, with the same bodies on real-valued states, are those of hopfield-lean" makes the list complete.

## N01 — The Check that the condition of 4.2 is needed does not test the boundary

The Check (README lines 323–325) uses `p = n = 4`, `d = 1`, where `p(2d + 1) = 12`; it cannot tell `≤ n` from, say, `≤ 2n`. A Check at `n + 1` would: one pattern on two units, `x` at distance `1`, so `p(2d + 1) = 3 = n + 1`; then `⟪σ, s⟫ = 0`, every field is `−s_i`, and the synchronous update sends `x` to `−x`, not to the pattern.

## Previous findings

- C01 (the convexity of log-sum-exp in SpinGlass is on `α → ℝ`) — repaired: "its convexity on `α → ℝ` (`LogSumExpConvex.lean`, convexOn_log_sum_exp)".
- C02 (the description omitted the prior formalization and called QuantumOptimization open) — repaired: the description now has "The README's scope section records the prior Lean formalizations and what each proves" and "QuantumOptimization 1.1 (on main)".
- N01 (the passage narrated how the README came about) — repaired: "Binary Hopfield networks were formalized in Lean 4 before this roadmap, independently of it"; the sentence about a comment on the pull request is gone from the README.
- N02 (no bibliographic entry for the period-two theorem) — repaired: "E. Goles and J. Olivos, *Periodic behaviour of generalized threshold functions*, Discrete Mathematics 30 (1980)", marked named only.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 flip formula `2 s_i h_i − 2 W_ii` | one unit `W = (w)`, `θ = t`; two units off-diagonal `1` | `2s(ws + t) − 2w = 2ts`; energies `−1` aligned, `1` otherwise | holds | none |
| 1.2 stability | `W = 0`, `θ = 1`, one unit; `W = 0` general | spin `1` stable, spin `−1` has field `1` against it; all stable iff `θ = 0` | holds | none |
| 1.3 descent | `W12 = 1, W21 = −1`; `W = (−1)`; integer matrices | energy `0` everywhere, round robin visits all four; energy `½` constant, flips forever; change `≤ −2` | both hypotheses needed | none |
| 2.1 bound `2ⁿ − 1` | `n = 1`; `n = 2`, `θ = (0, −2)`; `n = 3`, `θ = (−3, −1, 1)`; search over entries `{−1,0,1,2}` | energies `1, −1`; `3, 1, −1, −3`; `6, 4, 2, 0, −2, −4, −6`; longest chains `1, 2, 4` (my search) | holds; parity argument for `n ≥ 3` checked | none |
| 2.2 convergence | `W = 0`, `θ = (1,1)`, unfair schedule | stops at `(1, −1)`, unit 2 has field `1` | fairness needed | none |
| 3.1 period two | off-diagonal `1`, spins `(1, −1)`; 3-cycle weights; `W = (−1)`; 423015 networks, `n ≤ 3` | period `2`; period `3`; period `2`; `0` failures; the identity for `L(t+1) − L(t)` rederived | holds; symmetry needed | none |
| 4.1 margin | `p = 1`; `p = n`; Hadamard orders 2, 4, 8 | `σ_i h_i = n − 2d − 1`; `hebb = 0`, bound `−2nd`; 2099232 cases, 21548 equalities, 0 violations | holds | none |
| 4.2 retrieval, `p(2d+1) ≤ n` | agreeing unit; differing unit; Hadamard search; non-orthogonal triple on 4 units; `p = 1`, `n = 2`, `d = 1` | margin `≥ 0` keeps; `≥ 2p > 0` corrects; 0 failures; fields `(3,3,3,1)`, unit 4 flips; `x ↦ −x` at `n + 1` | holds, sharp for `p = 1` | N01 |
| 5.1 energy bound and update | patterns `±1` in `ℝ`; `N = 0` | `tanh(βξ)`, energy `−β⁻¹ log cosh(βξ) + ξ²/2 + ½`; `E ≥ ½(‖ξ‖ − M)²`; update `0`, energy `‖ξ‖²/2` | holds | none |
| 5.2 derivative | `β = 0`, patterns `1, 0`; `N = 0` | true derivative `ξ`, stated `ξ − ½`; `⟪ξ, ·⟫` both sides | `β ≠ 0` needed | none |
| 5.3 descent with gain | `β = −1`, `ξ = 1`; `β = 0`, `ξ = 0`; `N = 1`; `N = 0` | `E(1) < 3/2 <` left side since `tanh 1 ≈ 0.76 > √2 − 1`; `¾ > ½`; equality; equality | holds for `β > 0`, fails otherwise | none |
| 5.4 cluster set, convergence | `β = −3`, `ξ₀ = a = tanh 3a`; `β = 0`; `N = 0` | orbit `a, −a`, `e^5.94 ≈ 380 > 199`; constant from `t = 1`; `0` from `t = 1` | holds for `β ≥ 0` | none |
| 5.5 one-step bound | `±1`, `ξ = 1`, `β = 3`; `N = 1`; `β = −1`, patterns `1, 0`, `ξ = −3` | `0.004945 ≤ 0.004957`; `0 ≤ 0`; `1/(1 + e³) ≈ 0.0474 > 2e⁻⁷ ≈ 0.0018` | holds; `β ≥ 0` needed | none |
| 5.6 stored pattern | `±1`, `β = 3`, `r = 0.2`; ten orthonormal, `β = 10`, `r = 0.1`; `r = 0`; `β = 0`; `N = 1` | `2ε = 0.0165`, `L = 0.099`; `18ε = 0.006`, `L = 0.121`; `f(1) ≠ 1`; `L = 0`, mean in ball; `f ≡ X i` | holds; disjointness `‖X i − X j‖² ≥ 2Δ > 4r²` checked | none |
| Tie rule (design note) | `W = 0`, `θ = 0`, spin `−1`; `W + εI` | "zero to `+1`" flips at energy change `0`; `h' = h + ε s` never `0`, same sign as the rule | holds | none |
| Boundary with FirstOrderOptimization 1.1 | `±1`, `β = 3` at `0` | `E″(0) = 1 − β = −2`, so the two-sided bound with `K = 1` fails | as stated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, Scope | QuantumOptimization 1.1 | yes, on main | yes: `spin`, `ising` with the same formulas | realised by `TauCeti.spin`, `TauCeti.ising` at the pin |
| Scope | MarkovChainMixing 6.1 | yes, on main | yes: `glauber π`, `isReversible_glauber` | boundary only |
| Scope | SimulatedAnnealing 3.1 | yes, on main | yes: `gibbs U β` | boundary only |
| Scope | PotentialGamesAndPriceOfAnarchy 1.2 | yes, on main | yes: improvement steps, `hasFiniteImprovementProperty_iff` | boundary only |
| Scope | FirstOrderOptimization 1.1 | yes, on main | yes: sufficient decrease `f(x − η∇f) ≤ f x − η(1 − Kη/2)‖∇f‖²` | boundary only |
| Scope | PolicyGradientMethods 3.1 | yes, on main | yes: softmax parametrization | boundary only |
| Scope | OnlineLearningAndLittlestoneDimension Layer 3; UniversalApproximation | yes, on main | yes: the perceptron; one-hidden-layer networks | boundary only |

Downstream use: `hopfieldEnergy (hebb ξ) 0` as consumed by HopfieldModelThermodynamics (open, its 1.1), 3 clauses: spins and Ising energy → Tau Ceti `TauCeti.spin`, `TauCeti.ising`; energy → 1.1 `hopfieldEnergy`; Hebbian weights without `1/N`, zero diagonal → 4.1 `hebb`; value `PN/2 − ½ Σ_μ ⟪σ^μ, s⟫²` recomputed.
Downstream use: retrieval of a stored pattern (4.2), 5 clauses: orthogonality → hypothesis `hξ`; distance → Mathlib `hammingDist`; `p(2d+1) ≤ n` → hypothesis; synchronous update → 3.1 `syncUpdate`; trajectory → 2.1 `asyncTraj`.
Downstream use: convergence of the modern update (5.4), 4 clauses: energy and update → 5.1; `β ≥ 0` → hypothesis; cluster points → Mathlib `MapClusterPt`; fixed points of energy `E*` → stated set. All in `Suggested.lean`.

- Source locators checked against the text: 17 into RAMSAUER20 (eqs. (1)–(3), Theorems 1–2 at lines 118–161; Definition 1, Theorem 3, eq. (5), Theorems 4–5 at lines 170–217; Lemma A1 line 677; eqs. (36)–(40) lines 819–833; Theorem A1 line 809; eq. (50) line 892; Theorem A2 line 932; Theorems A3–A7; A8 line 3332; A9 line 3404; p. 2 line 65), printed pages equal the page markers; 5 into MacKay (eq. (42.2) line 36460, eq. (42.5) line 36506, §42.4 lines 36532–36600, solutions 42.3 and 42.4 lines 37365–37376; printed pages 506, 507, 507–508, 520, 521).
- Library declarations opened at the pins: Tau Ceti `spin`, `ising` (`Combinatorics/Optimization/QuadraticBinary/Basic.lean`), `softMaximum`, `hasFDerivAt_softMaximum`, `softMaximum_le_sup'_add_log_card_div` (`Analysis/SpecialFunctions/Log/SoftMaximum.lean`), `MeasureTheory.Measure.glauber`, `isReversible_glauber`, `TauCeti.gibbs`; Mathlib: the ten declarations of the contracts, each in the file named. No Hopfield statement in the pinned Mathlib or Tau Ceti.
- Outside repositories opened: velvetmonkey/hopfield-lean at 38d296f and velvetmonkey/modern-hopfield-lean at 1550400 (both MIT, both the present heads, no `sorry`): `energy_strict_descent`, `convergence`, `energy_descent`, `energy_sequence_converges` state what the README says. The other four repositories were checked in the previous review and their passage is unchanged except for C01 of that review.
- Elaboration: `Suggested.lean` elaborates with twelve `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded, `positivity`, `omega`): none of the twelve theorems closes. Signatures compared with the README, 22 of 22; the two binders reported as dropped (`[Fintype ι]` on `hebb`, `[InnerProductSpace ℝ E]` on `patternRadius`) are not used by those definitions.
- Dependency check: `depcheck: 27 roadmaps, 112 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Nothing changed outside the folder.
- The description was read against the head: 12 theorems, 10 definitions, the suppliers and the locators are as it says.

Overlap check: read HopfieldModelThermodynamics, RestrictedBoltzmannMachines, GlauberDynamicsOfTheIsingModel, CurieWeissModel, SoftmaxCrossEntropyAndAttention, MeanFieldAndBeliefPropagation (scope sections); spins and the Ising energy are shared with QuantumOptimization, owner QuantumOptimization 1.1 (on main, cited); HopfieldModelThermodynamics, RestrictedBoltzmannMachines, SoftmaxCrossEntropyAndAttention and GibbsMeasuresAndTheIsingModel name this roadmap as owner of the Hopfield energy, the Hebbian weights and the deterministic dynamics and own none of them. Ownership against the open pull requests was checked through the search of their heads.

Source independence: 9 passages compared with 2 sources (RAMSAUER20: Definition 1, Theorems 2, 4, 5, Lemma A1, eqs. (36)–(40); MACKAY03: eq. (42.2), solutions 42.3 and 42.4), none shared beyond formulas (longest run 4 words); largest share RAMSAUER20, 17 of 22 locators; contents compared with RAMSAUER20 §2 and appendix A.1: independent (Layers 1–4 have no counterpart there; in Layer 5 the order 5.1 → 5.3 → 5.4 and 5.5 → 5.6 is forced by the *Needs:* lines, and 5.5–5.6 reverse the paper's Theorems 4–5).

Research link: Layer 5 states and sharpens Theorems 1, 2, 4 and 5 of Ramsauer et al. (arXiv 2020, ICLR 2021) on the modern Hopfield network; Layers 1–4 are the convergence results the README attributes to Hopfield (1982) and Goles–Olivos (1980), partly formalized by Cipollina, Karatarakis and Wiedijk (2026). Rests on the README and RAMSAUER20 pp. 3–4.

## Not verifiable

- The attributions to Hopfield (1982) and to Goles and Olivos (1980): the README marks both as named only and neither paper was opened; no statement depends on them.
- The brute-force Check of 3.1 for four units and the Checks of 4.2 on six units and on the Paley matrix of order 12 were not rerun; the routes they illustrate were checked by hand.

## Source issues

- **Misprint** in RAMSAUER20 at eq. (405), proof of Theorem A9, p. 57: the source says the quantity `ϵ` is at most `e (N − 1) M exp(−β Δ_i)`; it should be `e (N − 1) exp(−β Δ_i)`, without the factor `M`, as eqs. (402)–(404) require; affects nothing.

## For the human reviewers

- **Scope.** The subject is neural associative memories. The sources are an ICLR 2021 paper (RAMSAUER20) and a textbook chapter (MACKAY03); the six binary-layer theorems (1.3 to 4.2) carry proof routes and no refereed locator (README References, last two entries, named only).
- **Licence.** MACKAY03 was read on the author's page; each page is marked on-screen viewing only (MACKAY03 line 5). The README takes from it locators and two two-neuron counterexamples (Checks of 1.3 and 3.1), restated with a citation.
- **Licence.** `localField`, `asyncUpdate` and `IsStableState` of `Suggested.lean` have the bodies of `localField`, `asyncUpdate`, `IsFixedPoint` of velvetmonkey/hopfield-lean (`Hopfield/Defs.lean`, MIT) and of `updateState`, `isFixedPoint` of or4nge19/NeuralNetworks (Apache-2.0); the README says the work is independent.
- **Prior work.** 1.3, 2.2 and the case `d = 0` of 4.2 are proved, in a zero-diagonal setting with another tie rule, in mkaratarakis/HNBM (Cipollina, Karatarakis and Wiedijk, LPAR 2026); the description reports an author's statement that Ramsauer et al. is formalized in unpublished work.
