# Review of HopfieldModelThermodynamics (pull request #3007 at 9ba52e5)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 51 lines changed since 4109904, which repair all three small corrections and all three format notes of the previous review; the repaired passages were recomputed and are true, no statement changes, and the Lean file elaborates as before. There is no finding, no small correction and no format note. Three facts are recorded for the human reviewers.

## Previous findings

The previous review (of 4109904) had no finding. Its small corrections and format notes:

- C01 — repaired: "Summed over `σ`, these Gaussian probability integrals give `Z`; the total weight of the first clause, taken against Lebesgue measure, is `(2π)^{P/2} Z`", and "At `h = 0` and for `βN > 0`, the image of that convolution under the scaling …".
- C02 — repaired: "its energy (also called hopfieldEnergy there, with `β` and `N` inside) is `−(βN/2)‖m(σ)‖²`", without code font.
- C03 — repaired: the description now says "The README's scope section records prior formalization: SpinGlass (M. Cipollina) proves the Gaussian identity behind 1.1, for each configuration, and ingredients of the routes of 2.1–2.2 …".
- N01 — repaired: the sentence on what the author of the outside repository intends is gone; the passage ends "for the annealed overlap law under a pattern prior."
- N02 — repaired: References has "M. Talagrand, *Mean Field Models for Spin Glasses*, Vols. I and II, Springer, 2011; cited second-hand, through the locators of the SpinGlass repository", with the locators used.
- N03 — repaired: the docstring of `overlapRate` reads "for nonnegative weights `ν` it is `⊤` off the set `Z_ν = {Σ_η ν(η) a_η spinVec η | a_η ∈ [−1, 1]}`", as the route of 3.1 proves.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| *Prior formalization*, 1.1 bullet: summed identity against the first clause | `N=2, P=1, ξ=(1,1), β=1`; `P=1` general | `Σ_σ ∫ e^{az} dγ = Σ_σ e^{a²/2} = 2e+2 ≈ 7.44`; Lebesgue `∫ e^{−z²/2+az} dz = √(2π) e^{a²/2}`, total `≈ 18.64` | true; factor `(2π)^{P/2}` now stated |
| Same bullet: scaling to the hidden marginal | `a = hiddenMean = √(βN) m`; `βN = 0` | law of `m + g/√(βN)` pushed by `z ↦ √(βN) z` is the law of `√(βN) m + g`; density `∝ e^{−βN‖z‖²/2} Π_i 2cosh(β η_i·z)` at `h = 0`; at `βN = 0` the variance `1/(βN)` is undefined | true with `h = 0`, `βN > 0` |
| Lead paragraph: `Z` there is `hopfieldPartition` here | definition in the Lean file | `hopfieldPartition ξ β = Σ_x exp(βN‖m‖²/2)`; energy `−(βN/2)‖m‖²` has Gibbs weight `exp(βN‖m‖²/2)` | equal |
| Docstring of `overlapRate`: `⊤` off `Z_ν` for `ν ≥ 0` | uniform `P=2`; `ν = 0`; a negative weight | `log cosh u ≤ |u|` gives `Λ_ν ≤` support function of `Z_ν` only when `ν(η) ≥ 0`; `ν = 0`: `Λ = 0`, `Λ* = ⊤` off `{0} = Z_0`; uniform `P=2`: diamond `|m_1|+|m_2| ≤ 1` | true; the qualifier is needed |
| 4.2 bound with `⌈·⌉₊` (headline, 4.2, Checks) | `N=2, c=½, ε=¼`; `c=1, ε=¼`; `ε ≥ N` | `2(log 2 + log 4)/½ = 4 log 8 ≈ 8.32`, ceiling `9`, against `t_mix = 3`; `N log(4N)`; `ε ≥ N`: argument `≤ 0`, `⌈·⌉₊ = 0`, and `d(0) ≤ 1 ≤ ε` | true; README notation now that of the Lean statement |
| 3.2 remark: `⌊Nν(η)⌋₊` sites of type `η` | `ν` a probability vector on `2^P` types | `Σ_η ⌊Nν(η)⌋ ∈ (N − 2^P, N]`; frequencies differ from `ν` by at most `2^P/N → 0` | true |
| 4.1 docstring: `⌈e^{rN}⌉₊ ≤ t_mix(1/4)` | Lean statement line | statement has `((⌈Real.exp (r * N)⌉₊ : ℕ) : ℕ∞) ≤ …`; docstring now the same symbol | agree |

