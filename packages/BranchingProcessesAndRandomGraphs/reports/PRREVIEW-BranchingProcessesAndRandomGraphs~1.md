# Review of BranchingProcessesAndRandomGraphs (pull request #3302 at e51fdee)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or worked example was found false, every sampled locator into van der Hofstad and Lyons–Peres holds at the cited theorem and page, and `Suggested.lean` elaborates with `sorry` as its only warning and states every headline. There are six small corrections (a route step of 4.1 that cites the wrong statement, a credit, a missing scope sentence about the ballot theorem of RandomWalkFluctuationTheory, two sentences that need a range, and a count in the description) and two format notes, none blocking. Durrett's book could not be read (it is a secondary citation throughout), and two points are left to the human reviewers.

## C01 — Step (i) of the route of 4.1 cites 3.1 for a bound on a Poisson branching process, but 3.1 is a statement about `G(n, p)`

An implementer who follows step (i) of the route of 4.1 (README line 454, "the lower bound from 2.2, 2.4 and 3.1 applied to the dual subcritical process of 1.3") looks for a bound on the total progeny of the dual Poisson process and finds, in 3.1, a bound on `maxComponentSize` of a random graph, which cannot be applied to a branching process. What the step uses is the tail bound `P_{Po(λ)}(T > t) ≤ e^(−t I_λ)` for `0 < λ < 1`, with `λ = c q` and `I_{cq} = I_c` from the Checks of 1.3. The README has that bound only as the second Example of Layer 2 (line 358).

The smallest change: in step (i) and in the `*Needs:*` line of 4.1, replace "3.1 applied to the dual subcritical process" by the Poisson tail bound, and state that bound as a sentence of a section (2.4 is the natural place) so that the route cites a statement and not an example.

## C02 — The credit of 1.2 does not match the place it points to

In 1.2 (line 138) the law of the total progeny from one ancestor is credited "Dwass, as attributed there". At the place pointed to (vdHofstadRGCN1 lines 6192–6195, the notes on Section 3.5 in §3.8) the case of one ancestor is credited to Otter (1949), and the extension to `k ≥ 2` ancestors to Kemperman (1961) and Dwass (1969). 1.1 already gives the credits in that form. For 1.2, "Otter for one ancestor, and Kemperman and Dwass for `k` ancestors, as attributed in §3.8" would agree with the source.

## C03 — The scope section does not mention the ballot theorem of RandomWalkFluctuationTheory, which is the simple-walk case of 1.1

RandomWalkFluctuationTheory (an open roadmap) states in its 1.3, for the fair `±1` walk started at `0`, `n · P(S_j > 0 for j = 1, …, n, and S_n = k) = k · P(S_n = k)`. Reversing time turns this into 1.1 for fair `±1` steps: the reversed walk starts at `k`, is positive before time `n` and is at `0` at time `n`, and its steps have the same joint law. So 1.1 contains that statement, and a reader of either roadmap should be told which is the general one. Neither roadmap can be the other's supplier at present, and that roadmap's scope leaves walks with general step laws outside (its lines 447–449), so no ownership conflict arises.

A sentence under "Stated elsewhere and used here" would do, for example: "RandomWalkFluctuationTheory 1.3 states the ballot theorem for the fair `±1` walk by the reflection principle; it is the case of 1.1 with fair `±1` steps, read backwards in time. 1.1 is the statement for every step law with steps at least `−1`."

## C04 — "It equals `c / n` for `n ≥ c`" needs `c ≥ 0`

In the Conventions (line 69) and in the docstring of `edgeProb` (`Suggested.lean` line 75) the clipped value is said to equal `c / n` for `n ≥ c`. For `c = −1`, `n = 1` we have `n ≥ c`, `c / n = −1` and `edgeProb c n = 0`. Every theorem uses `c > 0`, where the sentence is right (then `n ≥ c` forces `n ≥ 1` and `0 < c / n ≤ 1`). Writing "for `c ≥ 0` and `n ≥ c`" makes the sentence true as stated.

