# Review of TypeCotype (pull request #6632 at dcacb79)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, overclaimed or unowned, and the three small corrections and two format notes of the previous review are all repaired at this head. Every sampled target and every headline theorem was recomputed on degenerate and extremal instances, and every supplier citation resolves on main to a section that states what is used. There is one small correction and one format note, neither blocking, and one question about a proof sketch. None of the source locators could be checked, because the one cited book is behind a paywall and the authors' corrections page did not answer; this, and the closeness of Layers 2 and 7 to two sections of that one chapter, are left to the human reviewers.

## C01 — `cot_le_iff` uses neither `1 ≤ q` nor `1 ≤ s`, and holds by unfolding once the moment is finite

An implementer reading the signature would look for where the two lower bounds enter, and they do not. On a copy of `TauCetiRoadmap/TypeCotype/Suggested.lean` (the statement is at line 230), replacing `hq`, `hs` by the single fact `lawNorm ν s x ≠ ∞` for every finite tuple, the equivalence closes with the same two lines that now prove `tau_le_iff`: `simp only [cot, cotypeAt, iSup_le_iff]`, then `ENNReal.div_le_iff_le_mul`. The moment hypothesis `MemLp id s ν` is what is needed, exactly as §1.1 says ("the cotype infimum at s=∞ can vanish without being an admissible multiplier").

Drop `hq` and `hs` from the signature. If the statement is kept as the third check that the suprema give the intended finite tests, it would join `tau_le_iff`, `summing_le_iff` and `summing_diag` in the sentence of the module docstring that lists them.

## N01 — The Lean file states every target, and its docstring does not say which are the headline theorems

