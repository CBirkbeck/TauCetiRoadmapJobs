# Review of TypeCotype (pull request #6632 at e339baf)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, overclaimed or unowned. Every target of the sample and every headline theorem was recomputed on degenerate and extremal instances, and every supplier citation resolves on main to a section that states what is used. There are three small corrections and two format notes, none blocking. None of the 63 source locators could be checked, because the one cited book is behind a paywall and its errata page did not answer; this, and the closeness of the layer order to that one chapter, are left to the human reviewers.

## C01 — Two of the sorried statements hold by unfolding their definitions, so they ask an implementer for nothing

`tau_le_iff` and `summing_le_iff` in `TauCetiRoadmap/TypeCotype/Suggested.lean` (lines 228 and 353) each close in two lines on a copy of the file: unfold the supremum with `iSup_le_iff`, then apply `ENNReal.div_le_iff_le_mul` (the denominator is an `ofReal`, the constant is a coerced `ℝ≥0`). The hypotheses `1 ≤ p`, `1 ≤ s` and `1 ≤ q` are not used. `summing_diag` is already proved by `simp` in the file for the same reason.

If they are kept as sanity checks that the suprema say what the README's tests say, mark them as such (or prove them in place as `summing_diag` is); the README keeps the tests as targets either way.

## C02 — `TorusBound` and `LatticeBound` are declared again although the pinned Tau Ceti has them

`Suggested.lean` defines `TorusBound` and `LatticeBound` (lines 148 and 153), and §3.3 of the README uses them for `fourier_geometry`. The pinned Tau Ceti declares `TauCeti.TorusBound` and `TauCeti.LatticeBound` in `TauCeti/Analysis/Fourier/FourierType/Torus.lean`, with the same defining inequalities over an arbitrary finite index type, together with `FourierBound.latticeBound`, `FourierBound.torusBound` and `latticeBound_strongDual_iff_torusBound`. A reader of §3.3 cannot tell that part of the passage between the Euclidean, lattice and torus bounds is already in the library.

Import that module, state `fourier_geometry` and `fourier_two` with `TauCeti.TorusBound E (Fin 1)` and `TauCeti.LatticeBound E (Fin 1)`, and name the three declarations in §3.3 beside the citation of OperatorsOnBochnerSpaces §§7.1–7.2.

## C03 — `lawNorm` and `phaseLaw_probability` are attributed to RandomSums §1.1, which does not introduce them

The Conventions say "Use `lawNorm` from [RandomSums §1.1]" and "For `phaseLaw` use `phaseLaw_probability` from [RandomSums §1.1]" (line 13), and the docstring of `phaseLaw_probability` repeats the second. In RandomSums on main, `phaseLaw`, `phaseLaw_probability` and `synthesis` are introduced in its Conventions, and `lawNorm` appears in its §2.4 (`lawNorm_rademacherMeasure`); §1.1 introduces `SymmetricLaw` and the randomization identities. Point the two sentences and the docstring at RandomSums' Conventions and §2.4. No `*Needs:*` line changes: §§1.1, 2.1 and 2.4 are already listed.

## N01 — The `*Needs:*` line of §4.2 lists UMDSpaces §6.1, which only its Check uses

The statements and routes of §4.2 rest on §§1.3, 2.4 and 4.1; the comparison with `type_of_missing_l1_block` is in the Check. Marking the item "(Check only)" keeps an implementer of §4.2 from waiting on UMDSpaces Layer 6.

## N02 — Form of `Suggested.lean`

124 of the 196 declarations have no docstring (for example `type_cotype_transport`, `realification`, `matched_constants`, `block_constants`, `maurey`, `kwapien`, `pisier`). The module docstring would also say that the file states the headline theorems against the pinned libraries and that none of them is unstatable at the pins.

## Questions for the author

