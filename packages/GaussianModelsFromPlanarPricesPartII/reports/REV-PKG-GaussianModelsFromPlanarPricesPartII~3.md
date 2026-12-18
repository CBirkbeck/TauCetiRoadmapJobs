<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38356#issuecomment-7841453149 -->
Review (claude) of 0528dc2

Verdict: needs_changes

**Source independence:** 23 passages compared with 1 source (AAC26, Lean code set beside the roadmap's prose and its Lean statements), none shared; largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders: independent (Layers 1–11 draw on GM+TF, GM, UL, PT+FE, GM, GM+TF+PT+CH, GM+FE, FE, PV, CH+PV, UL+PV+GM+GGE, which is not a run of folders in order).

**Research link:** Layers 4–8 and 9–11 are the realisation of a flat and the prime functionals by which the Alpöge–Anonymous–Claude development (Alpöge, readable edition Sutherland, 2026) obtains a binary Gaussian model, the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository (opened at commit 91ea0fd), which carries the five headlines over ℚ. Field: mathematics. No source author matches the package's author. Lowest rung: Mathlib ultrafilters, Gaussian laws, Hahn–Banach.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The needs lines and Dependencies paragraphs cite the suppliers in a form whose ids are read as sections of this roadmap.

   The merge order and the dependency graph of the content repository are built from these lines, and a reader of that graph would find this roadmap depending on its own later sections where it depends on a supplier, and not depending on supplier sections it uses. Two forms occur throughout. First, the shorthand "base k.l" for GaussianModelsFromPlanarPrices, on 16 needs lines and in the Dependencies of Layers 4 and 6–11: for example the needs line of 7.3, "base 7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1, 9.2" (line 548). The reader of dependency lines (`.github/scripts/gen_umbrella.py` of the content repository) takes an id on a needs line that follows no roadmap's name for one of this README's own, and "base" is no roadmap's name. So 7.3 is read as needing this roadmap's 8.1 (realisations of a flat), whose own needs line lists 7.3: a cycle inside the roadmap, and as needing this roadmap's 7.1, 7.2, 9.1 and 9.2, while every edge to GaussianModelsFromPlanarPrices is lost; 7.4, 8.3 and 8.6 name no section here at all. Second, a roadmap's name followed by a list of ids with no section sign, on 17 needs lines: for example the needs line of 1.1, "ContinuousRankLatticesAndFiltrations 1.3, 10.1, 10.3, 12.3" (line 51). The same reader drops from such a list every id that this README also defines (the rule `drop_ambiguous` there), here 10.1 and 10.3, so the edges to the supplier's measured systems and distinguished lattices are lost without a trace. The dependency check of the merge order passes today only because it compares roadmaps, not sections.

   The smallest change: on every needs line and in every Dependencies paragraph, write the supplier's full name with a sign, `§` for one section and `§§` for a list or a range. For the two examples: "GaussianModelsFromPlanarPrices §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1 and 9.2" and "RealisationOfMatrixRankFunctionals §8.3; ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3 and 12.3". The Conventions may keep "base k.l" for the prose of statements, routes and Checks; only the dependency lines are read mechanically. No statement changes.

**Summary.** The package needs one change, of citation form and not of mathematics: its needs lines and Dependencies paragraphs cite GaussianModelsFromPlanarPrices as "base k.l" and the other suppliers as a roadmap's name followed by a list of ids with no section sign, and the content repository's reader of those lines takes several of these ids for sections of this roadmap, so supplier edges are lost and false internal ones appear. The finding of round 2 (the laws of the smoothed value without the hypothesis of 9.2) and its two format notes are repaired, the 15 sampled locators agree with the source, the Lean file elaborates with `sorry` as its only warning, and none of its four theorems closes in one tactic. There is one small correction and no format note.

Source independence: 23 passages compared with 1 source (AAC26, Lean code set beside the roadmap's prose and its Lean statements), none shared; largest share AAC26, 31 of 31 locator lines; contents compared with AAC26's folders: independent (Layers 1–11 draw on GM+TF, GM, UL, PT+FE, GM, GM+TF+PT+CH, GM+FE, FE, PV, CH+PV, UL+PV+GM+GGE, which is not a run of folders in order).

Research link: Layers 4–8 and 9–11 are the realisation of a flat and the prime functionals by which the Alpöge–Anonymous–Claude development (Alpöge, readable edition Sutherland, 2026) obtains a binary Gaussian model, the first hypothesis of the chain to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII; this rests on the README's Downstream consumers and on AAC26, GGE/Diophantine/BinaryGaussianModel.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository (opened at commit 91ea0fd), which carries the five headlines over ℚ. Field: mathematics. No source author matches the package's author. Lowest rung: Mathlib ultrafilters, Gaussian laws, Hahn–Banach.

## The remarks of round 2, one by one

- **F01 (the laws of the smoothed value stated without the hypothesis of 9.2): repaired.** 9.1(a), (c), (d) now speak of soft_ℓ and reg_ℓ only ("the same holds for reg_ℓ"; "soft_ℓ(S) ≤ soft_ℓ(T) and reg_ℓ(S) ≤ reg_ℓ(T)"; "and the same for reg_ℓ"). The definition says of the smoothed value: "It is finite, and has the scalar, restriction and product laws of soft_ℓ and reg_ℓ, under the hypothesis of 9.2 (9.2(a), (c), (d)); without that hypothesis the infimum can be −∞ (Checks)". 9.2 carries the laws under "assume val(Z; y) ≤ reg_ℓ(Z) for every equality product Z on V": "(c) smoothed_ℓ(c·T) = smoothed_ℓ(T) − v_ℓ(c) for rational c ≠ 0" and "(d) smoothed_ℓ(S) ≤ smoothed_ℓ(T) if S is an integer restriction of T, and smoothed_ℓ(S ⊗ T) ≤ smoothed_ℓ(S) + smoothed_ℓ(T)". The instance of round 2 is now the third Check of 9.1, and I recomputed it (table below). The source has the same order: the hypothesis becomes a standing one at AAC26 PV/VleftIdentityLeRfl2.lean lines 136–137, and the shift, restriction and product laws follow at lines 162, 171 and 175.
- **N01 (the route of 9.1(d) for reg_ℓ): repaired.** The route now reads "(S ⊗ T)^⊗n is S^⊗n ⊗ T^⊗n up to a reordering of letters … Both sequences are subadditive by the law for soft_ℓ, and a_n ≥ −n·ν_ℓ(S), b_n ≥ −n·ν_ℓ(T) by (b), so a_n/n and b_n/n converge to their infima", with `Subadditive.lim` and `Subadditive.tendsto_lim` in the needs line. Both exist in `Mathlib/Analysis/Subadditive.lean`; the second asks only that n ↦ u n / n be bounded below, which (b) gives.
- **N02 (two lines over 100 columns): repaired.** The binder lines of the two theorems of Layer 1 are split after the realisation hypothesis; no statement changed.

The repaired pattern was looked for elsewhere: 9.3, the Units convention, the route of 10.3 and the first Check of 11.1 cite 9.2 for every law of the smoothed value; no other infimum of the README carries laws without a lower bound (1.1(c) is over values ≥ 0, and the regularisation of 3.2 is bounded by (H2)); the Lean file states nothing about smoothed values.

## C01 — The locator of 9.2 gives the source for the scalar law at every rational c, and the source has it at c = ℓ only.

A reader who opens AAC26 PV/VleftIdentityLeRfl2.lean for 9.2(c) finds the shift law for multiplication by ℓ alone (line 162); the law for every rational c ≠ 0, to which the repair widened (c), is this roadmap's, and its route in 9.2 is complete (every term of the infimum shifts by −v_ℓ(c), by 9.1(a) for reg_ℓ). I checked it on T = (12), ℓ = 2: c = 3 gives −2 = −2 − 0, c = 1/2 gives −1 = −2 + 1. The locator would say so in a clause, as the locator of 10.1 does for its two facts: "the shift law at c = ℓ …; the law for every rational c is this roadmap's, by the route below".

## Verified sound

**Elaboration.** `lake env lean` on `packages/GaussianModelsFromPlanarPricesPartII/Suggested.lean` at the pins: four warnings, each "declaration uses `sorry`" (lines 618, 637, 671, 738), no error. No `set_option`, no sorry'd data, no `lemma`, no `variable` (every hypothesis is a binder of its own declaration, so none is lost), no import of a roadmap or of another package. I read the twelve own declarations and the supplier definitions they rest on (`Alphabet.IsGaussianOnChains`, `Alphabet.SatisfiesPrimeDefect`, `Alphabet.SatisfiesColumnAxioms`, `Alphabet.IsPartitionFiltration`, `Alphabet.IsNonnegFiltration`, `colRankIntegral`, `generatedFamily`, `Alphabet.stepSet`) against the README.

**One-tactic probe, all four theorems.** On copies, each `sorry` replaced in turn by `rfl`, `simp`, `infer_instance`, `trivial`, `exact?` and `aesop` (24 elaborations): every attempt fails. None is padding.

**Headline theorems.** Gaussian functionals: stated (`IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq`, `IsEuclideanGaussianFunctional.rel_inf_eq_of_isRayStep`). Sandwich theorem: stated (`exists_addMonoidHom_of_sandwich`). Binary models: the existence stated (`exists_isBinaryModel`). Realisation (8.2), the binary model of a certificate (11.1, 11.2) and the product-formula inequality (10.3): named in the module docstring as not statable; the reasons hold at the pins (`TauCeti/LinearAlgebra/CoordTensor/` has `Basic.lean` and `BorderRank.lean` only). Every backticked name the README gives as this roadmap's is declared in the Lean file.

**Adversarial table** (values computed in this round, for the changed text, the sampled sections and the headlines; for the other sections the rows of rounds 1 and 2 carry computed values and their text is unchanged).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 9.1, third Check | δ(y) = 1, G = 1/2, T = 1, Z_M = Δ_V(M), M = 4, 100 | soft ≤ (log M)/2 = 0.693, 2.303; val = 1.386, 4.605; difference ≤ −0.693, −2.303 | infimum −∞, hypothesis of 9.2 fails | none |
| 9.1(a), (b) | T = (n) on one leg; 2 = 1 + 1 at ℓ = 2 | −v_ℓ(n) ≤ soft ≤ 0 − v_ℓ(n); G·log 2 > 0 > −1 | holds | none |
| 9.1(d) for reg | S = T = (2), ℓ = 2; soft maximum of sums | a_n = −n, reg((4)) = −2 = −1 − 1; G·log Σ_(i,j) exp((a_i + b_j)/G) = sum of the two soft maxima | holds | none |
| 9.2(a) | lower bound through T(x)·Z | reg(T ⊗ Z) − val(Z) ≥ reg(Z) − ν − val(Z) ≥ −ν | holds; source line 142 has the same bound | none |
| 9.2(c) | T = (12), ℓ = 2, c = 2, 3, 1/2 | −3, −2, −1 against −2 − 1, −2 − 0, −2 + 1 | holds | C01 |
| 9.2(d) | S = (24) from T = (12); S = (2), T = (6) | −3 ≤ −2; −2 ≤ −1 − 1 | holds | none |
| 9.3 | (mono), (sub) against the leg-valuation axioms of the supplier | (mono) there is for integer restrictions, (sum) has the constant w·log card ι with w = G | matches 9.2(d) | none |
| 1.1 | points, b > 0 and b ≤ 0 | rel(Y_y, K) = e^(c − y·b): infimum 0, step K; step Y_0 of size e^c | holds | none |
| 1.2 | (a) at heights; transposition | N(((0, 0)), ((0, 1)), (1)) = e, reversed e^(−1); N′ pair value exp(‖ζ − ξ‖²/2), column shift of N′ is a row shift of −u for N: factor e^u | holds | none |
| 1.3, Lean tail and two-step laws | ξ = 0; ξ = 0 with η ≠ 0; ‖ξ‖ = 1, b = 1; (c) at β = β′ = 0 | [b ≤ 0]; [a ≤ 0]·tail(‖η‖, b) for every admissible (q, r); 0.1587 ≤ 0.6065; 1/2 + 1.6487·0.8413 = 1.887 | holds | none |
| 3.1 | max on ℕ²; min(n, 1) on ℕ; the proof of q(n·a) ≥ n·q(a) | 2 > 1 and max(1 + u₁, 1 + u₂) = max(u) + 1; q(2) = 1 ≠ 2; 2^k·q(a) ≤ q(n·a) + (2^k − n)·q(a) | holds | none |
| 3.2, Lean sandwich | L empty; ℕ with q = id, B = {(n, n)}; ℤ with abs | t ≤ 0 = empty sum; Δ = id; (H2) forces (a, w·abs a) ∈ B, then (0, 2w) ∈ B against (H1): vacuous | holds | none |
| 4.2 | affine dependence on ξ; q = 1, ξ − ζ = 1 | positions w_j·ξ_r/ρ_r^(1/2) and the constant are affine in ξ; limit e^(1/2) = 1.6487 | holds | none |
| 4.3 | zero path; heights | 1; e^(c − d) | holds | none |
| 4.4 | one-step path; Gram matrix of (add) | exp((log 2)/2) = 1.414; Gram of (ξ, 0), (0, ξ′), (ξ, ξ′) is ((α, 0, α), (0, β, β), (α, β, α + β)) | holds | none |
| 5.1 | one-step path, norm² log 2, in the Lean definitions | quantile 1 on (0, log 2]; rank 1/2 at level 0, P(Z ≥ 1) = 0.1587 at 0.8326 | holds | none |
| 7.2 | Id(zero, (β)); T(x, x, 0) | L·log e^(β/L) = β; ∫ (tail − [β < 0]) = E(‖x‖Z) = 0 | holds | none |
| 8.1, 8.2 | (link) against 7.2 and 7.3; the ε/2 argument | card ρ·(Ψ − L·log card ρ − L·log samples) → card ρ·L·(log r(s; 1/L) − log card ρ) → icr; "for all L ≥ L₀, for hyperfilter-many j" | holds | none |
| 10.2 | Δ_V(2) at distance 1; one point | F = log 2, one-term soft value log 2 − 0; 0 ≤ −ν = 0 | holds | none |
| 10.3, Summary bullet | T = (12), S = {2, 3}, j = 0; S empty | 2·log 2 + log 3 = 2.4849 = log 12 = h; 0 ≤ h + j since e^h ≥ 1 | holds, sharp | none |
| 11.2 | ((1 1), zero, zero, (0, 0)) and ((ℓ 1), zero, zero, (1, 0)) | icr = 0 and ∫_0^1 1 = 1; both have a unit column | Δ_ℓ = icr fails (prime) | none |
| 11.3, Lean existence | const_0 as F; fields of `IsBinaryModel` against the source structure | chain law at the one-step path asks rank 1/2, const_0 gives 1: not trivially satisfiable; same data and clauses as AAC26 GM/BinaryGaussianModel.lean lines 54–67 | holds | none |

**Sampled locators, opened in the source (15 of 15).** 1.1: GM/Step.lean lines 41–48 (the step lies above K and below every member), line 65 (its size at norm 0); TF/GaussianRealReal.lean line 29. 1.2: TF/TagMatrixIccData.lean lines 19–29 (shift law, the two log-convexities with `Option`, the pair value), 35 (transposition), 55 (pair value with heights). 3.1: UL/GrothendieckAddGroupAddSubmonoid.lean lines 18–31 (the relation, reflexivity, sums, shifts). 4.2: FE/TendstoBound.lean line 18 (log n/2^j → e_i > 0, a functional on ℝ^q with the three conditions; the source states the convergence for tags with nonnegative coordinates, and the README's statement for all ξ rests on the supplier's pair limit, which is for all ξ, ζ). 4.3: FE/TagKroneckerMap.lean lines 97–101, 121, 165; PT/UltrafilterRec.lean lines 23–36. 4.4: FE/TagMove.lean line 29; FE/HyperfilterLeAtTopFinSumFinEquiv.lean lines 23 and 42 (the Gram matrix of (add) entry for entry). 5.1: GM/AevalIff.lean lines 85–88; GM/GramRead.lean lines 42, 54. 7.2: GM/TendstoGtCard.lean line 34. 8.1: FE/Local.lean lines 24–67 (placement, tensor, weights, the curried filter, the five clauses). 8.2: FE/MoveHcolsMatrix.lean line 21 (positively homogeneous flat; the enlargement over (I, ∅) at line 29). 9.1: PV/SInfIntegral.lean lines 16–36. 10.2: PV/VleftIdentityLeRfl.lean line 38. 10.3: PV/VleftIdentityLeRfl.lean line 53 (hypothesis for hypothesis); CH/EquivPermRangeChainData.lean lines 17–25. 11.2: GM/BinaryGaussianModel.lean lines 54–67; UL/ExistsPrimeFunctionalsOfFlatRealization.lean lines 20–36. 11.3: GGE/Diophantine/BinaryGaussianModel.lean line 12. Also opened: 9.2 and 9.3 (PV/VleftIdentityLeRfl2.lean lines 136–257), 3.2 (UL/AddSubmonoid.lean line 99), 6.1 and 6.2 (GM/AevalIff.lean lines 36–80).

**Library declarations opened at the pin.** Mathlib: `Subadditive.lim` and `Subadditive.tendsto_lim` (Analysis/Subadditive.lean); `exists_extension_of_le_sublinear` (Analysis/Convex/Cone/Extension.lean); `Algebra.GrothendieckAddGroup`, the additive form of `Algebra.GrothendieckGroup` (GroupTheory/MonoidLocalization/GrothendieckGroup.lean); `Filter.eventually_curry_iff`, `Filter.curry_le_prod` (Order/Filter/Curry.lean); `Nat.hyperfilter_le_atTop` (Order/Filter/Ultrafilter/Basic.lean); `ProbabilityTheory.measure_ge_le_exp_mul_mgf` (Probability/Moments/Basic.lean); `ProbabilityTheory.mgf_gaussianReal` (Probability/Distributions/Gaussian/Real.lean); `MeasureTheory.Measure.ext_of_complexMGF_eq`, `ProbabilityTheory.eqOn_complexMGF_of_mgf` (Probability/Moments/ComplexMGF.lean); `ProbabilityTheory.multivariateGaussian` (Probability/Distributions/Gaussian/Multivariate.lean); `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`; `padicValRat.mul`. Tau Ceti: `TauCeti.softMaximum` (the logarithm of the exponential sum divided by the scale) and `TauCeti.sup'_le_softMaximum` (nonempty index, positive scale) in Analysis/SpecialFunctions/Log/SoftMaximum.lean.

**Duplication.** No declaration of the Lean file has a same-name or same-statement match in the pinned libraries, and none of its twelve own names occurs in a roadmap on main or at an open head. Subadditive doubling functionals, Euclidean Gaussian functionals and limit functionals of flats occur in no other roadmap. The model clauses and binary models are also stated in EntropyProfilesAndGaussianModelsPartII 3.1, which comes after this roadmap in the merge order and says that this roadmap "is planned to use the definition of a binary model (3.1), and to construct one"; this roadmap cannot cite a later roadmap, states the notion itself and records the second statement in its Scope. The point was answered at the design stage as not actionable in this package, the answer still holds, and it is listed for the human reviewers.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, ArithmeticTensorPrices; shared: the model clauses and binary models, stated here (5.2, 11.2) and as seed models on the binary alphabet in EntropyProfilesAndGaussianModelsPartII 3.1, a later roadmap, so the owner is this one; nothing else shared.

**Supplier order.** Output of the dependency check: `depcheck: 42 roadmaps, 142 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line. No gap and no supplier addition (`additions.json` is empty). Every section number the README cites exists in its supplier at today's head: 13 of RealisationOfMatrixRankFunctionals, 15 of ContinuousRankLatticesAndFiltrations, 2 of its Part II, 23 of EntropyProfilesAndGaussianModels, 5 of its Part II, 1 of SpectralPointsOfPlacedTensors, all compared with the headings of the open heads.

**Cross-roadmap citations of the sections the repair changed.** "Base" is GaussianModelsFromPlanarPrices, read in its accepted design, the only text of it there is.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | GaussianModelsFromPlanarPrices 1.1 | yes | yes | equality tensors, integral tensors, integer restrictions |
| 9.1 | GaussianModelsFromPlanarPrices 2.1 | yes | yes | (mono), (mul), (const); val(1; y) = 0, val ≥ 0, val(c·T; y) = val(T; y) |
| 9.1 (route, Check) | GaussianModelsFromPlanarPrices 2.3(a), 2.3(b) | yes | yes | val(T^⊗n; y) = n·val(T; y); val(Δ_V(M); y) = δ(y)·log card M |
| 9.1 (Check) | GaussianModelsFromPlanarPrices 4.3 | yes | yes | the shared bit of a flat is W |
| 9.2 | GaussianModelsFromPlanarPrices 1.1, 2.1 | yes | yes | as for 9.1 |
| 9.3 | GaussianModelsFromPlanarPrices 2.3 | yes | yes | δ nonnegative and monotone (c), the label law (b), degenerations (g) |
| 9.3 | GaussianModelsFromPlanarPrices 7.1 | yes | yes | the six laws of a leg valuation, (mono) for integer restrictions |

**Completeness.** Every layer has its Dependencies, and every section with a theorem its hypotheses, a locator and a needs line. The Checks of the sampled sections and of Layer 9 were recomputed and are true; each tells the object from a named wrong variant or a degenerate case. No layer is named after a file or folder of the source. No process words, pull-request numbers or machine paths in the README, the Lean file or the manifest. The manifest records the one cited work.

Downstream use: "a binary model exists" (11.3; Downstream consumers), 9 clauses: mass-one system over ℚ → ContinuousRankLatticesAndFiltrations 10.1, 10.2; paths on the binary alphabet → EntropyProfilesAndGaussianModels 1.1, 4.1; L² filtrations → ContinuousRankLatticesAndFiltrations 3.1; column functionals → EntropyProfilesAndGaussianModels 8.1; (move) → 5.2 with RealisationOfMatrixRankFunctionals 1.3 and EntropyProfilesAndGaussianModels 2.1; (normal) → EntropyProfilesAndGaussianModels 10.1; (add) → ContinuousRankLatticesAndFiltrations 7.1; (prod) → ContinuousRankLatticesAndFiltrations 13.3; (prime defect) → EntropyProfilesAndGaussianModels 8.4 with its 9.1. In Lean: `exists_isBinaryModel`, which elaborates with the module and the lattice in `Type`.

Downstream use: "every positively homogeneous flat over ℚ has a realisation" (8.2; Summary), 6 clauses: flat, positive homogeneity → GaussianModelsFromPlanarPrices 3.1; the four model clauses on nonnegative filtrations → 5.2; (link) → 8.1 with 7.3 and GaussianModelsFromPlanarPrices 7.2, 9.1, 9.2. Not in Lean, for the reason the docstring gives, which holds at the pins.

## Not verifiable

- GaussianModelsFromPlanarPrices has no package and no pull request: its sections were read in its accepted design, and a later text of it may renumber them.
- The outlined route steps that the README attributes to the source (the measure identities of 1.3, the finite-stage inequalities of 4.1, the tilted families of 6.3, the label lemmas of 6.4, the key lemma of 10.3, the finite-test functionals of 11.1) were checked as statements of the source files, not re-derived; the source is a Lean development, so its statements are machine-checked over ℚ.
- The statements over every commutative ring (Layers 1 and 5, 6.1, 6.2, 6.4, 7.1, 7.2) and over every field (Layer 4) are the roadmap's own extensions of statements the source has over ℚ; the outlined steps were not re-derived at that generality.
- The locator files of the sections outside the sample that round 2 did not open (the further files of 6.3, 6.4, 10.3 and 11.1) were not opened in this round either.

## Source issues

- none

## For the human reviewers

- Ownership: 5.2 and 11.2 state the clauses and binary models that EntropyProfilesAndGaussianModelsPartII 3.1, an open roadmap later in the merge order, also states and says this roadmap "is planned to use".
- Not tested against a package: the base roadmap GaussianModelsFromPlanarPrices exists only as an accepted design on the board; every "base k.l" citation rests on that text.
- Licence: `exists_addMonoidHom_of_sandwich` follows AAC26 UL/AddSubmonoid.lean line 99 hypothesis by hypothesis, and `gaussianTail` has the body of TF/GaussianRealReal.lean line 23. AAC26 is Apache-2.0; the manifest says no line is reused.
- Generality: the tail and two-step laws are stated in Lean over every commutative ring; AAC26 carries them over ℚ (TF/GaussianRealReal.lean lines 29, 36). The extension is the roadmap's own.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0528dc29e8a8b60b3dbe80444b237328e1b58c7e", "job": "REV-PKG-GaussianModelsFromPlanarPricesPartII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
