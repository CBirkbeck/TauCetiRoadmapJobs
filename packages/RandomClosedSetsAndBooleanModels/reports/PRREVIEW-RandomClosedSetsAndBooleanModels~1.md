# Review of RandomClosedSetsAndBooleanModels (pull request #3439 at ac278b6)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: Lyapunov's convexity theorem (3.2) and the atomless clause of the convexity theorem for the selection expectation (3.3) are stated only on standard Borel spaces with null singletons, although the theorem holds for every finite measure without atoms and the proof route given uses the standard Borel structure in one replaceable step. Every other statement survived the computed pass (39 Lean statements, all numerical Checks recomputed), and every Last–Penrose and Baccelli–Błaszczyszyn–Karray locator of the sample was confirmed in the text. There are two small corrections and one format note, none blocking. For the humans: Schneider–Weil, Molchanov, Kiderlen and Chiu et al. could not be read, so eight sampled sections were checked mathematically but not against their locators.

## R01 (P2) — Lyapunov's convexity theorem is stated only on standard Borel spaces, a restriction that comes from the proof route and not from the theorem

A library that gets `convex_and_isCompact_setIntegral_range` in this form has "Lyapunov's convexity theorem" that cannot be applied on a probability space that is not standard Borel, and the convexity of the selection expectation (`convex_selectionExpectation`, second disjunct) inherits the restriction. The README says so itself: the Conventions ("Atomless probability spaces", line 120) replace the sources' "probability space without atoms" by `StandardBorelSpace Ω` with `NullSingletonClass P`, and the section on what lies beyond the roadmap (line 947) gives as the reason that Mathlib has no atomlessness predicate. That is a reason of timing, which the project's rules exclude (the repository README, "But never wait"), and the predicate is one line: every measurable set of positive measure has a measurable subset of strictly smaller positive measure. Mathlib's own file records exactly this body as its intended `NoAtoms` (`Mathlib/MeasureTheory/Measure/Typeclasses/NullSingletonClass.lean`, lines 15–19 at the pin).

The route of 3.2 uses the standard Borel structure only in step 1 (lines 394–398), to cut a measurable set into finitely many pieces of measure at most `η` through an embedding into `ℝ`. For a finite measure without atoms in the sense above this is Sierpiński's splitting lemma, proved by exhaustion with no embedding; steps 2 and 3 (purification, closedness by induction on `d`) use nothing else about `Ω`. The README's Check on the countable–cocountable σ-algebra (line 428) shows that null singletons alone are not the right hypothesis off standard Borel spaces, which is the case the general predicate handles.

Smallest change: define the atomlessness predicate in `Suggested.lean` with that one-line body; state 3.2 for a finite measure satisfying it, and the second disjunct of 3.3 with it; replace step 1 of the route by the splitting lemma (a short target of 3.2); keep the standard Borel form as a corollary through the equivalence already stated in the Conventions (on a standard Borel space, a finite measure is atomless exactly when singletons are null); and remove the sentence on general atomless spaces from the section on what lies beyond the roadmap. The Banach-space version stays there.

## C01 — The last Check of 5.4 describes clusters of `M` disjoint balls of one radius `ρ` inside a set of diameter below `s - 1`, which do not exist for large `M`

In the negative control for isotropy (lines 754–762), `M` is unbounded (`P(M = m) = 2 · 3^{-m}` for every `m ≥ 1`), while a planar region of diameter below `s - 1 < 0.42` holds only boundedly many disjoint balls of a fixed radius. The radius has to shrink with `M`, and then "with positive probability the plane cuts every ball" has a probability that depends on `M`, so `E 4^M = ∞` no longer gives the conclusion by itself.

The conclusion survives. Put the `m` centres on a segment of length `δ/2` with radius `ρ_m = δ/(4m)`, `δ` small against `√2 - s`. Given `M = m`, the plane cuts every ball with probability `2ρ_m/s`, and the turned square contains two whole clusters with a probability bounded below independently of `m`; so `E 2^N ≥ c ∑_m 3^{-m} 4^m / m = ∞`. I recomputed `∑ 2 · 3^{-m} = 1` and `E 2^M = 4`, and checked that two points of different clusters differ by more than `1` in one coordinate. Writing `ρ_M` and this one line of the estimate would make the Check exact.

## C02 — The routes of 5.2 and 5.3 take integrability on a general window from the bound `|V_j(Z ∩ W)| ≤ (2^N - 1) V_j(W)`, which does not give it when `W` is larger than a unit cube