`Suggested.lean` has 123 sorried statements, among them route lemmas (`cone_sandwich`, `simple_orthonormal`, `block_minimum_mul`, `lorentz_one_add_le`), and its docstring calls them signatures that "illustrate the proposed interfaces". A sentence in the module docstring naming the eight or so theorems the finished roadmap is tested against (those of the README's Summary) would let a reader tell them from the supporting statements.

## Questions for the author

- In §4.1, how does the sketch for the type half of `dyadic_geometry` treat the largest vector, which has no preceding block? Bounding the largest entry of each block by the ℓᵖ average of the preceding one and then applying Hölder, I get `τ(p) ≤ 2^(1/p) (D^(p′) − 1)^(1/p′) + 1`, or `3^(1/p) D` if the first vector is counted twice, and neither is below `2^(1/p) D` for large D. The stated bound is true: bounding `(Σ_(B_k) ‖xᵢ‖²)^(1/2)` by `‖x_(2ᵏ)‖^(1−p/2) s_k^(p/2)`, with s_k the ℓᵖ norm of block k, and using Hölder with three exponents gives the constant `2^(2/p−1) ≤ 2^(1/p)`. The sketch is too short for me to tell which argument is meant, so this is a question and not a correction.

## Verified sound

The findings of the previous review at this head:

- Its C01 (two statements that hold by unfolding): repaired. `tau_le_iff` and `summing_le_iff` are proved in place, §1.1 says "follows directly since the sequence norm is finite", §2.1 says "follows by unfolding the supremum", and the module docstring marks the three proofs as checks.
- Its C02 (`TorusBound`, `LatticeBound` declared again): repaired. The local definitions are gone, the file imports `TauCeti.Analysis.Fourier.FourierType.Torus`, `fourier_geometry` and `fourier_two` use `TauCeti.LatticeBound E (Fin 1)` and `TauCeti.TorusBound E (Fin 1)`, and §3.3 names `FourierBound.latticeBound`, `FourierBound.torusBound` and `latticeBound_strongDual_iff_torusBound`.
- Its C03 (two names attributed to RandomSums §1.1): repaired. The Conventions now read "as in [RandomSums §2.4]" for `lawNorm` and "from the [conventions of RandomSums]" for `phaseLaw_probability`; both places hold those names on main.
- Its N01 (UMDSpaces §6.1 in the `*Needs:*` of §4.2): repaired. The item is gone from the line and the Check opens "For this check only".
- Its N02 (docstrings): repaired. All 192 declarations carry one, and the module docstring says that all headline theorems can be stated at the pins.
- Its question on `plus` and `minus`: the README now cites II, Proposition 7.5.4(2), p. 132 for the assignment; not checked against the text (below).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `cot_le_iff` | ν = δ₀; x = 0; q, s below 1 | zero moment: sup = ∞ and test fails, both false; 0/0 = 0; proof by unfolding needs only finite moment | true | C01 |
| 1.1 `realification`, `unit_endpoints`, `dual_cotype` | X = ℂ, x = (1, i) at s = ∞; one vector; p = 1 | sign sup √2, phase sup 2, ratio ≤ π/2; τ(1) = c(∞) = 1; c(∞, X∗) ≤ 1 = τ(1, X) | true | none |
| 1.3 `phase_grid`, `block_constants` (sampled) | J = 3; N = 1, 2; N ≥ 3 | distortion sec(π/3) = 2; N = 1: 1/2 ≤ 1 ≤ 2^(1/p′); N = 2: τ = 2^(1/p′) ≤ 3.77^(1/p′); (e(s−1))^(1/p′) ≤ (2e log N)^(1/p′) | true | none |
| 1.4 `symmetric_law`, `symmetric_cotype`, `larger_cotype` (sampled) | ξ → λξ; q = ∞; r = 2q | both sides scale by λ; bs = 3/2; Σ n^(−(r+q)/(2q)) ≤ (r+q)/(r−q); ζ(3/2)^(1/s) ≤ 1.17 ≤ 2 since s ≥ 6 | true | none |
| 2.1 `summing_of_cotype`, `weakLp_evaluation` (sampled) | functional f, n copies; T = 0 | π(q,p;f) = ‖f‖ for q ≥ p; n^(1/q−1/p) → ∞ for q < p; sup over signs equals weak ℓ¹ norm | true | none |
| 2.2 `lorentz_one_le_lp`, sharpness (sampled) | q = 1; (q, r) = (2, 4), f = t^(−1/6) | L(1, r) = 1; weight exponent gives (q(r−1)/(r−q))^(1/r′)/q; D₂ = 3/2, ‖f‖₄ = 3^(1/4), L = 3^(3/4)/2 | true | none |
| 2.2 `pisier_domination`, `mixed_iff_lorentz`, `summing_of_domination` (sampled, headline) | q = 1; x = 0; layers of height h | Hölder on the tail integral; Σ h μ{f > jh}^(1/q) → D_q; Σ‖Tfᵢ‖^q ≤ C^q ‖Σ|fᵢ|‖∞^q | true | none |
| 2.3 `coefficient_tail`, `coefficient_lp` | n = 0; disjoint cells of mass b | empty supremum 0 on both sides; joint tail 1, ‖M‖_q = ‖x‖_q, so c(q) ≤ q^(1/q)C is consistent | true | none |
| 2.4 `sixfold_moment`, `comparable_law`, `gaussian_comparison` (headline) | q = 2 and q → ∞; ξ a sign; X = 0 | first constant 7.7 and 4.2 ≤ 24; excess factor 12.9 ≤ 32; 2e = 5.44 ≤ 6; 32√6 = 78.4 ≤ 80; log 80 > 0 on X ≠ 0 | true | none |
| 2.5 `lattice_concavity`, `khintchine_maurey` (sampled) | E = ℝ, n = 1; r = 2q; disjoint vectors | q^(1/q)L ≥ 1 since the weight has L¹ norm 1; L(q,2q) ≤ 2; 3√(2q−1) ≤ 4.25√q ≤ 5√q | true | none |
| 2.6 `lattice_taylor_bounds`, sharpness | E = ℓ²₂, z = e₁ + i e₂; L¹ of the circle | Taylor norm 1, modulus norm √2 ≤ π/2; modulus norm 1 against 2/π | true | none |
| 3.1 `gaussian_two` | scalars, A = 1; X = 0, A = 0 | 4√log 2 = 3.33 ≥ 1; complex tail E(|g|−t)₊² ≤ e^(−t²); C e^(−t²/4) = 1/2 at t = 2√log 2C | true | none |
| 3.2 `cone_sandwich`, `factors_iff`, `maurey`, `kwapien` (sampled, headline) | I, J empty; V = 0 with f = 1; X = 0; C = 0 | T = 0 works; both sides false; zero Hilbert space with constant 0; ‖Ty‖₂ ≤ c‖T‖G₂(y) ≤ c‖T‖τ‖x‖₂ | true | none |
| 3.3 `fourier_geometry`, `fourier_two` (sampled) | one frequency; p = 1; direction of each bound | `LatticeBound` is ℓᵖ → L^q, giving τ(p) ≤ C; `TorusBound` is Lᵖ → ℓ^q, giving c(p′) ≤ C by Minkowski with p ≤ p′ | true | none |
| 4.1 `submultiplicative_gain`, `finite_test` (sampled, headline) | X = 0; k = 0, 1; b ≥ 2/δ | t(0) = 0, t(1) = 1 not < 1 on X ≠ 0; f(i) ≤ √(2i)(n/i)^δ; √2·2^(1/4) = 1.68 ≤ 2 | true | none |
| 4.1 `dyadic_geometry` | scalars; p = 2; decreasing rearrangement | D ≥ 1 and τ = 1; D = ∞ at p = 2; type constant 2^(2/p−1) ≤ 2^(1/p); cotype (2D^q + 1) ≤ 3D^q | true | question |
| 4.2 `near_extremizers`, `missing_blocks`, `maurey_pisier` (headline) | ε = 1 and ε → 0; N = 1, 2; X = 0 | distortions 1.07/0.72 and 1.25/0.7, both ≤ 2; 2.5^(N+1) = 15.6 ≥ 4 log 2; (50/39)³ = 2.1 ≥ 2; zero space contains no ℓ¹₁ | true | none |
| 4.3 `konig_tzafriri` (sampled) | p = 2, T = 1; ℓ∞_N over ℝ; ℓʳ, r > 2 | q = 6 and 38; τ(2, ℓ∞_N)² ≥ 1 + log₂N gives q ≥ log₂N, so N^(1/q) ≤ 2; q = 4r − 2 ≥ r | true | none |
| 5.1 `projection_norm`, `norming_projection`, `k_change_moment` (sampled) | n = 0; p = 2 Hilbert; Y = X in X∗∗ | 0 = 0; constant 1; K(p′, Y) ≤ K(p′, X∗) = K(p, X) ≤ K(p, Y∗) = K(p′, Y) | true | none |
| 5.2 `dual_type`, `k_lower_l1`, `finite_chaos_dual` | X = 0 with K = ∞; n signs; ι empty | 0 ≤ 0·∞ = 0; image norm E|Σrᵢ| ≥ √n/κ(2,1); both sides 0 | true | none |
| 5.3 `k_law_lower`, `k_law`, `gaussian_projection` (sampled) | unit ξ; scalars | ‖ξ‖₁² = 1; A = B = 1 gives equality; 1 ≤ 1; without ‖ξ‖₂ = 1, P² = E|ξ|²·P | true | none |
| 6.1 `projection_gap`, `walsh_resolvent` (sampled) | P = I, P = 0; a ≥ 1/2; rays at ±θ | 2‖x‖ and ‖x‖; N ≤ (2T)^(p′) from N/2 ≤ TN^(1/p); |σ|/|s| = 1/(2L), Neumann factor 2 | true | none |
| 6.2 `walsh_analytic`, `k_of_type`, `pisier` (headline) | L ≥ 16π; X = 0 | (2L/sin θ)² = 4L² + 1; arc ≤ e, rays ≤ 1/π; tan(arg z) ≤ 1/(2L) = cot θ; both sides true on 0 | true | none |
| 7.1 `mask_bounds`, `mask_change_moment`, `higher_products` (sampled) | Hilbert at p = 2; p < q; d = 3 | all constants 1; D_q ≤ B²D_p with A = 1; exponent d − 1 = 2 | true | none |
| 7.2 `discrete_hilbert`, `triangle_witness`, `cotype_of_triangle` (sampled, headline) | n = 1, 2; diagonal j = i | x/0 = 0 is the intended kernel; H_(n−1) − (n−1)/n ≥ log n − 1; n = 1 gives −1 ≤ 0 | true | none |
| 7.3 `diagonal_iff`, `lattice_contraction` | N = 31, 32; E = ℝ, q = 2 | 2/π = 0.6366 ≥ log 31/(2e) = 0.6317; 0.316(log 32 − 1) = 0.78 ≥ 0.64; 3(2q−1) ≤ 6q; bound 24 ≥ 1 | true | none |
| 8.1 `InterpolationBounds`, second-mean Check | E = 0 with τ_F = ∞; θ = 1/2, p₀ = p₁ = 2 | blend 0·∞ = 0 and W = 0; ∫dt/(1+t²)² = ∫t²dt/(1+t²)² = π/4, both norms 1/√π | true | none |
| 8.2 `schatten_even`, `schatten_masks` (sampled, headline) | n = 1; N×N all-ones and Walsh matrices | Hilbert–Schmidt gives τ(2) ≤ 1; norms N and N^(1/2+1/r), ratio N^(±(1/2−1/r)), bounded only at r = 2 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RandomSums Conventions, §2.4 | yes | yes | `phaseLaw_probability`; `lawNorm_rademacherMeasure`, κ, `bestSignConstant`, `MomentBound` |
| 1.1 | RandomSums §§1.1, 2.1, 2.4 | yes | yes | `polar_law`; `signs_phases` with π/2 for 1 ≤ p ≤ ∞; κ |
| 1.1 | BanachSpaceTheory §B6.Cotype2 | yes | yes | real second-moment type and cotype, reindexing, padding |
| 1.2 | BochnerSpaces §§3.2, 4.1, 4.2 | yes | yes | simple functions, Minkowski, Fubini |
| 1.3 | RandomSums §2.4 | yes | yes | real-sign moment bound |
| 1.3 | OperatorsOnBochnerSpaces §§3.2, 3.3 | yes | yes | both isometries, stated for p₀ ≤ p₁, p₀ < ∞ |
| 1.3 | NoncommutativeIntegration §2.3 | yes | yes | complex method |
| 1.4 | RandomSums §§1.1, 2.1 | yes | yes | `polar_law`, `compare_moduli` |
| 2.3 | RandomSums §2.1; BochnerSpaces §4.1 | yes | yes | contraction; Minkowski |
| 2.4 | RandomSums §§2.1, 2.4 | yes | yes | `compare_moduli`; moment bounds and Gaussian block limit |
| 2.5, 2.6 | RandomSums §§1.1, 2.4; MarcinkiewiczSpaces §3.5 | yes | yes | principal ideal is AM with unit; Kakutani onto C(K, ℝ), u to 1 |
| 3.1 | RandomSums §§2.1, 2.2; BochnerSpaces §§3.2, 4.2 | yes | yes | `gaussian_covariance` for tuples of different lengths, 0 < p < ∞ |
| 3.2 | RandomSums §2.2 | yes | yes | as above |
| 3.3 | OperatorsOnBochnerSpaces §§7.1, 7.2 | yes | yes | `F_d(X) ≤ F_(𝕋ᵈ)(X)` and the lattice–torus duality, 1 < p ≤ 2 |
| 4.1 | RandomSums §§1.1, 2.4 | yes | yes | randomization; κ |
| 4.2 | RandomSums §2.1 | yes | yes | contraction; the UMDSpaces §6.1 comparison is in the Check only |
| 4.3 | RandomSums §2.1 | yes | yes | contraction |
| 5.1 | RandomSums §§2.1, 2.4, 4.2 | yes | yes | `unit_biorthogonal`, finite projections |
| 5.1 | BochnerSpaces §§4.2, 8.1 | yes | yes | pairing is isometric for any closed norming subspace |
| 5.1 | OperatorsOnBochnerSpaces §2.5; UMDSpaces §6.1 | yes | yes | Gaussian norm, real copy isometric; πₙ, ‖πₙ‖ ≤ β⁺, exponent independence |
| 5.2 | RandomSums §§2.4, 3.3, 4.1, 4.2; BochnerSpaces §3.2 | yes | yes | c₀ criterion; `firstChaos`, unique coefficients |
| 5.3 | RandomSums §2.2; UMDSpaces §6.1 | yes | yes | covariance comparison; Walsh orthogonality |
| 6.1, 6.2 | UMDSpaces §6.1; OperatorsOnBochnerSpaces §2.5 | yes | yes | vector-valued Walsh expansion; Gaussian complexification |
| 7.1 | RandomSums §§1.1, 2.1, 2.4, 4.1; BochnerSpaces §4.1 | yes | yes | as above |
| 7.2 | BochnerSpaces §4.2; UMDSpaces §§1.2, 6.1 | yes | yes | `RandomBound` on finite filtrations, each bound separately; randomized Stein with β⁺ |
| 7.2 | SchattenClassesAndSchurMultipliers §§1.2, 4.1 | yes | yes | finite-rank norming; `‖S_M‖_p = ‖S_(Mᵗ)‖_p′` |
| 7.2 | NoncommutativeIntegration §§6.3, 7.5 | yes | yes | p = 1 Khintchine; used by the Check |
| 7.3 | RandomSums §2.4 | yes | yes | κ |
| 8.1 | RandomSums §4.1; BochnerSpaces §4.2 | yes | yes | `firstChaos`; Fubini |
| 8.1 | OperatorsOnBochnerSpaces §§3.2, 3.3 | yes | yes | README swaps the couple for reversed exponents |
| 8.1 | NoncommutativeIntegration §§2.2, 2.3, 2.5 | yes | yes | §2.5 states `[ℓ_(q₀)^N(E₀), ℓ_(q₁)^N(E₁)]_θ = ℓ_q^N([E₀,E₁]_θ)` with equal norms |
| 8.2 | NoncommutativeIntegration §§1.4, 1.5, 7.5, 8.3 | yes | yes | trace Hölder; Schatten identification; Khintchine, type and cotype; UMD of Lp(M) |
| 8.2 | SchattenClassesAndSchurMultipliers §§1.1–1.3 | yes | yes | gauge, finite-rank norming, compact endpoint |

- Source locators checked against the text: 0 of 64 links (54 to Chapter 7, 3 to Appendix F, 7 to the corrections); see Not verifiable.
- Library declarations opened at the pin (Tau Ceti f98bd9c): `TauCeti.HasType`, `HasCotype` (`Analysis/Normed/Module/RademacherSum/TypeCotype.lean`), `TorusBound`, `LatticeBound`, `FourierBound.latticeBound`, `FourierBound.torusBound`, `latticeBound_strongDual_iff_torusBound` (`Analysis/Fourier/FourierType/Torus.lean`), `FourierBound` (`FourierType/Basic.lean`), `eLorentzNorm` (weight t^(1/p), measure dt/t), `FinitelyRepresentable`. No declaration on K-convexity, Kwapień's theorem, Maurey–Pisier or König–Tzafriri exists at the pin.
- Cross-roadmap citations resolved on main: 33 rows above (every `*Needs:*` item), all found and stating what is used; all eight suppliers are on main or earlier in the merge order.
- The 21 shared definitions of `Suggested.lean` (11 of RandomSums, 2 of OperatorsOnBochnerSpaces, 8 of UMDSpaces) are identical, up to whitespace, to those of the suppliers' files on main.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 132 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean` from the worktree: succeeds, 123 `sorry` warnings and nothing else. No `set_option`, no sorried data, no `lemma`. The elaborated types were compared with the README statements: the 52 binders reported as dropped are `[BorelSpace 𝕜]`, `[MeasurableSpace 𝕜]`, probability instances of measures the statement does not mention, and completeness on definitions; no statement lost a hypothesis it needs.
- One-tactic probe: none of the 123 sorried statements closes with `simp`, `rfl`, `infer_instance` or `exact?`. `cot_le_iff` closes in two lines given finiteness of the moment (C01).
- Headline theorems (README Summary): `cotype_iff_gaussian_bound` with `gaussian_comparison`; `pisier_domination` and `lorentz_factorization`; `finite_test`; `kwapien` with `maurey`; `maurey_pisier`; `pisier`; `cotype_of_triangle`; `schatten_masks`. All are stated; none is unstatable at the pins, as the module docstring says.

Downstream use: Kwapień's theorem (`kwapien`; README Summary and OperatorsOnBochnerSpaces' scope, which leaves it to a roadmap on type and cotype), 5 clauses: Banach space over ℝ or ℂ → Mathlib; unit and Gaussian laws → RandomSums Conventions; τ(2), c(2) → §1.1; Hilbert copy with distortion → §3.2 `HilbertCopy`; bound τᵍcᵍ → §3.2.
Downstream use: Pisier's theorem (`pisier`; README Summary), 4 clauses: unit law → RandomSums Conventions; K-convexity → §5.1 `KConvex`; nontrivial type → §4.1 `NontrivialType`; dual → Mathlib `StrongDual`.
Downstream use: Maurey–Pisier (`maurey_pisier`; README Summary), 4 clauses: uniform blocks at fixed D → §1.3 `ContainsBlocks`; nontrivial type and finite cotype → §4.1; every D > 1 → §4.2; failure at large D → §4.1 `finite_test` with §4.2 `near_extremizers`.
All three elaborate as written in `Suggested.lean` with no hypothesis beyond the README's (completeness of X for the first two).

