# Review of EntropyProfilesAndGaussianModelsPartII (pull request #7129 at 359863a)
**Verdict:** accepted

**Summary.** Accepted: no findings. The head and the description are the ones the previous review read, so its three small corrections and its format note are not yet applied and are repeated below. This round checked a different sample of fifteen sections against the source, recomputed every Check, and re-read every cited supplier section at its present head: the mathematics holds. There are three small corrections and two format notes, none blocking, and one licence question for the human reviewers.

## C01 — The description presents planned roadmaps as existing, and states the central limit theorem more broadly than the README

Not changed since the previous review. In "Why Tau Ceti wants it", the sentence "ArithmeticGaussianGeometries and its Part II take Gaussian geometries, representing pairs, the renaming action and the existence chain from here" and the clauses after it are in the present tense. None of ArithmeticGaussianGeometries, ArakelovDegreesOnArithmeticGaussianGeometries, PrimePowerFiltrationSystems, HeightsOfFilteredBinaryForms or GaussianModelsFromPlanarPricesPartII is on main or in an open pull request. The README's Downstream consumers says each "is planned to use"; the description would be right with the same wording ("are planned to take …", "is planned to construct …").

In the same paragraph, "The central limit theorem extends Tau Ceti's multivariate Lindeberg–Feller theorem to test functions of quadratic growth" reads as a statement about triangular arrays. 1.2 is stated for weighted sums of independent copies of one law, and the README's Scope says "1.2 owns only that corollary". A wording that matches: "For weighted sums of independent copies of one law, the central limit theorem adds to Tau Ceti's multivariate Lindeberg–Feller theorem the convergence of integrals of test functions of quadratic growth."

## C02 — The description's paragraph on dependencies announces a list it does not give, and calls every other roadmap a consumer

Not changed since the previous review. "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." is followed by no list, and "everything else named in the README is a consumer, not a prerequisite" is not what the README shows: its Scope and ownership names MartingaleCentralLimitTheorem, ClassicalErgodicTheory 4.1, StandardDistributions 7.12, BanachValuedMartingales and others only to mark a boundary. Either list the suppliers (EntropyProfilesAndGaussianModels, ContinuousRankLatticesAndFiltrations and its Part II, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces; on main MathematicalStatisticsAsymptotic, EntropyAndSourceCoding, ProbabilisticAndMetricNumberTheory), or drop the parenthesis and write "the other roadmaps the README names are planned consumers or neighbours named for comparison".

## C03 — The module docstring of `Suggested.lean` undercounts the notions it formalises from prose

Not changed since the previous review. The first bullet of the conventions says that coordinate alphabets, partitions, paths, filtrations and entropy profiles are "restated from the companion file of EntropyProfilesAndGaussianModels with the same bodies", and that "Five notions" have no companion definition. Compared with the suppliers' companion files at their present heads, 38 definitions are restated with identical bodies, and 25 more have no counterpart there: `Alphabet.IsNonnegFiltration`, `Alphabet.IsFinitelySupported`, `Alphabet.pathLift`, `Alphabet.oneStepPath`, `Alphabet.pathTransport`, `Alphabet.pathFamilySum`, `Alphabet.BlockCopyDatum`, `Alphabet.ColumnMap`, the axiom packages CA, PD, GF, pair, scale and unit, `Alphabet.colRankMap`, `HasGaussianQuadrants`, `Alphabet.binary`, `Alphabet.mixed` and the rest. A reader who checks these against the base's file finds nothing. The README's Conventions (Formal statements) already lists them correctly as "the base notions that the base states in prose only"; one clause to the same effect in the docstring repairs it.

## N01 — 11.2(b) could cite the Tau Ceti lemma that does its first step

Not changed since the previous review. `IsFoelner.tendsto_card_smul_symmDiff_div_card` (`TauCeti/GroupTheory/Amenable/Foelner.lean`) turns a counting-measure Følner family of finite sets into real cardinality ratios tending to 0, the first step of the route of 11.2(b). Would you cite it there and under From Tau Ceti?

## N02 — `Alphabet.IsSeedModel.exists_of_countable` does not apply to the mixed alphabet without an instance supplied by hand

