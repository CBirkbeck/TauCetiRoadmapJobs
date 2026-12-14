# Review of RandomSums (pull request #6309 at 249e50b)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: §2.2 and `Suggested.lean` restate, as a target of this roadmap, an equality of Gaussian second moments that the pinned Tau Ceti already proves under another name. No statement was found false: every theorem, Check and constant recomputed in the adversarial pass came out as the README states it, and all cited supplier sections exist and state what is used. There are three small corrections, one format note and one question, none blocking. The main source (Hytönen–van Neerven–Veraar–Weis, volume II) could not be read, so its 30 locators are unverified and the human reviewers are asked to note that.

## R01 (P2) — `real_gaussian_covariance_eq` is `TauCeti.gaussianSecondMoment_eq_of_weakTwo_eq`, which the pinned Tau Ceti already proves

An implementer who takes §2.2 as written would add to the library a second copy of a theorem it has, and a reader cannot tell that the equality case is existing work. In §2.2 (README line 79) the text says “Applying it in both directions gives `real_gaussian_covariance_eq` when the two forms coincide”, and `Suggested.lean` (lines 371–377) declares that theorem with a proof by `le_antisymm` of two uses of `TauCeti.gaussianSecondMoment_le_of_weakTwo_le`.

The pinned Tau Ceti has the same statement with the same proof: `TauCeti.gaussianSecondMoment_eq_of_weakTwo_eq` in `TauCeti/Analysis/Normed/Module/GaussianSum/Comparison.lean`, a module this file already imports. Its type is: for finite families `x : ι → Y`, `y : κ → Y` in a real normed space, equality of `∑ |f (x i)|²` and `∑ |f (y j)|²` for every continuous functional gives `gaussianSecondMoment x = gaussianSecondMoment y`. Applying it to the hypotheses of `real_gaussian_covariance_eq` elaborates with no further argument.

The smallest change: in §2.2 replace the sentence by one that names the library theorem (for instance “when the two forms coincide, Tau Ceti’s `TauCeti.gaussianSecondMoment_eq_of_weakTwo_eq` gives equality”), add that name to the list under “From Mathlib and Tau Ceti”, and remove the declaration from `Suggested.lean`.

## C01 — The DOI given for Latała–Oleszkiewicz 1994 does not resolve

The link `[signsharp]` (`https://doi.org/10.4064/sm-109-1-101-104`), used in §2.4 for the bound `R₂ ≤ √2 R₁` and in the References, returns “not found” both at doi.org and in the Crossref registry, so a reader cannot reach the article from it. The Kwapień DOI of the same journal resolves. Replace the link by one that reaches the article (the journal’s own page for Studia Math. 109 (1), or its EuDML record), keeping the page range 101–104.

## C02 — `polar_law` is stated for one variable, while §1.1 describes it for an independent family

§1.1 says that for independent field-symmetric scalar variables `polar_law` “gives the coordinatewise factorization into moduli and independent Haar units”, and `compare_moduli` in §2.1 uses that joint form. The declaration (`Suggested.lean` lines 120–125) concerns a single variable `a` on `Ω × 𝕜`. The joint form follows from it by independence, so nothing is false, but the name points at a statement the file does not make. Either say in §1.1 that `polar_law` is the one-variable identity and that the family version follows by taking products, or state the family version.

## C03 — `SidonBound.mono` holds by unfolding the definition

The proof in `Suggested.lean` (lines 186–188) is the single term that restricts the membership hypothesis, so as a target it asks an implementer for nothing. The README sentence in §1.2 (“Restricting the supported polynomials to a subset gives `SidonBound.mono` with the same C”) already records the fact; the declaration could be marked there as a sanity check of the definition, or left to the README alone.

## N01 — The identification of the two real-sign moment norms has no name

§2.4 states in prose that `TauCeti.rademacherMoment p x` equals the real value of `lawNorm` for the sign law when `p > 0`. The sharp sign constants (`bestSignConstant`, `sign_moment`) are stated with the first and `MomentBound`, `exponential_square_bound` and `square_function_bounds` with the second, and the last Check of §4.1 passes from one to the other. Naming this identity as a target of §2.4 would let a reader find the bridge.

