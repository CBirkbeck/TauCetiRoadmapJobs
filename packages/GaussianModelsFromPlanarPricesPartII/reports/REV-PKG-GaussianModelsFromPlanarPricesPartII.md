<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38356#issuecomment-7837860996 -->
Review (claude) of 6e54bc9

Verdict: needs_changes

**Source independence:** 19 passages compared with 1 source (AAC26, Lean code without docstrings, set beside the roadmap's prose), none shared; largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders: independent (Layers 1–11 draw on TF, GM, UL, PT+FE, GM, GM+PT+TF, GM+FE, FE, PV, CH+PV, UL+PV+GM+GGE, which is not a run of folders in order).

**Research link:** Layers 4–8 and 9–11 are the realisation of a flat and the prime functionals by which the Alpöge–Anonymous–Claude development (Alpöge, readable edition Sutherland, 2026) obtains a binary Gaussian model, the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository (opened at commit 91ea0fd), which carries the five headlines over ℚ. Field: mathematics. No source author matches the package's author. Lowest rung: Mathlib ultrafilters, Gaussian laws, Hahn–Banach.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary asserts the model clauses for all paths, but the layers prove them for nonnegative filtrations only, and the constructed map fails the unrestricted chain law.

   A reader of the Summary takes a binary model, and a realisation of a flat, to be a map from paths to L² filtrations "subject to renaming invariance, the Gaussian chain law, additivity and independence on disjoint coordinates" (first paragraph, line 3), and the headline *Realisation* says that the map "is renaming invariant, has the Gaussian chain law, sends sums on disjoint coordinates to box sums with independent steps" (line 8). Neither sentence restricts the paths. In the layers each clause is "asked for nonnegative filtrations only, and Θ is unconstrained on other paths" (5.2, line 373), 8.1 and 11.2 define realisations and binary models by those restricted clauses, and the only map whose existence 8.2 proves is the step map of 5.1(b), which is const_0 on every path that is not a nonnegative filtration. So the Summary describes a different object from the one 8.1 defines, and states a theorem that 8.2 does not prove.

   The instance on which the two differ: on I = {0} let x_t = ⊥ for t ≤ −1, x_t = π^I (agreement off I) for −1 < t ≤ 0 and x_t = ⊤ for t > 0. It satisfies (i)–(vii) of EntropyProfilesAndGaussianModels 4.1 (for −1 < t ≤ 0, x^I_t = π^I ⊔ π_I = ⊤ and ⊤ ⊓ π^I = π^I), its restricted levels are π_I up to time −1 and ⊤ after, so its quantile is −1 on (0, log 2] and ‖x‖² = log 2. It is not nonnegative, since x_0 ≠ ⊥. The chain law of EntropyProfilesAndGaussianModels 10.1 for the pair (x, x) asks rank (Θx)_0 = P(pZ ≥ 0) = 1/2 with p² = log 2; the map of 5.1(b) has Θx = const_0, whose step at level 0 has rank 1. The same map with the same x is a realisation in the sense of 8.1, so the readings give different objects.

   The smallest change: in the first paragraph write "subject, for nonnegative filtrations, to renaming invariance, …", and in the *Realisation* bullet "a map from paths of the binary alphabet to its L² filtrations that, on nonnegative filtrations, is renaming invariant, has the Gaussian chain law, …". With that wording the instance above is outside the clause and the bullet is what 8.1 and 8.2 state. The docstrings of `SatisfiesModelClauses` and `IsBinaryModel` already carry the restriction and need no change.

**Summary.** The package needs one change: the Summary states the model clauses, the Gaussian chain law among them, for all paths, while every layer states them for nonnegative filtrations only, and the map the roadmap constructs violates the unrestricted chain law at an explicit filtration. Everything else held: the 31 sections were recomputed, the 15 sampled locators were opened in the source, the Lean file elaborates with `sorry` as its only warning and none of its four theorems closes in one tactic. There are five small corrections and three format notes, none blocking.

Source independence: 19 passages compared with 1 source (AAC26, Lean code without docstrings, set beside the roadmap's prose), none shared; largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders: independent (Layers 1–11 draw on TF, GM, UL, PT+FE, GM, GM+PT+TF, GM+FE, FE, PV, CH+PV, UL+PV+GM+GGE, which is not a run of folders in order).

Research link: Layers 4–8 and 9–11 are the realisation of a flat and the prime functionals by which the Alpöge–Anonymous–Claude development (Alpöge, readable edition Sutherland, 2026) obtains a binary Gaussian model, the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository (opened at commit 91ea0fd), which carries the five headlines over ℚ. Field: mathematics. No source author matches the package's author. Lowest rung: Mathlib ultrafilters, Gaussian laws, Hahn–Banach.

## C01 — Positive homogeneity of the flat of a certificate comes from clauses (ii) and (iii) of the base's 6.2, not (i) and (ii).

In 11.1 (line 762) and in the route of 11.2 (line 797) the README says that F is positively homogeneous "by the clauses (i) and (ii) of base 6.2". In GaussianModelsFromPlanarPrices 6.2, (i) is that 𝒦 is closed, (ii) that every member of 𝒦 is positively homogeneous and (iii) that F ∈ 𝒦; the source takes it the same way (AAC26, UL/ExistsPrimeFunctionalsOfFlatRealization.lean line 35, the homogeneity field applied to the membership field). Write "(ii) and (iii)" in both places.

## C02 — The second file of the locator of 10.1 holds nothing of 10.1, and the two facts 10.1 proves are in neither file.

The locator of 10.1 (line 698) names CH/EquivPermRangeChainData.lean, which has the copy over a set of shifts and the two spreading conditions (lines 17–25 of its extraction), and PV/LogCard.lean with no description. That file holds the entry bound, the place estimates and the tile count used for 10.3 (its declarations at lines 18, 26, 32, 47, 56, 74 and 87) and neither copies nor spreading. "Every flat spreads at rate 0" and the monotonicity in the rate are in neither file. Drop PV/LogCard.lean from this locator (10.3 already cites it) and say that the two proved facts are this roadmap's, with the route given.

## C03 — `constFiltration` is declared in the Lean file and used by no statement in it.

The file keeps only the definitions its headline statements need, and every other declaration is used by a later one; `constFiltration` occurs once, at its own declaration. Delete it from `Suggested.lean` and from the list of restated definitions in the Conventions (line 32); const_0 stays in the README as the supplier's notion.

## C04 — The README and the Lean docstring point to a companion file of GaussianModelsFromPlanarPrices that does not exist.

The Conventions (line 32) and the module docstring (lines 46–47) say that "the companion file of GaussianModelsFromPlanarPrices records the same" lack for its 5.1 and 9.5. That roadmap is an accepted design with a README only; no commit of the board has a Lean file for it. Say instead that the grouping of legs at one point is that of SpectralPointsOfPlacedTensors 1.1 (which the docstring already names) and that neither library has it, and drop the reference to the file.

## C05 — In the route of 10.2 the "sum law" is the base's 2.3(f); 8.4(b) is the value of an equality tensor, and 2.3(f) is missing from the needs line.

The route of 10.2 (line 717) bounds the value of the integral approximation "through the sum law (base 8.4(b), 2.3(f))". Base 2.3(f) is the bound for ordinary sums; base 8.4(b) is Φ_F(Δ_V(M); y, 0, 0) = W(y)·log card M, which is used for the values of equality products, not for sums. The needs lines of 10.2 and 10.3 list 8.4(b) and not 2.3(f). Name each for what it gives and add base 2.3(f) to the two needs lines and to the Dependencies of Layer 10.

## N01 — Two docstrings of restated definitions keep the section numbers of the roadmap they come from.

`IsLabelIncreasing` is headed "README 1.1" and `IsTwoSidedFunctional` "README 7.1"; the module docstring says that section numbers refer to this README, where 1.1 is steps of a ray and 7.1 the layer-cake identity. Write "RealisationOfMatrixRankFunctionals 1.1" and "7.1", as the neighbouring docstrings do.

## N02 — Layer 9 uses the soft maximum without naming the library's carrier.

The quantity G·log Σ_j exp(·/G) of 9.1 is `TauCeti.softMaximum` at scale 1/G (`TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`). A line under "From Tau Ceti" would tell an implementer where its bounds are.

## N03 — The needs line of 8.2 omits 6.2, which step 4 of its route cites.

Step 4 takes a step-label enlargement out of a product enlargement "(6.2)"; the needs line lists 6.3 and 6.4 only. Add 6.2 there and in the Dependencies of Layer 8.

## Verified sound

**Elaboration.** `lake env lean` on `packages/GaussianModelsFromPlanarPricesPartII/Suggested.lean` at the pins: four warnings, each "declaration uses `sorry`" (the four theorems), no error. No `set_option`, no sorry'd data, no `lemma`, no import of a roadmap or another package. All 61 declarations were read against their README statements; no section binder is lost (every binder is in the signature).

**One-tactic probe, all four theorems.** On a copy with `first | rfl | (simp; done) | infer_instance | (exact?) | (aesop) | sorry`: the tail law and the existence of a binary model fall through to `sorry`, the two-step law and the sandwich theorem fail with unsolved goals. None is padding.

**Restated definitions.** A whitespace-normalised comparison of the 48 supplier definitions with the companion files at the open heads: all 48 have the same body as the file the README names (32 in EntropyProfilesAndGaussianModels, ContinuousRankLatticesAndFiltrations or RealisationOfMatrixRankFunctionals; 16 "formalised from prose" coincide with EntropyProfilesAndGaussianModelsPartII). `IsBinaryModel` has, field for field, the eight fields of that roadmap's `Alphabet.IsSeedModel` at the binary alphabet.

**Headline theorems.** Gaussian functionals: stated (`IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq`, `IsEuclideanGaussianFunctional.rel_inf_eq_of_isRayStep`). Sandwich theorem: stated (`exists_addMonoidHom_of_sandwich`). Binary models: existence stated (`exists_isBinaryModel`). Realisation (8.2), prime functionals of a realisation (11.1), product-formula inequality (10.3): named in the module docstring as not statable. The reasons hold at the pins: `TauCeti/LinearAlgebra/CoordTensor/` has `Basic.lean` and `BorderRank.lean` only, with no type classes of Kronecker powers, no grouping of legs and no uniform dyadic samples; a flat itself needs the grouping axiom of a tensor valuation.

**Adversarial table** (values computed here).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Summary, *Realisation* and first paragraph | x = ⊥, π^I, ⊤ with jumps at −1 and 0, I = {0} | ‖x‖² = log 2; chain law asks rank (Θx)_0 = 1/2; step map gives const_0, rank 1 | fails unrestricted | R01 |
| 1.1 steps of a ray | points, N = ∫∫ rank·e^(x−y); b > 0, b ≤ 0 | rel(Y_y, K) = e^(c−yb); inf 0 gives St = K; b ≤ 0 gives St = Y_0, size e^c | holds | none |
| 1.2(a), Checks | (ζ, d) = (0, 0), (ξ, c) = (0, 1); reversed | e^(1−0+0) = e; e^(0−1) = e^(−1); monotone in column height, antitone in row height as U, K monotone require | holds | none |
| 1.2(c) transposition | pair value, shift signs | N′((ζ,0),(ξ,0),(1)) = N((ξ,0),(ζ,0),(1)) = exp(‖ζ−ξ‖²/2); raising N′ columns by u lowers N rows by u: factor e^u | holds | none |
| 1.3(a), Lean tail law | ξ = 0; ‖ξ‖ = 1, b = 1; zero ring | St_b(0) = A (b ≤ 0) or B (b > 0): 1 or 0 = tail(0, b); tail(1, 1) = 0.1587 ≤ Chernoff e^(−1/2) = 0.6065; over the zero ring (1) = 0 forces N = 0 ≠ 1, no functional exists | holds | none |
| 1.3(b), Lean two-step law | orthonormal; η = −ξ; η = ξ; ξ = 0; p ↦ −p | 1/4; P(Z ≥ 0, −Z ≥ 0) = 0; 1/2; [a ≤ 0]·tail(‖η‖, b) on both sides; law unchanged under Z₁ ↦ −Z₁ | holds | none |
| 1.3(c) | ξ = 0; ‖ξ‖ = 1, β = β′ = 0 | exp(max(β, β′)); 1/2 + e^(1/2)·0.8413 = 1.887 > e^(1/2) = 1.6487 | holds | none |
| 2.1 | f = m·[β < c]; f = (m/2)·[β < 0] | V(a) = m·e^(ac), left side m·c for every L, integral m·c; V = m/2, left side −m·L·log 2 → −∞ and m − f not integrable | holds | none |
| 3.1 | q = max on ℕ²; q = min(n, 1) on ℕ | max(1+u₁, 1+u₂) = max(u) + 1, least c is 1; q(2) = 1 ≠ 2 | holds | none |
| 3.2, Lean sandwich | L empty; M = ℕ; ℕ² with q = max and averaging B; B generated by (1, 2) | Σw = 0, (H1) gives t ≤ 0 = empty sum; Δ = q forced both ways; Δ = (a₁+a₂)/2 unique, a ≤_(q,c) b gives a_i − b_i ≤ c; (H1) fails, 2 ≤ Δ(1) = 1 impossible | holds | none |
| 4.1 | points, trivial family, s = 1; constants c(σ) → ∞ | N((h′),(h),(1)) = e^(h−h′); e_1 = e^(c(σ)) unbounded, (ii) fails | holds | none |
| 4.2 | q = 1, ξ − ζ = 1; ζ = ξ | limit e^(1/2) = 1.6487 = 1.2(iii); value 1 | holds | none |
| 5.1 | x = F(π_({0})); x = zero | ‖x‖² = log 2: rank 1/2 at 0, P(Z ≥ 1) = 0.1587 at (log 2)^(1/2) = 0.8326; steps A, B: const_0 | holds | none |
| 5.2 (add), (normal) | criterion with Γ = ((α,0,α),(0,β,β),(α,β,α+β)); Θ = const_0 | ‖Θx ∗ Θx′‖² = α+β = ‖w‖², ⟨w,Θx⟩+⟨w,Θx′⟩ = α+β; const_0 ∗ const_0 = const_0 (computed from the sup-convolution), rank 1 ≠ 1/2 at the one-step path | holds | none |
| 6.4 | x, x′ one-step on {0}, {1}, a = b = 0 | (prod): 1/2·1/2 = 1/4; restricted levels π_({0}), π_({1}) incomparable, so no clash with the chain law, which gives 1/4 + arcsin(ρ)/(2π) > 1/4 for ρ > 0 | holds | none |
| 6.1 column layer cake | one row, a = c₀, v = (1), c ≥ 0; ι empty | rel(U(c₀,c)+U(c₀,0), K) = e^c = (e^c − 1)·1 + 1; card ρ | holds | none |
| 7.1 | s = Id(zero, (β)); ρ empty | ∫_(−∞)^β a·e^(aβ′) dβ′ = e^(aβ) = r(s; a); 0 = 0 | holds | none |
| 7.2 | Id(zero, (β)); T(x, x, 0) | L·(β/L) = β = icr; ∫(tail − [β<0]) = E(‖x‖Z) = 0 | holds | none |
| 7.3, 8.1 (link) | Id(zero, (β)), I = ∅; I = {0}, j = 1; ρ empty | Ψ = β = L·log e^(β/L); 2 samples, correction L·log 2; card ρ·(7.3 limit − L·log card ρ) is the left side of 7.2; both sides 0 | holds | none |
| 9.1, 9.2 | T = (n), one letter; (2) = (1) + (1); T = (1/ℓ); n = 12, 24, ℓ = 2 | bounds −v_ℓ(n) ≤ soft ≤ 0 − v_ℓ(n); G·log 2 > −1; smoothed = 1 > 0; −2, −3 | holds | none |
| 10.1 | one-leg tensor with q letters; one-point B | copy = equality tensor, value W(k)·log q, tensor value 0: rate log q exactly; W(k) = 0 | holds | none |
| 10.3 | T = (n), S ⊇ primes of n, j = 0; S empty | Σ v_ℓ(n)·log ℓ = log abs(n) = h; 0 ≤ h + j since e^h ≥ 1 | holds | none |
| 11.1, 11.2 | ((1 1), zero, zero, (0, 0)) and ((ℓ 1), zero, zero, (1, 0)) | icr = 0 and 1; star with sh = (1, 0), E = log ℓ forces Δ_ℓ = 0 on the second and Δ_ℓ′ = 1 for ℓ′ ≠ ℓ: consistent with (prime) and (le) | holds | none |
| 11.3, Lean existence | fields of `IsBinaryModel` against the source structure and the consumer's hypothesis | same data and clauses as AAC26 GM/BinaryGaussianModel.lean lines 54–67 (the Lean chain law asks more hypotheses, so it is implied) | holds | none |

**Sampled locators, opened in the source (15 of 15).** 1.1: GM/Step.lean lines 33–49 (step, two bounds), 60–77 (norm 0). 1.3: TF/GaussianRealReal.lean lines 29, 36, 48 (the three identities), TF/MeasureIdentity.lean lines 61–84 (moment generating function, identification), 42 (reflection), TF/TagMatrixIccData.lean lines 62–75. 3.1: UL/GrothendieckAddGroupAddSubmonoid.lean lines 18–32. 3.2: UL/AddSubmonoid.lean line 99 (same hypotheses and conclusion). 4.1: PT/ComapSubmodule.lean line 194 (statement), PT/ScalarColumnImage2.lean line 126 (shift law), PT/RecLoc.lean line 20 and PT/ExpIdentity.lean lines 167, 177 (the factors exp(π·ρ·log card/G)). 4.2: FE/TendstoBound.lean line 18. 5.1: GM/AevalIff.lean lines 82–88, GM/GramRead.lean line 54. 5.2: GM/GramRead.lean lines 57, 72, 77, GM/BinaryGaussianModel.lean lines 54–67. 6.4: GM/InfiniteExistsNotMemFinset.lean line 33, GM/AevalIff2.lean lines 22–35. 7.1: GM/Step.lean line 200. 7.2: GM/TendstoGtCard.lean line 34 (the source has no hypothesis on ρ; the README's "ρ nonempty" only avoids a junk value). 7.3: FE/Local.lean lines 24–46, FE/TagMove.lean line 75, FE/FlatEvaluationComparison.lean lines 125–152. 8.1: FE/Local.lean lines 48–67. 10.1: CH/EquivPermRangeChainData.lean lines 17–25 (C02 for the second file). 11.1: UL/ExistsPrimeFunctionalsOfFlatRealization.lean lines 20–36, PV/InlInrIdentity.lean line 143. Also opened: 8.2 (FE/MoveHcolsMatrix.lean line 21), 10.3 (PV/VleftIdentityLeRfl.lean line 53), 11.3 (GGE/Diophantine/BinaryGaussianModel.lean line 12), 1.4 and 6.1 (TF/BelowKillAckMembershipKillData.lean lines 20–35), 2.1 (GM/TendstoGtLog.lean lines 66, 90).

**Library declarations opened at the pin.** Mathlib: `Ultrafilter` (Order/Filter/Ultrafilter/Defs.lean), `Filter.hyperfilter`, `Nat.hyperfilter_le_atTop` (Order/Filter/Ultrafilter/Basic.lean), `Filter.curry` (Order/Filter/Defs.lean), `Filter.eventually_curry_iff`, `Filter.curry_le_prod` (Order/Filter/Curry.lean), `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.mgf_gaussianReal`, `ProbabilityTheory.multivariateGaussian`, `MeasureTheory.Measure.ext_of_complexMGF_eq`, `ProbabilityTheory.eqOn_complexMGF_of_mgf`, `ProbabilityTheory.measure_ge_le_exp_mul_mgf`, `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`, `Algebra.GrothendieckAddGroup` (additive form of `Algebra.GrothendieckGroup`), `exists_extension_of_le_sublinear`, `padicNorm`, `padicValRat`, `padicValRat.mul`, `Nat.Prime`, `Subadditive.lim`, `Matrix.kroneckerMap`, `EuclideanSpace`, `InnerProductSpace`, `Real.rpow`, `Matrix.fromBlocks`, `CompleteLattice`, `OrderIso`, `ProbabilityTheory.uniformOn`, `Real.negMulLog`: all present in the files the README names. Tau Ceti: `TauCeti.labelEntropy` (InformationTheory/LabelEntropy.lean), `TauCeti.CoordTensor` (LinearAlgebra/CoordTensor/Basic.lean). `curry_le_prod` reads curry ≤ product, so the curried filter is the finer one, as the Check of 8.1 says.

**Duplication.** No declaration of the Lean file has a same-name or same-statement match in the pinned libraries. The sandwich theorem: Tau Ceti uses `Algebra.GrothendieckAddGroup` only for K₀ and has no separation statement for subadditive functionals on monoids; in the open roadmaps and on main the words "sandwich theorem" occur for other theorems (ham sandwich, Lovász) only. The 16 notions "formalised from prose" coincide with EntropyProfilesAndGaussianModelsPartII, a later roadmap, which cannot be cited.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, ArithmeticTensorPrices; shared: the model clauses and binary models, also stated as seed models on the binary alphabet in EntropyProfilesAndGaussianModelsPartII 3.1, a roadmap later in the merge order; stated here, recorded as such in Scope, settled at the design stage and listed for the human reviewers; nothing else shared (RealisationOfMatrixRankFunctionals leaves Euclidean tag functionals, Gaussian charts and the reading off of filtrations to this roadmap).

**Supplier order.** Output of the dependency check: `depcheck: 42 roadmaps, 141 edges, 0 problem(s)`. No UPWARD or CYCLE line. No gap, no supplier addition (`additions.json` is empty). All suppliers are earlier in the merge order; EntropyProfilesAndGaussianModelsPartII, later, is named in Scope and Downstream consumers only and in no needs line.

**Cross-roadmap citations.** ContinuousRankLatticesAndFiltrations, its Part II, RealisationOfMatrixRankFunctionals and EntropyProfilesAndGaussianModels were read at their open heads; GaussianModelsFromPlanarPrices in its accepted design, the only text of it there is.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RealisationOfMatrixRankFunctionals 8.3 | yes | yes | over every commutative ring, complete strict measured system |
| 1.1 | ContinuousRankLatticesAndFiltrations 1.3, 10.1, 10.3, 12.3 | yes | yes | 12.3 asks rel(A, B) < ∞, which the route supplies |
| 1.2 | RealisationOfMatrixRankFunctionals 7.1, 7.2 (pull-backs), 7.6, 8.3 | yes | yes | 7.6 has N′ and its shift law with the same signs |
| 1.3 | RealisationOfMatrixRankFunctionals 8.2, 8.3 | yes | yes | first Check of 8.2 is the one-coordinate formula |
| 1.3 | ContinuousRankLatticesAndFiltrations 1.3, 4.1, 4.2, 10.3, 12.3 | yes | yes | |
| 1.3 | EntropyProfilesAndGaussianModels 10.1 | yes | yes | γ_(p,q,r) |
| 1.4 | RealisationOfMatrixRankFunctionals 8.3 | yes | yes | |
| 4.1 | GaussianModelsFromPlanarPrices 3.4, 7.4, 8.1–8.6 | yes (design) | yes | 8.5(a) asks W(y) ≤ G, met at G = s + 4ρ |
| 4.1 | RealisationOfMatrixRankFunctionals 7.1, 7.2, 7.4, 7.6 | yes | yes | entry bound and ultralimits |
| 4.2 | GaussianModelsFromPlanarPrices 8.2, 8.3, 8.6(a), 9.5 | yes (design) | yes | 9.5 for all ξ, ζ ∈ ℝ^q and every flat over K |
| 4.3 | GaussianModelsFromPlanarPrices 7.4(a), 8.1, 8.5(b), 9.1–9.4 | yes (design) | yes | no sample for j < card I (9.1) |
| 4.3 | RealisationOfMatrixRankFunctionals 7.4 | yes | yes | |
| 4.3 | EntropyProfilesAndGaussianModels 4.3 | yes | yes | supports of filtrations |
| 4.4 | GaussianModelsFromPlanarPrices 7.4(a), 8.1, 8.2, 8.5(b), 9.1–9.5 | yes (design) | yes | |
| 4.4 | EntropyProfilesAndGaussianModels 1.3, 2.1, 4.4, 5.3–5.6 | yes | yes | Gram formula 5.6 with gaps e_i > 0 |
| 5.1 | RealisationOfMatrixRankFunctionals 4.1, 4.2 | yes | yes | read preserves rel, sums, meets on the interval |
| 5.1 | ContinuousRankLatticesAndFiltrations 1.3, 3.1, 10.3, 12.3 | yes | yes | conditions (1)–(6) of 3.1 |
| 5.1 | EntropyProfilesAndGaussianModels 4.3, 5.4, 5.5 | yes | yes | ‖x‖ = 0 iff x = zero |
| 5.2 | RealisationOfMatrixRankFunctionals 1.3, 2.3, 3.1, 4.2, 8.3 | yes | yes | |
| 5.2 | ContinuousRankLatticesAndFiltrations 4.2, 10.1, 13.3 | yes | yes | |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII 4.2(f), 7.2 | yes | yes | criterion and x ⊞ y = x ∗ y |
| 5.2 | EntropyProfilesAndGaussianModels 10.1, 10.2 | yes | yes | |
| 6.1 | RealisationOfMatrixRankFunctionals 7.1, 7.6 | yes | yes | |
| 6.1 | EntropyProfilesAndGaussianModels 4.1, 5.4 | yes | yes | |
| 6.3 | GaussianModelsFromPlanarPrices 3.3, 8.1–8.6, 9.2–9.5 | yes (design) | yes | mirror flat, 8.6(b) for homogeneity |
| 6.4 | RealisationOfMatrixRankFunctionals 4.2, 8.3 | yes | yes | |
| 6.4 | ContinuousRankLatticesAndFiltrations 9.2, 9.4, 13.3 | yes | yes | 13.3(a): W = 0 or mass 1, the Check's "mass 0 or 1" |
| 7.1 | RealisationOfMatrixRankFunctionals 1.3, 4.2, 8.3 | yes | yes | |
| 7.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank(W^ι) = card ι·mass, modularity |
| 7.1 | EntropyProfilesAndGaussianModels 8.1, 9.1, 9.2 | yes | yes | |
| 7.2 | EntropyProfilesAndGaussianModels 9.1, 9.2 | yes | yes | unit columns give an L² filtration of total rank card ρ |
| 7.2 | ContinuousRankLatticesAndFiltrations 3.1, 10.2 | yes | yes | |
| 7.3 | GaussianModelsFromPlanarPrices 7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1, 9.2 | yes (design) | yes | |
| 8.1 | GaussianModelsFromPlanarPrices 7.1, 7.2, 9.1, 9.2 | yes (design) | yes | |
| 8.1 | EntropyProfilesAndGaussianModels 8.1, 9.1 | yes | yes | icr = 0 for ρ empty |
| 8.2 | RealisationOfMatrixRankFunctionals 8.3 | yes | yes | |
| 9.1, 9.2 | GaussianModelsFromPlanarPrices 1.1, 2.1 | yes (design) | yes | (mono), (mul), (const), val(c·T) = val(T) |
| 9.3 | GaussianModelsFromPlanarPrices 2.3, 7.1 | yes (design) | yes | six laws of a leg valuation |
| 10.1 | GaussianModelsFromPlanarPrices 1.1, 2.1, 3.1, 4.2, 4.3 | yes (design) | yes | |
| 10.2, 10.3 | GaussianModelsFromPlanarPrices 3.1, 3.2, 4.3, 6.1–6.3, 8.4(b) | yes (design) | yes | C05 for 2.3(f) |
| 11.1 | GaussianModelsFromPlanarPrices 4.3, 6.2, 7.1, 7.2 | yes (design) | yes | C01 for the clause numbers |
| 11.1 | EntropyProfilesAndGaussianModels 8.2–8.4, 9.6, 10.3 | yes | yes | |
| 11.2 | GaussianModelsFromPlanarPrices 6.2 | yes (design) | yes | |
| 11.2 | EntropyProfilesAndGaussianModels 8.1, 8.4, 9.1 | yes | yes | axioms at primes only |
| 11.3 | GaussianModelsFromPlanarPrices 6.5 | yes (design) | yes | existence of a certificate |

**Completeness.** Every layer has its Dependencies and every section with a theorem its hypotheses, a locator and a needs line. The list of complete routes in the Conventions agrees with the routes (the 13 named carry no "outlined" step; the other 15 routes each name one). All 64 Checks were evaluated; each is true and each tells the object from a named wrong variant or a degenerate case. The organisation is the roadmap's own: no layer is named after a file or folder of the source. No process words, pull-request numbers or machine paths in the three text files. The manifest records the one cited work.

Downstream use: "a binary model exists" (11.3; README Downstream consumers), 9 clauses: mass-one system over ℚ → ContinuousRankLatticesAndFiltrations 10.1, 10.2; paths on the binary alphabet → EntropyProfilesAndGaussianModels 1.1, 4.1; L² filtrations → ContinuousRankLatticesAndFiltrations 3.1; column functionals → EntropyProfilesAndGaussianModels 8.1; (move) → 5.2 with RealisationOfMatrixRankFunctionals 1.3 and EntropyProfilesAndGaussianModels 2.1; (normal) → EntropyProfilesAndGaussianModels 10.1; (add) → ContinuousRankLatticesAndFiltrations 7.1; (prod) → ContinuousRankLatticesAndFiltrations 13.3; (prime defect) → EntropyProfilesAndGaussianModels 8.4 with its 9.1. In Lean: `exists_isBinaryModel`, whose conclusion has the fields of the consumer's hypothesis `Alphabet.binary.IsSeedModel` one for one, with the module and the lattice in `Type`, which that hypothesis admits.

Downstream use: "every positively homogeneous flat over ℚ has a realisation" (8.2; Summary), 6 clauses: flat, positive homogeneity → GaussianModelsFromPlanarPrices 3.1; the four model clauses → 5.2; (link) → 8.1 with 7.3 and the base's 7.2, 9.1, 9.2. Not in Lean, for the reason the docstring gives, which holds at the pins. The clause "for nonnegative filtrations" is the subject of R01.

## Not verifiable

- GaussianModelsFromPlanarPrices has no package and no pull request: its sections were read in its accepted design (`packages/GaussianModelsFromPlanarPrices/design/README.md`), and a later text of it may renumber them.
- The outlined route steps that the README attributes to the source (the measure identities of 1.3, the finite-stage inequalities of 4.1, the tilted families of 6.3, the label lemmas of 6.4, the key lemma of 10.3, the finite-test functionals of 11.1) were checked as statements of the source files, not re-derived; the source is a Lean development, so its statements are machine-checked over ℚ.
- The statements over every commutative ring (Layers 1 and 5, 6.1, 6.2, 6.4, 7.1, 7.2) and over every field (Layer 4) are the roadmap's own extensions of statements the source has over ℚ. I checked that the suppliers state what they use over a commutative ring and that the zero ring admits no Euclidean Gaussian functional; I did not re-derive the outlined steps at that generality.

## Source issues

- none

## For the human reviewers

- Ownership: 5.2 and 11.2 state the clauses and binary models that EntropyProfilesAndGaussianModelsPartII 3.1, an open roadmap later in the merge order, also states; its Downstream consumers say this roadmap "is planned to use the definition of a binary model (3.1)".
- Not tested against a package: the base roadmap GaussianModelsFromPlanarPrices exists only as an accepted design; every "base k.l" citation rests on `packages/GaussianModelsFromPlanarPrices/design/README.md`.
- Licence: `exists_addMonoidHom_of_sandwich` follows AAC26 UL/AddSubmonoid.lean line 99 hypothesis by hypothesis with the same binder names, and `gaussianTail` has the body of the definition at TF/GaussianRealReal.lean line 23; three short lines coincide. AAC26 is Apache-2.0; the manifest says no line is reused.
- Scope: the tail and two-step laws are stated in Lean over every commutative ring; AAC26 carries them over ℚ (TF/GaussianRealReal.lean). The extension is the roadmap's own and no refereed source states it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6e54bc90d6a39f8bea39b0a42e2f27a25eda0676", "job": "REV-PKG-GaussianModelsFromPlanarPricesPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