Instance search does not unfold `Alphabet.mixed`, so `Countable Alphabet.mixed.Coord` is not found, and the step of the existence chain from the binary to the mixed alphabet needs `inferInstanceAs (Countable (ℕ × ℕ))` first. With it the chain 4.3 → 9.5 → 11.4 → 11.5 composes. A sentence in the theorem's docstring, or the two instances for `Alphabet.binary` and `Alphabet.mixed`, would save the next reader the search.

## Verified sound

| statement | instances tried | values computed (left / right) | result |
| --- | --- | --- | --- |
| 1.2 headline (`tendsto_integral_weightedLaw`) | f = ‖z‖²; μ = δ_0; density ∝ (1 + abs z)^(−4) | ∫ f dμ_w = tr Σ for every i = limit; δ_0: both f(0); ∫ abs(z)³ ~ ∫ dz/z = ∞ for every W | holds; cubic growth fails as the Check says |
| 2.1 entropy distance (sample) | J = {0,1}, π_({0}), π_({1}); π_J, ⊤ | 2(log 2)^(1/2) ≈ 1.665; (2 log 2)^(1/2) ≈ 1.177; Rokhlin ρ = 2 log 2: 1.177 ≤ 1.665 ≤ 1.665 | holds; source defines e_J, e ≥ 0, e(Y,Y) = 0 |
| 2.2 inner estimate (sample) | I = {0}, J = {0,1}, disagreement 1/4 | H(L) = 0.693, H(L′) = 0.562, H(L,L′) = 1.040; 0.477 and 0.347 ≤ h(1/4) = 0.562 | holds; source has no dependence hypothesis, README adds one |
| 3.2 lift identity | x = zero, ϱ > 0 | both sides ⊥ (t ≤ 0), π_I on (0, ϱ], ⊤ after; norms ϱ²H(I) + 2ϱ⟨F(π_I), x⟩ + ‖x‖² on both sides | holds |
| 3.3 integrated ranks of a seed (sample) | pair at x = x′ | icr_F(T(x,x,ϑ)) = ϑ + G(0,ϑ) = max(ϑ,0) | matches source: representation and GF(nonnegative, icr_F, Δ) |
| 4.1 dyadic letters (sample) | size 3, k = 2, k′ = 3; size 2; k = 0 | 0,0,1,2 and 0,0,0,1,1,1,2,2; one mismatch (d_3 = 3): 1/8 ≤ 3/4; leading digit; counts 1, 0, 0 | holds; matches source bound Σ s(n)/2^k |
| 4.3 headline (sample, `exists_of_countable`) | bin(n,0) = n on I; all n | approx_k identity on I; bin(·,0) onto ℕ contradicts injectivity at bin(0,1) | holds; source: same M, mixed alphabet only, as stated |
| 5.1 Gaussian geometry (sample) | trivial block datum; mass 2 | pow_c(x) = Σ_j x_j; mass = mass² fails at 2 | matches source structure (twelve fields), there over a field |
| 5.2 action on filtrations (sample) | const_c | steps W, 0 fixed by every morphism | matches source: isometry, ⊞, dilation, shift, m, pairing, equivariance, step-generated stable |
| 5.3 opposite pair | I = {(0,0)}, size 2 | q = 1 and q = −1 on (0, log 2]: norms² log 2, pairing −log 2; sum 0 | holds |
| 5.4 entropy formulas | I = {(0,0),(0,1)} | d² = 4 log 2 − 2 log 2 = 2 log 2 ≤ e² = 4 log 2 | holds |
| 5.5 fixed filtrations | 7.3(b) with const_0 slots | d(z, g·z)² = 2‖z‖² − 2m²; total (1 + √2 + 1)ε | holds |
| 6.1 flowing families (sample) | A = {a₀}, σ = id | (f5): rel(o,o) = 0 ≠ s for s > 0 | matches source fields (f1)–(f5), chain, tails from (f6) |
| 6.2 lattice system of a functional (sample) | κ empty; φ ≤ 0 and φ > 0 | −card(ρ)φ both sides; φ ≤ 0: rel over o^ρ = r_φ − card(ρ)φ; φ > 0: ind(O_φ^ρ) + r_φ | holds; matches source |
| 6.3 closed realisation | T = ℝ, v = (1), φ = 0 | r_0 = ∫_(−∞)^0 1[t ≥ −x] dt = max(x,0) = ind(U(x) + o) | holds; scale_t = shift_(−t) consistent with the supplier |
| 6.4 closed realisation of f | (r8); (r2); Id((x),(β)) | r_φ((1),(x,β)) = f(T(x,zero,ϑ)) − ϑ ∈ [0, G(‖x‖,ϑ)]; r_φ′ − r_φ = card(ρ)(φ′ − φ); ind = β | holds |
| 6.5 scalar laws | q = 1, t = 0; q = 0 | every S scaled; scale_φ(o) ⊆ scale_t(o) with ind −φ, so scale_t(o) ≠ 0 | holds |
| 7.1 step-generated closure (sample) | Q = {zero} | D_ξ zero = g·zero = zero + zero = zero; Sub(1) = {0, W}; J(s) = icr(v, const_0, β) | holds; source proof does not use GF |
| 7.2 headline (sample, `exists_isRepresentation`) | Q = {zero}; x = zero in step 4 | J(T) = max(ϑ,0) = ϑ + G(0,ϑ); ranks 1 (b ≤ 0), 0 (b > 0); local rank 1/2 vs 1 | holds; source assumes GF |
| 8.1 laws | x = x′ = zero; d_I = 1 | max(ϑ,0); G(1,0) ≈ 0.399 ≤ 1; 4∫_0^∞ G = 2E max(dZ,0)² = d² | holds |
| 8.3 headline (sample, `tendsto_rel_wordValue`) | F ≡ const_0 without pair; F_i(zero) = const_(−1/i) | error ≤ card(κ)/i; word (x,0): rank 0 vs 1 in both controls | holds; matches source hypotheses exactly |
| 8.4 headline (`rel_colSpan_eq`) | A = {a₀}, x = zero, x′ = y ≠ zero | J(s′) = J(s) + card(ρ)·m(F y) = J(s); rank((F y)_0) = 1/2 vs 1 | holds; zero pattern needed; matches source |
| 8.5 headline (sample, `exists_action`) | g = 1; g on a disjoint set | φ_1 = id; g·x = x | holds; source uses move and the zero pattern through 8.4 |
| 9.1 represented models (sample) | lift at N_I(⊤), ϱ = 1 | F(zero) = const_0 = F(F(π_I)) ∗ F(N_I(⊤)) | matches source structure (J, Δ, M, F, GF, rep, gen, prod, add, lift, dist lift) |
| 9.3 lift limit | (c) | d(A∗B₀, A₀∗B)² = ‖x‖² + ‖x′‖² + 2·0·0 | holds |
| 9.5 headline (`exists_isRepresentedModel`) | Lean composition 4.3 → 9.5 → 11.4 → 11.5 | chain elaborates to a Gaussian geometry over ℚ | holds |
| 11.2 Følner weights (sample) | D_2 = {1,2,4}; D_i = {1}; a/b | 1/3 = 1/(2+1); 2D_2 ∆ D_2 = {1,8}; 1/3 + 2/6 + 4/12 = 1; ratio 2; (a/b)D ∆ D = (1/b)(aD ∆ bD) | holds; source has the divisor sets only, as stated |
| 11.4 headline (`exists_isPowerInvariantModel`) | i = 1; hyperfilter | D_1 = {1}; hyperfilter ≤ cofinite = atTop on ℕ | holds |
| 11.5 headline (`exists_isGaussianGeometry`) | zero family; trivial datum | pow_c(zeros) = zero; ‖pow_c x‖ = ‖Σ_j x_j‖; both sides equal | holds |
| C03 docstring | restated definitions against the companion files at their heads | 38 bodies identical; 25 notions of the suppliers' prose have no companion; docstring says five | docstring inaccurate; README correct |
| N02 instance | `inferInstance : Countable Alphabet.mixed.Coord` | fails; `inferInstanceAs (Countable (ℕ × ℕ))` succeeds | representation only |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | EntropyProfilesAndGaussianModels 4.7 | yes | yes |  |
| 1.2 | MathematicalStatisticsAsymptotic 1.2 | yes | yes | Lindeberg–Feller on EuclideanSpace, singular S allowed; `TauCeti.tendstoInDistribution_sum_of_lindeberg` at the pin |
| 1.3 | EntropyProfilesAndGaussianModels 10.1 | yes | yes |  |
| 2.1 | EntropyProfilesAndGaussianModels 3.1–3.3 | yes | yes |  |
| 2.1 | ProbabilisticAndMetricNumberTheory 5.1a | yes | yes | finite-label entropy and chain rule (main) |
| 2.2 | EntropyAndSourceCoding 1.3 | yes | yes | Fano H(X|Y) ≤ h(Pₑ) + Pₑ log(|A| − 1); the route's weaker bound follows (main) |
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
| 3.2 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | (a) norm of ⊞ and (f) criterion |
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
| 5.1 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes |  |
| 5.1 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes | Check only |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes |  |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 5.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes |  |
| 5.2 | EntropyProfilesAndGaussianModels 4.4 | yes | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | (d) rank-preserving actions: isometries fixing const_0, commuting with dilations and ∗; (c) joint rank measures |
| 5.3 | EntropyProfilesAndGaussianModels 4.5 | yes | yes |  |
| 5.3 | EntropyProfilesAndGaussianModels 5.3 | yes | yes |  |
| 5.3 | EntropyProfilesAndGaussianModels 5.5 | yes | yes |  |
| 5.3 | EntropyProfilesAndGaussianModels 8.5 | yes | yes |  |
| 5.3 | EntropyProfilesAndGaussianModels 10.3 | yes | yes |  |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 9.1 | yes | yes |  |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 9.2 | yes | yes | (b) pairing-sum test, (d) cancellation set stable under ∗ |
| 5.4 | EntropyProfilesAndGaussianModels 2.3 | yes | yes |  |
| 5.4 | EntropyProfilesAndGaussianModels 3.3 | yes | yes |  |
| 5.4 | EntropyProfilesAndGaussianModels 4.5 | yes | yes |  |
| 5.4 | EntropyProfilesAndGaussianModels 4.7 | yes | yes |  |
| 5.4 | EntropyProfilesAndGaussianModels 5.3 | yes | yes |  |
| 5.5 | EntropyProfilesAndGaussianModels 2.4 | yes | yes |  |
| 5.5 | EntropyProfilesAndGaussianModels 7.1 | yes | yes |  |
| 5.5 | EntropyProfilesAndGaussianModels 7.3 | yes | yes | (b) with const_0 slots: d(z, g·z)² = 2(‖z‖² − m(z)²) |
| 5.5 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes |  |
| 5.5 | ContinuousRankLatticesAndFiltrations 5.2 | yes | yes |  |
| 5.5 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | (a) approximants take the values ⊤, ⊥ or values of y |
| 5.5 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes |  |
| 5.5 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes |  |
| 6.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 3.1 | yes | yes | (L1)–(L7), chain, tails; tails convention agrees with (f6) |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 3.3 | yes | yes |  |
| 6.1 | RealisationOfMatrixRankFunctionals 2.1 | yes | yes |  |
| 6.1 | RealisationOfMatrixRankFunctionals 3.3 | yes | yes |  |
| 6.1 | RealisationOfMatrixRankFunctionals 3.4 | yes | yes |  |
| 6.2 | RealisationOfMatrixRankFunctionals 2.3 | yes | yes |  |
| 6.2 | RealisationOfMatrixRankFunctionals 9.1 | yes | yes |  |
| 6.2 | RealisationOfMatrixRankFunctionals 9.4 | yes | yes | complete strict measured system, rel(v[U∘l], U(o_φ)^ρ) = r_φ |
| 6.2 | RealisationOfMatrixRankFunctionals 9.5 | yes | yes | O_φ decreases; rel(v[U∘l] + O_φ^ρ, O_φ′^ρ) = r_φ + card(ρ)(φ′ − φ) |
| 6.2 | LatticeSystemsWithRealScalingAndPlaces 3.1–3.3 | yes | yes |  |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 3.2 | yes | yes |  |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 4.1 | yes | yes | (C2) scale_t = shift_(−t) on lattices, (C3), (C6) |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 4.3 | yes | yes | (b) closed subspaces determined by truncations |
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
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 4.3 | yes | yes | (c) ind(trunc_φ A) → ind(A) |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 3.2 | yes | yes | Check only |
| 6.4 | RealisationOfMatrixRankFunctionals 9.1 | yes | yes | (r8) is the limit φ → −∞, matching ϑ = −φ − β → +∞ |
| 6.5 | EntropyProfilesAndGaussianModels 8.1 | yes | yes |  |
| 6.5 | EntropyProfilesAndGaussianModels 8.4 | yes | yes |  |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 3.2 | yes | yes |  |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 3.3 | yes | yes |  |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 4.1–4.4 | yes | yes | 4.2 trivial scalar condition: q·S = S for q ≠ 0; 4.4(a)–(c) |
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
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 5.1 | yes | yes | (a) greatest closed lower bound of a decreasing family |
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
| 8.3 | EntropyProfilesAndGaussianModels 9.7 | yes | yes | route outlined there; disclosed in Conventions (Routes); no-atom hypothesis from 8.1(b) |
| 8.3 | EntropyProfilesAndGaussianModels 9.3 | yes | yes | Check only |
| 8.3 | EntropyProfilesAndGaussianModels 9.4 | yes | yes | Check only |
| 8.3 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes |  |
| 8.3 | RealisationOfMatrixRankFunctionals 3.2 | yes | yes | asks all matrices over R; over ℚ integer ones suffice |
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
| 10.1 | EntropyProfilesAndGaussianModels 7.3 | yes | yes | (a) joint laws add under independence |
| 10.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | (c), (d): actions preserve joint rank measures |
| 10.2 | EntropyProfilesAndGaussianModels 4.7 | yes | yes |  |
| 10.2 | EntropyProfilesAndGaussianModels 5.5 | yes | yes |  |
| 10.2 | EntropyProfilesAndGaussianModels 8.4–8.6 | yes | yes |  |
| 10.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes |  |
| 10.3 | EntropyProfilesAndGaussianModels 4.7 | yes | yes |  |
| 10.3 | EntropyProfilesAndGaussianModels 10.2 | yes | yes |  |
| 10.3 | EntropyProfilesAndGaussianModels 10.4 | yes | yes | orthant convergence plus weak convergence identify the limit |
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
| 11.5 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | ‖pow_c(x)‖ = ‖Σ_j x_j‖ |
| 11.5 | EntropyProfilesAndGaussianModels 10.1 | yes | yes |  |
| 11.5 | EntropyProfilesAndGaussianModels 10.2 | yes | yes |  |

