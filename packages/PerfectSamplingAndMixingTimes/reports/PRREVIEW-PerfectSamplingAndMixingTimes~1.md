# Review of PerfectSamplingAndMixingTimes (pull request #3332 at bf5911b)

**Verdict:** accepted

**Summary.** Accepted: every statement of the three layers was recomputed (by hand and, for 1.3, 1.4 and 2.4, by exact enumeration in the Lean conventions) and none failed; the Levin–Peres and Wilson locators agree with the texts, and `Suggested.lean` elaborates with `sorry` as its only warning. There are one small correction (an attribution in the Summary) and two format notes, none blocking. The Propp–Wilson paper could not be read from a legal place, so its four locators (2.1, 2.2) are unverified against the text and are put to the author as a question; the human reviewers are asked about the results stated with no published statement behind them.

## C01 — The Summary attributes the optimality of a strong stationary time with a halting state to Aldous and Diaconis, which the cited source does not do

In the first headline bullet (README line 16) the parenthesis "(Aldous and Diaconis)" closes a sentence that makes two claims: existence of an optimal strong stationary time, and optimality in the presence of a halting state. The Notes to Chapter 6 of Levin–Peres attribute Section 6.7 (the existence, Proposition 6.21) to Aldous and Diaconis (LPW line 4804); the halting-state criterion is Proposition 6.14, which the Notes do not attribute to them, and the neighbouring remark on halting states names Lovász and Winkler (LPW lines 4801–4803). Section 1.2 and the References already have it right. Moving the parenthesis to directly after "for every `t`" makes the Summary agree with them.

## N01 — The docstring of `tvBetweenStarts` carries the section label 1.2, where the other copied definitions carry the section of this roadmap that uses them

`sepDist` is labelled 1.1, `hypercubeWalk` 1.3, `forwardMap` 2.3, and so on, each the section here that uses it; `tvBetweenStarts` (Suggested.lean line 40) is labelled 1.2, which here is the existence theorem and does not use `d̄`. Its user is 2.1.

## N02 — The route of 1.1 re-derives an identity that MarkovChainMixing 5.2 states

The identity `P(τ ≤ t, X t = z) = P(τ ≤ t) · π {z}` for a strong stationary time is the first item of MarkovChainMixing 5.2. In 1.1 the hypotheses are exactly those of 5.2, so the route could cite it (as the Scope section already acknowledges); in 1.2 the derivation is needed, since it is applied inside the induction before `τ` is known to be strong stationary.

## Questions for the author