- In §7.1, `plus` bounds the independent-entry norm by the product norm (`Fₚ ≤ αₚ⁺ Dₚ`) and `minus` the reverse. Is this the assignment of α⁺ and α⁻ in the source at 7.5.3–5, after its erratum for p. 130? I could read neither the book nor the errata, so I could not compare; the README defines both constants itself, so no statement depends on the answer.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `tau_le_iff`, `cot_le_iff` | x = 0; lawNorm = ∞ with A = 0 | 0/0 = 0 both sides; without `MemLp`, ratio 0 ≤ 0 but ‖x‖ ≤ 0·∞ = 0 fails, so the hypothesis is needed | true | C01 |
| 1.1 `real_tests` | tuple (1,1) in ℝ | sum 0 or ±2; first moment 1, second moment 2, `rademacherSecondMoment` = √2 (pin: square root of the mean square) | true | none |
| 1.1 `realification`, `unit_endpoints`, `dual_cotype` | one vector; X = 0; p = 1 | both phase/sign factors π/2 by complex contraction; τ(1) = c(∞;1) = 1; c(∞,X∗) ≤ 1 | true | none |
| 1.2 `bochner_geometry` (sampled) | p ≤ r and p > r; q ≥ r and q < r; one-point space | Minkowski direction r ≤ s for type, t ≤ r for cotype; min(p,r), max(q,r) both needed; b^(−1/r)x isometric | true | none |
| 1.2 `scalar_lp_constants` (sampled) | n disjoint unit vectors; n copies of one vector | ratios n^(1/r−1/p) and √n/n^(1/p): infinite exactly for p > min(r,2); dual count for q | true | none |
| 1.3 `phase_grid`, `block_constants` (sampled) | n = 0; J = 3; N = 1, 2, 3 | sup over signs = Σ|xᵢ|; distortion sec(π/3) = 2; N=2: √2 ≤ √2; N=3: 1.80 ≤ 2.44; τ(ℓ¹_N) = N^(1/p′) | true | none |
| 1.4 `symmetric_law`, `symmetric_cotype`, `larger_cotype` (sampled) | Rademacher ξ; scaling ξ → λξ; q = ∞ | Jensen gives ‖ξ‖₁; bs = 3/2; Σ n^(−(r+q)/(2q)) ≤ (r+q)/(r−q); ζ(3/2)^(1/s) ≤ 1.09 ≤ 2 | true | none |
| 2.1 `summing_of_cotype` | T = 0 with c = ∞; functional; n copies | 0 ≤ ∞·0 = 0; π(q,p;f) = ‖f‖ for q ≥ p; n^(1/q−1/p) → ∞ for q < p | true | C01 |
| 2.2 `lorentz_one_le_lp`, sharpness | q = 1; (q,r) = (2,4), f = t^(−1/6) | L(1,r) = 1; D₂ = 3/2, ‖f‖₄ = 3^(1/4), L(2,4) = 3^(3/4)/2, product 3/2 | true | none |
| 2.2 `pisier_domination`, `mixed_iff_lorentz` | q = 1; T = 0 | Hölder: D_q ≤ ‖f‖₁^(1/q)‖f‖∞^(1/q′); 1−(1−x)^q ≤ qx; Σ‖Tfᵢ‖^q ≤ C^q‖Σ|fᵢ|‖∞^q | true | none |
| 2.3 `coefficient_tail`, `coefficient_lp` | n = 0; disjoint cells of mass b | empty supremum 0; D_q = 1, joint tail 1, ‖M‖_q = ‖x‖_q recovers c(q) | true | none |
| 2.4 `sixfold_moment`, `comparable_law`, `gaussian_comparison` (sampled) | q = 2; ξ → λξ; X = 0 with A = 0 | s = 6q; first constant ≤ 9.7 ≤ 24; second 2e ≤ 6; 32√6 = 78.4 ≤ 80; CM² scales by λ; log 0 = 0 | true | none |
| 2.5 `lattice_concavity`, `khintchine_maurey` (sampled) | q = 2, 3, 5, 10, 15, 20; disjoint positive vectors | q^(1/q)L(q,2q) = 1.61, 1.84, 1.99, 2.06, 2.07, 2.07 < 3; ×√(2q−1) ≤ 2.93√q ≤ 5√q; Pᵣ = Σxᵢ | true | none |
| 2.6 `lattice_taylor_bounds`, sharpness (sampled) | E = ℓ²₂, z = e₁+ie₂; L¹ of the circle | Taylor norm 1, modulus (1,1) of norm √2; modulus norm 1 against 2/π | true | none |
| 3.1 `gaussian_synthesis`, `gaussian_two` | A = 0 with c = ∞; t = 2√log(2C) | f = 0 so 0 ≤ 0; C·exp(−t²/4) = 1/2; cᵍ(2) ≤ c(2) since ‖g‖₂ = 1 | true | none |
| 3.2 `factors_iff`, `maurey`, `kwapien` (sampled, headline) | C = 0; X = 0; x = y | forces T = 0; zero Hilbert space, constant 0; ‖Ty‖ ≤ c‖T‖G₂(y) ≤ c‖T‖τ‖x‖₂ | true | none |
| 3.2 `cone_sandwich` | I, J empty; sublinear functional of the route | p(0) ≥ 0 from the hypothesis, T ≤ p gives both families of inequalities | true | none |
| 3.3 `fourier_geometry`, `fourier_two` | one frequency | constants ≥ 1; H_p′ ≤ A‖x‖_p gives τ(p;p) ≤ A; ‖x‖_p′ ≤ B H_p gives c(p′) ≤ B | true | C02 |
| 4.1 `submultiplicative_gain`, `finite_test` (headline) | X = 0; k = 0, 1; ℓ¹_N, ℓ∞_N | f(0) = 0; t(1) = 1 not < 1 unless X = 0; √((a+1)/a)·a^δ ≤ √2 N^δ; √2·2^(1/b) ≤ 1.68 ≤ 2; t(N) = d(N) = √N | true | none |
| 4.2 `near_extremizers`, `missing_blocks`, `maurey_pisier` (sampled, headline) | N = 1, 2; X = 0 | 2.5^(N+1) = 15.6 ≥ 4 log 2; 2.5^(2(N+1)) = 244 ≥ 8 log 2; 4/√(1−δ) ≤ 5; N^(1/p′) ≤ Dτ(p) | true | none |
| 4.3 `konig_tzafriri` | p = 2, T = 1, Hilbert space | q = 6 (ℝ), 38 (ℂ); c = 1 ≤ 2, 3; final factor (4/(3J²))^(1/q) ≤ 1 | true | none |
| 5.1 `projection_norm`, `norming_projection` (sampled) | n = 0; p = 2 Hilbert; X∗ against a norming Y | 0 = 0; constant 1; ‖P_X‖ ≤ K(p,X) ≤ ‖P_Y‖ ≤ ‖P_X∗‖ ≤ ‖P_X‖ | true | none |
| 5.1 `k_realification`, `projectionAt_complexification` (sampled) | E = ℝ | (π/2)·(π/2) = π²/4 each way; 2·π²/4 = π²/2; Gaussian norm of a real vector is ‖x‖ | true | none |
| 5.2 `dual_type`, `k_lower_l1`, `finite_chaos_dual` (sampled) | X = 0; one sign with X = ℓ¹; n = 4 | 0 ≤ 0; inverse norm 1; diagonal kernel of norm 1 has image E|Σrᵢ| ≥ √n/κ(2,1) | true | none |
| 5.3 `k_law_lower`, `k_law`, `gaussian_projection` (sampled) | unit ξ; Hilbert space | ‖ξ‖₁² = 1; A = B = 1; 1 ≤ 1; without ‖ξ‖₂ = 1, P² = E|ξ|²·P | true | none |
| 6.1 `projection_gap`, `walsh_semigroup`, `walsh_resolvent` (sampled) | P = I, P = 0; t = 0; constant polynomial | 2‖x‖ and ‖x‖; r = 1 leaves only s = ∅; N/2 ≤ TN^(1/p) gives N ≤ (2T)^(p′); (2L/sin θ)² = 4L²+1 | true | none |
| 6.2 `k_of_type`, `pisier` (headline) | L ≥ 16π | arg z ≤ arctan(1/(2L)) = π/2 − θ; 3.04(4L²+1) ≤ 10L·exp(πL) | true | none |
| 7.1 `mask_bounds`, `higher_products`, `mask_change_moment` (sampled) | X = 0; Hilbert at p = 2; d = 2 | all constants 0; α⁺ = α⁻ = α = 1; exponent d−1 = 1; two Kahane steps each way | true | none |
| 7.2 `discrete_hilbert`, `triangle_witness`, `cotype_of_triangle` (sampled, headline) | n = 1, 2; diagonal j = i | junk value x/0 = 0 is the intended kernel; Σ(1−k/N)/k = H_(N−1) − (N−1)/N ≥ log N − 1; n = 1 gives −1 | true | none |
| 7.3 `diagonal_iff`, `lattice_contraction` | N = 2, 32; one entry | E|gg′| = 2/π ≥ log N/(2e) to N = 31, then 0.316(log N−1); 2 log N+1 ≤ 2 log 2N; 3(2q−1) ≤ 6q; ‖gg′x‖₂ = ‖x‖ | true | none |
| 8.1 `InterpolationBounds`, second-mean Check | E = 0 with τ_F = ∞; θ = 1/2, p₀ = p₁ = 2 | blend 0·∞ = 0 and W = 0; ∫dt/(1+t²) = π/2; both weighted norms of 2t/(π(1+t²)) equal 1/√π | true | none |
| 8.2 `schatten_even`, `schatten_masks` (sampled, headline) | n = 1; N×N all-ones and Walsh matrices | words have expectation 0 or 1; norms N and N^(1/2+1/r), ratio N^(±(1/2−1/r)); r = 2 gives 1 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RandomSums §1.1 | yes | yes | field symmetry, randomization; see C03 for two names |
| 1.1 | RandomSums §2.1 | yes | yes | `signs_phases`, factor π/2, 1 ≤ p ≤ ∞ |
| 1.1 | RandomSums §2.4 | yes | yes | κ(q,p), `bestSignConstant`, `MomentBound` |
| 1.1 | BanachSpaceTheory §B6.Cotype2 | yes | yes | real second-moment transport, Hilbert case, repetition |
| 1.2 | BochnerSpaces §§3.2, 4.1, 4.2 | yes | yes | simple density, Minkowski for p ≤ q < ∞, Fubini |
| 1.3 | RandomSums §2.4 | yes | yes | √((q−1)/(p−1)) for real signs |
| 1.3 | OperatorsOnBochnerSpaces §§3.2, 3.3 | yes | yes | both isometric Bochner interpolation formulas, p₀ < ∞ |
| 1.3 | NoncommutativeIntegration §2.3 | yes | yes | operator estimate of the complex method |
| 1.4 | RandomSums §§1.1, 2.1 | yes | yes | `polar_law`, coefficientwise contraction |
| 2.3 | RandomSums §2.1 | yes | yes | contraction with unit bound |
| 2.3 | BochnerSpaces §4.1 | yes | yes | Minkowski in the level variable |
| 2.4 | RandomSums §§2.1, 2.4 | yes | yes | `compare_moduli`; moment comparison and its Gaussian transfer |
| 2.5 | RandomSums §2.4 | yes | yes | real-sign constants |
| 2.5 | MarcinkiewiczSpaces §3.5 | yes | yes | principal ideal is an AM-space with unit; Kakutani onto C(K,ℝ), u to 1 |
| 2.6 | RandomSums §§1.1, 2.4 | yes | yes | as above |
| 2.6 | MarcinkiewiczSpaces §3.5 | yes | yes | as above |
| 3.1 | RandomSums §§2.1, 2.2 | yes | yes | covariance domination on tuples of different lengths, all p > 0 |
| 3.1 | BochnerSpaces §§3.2, 4.2 | yes | yes | simple approximation, Fubini |
| 3.2 | RandomSums §2.2 | yes | yes | `gaussian_covariance` |
| 3.3 | OperatorsOnBochnerSpaces §§7.1, 7.2 | yes | yes | Euclidean, torus and lattice bounds equivalent; see C02 |
| 4.1 | RandomSums §§1.1, 2.4 | yes | yes | randomization of rows; κ |
| 4.2 | RandomSums §2.1 | yes | yes | Gaussian maximum on ℓ∞ blocks (its Check) |
| 4.2 | UMDSpaces §6.1 | yes | yes | `type_of_missing_l1_block`, no UMD hypothesis; Check only (N01) |
| 4.3 | RandomSums §2.1 | yes | yes | contraction |
| 5.1 | RandomSums §§2.1, 2.4, 4.2 | yes | yes | `finite_unit_projection`; exact norm stated here |
| 5.1 | BochnerSpaces §§4.2, 8.1 | yes | yes | integral pairing with a closed norming subspace |
| 5.1 | OperatorsOnBochnerSpaces §2.5 | yes | yes | Gaussian complexification norm, real copy isometric |
| 5.1 | UMDSpaces §6.1 | yes | yes | first Walsh projection, exponent independence |
| 5.2 | RandomSums §§2.4, 3.3, 4.1, 4.2 | yes | yes | c₀ criterion; unique expansions; finite dual |
| 5.2 | BochnerSpaces §3.2 | yes | yes | simple density |
| 5.3 | RandomSums §2.2 | yes | yes | covariance comparison |
| 5.3 | UMDSpaces §6.1 | yes | yes | Walsh orthogonality on the cube |
| 6.1 | UMDSpaces §6.1 | yes | yes | vector-valued Walsh expansion |
| 6.2 | OperatorsOnBochnerSpaces §2.5 | yes | yes | Gaussian complexification |
| 7.1 | RandomSums §§1.1, 2.1, 2.4, 4.1 | yes | yes | joint-law identity, contraction, moments, spans |
| 7.1 | BochnerSpaces §4.1 | yes | yes | mixed Minkowski |
| 7.2 | BochnerSpaces §4.2 | yes | yes | Fubini |
| 7.2 | UMDSpaces §§1.2, 6.1 | yes | yes | β⁺ and the randomized Stein inequality |
| 7.2 | SchattenClassesAndSchurMultipliers §§1.2, 4.1 | yes | yes | finite-rank norming; ‖S_M‖_p = ‖S_(Mᵗ)‖_p′ |
| 7.2 | NoncommutativeIntegration §§6.3, 7.5 | yes | yes | p = 1 Khintchine; used by the Check |
| 7.3 | RandomSums §2.4 | yes | yes | κ |
| 8.1 | RandomSums §4.1 | yes | yes | `firstChaos`, unique coefficients |
| 8.1 | BochnerSpaces §4.2 | yes | yes | Fubini isometry |
| 8.1 | OperatorsOnBochnerSpaces §§3.2, 3.3 | yes | yes | stated for p₀ ≤ p₁; README swaps the couple otherwise |
| 8.1 | NoncommutativeIntegration §§2.2, 2.3, 2.5 | yes | yes | couples; complex method; finite vector-valued sequence identity |
| 8.2 | NoncommutativeIntegration §§1.4, 1.5, 7.5, 8.3 | yes | yes | trace Hölder; Schatten identification; type min(p,2), cotype max(p,2); UMD |
| 8.2 | SchattenClassesAndSchurMultipliers §§1.1–1.3 | yes | yes | gauge with compact endpoint, finite-rank norming, interpolation |