Downstream use: binary seed model → Gaussian geometry over ℚ, 6 clauses: binary seed model → 3.1 `Alphabet.IsSeedModel` on `Alphabet.binary`; seed model on the mixed alphabet → 4.3 `exists_of_countable` (instance by hand, N02); represented model → 9.1, 9.5; power-invariant model → 11.3, 11.4; Gaussian geometry → 5.1 `Alphabet.IsGaussianGeometry`, 11.5; systems and filtrations → ContinuousRankLatticesAndFiltrations 3.1, 10.1, base 4.6, 10.1 (composed in a Lean probe).
Downstream use: representation theorem, 6 clauses: closure conditions → base 8.5 `Alphabet.IsStablePathPredicate`; CA → base 8.3; pair, scale, unit → base 8.4; mass-one system over ℚ → ContinuousRankLatticesAndFiltrations 10.1; representing pair → 3.1 `Alphabet.IsRepresentation`; step generation → ContinuousRankLatticesAndFiltrations 9.4, 12.5 (`generatedFamily`, `IsRankDense`, `Alphabet.stepSet`).
Downstream use: action on a represented model, 4 clauses: representation → 9.1 field; CA and pair → GF fields; closure conditions for finitely supported filtrations → base 8.5; rank-preserving action → 8.5 `exists_action`, ContinuousRankLatticesAndFiltrations 12.1 (written and elaborated in a probe).

