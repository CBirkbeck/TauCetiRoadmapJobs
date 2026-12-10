# Review of OpenTightBindingChain (pull request #5258 at b271185)

**Verdict:** accepted

**Summary.** Accepted: every stated identity and inequality was recomputed, including the junk values at `N = 0, 1`, `t = 0`, `a ≤ 0` and `n = 0`, and none is false; the one supplier citation resolves at the pin and `Suggested.lean` elaborates with `sorry` as its only warning. There are five small corrections and three format notes, none blocking; the main ones are that six of the eleven Lean theorems ask an implementer for nothing, and that no statement ties `maxCurrent` or the observables to the chain operators. Whether Layers 2 and 3, which are arithmetic on closed-form real numbers with no refereed source, are in the project's scope is left to the human reviewers.

## C01 — Six of the eleven theorems of `Suggested.lean` hold by unfolding or by one library lemma, so as targets they ask for nothing

An implementer reading the file as the acceptance test finds most of it already done. The three symmetry statements of 1.1 are proved in the file itself, each by one Mathlib lemma (`SimpleGraph.isHermitian_adjMatrix`, `Matrix.isHermitian_diagonal`). The statement of 1.3 closes with `rw [Real.cos_pi_div_five, Real.goldenRatio]; ring`, and is also what Tau Ceti's `SimpleGraph.largestEigenvalue_pathGraph_four` and `SimpleGraph.largestEigenvalue_pathGraph` give together (both in `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`). The statement of 2.3 is 1.3 after unfolding `maxCurrent` (`rw [← two_mul_cos_pi_div_five_eq_goldenRatio, maxCurrent]; norm_num; ring` closes it). The statement of 2.4 is `ħ / (2 · 1 / (2 |t| c)) = ħ |t| c` with `c = cos(π / (N + 1))`, true for all values because both sides are `0` when `|t| c = 0`.

The smallest repair is to mark these as sanity checks in their docstrings, or to keep them in the README as Checks; the statements that carry content are 1.2, 2.1, 2.2, 3.1 and 3.2.

## C02 — No statement connects `maxCurrent` to the chain, so the "speed" of Layers 2 and 3 is tied to the operators of Layer 1 by prose only

The summary says the maximal group velocity "comes from" the largest eigenvalue of the path, and Layer 3 (line 68) calls `maxCurrent t a N` the speed limit, but `maxCurrent` is a closed formula and `v` in 3.1 and 3.2 is a free real number: Layers 2 and 3 would read the same if Layer 1 were absent. The bound `|⟨J⟩| ≤ maxCurrent` is cited to physlib, which is not a supplier, and the scope section assigns the complex current operator to `TightBindingAlphaModel` Layer 5, whose §5.3 at its head states attainment at the maximal-current state but not the bound for every state.

Two sentences would repair it. First, state the identity that ties the definition to the chain: for `1 ≤ N`, `maxCurrent t a N = |a t| · (SimpleGraph.pathGraph N).largestEigenvalue`; it elaborates at the pins and follows from `SimpleGraph.largestEigenvalue_pathGraph` (at `N = 0` the formula gives `−2 |a t|`, so the hypothesis is needed). Second, say in the scope section that the bound on `|⟨J⟩|` in every state is owned by no roadmap, or name the section that owns it.

## C03 — `expectation`, `variance` and `modeOneState` appear in no statement, and nothing excludes a wrong normalisation

The summary calls the fundamental mode "the normalized `j = 1` wave", and the scope section owns the three definitions for `TightBindingAlphaModel` §5.1, yet neither the README nor the Lean file states anything about them; `positionOp` appears only in 1.1. At `N = 0` the sine vector is empty, its norm is `0`, and `modeOneState 0 = 0`, so "normalized" needs `1 ≤ N`.

One target or Check each would fix the objects: `‖modeOneState N‖ = 1` for `1 ≤ N`; `openHamiltonian t N *ᵥ modeOneState N = (−2 t cos(π / (N + 1))) • modeOneState N`; and a computed value, for instance at `N = 2`, where the mode is `(1/√2, 1/√2)`, `⟨X⟩ = 3a/2`, `⟨X²⟩ = 5a²/2` and `variance (positionOp a 2) (modeOneState 2) = a²/4`.

## C04 — The summary states the saturation without `1 ≤ n`

The summary (line 3) says the bound holds "with equality exactly at the speed limit". At `n = 0` both sides are `0` for every `v`, as the Check of 3.2 itself records, so the sentence needs the hypothesis that 3.2 carries. Write "and, for `n ≥ 1`, with equality exactly at the speed limit".

## C05 — The description lists this roadmap among its own companions and counts four where it names five

The description says "Together with `OpenTightBindingChain`, `TightBindingCoherenceConstant`, `StaggeredMassBipartiteLattices`, `LatticeTransferMatrixZ2Gauge` and the Layer 5 of `TightBindingAlphaModel` … Each of the four rests only on Mathlib and Tau Ceti". This pull request is `OpenTightBindingChain`. The right text: "Together with `TightBindingCoherenceConstant`, `StaggeredMassBipartiteLattices`, `LatticeTransferMatrixZ2Gauge` and Layer 5 of `TightBindingAlphaModel`, this replaces …; each of the four new roadmaps rests only on Mathlib, Tau Ceti and `GraphSpectra`."

