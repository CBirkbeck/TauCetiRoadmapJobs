# Review of GaussianModelsFromPlanarPricesPartII (pull request #7258 at 7e633d1)
**Verdict:** accepted

**Summary.** Accepted, with no finding. All fifteen sampled locators say what the README claims, as read in AAC26 at commit 91ea0fd. The four `Suggested.lean` headlines elaborate with the hypotheses the README states, and every cross-roadmap section the README cites exists and states what is used. There are two small corrections and no format notes. The first: the description says that every roadmap the README names is on main or is a consumer, but its main supplier GaussianModelsFromPlanarPrices is only an accepted board design. The second: a Check of 4.4 attributes to base 9.4 a formula that comes from the route of base 9.5. Three facts are left for the human reviewers: the licence of Lean statements that follow AAC26, the second statement of binary models in EntropyProfilesAndGaussianModelsPartII 3.1, and the merge dependency on the unopened base roadmap.

## C01 — The description says that every roadmap the README names is on main or is a consumer, but its main supplier is neither on main nor in a pull request

A reader of the description would think the merge order block lists every prerequisite that is not on main, and would approve this pull request on its own. The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The README calls GaussianModelsFromPlanarPrices "the base" and cites it as a supplier on 16 *Needs:* lines, in Layers 4 and 6–11. That roadmap is not on main and has no open pull request: it exists only as an accepted design on the board. Its id is also missing from the merge-order paragraph. Every base section cited does exist in that design, with the subject used here. Text that would be right: "GaussianModelsFromPlanarPrices, this roadmap's base and main supplier, is not yet on main or in a pull request (its design is accepted on the board); this pull request merges after it."

## C02 — The second Check of 4.4 attributes to base 9.4 a closed form that base 9.4 does not state, and leaves Δ_r undefined

In the Check of 4.4, "The exact computation behind step 3" (line 335), the stage-j value Σ_r ((1 + Δ_r²·w_j²)^(1/2) − 1)/2·log n_r(j) is said to come "by base 9.4". Base 9.4 states Φ_F = c′ + c + Σ_r (W(four points) − s)·log n_r. The closed form with the square root is what remains after the cancellation in the route of base 9.5, where Δ_r already contains the factor w_j. The Check's conclusion is unaffected: at Δ_r = 0 both forms give 0, so e_1 = 1. Would "by base 9.4 and the cancellation in the route of base 9.5, with Δ_r = (ξ_(0,r) − ξ_(1,r))/e_r^(1/2)" (or the equivalent in the Check's own normalisation) do?

## Verified sound

