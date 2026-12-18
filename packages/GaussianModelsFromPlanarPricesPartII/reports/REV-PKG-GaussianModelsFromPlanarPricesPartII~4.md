<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38356#issuecomment-7842799738 -->
Review (claude) of 9435b88

Verdict: accepted

**Source independence:** 26 passages compared with 1 source (AAC26, Lean code without prose, set beside the roadmap's statements, routes and the docstrings of its Lean file), none shared; largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders: independent (Layers 1–11 draw on GM+TF, GM, UL, PT+FE, GM, GM+TF+PT+CH, GM+FE, FE, PV, CH+PV, UL+PV+GM+GGE, which is not a run of folders in order).

**Research link:** Layers 4–8 and 9–11 are the realisation of a flat and the prime functionals by which the Alpöge–Anonymous–Claude development (Alpöge, readable edition Sutherland, 2026) obtains a binary Gaussian model, the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository (opened at commit 91ea0fd), which carries the five headlines over ℚ. Field: mathematics. No source author matches the package's author. Lowest rung: Mathlib ultrafilters, Gaussian laws, Hahn–Banach.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. The finding of the previous round (supplier citations on the needs lines and in the Dependencies paragraphs in a form whose ids read as sections of this roadmap) and its small correction (the locator of 9.2) are both repaired, and the repair changed no statement. The 15 sampled sections agree with the source at their locators, the Lean file elaborates with `sorry` as its only warning, none of its four theorems closes in one tactic, and the binary model defined here has, field for field, the definition its consumer takes as hypothesis. There are two small corrections and two format notes, none blocking.

Source independence: 26 passages compared with 1 source (AAC26, Lean code without prose, set beside the roadmap's statements, routes and the docstrings of its Lean file), none shared; largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders: independent (Layers 1–11 draw on GM+TF, GM, UL, PT+FE, GM, GM+TF+PT+CH, GM+FE, FE, PV, CH+PV, UL+PV+GM+GGE, which is not a run of folders in order).

Research link: Layers 4–8 and 9–11 are the realisation of a flat and the prime functionals by which the Alpöge–Anonymous–Claude development (Alpöge, readable edition Sutherland, 2026) obtains a binary Gaussian model, the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository (opened at commit 91ea0fd), which carries the five headlines over ℚ. Field: mathematics. No source author matches the package's author. Lowest rung: Mathlib ultrafilters, Gaussian laws, Hahn–Banach.

## The remarks of the previous round, one by one

- **The finding (supplier citations read as this roadmap's own sections): repaired.** All 24 needs lines that cite a roadmap and all 9 Dependencies paragraphs that do now write the supplier's full name with a sign. For example the needs line of 7.3 reads "4.3; GaussianModelsFromPlanarPrices §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1 and 9.2; Mathlib `Filter.hyperfilter`", and that of 1.1 "RealisationOfMatrixRankFunctionals §8.3; ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3 and 12.3". The Conventions now say: "'Base k.l' is section k.l of GaussianModelsFromPlanarPrices in statements, routes and Checks (the needs lines and the Dependencies paragraphs write the roadmap's full name)". I went through all 42 needs lines and Dependencies paragraphs: no "base" followed by an id, and no roadmap's name followed by an id without `§` or `§§`. Every list uses `§§`, every single section `§`.
- **The small correction (the locator of 9.2): repaired.** The locator reads "PV/VleftIdentityLeRfl2.lean (finiteness, the bounds, the shift law at c = ℓ, and the restriction and product laws under the hypothesis). The scalar law (c) for every rational c ≠ 0 is this roadmap's, by the route below." The source has the shift law of the smoothed value at ℓ only (AAC26 PV/VleftIdentityLeRfl2.lean line 162), and the scalar law of the regularised value at every rational c ≠ 0 (line 75), which is what the route of 9.2(c) uses through 9.1(a).

The repaired pattern was looked for in the rest of the text. The prose citations outside the needs lines and Dependencies paragraphs (Conventions, routes, Checks, Scope, supplier contracts) keep "base k.l" or a bare id, as the Conventions now say. No other locator claims more than its file has, with the one exception of C01 below, which is about a route and not a locator.

## C01 — The route of 6.3 says that positive homogeneity enters only in step 2, and the source uses it in the bounds of step 3 as well.

An implementer who reads "Positive homogeneity enters only in step 2" will try to prove the kill bound, the mass bound and the dominations of step 3 for an arbitrary flat, and the source does not do that. In AAC26 the hypothesis that F is positively homogeneous is an argument of the lemma that gives (target) (PT/Target.lean lines 50–63): its domination clause (line 30), its kill bound (PT/ElimDistinctLeP.lean line 112) and its mass bound (PT/ElimDistinctLeP.lean line 59) each take it, the last two through the value of a rescaled tilted family (lines 21 and 48 there). The layer cake takes it too (PT/Target.lean line 103). The statement of 6.3 is unaffected, since it assumes positive homogeneity.

The smallest change is to the last sentence of the route detail of 6.3 (line 466): "Positive homogeneity enters through the rescaling: in step 2, and in the source's proofs of the kill and mass bounds, the dominations and the layer cakes of step 3." The sentence of 8.2, "Positive homogeneity is used only in 6.3 and 7.3", is right as it stands.

## C02 — The needs lines of 6.3 and 7.3 omit sections that their statements use.

The needs lines are what the build order is read from, and an implementer who proves a section another way relies on them for what its statement requires. The statement of 6.3 is "r has a product enlargement over (I, I′)", a notion defined in 6.2 on top of 6.1, and its needs line (line 458) lists 4.1, 4.3, 4.4 and the base only; the Dependencies paragraph of Layer 6 repeats this. The statement of 7.3 is about a column system with the unit-column condition (EntropyProfilesAndGaussianModels §8.1, as the opening of Layer 7 says), and its needs line (line 548) names no section of that roadmap. No cycle results in either case, since 6.2 and the supplier come earlier.

The smallest change: add "6.2" to the needs line of 6.3 and to its sentence in the Dependencies of Layer 6, and "EntropyProfilesAndGaussianModels §8.1" to the needs line of 7.3 and to its sentence in the Dependencies of Layer 7.

## N01 — Downstream consumers calls ArithmeticGaussianGeometriesPartII "a planned roadmap"; it is now an open roadmap whose own text names 11.3 as its input.

Its Scope says that the existence of a binary seed model is what this roadmap "is planned to construct from a certificate". "An open roadmap" would be the accurate word; the two other consumers named there are still planned.

## N02 — The Check of 1.1 uses RealisationOfMatrixRankFunctionals §7.6, which the Dependencies of Layer 1 do not mark as used by a Check only.

The Dependencies of Layers 5, 6, 7 and 9 carry such a sentence for their Checks; Layer 1 would take the same.

## Verified sound

**Elaboration.** `lake env lean` on `packages/GaussianModelsFromPlanarPricesPartII/Suggested.lean` at the pins: four warnings, each "declaration uses `sorry`" (lines 618, 637, 671, 738), no error. No `set_option`, no sorry'd data, no `lemma`, no `variable` (every hypothesis is a binder of its own declaration, so none can be lost; I compared the 60 elaborated types with the README), no line over 100 columns, 747 lines, no import of a roadmap or of another package.

**One-tactic probe, all four theorems.** On copies, each `sorry` replaced in turn by `rfl`, `simp`, `simp_all`, `infer_instance`, `trivial`, `decide`, `exact?` and `aesop` (32 elaborations): every attempt fails on the theorem probed and nowhere else. None is padding.

**Restated supplier definitions.** I compared mechanically, declaration by declaration with comments removed, the 47 definitions the Lean file takes from other roadmaps with the companion files of ContinuousRankLatticesAndFiltrations, its Part II, RealisationOfMatrixRankFunctionals, EntropyProfilesAndGaussianModels and its Part II at their open heads: every one that occurs there has the same body (87 comparisons, no difference). The 13 own declarations occur in none of them.

**Headline theorems.** Gaussian functionals: stated (`IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq`, `IsEuclideanGaussianFunctional.rel_inf_eq_of_isRayStep`). Sandwich theorem: stated (`exists_addMonoidHom_of_sandwich`). Binary models: the existence stated (`exists_isBinaryModel`). Realisation (8.2), the binary model of a certificate (11.1, 11.2) and the product-formula inequality (10.3): named in the module docstring as not statable. The reasons hold at the pins: `TauCeti/LinearAlgebra/CoordTensor/` has `Basic.lean` and `BorderRank.lean`, whose `CoordTensor` has one index per leg of a product (`dim_mul`) and no type classes, placements or grouping of legs, and neither library has uniform dyadic samples. Every backticked name the README gives as this roadmap's is declared in the Lean file.

**Adversarial table** (values computed in this round: the sampled sections, the headlines, and the sections the earlier table did not cover).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 | points, b > 0 and b ≤ 0; the tag functional of the supplier's Check | N((d), (c), (1)) = ∫_(x ≤ c) e^x·∫_(y > d) e^(−y) = e^(c − d); members of size e^(c − y·b): infimum 0, step K; step Y_0 of size e^c | holds | N02 |
| 1.2 | (a) at heights; (c) pair value | e and e^(−1); N′(((ζ, 0)), ((ξ, 0)), (1)) = N(((ξ, 0)), ((ζ, 0)), (1)) = exp(‖ζ − ξ‖²/2) | holds | none |
| 1.3(a), Lean | ξ = 0, b ≤ 0 and b > 0; the zero ring | step A of size N at zero tags = 1 = tail(0, b); sizes e^(−y·b) → 0, step B, 0 = tail(0, b); over the zero ring rel = 0 ≠ exp(…) ≥ 1, so no realisation exists and the statement is vacuous there | holds | none |
| 1.3(b), Lean | ξ = 0; η = ξ; η = −ξ; orthonormal; p = −‖ξ‖ | [a ≤ 0]·tail(‖η‖, b) and S ∩ S′ = S′ or B; tail(‖ξ‖, max(a, b)); 0; 1/4, which is 1/4 + arcsin(ρ)/(2π) at ρ = 0, with 1/2 at ρ = 1 and 0 at ρ = −1; the law of (pZ₁, qZ₁ + rZ₂) depends on p², pq, q² + r² only | holds | none |
| 1.3(c) | ξ = 0; ‖ξ‖ = 1, β = β′ = 0 | exp(max(β, β′)); 1/2 + e^(1/2)·Φ(1) = 0.5 + 1.6487·0.8413 = 1.887 | holds | none |
| 1.4 | (a) through the chart; the Gram matrix of (add) | row (0·ξ_j, d), column (y·ξ_j, c): exp(c − d + y²·Γ_jj/2); Gram of (ξ, 0), (0, ξ′), (ξ, ξ′) = ((α, 0, α), (0, β, β), (α, β, α + β)), as in the source | holds | none |
| 2.1 | f = m·[β < c], both signs of c; f = (m/2)·[β < 0]; the route | V(a) = m·e^(ac), m·L·(c/L) = m·c = ∫ (f − m·[β < 0]); V = m/2, −m·L·log 2 → −∞; V(a) = m + a·∫ e^(aβ)·g with ∫_(−∞)^0 a·e^(aβ) = 1 | holds | none |
| 3.2, Lean | L empty; M = 0; M = ℕ, two indices, q₁ = q₂ = id, B = {(n, 2n)} | t ≤ 0 = empty sum; (H2) forces r = 0 and Δ = 0 works; Δ_ℓ = id forced and 2n ≤ 2n | holds; same hypotheses as the source's theorem | none |
| 4.1, 4.2 | W for points within ρ; the positions of P_j(ξ) | W(y) = (1/2)·∫ max_v ⟨y_v, e(θ)⟩ dθ rises by at most (1/2)·2π·ρ = π·ρ; positions w_j·ξ_r/ρ_r^(1/2) and the constant of base 9.5 are affine in ξ | holds | none |
| 4.4 | the pair value near Δ = 0; one-step path | ((1 + Δ²·w_j²)^(1/2) − 1)/2·log n_r ≈ Δ²·e_r/2 with w_j² = 2/2^j, so e_1 → exp(d²/2); quantile 1 on (0, log 2], norm² log 2, exp((log 2)/2) = 1.414 | holds | none |
| 5.1 | F(π_({0})) at levels 0 and (log 2)^(1/2) = 0.8326; zero | 1/2 and P(Z ≥ 1) = 0.1587; A for b ≤ 0, B after | holds | none |
| 5.2 | (add) through the box-sum criterion; const_0 | ‖Θx ∗ Θx′‖² = α + β + 2·0 = ‖Θ(x + x′)‖² and ⟨w, Θx⟩ + ⟨w, Θx′⟩ = α + β, so both hypotheses of the criterion hold with equality; const_0 passes (move) and (add) and gives rank 1 where (normal) asks 1/2 | holds; the Check tells Θ from const_0 | none |
| 6.1 | I = ∅, ι empty; (source) at y = 0, b ≤ 0 | (e^c − 1)·0 + card ρ against the block law, card ρ ones; 1/2 ≤ tail ≤ value ≤ 1, and domination by c₀ gives ≤ 1 again | consistent with the source's structure, clause for clause | none |
| 6.2 | (mul) at 1 × 1; I′ = ∅ | (1) ⊗ (1) = (1), 1·1 = 1; (agree) gives r at x + zero = x | holds | none |
| 6.3 | the count at ‖x‖ = 1, b = 0, Ξ = 4; where homogeneity is used | exp(8)/4 = 745.2, floor 745, the source's formula ⌊exp(Ξ²σ²/2 − Ξ·b)/Ξ⌋; used in the bounds of step 3 in the source | statement holds | C01, C02 |
| 6.4 | one coordinate, a = b = 0 | tail·tail = 1/4, the orthogonal value of 1.3(b); mass² = mass forces mass 1 | holds | none |
| 7.1 | one row, one column (x, β₀); Id(zero, (β)) | ∫ a·e^(aβ)·P(‖x‖Z + β₀ ≥ β) dβ = E e^(a(‖x‖Z + β₀)) = exp(a·β₀ + a²‖x‖²/2) = r at (x·a, a·β₀) since ‖x·a‖ = a‖x‖; e^(aβ) on both sides | holds | none |
| 7.2 | T(x, x, 0); Id with two rows | L·log exp(‖x‖²/(2L²)) = ‖x‖²/(2L) → 0 = E(‖x‖Z); 2L·(log(e^(β₁/L) + e^(β₂/L)) − log 2) → β₁ + β₂ | holds | none |
| 7.3, 8.1 | (link) from 7.3 and 7.2; Id(zero, (β)), I = ∅ | card ρ·(Ψ − L·log card ρ − L·log samples) → card ρ·L·(log r(s; 1/L) − log card ρ) → icr; β − L·0 = β = icr | holds; the source's limit, filter and normalisation | C02 |
| 9.1, third Check | δ(y) = 1, G = 1/2, Z_M = Δ_V(M) | soft ≤ (log M)/2, val = log M, difference ≤ −(log M)/2 → −∞ | the hypothesis of 9.2 is needed | none |
| 9.2(c) | T = (12), ℓ = 2, c = 2, 3, 1/2 | −3, −2, −1 against −2 − 1, −2 − 0, −2 + 1 | holds | none |
| 10.1 | one-leg all-ones tensor with q letters; one-point B | 0 + c·W(k) ≤ W(k)·log q exactly when c ≤ log q; W = 0 and the copy is T | holds | none |
| 10.3 | T = (12), S = {2, 3}, j = 0; the one-leg all-ones tensor; S empty | 2·log 2 + log 3 = 2.4849 = log 12 = h; defects 0 ≤ 0 + 0 with h = 0; 0 ≤ h + j since e^h ≥ 1 | holds, sharp; hypothesis for hypothesis the source's | none |
| 11.2 | ((1 1), zero, zero, (0, 0)) and ((ℓ 1), zero, zero, (1, 0)) | icr = max(0, 0) = 0 and max(1, 0) = 1; both have the unit column (1) | Δ_ℓ = icr fails (prime) | none |
| 11.3, Lean | const_0 as F; the fields against the consumer's | the chain law at the one-step path asks 1/2 and const_0 gives 1, so not trivially satisfiable; same fields as `Alphabet.IsSeedModel` at the binary alphabet | holds | none |

**Sampled locators, opened in the source (15 of 15).**

- 1.1: GM/Step.lean lines 41–47 (the step contains the base subspace and lies below every member), line 65 (its size at norm 0).
- 1.2: TF/TagMatrixIccData.lean lines 19–29 (the shift law, the two log-convexities with one extra column or row and θ ∈ [0, 1], the pair value), line 35 (transposition), line 55 (the pair value with heights).
- 1.3: TF/GaussianRealReal.lean lines 29, 36 and 48: (a); (b) with p² = ‖ξ‖², pq = ⟨ξ, η⟩ and q² + s² = ‖η‖²; (c) with one row (0, 0) and the columns (ξ, β), (0, β′).
- 5.1: GM/AevalIff.lean lines 85–88 (the reading data), GM/GramRead.lean lines 42–55 (existence, the zero filtration off the nonnegative filtrations, mass one).
- 5.2: GM/GramRead.lean lines 57, 72, 77 ((move), (normal), (add)); GM/BinaryGaussianModel.lean lines 54–67.
- 6.1: GM/AevalIff.lean lines 36–61 ((agree), (source), (target), the two layer cakes, with c ≥ 0 and the same matrices); TF/BelowKillAckMembershipKillData.lean lines 27–35 (domination, the bounds e^(−y·b) and e^(y·b), the masses tail and 1 − tail).
- 6.2: GM/AevalIff.lean lines 63–80 ((mul) with the Kronecker product, (agree) with x + x′, the four dominations); GM/AevalIff2.lean lines 20–34.
- 6.3: PT/HFExistsFlat.lean line 18 (a positively homogeneous flat, a limit functional of it with (D), disjoint I and I′); PT/FlatEvaluationAsymptotics.lean lines 53–55 (the count); PT/DualNumberFilterCondition.lean lines 34–36 (the index (m, n, Ξ, j) and the iterated hyperfilter); PT/Target.lean, PT/ElimDistinctLeP.lean, PT/AdjoinIdentity.lean, PT/CardLeN.lean (the bounds, read as statements).
- 6.4: GM/InfiniteExistsNotMemFinset.lean line 33 ((D), reading data, product enlargements over every disjoint pair); GM/SubSumMatrixCases.lean line 52; GM/AevalIff2.lean lines 22–34 (the four label lemmas).
- 7.1: GM/Step.lean lines 200–205 (integrability and the identity, for every a > 0), lines 109–111 (the layer cake used). The source asks the labels to satisfy Q_I and not the unit-column condition, so the README's hypothesis is the stronger one.
- 8.1: FE/Local.lean lines 24–67 (tensor, placement, weights, the normalisation by card ρ and the sample count, the curried filter, the five clauses).
- 9.2: PV/SInfIntegral.lean line 36 (the hypothesis); PV/VleftIdentityLeRfl2.lean lines 156, 162, 171, 175.
- 10.3: PV/VleftIdentityLeRfl.lean line 53; CH/EquivPermRangeChainData.lean lines 17–25 (copies and spreading).
- 11.2: GM/BinaryGaussianModel.lean lines 54–67; UL/ExistsPrimeFunctionalsOfFlatRealization.lean lines 20–36 (positive homogeneity of the certificate's flat taken from the certificate).
- 11.3: GGE/Diophantine/BinaryGaussianModel.lean line 12, through the source's own certificate, as the README says.

Also opened: 3.2 (UL/AddSubmonoid.lean line 99, UL/GrothendieckAddGroupAddSubmonoid.lean line 18), 8.2 (FE/MoveHcolsMatrix.lean line 21), 9.1 (PV/SInfIntegral.lean lines 16–34), 10.1 and 10.2 (CH/EquivPermRangeChainData.lean lines 17–25, PV/VleftIdentityLeRfl.lean line 38), 1.4 (TF/BelowKillAckMembershipKillData.lean lines 51–63).

**Library declarations opened at the pin.** Mathlib: `Subadditive.lim` and `Subadditive.tendsto_lim`, which asks that n ↦ u n / n be bounded below (Analysis/Subadditive.lean); `exists_extension_of_le_sublinear` (Analysis/Convex/Cone/Extension.lean); `Algebra.GrothendieckAddGroup`, the additive form of `Algebra.GrothendieckGroup` (GroupTheory/MonoidLocalization/GrothendieckGroup.lean); `Filter.curry` (Order/Filter/Defs.lean); `Filter.eventually_curry_iff`, `Filter.curry_le_prod` (Order/Filter/Curry.lean); `Filter.hyperfilter`, `Nat.hyperfilter_le_atTop` (Order/Filter/Ultrafilter/Basic.lean); `ProbabilityTheory.measure_ge_le_exp_mul_mgf` (Probability/Moments/Basic.lean); `ProbabilityTheory.mgf_gaussianReal` (Probability/Distributions/Gaussian/Real.lean); `MeasureTheory.Measure.ext_of_complexMGF_eq`, `ProbabilityTheory.eqOn_complexMGF_of_mgf` (Probability/Moments/ComplexMGF.lean); `ProbabilityTheory.multivariateGaussian` (Probability/Distributions/Gaussian/Multivariate.lean); `MeasureTheory.tendsto_integral_filter_of_dominated_convergence` (MeasureTheory/Integral/DominatedConvergence.lean); `padicValRat.mul` (NumberTheory/Padics/PadicVal/Basic.lean); `Matrix.kroneckerMap` (LinearAlgebra/Matrix/Kronecker.lean). Tau Ceti: `TauCeti.softMaximum` and `TauCeti.sup'_le_softMaximum` (Analysis/SpecialFunctions/Log/SoftMaximum.lean); `TauCeti.labelEntropy` (InformationTheory/LabelEntropy.lean).

**Duplication.** No declaration of the Lean file has a same-statement match in the pinned libraries. Euclidean Gaussian functionals, subadditive doubling functionals and limit functionals of flats occur in no roadmap on main or at an open head. GaussianTailsAndOrthantProbabilities, on main, owns the Mills ratio, the hazard rate and closed forms for the standardised bivariate distribution function; this roadmap uses the tail P(σZ ≥ b) as notation (`gaussianTail`, the mass of a half-line under Mathlib's `gaussianReal`) and takes the quadrant law γ_(p,q,r) from EntropyProfilesAndGaussianModels 10.1, so no statement is shared. The model clauses and binary models are also stated, for every countable alphabet, in EntropyProfilesAndGaussianModelsPartII 3.1, an open roadmap later in the merge order, which says that this roadmap "is planned to use the definition of a binary model (3.1), and to construct one"; this roadmap cannot cite a later roadmap, states the notion itself and records the second statement in its Scope. That point was answered at the design stage as not actionable in this package, the answer still holds, and it is listed for the human reviewers.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, EntropyProfilesAndGaussianModels, ArithmeticGaussianGeometriesPartII, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ArithmeticTensorPrices, and GaussianTailsAndOrthantProbabilities on main; shared: the model clauses and binary models, stated here (5.2, 11.2) and as seed models on the binary alphabet in EntropyProfilesAndGaussianModelsPartII 3.1, a later roadmap, so the owner is this one; ArithmeticGaussianGeometriesPartII leaves the existence of a binary model to this roadmap; nothing else shared.

**Supplier order.** Output of the dependency check: `depcheck: 43 roadmaps, 150 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line. No gap, no "must provide" contract and no supplier addition (`additions.json` is empty). No open pull request changes this roadmap or drops an id it cites.

**Cross-roadmap citations of the changed needs lines.** The repair changed the form of every needs line, so each is listed. "Found" is against the supplier's README at its open head, and for GaussianModelsFromPlanarPrices against its accepted design, the only text of it there is. I opened each cited section, and the lettered items cited (2.3(a), (b), (f), (g), 6.3(a), (b), 7.2(c), 7.4(a)–(c), 8.4(a), (b), 8.5(a)–(c), 8.6(a), (b), and 4.2(f), 7.2(a) of the continuous rank lattices).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | realisation for arbitrary labels, a complete strict measured system |
| 1.1 | ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3, 12.3 | yes | yes | completeness (1.3(d)), axiom (iv), distinguished lattices, sub-quotients with the interval as one-coordinate lattice |
| 1.2 | RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.6, 8.3 | yes | yes | the four axioms, pull-back along monotone maps, tags with the shift law and N′(b, a, m) = N(−a, −b, mᵀ) |
| 1.3 | RealisationOfMatrixRankFunctionals §§8.2, 8.3 | yes | yes | the one-coordinate form is the first Check of 8.2 |
| 1.3 | ContinuousRankLatticesAndFiltrations §§1.3, 4.1, 4.2, 10.3, 12.3 | yes | yes | survival functions and joint rank measures |
| 1.3 | EntropyProfilesAndGaussianModels §10.1 | yes | yes | γ_(p,q,r) with covariance p², pq, q² + r² |
| 1.4 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | |
| 4.1 | GaussianModelsFromPlanarPrices §§3.4, 7.4, 8.1–8.6 | yes | yes | W(y) = (1/2)·∫ max_v ⟨y_v, e(θ)⟩ dθ; 7.4(b), (c); 8.4(a); 8.5(a), (b), (c) |
| 4.1 | RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.4, 7.6 | yes | yes | entry bound, ultralimits under boundedness at 1 × 1 |
| 4.2 | GaussianModelsFromPlanarPrices §§8.2, 8.3, 8.6(a), 9.5 | yes | yes | 9.5 has the positions (−w_j^(1/2), 0) and (w_j·ξ_r/e_r^(1/2), 0) and the limit exp(‖ξ − ζ‖²/2) |
| 4.3 | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.5(b), 9.1–9.4 | yes | yes | |
| 4.3 | RealisationOfMatrixRankFunctionals §7.4; EntropyProfilesAndGaussianModels §4.3 | yes | yes | a filtration on I is one on every larger finite set |
| 4.4 | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.2, 8.5(b), 9.1–9.5 | yes | yes | 9.3 gives log n_r = λ_j(Y_r) − λ_j(Y_(r+1)) |
| 4.4 | EntropyProfilesAndGaussianModels §§1.3, 2.1, 4.4, 5.3–5.6 | yes | yes | the Gram formula with gaps e_i > 0 |
| 5.1 | RealisationOfMatrixRankFunctionals §§4.1, 4.2 | yes | yes | read preserves rel, sums and intersections on the interval |
| 5.1 | ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 10.3, 12.3 | yes | yes | conditions (1)–(6) of an L² filtration |
| 5.1 | EntropyProfilesAndGaussianModels §§4.3, 5.4, 5.5 | yes | yes | ‖x‖ = 0 iff x = zero |
| 5.2 | RealisationOfMatrixRankFunctionals §§1.3, 2.3, 3.1, 4.2, 8.3 | yes | yes | column spans, normal forms, the rank formula |
| 5.2 | ContinuousRankLatticesAndFiltrations §§4.2, 10.1, 13.3 | yes | yes | independent families through generated families |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII §§4.2(f), 7.2 | yes | yes | the criterion; x ⊞ y = x ∗ y |
| 5.2 | EntropyProfilesAndGaussianModels §§10.1, 10.2 | yes | yes | quadrant ranks give the pairings |
| 6.1 | RealisationOfMatrixRankFunctionals §§7.1, 7.6; EntropyProfilesAndGaussianModels §§4.1, 5.4 | yes | yes | |
| 6.3 | GaussianModelsFromPlanarPrices §§3.3, 8.1–8.6, 9.2–9.5 | yes | yes | the mirror flat is positively homogeneous when F is; 8.6(b) is the scaling law; C02: 6.2 is missing from this line |
| 6.4 | RealisationOfMatrixRankFunctionals §§4.2, 8.3; ContinuousRankLatticesAndFiltrations §§9.2, 9.4, 13.3 | yes | yes | the normal form 9.4(a); 13.3(a), (b) |
| 7.1 | RealisationOfMatrixRankFunctionals §§1.3, 4.2, 8.3; ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank(W^ι) = card(ι)·mass, rank–nullity |
| 7.1 | EntropyProfilesAndGaussianModels §§8.1, 9.1, 9.2 | yes | yes | |
| 7.2 | EntropyProfilesAndGaussianModels §§9.1, 9.2; ContinuousRankLatticesAndFiltrations §§3.1, 10.2 | yes | yes | the column filtration is an L² filtration under the unit-column condition |
| 7.3 | GaussianModelsFromPlanarPrices §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1, 9.2 | yes | yes | costs c_j, the family of a path; C02: EntropyProfilesAndGaussianModels §8.1 is missing from this line |
| 8.1 | GaussianModelsFromPlanarPrices §§7.1, 7.2, 9.1, 9.2; EntropyProfilesAndGaussianModels §§8.1, 9.1 | yes | yes | |
| 8.2 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | |
| 9.1 | GaussianModelsFromPlanarPrices §§1.1, 2.1 | yes | yes | (mono), (mul); val ≥ 0 is 2.3(a), cited in the route |
| 9.2 | GaussianModelsFromPlanarPrices §§1.1, 2.1 | yes | yes | |
| 9.3 | GaussianModelsFromPlanarPrices §§2.3, 7.1 | yes | yes | the six laws of a leg valuation, w_S ∈ [0, w] |
| 10.1 | GaussianModelsFromPlanarPrices §§1.1, 2.1, 3.1, 4.2, 4.3 | yes | yes | translation invariance; F(Δ_V(M); y) = W(y)·log card M |
| 10.2, 10.3 | GaussianModelsFromPlanarPrices §§2.3(f), 3.1, 3.2, 4.3, 6.1–6.3, 8.4(b) | yes | yes | S-adic approximations, the clauses (i)–(v), 6.3(a), (b) |
| 11.1 | GaussianModelsFromPlanarPrices §§4.3, 6.2, 7.1, 7.2 | yes | yes | 7.2(c) is the weight comparison of the first Check |
| 11.1 | EntropyProfilesAndGaussianModels §§8.2–8.4, 9.6, 10.3 | yes | yes | (prime) multiplies a column by ℓ and raises its shift by 1 |
| 11.2 | GaussianModelsFromPlanarPrices §6.2; EntropyProfilesAndGaussianModels §§8.1, 8.4, 9.1 | yes | yes | (ii) and (iii) give positive homogeneity of F |
| 11.3 | GaussianModelsFromPlanarPrices §6.5 | yes | yes | "a Liouville flat certificate exists" |

**Completeness.** Every layer has its Dependencies, and every section with a theorem its hypotheses, a locator and a needs line (C02 for two of them). The Checks of the sampled sections and of Layers 2, 6, 7 and 10 were recomputed and are true; each tells the object from a named wrong variant or a degenerate case. No layer is named after a file or folder of the source, and the README nowhere says it follows the source. No process words, pull-request numbers, HTML anchors or machine paths in the README, the Lean file or the manifest. The manifest records the one cited work.

Downstream use: "a binary model exists" (11.3; Downstream consumers), 9 clauses: mass-one system over ℚ → ContinuousRankLatticesAndFiltrations 10.1, 10.2; paths on the binary alphabet → EntropyProfilesAndGaussianModels 1.1, 4.1; L² filtrations → ContinuousRankLatticesAndFiltrations 3.1; column functionals → EntropyProfilesAndGaussianModels 8.1; (move) → 5.2 with RealisationOfMatrixRankFunctionals 1.3 and EntropyProfilesAndGaussianModels 2.1; (normal) → EntropyProfilesAndGaussianModels 10.1; (add) → ContinuousRankLatticesAndFiltrations 7.1; (prod) → ContinuousRankLatticesAndFiltrations 13.3; (prime defect) → EntropyProfilesAndGaussianModels 8.4 with its 9.1. In Lean: `exists_isBinaryModel`. Its conclusion `IsBinaryModel D rel e F Δ` has the eight fields of `Alphabet.IsSeedModel` at `Alphabet.binary` in the companion file of EntropyProfilesAndGaussianModelsPartII, in the same order and with the same bodies, and that file's first theorem of the chain takes exactly this as its hypothesis, with the module in any universe; so the consumer's hypothesis can be met without any conversion.

Downstream use: "every positively homogeneous flat over ℚ has a realisation" (8.2; Summary), 6 clauses: flat, positive homogeneity → GaussianModelsFromPlanarPrices 3.1; the four model clauses on nonnegative filtrations → 5.2; (link) → 8.1 with 7.3 and GaussianModelsFromPlanarPrices 7.2, 9.1, 9.2. Not in Lean, for the reason the docstring gives, which holds at the pins.

## Not verifiable

- GaussianModelsFromPlanarPrices has no package and no pull request: its sections were read in its accepted design, and a later text of it may renumber them. The search for citations found nowhere lists these citations for that reason alone; every id cited exists in the design.
- The outlined route steps that the README attributes to the source (the measure identities of 1.3, the finite-stage inequalities of 4.1, the tilted families of 6.3, the label lemmas of 6.4, the key lemma of 10.3, the finite-test functionals of 11.1) were checked as statements of the source files, not re-derived; the source is a Lean development, so its statements are machine-checked over ℚ.
- The statements over every commutative ring (Layers 1 and 5, 6.1, 6.2, 6.4, 7.1 and 7.2) and over every field (Layer 4) are the roadmap's own extensions of statements the source has over ℚ; the outlined steps were not re-derived at that generality.
- The further locator files of 10.3 (PV/LogBound.lean, PV/OrdPsum.lean, PV/LogCard.lean, PV/DetGtFromBlocks.lean) and of 11.1 were not read beyond their statement lists; the statement of 10.3 itself was read in full.

## Source issues

- none

## For the human reviewers

- Ownership: 5.2 and 11.2 state the clauses and binary models that EntropyProfilesAndGaussianModelsPartII 3.1, an open roadmap later in the merge order, also states and says this roadmap "is planned to use".
- Not tested against a package: the base roadmap GaussianModelsFromPlanarPrices exists only as an accepted design on the board; every citation of it rests on that text.
- Licence: `exists_addMonoidHom_of_sandwich` follows AAC26 UL/AddSubmonoid.lean line 99 hypothesis by hypothesis, and `gaussianTail` has the body of TF/GaussianRealReal.lean line 23. AAC26 is Apache-2.0; the manifest says no line is reused.
- Generality: the tail and two-step laws are stated in Lean over every commutative ring; AAC26 carries them over ℚ (TF/GaussianRealReal.lean lines 29, 36). The extension is the roadmap's own.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9435b88f85ca86c002b015d93884e3c1812aa123", "job": "REV-PKG-GaussianModelsFromPlanarPricesPartII~4", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