## N01 — "Step-time convention" is not explained

2.4 and the Conventions define `stepTimeEnergyCost ħ τ = ħ / (2 τ)` and `hoppingEnergyScale` without saying what convention is meant or where `ħ / (2 τ)` comes from. One clause saying that these are this roadmap's own definitions, and what the energy `ħ / (2 τ)` stands for, would let a reader place them.

## N02 — Library names without their namespaces, and the supplier section without its number

In the summary's second paragraph `adjSpectrum_pathGraph` and `largestEigenvalue_pathGraph` are `SimpleGraph.adjSpectrum_pathGraph` and `SimpleGraph.largestEigenvalue_pathGraph`; the physlib names are `CondensedMatter.TightBindingChain.maxCurrent` and `CondensedMatter.TightBindingChain.abs_expectation_current_le`. The supplier contract could name `GraphSpectra` §2.6, where the path spectrum is stated.

## N03 — The position origin differs from the cited prior formalisation

`positionOp` has entries `a (i + 1)`; physlib's position operator (`PhyslibAlpha/CondensedMatter/TightBindingChain/Open/Basic.lean`) measures from site `0`, with entries `a i`. Variances and the commutator with `H` agree; expectations differ by `a`. A clause in the Conventions would save a reader the comparison.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 symmetry | `N = 0, 1`; any `t, a` | adjacency symmetric; `(−t)•` of symmetric is symmetric over ℝ; diagonal real | true; proved in the file | C01 |
| 1.2 eigenvectors | `N = 0`; `N = 2, j = 1`; `j = 0`; `j = N + 1` | `N=2, j=1`: `A v = (√3/2, √3/2) = 1·v`, `2cos(π/3) = 1`, so `H v = −t v`; `j = 0`: `0 = 0` | true for all `j`, as pinned lemma | none |
| 1.3 `2cos(π/5) = φ` | — | `2·(1+√5)/4 = (1+√5)/2` | true; one rewrite | C01 |
| 2.1 cancellation | `t = 0`; `N = 0, 1`; `a < 0`; `a=1.3,t=0.7,N=4` | `t=0`: `a/0 = 0 = 1/0`; `N=1`: `0 = 0`; `N=0`: `−1/(2\|t\|)` both; `a<0`: sides differ by sign; Check: `1/(0.7·1.618) = 0.8829` | true; `0 < a` needed | none |
| 2.2 positivity | `N = 0, 1, 2`; `t = 0` | `N=0`: `1/(−2\|t\|) < 0`; `N=1`: `1/0 = 0`; `N=2`: `1/\|t\| > 0`; `t=0`: `0` | true; both hypotheses needed | none |
| 2.3 `N = 4` | — | `2\|at\|cos(π/5) = φ\|at\|` | true; follows from 1.3 | C01 |
| 2.4 step-time convention | `t = 0`; `N = 1`; generic | generic: `ħ/(1/(\|t\|c)) = ħ\|t\|c`; degenerate: `ħ/0 = 0 = ħ·0` | true unconditionally | C01, N01 |
| 3.1 step bound | `n = 0`; `a = 0`; `t = 0`; `N ≤ 1` | hypotheses force `2\|a\|\|t\|c ≥ v > 0`, so `τ = \|a\|/c_max ≤ \|a\|/v`; `n=0`: `0 ≤ 0` | true | C02 |
| 3.2 saturation | `n = 0`; `n = 1`, `v < c_max`, `v = c_max` | `n=0`: `0 = 0` for all `v` (fails, as its Check says); `n ≥ 1`, `a ≠ 0`: `\|a\|/c_max = \|a\|/v ⇔ v = c_max` | true with `1 ≤ n` | C04 (summary) |
| Layer 3 intro, `τ = \|a\|/maxCurrent` for `a ≠ 0` | `t = 0`; `N = 1` | `maxCurrent t \|a\| N = maxCurrent t a N`; `t=0`: `0 = \|a\|/0` | true | none |
| `maxCurrent` as bound on current | `J = i(HX − XH)` on `ℂ^N` | `diag(iˣ)⁻¹ J diag(iˣ) = a t·A(P_N)`; largest `\|eigenvalue\| = 2\|at\|cos(π/(N+1))`, `N ≥ 1` | definition has the intended value | C02 |
| `modeOneState` | `N = 0, 1, 2` | `N=0`: zero vector; `N=1`: `(1)`; `N=2`: `(1/√2, 1/√2)`, position variance `a²/4` | "normalized" needs `1 ≤ N` | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GraphSpectra (Tau Ceti `TauCeti.pathSinVec`, `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec`) | yes, `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`; GraphSpectra §2.6 on main | yes, for every `n, j : ℕ` | 1.2 is this lemma scaled by `−t` |