- Do "Theorem 8", "Theorem 6", "Theorem 5", "Lemma 7" and "the estimate after Lemma 7" of Section 5.1 (2.1, 2.2 and the References) carry the same numbers in the published article (*Random Structures and Algorithms* 9, 223–252) as in the preprint the README cites, and does Theorem 8 state the bound `1/C(j + m, j)` for `j · max(T₁, …, T_m)` exactly as 2.2 does? The article is behind a paywall and the authors' preprint could not be fetched, so none of these locators was read. Both statements of 2.2 and the bound of 2.1 were checked mathematically, independently of the source.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 halting state ⇒ `s_x(t) = P(τ > t)` | hypercube `n = 2`, `t = 2`; top-to-random on 2 cards, `τ` = bottom card to top plus one; one state | `κ²(x, x̄) = 1/8`, `s = 1/2 = P(τ > 2)`; `s(1) = 0`, `P(τ > 1) = 1` (no halting state); `0 = 0` | holds; negative control separates |
| 1.2 optimal time exists, no irreducibility | walk on `{1,2,3}` from 1, `t ≤ 5`; exchange chain; one state at `t = 0`; wrong rule `q_t = a_t − a_{t−1}` | rows `(1/2,1/4,1/4)`, `(3/8,3/8,1/4)`, `(3/8,5/16,5/16)`, `(11/32,11/32,10/32)`: `s = 1,1,1/4,1/4,1/16,1/16`; exchange `s ≡ 1`, `τ = ⊤`; wrong rule gives `3/8 ≠ 1/4` | holds; denominators zero only when `a_t = a_{t−1}` |
| 1.3 hypercube `s_x(t) = 1 − surj/n^t` | exact matrix powers `n ≤ 4`, `t ≤ 7`; `n = 2`; `n = 3, t = 3`; `n = 0` | all equal; `2^(1−t)`; `7/9 < 8/9`; `n = 0, t ≥ 1` would read `0 = 1`, excluded by `NeZero n` | holds |
| 1.4 top-to-random `s_σ(t) = 1 − #{≥ n−1 values}/n^t` | exact powers with `σ * Fin.cycleRange k`, `n ≤ 4`, `t ≤ 6`, two starts; `n = 3` by hand | all equal; `n = 3, t = 2`: six arrangements with counts `2,2,2,1,1,1` of 9, `s = 1/3`; `n = 4`: `5/8`, `11/32` | holds; halting states are the min-probability ones |
| 2.1 `E T ≤ t (log ℓ + e/(e−1))` | walk on `{1,2,3}`: `ℓ = 2`, `d̄(t) = 2^(−t)`, `t = 2`; `t = 1`; `t = 0`; `ℓ = 0, 1`; permutation update | `E T = 3 ≤ 4.55`; at `t = 1` bound `2.28 < 3` (hypothesis needed); `t = 0` forces one state, `0 ≤ 0`; `ℓ = 1`: sum `1 + 1/(e−1)`; `T = ⊤` | holds; `g(r) = −r + e^r/(e−1)`, `g(0) = g(1) = 1/(e−1)` |
| 2.2 `P(T₀ > j·max) ≤ 1/C(j+m, j)` | same walk, `P(T = k) = 2^(1−k)`; `(j,m) = (1,2), (2,1)`; `j = 0`; `m = 0`; all `T_i = ⊤` | `5/21 ≤ 1/3`; `1/14 ≤ 1/3`; `0·⊤ = 0`, bound `1`; empty sup `0`, bound `1`; event empty | holds |
| 2.2 `P(T₀ > ΣT_i) ≤ 2^(−m)` | same walk, `m = 1`; non-strict variant | `P(T₀ > T₁) = 1/3 ≤ 1/2`; `P(T₀ ≥ T₁) = 2/3 > 1/2` | holds; strictness needed |
| 2.3 `s_⊥(t) = 1 − P(G_t ≡ ⊥)/π(⊥)` | walk on `{1,2,3}`, `t = 2`; non-reversible monotone kernel on `{0,1,2}`; one state | `1 − (1/4)/(1/3) = 1/4`, as in 1.2; `π = (1/2,1/4,1/4)`, left `1`, right `0`; `0 = 0` | holds; reversibility needed |
| 2.4 forward time = first `t` with range `≥ n` | every noise word of length `≤ 10`, `n ≤ 4`; `n = 0`; `n = 2` words `TT`, `TF` | all equal; `0 = 0`; `G_2 = (2,2,2)` range 2, `G_2 = (0,1,1)` range 1 | holds |
| 2.4 `E T = n(n+1)/2` fair coins | `n = 2`; biased `p = 1/3`; `n = 0` | `1 + (1 + 2pq)/(1 − pq)`: `3` at `p = 1/2`, `20/7` at `p = 1/3`; `0` | holds; fairness needed |
| 3.1 read-once samples i.i.d. with law `π` | `{0,1}`, `a` constant 0, `b` swap, `C = {a}`; `C = {b}`; `ρ(C) = 1` | `π = (2/3, 1/3)`, `Σ (1/2)^(2k+1) = 2/3`; with `C = {b}`: `1/2 ≠ 1/3`; `p = 1`: law `ν = κ(x, ·) = π` | holds; constancy on `C` needed |
| C01 attribution | LPW Notes to Chapter 6 | Section 6.7 ← Aldous–Diaconis; halting states ← Lovász–Winkler | Summary to be adjusted |