The rows for the untouched statements stand as in the previous review, of 4109904.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 (cited by the changed *Prior formalization* passage) | HopfieldNetworks §1.1 | yes (main) | yes | `hopfieldEnergy`, body identical to the copy here |
| 1.1 | HopfieldNetworks §4.1 | yes (main) | yes | `hebb`, body identical, zero diagonal |
| 3.1 (cited by the changed docstring) | LargeDeviations §2.4 | yes (main) | yes | `LargeDeviationPrinciple.tilted` declared in its Lean file |
| 4.1 | MarkovChainMixing §§1.2, 1.3, 3.1, 6.1 | yes (main) | yes | 1.2 `d(t)`; 1.3 `mixingTime` in `ℕ∞` with `mixingTime_le_iff`; 3.1 `d(t) ≥ 1 − tΦ(A) − π(A)` for stationary `π`, `π(A) > 0`; 6.1 `glauber π`, Markov for nonempty `V`, `π` stationary |
| 4.2 | MarkovChainMixing §§1.2, 1.3, 4.1, 6.1 | yes (main) | yes | 4.1 `d(t)` at most the maximum over pairs of `P(X_t ≠ Y_t)` for a Markovian coupling, stationary `π`, finite state space; 1.2, 1.3, 6.1 as for 4.1 |

- Source locators checked against the text: none new; the change adds no locator into a readable source. The seeded sample falls in no changed passage (the changes inside 3.2, 4.1 and 4.2 are the ceiling and floor symbols only).
- Library and roadmap declarations opened: `hopfieldPartition`, `hopfieldLaw`, `overlapRate` in `TauCetiRoadmap/HopfieldModelThermodynamics/Suggested.lean`; `hopfieldEnergy`, `hebb` in `TauCetiRoadmap/HopfieldNetworks/Suggested.lean` on main; `LargeDeviationPrinciple.tilted` in `TauCetiRoadmap/LargeDeviations/Suggested.lean` on main. The pinned Tau Ceti has no `hopfieldEnergy` or `hebb`.
- Cross-roadmap citations resolved: 5 rows above; HopfieldNetworks is now on main.
- Automatic checks: all pass at this head (one note about `import Mathlib`, never a finding). Dependency check: `depcheck: 35 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else; the change touches docstrings only, so signatures and one-tactic probes stand as in the previous review.
- Nothing outside the folder differs from main.
- Pull request text read against this head: the fast-mixing bound, the counts (10 theorems, 16 definitions, seven Tau Ceti modules), the toolchain and the prior-formalization sentence agree with the files.

Overlap check: read CurieWeissModel, GlauberDynamicsOfTheIsingModel, HopfieldNetworks (main), MarkovChainMixing, LargeDeviations; the Hopfield energy and Hebbian weights are owned by HopfieldNetworks (copied here with the owner named, since a roadmap's Lean file cannot import another's), the one-pattern model by CurieWeissModel, fast mixing on graphs by GlauberDynamicsOfTheIsingModel 3.1; nothing else shared, and the change moves no ownership.

Source independence: changed passages only; 3 passages compared (the lead paragraph and the 1.1 bullet of *Prior formalization*, the docstring of `overlapRate`) with the README's own definitions and route, no source wording involved; largest share Bovier–Gayrard, 6 of 12 locator groups, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again. Talagrand's book could not be read.

Research link: Layers 1–3 give, for a fixed number of patterns and deterministic column laws, the free energy, Mattis states and overlap large deviations that Bovier–Gayrard (1996) treat for random patterns; Layer 4 extends Levin–Peres (2017), Theorems 15.1 and 15.4, to Hebbian and real couplings. Rests on the README's citations and the three texts read.

## Not verifiable

- Talagrand, *Mean Field Models for Spin Glasses*, the locators of *Prior formalization* and of the new References entry: the book is behind a paywall; the README says it is cited second-hand.
- The outside repositories named in *Prior formalization* (SpinGlass, HopfieldNet2, MCMC) were not opened again; the reworded sentences about SpinGlass's energy and partition function were checked only for consistency with the identity the passage quotes.

## Source issues

- none

## For the human reviewers

- **Scope.** By the description's account, the routes of 2.1, 2.2, 3.1, 3.2, 4.1 (for `P ≥ 2`) and 4.2 (real couplings) are the author's proofs, not found in the cited sources in this form; each was recomputed in the previous reviews.
- **Licence.** LPW was read from the copy on David Levin's own page, an author's page; the README cites it as "the edition made available by the authors".
- **Licence.** The README names three outside Lean repositories (SpinGlass and MCMC, Apache-2.0 as stated; HopfieldNet2, licence not stated) and says nothing was taken; only the name `hopfieldEnergy` coincides, with a different signature.