## C05 — "Equality holds only at `n = 1`, `t = 0`" overlooks `n = 0`

The last Check of 3.1 (line 397) says that, in the enumeration for `n ≤ 6`, equality holds only at `n = 1`, `t = 0`. The second Check of the same list says that at `n = 0` both sides are `0`, which is equality for every `t`. Either "for `1 ≤ n ≤ 6`" in the enumeration, or "only at `n = 0` and at `n = 1`, `t = 0`".

## C06 — The description counts eleven definitions; the file has ten

The description says "its 11 definitions and one instance have real bodies" and then lists ten names. `Suggested.lean` declares ten definitions (`gwKernel`, `IsGaltonWatson`, `extinctionProb`, `totalProgeny`, `componentSize`, `maxComponentSize`, `edgeProb`, `kAryTree`, `treePercolation`, `treeGeneration`), one instance and twelve theorems. The right text: "its 10 definitions and one instance".

## N01 — A doubled word in the route of 1.2

Lines 154–155 read "The term terms with `m > k − j` vanish"; "The terms with" is meant.

## N02 — Two phrases of the scope section describe a moment in time

"Tau Ceti after the pinned version adds a `Probability/GaltonWatson` folder" (line 622) and "in the files read" (line 597) will not be true or checkable for a later reader. The first belongs in the description of the pull request; the second can go.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 hitting-time theorem | `t = 0`; `k = 0, t ≥ 1`; `t = 1, k = 0, 1, 2`; `ν = ¼δ₀+¼δ₁+½δ₂`, `k = 1`, `t = 3`; induction step | `0 = 0`; `0 = 0`; `0`, `P(Y₀=−1)`, `0` both sides; `3·3/64 = 9/64`; `(k−1)+(t−k)/t = k(t−1)/t` | holds; source Theorem 3.14, p. 98, i.i.d. integer steps `≥ −1` | none |
| 1.2 total progeny | same `ν`, `k = 1..4`; `k = 0`; `ν = δ₁`; Poisson; binomial; geometric | `P(T=k) = 1/4, 1/16, 3/64, 7/256` and `ν^{*4}{3} = 28/256`; `0 ≠ 1` at `k = 0`; `0 = 0`; Borel, Catalan forms recomputed | holds for `k ≥ 1`; Theorem 3.13, p. 97 | credit, C02 |
| 1.3 duality | same `ν`; Poisson `c > 1`; binary splitting; `q = 1`; `q = 0` | `q = ½`, `ν' = (½, ¼, ¼)`, sum 1; `ν' = Po(cq)`, `cq e^(−cq) = c e^(−c)`; `q = (1−a)/a`, dual `(a, 1−a)`; `ν' = ν`; excluded | holds; Theorem 3.7, p. 93, masses `η^(k−1) p_k` | none |
| 2.1 domination | all graphs `n ≤ 5`, six `p`, `k ≤ n+2`; `n = 4, p = ½, k = 4` | every case `lhs ≤ rhs` exactly; `19/32 ≤ 103/128`, and `19/32 > 35/64` for `Bin(2, ½)` | holds; Theorem 4.2, pp. 120–121 | none |
| 2.2 lower bound | same enumeration; `k = n`; `k > n`; `k = 0` | every case `lhs ≤ rhs`; `1[n ≤ 1]` against `1`; `0`; `1 = 1` | holds for all `k`; Theorem 4.3, p. 121 (`k ∈ [n]`) | none |
| 2.3 variance bound | same enumeration; `n = 1, k = 1`; `k = 0`; `k > n`; `p = 1` | every case `Var ≤ rhs`; `0 ≤ 1`; `0`; `0`; `0` | holds; Proposition 4.7, p. 126 | none |
| 2.4 binomial–Poisson | `n ≤ 8`, six `p` incl. `0, 1`, `k ≤ 8`; `n = 1, p = 1, k = 2` | every case `lhs ≤ rhs`; `e^(−1) ≤ 1` | holds; Theorem 3.20, p. 105, error `λ²/n = np²`; Theorem 2.10, p. 62 | none |
| 3.1 subcritical bound | graphs `n ≤ 5`, five `λ`, `t ≤ n+1`; exponent; `n = 0`; `n = 1, t = 0`; example | every case holds; `t log λ + t − λt = −t I_λ`; `0 = 0`; `1 = 1`; `1000 e^(−19.3) ≈ 4·10⁻⁶` | holds; (4.3.10)–(4.3.12), pp. 124–125 | C05 |
| 3.2 largest subcritical cluster | `c = ½`; `c = 0`; rates in the route | `I = 0.1931`, `1/I = 5.18`; `1/I₀ = −1` against limit `0`; Chebyshev ratio `n^(−1+aI+o(1)) → 0` | matches Theorems 4.4, 4.5, p. 123 | none |
| 4.1 giant component | `c = 2`; `ζ = 0`; `c ≤ 1`; uniqueness of `ζ` | `1 − 0.7968 = e^(−1.5936) = 0.2032`; excluded by `ζ > 0`; no root; `g(0)=0`, `g'(0)=c−1`, `g(1)=−e^(−c)` | matches Theorem 4.8, p. 129 | route step (i), C01 |
| 4.2 one large cluster | `n = 1`; two clusters on `E_n` | empty event; `2αn > ζn + n^a` for large `n` when `α > ζ/2` | follows from Corollary 4.13 (p. 135) and Lemma 4.14 (p. 136) | none |
| 5.1 tree percolation | `b = 0`; `b = 1`; `b = 2, p = 2/3`; `b = 3, p = ½`; generation 0 | probability `0`, `bp = 0`; `1[p = 1]`; roots `1/4, 1`; `q = √5 − 2`; `ncard = 1` | holds; Lyons–Peres p. 141 and Proposition 5.4 | none |
| Conventions: `edgeProb`, `I_λ`, `totalProgeny` | `c = −1, n = 1`; `c > 0, n ≥ c`; Cramér rate; `⊤` iff infinitely many positive terms | `0 ≠ −1`; equal; `x log(x/λ) − x + λ` at `1` is `I_λ`; supremum of partial sums | one sentence needs `c ≥ 0` | C04 |
| Walk form (route of 2.1) | `j P(T = j)` against `j P(H = j)`, `k = 1` | both `ν^{*j}{j−1}` | tails agree | none |

