# Review of LindleyRecursionAndQueueRuinDuality (pull request #3277 at bbbf520)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route was found false. Every numerical Check was recomputed exactly and agrees, the nine theorems elaborate with `sorry` as the only warning and none closes under a one-tactic probe, and the locators into Adan–Resing and Kevei match the texts. There is one small correction and two format notes, none blocking. Left for a human: the ten locators into Durrett could not be read through a legal copy, and all three sources are a textbook or lecture notes.

## C01 — The Check "for `λ ≥ μ` the right side is the zero measure" holds only when `μ > 0`

In the third Check of 4.1 (line 453) the sentence reads as what happens to the statement when the hypothesis `λ < μ` is dropped and `0 < λ` is kept. Nothing then makes `μ` positive. For `λ = 1`, `μ = 0` the Lean value of `lam / mu` is `0`, so the right side is `ofReal 1 • dirac 0 + ofReal 0 • expMeasure (−1) = dirac 0`, a probability measure; for `λ = 1`, `μ = −1` it is `2 • dirac 0`. In both cases `expMeasure μ` is the zero measure, so the kernel is the zero kernel and the left side is false, as in the Check on `λ = 0`; the equivalence fails for `ν = dirac 0` at `μ = 0`, but not for the reason the Check gives.

The smallest change is "For `λ ≥ μ > 0` the right side is the zero measure".

## N01 — In the Check of 3.4 on `ξ = 1` (line 389) the set that the kernel sends into `[0, 1)` is `(−∞, 0)`, not `[−1, 0)`

`max (x + 1) 0 ∈ [0, 1)` exactly when `x < 0`, so invariance gives `ν [0, 1) = ν (Iio 0) = 0`. The value and the conclusion are unchanged; writing `ν (Iio 0)` makes the step the one 3.1 supplies.

## N02 — RuinTheory's Lundberg inequality is cited without its namespace

In the Layer 3 Examples, the Layer 3 Dependencies and the RuinTheory supplier contract, `measure_exists_le_sum_le_exp` stands bare while the three other RuinTheory declarations carry `TauCetiRoadmap.RuinTheory.`. A reader searching this roadmap's own file for it finds nothing. Qualify it like its neighbours.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 recursion `lindley` | `ξ = (1, −2, 2)`, `w = 0` and `w = 1`; proved `example` on the file | `0, 1, 0, 2` and `1, 2, 0, 2`; `simp [lindley]` gives `2` at `n = 3` | agrees with README | none |
| 1.2 pathwise identity | all integer `ξ` in `{−2..2}`, `n ≤ 5`, `w ∈ {0, 1/2, 1, 3}`; `n = 0`; `w = −1` | 0 mismatches in 15 624 cases; `n = 0`: `w = max w 0`; `w = −1`: left `−1`, right `0` | true; `w ≥ 0` needed | none |
| 1.3 Skorokhod problem | same enumeration for (a) and regulator formula; `ξ = 0` with `z = l = n`, and `z = l = 1` | regulator `0, 0, 1, 1` for `(1, −2, 2)`; 0 violations; both controls fail exactly one hypothesis | true; both hypotheses needed | none |
| 2.1 law of running maximum | uniform ordering of `(−2, −1, 0, 1, 3)`; deterministic `(1, −1)`; `n = 0` | `P(W₅ > 1) = P(max > 1) = 5/8`; `> 2`: `11/24` both; deterministic: `W₂ = 0`, max `1` | true; exchangeability needed | none |
| 2.2 duality | `±1`, `p = 1/3`, `n = 8`; `ξ = 0`; steps `−1, 0, 2`; `u < 0` | `1003/2187 < 1/2`; `ξ = 0`: `P(Wₙ ≥ 0) = 1`, `ruinProb = 0`; `860033/1679616 < 2/3`; both sides `1` | true; strictness matters | none |
| 2.3 forgetting `W₀` | `ξ = −1`, `W₀ = 5`; `ξ = 0`, `W₀ = 1`; `u < 0` | `max (5 − n) 0 = 0` from `n = 5`; `P{0 < Wₙ(1)} = 1` against `0`; both `1` | true; mean hypothesis needed | none |
| 3.1 kernel | `±1`, `p = 1/3`, geometric law; `dirac (−1)`; non-s-finite `m` | `π{0} = (2/3)(3/4) = 1/2`; `π{j} = (1/2)^(j+1)`; `dirac 0` invariant; kernel `0` by `Kernel.prod` junk | real body, intended object | none |
| 3.2 invariant law kept | dependent pair `ξ₀ = −1` iff `W₀ ≥ 1` | `P(W₁ = 0) = 1/4 + 1/6 = 5/12 ≠ 1/2` | true; independence needed | none |
| 3.3 negative drift | steps `−1, 0, 2`; `±1`, `p = 1/3`; `ξ = −1` | `π = 1/3, 1/9, 4/27, 7/81` (iteration agrees to 6 digits); tails `2/3, 5/9, 11/27, 26/81`; roots of `3r³ − 4r² + 1` | true | none |
| 3.4 positive drift | `±1`, `p = 2/3`, `n = 8`; `ξ = 1` | `2006/2187`, `152/243`; `ν [0,1) = ν (Iio 0) = 0`, so `ν = 0` | true | N01 |
| 4.1 M/M/1 | `λ = 1, μ = 2`; rate-`μ` variant; `λ = 0`; `μ = 0, λ = 1` | `P(W + X > 1) = e⁻¹/2`; variant excess `(5/18)e⁻²`; `λ = 0`: left false, right `dirac 0`; `μ = 0`: right `dirac 0` | true under `0 < λ < μ` | C01 |
| `ruinProb` (copy) | compared with RuinTheory 1.1 at its open head | identical body `P {ω | ∃ n, u < ∑ i ∈ range n, Y i ω}` | verbatim, different namespace | none |