- Source locators checked against the text: 0 of 63 (53 to Chapter 7, 3 to Appendix F, 7 to the errata); see Not verifiable.
- Library declarations opened at the pin: `TauCeti.HasType`, `HasCotype` (`Analysis/Normed/Module/RademacherSum/TypeCotype.lean`), `HasGaussianCotype` (`GaussianSum/Cotype/Basic.lean`), `rademacherSecondMoment`, `rademacherMoment`, `kahaneConst` (explicit, not the best constant, so `bestSignConstant` is no duplicate), `gaussianSecondMoment_le_two_mul_rademacherSecondMoment`, `weakLpNorm`, `summingENorm_def`, `eLorentzNorm` (weight t^(1/p), measure dt/t), `secondMean` (maximum of the two weighted norms), the Taylor norm of `Complexification`, `ContinuousLinearMap.complexify`, `FinitelyRepresentable`, `SchattenClass` and `norm_schattenClass_top`, `TorusBound`, `LatticeBound`; the nine Lorentz and rearrangement names of §2.2 all exist.
- Cross-roadmap citations resolved on main: 47 rows above, all found and stating what is used.
- The shared definitions of `Suggested.lean` (11 from RandomSums, 5 from OperatorsOnBochnerSpaces, 8 from UMDSpaces) are character for character those of the suppliers' own files, so the conventions agree.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean` from the worktree: succeeds, 125 `sorry` warnings and nothing else. The elaborated types were compared with the README statements; the 50 binders reported as dropped are `[BorelSpace 𝕜]`, `[MeasurableSpace 𝕜]`, probability instances of laws the statement does not mention, and completeness on definitions that do not need it; no statement lost a hypothesis it needs.
- Headline theorems (from the Summary): `cotype_iff_gaussian_bound` with `gaussian_comparison`; `pisier_domination` and `lorentz_factorization`; `finite_test`; `kwapien` with `maurey`; `maurey_pisier`; `pisier`; `cotype_of_triangle`; `schatten_masks`. All are stated; none is unstatable at the pins.
- Downstream use: Kwapień's theorem, 5 clauses: Banach space over ℝ or ℂ → Mathlib; unit and Gaussian laws → RandomSums Conventions; τ(2), c(2) → §1.1; Hilbert copy with distortion → §3.2; bound τᵍcᵍ → §3.2. Pisier's theorem, 4 clauses: unit law → RandomSums; K-convexity → §5.1; nontrivial type → §4.1; dual → Mathlib `StrongDual`. Maurey–Pisier, 4 clauses: uniform blocks at fixed D → §1.3; nontrivial type, finite cotype → §4.1; each D > 1 → §4.2. All three elaborate as written in `Suggested.lean`; no extra hypothesis was needed.

