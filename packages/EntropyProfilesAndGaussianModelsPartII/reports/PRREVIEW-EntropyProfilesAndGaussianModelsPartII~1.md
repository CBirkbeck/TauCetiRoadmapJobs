# Review of EntropyProfilesAndGaussianModelsPartII (pull request #7129 at 359863a)
**Verdict:** accepted

**Summary.** Accepted: no findings. The mathematics holds up under the checks made: the fifteen sampled source locators state what the README attributes to them, the Checks and worked examples recompute correctly, every supplier section cited exists and states what is used, and the four steps of the existence chain compose in Lean from a binary seed model to a Gaussian geometry over ℚ. There are three small corrections and one format note, none blocking. Two of the small corrections are on the pull request's description and one is on the module docstring of `Suggested.lean`. Nothing is left for a human to decide.

## C01 — The description presents planned roadmaps as existing, and states the central limit theorem more broadly than the README

In the paragraph "Why Tau Ceti wants it", the sentence "ArithmeticGaussianGeometries and its Part II take Gaussian geometries, representing pairs, the renaming action and the existence chain from here, passing them to HeightsOfFilteredBinaryForms" and the clauses after it use the present tense. None of ArithmeticGaussianGeometries, its Part II, ArakelovDegreesOnArithmeticGaussianGeometries, PrimePowerFiltrationSystems, HeightsOfFilteredBinaryForms or GaussianModelsFromPlanarPricesPartII is on main or in an open pull request. The README's Downstream consumers correctly says each "is planned to use". Would "are planned to take …", "are planned to build on …" and "is planned to construct …" read better?

In the same paragraph, "The central limit theorem extends Tau Ceti's multivariate Lindeberg–Feller theorem to test functions of quadratic growth" suggests a general triangular-array statement. 1.2 states it only for weighted sums of independent copies of one law, and the README's Scope says "1.2 owns only that corollary". A wording that matches the head would be: "For weighted sums of independent copies of one law, the central limit theorem adds to Tau Ceti's multivariate Lindeberg–Feller theorem the convergence of integrals of test functions of quadratic growth."

## C02 — The description's paragraph on dependencies promises a list that is not there, and misdescribes the other roadmaps named

"Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." is followed by no list. The next sentences then say that "everything else named in the README is a consumer, not a prerequisite". But the README's Scope and ownership also names roadmaps only for comparison. Among them are MartingaleCentralLimitTheorem, ClassicalErgodicTheory 4.1, StandardDistributions 7.12, BanachValuedMartingales and ExactPenalties, which is an open pull request of another author. Either list the suppliers (EntropyProfilesAndGaussianModels, ContinuousRankLatticesAndFiltrations and its Part II, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, and on main MathematicalStatisticsAsymptotic, EntropyAndSourceCoding, ProbabilisticAndMetricNumberTheory), or drop the parenthesis and write "the other roadmaps the README names are planned consumers or neighbours named for comparison".

## C03 — The module docstring of `Suggested.lean` says the paths and filtrations come from the base's companion file, and undercounts the notions formalised from prose

The first bullet says: "Coordinate alphabets, partitions, paths, filtrations and entropy profiles are restated from the companion file of EntropyProfilesAndGaussianModels with the same bodies". It then says "Five notions" have no companion definition. The base's companion file declares neither `Alphabet.IsNonnegFiltration`, `Alphabet.IsFinitelySupported`, `Alphabet.pathLift`, `Alphabet.oneStepPath`, `Alphabet.pathTransport` nor `Alphabet.pathFamilySum`. Nor does it declare the nineteen further notions formalised here from the base's prose: `Alphabet.BlockCopyDatum`, `Alphabet.ColumnMap`, CA, PD, GF, pair, scale, unit, `Alphabet.colRankMap`, `HasGaussianQuadrants`, `Alphabet.binary`, `Alphabet.mixed` and the others. So a reader who checks the restated definitions against the companion file finds twenty-five with no counterpart. The definitions that do have one agree with it exactly (38 compared). The README's Conventions (Formal statements) already lists these base notions correctly. The repair is one clause in the docstring, for example "…; the base notions that the base states in prose only (README, Conventions) are formalised here as well".

## N01 — 11.2(b) could cite the Tau Ceti lemma that does its first step

Tau Ceti has `IsFoelner.tendsto_card_smul_symmDiff_div_card` (`TauCeti/GroupTheory/Amenable/Foelner.lean`). It turns a counting-measure Følner family of finite sets into real cardinality ratios tending to 0, which is the first step of the route of 11.2(b). Would you cite it there and under From Tau Ceti?