| statement | instances tried | values computed (README side / other side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 steps of a ray | C, D points, N = ∫∫ rank·e^(x−y) of RealisationOfMatrixRankFunctionals 7.6; b = 1, b = −1 | rel(Y_y, K) = e^(c−y·b); b = 1: inf 0, so St = K; b = −1: St = Y_0, rel e^c | holds; source TagPreorder.lean takes the step as the GLB of the same family | none |
| 1.2 Euclidean Gaussian functional | zero ring; heights (0,1); E = ℝ^0 | zero ring: (1) = 0 forces pair value 0 ≠ 1, so none exist; N(((0,0)),((0,1)),(1)) = e, reversed e^(−1) | holds; matches TagMatrixIccData (over ℚ) | none |
| 1.3(a),(b) tail and two-step laws (headline) | ξ = 0; ‖ξ‖ = 1, b = 1; orthonormal; η = ±ξ; p = −‖ξ‖ | tail(0,b) = 1 (b ≤ 0) or 0 (b > 0); 0.1587 < Chernoff bound 0.6065; quadrant 1/4, 0, 1/2; sign of p leaves the law unchanged | holds; Lean = source relEqENNReal_18, relEqENNReal_21 | none |
| 1.3(c) | ξ = 0; ‖ξ‖ = 1, β = β′ = 0 | e^(max(β,β′)); 0.5 + 1.6487·0.8413 = 1.887 > e^(1/2) = 1.6487 | holds; source matrixEqMul_13 | none |
| 1.4 Gaussian charts | y = 0; b → −∞ | (a) gives e^(c−d); (b) tends to e^c = N(((r₀,0)),((c₀,c)),(1)) | holds; source relEqENNReal_8 has factor exp c·tail(√Γ_jj, b) | none |
| 2.1 logarithmic limit | f = m·1(β < c); f = (m/2)·1(β < 0) | V(a) = m·e^(ac), limit m·c on both sides; V = m/2, value −m·L·log 2 → −∞ | holds; integrability hypothesis needed | none |
| 3.2 sandwich theorem (headline) | L = ∅; M = ℕ; ℕ² with max and the averaging submonoid | conclusion reduces to (H1); Δ = q is forced; Δ = (a₁+a₂)/2 is the unique solution | holds; Lean = AAC26 sumBound_47 up to names | none |
| 4.3 limit functionals | zero labels, heights 0 and (d, c); j < card I | r = 1; e^(c−d); no sample, which the hyperfilter ignores | holds; source TagMatrixCondition_4 needs no positive homogeneity | none |
| 4.4 (D), with C02 | x₀ = x₁ = x; x′ = zero | 9.4 form c + c′ + Σ(W − 1)·log n_r; 9.5 form Σ((1+Δ²)^(1/2) − 1)/2·log n_r = 0 at Δ = 0 | holds; attribution only | C02 |
| 5.1 interval system and step map | x = F(π_({0})), ‖x‖² = log 2; x = zero | rank 1/2 at level 0; 0.1587 at level 0.8326; Θ(zero) = const_0 | holds; source AevalIffStepReadTagData | none |
| 5.2 model clauses | Θ = const_0; ρ = 0 and ρ > 0 | (move), (add) hold, (normal) gives 1 ≠ 1/2; quadrant 1/4 + arcsin ρ/(2π) ≥ 1/4 | holds; fields equal source BinaryGaussianModel | none |
| 6.2 product enlargements | I′ = ∅; 1 × 1 Kronecker product | (agree) gives r(x + zero) = r(x); (1)⊗(1) = (1), product of pair values 1 | holds; source MatrixTagMatrixData | none |
| 6.3 existence of product enlargements | count with ‖x‖ = 1, b = 0, Ξ = 4 | e^8/4 = 745.24, floor 745 | holds; source hFExistsFlat also takes (D), a standing hypothesis of Layer 6 | none |
| 7.1 layer-cake identity | Id(zero, (β)); ρ empty | ∫ a·e^(aβ′)·1(β′ ≤ β) = e^(aβ) = r(s; a); both sides 0 | holds; source integrableEqExp | none |
| 7.3 finite-stage link | Id(zero, (β)) with I = ∅; I = {0}, j = 1 | one sample, Ψ = β = L·log e^(β/L); two samples, correction L·log 2 | holds; source requires ρ nonempty and L > 0, as stated | none |
| 8.1 realisations of a flat | ρ empty; the filter | both sides 0; Filter.curry_le_prod at the pin, so curry is finer and a product-filter limit is stronger | holds; source link uses atTop.curry hyperfilter | none |
| 8.2 realisation theorem (headline) | route composition | 4.3, 4.4, 5.1, 5.2, 6.3, 6.4, 7.2, 7.3; ε/2 + ε/2 through Filter.eventually_curry_iff | coherent; not statable, and the docstring says why | none |
| 9.2 finiteness, bounds, shift law | T = (12), ℓ = 2; (24); (1/ℓ) | −2; −3 = −2 − 1; smoothed value 1 > val 0 | holds; source assumes δ(y) ≤ G, which 9.3 derives from the hypothesis | none |
| 9.3 smoothed values as a leg valuation | two points at distance 1, G = 1/2 and G = 1 | the hypothesis at Δ_V(2) forces G ≥ 1; at G = 1/2 the value is −(log M)/2 → −∞ | holds; source vleftIdentityLeRfl: val, w = G, w_S = δ(y|_S) | none |
| 10.3 product-formula inequality (headline) | T = (n), S ⊇ primes of n, j = 0; S = ∅ | Σ v_ℓ(n)·log ℓ = log abs(n) (equality); 0 ≤ h + j with h ≥ 0 | holds; source logLeAdd_5, hypotheses match | none |
| 11.1 prime functionals | ((1 1),(zero,zero),(0,0)) against ((ℓ 1),(zero,zero),(1,0)) | icr values 0 and 1, so Δ = icr fails (prime) | holds; source exists_primeFunctionals_of_flat_realization | none |
| 11.2 binary models | against EntropyProfilesAndGaussianModelsPartII 3.1 | 8 fields compared: identical bodies | second statement; settled (human reviewers) | none |
| 11.3 existence (headline) | W = 0 | rel(⊥, ⊥) = 0 ≠ 1, so not vacuous; source route via dyadic cycles, README route via base 6.5 | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RealisationOfMatrixRankFunctionals §§7.6, 8.3 | yes | yes | tags; realisation formula over every commutative ring |
| 1.1 | ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3, 12.3 | yes | yes | 1.3(d) completeness; axiom (iv); sub-quotients |
| 1.2 | RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.6, 8.3 | yes | yes | axioms, pull-back, N′(b,a,m) = N(−a,−b,mᵀ) |
| 1.2 (existence sentence) | GaussianModelsFromPlanarPrices §§3.5, 6.5 | in board design | yes | flats from prices; a certificate exists |
| 1.3 | RealisationOfMatrixRankFunctionals §§8.2, 8.3 | yes | yes | first Check of 8.2: rel(ΣU, ∩K) = N(b,a,J) |
| 1.3 | ContinuousRankLatticesAndFiltrations §§1.3, 4.1, 4.2, 10.3, 12.3 | yes | yes | survival functions, joint rank measure |
| 1.3 | EntropyProfilesAndGaussianModels §10.1 | yes | yes | γ_(p,q,r) is the law of (pZ₁, qZ₁ + rZ₂) |
| 1.4 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | realisation formula |
| 4.1 | GaussianModelsFromPlanarPrices §§3.4, 7.4, 8.1–8.6 | in board design | yes | 7.4(c) power law; 8.5(a)–(c) sum, copying, block bounds |
| 4.1 | RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.4, 7.6 | yes | yes | entry bound; ultralimit under boundedness |
| 4.2 | GaussianModelsFromPlanarPrices §§8.2, 8.3, 8.6(a), 9.5 | in board design | yes | P_j(ξ) positions; pair limit exp(‖ξ−ζ‖²/2) |
| 4.3 | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.3, 8.5(b), 9.1–9.4 | in board design | yes | samples, family of a path, exact pair value |
| 4.3 | RealisationOfMatrixRankFunctionals §7.4 | yes | yes | ultralimits |
| 4.3 | EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.3, 5.6 | yes | yes | supports, Gram formula |
| 4.4 | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.2, 8.5(b), 9.1–9.5 | in board design | yes | 9.3: log n_r = λ_j(Y_r) − λ_j(Y_(r+1)) |
| 4.4 | EntropyProfilesAndGaussianModels §§1.3, 2.1, 4.4, 5.3–5.6 | yes | yes | renamings, joins, Gram formula |
| 5.1 | RealisationOfMatrixRankFunctionals §§4.1, 4.2 | yes | yes | read preserves rel and ∩ on the interval |
| 5.1 | ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 10.3, 12.3 | yes | yes | L² axioms (1)–(6) |
| 5.1 | EntropyProfilesAndGaussianModels §§4.3, 5.4, 5.5 | yes | yes | norm independent of support |
| 5.2 | RealisationOfMatrixRankFunctionals §§1.3, 2.3, 3.1, 4.2, 8.3 | yes | yes | normal forms, rank formula |
| 5.2 | ContinuousRankLatticesAndFiltrations §§4.2, 7.1, 10.1, 13.3 | yes | yes | convolution; independence via generated families |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII §§4.2(f), 7.2 | yes | yes | box-sum criterion; ⊞ = ∗ on L² filtrations |
| 5.2 | EntropyProfilesAndGaussianModels §§10.1, 10.2 | yes | yes | quadrant ranks give the pairings |
| 5.2 (Checks) | GaussianTailsAndOrthantProbabilities §2.4 | yes (main) | yes | 1/4 + arcsin(ρ)/(2π) |
| 6.1 | RealisationOfMatrixRankFunctionals §§7.1, 7.6 | yes | yes | tag functionals, shift law |
| 6.1 | EntropyProfilesAndGaussianModels §§4.1, 5.4 | yes | yes | filtrations, norm |
| 6.3 | GaussianModelsFromPlanarPrices §§3.3, 8.1–8.6, 9.2–9.5 | in board design | yes | mirror flat; 8.6(b) rescaling |
| 6.4 | RealisationOfMatrixRankFunctionals §§4.2, 8.3 | yes | yes | read maps; realisation |
| 6.4 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4, 13.3 | yes | yes | normal form 9.4(a); 13.3(a), (b) |
| 7.1 | RealisationOfMatrixRankFunctionals §§1.3, 4.2, 8.3 | yes | yes | column spans of read steps |
| 7.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank of N^ρ |
| 7.1 | EntropyProfilesAndGaussianModels §§8.1, 9.1, 9.2 | yes | yes | column systems and filtrations |
| 7.2 | EntropyProfilesAndGaussianModels §§9.1, 9.2 | yes | yes | icr |
| 7.2 | ContinuousRankLatticesAndFiltrations §§3.1, 10.2 | yes | yes | condition (6) on (−∞, −1) |
| 7.3 | GaussianModelsFromPlanarPrices §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1, 9.2 | in board design | yes | Ψ, samples, costs |
| 7.3 | EntropyProfilesAndGaussianModels §8.1 | yes | yes | column systems |
| 8.1 | GaussianModelsFromPlanarPrices §§7.1, 7.2, 9.1, 9.2 | in board design | yes | leg valuation of F at y, Ψ |
| 8.1 | EntropyProfilesAndGaussianModels §§8.1, 9.1 | yes | yes | admissibility, icr |
| 8.2 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | realisation over ℚ |
| 9.1 | GaussianModelsFromPlanarPrices §§1.1, 2.1, 2.3 | in board design | yes | (mono), (mul), 2.3(a) |
| 9.2 | GaussianModelsFromPlanarPrices §§1.1, 2.1 | in board design | yes | val(c·t) = val(t); (mul) |
| 9.3 | GaussianModelsFromPlanarPrices §§2.1, 2.3, 7.1 | in board design | yes | w_S ∈ [0, w]; 2.3(b), (c) |
| 10.1 | GaussianModelsFromPlanarPrices §§1.1, 2.1, 3.1, 4.2, 4.3 | in board design | yes | translation invariance; W·log M |
| 10.2 | GaussianModelsFromPlanarPrices §§2.3(f), 3.1, 3.2, 4.3, 6.1–6.3, 8.4(b) | in board design | yes | 6.3(a), (b); Φ(Δ_V(M)) = W·log M |
| 10.3 | GaussianModelsFromPlanarPrices §§2.1, 2.3(f), 3.1, 3.2, 4.3, 6.1–6.3, 8.4(b) | in board design | yes | as 10.2 |
| 11.1 | GaussianModelsFromPlanarPrices §§4.3, 6.2, 7.1, 7.2 | in board design | yes | 6.2 (ii), (iii) give positive homogeneity |
| 11.1 | EntropyProfilesAndGaussianModels §§8.2–8.4, 9.6, 10.3 | yes | yes | (star); icr additive on tests |
| 11.2 | GaussianModelsFromPlanarPrices §6.2 | in board design | yes | certificates |
| 11.2 | EntropyProfilesAndGaussianModels §§8.1, 8.4, 9.1 | yes | yes | column functionals, PD, icr |
| 11.3 | GaussianModelsFromPlanarPrices §6.5 | in board design | yes | a certificate exists |

Downstream use: "a binary model exists" (11.3; README Downstream consumers, EntropyProfilesAndGaussianModelsPartII 4.3 and ArithmeticGaussianGeometriesPartII 6.2(c)), 8 clauses: mass-one system over ℚ → ContinuousRankLatticesAndFiltrations §10.1 (`IsFiniteMassSystem`, `mass_eq_one`); binary paths → EntropyProfilesAndGaussianModels §§1.1, 4.1 (`Alphabet.binary`); L² filtrations → ContinuousRankLatticesAndFiltrations §3.1; (move) → EntropyProfilesAndGaussianModels §2.1 with RealisationOfMatrixRankFunctionals §1.3; (normal) → EntropyProfilesAndGaussianModels §10.1; (add) → EntropyProfilesAndGaussianModels §4.2 with ContinuousRankLatticesAndFiltrations §7.1; (prod) → ContinuousRankLatticesAndFiltrations §§9.4, 13.3; (prime defect) → EntropyProfilesAndGaussianModels §§8.1–8.4, 9.1. The consumers take `Alphabet.IsSeedModel` on the binary alphabet, whose body equals `IsBinaryModel` here.

Downstream use: the realisation theorem (8.2), 7 clauses: positively homogeneous flat over ℚ → GaussianModelsFromPlanarPrices §3.1; mass-one system and model clauses → 5.2; column systems → EntropyProfilesAndGaussianModels §8.1; encoded tensor, placement and weights → 7.3; Ψ → GaussianModelsFromPlanarPrices §§7.1, 7.2; samples and costs → GaussianModelsFromPlanarPrices §§9.1, 9.2; curried filter → Mathlib `Filter.curry`, `Filter.hyperfilter`. In Lean: not statable, and the docstring names the missing carriers (type classes of Kronecker powers, uniform dyadic samples).

Downstream use: the tail law 1.3(a), as 5.1 uses it, 5 clauses: tag functional over R → RealisationOfMatrixRankFunctionals §7.6 (`IsTwoSidedFunctional`, `HeightTag`); Euclidean Gaussian functional → 1.2 (`IsEuclideanGaussianFunctional`); realisation → RealisationOfMatrixRankFunctionals §8.3 (`IsTwoSidedRealisation`); step → 1.1 (`IsRayStep`); tail → Mathlib `gaussianReal` (`gaussianTail`).

Overlap check: read EntropyProfilesAndGaussianModelsPartII, EntropyProfilesAndGaussianModels, ArithmeticGaussianGeometriesPartII, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ArithmeticTensorPrices. Binary models and the model clauses are shared with EntropyProfilesAndGaussianModelsPartII 3.1, and the owner is this roadmap (earlier in the merge order, 503 against 504; see the human reviewers). Nothing else is shared. Ownership against the 45 open pull requests given was checked through these reads and a search of all open heads.

- Sampled locators: 15 targets checked against 22 AAC26 files fetched at commit 91ea0fd, plus FE/Local.lean from the cache. Every one states what is claimed.
- Library declarations opened at the pins. Mathlib: `Filter.curry` (Order/Filter/Defs.lean); `Filter.curry_le_prod` and `Filter.eventually_curry_iff` (Order/Filter/Curry.lean); `Nat.hyperfilter_le_atTop`; `mgf_gaussianReal`; `eqOn_complexMGF_of_mgf`; `Measure.ext_of_complexMGF_eq`; `measure_ge_le_exp_mul_mgf`; `exists_extension_of_le_sublinear`; `tendsto_integral_filter_of_dominated_convergence`; `Subadditive.lim` and `tendsto_lim`; `padicValRat.mul`; `Algebra.GrothendieckAddGroup`; `Matrix.kroneckerMap`; `multivariateGaussian`. Tau Ceti: `softMaximum`, `sup'_le_softMaximum`, `CoordTensor` (no grouping operation) and `labelEntropy`. 11 Mathlib file paths of the supplier contracts exist.
- Cross-roadmap citations: all 48 *Needs:* citations resolve. The content was read for RealisationOfMatrixRankFunctionals 4.1–4.2, 7.1–7.6 and 8.2–8.3; ContinuousRankLatticesAndFiltrations 1.3, 3.1, 7.2, 9.4, 10.1, 12.3 and 13.3; its Part II 4.2 and 7.2; EntropyProfilesAndGaussianModels 8.4, 9.6 and 10.1; base 2.1, 2.3, 4.2, 4.3, 6.2, 6.3, 6.5, 7.1, 7.4, 8.4–8.6 and 9.1–9.5; GaussianTailsAndOrthantProbabilities 2.4; EntropyProfilesAndGaussianModelsPartII 3.1 and its headings 4.3, 9.5, 11.4 and 11.5; ArithmeticGaussianGeometriesPartII 6.2.
- Restated Lean definitions: 46 bodies were compared with the supplier companion files at their heads, and all are identical.
- Automatic checks all passed. The dependency check gives `depcheck: 43 roadmaps, 150 edges, 0 problem(s)`, with no UPWARD and no CYCLE line.
- Elaboration of `Suggested.lean`: the only warnings are the 4 for `sorry`. A `#check @` file for the 12 headline declarations and their definitions gives types equal to the README statements, with no lost binder and nothing to change.
- Padding: the 4 theorems were judged by reading. None closes in one tactic: two are deep existence statements, one is the tail law, and the sandwich theorem takes about 100 lines of proof in AAC26.
- The ownership question raised at the design stage was marked not actionable. Its reason was re-tested: adding EntropyProfilesAndGaussianModelsPartII §3.1 to the *Needs:* of 11.2 makes the dependency check report UPWARD and CYCLE (3 problems), so the reason still holds.

Source independence: 20 passages compared with 1 source (the only source the README cites); no wording is shared, since AAC26 is machine-written Lean and the README is prose; largest share AAC26, 31 of 31 locators; contents compared with AAC26's folder layout (TF, PT, FE, GM, CH, PV, UL, GGE): independent, with the layer order forced by the *Needs:* lines.

Research link: Layers 8–11 construct the binary Gaussian model that AAC26 (Alpöge–Anonymous–Claude, 2026, unrefereed) feeds into its Gaussian-geometry existence chain (GGE/Diophantine/BinaryGaussianModel.lean). Its consumers here are EntropyProfilesAndGaussianModelsPartII 4.3–11.5 and ArithmeticGaussianGeometriesPartII 6.2(c). This rests on the README's Downstream consumers and on AAC26 as read.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by … the Alpöge–Anonymous–Claude proofs”) meets the published-mathematics, personal-mathematics and importance tests: headlines 1.3, 3.2, 10.3, 8.2 and 11.3 and the notions flat, certificate and binary model are in AAC26 at 91ea0fd (files read). Field: mathematics. The AAC26 authors (Alpöge, Sutherland) do not match the author CBirkbeck.

## Not verifiable

- None of the sampled locators: all were read at AAC26 commit 91ea0fd. Locators outside the sample (for example GM/TendstoGtLog.lean for 2.1 and FE/MoveHcolsMatrix.lean for 8.2) were not opened.

## Source issues

- none

## For the human reviewers

- Licence: `exists_addMonoidHom_of_sandwich` states AAC26 `sumBound_47` (UL/AddSubmonoid.lean, repository AndrewVSutherland/alpoge-anon-claude, Apache-2.0 per the README's References) and shares the binders `w`, `hw`, `q`, `B`, `hB`. `IsEuclideanGaussianFunctional`, `gaussianTail` and `IsBinaryModel` follow `TagMatrixIccData`, `gaussianRealReal_2` and `BinaryGaussianModel` field by field.
- Binary models and the model clauses (5.2, 11.2) are also defined in EntropyProfilesAndGaussianModelsPartII 3.1 (#7129), with identical Lean bodies. This roadmap is earlier in the merge order (503 against 504). Citing that section from here makes the dependency check report a cycle. That roadmap's text would cite 11.2.
- The base roadmap GaussianModelsFromPlanarPrices, which the README cites as a supplier throughout, exists only as an accepted board design: it is neither on main nor in a pull request. This pull request cannot merge before it does.
