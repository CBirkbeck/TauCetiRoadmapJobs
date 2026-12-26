# Review of HeavyTrafficLimitsOfSingleServerQueues (pull request #8414 at 099981c)
**Verdict:** accepted

**Summary.** Accepted: no finding. All nine statements were recomputed on their degenerate cases and on the README's own Checks, every supplier citation was resolved on main, and `Suggested.lean` elaborates with `sorry` as the only warning; no statement, Check or route step was found false. There is one small correction (a source locator) and one format note, neither blocking. Two points are left to the human reviewers: the copy of Harrison's book that was read, and that the two headline papers (Kingman 1962, Iglehart–Whitt 1970) are cited without having been read.

## C01 — Equation (2) of Boon–Janssen–van Leeuwaarden stands in the opening of §1, not in §1.1

A reader who opens §1.1 of that paper finds the nearly deterministic queues, not Kingman's limit. In the arXiv version cited (v1), equation (2), `P(αW ≤ t) → 1 − e^{−2t/σ²}`, is displayed on p. 1 in the text of "1 Introduction and results", before the heading "1.1 Nearly deterministic queues and the transform method" on p. 2 (BJvL lines 21–48 and 89). The same passage credits the limit to the two Kingman papers together, their [18] (1961) and [19] (1962), and the abstract to "Kingman (1961)".

