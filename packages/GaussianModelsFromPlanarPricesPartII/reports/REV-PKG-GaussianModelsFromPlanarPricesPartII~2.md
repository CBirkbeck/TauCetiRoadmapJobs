<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38356#issuecomment-7839659242 -->
Review (claude) of 5086e02

Verdict: needs_changes

**Source independence:** 24 passages compared with 1 source (AAC26, Lean code set beside the roadmap's prose), none shared; largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders: independent (Layers 1–11 draw on GM+TF, GM, UL, PT+FE, GM, GM+TF+PT+CH, GM+FE, FE, PV, CH+PV, UL+PV+GM+GGE, which is not a run of folders in order).

**Research link:** Layers 4–8 and 9–11 are the realisation of a flat and the prime functionals by which the Alpöge–Anonymous–Claude development (Alpöge, readable edition Sutherland, 2026) obtains a binary Gaussian model, the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository (opened at commit 91ea0fd), which carries the five headlines over ℚ. Field: mathematics. No source author matches the package's author. Lowest rung: Mathlib ultrafilters, Gaussian laws, Hahn–Banach.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The laws that 9.1 states for the smoothed value need the hypothesis of 9.2: without it the infimum defining smoothed_ℓ(T) can be −∞.

   An implementer who formalises 9.1 as written, with a real-valued infimum, is asked to prove statements that are false, and a reader is told that the smoothed value is a real number for every tensor valuation and every G > 0. Layer 9 opens with a tensor valuation val, a prime ℓ and G > 0 and nothing else; 9.1 defines smoothed_ℓ(T) as an infimum over equality products and then states "the same holds for reg_ℓ and smoothed_ℓ" in (a), and the smoothed clauses of (c) and (d). The Conventions say that infima "are asserted to exist under the hypotheses stated" and that no statement depends on junk values. Only 9.2 adds the hypothesis val(Z; y) ≤ reg_ℓ(Z) for every equality product Z, and proves finiteness from it.

   The instance: let val be a flat, V two legs at two points at distance 1, so δ(y) = W(y) = 1 (the first Check of 9.3), and G = 1/2. Take T the tensor 1 and Z_M = Δ_V(M). Writing Z_M as the sum of its M entries, each a restriction of the tensor 1 and so of value 0, with exponents m_j = 0, gives soft_ℓ(Z_M) ≤ G·log M = (log M)/2, hence reg_ℓ(T ⊗ Z_M) − val(Z_M; y) ≤ (log M)/2 − log M = −(log M)/2 (the value log M is base 2.3(b)). So the set whose infimum is smoothed_ℓ(T) is unbounded below. With the infimum read as a real number (a junk value 0), (a) at c = ℓ says 0 = 0 − 1. The source agrees that the hypothesis is needed: it proves the scalar, restriction and product laws of the smoothed value only after assuming it (AAC26, PV/VleftIdentityLeRfl2.lean, the hypothesis introduced at lines 136–137, the laws at lines 162, 171 and 175), while PV/SInfIntegral.lean, the locator of 9.1, holds the definitions only. The laws for soft_ℓ and reg_ℓ are unaffected: 9.1(b) bounds both below by −ν_ℓ(T) with no hypothesis.

   The smallest change: in 9.1, say at the definition that the infimum is finite under the hypothesis of 9.2 (9.2(a)) and can be −∞ without it, and state the smoothed clauses of (a), (c) and (d) "when val(Z; y) ≤ reg_ℓ(Z) for every equality product Z on V" (or move those three clauses into 9.2). Nothing downstream changes: 9.2(a) uses 9.1(a), (c) for reg_ℓ only, and 9.2(c), 9.3, 10.3 and 11.1 already carry the hypothesis, through 10.2 where G ≥ W(y). With the hypothesis the instance above is excluded, since there val(Z_M; y) = log M exceeds reg_ℓ(Z_M) ≤ (log M)/2; it would make a good negative-control Check of 9.1 or 9.2.

**Summary.** The package needs one change: 9.1 states the scalar, restriction and product laws for the smoothed value under the standing hypotheses of Layer 9 alone, where the infimum that defines it need not exist; the source proves these laws only under the hypothesis that 9.2 adds, and an explicit flat at G = 1/2 has smoothed value −∞. All nine remarks of round 1 are repaired, the 15 sampled locators agree with the source, the Lean file elaborates with `sorry` as its only warning and none of its four theorems closes in one tactic. There are no small corrections and two format notes.

Source independence: 24 passages compared with 1 source (AAC26, Lean code set beside the roadmap's prose), none shared; largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders: independent (Layers 1–11 draw on GM+TF, GM, UL, PT+FE, GM, GM+TF+PT+CH, GM+FE, FE, PV, CH+PV, UL+PV+GM+GGE, which is not a run of folders in order).

Research link: Layers 4–8 and 9–11 are the realisation of a flat and the prime functionals by which the Alpöge–Anonymous–Claude development (Alpöge, readable edition Sutherland, 2026) obtains a binary Gaussian model, the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository (opened at commit 91ea0fd), which carries the five headlines over ℚ. Field: mathematics. No source author matches the package's author. Lowest rung: Mathlib ultrafilters, Gaussian laws, Hahn–Banach.

## The remarks of round 1, one by one

- **F01 (the Summary stated the model clauses for all paths): repaired.** The first paragraph now reads "subject, on nonnegative filtrations, to renaming invariance, the Gaussian chain law, additivity and independence on disjoint coordinates, and the prime-defect axioms", and the *Realisation* bullet "a map from paths of the binary alphabet to its L² filtrations that, on nonnegative filtrations, is renaming invariant, has the Gaussian chain law, …". The path of round 1 (jumps at −1 and 0, norm² log 2, not nonnegative) is now outside the clause. No other list of the clauses in the README or the Lean docstrings lacks the restriction.
- **C01 (clauses of base 6.2): repaired.** 11.1 reads "F is positively homogeneous by the clauses (ii) and (iii) of base 6.2" and the route of 11.2 "(base 6.2, (ii) and (iii))". In the base, (ii) is homogeneity of the members of 𝒦 and (iii) is F ∈ 𝒦; the source applies the homogeneity field to the membership field (AAC26, UL/ExistsPrimeFunctionalsOfFlatRealization.lean line 35).
- **C02 (locator of 10.1): repaired.** The locator is now "CH/EquivPermRangeChainData.lean (the copy over a set of shifts and the spreading condition). The two facts proved here, spreading at rate 0 and the monotonicity in the rate, are this roadmap's, by the route below." That file has the copy at line 17 and the two spreading conditions at lines 20 and 24.
- **C03 (`constFiltration` unused): repaired.** The declaration is gone from the Lean file, from the list in the Conventions and from the module docstring; every remaining definition is used by a later declaration.
- **C04 (pointer to a file that does not exist): repaired.** The Conventions end "which needs the grouping of legs at one point (SpectralPointsOfPlacedTensors 1.1), and neither library has it", and the docstring no longer names a companion file of GaussianModelsFromPlanarPrices. The companion files that are still named (ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals, EntropyProfilesAndGaussianModels and its Part II) exist at their open heads.
- **C05 (the sum law in 10.2): repaired.** The route reads "bounded through the ordinary-sum law (base 2.3(f)), the values of the equality tensors being those of base 8.4(b)"; base 2.3(f) is in the needs lines of 10.2 and 10.3 and in the Dependencies of Layer 10.
- **N01, N02, N03: repaired.** The two docstrings open "RealisationOfMatrixRankFunctionals 1.1" and "RealisationOfMatrixRankFunctionals 7.1"; 9.1 names `TauCeti.softMaximum` and the contracts list it with `TauCeti.sup'_le_softMaximum`; the needs line of 8.2 has 6.2.

The repaired patterns were looked for in the rest of the package: no further unrestricted list of clauses, no further pointer to a missing file, no further unused declaration, no further locator file without content for its section among the sampled ones.

## N01 — The route of 9.1(d) gives the product law for soft_ℓ and smoothed_ℓ, not for reg_ℓ.

The law reg_ℓ(S ⊗ T) ≤ reg_ℓ(S) + reg_ℓ(T) is true, but an infimum of sums is not the sum of the infima: it needs that soft_ℓ(S^⊗n)/n converges to its infimum, by subadditivity (Mathlib `Subadditive.lim`, which 9.3 cites). A clause in the route, and the name in the needs line of 9.1, would make the route complete as the Conventions say it is.

## N02 — Two lines of `Suggested.lean` are longer than 100 columns.

The binder lines of the two theorems of Layer 1 (lines 624 and 642, of 101 and 103 columns).

## Verified sound

**Elaboration.** `lake env lean` on `packages/GaussianModelsFromPlanarPricesPartII/Suggested.lean` at the pins: four warnings, each "declaration uses `sorry`" (lines 618, 636, 669, 736), no error. No `set_option`, no sorry'd data, no `lemma`, no `#eval`, no import of a roadmap or another package. The 60 declarations were read against their README statements; every hypothesis is a binder of its own declaration (the file has no `variable`), so none is lost.

**One-tactic probe, all four theorems.** On a copy, each `sorry` replaced in turn by `rfl`, `simp`, `infer_instance`, `exact?`, `aesop` and `trivial`: every attempt fails on every theorem. None is padding.

**Restated definitions.** Each of the 48 supplier definitions, with comments removed and whitespace normalised, occurs verbatim in the companion file the README names, at today's open heads: 32 in ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals or EntropyProfilesAndGaussianModels, and the 16 "formalised from prose" in EntropyProfilesAndGaussianModelsPartII. The 12 own declarations occur in none of them.

**Headline theorems.** Gaussian functionals: stated (`IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq`, `IsEuclideanGaussianFunctional.rel_inf_eq_of_isRayStep`). Sandwich theorem: stated (`exists_addMonoidHom_of_sandwich`). Binary models: the existence stated (`exists_isBinaryModel`). Realisation (8.2), the binary model of a certificate (11.1, 11.2) and the product-formula inequality (10.3): named in the module docstring as not statable, and the reasons hold at the pins (`TauCeti/LinearAlgebra/CoordTensor/` has `Basic.lean` and `BorderRank.lean` only: no type classes of Kronecker powers, no grouping of legs, no uniform dyadic samples). Every backticked name the README gives as this roadmap's is declared in the Lean file.

**Adversarial table** (values computed in this round; for the sections not listed, the rows of round 1 carry computed values and their text is unchanged).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 9.1 smoothed clauses of (a), (c), (d) | flat, two points at distance 1, G = 1/2, T = 1, Z = Δ_V(M) | soft ≤ (log M)/2, val(Z) = log M; difference ≤ −(log M)/2 → −∞ | infimum does not exist | R01 |
| 9.1(a), (b) for soft, reg | T = (n) on one leg; 2 = 1 + 1 at ℓ = 2 | −v_ℓ(n) ≤ soft ≤ 0 − v_ℓ(n); G·log 2 > −1 | holds | none |
| 9.1(d) for reg | a_n = soft(S^⊗n), b_n likewise | inf (a_n + b_n)/n = lim a_n/n + lim b_n/n by subadditivity | holds | N01 |
| 9.2 | T = (12), (24), ℓ = 2; T = (1/ℓ) | −2, −3 = −2 − 1; smoothed = 1 > 0 = val | holds | none |
| 9.3 | two points at distance 1; one point, T = (n) | δ = W = 1 so G ≥ 1; both sides −v_ℓ(n) | holds | none |
| 10.1 | one-leg all-ones vector with q letters; one-point B | copy = Δ(q) of value W(k)·log q, tensor value 0: rate log q exactly; W(k) = 0 | holds | none |
| 10.2 | Z = Δ_V(2) at distance 1, G ≥ 1 and G < 1 | one term: log 2; two terms: G·log 2 ≥ log 2 iff G ≥ 1 = W(y) | holds, and W(y) ≤ G is needed | none |
| 10.3, Summary bullet | T = (n), j = 0, S ⊇ primes of n; T = n·(all-ones q-vector), A all letters | Σ v_ℓ(n)·log ℓ = log abs(n) = h; rate log q − 0 holds, slices have norm abs(n), same bound | holds, sharp | none |
| 1.1 | points, b > 0 and b ≤ 0 | rel(Y_y, K) = e^(c − y·b): infimum 0, St = K; St = Y_0 of size e^c | holds | none |
| 1.3, Lean tail and two-step laws | ‖ξ‖ = 1, b = 1; η = ξ, −ξ, orthogonal; ξ = 0; β = β′ = 0 | 0.1587 ≤ e^(−1/2) = 0.6065; 1/2, 0, 1/4; [a ≤ 0]·tail(‖η‖, b); 1/2 + 1.6487·0.8413 = 1.887 | holds | none |
| 1.4 | Γ = 0; one ray; mass at height c | e^c for b ≤ 0, 0 after; (b) at c = 0 is 1.3(a); total mass e^(c + y²Γ/2) at y = 0 is e^c | holds | none |
| 2.1 | f = m·[β < c]; f = (m/2)·[β < 0] | V(a) = m·e^(ac), left side m·c = integral; left side −m·L·log 2 → −∞ | holds | none |
| 3.2, Lean sandwich | ℕ with q linear; ℕ² with max and the averaging B; B generated by (1, 2); L empty; M = ℤ with abs | Δ = q forced; Δ = (a₁ + a₂)/2 unique; 2 ≤ 1 impossible; t ≤ 0 = empty sum; (H1), (H2) contradict each other, vacuous | holds | none |
| 4.3 | zero path; heights | value 1; e^(c − d) | holds | none |
| 4.4 | pair value at x = x′ one-step; expansion of the exact value | exp(log 2/2) = 1.414; (Δ²·w_j²/4)·log n_r ≈ Δ²·e_r/2 since w_j² = 2/2^j | holds | none |
| 5.1 | x one-step; x = zero | rank 1/2 at 0, 0.1587 at 0.833; const_0 | holds | none |
| 5.2, Lean (add), (prod) | x′ = zero; one-step paths on {0}, {1}; ι empty; S = T = W¹ | supConv(Θx, const_0)_c = meet of (Θx)_(c′), c′ < c, = (Θx)_c; N(0, log 2) twice gives N(0, 2·log 2) = norm² of the sum; 0 = 0; 1 = 1·1 | holds | none |
| 6.1 | a = c₀, v = (1), c ≥ 0; step label of rank t; ι empty | e^c = (e^c − 1)·1 + 1; e^c·t + (1 − t) = (e^c − 1)·t + 1; card ρ | holds | none |
| 6.2, 6.3 | I′ = ∅; 1 × 1 matrices; the count at ‖x‖ = 1, b = 0, Ξ = 4 | r″ = r(x + zero) = r(x); 1·1; ⌊e⁸/4⌋ = ⌊745.24⌋ = 745 | holds | none |
| 7.1 | one column, shift β_i | r = e^(aβ_i)·e^(a²‖x‖²/2) = ∫ a·e^(aβ)·P(‖x‖Z + β_i ≥ β) dβ | holds | none |
| 7.2, 7.3, 8.1 (link) | Id(zero, (β)); T(x, x, 0); I = {0}, j = 1 | β on both sides; E(‖x‖Z) = 0; 2 samples, correction L·log 2; card ρ·(7.3 limit − L·log card ρ) is the left side of 7.2 | holds | none |
| 8.2 | the ε/2 argument against the curried filter | for all L ≥ L₀, for hyperfilter-many j: within ε | holds | none |
| 11.1, 11.2 | ((1 1), zero, zero, (0, 0)) and ((ℓ 1), zero, zero, (1, 0)) | icr = 0 and 1, so Δ_ℓ = icr fails (prime) | holds | none |
| 11.3, Lean existence | fields of `IsBinaryModel` against the source structure | same data and clauses as AAC26 GM/BinaryGaussianModel.lean lines 54–67; the Lean chain law has the extra hypothesis "filtrations on I", so it is implied | holds | none |

**Sampled locators, opened in the source (15 of 15).** 1.1: GM/Step.lean lines 41–48 (the step is the greatest lower bound, lies above K and below every member), TF/GaussianRealReal.lean line 29. 2.1: GM/TendstoGtLog.lean line 105 (same hypotheses; the source also allows m = 0). 4.1: PT/ComapSubmodule.lean line 194 (ultrafilter, s > 0, vanishing leg norms, bounded pair values). 4.3: FE/TagKroneckerMap.lean lines 97–101 (the limit for each I), 121 (comparison of I and J) and 165 (all I). 5.1: GM/AevalIff.lean lines 85–88. 6.1: GM/AevalIff.lean lines 36–61 (agree, source, target, the two layer cakes, read against the README clause by clause), TF/BelowKillAckMembershipKillData.lean lines 27–35. 6.3: PT/HFExistsFlat.lean line 18 (positively homogeneous flat, limit functional with (D), disjoint I, I′). 7.2: GM/TendstoGtCard.lean line 34 (no hypothesis on the row set; the README's "ρ nonempty" only avoids a junk value). 7.3: FE/Local.lean lines 24–46, FE/TagMove.lean line 75 (homogeneity, nonempty rows, L > 0). 9.1: PV/SInfIntegral.lean lines 16–34. 9.2: PV/VleftIdentityLeRfl2.lean lines 139, 156, 162. 9.3: PV/VleftIdentityLeRfl2.lean lines 213, 233, 246–257 (w = G, w_S = δ(y|_S), the sum constant G·log card ι). 10.3: PV/VleftIdentityLeRfl.lean line 53 (hypothesis for hypothesis), CH/EquivPermRangeChainData.lean lines 17–25. 11.2: GM/BinaryGaussianModel.lean lines 54–67, UL/ExistsPrimeFunctionalsOfFlatRealization.lean lines 20–36. 11.3: GGE/Diophantine/BinaryGaussianModel.lean line 12. Also opened: 3.2 (UL/AddSubmonoid.lean line 99), 4.4 and 6.2 (GM/AevalIff.lean lines 23–34 and 63–80), 8.1 (FE/Local.lean lines 48–67), 10.2 (PV/VleftIdentityLeRfl.lean line 38), 1.3 (TF/GaussianRealReal.lean lines 29, 36, 48).

**Library declarations opened at the pin.** Mathlib: `Ultrafilter` (Order/Filter/Ultrafilter/Defs.lean); `Filter.hyperfilter`, `Nat.hyperfilter_le_atTop` (Order/Filter/Ultrafilter/Basic.lean); `Filter.curry` (Order/Filter/Defs.lean); `Filter.eventually_curry_iff`, `Filter.curry_le_prod` (Order/Filter/Curry.lean); `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.mgf_gaussianReal` (Probability/Distributions/Gaussian/Real.lean); `ProbabilityTheory.multivariateGaussian`; `MeasureTheory.Measure.ext_of_complexMGF_eq`, `ProbabilityTheory.eqOn_complexMGF_of_mgf`; `ProbabilityTheory.measure_ge_le_exp_mul_mgf` (Probability/Moments/Basic.lean, for a finite measure and t ≥ 0); `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`; `Algebra.GrothendieckAddGroup` (the additive form of `Algebra.GrothendieckGroup`); `exists_extension_of_le_sublinear` (Analysis/Convex/Cone/Extension.lean); `padicNorm`, `padicValRat`, `padicValRat.mul`; `Subadditive.lim`; `Matrix.kroneckerMap`, `EuclideanSpace`, `InnerProductSpace`, `Real.rpow`, `Matrix.fromBlocks`, `CompleteLattice`, `OrderIso`, `ProbabilityTheory.uniformOn`, `Real.negMulLog`, `Nat.Prime`: all present in the files the README names. Tau Ceti: `TauCeti.labelEntropy` (InformationTheory/LabelEntropy.lean); `TauCeti.softMaximum` and `TauCeti.sup'_le_softMaximum` (Analysis/SpecialFunctions/Log/SoftMaximum.lean: log of the exponential sum divided by the scale, so G·log Σ exp(x_j/G) at scale 1/G; the lower bound asks a nonempty index and a positive scale, both met in 9.1(b)).

**Duplication.** No declaration of the Lean file has a same-name or same-statement match in the pinned libraries. The soft maximum is cited, not restated. The sandwich theorem is in neither library (Tau Ceti uses the Grothendieck group for K₀ only). The model clauses and binary models are also stated in EntropyProfilesAndGaussianModelsPartII 3.1, which comes after this roadmap in the merge order and says that this roadmap "is planned to use the definition of a binary model (3.1), and to construct one"; this roadmap cannot cite a later roadmap, states the notion itself and records the second statement in its Scope. The point was answered at the design stage as not actionable in this package and that answer still holds (a citation would now point upward); it is listed for the human reviewers.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, ArithmeticTensorPrices; shared: the model clauses and binary models, stated here (5.2, 11.2) and as seed models on the binary alphabet in EntropyProfilesAndGaussianModelsPartII 3.1, a later roadmap, so the earlier statement is this one; nothing else shared.

**Supplier order.** Output of the dependency check: `depcheck: 42 roadmaps, 142 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line. No gap and no supplier addition (`additions.json` is empty). Every supplier is earlier in the merge order; EntropyProfilesAndGaussianModelsPartII and the three consumers are named in Scope and Downstream consumers only.

**Cross-roadmap citations of the sections the repairs changed.** "Base" is GaussianModelsFromPlanarPrices, read in its accepted design, the only text of it there is; the others at the heads of their open pull requests. Every other section number the README cites exists in its supplier at today's head (all headings listed and compared).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (Formal statements) | SpectralPointsOfPlacedTensors 1.1 | yes | yes | the grouped tensor σ_*T along a map of party types |
| 8.2 | RealisationOfMatrixRankFunctionals 8.3 | yes | yes | realisation for arbitrary labels over R, here ℚ |
| 9.1 | base 1.1, 2.1 | yes | yes | Δ_S(M) with Δ_∅(M) the tensor 1; (mono), (mul), (const) |
| 10.1 | base 1.1, 2.1, 3.1, 4.2, 4.3 | yes | yes | translation invariance; F(Δ_V(M); y) = W(y)·log card M |
| 10.2, 10.3 | base 2.3(f) | yes | yes | ordinary sums of one format, at temperature δ(y) |
| 10.2, 10.3 | base 3.1, 3.2, 4.3, 6.1–6.3, 8.4(b) | yes | yes | compactness, S-adic approximations, near-minimality 6.3(a), (b), the Liouville clause (v) |
| 11.1 | base 4.3, 6.2, 7.1, 7.2 | yes | yes | (ii), (iii) give homogeneity of F |
| 11.1 | EntropyProfilesAndGaussianModels 8.2–8.4, 9.6, 10.3 | yes | yes | PD(Q, J, Δ) with (prime), (le), (star) |
| 11.2 | base 6.2 | yes | yes | |
| 11.2 | EntropyProfilesAndGaussianModels 8.1, 8.4, 9.1 | yes | yes | axioms at primes only |

**Completeness.** Every layer has its Dependencies and every section with a theorem its hypotheses, a locator and a needs line. The Checks of the sampled sections and of the sections in the table were recomputed and are true; each tells the object from a named wrong variant or a degenerate case. No layer is named after a file or folder of the source. No process words, pull-request numbers or machine paths in the README, the Lean file or the manifest. The manifest records the one cited work.

Downstream use: "a binary model exists" (11.3; Downstream consumers), 9 clauses: mass-one system over ℚ → ContinuousRankLatticesAndFiltrations 10.1, 10.2; paths on the binary alphabet → EntropyProfilesAndGaussianModels 1.1, 4.1; L² filtrations → ContinuousRankLatticesAndFiltrations 3.1; column functionals → EntropyProfilesAndGaussianModels 8.1; (move) → 5.2 with RealisationOfMatrixRankFunctionals 1.3 and EntropyProfilesAndGaussianModels 2.1; (normal) → EntropyProfilesAndGaussianModels 10.1; (add) → ContinuousRankLatticesAndFiltrations 7.1; (prod) → ContinuousRankLatticesAndFiltrations 13.3; (prime defect) → EntropyProfilesAndGaussianModels 8.4 with its 9.1. In Lean: `exists_isBinaryModel`, which elaborates with the module and the lattice in `Type`.

Downstream use: "every positively homogeneous flat over ℚ has a realisation" (8.2; Summary), 6 clauses: flat, positive homogeneity → base 3.1; the four model clauses on nonnegative filtrations → 5.2; (link) → 8.1 with 7.3 and base 7.2, 9.1, 9.2. Not in Lean, for the reason the docstring gives, which holds at the pins.

## Not verifiable

- AAC26, PT/CardElim.lean, one of the ten files in the locator of 6.3: the raw host returned a file the sources service did not recognise as text. The statement of 6.3 was read in PT/HFExistsFlat.lean.
- GaussianModelsFromPlanarPrices has no package and no pull request: its sections were read in its accepted design, and a later text of it may renumber them.
- The outlined route steps that the README attributes to the source (the measure identities of 1.3, the finite-stage inequalities of 4.1, the tilted families of 6.3, the label lemmas of 6.4, the key lemma of 10.3, the finite-test functionals of 11.1) were checked as statements of the source files, not re-derived; the source is a Lean development, so its statements are machine-checked over ℚ.
- The statements over every commutative ring (Layers 1 and 5, 6.1, 6.2, 6.4, 7.1, 7.2) and over every field (Layer 4) are the roadmap's own extensions of statements the source has over ℚ; the outlined steps were not re-derived at that generality.

## Source issues

- none

## For the human reviewers

- Ownership: 5.2 and 11.2 state the clauses and binary models that EntropyProfilesAndGaussianModelsPartII 3.1, an open roadmap later in the merge order, also states and says this roadmap "is planned to use".
- Not tested against a package: the base roadmap GaussianModelsFromPlanarPrices exists only as an accepted design on the board; every "base k.l" citation rests on that text.
- Licence: `exists_addMonoidHom_of_sandwich` follows AAC26 UL/AddSubmonoid.lean line 99 hypothesis by hypothesis, and `gaussianTail` has the body of TF/GaussianRealReal.lean line 23. AAC26 is Apache-2.0; the manifest says no line is reused.
- Generality: the tail and two-step laws are stated in Lean over every commutative ring; AAC26 carries them over ℚ (TF/GaussianRealReal.lean lines 29, 36). The extension is the roadmap's own.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5086e0221e62e6e79d37d5eaca7c0f6e264b79ae", "job": "REV-PKG-GaussianModelsFromPlanarPricesPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
