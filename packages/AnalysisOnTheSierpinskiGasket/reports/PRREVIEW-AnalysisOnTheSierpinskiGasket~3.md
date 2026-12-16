# Review of AnalysisOnTheSierpinskiGasket (pull request #6617 at e942623)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 696 changed lines since `f1961a4`. Every statement, route, Check and Lean declaration of the new Layer 6 was recomputed and all nine theorems are true as stated, but two sentences beside them assert something false: the route of 6.3 says its symmetries preserve the degrees in `G_(n+1)`, which fails at exits that are corners of the big triangle, and the supplier contract for the pinned strong Markov property drops the hypothesis that the event belongs to the σ-algebra of the stopping time. Both are repaired by one clause. There is one small correction (every Barlow page number is one too high), no format note, and nothing for a human to decide.

## R01 (P2) — The symmetries of step 2 of the route of 6.3 do not preserve the degrees in `G_(n+1)`

In step 2 of the route of 6.3 (`TauCetiRoadmap/AnalysisOnTheSierpinskiGasket/README.md`, line 999) the reflections inside a cell and the exchange of the two cells are said to be "automorphisms of the subgraph on `U(y)` fixing `y` and preserving the degrees in `G_(n+1)`". An implementer who formalises that sentence as written has a false lemma. Take `n = 1` and `y = q₁`, the midpoint of `p₀p₂`: its neighbours in `G₁` are `p₀`, `q₂`, `q₀`, `p₂`, whose degrees in `G₂` are `2, 4, 4, 2`, and the reflection of the cell `F₀(T)` that fixes `q₁` exchanges `p₀` (degree 2) with `q₂` (degree 4); the exchange of the two cells at a junction point next to one corner fails the same way.

The argument needs less, and that is true: the law of the path stopped at the exit depends only on the degrees of the points visited before the exit, which are `y` (fixed by every one of these maps) and the points `F_w(q)`, `q ∈ V₁ \ V₀`, all of degree 4 by step 1. The smallest change is to say so: "…fixing `y` and preserving the degrees in `G_(n+1)` of the points of `U(y)` that are not exits (`y` itself and the points `F_w(q)`, `q ∈ V₁ \ V₀`, of degree 4)". The conclusion `P_y(exit at z, duration d) = ν{d}/deg_n(y)` is correct (recomputed exactly for every `y ∈ V₁` and `d ≤ 10`).

## R02 (P2) — The contract for the strong Markov property omits that the event lies in the σ-algebra of the stopping time

Under "From Tau Ceti" (line 1364) the pinned `MeasureTheory.Measure.markovChainLaw_restrict_map_stoppedValue_shift_iterate` is described as holding for "a stopping time `τ` of the coordinate filtration and a measurable set `A`". For an arbitrary measurable `A` the statement is false: with `A = {ω | ω (τ + 1) = z}` the path after `τ` restricted to `A` always has its first step at `z`, which is not the chain law from the position at `τ`. The pinned theorem (`TauCeti/Probability/MarkovChain/StrongMarkov/Basic.lean`) assumes `hA : MeasurableSet[hτ.measurableSpace] A`. A reader who takes the contract as written has a stronger lemma than the library gives; the route of 6.3 (step 3) uses it correctly, only for events of the past up to `σ_k`.

The smallest change: "a stopping time `τ` of the coordinate filtration and a set `A` of the σ-algebra of `τ`".

## C01 — The page numbers given for Barlow's notes are each one too high

In the author's copy that the References name, the page that carries Definition 2.14 and Lemma 2.15 has the printed number 14, the page with (2.9) and Lemma 2.16 with its proof has 15, and the page with (2.10), the branching paragraph, the mean `5^n`, (2.11) and Proposition 2.17 has 16 (page 17 begins with the time scaling and Theorem 2.18). The README gives 15, 16 and 17 for these (lines 923, 957, 1016, 1042, 1077, 1099, 1138 and the reference entry, lines 1437–1438). The statement numbers are all right, so a reader still finds each passage; replacing "p. 15", "p. 16", "p. 17" by "p. 14", "p. 15", "p. 16" throughout (in 6.3, "Lemma 2.15, p. 14" and "the paragraph after Lemma 2.16, p. 16") makes the pages agree with the copy.

## Verified sound