The smallest change: in 3.3 (README line 284) write "§1, equation (2)", and in the Kingman entry of the References (line 536) "as stated in Boon–Janssen–van Leeuwaarden, §1, [18, 19]". The pull request's description has the same locator under **Sources** ("§1.1 (Kingman's limit, equation (2), …)") and would read "§1 (Kingman's limit, equation (2), …)".

## N01 — Two `*Needs:*` lines

The `*Needs:*` line of 1.1 ends with a stray semicolon (line 79). The one of 3.2 says "Mathlib dominated convergence" (line 264) and names no declaration; `MeasureTheory.tendsto_integral_of_dominated_convergence` is the one its route uses.

## Questions for the author

- Is the J1 continuity of the one-sided reflection map (1.1) not Theorem 13.5.1 of W. Whitt, *Stochastic-Process Limits* (Springer, 2002), proved there by the same two facts (the Lipschitz bound and commutation with time changes)? And is Kingman's limit under uniformly integrable squares (3.3) not Theorem X.7.1 of S. Asmussen, *Applied Probability and Queues* (2nd ed., Springer, 2003)? I state both from memory and could not open either book (no open copy), so neither is asked for; if they are right, they are refereed locators for 1.1 and 3.3 as stated, where the README now has "Proved here", and the description's sentence that the proofs of 1.1 and 3.3 are new arguments would need a second look.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `reflect` (Conventions, 1.1) | `x ≡ 1`; `x ≡ −1`; `x(t) = 1 − 2t`; wrong model `sup(−x)` without positive part | `ψ = 1`; `L = 1`, `ψ = 0`; `L = max(2t−1,0)`, `ψ = max(1−2t,0)`; wrong model gives `1 − 1 = 0 ≠ 1` | Checks true; positive part pinned | none |
| 1.1 `continuous_reflect` | `xₙ = −1_{[1+1/n,∞)}`; bound with `y − x ≡ δ`; `λ(t) = 2t` | `ψ(xₙ) = 0 = ψ(x)`; `|ψ(y)−ψ(x)| ≤ |δ| + |δ|`; `[0,t] ↦ [0,2t]`, so `ψ(x∘λ) = ψ(x)∘λ` | route closes with the supplier's criterion (sup over all `t` of `|λt − t|`) | none |
| 1.2 `stepPath_lindley_eq_reflect` | `ξ = (1,−2,2)`, `w = 0`; `c ≤ 0`; `a = −1`; `w = −1` | walk `0,1,−1,1`, recursion `0,1,0,2`, `ψ` at `k=3`: `1 + 1 = 2`; both sides constant `a·w`; `−1` vs `≥ 0`; `−1` vs `0` | true; both sign hypotheses needed | none |
| 2.1 Iglehart–Whitt | `μₙ = δ_{−1/√n}`; `μₙ = δ_{1/√n}`; `n = 0`; row sums | queue `0`, `ψ(−id) = −t + t = 0`; `⌊nt⌋/n → t = ψ(id)(t)`; path `0`; Lindeberg sum `= E[(x−mₙ)²; |x−mₙ| ≥ ε√n]`, limit `N(−c, σ²)` | true; `σ = 0`, `c < 0` covered | none |
| 2.2 GI/G/1 functional limit | `S ≡ A ≡ 1`, `aₙ = 1 + c/√n`; M/M/1 with means 1; `E A = 0` | increments `−c/√n`, limit `0`; `Var = 1 + aₙ² → 2`; then `aₙA = 0` a.s. and `E S = 0` | true; sign of `c` matches 2.1 (`√n mₙ → −c`) | none |
| 3.1 complementarity identity | `m = δ_{−1}`, `π = δ₀`; wrong sign `φ_U(θ)` | both sides `1 − e^{−iθ}`; wrong sign gives `1 − e^{iθ}` | true; sign pinned by the Check | none |
| 3.2 mean unused work | `±1` step, `p < 1/2` | `E U = (1−r)(1−p) = 1 − 2p = −E X`; bound `|f_K(W′) − f_K(W)| ≤ |X| + U ≤ 2|X|` | true | none |
| 3.3 Kingman | `±1` step, `p = (1−ε)/2`; `m = δ_{−ε}`; ratio `N/D` | `r^{⌊u/ε⌋+1} → e^{−2u}`, mean `1/2 = σ²/2`; `εW = 0`, `expMeasure 0 = 0`; `iθ/(iθ + θ²σ²/2) = 1/(1 − iθσ²/2)` | true; `σ² > 0` needed | none |
| 3.4 Kingman, GI/G/1 | M/M/1 rate `μ`; mean of increment; bound for `ρ > 1/2` | `σ² = 2/μ²`, mean `σ²/(2ES) = 1/μ`, tail `ρe^{−μu} → e^{−μu}`; `ES − ES/ρ = −ε(ρ)`; `2S² + 8(ES/EA)²A²` | true; agrees with BJvL (2) at `ES = 1` | none |
| 3.5 ruin approximation | `u = 0`; `u < 0`; `ε < 1` | limit `1 = e⁰`; ruin probability `1` vs `e^{−2u/σ²} > 1`; squares `≤ (|ξ₀|+1)²` | true; `u ≥ 0` needed | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SkorokhodSpace §1.2 | yes | yes | `tendsto_iff_exists_orderIso`, any filter; definitions copied verbatim |
| 1.2 | LindleyRecursionAndQueueRuinDuality §§1.1, 1.2 | yes | yes | `lindley`, `lindley_eq_max_sup'` for `w ≥ 0` |
| 1.2 | SkorokhodSpace §4.1 | yes | yes | `stepPath`, speed `≤ 0` constant |
| 2.1 | SkorokhodSpace §§1.2, 1.4, 4.1, 4.3 | yes | yes | §4.3 takes sums of `k n` draws under `Measure.pi` and an `IsLevyProcess` law on `D` |
| 2.1 | LevyProcesses §1.1 | yes | yes | its Check gives Brownian motion with drift as a Lévy process |
| 2.2 | QueueingTheory §§0.1, 2.1, 2.2 | yes | yes | increments `s n − u n`; copies verbatim |
| 2.2 | LindleyRecursionAndQueueRuinDuality §1.1 | yes | yes | |
| 2.2 | SkorokhodSpace §4.1 | yes | yes | `measurable_stepPath` |
| 3.1, 3.2, 3.4 | LindleyRecursionAndQueueRuinDuality §3.1 | yes | yes | kernel, invariant laws carried by `[0,∞)` |
| 3.5 | LindleyRecursionAndQueueRuinDuality §3.3 | yes | yes | `π (Ioi u) = ruinProb P ξ u`, measurable i.i.d. increments of negative mean |

- Source locators checked against the text: 4 (BJvL equation (2), §1.2 and Theorem 1; Varma–Jhunjhunwala–Hurtado-Lange–Maguluri §2.3, equation (8), with the bounds `A_max`, `S_max` of its §2.1); 1 wrong (C01); 1 not readable (Harrison).
- Library declarations opened at the pins: 21 (10 Tau Ceti, 11 Mathlib), all present in the files the README names; `finite_setOf_jumpSize_gt` does give compactness of the values on `[0, T]`; `expMeasure 0` is the zero measure.
- Cross-roadmap citations resolved on main: 15 sections of 4 roadmaps, and StochasticCalculus §6.6 and MarkovProcesses Layer 10 in the scope paragraph; the 14 copied definitions agree with the suppliers' files.
- Automatic checks: all passed; dependency check `157 roadmaps, 811 edges, 0 problem(s)`; section check `0 finding(s)`. Elaboration: 9 `sorry` warnings, nothing else. One-tactic probe (`rfl`, `simp`): closes none of the 9 theorems.
- Headline theorems: 2.1, 2.2, 3.3, 3.4 (and 1.1, 3.5), all stated in `Suggested.lean`; no padding found.
- Downstream use: Iglehart–Whitt (2.1/2.2), 6 clauses: J1 space → SkorokhodSpace §1.2 (copied); step path → SkorokhodSpace §4.1; recursion and waiting times → LindleyRecursionAndQueueRuinDuality §1.1, QueueingTheory §2.2; reflection → 1.1; Brownian motion → Mathlib `IsBrownianReal`; convergence in law → Mathlib `TendstoInDistribution`. Kingman (3.3/3.4), 4 clauses: kernel and invariance → LindleyRecursionAndQueueRuinDuality §3.1, Mathlib `Kernel.Invariant`; moments and uniform integrability → Mathlib `MemLp`, `variance`; exponential law → Mathlib `expMeasure`; limit along `𝓝[>] 0` → `TendstoInDistribution`.
- Overlap check: read LindleyRecursionAndQueueRuinDuality, SkorokhodSpace, QueueingTheory (and StochasticCalculus §6.6, LevyProcesses); the one-sided reflection map is named in StochasticCalculus §6.6 (the Skorokhod problem, no formula, no topology, no Lean), which SkorokhodSpace also defers to; this roadmap states only its J1 continuity on `D` and says so; nothing else shared.
- Filed text: none found.

Source independence: 7 passages compared with 2 sources, none shared; largest share BJvL, 3 of 5 locators; contents compared with BJvL (sections 1–4) and with §2 of Varma et al.: independent. Harrison's text could not be read.

Research link: Layer 2 is the functional heavy-traffic limit of Iglehart–Whitt (1970); Layer 3 is Kingman's limit (1962), in the transform-method form of Hurtado-Lange–Maguluri as presented by Varma et al. (2026, §2.3) and Boon–Janssen–van Leeuwaarden (2022, Theorem 1). Rests on the README's sources and the two texts read.

Scope: mainstream mathematics — Kingman, J. Roy. Statist. Soc. B 24 (1962) 383–392 (publisher's page read); Iglehart–Whitt, Adv. Appl. Probab. 2 (1970) (publisher's page of Part II read, Part I per the README); probability; no cited author matches the pull request's author.

## Not verifiable

- Harrison, *Brownian Motion and Stochastic Flow Systems*, Chapter 2, §2, pp. 19–21 (cited in 1.1 for the regulator of continuous paths): no legal copy found by the sources service; the locator was not checked.
- Kingman (1962) and Iglehart–Whitt (1970) themselves: paywalled; only their publisher pages were read, for the venue.
- The prior-formalization paragraph: only `SkorokhodReflection.lean` of PaperLib was opened (three names present, no `sorry`, no J1 statement); the other files named were not.

## Source issues

- none

## For the human reviewers

- Licence: the description says Harrison's book was read "in a web-archive copy of the author's Stanford page"; I could not classify that host, and the sources service found no legal copy.
- Not tested: the README cites Kingman (1962) and Iglehart–Whitt (1970) for its two headline theorems without their texts having been read (README lines 533–536 say so); the hypotheses of 2.1 and 3.3 are the roadmap's own, proved in the README.