Overlap check: read UMDSpaces, RandomSums, HilbertTransformAndLittlewoodPaleyTheory; the implication from a missing ℓ¹ block to nontrivial type is shared with UMDSpaces §6.1, which owns the qualitative real form (`type_of_missing_l1_block`), while this roadmap owns the quantitative form over both fields and the cotype half, as its scope section says; the real first Walsh projection and its bound by β⁺ are owned by UMDSpaces §6.1 and cited; laws, moment constants and closed spans are owned by RandomSums and cited. OperatorsOnBochnerSpaces' scope leaves Kwapień's characterization to a roadmap on type and cotype. Nothing else shared.

Source independence: 0 passages compared with 1 source, because the text could not be read; largest share Hytönen–van Neerven–Veraar–Weis, *Analysis in Banach Spaces II*, 63 of 63 locators; contents not compared (the table of contents is not readable either). From the README's own locators: Layer 2 ↔ 7.2.1–15 with §§2.1–2.5 in the book's order, Layers 5–6 ↔ 7.4, Layer 7 ↔ 7.5, with 7.1.3, 7.1.11–12, 7.1.14–15, 7.1.20–24, 7.4.15–17, 7.5.6 and 7.5.16–17 placed in other layers and §2.6 and Layer 8 the roadmap's own; the order 2.1 → 2.2 → 2.3 → 2.4 is forced by their `*Needs:*` lines.