Previous findings: the earlier review on the board is of another pull request of this folder (at `b06ab08`) and was an acceptance with no remark open; there is nothing to check for repair.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.1 offspring law `ν`, `Ψ` | `k = 0..4`; `Ψ′(1)`, `Ψ″(1)` | `ν{2,3,4} = 1/4, 3/16, 9/64`, `ν{0}=ν{1}=0`; mean `2+3 = 5`; variance `(3/4)/(1/16) = 12`; `Ψ″(1) = 2+12+18 = 32` | holds | none |
| 6.1 disjoint hits (Lean `disjointHits`) | path `p₀,q₁,p₀,q₁,q₀,p₁,p₁/q₀…`; junk `⊤` | `σ₀ = 0`, `σ₁ = 5`, `σ₂ = ⊤`; every visit would give `0,2,5,7`; `durations` reads `0` at `⊤` | agrees with Conventions | none |
| 6.2 `map_crossingTime_one` | first-step system; `P(τ₁ = 2,3,4)` on `G₁` | `(4−3s)(1+s/2) = 4 − s − (3/2)s²`; `g_(p₀) = s²/(4−3s)`; exact walk: `1/4, 3/16, 9/64` | holds | none |
| 6.3 `map_skeleton_durations_succ` | `n = 1`, all 6 points `y ∈ V₁`, `d ≤ 10` | exit at `z` at time `d` = `ν{d}/deg₁(y)` (deg 2 at corners, 4 else), no other exit | statement holds | none |
| 6.3 route, degree sentence | `n = 1`, `y = q₁` | neighbours `p₀, q₂, q₀, p₂` have degrees `2, 4, 4, 2` in `G₂`; reflection swaps `p₀ ↔ q₂` | sentence false | R01 |
| 6.4 `map_crossingTime` | `n = 0, 2, 3` | `τ₀ = 1`; `P(τ₂ = 4,5,6) = 1/64, 3/128, 15/512` both by walk and by convolution; `P(τ₃ = 8) = 1/16384` | holds | none |
| 6.5 `map_skeleton_durations` | `m = n`; `m = n − 1`; kernel step | durations `1`, `ν₀ = δ₁`; reduces to 6.3; `∑_c ν_(k){c} ν^(∗c) = ν_(k+1)` | holds | none |
| 6.6 mean and variance | `n = 0..3` | `12·5^(n−1)(5^n−1)/4 = (3/5)(25^n−5^n)`: `0, 12, 360, 9300`; means `1, 5, 25, 125` by exact linear systems; `60 + 25·12 = 360` | holds | none |
| 6.7 scaling limit | moments at `n = 1,2,3`; control law `¼δ₀+¼δ₁+½δ₂` | `1 + (3/5)(1−5^(−n)) = 37/25, 197/125, 997/625 → 8/5`; `12/(5·4) = 3/5`; control: `2s²−3s+1 = 0`, `q = 1/2` | holds | none |
| 6.8 functional equation | finite levels; `u = 0` | both sides `Ψ^[n+1](e^(−u/5^n))`; `Φ(0) = 1 = Ψ(1)`; `5Φ′(0) = Ψ′(1)Φ′(0)`; `Φ(u) ∈ (0,1]`, pole of `Ψ` at `4/3` | holds | none |
| 6.9 `meanHittingTime_cornerVertex` | `n = 0..3`; commute identity | exact systems: `2, 10, 50, 250`; `2·3^(n+1)(5/3)^n · 2/3 = 4·5^n`; `E N = 2`, `2·5^n` | holds | none |
| Strong Markov contract | `A = {ω (τ+1) = z}` | first step after `τ` is `z` with probability 1 on `A`, not `κ(·,{z})` | sentence false | R02 |
| Barlow pages | Bar98 lines 482–605 | Def. 2.14 line 506, Lemma 2.15 line 516 on p. 14; (2.9) line 535, Lemma 2.16 line 540 on p. 15; (2.10), (2.11), Prop. 2.17 lines 562–590 on p. 16 | numbers right, pages +1 | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.7 | PopulationDynamics 1.5 | yes, on main | yes | second moment and `m > 1`; gives a.s. and `L²` limit, `E W = 1`, `Var W = σ²/(m(m−1))`, `P(W = 0) = extinctionProb`; its kernel, predicate and extinction probability have the pinned bodies |
| 6.9 (Check only) | ElectricalNetworksAndRandomWalks 3.2 | yes, on main | yes | `E_a τ_b + E_b τ_a = c_G R(a ↔ b)`, `c_G` counting each edge twice |
| 6.1 | ElectricalNetworksAndRandomWalks 1.1 | yes, on main | yes | the walk of a network; realised by `TauCeti.ElectricalNetwork.walk` |