## Verified sound

| statement | instances tried | values computed (left / right) | result |
| --- | --- | --- | --- |
| 1.1 weighted law | w = (1/√2, 1/√2), μ Rademacher; w = (1) | μ_w = (δ_(−√2) + 2δ_0 + δ_(√2))/4, variance (2+2)/4 = 1 = Var μ; w = (1) gives μ | holds; Check true |
| 1.2 headline (Lean `tendsto_integral_weightedLaw`) | f = ‖z‖²; μ = δ_0; density ∝ (1+abs z)^(−4) | ∫f dμ_w = tr Σ for all i = limit; δ_0 both sides f(0); E abs(z)³ = ∞ on the left for every W | holds; cubic growth fails, as the Check says |
| 1.3 planar case | Σ = [[1,1],[1,1]]; Σ₁₁ = 0 | p = q = 1, r = 0, γ = law of (Z, Z); Σ₁₂² ≤ 0·Σ₂₂ forces Σ₁₂ = 0, (0, √Σ₂₂, 0) admissible | holds |
| 2.1 entropy distance | J = {0,1}, π_{0}, π_{1}; Rokhlin comparison | e = 2(log 2)^(1/2) ≈ 1.665; ρ = 2 log 2: ρ^(1/2) ≈ 1.177 ≤ 1.665 ≤ (2ρ)^(1/2) ≈ 1.665 | holds (upper bound attained) |
| 2.2 inner estimate (sample) | I = {0}, J = {0,1}, disagreement 1/4; I = ∅ | H(L,L′) = 1.040, H(L′) = 0.562: H(L|L′) = 0.477, H(L′|L) = 0.347 ≤ h(1/4) = 0.562; I = ∅ forces Y = ⊤, e = 0 | holds |
| 3.1 seed models (sample) | v = (0); identity systems | (move) both sides 0; J(Id) = Σ(m(F x_j) + β_j), so diag iff m(F x) = 0 | matches source structure GaussianSeedModel |
| 3.2 lift identity | x = zero, ϱ > 0; ϱ = 0 | L^I_ϱ zero = D_ϱ F(π_I) (both ⊥, π_I on (0, ϱ], ⊤); I = ∅: both sides const_0 | holds |
| 3.4 star limit (sample) | v = (1 1) | allocations (λ, 1−λ), E = negMulLog λ + negMulLog(1−λ), 0 at λ = 0, log 2 at 1/2 | matches source `sumBound_28` hypotheses and conclusion |
| 4.1 dyadic letters | size 3, k = 2, k′ = 3; k = 0 | letters 0,0,1,2 and 0,0,0,1,1,1,2,2; one mismatch 1/8 ≤ 3/4; k = 0: counts 1, 0 within ⌊1/s⌋, ⌈1/s⌉ | holds |
| 4.2 seed values (sample) | A = A′; x = zero (T = 0) | distance 0; x∘A = zero both, bound 0·ε = 0 | matches source `distBound_82`, input lemma `distLeMul_28` |
| 4.3 headline (Lean `exists_of_countable`) | bin(n,0) = n on I; mixed alphabet | approx_k identity on I, F∞ = F there; `Countable` instance for ℕ×ℕ found in probe | holds; source does binary → mixed only, as stated |
| 5.1 Gaussian geometry (sample) | trivial block datum; mass 2 | pow_c(x) = Σ x_j; W ⊠ W gives 2 ≠ 4, no independent families | matches source GaussianGeometry over a field |
| 5.3 opposite pair | I = {(0,0)} | ‖·‖² = log 2 each, pairing −log 2: log 2 + log 2 − 2 log 2 = 0 | holds |
| 5.4 entropy formulas | I = {(0,0),(0,1)}; Y ≤ Y′ | d² = 2 log 2 ≤ e² = 4 log 2; comparable case d² = H(Y) − H(Y′) = e² | holds |
| 5.5 fixed filtrations | const_c; 7.3(b) with const_0 slots | m(const_c) = c; d(z, g·z)² = ‖z‖² + ‖z‖² − 2m² = 2d(z, const_m)²; bound (2 + √2)ε | holds |
| 6.1 flowing families (sample) | A = {a₀}, σ = id | (f5) asks rel(o, o) = s, 0 ≠ s for s > 0 | matches source structure (fields for f1–f5, chain, tails) |
| 6.2 shift-preorder lattice system (sample) | κ empty | v[U∘l] = 0, index −card(ρ)φ = r_φ − card(ρ)φ with r_φ = 0 by (r1) | matches source `LamSubMonoShiftData` |
| 6.3 closed realisation | T = ℝ example, v = (1), φ = 0 | r_0((1),(x)) = ∫_(−∞)^0 1[t ≥ −x] dt = max(0, x) both sides | holds; consequence rel(v[U∘l], U(o_φ)^ρ) = r_φ recomputed |
| 6.4 closed realisation of f (sample) | Id((x),(β)); x = zero | ind = β; ind(scale_(−β) o) = β agrees with ind(scale_φ o) = −φ; r_φ((1),(x,β)) = f(T) − ϑ ∈ [0, G(‖x‖, ϑ)] | holds; source route uses GF only through the pair bound |
| 6.5 scalar laws (sample) | q = 0; q = 1, t = 0 | 0·o = 0 ≠ scale_t(o); identity scaling | holds; source uses (1 1) for (b), only unit for (c) |
| 7.2 headline (Lean `exists_isRepresentation`) | Q = {zero}, J = icr(v, const_0, β) | J(T(zero,zero,ϑ)) = max(ϑ,0) = ϑ + G(0,ϑ); field system ℚ, F ≡ const_0, steps W, 0 dense; local rank 1/2 vs 1 | holds |
| 8.1 laws | x = x′ = zero; d_I = 1 | J(T) = ϑ + max(−ϑ,0) = max(ϑ,0); G(1,0) ≈ 0.399 ≤ 1; 4∫G = 2E max(dZ,0)² = d² | holds |
| 8.3 headline (sample, Lean `tendsto_rel_wordValue`) | F ≡ const_0 without pair; F_i(x) = const_(−1/i) | icr error ≤ card(κ)/i; word (x,0): rank 0 for F_i, 1 for F; pair fails: 0 vs ‖x‖/√(2π) | holds; controls true; matches source `tendstoGt_8` |
| 8.4 headline (Lean `rel_colSpan_eq`) | zero-pattern control x_(a₀) = zero, x′ = y | J(s′) = J(s) + card(ρ)·m(F y) = J(s); rank (F y)_0 = 1/2 vs 1 | holds; hypothesis needed |
| 8.5 headline (Lean `exists_action`) | g = 1; renaming on a disjoint set | φ_1 = id; g·x = x, steps fixed | holds; matches source `subEqApp` |
| 9.3 lift limit (sample) | x′ = zero; σ = 0; criterion | F x ∗ const_0 = F x; ‖w‖² = ‖x‖² + ‖x′‖² = ‖Fx ∗ Fx′‖², pairings ≥ ‖x‖², ‖x′‖² | holds; matches source |
| 9.5 headline (Lean `exists_isRepresentedModel`) | pair along lifts; Lean composition | ϑ + G(d_I(Lx, Lx′), ϑ) constant in ϱ; 4.3 → 9.5 → 11.4 → 11.5 composes in probe | holds |
| 10.1 weighted copy law (sample) | one copy; x = x′ | both sides ν_(Fx,Fx′); weighted N(0, ‖x‖²) with Σw² = 1 is N(0, ‖x‖²) | holds; matches source |
| 11.1 transport (sample) | one block; two blocks to one target | h = g_p; h·π_(A₁) = h·π_(A₂) with π_(A₁) ≠ π_(A₂) impossible | holds; matches source on mixed alphabet |
| 11.2 Følner weights | D_2 = {1,2,4}; D_i = {1}; 216 | 1/3 = 1/(2+1); abs(2D∆D) = 2; Σw² = 1/3 + 2/6 + 4/12 = 1; ratio 2; 16 divisors | holds; `IsFoelner` statement typechecks |
| 11.4 headline (Lean `exists_isPowerInvariantModel`) | hyperfilter; i = 1 | hyperfilter ≥ cofinite = atTop on ℕ; D_1 = {1}, all pieces unmatched | holds |
| 11.5 headline (Lean `exists_isGaussianGeometry`) | trivial datum; zero family | both sides rank Σ v_i (F Σ_j x_ij); pow_c(zero) = zero, ‖pow_c x‖ = ‖Σ x_j‖ | holds |
| C03 docstring | restated definitions against companion files | 38 restated bodies identical; 25 base prose-only notions have no companion | docstring inaccurate; README correct |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | EntropyProfilesAndGaussianModels 4.7 | yes | yes |  |
| 1.2 | MathematicalStatisticsAsymptotic 1.2 | yes | yes | Lindeberg–Feller on EuclideanSpace, singular S allowed; TauCeti.tendstoInDistribution_sum_of_lindeberg at the pin |
| 1.3 | EntropyProfilesAndGaussianModels 10.1 | yes | yes |  |
| 2.1 | EntropyProfilesAndGaussianModels 3.1–3.3 | yes | yes |  |
| 2.1 | ProbabilisticAndMetricNumberTheory 5.1a | yes | yes | finite-label entropy and chain rule (main) |
| 2.2 | EntropyAndSourceCoding 1.3 | yes | yes | Fano H(X|Y) ≤ h(Pₑ)+Pₑ log(|A|−1); the route's weaker δ·log #Ω_I follows (main) |
| 3.1 | EntropyProfilesAndGaussianModels 4.1 | yes | yes |  |
| 3.1 | EntropyProfilesAndGaussianModels 7.1 | yes | yes |  |
| 3.1 | EntropyProfilesAndGaussianModels 8.1 | yes | yes |  |
| 3.1 | EntropyProfilesAndGaussianModels 8.4 | yes | yes |  |
| 3.1 | EntropyProfilesAndGaussianModels 9.1 | yes | yes |  |
| 3.1 | EntropyProfilesAndGaussianModels 10.1 | yes | yes |  |
| 3.1 | EntropyProfilesAndGaussianModels 9.3 | yes | yes | Check only |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 3.1 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes |  |
| 3.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes |  |
| 3.2 | EntropyProfilesAndGaussianModels 4.2 | yes | yes |  |
| 3.2 | EntropyProfilesAndGaussianModels 5.3 | yes | yes |  |
| 3.2 | EntropyProfilesAndGaussianModels 10.3 | yes | yes |  |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes | (b) ⟨a·x, b·y⟩ = ab⟨x, y⟩ |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | (a) norm of ⊞ and (f) criterion ‖w‖ ≤ ‖x⊞y‖, ‖x⊞y‖² ≤ ⟨w,x⟩+⟨w,y⟩ |
| 3.3 | EntropyProfilesAndGaussianModels 8.3–8.5 | yes | yes |  |
| 3.3 | EntropyProfilesAndGaussianModels 9.5 | yes | yes |  |
| 3.3 | EntropyProfilesAndGaussianModels 9.6 | yes | yes |  |
| 3.3 | EntropyProfilesAndGaussianModels 10.3 | yes | yes |  |
| 3.4 | EntropyProfilesAndGaussianModels 8.2 | yes | yes |  |
| 4.1 | EntropyProfilesAndGaussianModels 1.1 | yes | yes |  |
| 4.1 | EntropyProfilesAndGaussianModels 1.2 | yes | yes |  |
| 4.1 | EntropyProfilesAndGaussianModels 4.1 | yes | yes |  |
| 4.2 | EntropyProfilesAndGaussianModels 5.3 | yes | yes |  |
| 4.2 | EntropyProfilesAndGaussianModels 10.3 | yes | yes |  |
| 4.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes |  |
| 4.2 | ContinuousRankLatticesAndFiltrations 5.2 | yes | yes |  |
| 4.3 | EntropyProfilesAndGaussianModels 5.3 | yes | yes |  |
| 4.3 | EntropyProfilesAndGaussianModels 8.7 | yes | yes |  |
| 4.3 | EntropyProfilesAndGaussianModels 9.3 | yes | yes |  |
| 4.3 | EntropyProfilesAndGaussianModels 10.1 | yes | yes |  |
| 4.3 | ContinuousRankLatticesAndFiltrations 4.1 | yes | yes |  |
| 4.3 | ContinuousRankLatticesAndFiltrations 5.2 | yes | yes |  |
| 4.3 | ContinuousRankLatticesAndFiltrations 6.2 | yes | yes | completeness of L² filtrations |
| 4.3 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes |  |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 4.3 | RealisationOfMatrixRankFunctionals 3.3 | yes | yes |  |
| 5.1 | EntropyProfilesAndGaussianModels 2.2 | yes | yes |  |
| 5.1 | EntropyProfilesAndGaussianModels 4.2 | yes | yes |  |
| 5.1 | EntropyProfilesAndGaussianModels 4.6 | yes | yes |  |
| 5.1 | EntropyProfilesAndGaussianModels 10.1 | yes | yes |  |
| 5.1 | EntropyProfilesAndGaussianModels 10.2 | yes | yes |  |
| 5.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 5.1 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes | rank-preserving morphisms and actions |
| 5.1 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes | Check only |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes |  |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 5.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes |  |
| 5.2 | EntropyProfilesAndGaussianModels 4.4 | yes | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | (d) rank-preserving actions: isometries preserving ∗ and joint rank measures |
| 5.3 | EntropyProfilesAndGaussianModels 4.5 | yes | yes |  |
| 5.3 | EntropyProfilesAndGaussianModels 5.3 | yes | yes |  |
| 5.3 | EntropyProfilesAndGaussianModels 5.5 | yes | yes |  |
| 5.3 | EntropyProfilesAndGaussianModels 8.5 | yes | yes |  |
| 5.3 | EntropyProfilesAndGaussianModels 10.3 | yes | yes |  |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 9.1 | yes | yes |  |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 9.2 | yes | yes | (b) pairing-sum test and (d) cancellation set stable under ∗ |
| 5.4 | EntropyProfilesAndGaussianModels 2.3 | yes | yes |  |
| 5.4 | EntropyProfilesAndGaussianModels 3.3 | yes | yes |  |
| 5.4 | EntropyProfilesAndGaussianModels 4.5 | yes | yes |  |
| 5.4 | EntropyProfilesAndGaussianModels 4.7 | yes | yes |  |
| 5.4 | EntropyProfilesAndGaussianModels 5.3 | yes | yes |  |
| 5.5 | EntropyProfilesAndGaussianModels 2.4 | yes | yes |  |
| 5.5 | EntropyProfilesAndGaussianModels 7.1 | yes | yes |  |
| 5.5 | EntropyProfilesAndGaussianModels 7.3 | yes | yes | 7.3(b) with const_0 slots gives d(z,g·z)² = 2(‖z‖²−m(z)²) |
| 5.5 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes |  |
| 5.5 | ContinuousRankLatticesAndFiltrations 5.2 | yes | yes |  |
| 5.5 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | (a) finite-step approximants with values of y, ⊤, ⊥ |
| 5.5 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes |  |
| 5.5 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes |  |
| 6.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 3.1 | yes | yes |  |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 3.3 | yes | yes |  |
| 6.1 | RealisationOfMatrixRankFunctionals 2.1 | yes | yes |  |
| 6.1 | RealisationOfMatrixRankFunctionals 3.3 | yes | yes |  |
| 6.1 | RealisationOfMatrixRankFunctionals 3.4 | yes | yes |  |
| 6.2 | RealisationOfMatrixRankFunctionals 2.3 | yes | yes |  |
| 6.2 | RealisationOfMatrixRankFunctionals 9.1 | yes | yes |  |
| 6.2 | RealisationOfMatrixRankFunctionals 9.4 | yes | yes | complete strict measured system with rel(v[U∘l], O_φ^ρ) = r_φ |
| 6.2 | RealisationOfMatrixRankFunctionals 9.5 | yes | yes |  |
| 6.2 | LatticeSystemsWithRealScalingAndPlaces 3.1–3.3 | yes | yes |  |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 3.2 | yes | yes |  |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 4.1 | yes | yes |  |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 4.3 | yes | yes |  |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 10.1 | yes | yes | route outlined there; disclosed in Conventions (Routes) |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 4.5 | yes | yes | Check only |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 6.1 | yes | yes | Check only |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 6.3 | RealisationOfMatrixRankFunctionals 9.5 | yes | yes |  |
| 6.4 | EntropyProfilesAndGaussianModels 4.2 | yes | yes |  |
| 6.4 | EntropyProfilesAndGaussianModels 5.3 | yes | yes |  |
| 6.4 | EntropyProfilesAndGaussianModels 5.5 | yes | yes |  |
| 6.4 | EntropyProfilesAndGaussianModels 8.1–8.6 | yes | yes |  |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 4.1 | yes | yes |  |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 4.3 | yes | yes |  |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 3.2 | yes | yes | Check only |
| 6.4 | RealisationOfMatrixRankFunctionals 9.1 | yes | yes | (r8) is the limit φ → −∞, matching ϑ = −φ−β → +∞ |
| 6.5 | EntropyProfilesAndGaussianModels 8.1 | yes | yes |  |
| 6.5 | EntropyProfilesAndGaussianModels 8.4 | yes | yes |  |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 3.2 | yes | yes |  |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 3.3 | yes | yes |  |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 4.1–4.4 | yes | yes |  |
| 6.5 | RealisationOfMatrixRankFunctionals 3.4 | yes | yes |  |
| 6.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 7.1 | EntropyProfilesAndGaussianModels 8.5 | yes | yes |  |
| 7.1 | EntropyProfilesAndGaussianModels 9.1 | yes | yes |  |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes |  |
| 7.1 | ContinuousRankLatticesAndFiltrations 12.5 | yes | yes | closure of a generated family is a finite-mass system |
| 7.2 | EntropyProfilesAndGaussianModels 4.2 | yes | yes |  |
| 7.2 | EntropyProfilesAndGaussianModels 8.3–8.5 | yes | yes |  |
| 7.2 | EntropyProfilesAndGaussianModels 9.1 | yes | yes |  |
| 7.2 | EntropyProfilesAndGaussianModels 10.1 | yes | yes |  |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 4.2 | yes | yes |  |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 4.4 | yes | yes |  |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 5.1 | yes | yes |  |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 5.3 | yes | yes |  |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 9.1–9.3 | yes | yes | 9.3(b) needs the trivial scalar condition, supplied by 6.5(c) |
| 7.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 7.2 | ContinuousRankLatticesAndFiltrations 12.5 | yes | yes |  |
| 8.1 | EntropyProfilesAndGaussianModels 5.3 | yes | yes |  |
| 8.1 | EntropyProfilesAndGaussianModels 5.5 | yes | yes |  |
| 8.1 | EntropyProfilesAndGaussianModels 8.4 | yes | yes |  |
| 8.1 | EntropyProfilesAndGaussianModels 9.3 | yes | yes |  |
| 8.1 | EntropyProfilesAndGaussianModels 9.4 | yes | yes |  |
| 8.1 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes |  |
| 8.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes |  |
| 8.2 | EntropyProfilesAndGaussianModels 8.7 | yes | yes |  |
| 8.3 | EntropyProfilesAndGaussianModels 9.7 | yes | yes | route outlined there; disclosed in Conventions (Routes) |
| 8.3 | EntropyProfilesAndGaussianModels 9.3 | yes | yes | Check only |
| 8.3 | EntropyProfilesAndGaussianModels 9.4 | yes | yes | Check only |
| 8.3 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes |  |
| 8.3 | RealisationOfMatrixRankFunctionals 3.2 | yes | yes | over ℚ integer matrices suffice (its Check) |
| 8.4 | EntropyProfilesAndGaussianModels 9.7 | yes | yes |  |
| 8.4 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | Check only |
| 8.4 | EntropyProfilesAndGaussianModels 9.4 | yes | yes | Check only |
| 8.5 | RealisationOfMatrixRankFunctionals 2.1 | yes | yes |  |
| 8.5 | RealisationOfMatrixRankFunctionals 3.1 | yes | yes |  |
| 8.5 | RealisationOfMatrixRankFunctionals 3.3 | yes | yes |  |
| 8.5 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes |  |
| 8.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 8.5 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes |  |
| 8.5 | ContinuousRankLatticesAndFiltrations 12.5 | yes | yes |  |
| 8.5 | EntropyProfilesAndGaussianModels 8.3 | yes | yes |  |
| 8.5 | EntropyProfilesAndGaussianModels 4.4 | yes | yes | Check only |
| 9.1 | EntropyProfilesAndGaussianModels 8.4 | yes | yes |  |
| 9.1 | EntropyProfilesAndGaussianModels 8.5 | yes | yes |  |
| 9.2 | EntropyProfilesAndGaussianModels 4.4 | yes | yes |  |
| 9.2 | EntropyProfilesAndGaussianModels 4.5 | yes | yes |  |
| 9.2 | EntropyProfilesAndGaussianModels 5.3 | yes | yes |  |
| 9.2 | EntropyProfilesAndGaussianModels 8.4–8.6 | yes | yes |  |
| 9.2 | EntropyProfilesAndGaussianModels 9.5 | yes | yes |  |
| 9.3 | EntropyProfilesAndGaussianModels 4.5 | yes | yes |  |
| 9.3 | EntropyProfilesAndGaussianModels 5.3 | yes | yes |  |
| 9.3 | EntropyProfilesAndGaussianModels 5.5 | yes | yes |  |
| 9.3 | EntropyProfilesAndGaussianModels 7.3 | yes | yes |  |
| 9.3 | EntropyProfilesAndGaussianModels 10.3 | yes | yes |  |
| 9.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes |  |
| 9.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | (e) Lipschitz bound and (f) criterion |
| 9.4 | EntropyProfilesAndGaussianModels 4.3–4.5 | yes | yes |  |
| 9.4 | EntropyProfilesAndGaussianModels 7.1 | yes | yes |  |
| 9.4 | EntropyProfilesAndGaussianModels 7.4 | yes | yes | route outlined there; disclosed in Conventions (Routes) |
| 9.4 | EntropyProfilesAndGaussianModels 9.4 | yes | yes |  |
| 9.4 | EntropyProfilesAndGaussianModels 9.5 | yes | yes |  |
| 9.4 | EntropyProfilesAndGaussianModels 10.3 | yes | yes |  |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.4 | yes | yes |  |
| 9.4 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes |  |
| 9.5 | EntropyProfilesAndGaussianModels 8.5 | yes | yes |  |
| 10.1 | EntropyProfilesAndGaussianModels 4.7 | yes | yes |  |
| 10.1 | EntropyProfilesAndGaussianModels 7.1 | yes | yes |  |
| 10.1 | EntropyProfilesAndGaussianModels 7.3 | yes | yes |  |
| 10.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | (d) actions preserve joint rank measures |
| 10.2 | EntropyProfilesAndGaussianModels 4.7 | yes | yes |  |
| 10.2 | EntropyProfilesAndGaussianModels 5.5 | yes | yes |  |
| 10.2 | EntropyProfilesAndGaussianModels 8.4–8.6 | yes | yes |  |
| 10.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes |  |
| 10.3 | EntropyProfilesAndGaussianModels 4.7 | yes | yes |  |
| 10.3 | EntropyProfilesAndGaussianModels 10.2 | yes | yes |  |
| 10.3 | EntropyProfilesAndGaussianModels 10.4 | yes | yes |  |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 11.1 | EntropyProfilesAndGaussianModels 1.2 | yes | yes |  |
| 11.1 | EntropyProfilesAndGaussianModels 2.1 | yes | yes |  |
| 11.1 | EntropyProfilesAndGaussianModels 2.2 | yes | yes |  |
| 11.1 | EntropyProfilesAndGaussianModels 4.1 | yes | yes |  |
| 11.2 | EntropyProfilesAndGaussianModels 4.7 | yes | yes |  |
| 11.3 | EntropyProfilesAndGaussianModels 4.5–4.7 | yes | yes |  |
| 11.3 | EntropyProfilesAndGaussianModels 5.5 | yes | yes |  |
| 11.3 | EntropyProfilesAndGaussianModels 8.3 | yes | yes |  |
| 11.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 11.5 | EntropyProfilesAndGaussianModels 4.6 | yes | yes |  |
| 11.5 | EntropyProfilesAndGaussianModels 5.5 | yes | yes |  |
| 11.5 | EntropyProfilesAndGaussianModels 10.1 | yes | yes |  |
| 11.5 | EntropyProfilesAndGaussianModels 10.2 | yes | yes |  |