An implementer who follows "integrability from the bound of IntegralGeometryOfConvexBodies §7.2" (lines 663 and 700) needs `E 2^{N(Z ∩ W)} < ∞`, and the roadmap's own Check in 5.4 exhibits a standard random set and a unit square `W` with `E 2^{N(Z ∩ W)} = ∞`. The moment condition controls the index in a unit cube only; for a window covered by `n` cubes, `2^{N_1 + ⋯ + N_n}` is a product and is not integrable from the factors.

The statements are true, by additivity: write `Z ∩ W` as the union over the lattice cubes `C_z` meeting `W` of `Z ∩ W ∩ C_z`, expand `V_j` by inclusion–exclusion over these finitely many pieces, and bound each term, which lies in one cube, by `(2^{N(Z ∩ C_z)} - 1) V_j(C_z)`; the index does not increase under intersection with a convex set, and stationarity gives each `N(Z ∩ C_z)` the law of `N(Z ∩ [0,1]^d)`. One clause in each route would say this.

## N01 — The locator of the volume fraction in 4.2 is the wrong item of the right page

`IsBooleanModel.volumeFraction` cites Last–Penrose, Proposition 17.4; the formula `P(x ∈ Z) = 1 - exp(-γ ∫ λ_d(K) Q(dK))` is (17.8), p. 181 (Last–Penrose, its text, lines 8189–8196), and Proposition 17.4 is the measurability of the coverage indicator with `E λ_d(Z ∩ B) = p λ_d(B)`.

## Questions for the author