Overlap check: read UMDSpaces, RandomSums, HilbertTransformAndLittlewoodPaleyTheory; the implication from a missing ℓ¹ block to nontrivial type is shared with UMDSpaces §6.1, which owns the qualitative real form and is cited, while this roadmap owns the quantitative form over both fields and the cotype half; the real first Walsh projection and its bound by β⁺ are owned by UMDSpaces §6.1 and cited; laws, moment constants and closed spans are owned by RandomSums and cited; HilbertTransformAndLittlewoodPaleyTheory places multipliers under Pisier's contraction property outside its topic. BanachValuedMartingales §7 owns martingale type and cotype, a different notion. Nothing else shared. None of the open pull requests whose files were given concerns Banach space geometry.

Source independence: 0 passages compared with 1 source, because the text could not be read; largest share Hytönen–van Neerven–Veraar–Weis, *Analysis in Banach Spaces II*, 64 of 64 links; contents not compared (the table of contents was not readable either). From the README's own locators: §§2.1–2.5 ↔ 7.2.1–15 in the book's order and Layer 7 ↔ 7.5.1–20, while 7.1.3, 7.1.11–12, 7.1.14–15, 7.1.20–24, 7.3.16–22, 7.4.15–17, 7.5.6 and 7.5.16–17 are placed in other layers than their neighbours, and §2.6 and Layer 8 are the roadmap's own; the order 2.1 → 2.2 → 2.3 → 2.4 is forced by their `*Needs:*` lines, and §2.5 needs only §2.2.