- Source locators checked against the text: 22 in vdHofstadRGCN1 (Theorems 2.10, 3.7, 3.13, 3.14 with proof, 3.20 with proof, 4.2–4.5, 4.8, Propositions 4.6, 4.7, 4.9, 4.12, Corollaries 4.11, 4.13, Lemma 4.14, (4.3.10)–(4.3.12), §3.8, §4.3.3, §4.4), 2 in LyonsPeres (Proposition 5.4, the paragraph before Proposition 5.9); printed pages agree in every case.
- Library declarations opened at the pins: 18 in Mathlib and 10 in Tau Ceti, each present in the file the README names; hypotheses read for `iIndepFun_iff_map_fun_eq_pi_map` (`Independence/Basic.lean:866`), `measure_ge_le_exp_mul_mgf` (`Moments/Basic.lean:430`), `tsum_eq_iSup_sum` (`InfiniteSum/Order.lean:319`), `binomialRandom` and `binomialRandom_apply` (`BinomialRandomGraph/Defs.lean:50, 71`), `markovChainLaw_prefixLaw_singleton` and `hasLaw_markovChainLaw_iff_prefixLaw_singleton` (`Process/MarkovChain.lean:420, 530`), `convolutionPower_zero` (`Convolution/Power.lean:41`). The pinned Tau Ceti has no Galton–Watson, total-progeny or giant-component declaration.
- Cross-roadmap citations resolved on main: PopulationDynamics 1.1, 1.2, 1.4 (the four copied declarations agree character for character; `isLeast_extinctionProb` and `extinctionProb_eq_one_iff` are stated as the README says; the Poisson example is among its Examples), BernoulliPercolation Conventions and 1.2, RandomGraphs 11.2.
- Dependency check: `depcheck: 43 roadmaps, 362 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` gives twelve `sorry` warnings and nothing else. One-tactic probe on a copy (`simp`; then `rfl`, `infer_instance`, `norm_num`, `positivity`, `tauto`): none of the twelve closes. The elaborated types of all 22 declarations were compared with the README statements; no binder is lost and the generality agrees.
- Headlines (total progeny with the hitting-time theorem, the subcritical bound and limit, the giant component with uniqueness, tree percolation, and the comparisons and duality of the bridge): all stated; none is declared not statable.
- Automatic checks at this head: all passed.