Downstream use: binary seed model → Gaussian geometry over ℚ, 6 clauses: binary seed model → 3.1 `Alphabet.IsSeedModel` on `Alphabet.binary`; mixed seed model → 4.3 `exists_of_countable`; represented model → 9.1/9.5; power-invariant model → 11.3/11.4; Gaussian geometry → 5.1 `Alphabet.IsGaussianGeometry`, 11.5; systems and filtrations → ContinuousRankLatticesAndFiltrations 3.1, 10.1, base 4.6, 10.1 (composed in a Lean probe).
Downstream use: representation theorem, 6 clauses: closure conditions → base 8.5 `Alphabet.IsStablePathPredicate`; CA → base 8.3 `Alphabet.SatisfiesColumnAxioms`; pair, scale, unit → base 8.4; mass-one system → ContinuousRankLatticesAndFiltrations 10.1; representing pair → 3.1 `Alphabet.IsRepresentation`; step generation → ContinuousRankLatticesAndFiltrations 9.4, 12.5 (`generatedFamily`, `IsRankDense`, `Alphabet.stepSet`).
Downstream use: action on a step-generated system, 4 clauses: representation → 3.1; CA and pair → base 8.3, 8.4; step generation → `IsRankDense`; rank-preserving action → ContinuousRankLatticesAndFiltrations 12.1 (`IsRankPreservingAction`).

