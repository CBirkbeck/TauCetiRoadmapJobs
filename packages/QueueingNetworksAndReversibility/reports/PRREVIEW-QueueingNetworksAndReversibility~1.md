# Review of QueueingNetworksAndReversibility (pull request #3279 at fd0c615)

**Verdict:** accepted

**Summary.** Accepted: no statement was found false, missing a hypothesis or unsupported, and every Check and worked example was recomputed exactly and agrees with the theorems of its section. There are two small corrections and three format notes, none blocking. Kelly's Chapter 1 and Adan–Resing were read at their locators; the locators into Kelly's Chapters 2 and 3 (most of the roadmap's citations) could not be read from a legal copy and are listed as not verifiable, which is left to the human reviewers.

## C01 — The reversed-network identity of 2.1 also holds at `n = m`, so the hypothesis `n ≠ m` is not needed

In `reverseRate_jacksonRate` (README 2.1; `Suggested.lean` line 168, `hnm`) the restriction to `n ≠ m` suggests the diagonal behaves differently, and a consumer must carry a side condition for nothing. Each of the three kinds of transition changes the state (a move lowers `n j` with `j ≠ k`, an exit lowers one count, an entry raises one), so `jacksonRate … n n = 0` for every network; the left side at `n = m` is `w n · 0 / w n = 0` and the right side is `0` as well. Drop `hnm` and "for `n ≠ m`", or keep it and say in one clause that both sides vanish on the diagonal.

## C02 — The comparison of `chainPath` with `markovChainLaw` is a target of TimeReversalOfMarkovChains 1.1 and is asserted in the Conventions without citing it

Layer 3 states the reversal (3.1) for `chainPath` and the output theorems (3.2–3.4) for `markovChainLaw`; a reader who passes between them needs the sentence of the Conventions (lines 67–69) that the first is the restriction of the second to the times `0, …, T`. That statement is the fourth item of TimeReversalOfMarkovChains, Layer 1, 1.1, with the same route through `Kernel.traj_map_frestrictLe`, and the supplier contract (lines 710–719) does not list it. Cite it there and in the Conventions ("TimeReversalOfMarkovChains 1.1, the comparison with `markovChainLaw`") instead of giving the argument again.

## N01 — In the second Check of 1.1 (line 115) the reversed rate is written `0 · 0 / 0`; its factors are `π 1 · q 1 0 / π 0 = 1 · 0 / 0`. The value `0` is right.

## N02 — The Check of 2.1 on routing that depends on the receiving station (lines 281–283) takes its data from "the previous Check", which itself points to the loop two Checks above and does not say which service functions are meant. With single servers and with two servers at station 1 the conclusion is the same (balance at `(0, 0)` gives `b = 1/2`; then `(1, 0)` gives `a = 3/4`, and `(1, 1)` or `(0, 1)` fails); writing the rates into the Check would let a reader recompute it.

## N03 — `pathEval` and `reverseIndex` are DenoisingDiffusion's definitions (on main; its Conventions and Layer 4), which TimeReversalOfMarkovChains 1.1 itself copies; only `chainPath` is its own. Naming DenoisingDiffusion for the two path maps (README lines 66–67 and 712, and the two docstrings) would cite the owner.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `isBalanced_of_reversed` (sampled, headline) | `π = (0,1)`, `q 0 1 = 1`; `π = (⊤,⊤)`, `q = 1`; 3-cycle; 4-state chain | inflow at `j` is `π j · outRate q' j` termwise; 4-state `π = (6,8,2,1)/17`, all four balance equations hold | true for all weights in `[0, ∞]` | none |
| 1.1 converse and its Checks | `π = (0,1)`; `π = (⊤,⊤)`; 4-state chain, `π 0 + 1/10` | reversed out-rate `0 ≠ 1` in both controls; 4-state: out-rates equal, double reversal gives `q`; perturbed: balance and out-rates fail at states 0, 1 | Checks true | N01 |
| 1.2 `isBalanced_ofReal_iff_vecMul_eq_zero` (sampled) | three controls of the README; empty `S` | `p Q = (−1, 1)`, `(1, 1)`, `(1, −1)` with clipped weights balanced in each | iff true; each hypothesis needed | none |
| 1.3 `isBalanced_truncate_iff` (sampled) | `A = ∅`, `A = S`; 3-cycle on `{0,1}`; infinite-rate control | `a + b = c + d` with `c + d < ⊤`; cycle: flows `0` and `1/3`; control: partial balance `⊤ = ⊤`, truncated flows `0` in, `1` out | true; finiteness needed | none |
| 2.1 `isBalanced_jacksonWeight` (sampled, headline) | tandem; loop with 1, 2, ∞ servers on `{0..4}²`; three stations mixed; unreached station; `J = 0` | `α = (2/3, 1/2)`, `(3/4, 1/2)`, `(1/2, 1/4, 0)`, `(515/534, 87/89, 251/267)`; balance holds at every state tested; fails for `α = (1/3, 1/3)` | true | N02 |
| 2.1 `reverseRate_jacksonRate` | same networks; `α 2 = 0` control; `n = m` | identity holds at all neighbours, also for `α = (1/3,1/3)`; control `0 ≠ 1/2`; diagonal `0 = 0` | true; `n ≠ m` not needed | C01 |
| 2.2 `stationary_iff_eq_closedLaw` (sampled, headline) | three stations, `φ = 1, min(r,2), r`, `N = 0..4`; `J = 1`; `J = 0, N = 1` | `α = (1, 11/17, 20/17)`; ranks `0, 2, 5, 9, 14`, each one less than the number of states; law annihilated, sums to 1; `J = 0`: iff fails | true; `J ≥ 1` needed | none |
| 2.3 `powerSeries_mk_normalizingConstant` (sampled) | `J = 0`; `α = (1, 1/2, 2/3)` | `J = 0`: both sides `1`; `G(1) = 13/6`, `G(2) = 115/36` | true | none |
| 2.3 `closedLaw_add_single_mul` | single servers 3 and 4 stations `N ≤ 6`; mixed `N ≤ 5`; `m` off the simplex; `N = 0` | both sides equal at every `m` with `N − 2, N − 1, N` customers; `N = 0`: `0` against `α j` | true; `N ≥ 1` needed | none |
| 2.3 `meanCount_recursion` | same; two servers `N = 3` | `L(1) = (6/13, 3/13, 4/13)`, `G(1)/G(2) = 78/115` both ways; two-server first identity fails at station 0 | true for `φ = 1` | none |
| 3.1 `uniformize_markov_invariant_reverse` (sampled, headline) | `r = 0`; 4-state chain at `r = 4, 9/2, 10`, `r = 2`; `π = (⊤,⊤)` | rows sum to 1; all 256 paths of length 3 have equal mass with their reversals; `r = 2`: row mass 2; `⊤` control invariant, not balanced | true | C02 |
| 3.2 `markovChainLaw_marks_eq` (sampled, headline) | `T = 0`; M/M/1 `r = 3`; M/M/2 `r = 7`; M/M/1/1 | `T = 0`: `π {x}`; word (dep, none, dep), `x = 0`: path mass `1/4 · 2/3 · 1/3 · 2/3 = 1/27`; M/M/2 flow `3/7 π`; M/M/1/1 flows `1/4`, `0` | true | none |
| 3.3 `isReversedOutput_jackson` (sampled, headline) | `r = ⊤`, `r = 0`, `J = 0`, zero law; loop at `r = 6` | exit probabilities `1/6, 0, 5/6`; words (E, ¬E, E) `5/216`, (E, E, E) `1/216`; arrivals: `1/4`, `7/144 ≠ 3/64` | true; negative control true | none |
| 3.4 `prod_pi_poisson_classCount_eq` (sampled, headline) | `m = 0`; `C` empty; `r s i = 0` | `m = 0`: `π {x}` both sides; empty `C` forces empty `S`, excluded by the probability measure; zero mean gives `[d = 0]` both sides; `Σ p = 1` from the condition | true | none |
| Layer 2 Example, machine repair | `M = 3`, `λ = 1`, `μ = 2` | `(4/19, 6/19, 6/19, 3/19)` | true | none |

- Source locators checked against the text: 7 (Kelly Chapter 1: Exercise 1.6.2 and (1.24), p. 27; Theorem 1.12, p. 28, twice; the equilibrium equations, p. 29; `q(j) = q'(j)`, p. 30; Theorem 1.13 with (1.27)–(1.28), p. 30, proof p. 31; Adan–Resing Section 7.5, (7.10), p. 68).
- Library declarations opened at the pins: 27 by `#check` (all resolve), among them `ENNReal.eq_div_iff`, `ENNReal.add_right_inj`, `ENNReal.mul_sub`, `Kernel.traj_map_frestrictLe`, `poissonMeasure_singleton` (`Mathlib/Probability/Distributions/Poisson/Basic.lean:49`), `TauCeti.Probability.markovChainLaw_map_prefix_apply_singleton` (`TauCeti/Probability/Process/MarkovChain.lean:357`); a countable type with measurable singletons is standard Borel by instance resolution.
- Cross-roadmap citations resolved: 14 (ContinuousTimeMarkovChains 1.1, 3.1, 4.3, 5.2 on main, the four copied definitions identical; TimeReversalOfMarkovChains 1.1, 1.3, 2.1, 2.2 and QueueingModels 1.3, 2.1, 3.1, 4.3 at their open heads, the three copied definitions identical; MarkovChainsAndRenewal 3.1 on main).
- Dependency check output: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else; a single `import Mathlib` and one Tau Ceti module; no `set_option`, no sorried data.
- Signatures: the elaborated types of all 40 declarations were compared with the README; the binders dropped from definitions (`DecidableEq`, `Fintype`, `MeasurableSpace`, `Countable`) are ones their bodies do not use; nothing changed.
- One-tactic probe: none of the 13 theorems closes by `rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded, or `tauto`. All headline theorems of the README are stated.
- The automatic checks all passed on this head.

Overlap check: read QueueingModels, TimeReversalOfMarkovChains, ContinuousTimeMarkovChains (and searched LindleyRecursionAndQueueRuinDuality and ShotNoiseAndCampbellTheorem); nothing shared. QueueingModels and TimeReversalOfMarkovChains place Jackson networks, Burke's theorem and output theorems outside their scope, ContinuousTimeMarkovChains places countable state spaces and queueing models outside its scope; the reversed rates of TimeReversalOfMarkovChains 4.1 are for time-dependent Q-matrices on a finite set, a different object. No pinned Mathlib or Tau Ceti declaration states balance of rates, uniformization of a rate function, or a queueing network.

Source independence: 6 passages compared with 2 sources (Kelly Chapter 1, five; Adan–Resing, one), none shared; largest share Kelly, 26 of 27 locators; contents compared with Kelly by the pages of the locators only (1.1 ↔ pp. 28–31, 1.3 ↔ p. 27, 2.1 ↔ pp. 48–52, 2.2 ↔ pp. 40–42, 3.4 ↔ p. 34: not in the source's order): independent as far as tested; Kelly's Chapters 2 and 3 and its contents page could not be read, so fewer passages were compared than the five further ones asked for.

Research link: Layers 1–3 state the reversal method of Kelly (1979): Kelly says Theorem 1.13 is the tool for the networks of his Chapter 3 (Kelly line 1153), and the README places Jackson's, Gordon–Newell's and Burke's theorems and the quasi-reversibility condition on it. Rests on the README and on Kelly, Chapter 1.

## Not verifiable

- Kelly, Chapters 2 and 3 (19 locators: (2.1), (2.2), (2.5), (2.8), (2.9), (2.11), Theorems 2.1–2.5, Corollaries 2.6 and 2.7, Exercises 2.3.1, 2.3.6, 2.3.8, the remarks on pp. 35, 49, 50, 52, Section 3.2, Theorem 3.6, (3.8), (3.10)): no legal copy could be read; the chapter files on the author's page named in the references were not accepted by the sources service, and only Chapter 1 is held. The statements that carry these locators were checked mathematically, not against the text.
- The README's description of StochBench's Jackson and Kelly statements: the preprint (arXiv:2609.09264v1) was read and names none of them; they would be in its dataset, which was not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kelly, *Reversibility and Stochastic Networks*, carries 26 of the 27 locators; only Chapter 1 could be read. Wording, arrangement and 19 locators into Chapters 2 and 3 were not checked against the text.
- **Licence.** The references say Kelly's chapters are posted on the author's page with the copyright holder's permission (`README.md` lines 732–734); the host could not be classified here.
- **Licence.** The description says the StochBench dataset (CC BY-NC-SA 4.0) has statements on the same theorems and that nothing is taken from it; the dataset was not read, so `Suggested.lean` was not compared with it.