## Questions for the author

- §3.1 says “The corrected 6.2.9 uses the power 2q in the second-moment bound and 1/q on the final denominator”. Is this correction in the authors’ errata, or is it the roadmap’s own? The statement of `small_tail_moment` is correct as written (recomputed below); the question is only which text a reader should compare with. Neither the book nor the errata file could be read here: the publisher’s pages are behind a login and the errata host did not answer.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `randomize_joint`, first Check | signs r, s, rs | rs independent of r and of s separately; (r, s, rs) not jointly independent | Check true; joint independence needed | none |
| 1.1 `delete_symmetric_noise` | Y, Z independent, Z ~ −Z, p ≥ 1 | Y = ½((Y+Z)+(Y−Z)), both of one law: ‖Y‖ₚ ≤ ‖Y+Z‖ₚ | true incl. p = ∞ | none |
| 1.1 `contraction_except_one` | n = 0; Z₀ constant, Z₁ = εy | convex in a, maximum at unit a; a₀ rotated out, law unchanged | true | none |
| 1.1 `complex_contraction_except_one` | a₀ = 1, aⱼ = e^{iθⱼ} | e^{iθⱼ} = (π/2)·mean of sgn cos(θ−θⱼ)e^{iθ}; x₀ carries sgn cos θ | π/2 holds with one arbitrary summand | none |
| 1.1 `contraction_tail`, second Check | Z₁ = r(1,1), Z₂ = is(1,−1) in ℓ∞², t = 3/2 | ‖Z₁+Z₂‖ = √2, ‖Z₁−iZ₂‖ = 2; tails 0 and 1 | Check true | none |
| 1.1 constant below p = 1 | two equal sign coefficients, one deleted | ‖r₁x‖ₚ/‖(r₁+r₂)x‖ₚ = 2^{1/p−1} ≤ 2^{1/p} | consistent | none |
| 1.2 `rieszProduct_spectrum` | n = 0, 1; ratio B ≥ 3 | Σ_{j<J} kⱼ < k_J/(B−1); \|m\| ∈ k_J((B−2)/(B−1), B/(B−1)) ⊆ (k_J/A, Ak_J) iff B ≥ (2A−1)/(A−1) | true, strict | none |
| 1.2 `lacunary_sidon`, `dyadic_sidon` | A = 2, r = 2 | A^r = 4 ≥ max(3, 3); off-class kⱼ ≥ Akᵢ and ≤ k_{i+r}/A; bound 2r = 4 | true | none |
| 1.2 `familySidon_iff_interpolates` | K empty; C = 0; Λ empty | both sides false for nonempty Λ on empty K; both true for empty Λ | iff holds both ways | none |
| 1.3 `pisier_sidon`, Check | frequencies 0, 1, 2, coefficients 1 | E\|1+z+z²\|⁴ = 1+4+9+4+1 = 19; three phases 2n²−n = 15 | Check true, constant ≥ (19/15)^{1/4} | none |
| 2.1 `compare_moduli` | p = ∞; Mⱼ = 0 | Jensen and contraction hold at p = ∞; zero bound gives zero term | true | none |
| 2.1 `signs_phases` | fixed phases u | Σεⱼxⱼ = Σūⱼεⱼ(uⱼxⱼ), contraction π/2 each way | true | none |
| 2.1 `circular_vs_signs` | ν = δ₀; unbounded Z; p = ∞ | δ₀: m = M = 0, c = 0, any C; lower 2m/π from E\|cos\| = 2/π; p = ∞ lower M at n = 1 | true | none |
| 2.1 `gaussian_comparison_optimal` | sign cube; orthonormal pairs | lower (1/√π)/√(2/π) = 1/√2; upper (√n+√n)/(√2·√n) = √2 | both sharp | none |
| 2.1 Check | N = 1 … 10⁶ | E max\|gⱼ\|: 0.799, 1.129, 1.882, 2.748, 5.000 against √(log N/5): 0, 0.372, 0.679, 0.960, 1.662 | Check true | none |
| 2.2 `gaussian_covariance`, Check | coefficient 1 split into 1/√2, 1/√2 | Gaussian variance 1 both; sign masses ¼, ½, ¼ at −√2, 0, √2 | Check true | none |
| 2.2 `gaussian_matrix` | A = 0; row test | Σᵢ\|f(ΣⱼAᵢⱼyⱼ)\|² = ‖A(f(yⱼ))‖² ≤ ‖A‖²Σ\|f(yⱼ)\|² | true | none |
| 2.2 `real_gaussian_covariance_eq` | pinned library | same type and proof as `TauCeti.gaussianSecondMoment_eq_of_weakTwo_eq` | duplicate | R01 |
| 2.3 `bonami_iff` | p = q = 1; p = 1 < q; test 1+ur | ρ ≤ 1; ρ = 0; u² coefficient q((p−1)−(q−1)ρ²)/2 | iff true | none |
| 2.3 `poisson_logSobolev` | v = 1+ε cos | Ent(v²) = ε²+o(ε²); 2Σ\|n\|\|v̂(n)\|² = ε² | equality to second order | none |
| 2.3 `poisson_hypercontractive_iff` | ρ = 0; ρ = 1; p = 1 < q | averaging contracts; identity iff p = q; cosine test forces ρ = 0 | iff true at the ends | none |
| 2.3 `phase_affine_iff` | (1+εz)x; p = q | ‖1+εz‖ₚ = 1+pε²/4; ρ²q ≤ p; ρ ≤ 1 at p = q | true | none |
| 2.4 `sign_moment_sharp_low` | two equal vectors; interpolation | ratio 2^{1/p−1/q}; from R₂ ≤ √2R₁: exponent θ/(2(1−θ)) = 1/p−1 | sharp | none |
| 2.4 `sign_moment_four_two` | n equal coefficients; edge inequality | 3(a²−b²)² ≤ 4(a³−b³)(a−b) iff (a−b)² ≥ 0; Eh⁴ ≤ 3(Eh²)²; 3−2/n | true, sharp | none |
| 2.4 `bestSignConstant_asymptotic` | p = q; q ≥ p → ∞ | 1 at p = q; c_q/c_p ~ √(q/p), product → 1 | true | none |
| 2.4 `gaussian_width_perimeter` | n = 0; C whole space; strip | hypothesis fails for n = 0 and full mass; strip: w = a, D = 2φ(a) | equality for strips | none |
| 2.4 `gaussian_strip_dilation` | f = 0; n = 0 | strip is the space, C must be the space; both sides equal | true | none |
| 2.4 `momentBound_innerProduct_iff` | q < 1; unit vector | E\|⟨g,v⟩\|^q = E\|g₁\|^q‖v‖^q; Minkowski at q/p ≥ 1 | true | none |
| 3.1 `exponential_square_bound` | k = 0, 1; phases | (2k−1)^k ≤ (2e)^k k! since k! ≥ (k/e)^k; phases k^k ≤ e^k k! | series sums to (1−2eδv)⁻¹ | none |
| 3.1 `gaussian_exponential_square_sharp` | one real coefficient; circular sum | Σδ^k v^k E g^{2k}/k! = (1−2δv)^{−1/2}; circular realified to 2n real terms | true, equality on a line | none |
| 3.1 `small_tail_moment`, Check | S = r₁+r₂, q = 2 | EY ≤ d^q + K^q EY√η; E\|S\|² = 2, E\|S\|⁴ = 8, ratio 2 = K⁴ | true | none |
| 3.2 `ito_nisio`, Check | Σ rⱼeⱼ in ℓ² | each f: Σ\|f(eⱼ)\|² < ∞, scalar series converge; ‖Sₙ‖ = √n | Check true, common limit needed | none |
| 3.2 `ito_nisio_lp` | p < 1 | E supₙ‖Sₙ‖^p ≤ 2 supₙE‖Sₙ‖^p; ‖Sₙ−S‖^p ≤ 2^p sup‖Sₖ‖^p | true | none |
| 3.3 `gaussian_series_exp_iff` | δ = 0; one real, one complex scalar | real (1−2δσ²)^{−1/2} finite iff 2δσ² < 1; complex (1−δσ²)⁻¹ iff δσ² < 1 | thresholds match `1 + ‖I‖` | none |
| 3.3 `noC0_iff_gaussian_truncations` | eⱼ/√log(j+2) in c₀ | Σ(j+2)^{−s} ≤ 2^{−s}(1+2/(s−1)), s = t²/2; P(\|γ\|² > log(j+2)) = 1/(j+2) diverges | witness valid | none |
| 3.3 `hoffmannJorgensen_kwapien`, `noC0_iff_*` | c₀ basis with signs | partial sums ≤ ‖T‖, increments ≥ c; converse terms → 0 | both directions | none |
| 3.3 `containsC0_lp_iff` | no set of positive finite measure; scalar ℓᵖ | Lᵖ = 0 without the hypothesis; ℓᵖ and 𝕜 both free of c₀ | hypothesis needed, true | none |
| 4.1 `firstChaos_coordinates` | p = ∞, signs, X = ℝ | closed span ≅ ℓ¹, norm Σ\|cᵢ\|, truncations monotone | true | none |
| 4.1 `firstChaos_diagonal_iff`, Check | a₁ = a₂, b₁ = b₂, tuple (x, −x) | left side b(T₁x−T₂x), right side 0 | Check true | none |
| 4.1 `firstChaos_bochner_equiv` | p ≤ s; s ≤ p; p = s | forward 1, inverse K; inverse 1, forward K; isometry | matches the display | none |
| 4.1 `firstChaos_gaussianToRealSign_iff`, Check | x₁ = (1,1), x₂ = (1,−1) | π/(2m_ℂ) = √π; sign norm 2, Gaussian L² norm √3, 2/√3 = 1.155 > 2/√π = 1.128 | consistent | none |
| 4.1 `square_function_bounds`, Check | p = 4, s = 1, n equal coefficients | b from 2 to 4 is 3^{1/4}; fourth moment 3−2/n, Q = 1 | Check true | none |
| 4.2 `finite_dual_quotient`, Check | N = 1 Gaussian, p = 1; a(t) = t, p = ∞ | norm √(2/π)‖x‖, representative norm reciprocal; integral (1−1/(2n))⁻¹ → 1, not attained | Check true | none |
| 4.2 `endpoint_biorthogonal` | a = 0 on a set; i ≠ j | 0/0 = 0; E aᵢ·E conj(bⱼ) = 0; ‖bᵢ‖∞ = 1/E\|aᵢ\| | true | none |
| 4.2 `finite_bidual_norm` | z in X** | Lᵖ′(X*) norms Lᵖ(X**); Σzⱼ(fⱼ) = E⟨Σaⱼzⱼ, F⟩ | true | none |