- Source locators checked against the text: the 15 sampled sections (30 AAC26 files at commit 91ea0fd, read in full where cited); no locator is flagged unverified in the README.
- Library declarations opened at the pins: Tau Ceti `TauCeti.tendstoInDistribution_sum_of_lindeberg`, `TauCeti.tendstoInDistribution_sum_smul_of_tendsto_vecMulVec` (Probability/CentralLimitTheorem/Multivariate.lean), `TauCeti.exists_setLIntegral_le_of_tendsto_lintegral`, `TauCeti.tendsto_lintegral_of_forall_exists_setLIntegral_le` (MeasureTheory/Measure/FiniteMeasure/UniformIntegrable.lean), `TauCeti.labelEntropy_pair_eq_add`, `TauCeti.labelEntropy_pair_eq_add_iff_indepFun`, `TauCeti.condLabelEntropy` (InformationTheory/LabelEntropy.lean), the Rokhlin distance file, `IsFoelner.tendsto_card_smul_symmDiff_div_card`; Mathlib `IsFoelner`, `Units.posSubgroup`, `Rat.instMeasurableSpace` (⊤), `IsCompact.ultrafilter_le_nhds` (alias), `Ultrafilter.of`, `Filter.hyperfilter`, `Nat.cofinite_eq_atTop`, `Nat.pair_eq_pair`, `Nat.left_le_pair`, `Real.binEntropy_continuous`, `Real.continuous_negMulLog`, `ProbabilityTheory.covarianceBilin`, `ProbabilityTheory.multivariateGaussian`, `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`, `MeasureTheory.tendsto_integral_of_dominated_convergence`: all present.
- Cross-roadmap citations resolved: 202 rows above, all found and stating what is used (suppliers at their open heads, three on main); roadmaps named only for comparison exist (ExactPenalties as an open pull request).
- Restated definitions: 38 declarations of `Suggested.lean` compared with the companion files of the base, ContinuousRankLatticesAndFiltrations, its Part II and RealisationOfMatrixRankFunctionals: identical bodies.
- Ownership: the board's design target for RealisationOfMatrixRankFunctionalsPartII defers its filed §§1(b), 3, 4, 5, 8(a), 8(c) to 6.1–6.5 here, and owns what the README leaves to it; no second owner.
- Automatic checks: all passed. Elaboration: `lake env lean` on `Suggested.lean`, 9 `sorry` warnings and nothing else; `#check @name` of the 9 theorems and 4 key definitions in one file: every binder present, types as the README states. Probes (existence-chain composition, `IsFoelner` for the positive rationals) elaborate.
- Padding: none; the 9 sorried theorems are existence and convergence statements that no single tactic closes (decided by reading).
- Dependency check: `depcheck: 39 roadmaps, 130 edges, 0 problem(s)`.