- Source locators checked against the text: 7 of 11 (Levin–Peres: Example 6.10, Definition 6.13, Proposition 6.14, Example 6.15, Proposition 6.21, the Notes, Example 22.8, at pp. 79, 80, 85, 308; Wilson, Section 3, pp. 7–8); 4 Propp–Wilson locators unread.
- Library declarations opened at the pin: 14 (`tvDist` Defs.lean:62, `tvDist_le_add` :257, `tvDist_of_mutuallySingular` Basic.lean:42, `Kernel.IsReversible` Invariance.lean:58 and `.invariant` :63, `Adapted` Adapted.lean:59, `lintegral_tsum` Add.lean:362, `Order.height` KrullDimension.lean:88, `Nat.sInf_mem` Lattice/Nat.lean:75, `uniformOfFinset` Uniform.lean:199, `Kernel.ofFunOfCountable` Kernel/Basic.lean:237, `iIndepFun.isProbabilityMeasure` Independence/Basic.lean:789, Tau Ceti `markovChainLaw` MarkovChain.lean:161 and `markovChainLaw_map_eval`); no declaration of the pins states a separation distance, a strong stationary time or a coalescence time.
- Cross-roadmap citations resolved: MarkovChainMixing 1.2, 5.1, 5.2, 5.3 on main (four definitions identical in body, `tvBetweenStarts_add_le`, `sepDist_add_le`, `sepDist_le_of_strongStationaryTime` present); CouplingFromThePast 1.1, 1.2, 2.1, 3.1, 3.2 and its Layer 3 Examples at its open head (four definitions identical in body, the five cited theorems present); that roadmap places read-once coupling and expected numbers of steps outside its scope.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 11 `sorry` warnings and nothing else; single `import Mathlib`, no `set_option`, no sorried data. `#check` signatures compared with the README statements: the generality agrees for all 11 theorems; the only binder not appearing in a type is `MeasurableSingletonClass` on the two copied definitions, as in the supplier.
- One-tactic probe (`simp`, `exact?`, and `rfl`/`decide` where they terminate) on all 11 theorems: none closes.
- Headline theorems (1.1–1.4, 2.1–2.4, 3.1) are all stated; none is declared not statable.

Overlap check: read CouplingFromThePast, MarkovChainMixing, RandomWalksOnFiniteGroups, GlauberDynamicsOfTheIsingModel, HittingAndCoverTimes; nothing shared (the first two own the copied definitions and are cited; RandomWalksOnFiniteGroups excludes separation and the top-to-random shuffle; the Ising roadmap's coalescence bound is for its own update). Ownership was searched by object across all open roadmap heads and main.

Source independence: 8 passages compared with 2 sources (Levin–Peres, Wilson), none shared beyond a one-line definition; largest share Levin–Peres, 7 of 11 locators; contents compared with Levin–Peres Chapter 6 (6.1–6.7): independent (Layer 1 draws on 6.4 and 6.7 in another order, Layers 2 and 3 on other sources). Propp–Wilson not compared (unread).

Research link: Layer 1 sharpens the strong-stationary-time bounds of Aldous–Diaconis (1987) to equalities; Layer 2 states the coalescence-time estimates of Propp–Wilson (1996, Section 5.1); Layer 3 is the exactness of Wilson's read-once coupling from the past (2000, Section 3). Rests on the README's sources and the Levin–Peres and Wilson texts read.

## Not verifiable

- Propp and Wilson 1996, Section 5.1 (Theorems 5, 6, 8, Lemma 7 and the estimates after it; cited in 2.1, 2.2): the publisher's page is paywalled and the authors' preprint could not be fetched from an author's page.
- Aldous and Diaconis 1987: not opened; the README gives no locator into it and attributes through Levin–Peres, which was read.
- The "Related formal work" paragraph of the Scope section (five external repositories and a benchmark): its descriptions of those repositories were not checked.

## Source issues

- **Error** in LPW at Proposition 6.21, proof, p. 85: the source says the constructed time is a minimum over `t ≥ 1` and claims the tail identity for all `t ≥ 0`; it should allow `t = 0`, since on a one-state chain `s_x(0) = 0`; affects nothing.

## For the human reviewers

- Scope: the exact formulas of 1.3 and 1.4, the identity of 2.3 and both statements of 2.4 are marked "Proved here"; the cited sources give only the stopping times and the path-walk example (LPW Examples 6.10, 6.15, 22.8), not these statements.
- Not tested: Propp–Wilson 1996 could not be read, so the wording and locators of 2.1 and 2.2 were not compared with it; the README cites the authors' preprint, whose numbering may differ from the journal's.
- Licence: the Scope section describes five public Lean repositories and states that nothing is taken from them; the repositories were not opened to confirm it.