- Isotropy is invariance under the full orthogonal group here, while Last–Penrose's isotropy (p. 205, its text line 9314) is for proper rotations; so `IsBooleanModel.miles_plane` does not cover, for example, a uniformly rotated scalene triangle, which Last–Penrose, Theorem 19.8, does. The README declares this and points to the supplier. IntegralGeometryOfConvexBodies asks only proper motions in its Hadwiger hypothesis (determinant `1`) and says in its Conventions that every formula of its Layers 4–7 is the same for both groups. Could 4.5, 5.3–5.4 and 6.3 be stated for proper-rotation invariance against a special-orthogonal form of the supplier's formulas? I could not check what that form would cost the supplier, since it states the kinematic formulas for the full group only.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `tendsto_fell_iff` | `{0,n}→{0}`; `{n}→∅`; `{(-1)ⁿ}`; non-Hausdorff base | Hausdorff distance `n`; outer `{-1,1}`, inner `∅`; both directions proved by hand with local compactness only | holds | none |
| 1.1 compactness | `E = ∅` | `Closeds E = {∅}`, one point | holds; BBK Thm 9.1.5 p. 419 read | none |
| 1.2 `measurableEmbedding_toCloseds` | `X = ∅`; miss-`C` preimage | preimage open in Hausdorff metric; closed neighbourhoods Fell-closed via `d(x,K) ≤ ε` | holds | none |
| 1.3 operations | `α = 0`; `ε < 0`; `ℤ + √2ℤ` | `0•∅ = ∅`, `0•F = {0}`; empty ball gives `∅`; sum dense, not closed | holds; BBK Prop 9.2.2 p. 423 read | none |
| 1.4 stationary sets | `d = 0`; `ℤ^d + U`; `{U}` | `ℝ⁰` point stationary bounded; hypothesis `1 ≤ d` present | holds | none |
| 2.1 `succDiff`, `capacity_properties` | `{0,1,2}` law; cofinite `ℕ` | masses sum `20/20`; `S_2 = 3/20`; `T(Cₙ) = 1`, `T(⋂) = 0` | holds; recursion matches miss/hit probability | none |
| 2.2 Choquet–Matheron | two-point `T = 1/4, 1/4, 1`; `T ≡ 1/2`; `E = ∅` | `S_2 = -1/2`; `S_0 = 1 - T ≥ 0`, `S_1(∅;C) = T(C) ≥ 0` | holds; dropped bounds follow | none |
| 2.3 invariance, convexity | `Z = {0,1}`, `K = [-1,½]`, `K' = [½,2]`; tube cut by hyperplane | `1 + 0` against `2`; integrand `≤ 0` pointwise, so equality a.s. | both directions hold | none |
| 3.1 selections | `{0,η}`, `{-η,η}`, `X = ∅` | selection `0`; `\|ξ\| = η` not integrable; sup over `∅` is `0` | holds | none |
| 3.2 Lyapunov | `f = (1,x)` on `[0,1]`; one point; countable–cocountable | region between `t²/2` and `t - t²/2`; `{0,f}`; `{0,1}` | true as stated; narrower than the theorem | R01 |
| 3.3 support function, convexity | one-point `Ω`, `X = {0,1}`; ball `B(ξ,ρ)` | `E X = {0,1}`, `h = max(0,u)` both sides; `⟨Eξ,u⟩ + Eρ\|u\|` | holds; first theorem needs no atomlessness | R01 for second disjunct |
| 4.1 marking, closedness | `d = 0`; `κ = 2` example | Poisson(`γ`) points at `0`; union `[0,1] ∪ [3,4]` | holds; LP Def 17.1 p. 179 read | none |
| 4.2 hitting number, capacity | `C = ∅`; `C = {x}`; triangle | mean `0`; `vol(K - {x}) = vol K`; `V_2(T-T) = 3`, `V_2(T+T) = 2`; `0.79212`, `0.55067` | holds; LP (17.6) p. 180 read | N01 |
| 4.3 covariance | `p = 0.3`, exponent `0.42`; line model at `0.4` | `0.34576` both forms; `0.427622` | holds; LP Thm 17.8 p. 183 read | none |
| 4.3 contact distribution | `B = ∅`; `r = 0`; `B = [0,1]`, `r = 0.3` | `1 - e^{π/2} = -3.81048` both sides; `0 = 0`; `0.21337` | holds for every compact `B`, real `r` | none |
| 4.4 identifiability | shifted grains; `γ = 0` | centred law unchanged; hypothesis `0 < γ` in structure | holds; LP Lemma 17.9, Thm 17.10, (17.17) pp. 183–184 read | none |
| 4.5 isotropic capacity, spherical contact | balls `R = 1.3`, `r = 0.7`; `d = 0`; `r = -0.1` | `12.56637`, `33.51032`; `γ = γ`; `-0.34777` against `-3.81048` | holds; LP (17.11), Prop 17.7 p. 182 read | question on isotropy |
| 5.1 measurability on the ring | `W = ∅`; two segments merging | both constant `0`; `N = 2 → 1`, lower semicontinuous | holds | none |
| 5.2 specific intrinsic volumes | `Z = ℝ^d`; `ℤ + U`; `d = 0`; `j = d` | `V̄_d = 1`; `V̄_0 = 1`; ratio `P(0 ∈ Z)`; coefficient `0` of interpolant is `vol K` | holds; route for integrability incomplete | C02 |
| 5.3 `isotropic_mean_formula` | `Z = ℝ^d`; `j = d`; `j > d`; horizontal lines | `c^d_j c^j_d = 1`; `1`; empty sum `0`; `0` against `1` | holds | C02 |
| 5.4 `section_formula`, `stereology` | `k = 0`; `k = d`; `j > k`; constants | `P(e0 ∈ Z)`; `c = 1`; `0 = 0`; `1`, `π/4`, `1/2` | holds; Check's construction imprecise | C01 |
| 6.1 standard | `μ = 1.7` | `e^{1.7} = 5.47395` | holds | none |
| 6.2 densities | discs `γ = 0.5`; segments; `d = 0` | `0.32654`; `1`; `1 - e^{-γ}` against `γ e^{-γ}`, so `1 ≤ d` needed | holds; LP Thm 19.7, (19.20)–(19.21) p. 206 read | none |
| 6.3 Miles | `γ = 0.37`, `(1,0.8,1.9)`, `(1,1.1,2.3,0.9)`; discs; squares | `0.16938`, `0.08788`, `0.16999`; `-0.05933`; `0.15163` against `0.11020` | holds; planar form equals LP (19.22) p. 207 divided by `V_2(rW)` | none |