Supplier citations of the sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | BanachValuedMartingales §7.2 | yes, on main | yes | deterministic sign and phase contraction, π/2 |
| 1.1 | BochnerSpaces §1.1 | yes, on main | yes | Pettis measurability |
| 1.1 | EntropyMethodAndProductConcentration §7.2 | yes, on main | yes | Lévy, constant 2, second-countable space |
| 1.2 | BanachSpaceTheory §5.4 | yes, on main | yes | dual of C(K), regular variation |
| 2.1 | BanachValuedMartingales §7.2 | yes, on main | yes | sharpness example, Riemann sums 2/π |
| 2.3 | BooleanFunctionAnalysis §§3.1–3.2 | yes, on main | yes | kernel, Walsh eigenvalues ρ^d |
| 2.3 | BooleanFunctionAnalysis §§4.1–4.2 | yes, on main | yes | two-point and cube inequality, 1 < q |
| 2.3 | BochnerSpaces §4.1 | yes, on main | yes | Minkowski 1 ≤ p ≤ q, applied to powers |
| 2.4 | BochnerSpaces §§2.4, 4.1 | yes, on main | yes | localized Fubini, Minkowski |
| 2.4 | GaussianIsoperimetryAndClusters §8.1 | yes, on main, earlier in the order | yes | enlargement bound Φ(a+r) for any set |
| 2.4 | GaussianIsoperimetryAndClusters §9.5 | yes, on main, earlier in the order | yes | Ehrhard for convex sets |
| 3.1 | EntropyMethodAndProductConcentration §1.4 | yes, on main | yes | Paley–Zygmund, strict event |
| 3.2 | EntropyMethodAndProductConcentration §7.2 | yes, on main | yes | Lévy |
| 3.2 | SeriesOfIndependentRandomVariables §3.3 | yes, on main | yes | real Lévy equivalence, Check only |
| 3.3 | BanachSpaceTheory §B4.1 | yes, on main | yes | the criterion is a paragraph of that section, as the README says |
| 3.3 | BochnerSpaces §2.4 | yes, on main | yes | localized Fubini |
| 3.3 | EntropyMethodAndProductConcentration §7.2 | yes, on main | yes | Lévy |
| 4.1 | BochnerSpaces §§2.4, 4.1, 4.2 | yes, on main | yes | Fubini, Minkowski, equal exponents |
| 4.2 | BochnerSpaces §8.1 | yes, on main | yes | integral pairing, norming simple functions |