- Source locators checked against the text: the 15 sampled sections, 24 AAC26 files at commit 91ea0fd (statements and structures read at their declarations); the README flags no locator as unverified.
- Library declarations opened at the pins: Tau Ceti `TauCeti.tendstoInDistribution_sum_of_lindeberg` (Probability/CentralLimitTheorem/Multivariate.lean), `TauCeti.exists_setLIntegral_le_of_tendsto_lintegral`, `TauCeti.tendsto_lintegral_of_forall_exists_setLIntegral_le` (MeasureTheory/Measure/FiniteMeasure/UniformIntegrable.lean), `TauCeti.labelEntropy_pair_eq_add`, `TauCeti.labelEntropy_pair_eq_add_iff_indepFun`, `TauCeti.condLabelEntropy` (InformationTheory/LabelEntropy.lean), `IsFoelner.tendsto_card_smul_symmDiff_div_card`; Mathlib `IsFoelner` (four fields, quoted: measurable, measure ≠ 0, ≠ ∞, ratio → 0 for every g), `Units.posSubgroup`, `ProbabilityTheory.covarianceBilin`: all present.
- Cross-roadmap citations resolved: 202 rows above, every cited section found and read at the supplier's present head (five open suppliers, three on main); roadmaps named only for comparison exist (ExactPenalties as an open pull request of another author).
- Restated definitions: 38 declarations identical to the companion files of the base, ContinuousRankLatticesAndFiltrations, its Part II and RealisationOfMatrixRankFunctionals; the base's prose definitions of CA, PD, GF, pair, scale, unit, lifts and block copies compared clause by clause with their Lean forms here.
- Ownership: RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces name a planned RealisationOfMatrixRankFunctionalsPartII for the closed-system realisation; no README states it except Layer 6 here, and the board's design of that Part II cites 6.3–6.5 here as its supplier. One owner.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 9 `sorry` warnings and nothing else; `#check @name` of the headline theorems compared with the README statements, every binder present.
- Padding: the one-tactic probe (`simp`, `rfl`, `infer_instance`, `constructor <;> simp`) leaves all 9 sorried theorems open.
- Dependency check: `depcheck: 39 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line; nothing changed outside the folder.

Overlap check: read EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII (open), ChannelCoding, EntropyAndSourceCoding (main); shared: the closed-system realisation and scalar laws from dense generation (6.1–6.5), which the two suppliers assign to a planned RealisationOfMatrixRankFunctionalsPartII that does not state them and is designed to cite them here: owner this roadmap; nothing else shared.

Source independence: 20 passages compared with 1 source (15 sampled statements, 5 docstrings and route paragraphs), none shared: the source is Lean code and the README is prose in its own words, with the model names and axiom labels it credits; largest share AAC26, 100 of 100 file locators (61 files); contents compared with AAC26's folders (SRI, CLM, GM, PP, FM, TFR): independent, SRI alone is cited in nine of the eleven layers.

Research link: the headline targets are the Gaussian-model chain, representation theorem and rigidity of the Alpöge–Anonymous–Claude Lean development (AAC26, 2026, project 11-abc-roth-subspace-class-groups; read in GM/GaussianGeometry.lean, SRI/SubEqApp.lean, SRI/IdealBound.lean), on which its arithmetic Gaussian geometries rest; Layer 1 is a corollary of Lindeberg–Feller. Rests on the README and the source read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the Alpöge–Anonymous–Claude proofs") meets published mathematics, personal mathematics and fit: seed models, representation, rigidity, Gaussian geometries and the chain are AAC26's (read at 91ea0fd). Field: probability and lattice theory. No author name matches CBirkbeck. The ring, alphabet and Følner generalisations extend carried notions.

## Not verifiable

- none: every sampled locator was read at commit 91ea0fd of the source.

## Source issues

- none

## For the human reviewers

- Licence: `Alphabet.IsGaussianGeometry`, `Alphabet.IsSeedModel` and `Alphabet.IsRepresentedModel` in `TauCetiRoadmap/EntropyProfilesAndGaussianModelsPartII/Suggested.lean` have the field content of AAC26's structures (GM/GaussianGeometry.lean, SRI/RepresentsColumnFunctional.lean, SRI/RepresentedGaussianModel.lean) under other names; the README records AAC26 as Apache-2.0.