- Source locators checked against the text: 23 (Last–Penrose 19, Baccelli–Błaszczyszyn–Karray 4), all confirmed except the item of N01.
- Library declarations opened at the pin: `TauCeti.exists_measurable_forall_mem` (`TauCeti/MeasureTheory/MeasurableSpace/Selection.lean`, line 151); `MeasureTheory.NullSingletonClass` (`Mathlib/MeasureTheory/Measure/Typeclasses/NullSingletonClass.lean`, line 31); the emetric and Vietoris instances on `NonemptyCompacts` (`Mathlib/Topology/MetricSpace/Closeds.lean`, line 255; `Mathlib/Topology/Sets/VietorisTopology.lean`, line 830); the ten `#check`ed names elaborate. The pinned Tau Ceti has no `IsPoissonRandomMeasure`, no Fell topology, no capacity functional and no Lyapunov convexity theorem.
- Cross-roadmap citations resolved: 21 sections (SpatialPointProcessFoundations §§5.1, 6.2; VariationalAnalysisAndMetricRegularity §§1.1, 1.2; ConvexAnalysisAndDuality §2.1; MeanWidthAndCauchyFormulas §1.1 on main; IntegralGeometryOfConvexBodies Conventions, §§1.1–1.3, 2.1–2.3, 3.2, 4.1, 4.4, 6.2–6.4, 7.1–7.2 at its open head). The 18 local copies agree with their owners' definitions.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line. The only change of the pull request is this folder.
- Elaboration: `Suggested.lean` elaborates with 39 `sorry` warnings and nothing else. Signature pass with `#check @name` on every declaration: no binder lost; `[IsProbabilityMeasure P]` is carried by the 34 signatures whose section declares it.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on all 39 sorried theorems: none closes.
- Headline theorems stated: all 39 named ones; the unbiased-estimation remark of 5.3 is named in the module docstring as prose.
- Overlap check: read IntegralGeometryOfConvexBodies, InfiniteVolumeGibbsPointProcesses, SpatialCoxAndClusterProcesses, SpatialPointProcessFoundations, VariationalAnalysisAndMetricRegularity; nothing shared (the first leaves random sets and measurability on the convex ring to this roadmap, the second owns percolation of the Boolean model and leaves its mean values here, the last lists the Fell topology among the topics it leaves aside). Ownership was searched by object in all open roadmap heads and on main.

Source independence: 12 passages compared with 2 sources (Last–Penrose, Baccelli–Błaszczyszyn–Karray), none shared beyond formulas; largest share Schneider–Weil, named 56 times against 24 for the next source; its text and table of contents could not be read, so the arrangement was compared only with Last–Penrose's contents (Chapter 17 ↔ Layer 4, §§19.4–19.5 ↔ 6.2–6.3 only): independent of that source.

Research link: Layers 2 and 4–6 state the Choquet–Matheron theorem, the capacity, covariance and identifiability of the Boolean model (Last–Penrose 2018, Chapters 17 and 19) and Miles' formulas with the stereological section formulas (Schneider–Weil 2008), the mean-value theory that stochastic geometry and stereology use; rests on the README's sources and on Last–Penrose's text.

## Not verifiable

- 2.3 (Schneider–Weil, Theorems 2.4.5–2.4.6), 5.1 (Theorem 2.4.2, Lemma 4.3.1, Theorem 14.4.4), 5.2 (Definition 9.2.1, Lemma 9.2.2, Theorem 9.2.1), 5.3 (Theorem 9.4.1), 5.4 (Theorem 9.4.7, (9.36)–(9.38)), and the Schneider–Weil locators of 1.1, 1.3, 4.3, 4.5, 6.2, 6.3: Springer, paywalled, not in the sources cache.
- 3.1–3.3 (Molchanov, Theorems 1.4.1, 2.1.26, 2.1.30, 2.1.31, 2.1.35, Proposition 2.1.25, p. 240): Springer, paywalled, not in the sources cache.
- Kiderlen (Theorems 2.8–2.10, Exercise 2.8, p. 40 on the constants of Schneider–Weil, Theorem 9.1.4) and Chiu et al. ((3.18), (3.28)–(3.31), (10.1)–(10.2)): paywalled, not in the sources cache.
- The README's statement that Schneider–Weil, Theorem 9.4.7, and Kiderlen, p. 38, assert that sections of standard random sets are standard without isotropy: neither text could be read. The counterexample itself was checked (C01).
- The lean-MSSS repository named under prior formalization was not read.

## Source issues

- **Error** in Baccelli–Błaszczyszyn–Karray (hal-02460214v2) at Proposition 9.2.2 (iii), p. 423: the source says the sum of two random closed sets is a random closed set, with the sum defined without closure; it should be the closure of the sum, since a sum of two closed sets need not be closed; affects nothing.

## For the human reviewers

- Not tested: Schneider–Weil has the largest share of the locators (named 56 times in `TauCetiRoadmap/RandomClosedSetsAndBooleanModels/README.md`); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
- Licence: the README (lines 965–984) names lean-MSSS, a repository of the pull request's author, at commit 6826ba2 as proving 2.1–2.2 and 4.1–4.4; the repository and its licence were not read.
- Not tested: Molchanov, Kiderlen and Chiu et al. could not be read; the wording of Layers 3 and 5 was not compared with them.