Downstream use: `TightBindingAlphaModel` §4 conjunct `n * tauStep t N ≤ n * |a| / v` (from its README at its open head), 4 clauses: `tauStep` → Conventions; `maxCurrent` → Conventions; `0 < v ≤ maxCurrent t a N` → hypothesis; the inequality → 3.1.

Downstream use: `TightBindingAlphaModel` §5.1 `variance (positionOp a d) (modeOneState d)`, 3 clauses: `positionOp` → Conventions; `variance` → Conventions; `modeOneState` → Conventions (no law here: C03).

Downstream use: golden-ratio speed `maxCurrent t a 4 = φ |a t|` (its §5.3), 2 clauses: `maxCurrent` → Conventions; the value → 2.3 via Mathlib `Real.cos_pi_div_five`.

Overlap check: read TightBindingAlphaModel, TightBindingCoherenceConstant, StaggeredMassBipartiteLattices (open), GraphSpectra, SpectralGraphBounds, PeriodicNonnegativeMatrices (main); chain operators, `maxCurrent`, `tauStep`: this roadmap (the three open ones say so in their scope sections); path spectrum and `pathSinVec`: GraphSpectra; Dirac form on `ℂ^d`: TightBindingAlphaModel Layer 5. Nothing has two owners.

Dependency check output: `depcheck: 31 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Source independence: 7 passages compared with 1 source (physlib `Current/SpeedLimit.lean` and `Open/Basic.lean`, module text and docstrings) and with the pinned `AdjSpectrum.lean`; none shared beyond the formula `2 |a t| cos (π / (N + 1))`; largest share BH, 2 of 2 numbered locators; contents of BH not read (paywalled), only its §1.4.4 is cited, for one target of three layers: no mapping possible.

Research link: 1.2 is the adjacency spectrum of the path (Brouwer–Haemers 2012, §1.4.4); Layer 3 names Lieb–Robinson (1972) as the many-body analogue without using it; the consumer is the open roadmap TightBindingAlphaModel. Rests on the README; no refereed source for Layers 2–3 was found.

- Source locators checked against the text: 0 of 2 (both texts paywalled); BH §1.4.4, p. 9 agrees with GraphSpectra §2.6 on main and with the pinned file's docstring.
- Library declarations opened at the pin: 9 (`TauCeti.pathSinVec`, `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec`, `adjSpectrum_pathGraph`, `largestEigenvalue_pathGraph`, `largestEigenvalue_pathGraph_four` in `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`; `SimpleGraph.isHermitian_adjMatrix`, `Matrix.isHermitian_diagonal`, `Real.cos_pi_div_five`, `Real.goldenRatio` in Mathlib).
- Cross-roadmap citations resolved: GraphSpectra (main, §2.6); TightBindingAlphaModel Layer 5 (open head, present).
- External formalisation opened: physlib `PhyslibAlpha/CondensedMatter/TightBindingChain/Current/SpeedLimit.lean` (`maxCurrent`, `abs_expectation_current_le`, hypothesis `t ≠ 0`) and `VelocityBand/Basic.lean` exist as cited.
- Automatic checks: all passed; nothing outside the folder changes.
- Elaboration: `Suggested.lean` elaborates, 8 `sorry` warnings, no other message; 21 elaborated signatures compared with the README, none lost a binder.
- One-tactic probe on a scratch copy: 1.3, 2.1 and 2.3 close in one line each; 1.2 and 2.2 did not close with the single calls tried; a scratch statement `maxCurrent t a N = |a * t| * (SimpleGraph.pathGraph N).largestEigenvalue` under `[Nonempty (Fin N)]` elaborates and closes with `rw [SimpleGraph.largestEigenvalue_pathGraph, maxCurrent]; ring`.
- Ownership against the open pull requests was checked by searching all open heads and main for the ten owned names.

## Not verifiable

- Brouwer–Haemers, *Spectra of Graphs*, §1.4.4, p. 9 (targets 1.2): the DOI resolves only to a paywalled page, and GraphSpectra's manifest records the book as paywalled too; locator not read.
- Lieb–Robinson (1972), cited in 3.2 without a locator: the DOI resolves only to a paywalled page; no statement rests on it.

## Source issues

- none

## For the human reviewers

- Scope: Layers 2 and 3 (step time, step-time energy cost, travel-time bound) are identities among closed-form reals with no refereed source; only 1.2 has one (BH §1.4.4). Lieb–Robinson is named, not used. Metadata topic `math.MP`.
- Scope: the only named consumer, the open roadmap TightBindingAlphaModel, describes its framework as new with no external source (its README, scope note and §3 source lines).
- Licence: `maxCurrent` agrees in name and body with `CondensedMatter.TightBindingChain.maxCurrent` in `leanprover-community/physlib` (`PhyslibAlpha/CondensedMatter/TightBindingChain/Current/SpeedLimit.lean`, Apache-2.0); `openHamiltonian` shares the name only. The README cites the file as prior work.
- Not tested: Brouwer–Haemers, the source of both numbered locators, could not be read; wording and arrangement were not compared with it.