Overlap check: read KestenStigumAndCriticalBranching, RandomWalkFluctuationTheory, NormalAndPoissonApproximationForDependentSums (by search), PopulationDynamics, BernoulliPercolation, MarkovChainsAndRenewal; the Galton–Watson process and its extinction probability are owned by PopulationDynamics and copied with citation; the ballot theorem of RandomWalkFluctuationTheory 1.3 is the simple-walk case of 1.1 (C03); nothing else shared, and "total progeny", the cluster comparisons, the giant component and tree percolation occur in no other roadmap on main or open.

Source independence: 17 passages compared with 2 sources (12 statements and 5 proof routes or docstrings), none shared beyond formulas and one six-word section title (2.2); largest share vdHofstadRGCN1, about 28 of 38 locators; contents compared with vdHofstadRGCN1: independent (Layer 1 draws on §3.3 and §3.5 in another order, Layer 2 on §4.2, §4.3.3 and §3.7, Layer 5 on another book; the order of Layers 2, 3, 4 is forced by the Needs lines of 3.1 and 4.1). DurrettRGD and its contents were not read.

Research link: Layers 2–4 are the Erdős–Rényi phase transition as in van der Hofstad (2017), Chapter 4, the prerequisite of the critical-window results of its Chapter 5; Layer 1 is the Otter–Dwass law (Dwass 1969; van der Hofstad–Keane 2008); Layer 5 is the regular case of Lyons (1990). Rests on the README's references and the two texts read.

## Not verifiable

- Durrett, *Random Graph Dynamics*, Theorems 2.1.8, 2.3.1, 2.3.2, 2.6.4: the copy the README names was refused by the sources service (the address does not name the author); each is a second citation beside a van der Hofstad locator that was read.
- The Lean developments named under "Related formal work" (atlas-lean, PercLib, LeanPool, SampLib, cam-combi) and the later Tau Ceti folder: not opened; the declaration names and the claim that they are free of `sorry` are the author's.
- The bibliographic data of Dwass (1969) and van der Hofstad–Keane (2008): not checked against the publishers.
- The exact enumerations for `n = 6` and the 40- and 50-digit evaluations in the Checks: recomputed only for `n ≤ 5` (2.1–2.3, 3.1) and `n ≤ 8` in floating point (2.4).

## Source issues

- **Error** in LyonsPeres at §5.2, the paragraph before Proposition 5.9, printed page 141: the source says the root cluster of an `n`-ary tree is infinite with positive probability iff `np > 1`; it should be `np > 1`, or `n = 1` and `p = 1` (the ray with every edge open); affects nothing.

## For the human reviewers

- **Licence.** The README (scope section, lines 596–621) says the content of 1.1 coincides with atlas-lean's `natCast_mul_measure_firstPassage` and that of 1.2 with a PercLib theorem; `natCast_mul_measure_firstHit_eq` has a similar name. Those repositories were not read.
- **Not tested.** DurrettRGD (7 mentions, 4 theorem numbers) could not be read from the address in the README's References; wording and arrangement were not compared with it.