- Downstream use: decimation (6.3), 5 clauses: walk on `G_(n+1)` → `walkLaw` on `TauCeti.ElectricalNetwork.walk` and `markovChainLaw`; start in `V_n` → `x'` with `hx`; disjoint hits of `V_n` → `disjointHits`, `levelSet`; law of the walk on `G_n` → `walkLaw n x` mapped to the plane; i.i.d. durations of law `ν` → `Measure.infinitePi` of `crossingLaw`.
- Source locators checked against the text: 9 in Barlow's notes (Definition 2.14, Lemma 2.15, (2.9), Lemma 2.16 and its proof, (2.10), the branching paragraph, the mean `5^n`, (2.11), Proposition 2.17); statements agree, pages off by one (C01). The seeded targets of Layers 1 to 5 lie in untouched text.
- Library declarations opened at the pin: 17 of Tau Ceti (`ElectricalNetwork.walk`, `walk_apply_singleton`, `markovChainLaw`, the cylinder formula, the strong Markov theorem, `gwKernel`, `gwKernel_apply`, `isGaltonWatson_coord`, `IsGaltonWatson.hasLaw`, `pgf_eq_iterate`, the three moment theorems, `extinctionProb_eq_iSup`, `meanHittingTime`, `meanHittingTime_eq_lintegral`, `extinctionProb`) and 13 of Mathlib (`hittingAfter`, `Adapted.isStoppingTime_hittingAfter`, `geometricMeasure`, `integral_geometricMeasure`, `summable_pow_mul_geometric_of_norm_lt_one`, `infinitePi`, the two cylinder lemmas, `TendstoInDistribution`, `TendstoInMeasure.tendstoInDistribution`, `tendstoInMeasure_of_tendsto_ae`, `ProbabilityMeasure.limsup_measure_closed_le_of_tendsto`, `ProbabilityMeasure.t2Space`, `Kernel.comp_apply`); all present as described except R02.
- Record: the README at the merge base has Layers 1 to 5 and 21 numbered sections; the head keeps all of them and adds Layer 6 (30 sections); no heading or declaration is removed.
- Elaboration of `TauCetiRoadmap/AnalysisOnTheSierpinskiGasket/Suggested.lean`: 25 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`) on the eight new theorems: none closes. Elaborated types of `disjointHits` and `map_skeleton_durations` compared with the README: no binder lost (the two binders reported as possibly lost are `[Fintype V]` and `[DecidableEq V]` on untouched definitions of the copied network that do not use them).
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed; no file outside the folder is changed.
- Pull request text: the counts (sections 21 → 30, theorems 17 → 25, nine definitions and two instances, five Conventions bullets), the list of changes outside the layer and the supplier added (PopulationDynamics 1.5) agree with the head.
- Overlap check: read CoverTimeBoundsByEffectiveResistance, ElectricalNetworksAndRandomWalks, MetastabilityAndCapacitiesOfMarkovChains; nothing shared (the first and third own formulas and bounds for general finite networks and state no gasket object, successive disjoint hits or crossing law; the second is a cited supplier). No roadmap on main or open, and no pinned Tau Ceti file, states the walk on the gasket graphs.
- Source independence: changed passages only; 6 passages compared with 1 source (Barlow's notes), none shared beyond the standard name "successive disjoint hits" and the first-step equations the mathematics forces; largest share Kig93, 37 of 47 lines carrying a source key; Layer 6 against Barlow §2: independent (6.2 precedes 6.3 because 6.3 needs it, 6.5 and 6.9 are placed by their dependencies, 6.6 variance and 6.9 are not in the source).
- Research link: Layer 6 is the crossing-time branching structure with which Barlow (1998, §2, Lemma 2.15 to Theorem 2.18) constructs Brownian motion on the gasket; Layers 1 to 5 are the gasket case of Kigami's harmonic calculus (1993). Rests on the README's sources and on Barlow's text as read.

## Not verifiable

- The pages of the published Springer volume (Lecture Notes in Mathematics 1690): only the author's copy was read; the README says its numbering and pages are those of that copy.

## Source issues

- none

## For the human reviewers

- none