Overlap check: read EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII (open), ChannelCoding, EntropyAndSourceCoding (main); shared: the closed-system realisation and scalar laws from dense generation (6.1–6.5), which RealisationOfMatrixRankFunctionals assigns to its planned Part II and whose board design target defers to this roadmap: owner this roadmap; nothing else shared.

Source independence: 20 passages compared with 1 source (15 sampled statements, 5 docstrings and route paragraphs), none shared beyond the source's model names and axiom labels the README credits; largest share AAC26, 100 of 100 file locators (61 files); contents compared with AAC26's folder tree (SRI, CLM, GM, PP, FM, TFR): independent, layers follow the existence chain, not the folders.

Research link: the headline targets are the Gaussian-model chain, representation theorem and rigidity of the Alpöge–Anonymous–Claude Lean development (AAC26, 2026, project 11-abc-roth-subspace-class-groups; read in GM/GaussianGeometry.lean, SRI/SubEqApp.lean, CLM/CastGtNeSec.lean), on which its arithmetic Gaussian geometries rest; Layer 1 is a corollary of Lindeberg–Feller. Rests on the README and the source read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the Alpöge–Anonymous–Claude proofs") meets published mathematics, personal mathematics and fit: seed models, representation, rigidity, Gaussian geometries and the chain are AAC26's (read at 91ea0fd). Field: probability and lattice theory. No author name matches CBirkbeck. The ring, alphabet and Følner generalisations extend carried notions.

## Not verifiable

- none: every sampled locator was read at commit 91ea0fd of the source.

## Source issues

- none

## For the human reviewers

- none