Research link: the headline targets are Kwapień's isomorphic characterization of Hilbert spaces, the Maurey–Pisier theorem and Pisier's theorem that K-convexity is nontrivial type, as presented in Hytönen, van Neerven, Veraar and Weis (2017), Chapter 7; UMDSpaces §6.1 and OperatorsOnBochnerSpaces' scope already refer to them. Rests on the README's citations and those two roadmaps.

## Not verifiable

- Every locator into *Analysis in Banach Spaces II* (Chapter 7 and Appendix F), including those of the sampled §§1.2, 1.3, 1.4, 2.4, 2.5, 2.6, 3.2, 4.2, 5.1, 5.2, 5.3, 6.1, 7.1, 7.2 and 8.2: the DOI resolves only to the publisher's paywalled page, and no copy is in the operator's texts.
- The seven links to the authors’ corrections for the printed edition (pp. 56, 57–58, 102, 107–108, 129, 130): the authors' page did not answer in three attempts.
- The explicit constants that the README derives beyond the book (24CM², 6‖ξ‖ₕ, 12√(q log(80√qC)), 5√q, the exponents of §4.2, q = 2+(LT)^(p′), 4π(2T)^(p′)) were recomputed from the README's own routes, as the table shows, not compared with the source.

## Source issues

- none

## For the human reviewers

- Not tested: all 63 locators cite one book (Hytönen–van Neerven–Veraar–Weis, vol. II, Chapter 7, Appendix F, and its errata). Neither its text nor its table of contents could be read, so wording and arrangement were not compared.
- Scope: by the README's own locators, §§2.1–2.5 run through 7.2.1–15 in the book's order and Layers 5–7 through 7.4 and 7.5; the description says the aim is to formalize the book's three volumes. Whether this is the roadmap's own organisation is yours to decide.
- Scope: no primary source (Kwapień, Maurey–Pisier, Pisier, König–Tzafriri) is cited for the headline theorems; the book is the only reference.
- Licence: the errata link is to a page of one of the authors at TU Delft; it did not answer, so its content and status were not seen.