- Source locators checked against the text: 7 of 7 into Adan–Resing (AdanResing lines 2209, 2211–2220, 2230, 2233–2239, 2277–2278, 2296–2300) and 2 of 2 into Kevei (Kevei lines 2346, 2396); 10 into Durrett not readable.
- Library declarations opened at the pins: 43 (Mathlib 35, Tau Ceti 8), all present with the hypotheses the supplier contracts state; `expMeasure r` is the zero measure for `r ≤ 0` through `gammaPDFReal`.
- Cross-roadmap citations resolved: RuinTheory 1.1, 1.3 (two declarations), 3.1, 4.2 at its open head, with matching hypotheses; scope statements of QueueingModels, QueueingNetworksAndReversibility, RandomWalkFluctuationTheory, ShotNoiseAndCampbellTheorem read.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line. RuinTheory is an open pull request that adds a new roadmap.
- Elaboration: `Suggested.lean` elaborates with nine `declaration uses sorry` warnings and nothing else; `import Mathlib` and one `TauCeti` module; no `set_option`, no sorry'd data.
- One-tactic probe (`rfl`, `simp`, `simp [lindley]`, `infer_instance`) on a separate copy of the file: none of the nine theorems closes. The twelve elaborated signatures were compared with the README statements; none differs.
- No change outside the roadmap folder; the automatic checks all passed.

Overlap check: read RuinTheory, QueueingModels, QueueingNetworksAndReversibility, SequentialAnalysis (grep only), ShotNoiseAndCampbellTheorem, MarkovChainsAndRenewal, SeriesOfIndependentRandomVariables, StochasticCalculus §6.6; shared object: the ruin probability, owner RuinTheory 1.1 (copied here by name, as the README says). QueueingNetworksAndReversibility leaves Lindley's recursion outside its scope; StochasticCalculus owns the continuous-time reflection maps, a different carrier from the sequence statement 1.3. Ownership against open pull requests was checked by searching all open heads for the recursion, GI/G/1, waiting-time laws and M/M/1.

Source independence: 9 passages compared with 2 sources (Adan–Resing, Kevei), none shared beyond formulas; largest share Durrett, 10 of 19 locators, text and table of contents not readable; contents compared with Adan–Resing Chapter 7 (§7.1–7.11): independent.

Research link: The stationary waiting time as the maximum of a negative-drift random walk is the object whose tails Kevei §11.2 treats following Foss, Korshunov and Zachary (2013), and the input to the Pollaczek–Khinchine formulas of Adan–Resing §7.4–7.6; rests on Kevei line 2352 and the README's Scope section. No research article is cited.

## Not verifiable

- Durrett, Example 5.8.3 (Conventions, 1.1), Exercise 5.8.6 (1.2, 2.1, 2.2), §5.8.4 (3.3), Exercise 5.8.5 (3.4), Example 5.8.14 (4.1), p. 329 and Example 5.8.15 (Scope): the sources service refused the cited address at Duke because the URL does not name the author; no other copy was sought.
- The index shift "his `ξₙ₊₁` is `ξ n` here" in the Conventions, for the same reason.

## Source issues

- none

## For the human reviewers

- **Not tested.** Durrett, *Probability: Theory and Examples* has the largest share of locators (10 of 19); its text and table of contents could not be read, so wording and arrangement were not compared with it.
- **Licence.** The Durrett copy is cited at `services.math.duke.edu/~rtd/PTE/PTE5_011119.pdf`; the sources service could not classify it as an author's page from the URL. Adan–Resing and Kevei were read on their authors' pages.
- **Scope.** The three sources are a textbook and two sets of lecture notes; 1.2, 2.1, 2.2 and 3.4 are attributed to textbook exercises and no research article (Lindley, Loynes) is cited. The later theory named is GI/G/1 queueing and ruin theory.