Research link: the headline targets are Kwapień's isomorphic characterization of Hilbert spaces, the Maurey–Pisier theorem and Pisier's theorem that K-convexity is nontrivial type, cited from Hytönen, van Neerven, Veraar and Weis (2017), Chapter 7; UMDSpaces §6.1 and the scope of OperatorsOnBochnerSpaces refer to them. Rests on the README's citations and those two roadmaps.

## Not verifiable

- Every locator into *Analysis in Banach Spaces II* (Chapter 7 and Appendix F), including those of the sampled §§1.3, 1.4, 2.1, 2.2, 2.5, 3.2, 3.3, 4.1, 4.3, 5.1, 5.3, 6.1, 7.1, 7.2 and 8.2: the DOI belongs to a paywalled publisher, the search for an open version failed, and no copy is among the operator's texts.
- The seven links to the authors' corrections for the printed edition: the authors' page timed out.
- The assignment of α⁺ and α⁻ that §7.1 now attributes to II, Proposition 7.5.4(2), p. 132: not compared with the text. The README defines both constants itself, so no statement depends on it.
- The explicit constants the README derives beyond the book (24CM², 6‖ξ‖ₕ, 12√(q log(80√qC)), 5√q, the exponents of §4.2, q = 2+(LT)^(p′), 4π(2T)^(p′)) were recomputed from the README's own routes, as the table shows, not compared with the source.

## Source issues

- none

## For the human reviewers

- Not tested: all 64 source links cite one book (Hytönen–van Neerven–Veraar–Weis, vol. II, Chapter 7, Appendix F, and its corrections). Neither its text nor its table of contents could be read, so wording and arrangement were not compared.
- Scope: by the README's own locators, §§2.1–2.5 run through 7.2.1–15 in the book's order and Layer 7 through 7.5; the other layers regroup the chapter. The description says the aim is to formalize the book's three volumes.
- Scope: no primary source (Kwapień, Maurey–Pisier, Pisier, König–Tzafriri) is cited for the headline theorems; the book is the only reference (`TauCetiRoadmap/TypeCotype/README.md`, References).
- Licence: the corrections link is to a page of one of the authors at TU Delft; it did not answer, so its content and status were not seen.