- Source locators checked against the text: 8 (Latała–Oleszkiewicz 1999 Theorems 1, 2, 3 and Corollary 3 with pages 1922–1926; Itô–Nisio Theorems 3.1 and 4.1, pp. 37–40; van Neerven Theorems 3.20 and 13.6, preprint pp. 16 and 54). All agree with the README.
- Library declarations opened at the pins: 21 (among them `TauCeti.lintegral_Lp_lintegral_le`, `rademacherMoment_le_kahaneConst_mul`, `rademacherMoment_def`, `rademacherMeasure_eq`, `gaussianSecondMoment_le_of_weakTwo_le`, `multivariateGaussian_preimage_add_le`, `properComplexGaussianScalar`, `noiseKernel`, `noise`, `cubeNorm`; Mathlib `IndepFun.integral_bilin`, `IndepFun.integrable_bilin`, `isTightMeasureSet_of_isCompact_closure`, `isCompact_closure_of_isTightMeasureSet`, `isTightMeasureSet_singleton`, `IsTightMeasureSet.prodMk`, `map_pi_eq_stdGaussian`, `stdGaussian_map`, `tendstoInDistribution_inv_sqrt_smul_sum_stdGaussian`, `Measure.ext_of_charFunDual`, `poissonKernel`). All exist as cited.
- Cross-roadmap citations resolved: 19 rows above, all on main; `MarkovDiffusionOperators` and `SidonSetsAndLinearEquations`, named in the scope section, exist on main.
- Dependency check: `depcheck: 26 roadmaps, 110 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 88 `sorry` warnings and no error; no `set_option`, no `sorry` in a definition. The 125 elaborated types were compared with the README statements; the only difference found is C02.
- One-tactic probe on a scratch copy: none of the 88 open theorems closes with `simp`, `rfl`, `infer_instance` or `trivial`.
- Changes outside the folder: none. Pull-request text read against the head: no sentence contradicted.
- Downstream use: Hoffmann-Jørgensen–Kwapień (`noC0_iff_bounded_series_converge`), 7 clauses: Banach space → Mathlib; copy of c₀ → `ContainsC0` on Mathlib `C₀(ℕ, 𝕜)`; independence → Mathlib `iIndepFun`; symmetry → `IdentDistrib`; partial sums → `partialSum`; bounded-sum criterion → BanachSpaceTheory §B4.1; maximal inequality → EntropyMethodAndProductConcentration §7.2.
- Downstream use: Kahane–Khintchine (`sign_moment`, `phase_moment`, `gaussian_moment_bound`), 5 clauses: sign moments → Tau Ceti `rademacherMoment`; phase and Gaussian norms → `lawNorm` with `IsUnitLaw`, `IsStandardGaussianLaw`; cube inequality → BooleanFunctionAnalysis §4.2; affine phase estimate → §2.3; Gaussian limit → Mathlib central limit theorem.
- Downstream use: Pisier’s comparison (`pisier_sidon`), 5 clauses: Sidon bound → `SidonBound`; polynomial → `trigSum` on Mathlib `AddCircle.fourier`; phase norm → `lawNorm phaseLaw`; interpolating measure → BanachSpaceTheory §5.4; convolution bound → Tau Ceti `lintegral_Lp_lintegral_le`.

Overlap check: read BanachValuedMartingales, UMDSpaces, HilbertTransformAndLittlewoodPaleyTheory, SeriesOfIndependentRandomVariables (the open revisions listed for them change none of the cited sections’ ids), and by object EntropyMethodAndProductConcentration, GaussianFieldsSupremaAndExcursions and BooleanFunctionAnalysis; nothing has two owners. Deterministic sign and phase contraction: BanachValuedMartingales §7.2, cited. Real random series and Lévy’s equivalence: SeriesOfIndependentRandomVariables §3.3, cited. Scalar cube hypercontractivity: BooleanFunctionAnalysis §4.2, cited. The Rademacher projection on the finite cube with its UMD bound: UMDSpaces §6.1; this roadmap states only the biorthogonal projection on a general probability space. Exponential integrability “for some exponent” of Gaussian suprema: GaussianFieldsSupremaAndExcursions §3.3; the exact threshold for series is this roadmap’s. The one object owned twice is with the library, R01.

Source independence: 8 passages compared with 3 sources (Latała–Oleszkiewicz 1999, Itô–Nisio, van Neerven), none shared beyond formulas; largest share Hytönen–van Neerven–Veraar–Weis volume II, 30 of about 43 locators; its text and table of contents could not be read, so wording and contents were not compared with it. By the README’s own locators, its sections draw on the book’s 6.1, 6.5, 6.1, 6.1, 6.2, 6.2, 6.2, 6.4, 6.4, 6.3, 6.3 in that order, with the Notes (6.6) spread over §§1.1, 2.3, 2.4 and 3.3: not an order-preserving one-to-one match, and §4.1 after §3.3 is forced by its Needs line.

Research link: the layers state the Kahane–Khintchine inequalities with the constants of Latała–Oleszkiewicz (1994, 1999), Weissler (1980), the Itô–Nisio theorem (1968), the Hoffmann-Jørgensen–Kwapień theorem (Kwapień 1974) and Pisier’s Sidon comparison; the README’s scope names type, cotype, R-boundedness and γ-radonifying operators as users. Rests on the README and the three texts read.

## Not verifiable

- Hytönen, van Neerven, Veraar, Weis, volume II, Chapter 6 and Appendix E (30 chapter locators, 1 appendix locator, all twelve sampled sections): the publisher’s DOI is paywalled and recorded as such; no copy in the sources cache.
- Authors’ errata for volume II (pp. 21 and 39): the host timed out on two attempts.
- Weissler 1980, Theorem 1: publisher DOI paywalled.
- Latała–Oleszkiewicz 1994, pp. 101–104: the DOI in the README does not resolve (C01); no open copy found by title.
- Kwapień 1974, pp. 187–188: the DOI resolves to the journal’s page, which the sources service does not classify; not read.
- The public formalisation linked in §2.4 for the squared endpoint inequality was not opened.

Automatic checks set aside as false positives: the signature comparison lists 17 definitions as having lost a Borel-space or measurable-space instance; each is a definition whose body does not need that instance, and every theorem that uses them carries it.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators (Hytönen–van Neerven–Veraar–Weis II, 30 of about 43) could not be read: neither the wording nor the arrangement was compared with it. The pull-request description says the roadmap covers the book’s Chapter 6.
- **Licence.** README §2.4 (line 105) links a file of a public formalisation (`cslib-community/cslib-frontier`, `KhintchineKahane.lean`) for the bound `R₂ ≤ √2 R₁`; its licence and any reuse in `sign_moment_sharp_low` were not examined.
- **Licence.** The copy of Latała–Oleszkiewicz 1999 read here is the one on the first author’s university page, the link the README gives.
