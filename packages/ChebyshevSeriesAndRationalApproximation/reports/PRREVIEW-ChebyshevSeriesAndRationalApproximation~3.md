# Review of ChebyshevSeriesAndRationalApproximation (pull request #3260 at adb8026)

**Verdict:** accepted

**Summary.** Accepted: no stated result and no sentence beside one was found false at this head, and both findings of the previous review are repaired (the Check of §8.2 on the Padé pairs of `cos z`, and the averaging route of §4.3, now with `(S_n + S_0)/2` and the comparison of the two kernel integrals). There are two small corrections, neither blocking: the route of §6.1 rests on §6.2 in a form §6.2 does not state, and three statements of Layer 1 carry a dimension hypothesis that the Haar condition already implies. For the human reviewers: most cited books could not be read, the README reports a slip in DeVore–Lorentz that could not be checked, and the Lean names follow the author's own public formalisation.

## C01 — The route of §6.1 uses Favard's estimate in a form that §6.2 does not state, and the *Needs:* line of §6.1 omits §6.2

The route of the periodic Jackson theorem (README lines 492–494) applies "the reduction `E_n(g) ≤ (π/2)(n + 1)⁻¹ E_n(g′)` (Favard's estimate of §6.2 for the error of g′)" k times. An implementer who takes §6.2 as stated gets less: §6.2 bounds `E_{N−1}(u)` by `(π/2) B/N` with `B` a Lipschitz constant of `u`. Applied to `u = g − T`, where `T` is a trigonometric polynomial with `T′ = t − c`, `t` the best approximation of `g′` and `c` its mean, this gives `Lip(u) ≤ ‖g′ − t‖ + |c| ≤ 2 E_n(g′)`, so `E_n(g) ≤ π (n + 1)⁻¹ E_n(g′)`, with `π` and not `π/2`. The sharper reduction is true, but it needs the linear form of Favard's theorem: `g − F_n g = (B₁ − t_n) ∗ g′` with `(B₁ − t_n) ∗ s` a trigonometric polynomial of degree at most n for every such `s`, so that `g′` may be replaced by `g′ − s`.

The stated bound is not affected: with `π` in place of `π/2`, `(π/(n + 1))ᵏ (1 + π²/2) M n⁻ᵅ ≤ (1 + π²/2)ᵏ⁺¹ M/nᵏ⁺ᵅ`, since `π < 1 + π²/2 = 5.9348`. Smallest change: add `6.2` to the *Needs:* line of §6.1 (line 505), and either write the reduction with the constant `π` that §6.2 gives, or say that it uses the convolution form of Favard's operator.

## C02 — In §§1.3 and 1.4 the hypothesis `finrank V = N` follows from the Haar condition

`not_isHaarSpace_of_interior_nonempty`, `inf'_abs_le_infDist_of_isHaarSpace` and `norm_sub_eq_infDist_iff_equioscillates` (Suggested.lean lines 116, 132, 146) assume `[FiniteDimensional ℝ V]` and `hdim` beside `IsHaarSpace V N`. When K has N distinct points, as it has in all three (a set with an interior point; `[a, b]` with `a < b`, which `hx` forces in the second), evaluation at them is a linear bijection `V → ℝᴺ` by the definition, so `V` has dimension N. The hypotheses ask a user for a proof they already hold. They are needed in §1.1 and §1.5, where the Haar condition is a conclusion or one side of an equivalence, and on a space with fewer than N points, where `IsHaarSpace V N` holds vacuously for every V. Would you drop them in the three statements, or say in a clause that they are kept so that "of dimension N" reads the same throughout?

## Earlier findings

- R01 (Check of §8.2 listed `(1, 1)` as a Padé pair of `cos z`): repaired. The Check now reads "the pairs are the multiples t·(z, z), t ≠ 0, and c = t z has degree 1 = d", with `(1, 1)` as a negative control; recomputed below.
- R02 (route of §4.3 called the rotation average the Fourier projection): repaired. The route now has "it is (S_n + S_0)/2 … with kernel (D_n + 1)/2" and "∫|D_n + 1| ≥ ∫|D_n| = 2π Λ_n"; each step recomputed below.
- C01 (page numbers of an unpublished manuscript): repaired; Trefethen is cited by chapter, theorem and equation number only.
- C02 (unneeded hypotheses in `eq_pade_iff`, `pade_eq_of_rational`): repaired; both statements re-derived without them.
- N01, N02: repaired (`((m - 1 : ℕ) : WithTop ℕ∞)`; `existsUnique_best_rational_uniform`, `exists_isBakerPade_of_stieltjes`; the Check of §6.1 no longer names Lean).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 Haar space, zero count, determinant (sample) | N = 0; K smaller than N; span{x}, f = 1 − \|x\| | N = 0: both sides true; no injective x: both vacuous; error 1 for \|c\| ≤ 1, 1.2 at c = 1.2 | sound; W, DL unread |
| 1.2 polynomial Haar spaces | s = {0, 1}, N = 2, 3; s infinite | det = 1; kernel x² − x, dimension 2; `ncard` = 0 covered by the disjunction | sound |
| 1.3 Mairhuber–Curtis | N = 1; d = 1; hdim dropped | constants Haar; §1.2 on an interval; evaluation bijection gives finrank = N | sound; C02 |
| 1.4 alternation (sample) | f ∈ V; x², degree ≤ 1; constants, v = 0.9; more than n + 2 points | 0 equioscillates iff a < b; ±½ at −1, 0, 1; 1.9 > 1; first n + 2 points suffice | sound; DL unread |
| 1.5 Haar's theorem | K = 3 points, V = {(a, b, 0)}, {(a, b, a+b)}; K one point | f = (0,0,1): all \|a\|, \|b\| ≤ 1 best; second V Haar, unique | sound |
| 2.1 trigonometric Haar space (sample) | n = 0; \|sin θ\|; span{cos, sin} | dimension 2n + 1 (sin 0θ = 0); E₀ = E₁ = ½; cos(±π/2) = 0 | sound; DL unread |
| 2.2 complex polynomials | e^{iπx}, n = 0 | ‖f − c‖ = 1 + \|c\|, best c = 0 | sound; T Ch. 10 unread |
| 3.1 coefficients, interpolant | \|x\|; n = 0 node | 2/π, 4/(3π), −4/(15π), 4/(35π); node 0 0 = cos 0 = 1, p₀ = f(1) | sound |
| 3.2 convergence, uniqueness | step function at 0 | a_k T_k(0) = (2/πk) sin(kπ/2) cos(kπ/2) = 0, sum ½ ≠ 1 | sound; T Thm 3.1 read |
| 3.3 aliasing, expansions (sample) | n = 2, k ≤ 5; n = 4, k ≤ 8; n = 0 (Lean, decided) | 0,1,2,1,0,1; 0,1,2,3,4,3,2,1,0; `chebyshevAlias 0 7 = 7` | sound; T (4.4), (4.8)–(4.9) read |
| 3.4 bounded variation | ν = 0, 1, 2 by parts; \|x\|, k = 2, n = 2 | 2V/(πk); 2V/(π(k²−1)); 2V/(πk(k²−4)), each ≤ stated; 0.4244 ≤ 0.6366; 0.2122 ≤ 1.2732 | sound; T Ch. 7 unread |
| 4.1 Λ_n (sample) | n = 0, 1, 2, 3, 5, 8 | 1, 1.43599, 1.64219, 1.77832, 1.96136, 2.13773; lower bounds 0, 0.2809, 0.4453, 0.5618, 0.7262, 0.8905 | sound; T Ch. 15 unread |
| 4.2 near-best | n = 0; \|x\|, n = 2 | factor 1 + Λ₀ = 2 ≤ 4; 0.21221 ≤ 4.445251 · 0.125 | sound |
| 4.3 minimal projections (sample) | cos kθ, sin kθ, k ≤ n; n = 1, 2, 3, 5, 8 | average ½; (1/4π)∫\|D_n+1\| = 1, 1.0276, 1.0693, 1.1352, 1.2076 ≥ Λ_n/2 = 0.718, 0.821, 0.889, 0.981, 1.069; excess π/(2n+1) | sound; DL unread |
| 4.4 node bound, Faber | n = 0, 1; a ≥ b | 0 ≤ 1; 0.1405 ≤ 1; a = b: no two distinct nodes, vacuous | sound |
| 5.1 ellipse, Bernstein's lemma | α = 2; β; 1 + z, ρ = 2 | 2α < ρ + ρ⁻¹ ⇔ α + √(α²−1) < ρ; ρ − ρ⁻¹ = 2β; 2.25 ≤ 4 | sound |
| 5.2 geometric convergence (sample) | f = z; n = 0 | a₁ = 1 ≤ 1 + ρ⁻²; Σ_{k≥1} 2·2Mρ⁻ᵏ = 4M/(ρ − 1) | sound; T Ch. 8 unread |
| 5.3 converse (sample) | Taylor sections of 1/(x − 2); C < 0 | error 2⁻ⁿ⁻¹ ≤ 2⁻ⁿ; hypothesis unsatisfiable, vacuous | sound |
| 6.1 Jackson (sample) | \|sin θ\|, n = 2, 4, 8; k = 0; reduction with π or π/2 | E_n = 0.125, 0.067621, 0.034690; Korneichuk gives 1 + π = 4.14 ≤ 5.9348; π < 5.9348 | sound; HA unread; C01 |
| 6.2 Favard | m = 1, 2, 3; zigzag, N = 1 | K_m = 1.5708, 1.2337, 1.2919 ≤ π/2; error π/2 attained | sound; DL, CHQZ unread |
| 6.3 inverse theorem (sample) | Σ 2⁻ʲ⁽ʳ⁺¹⁾ cos 2ʲθ; sine series | tail ≤ C n⁻ʳ⁻¹; formal derivative has coefficients 1, not in ℓ², so not Lipschitz | sound; DL unread |
| 7.1 defect | 1 in R₁₁; 0 in R₃₅ (Lean, simp) | 1; 5 | sound |
| 7.2 rational equioscillation (sample) | a > b; a = b; x², (1, 1); f = x, (0, 1), r = 0 | one function; all constants; even ⇒ bc = ad, 3 points; constant sign ⇒ error ≥ 1, 2 points | sound; T Ch. 24 unread |
| 8.1 definitions | e^z (2/2); cos (1/1); n = 0 | −1/12; c₁ = 0; empty determinant 1 | sound |
| 8.2 pairs, lowest terms (sample) | cos z (1, 1); f = 0 | (a₀−b₀) + (a₁−b₁)z + (b₀/2)z²: pairs t·(z, z); pairs (0, q), c = q, deg ≤ n = d | sound; T Ch. 27 unread |
| 8.3 `eq_pade_iff` without regularity | r = 0; r = 1/z at (0, 1); general ⇐ | f = O(z^{m+1}) both sides; both false; (z^d num, z^d denom) is a pair | sound |
| 8.4 Baker | cos (2, 1); f = 1 at (1, 1); pade = 0 | b = 0, 1 − z²/2; C = 0 with A = B = 1; both sides ⇔ f = O(z^{m+n+1}) | sound |
| 8.5 blocks, rational f | general (m, n); cos r₀₂; p₀ = q₀ = 1 + z; p₀ = q₀ = 0 | max(m + μ, n + λ) ≤ λ + μ + k; 2/(2 + z²); r₁₁ = 1; 0/0 = 0 ≠ 1 | sound |
| 9 de Montessus | M = 0; e^z/(1 − z), L = 2; common factor | Taylor on a larger disk; pole 2.5/2.6667 = 0.9375; deg B = M for large L, pair unique | sound; BGM unread |
| 10.1 Stieltjes function (sample) | z off the cut, u ≥ 0; z = −2 | 1 + zu ≠ 0, μ finite; zero at u = ½ | sound; BGM unread |
| 10.2 existence, poles | [0/1], [1/2] for Lebesgue; L ≥ M | (−2, 2); u = 0.7887, 0.2113 give −1.268, −4.732, residues 0.634, 2.366; residue u⁻ˢ w/u > 0 | sound; BGM unread |
| 10.3 paradiagonals (sample) | z = 1: [0/1], [1/1] | 1/1.5 = 0.6667; (7/6)/(5/3) = 0.7; log 2 = 0.6931 | sound; BGM unread |
| 10.4 radius, Carleman (sample) | zeros in (0, 1/R); moments j!; lognormal | t = −1/u < −R; terms ∼ √(e/j) diverge; e^{−j/4} converges | sound; BGM unread |

- Source locators checked against the text: 6, in both editions of Trefethen (Theorem 3.1 and (3.12), Theorem 4.1 and (4.4), Theorem 4.2 and (4.8)–(4.9), the Faber–Bernstein remark of Chapter 6); all agree.
- Library declarations: the 20 `#check` lines elaborate at the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d); no Haar-space, Padé, Bernstein-ellipse, Jackson or Favard declaration found in other roadmaps or needed from the pins beyond those.
- Cross-roadmap citations resolved on main: 16 (PolynomialInterpolationAndBestApproximation 2.1–2.4, 3.1, 4.1, 5.1–5.2; RungePhenomenonAndLebesgueConstants 2.1; ClassicalApproximationSpaces CA-C04, CA-C07; SpecialFunctionsOrthogonalPolynomialsGeneral 2.1, 5.1, 5.3, 7.4, 9.2, 9.3; HankelFormsAndRealMomentProblems 3.1; ApproximationSpaces as a link). The six local copies agree with their originals.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 48 `sorry` warnings, no error, no other warning. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on all 48 in a scratch copy: none closes.
- Elaborated signatures compared with the README for all 79 declarations: no binder lost; nothing changed since the last head except the four repaired statements.
- No change outside the folder; no `set_option`, no sorry'd data; the description agrees with the head (suppliers, counts, pins, the dropped hypotheses, the citation style for Trefethen).

Overlap check: read PolynomialInterpolationAndBestApproximation, RungePhenomenonAndLebesgueConstants, ClassicalApproximationSpaces (main), ParabolicAndSpectralGalerkinMethods, FastAndNonequispacedFourierTransforms, ZerosOfOrthogonalPolynomials, KrylovMethodsAndOrthogonalPolynomials, MatrixFunctionsAndMatrixEquations, ScatteredDataKernelInterpolation (open); nothing shared. The first two list Faber's theorem, lower bounds for arbitrary nodes, smooth Jackson theorems, Chebyshev series and rational approximation as not treated; MatrixFunctionsAndMatrixEquations owns only the explicit Padé approximants of the exponential and names this roadmap's §§8.1–8.2 as owner of the general table; ScatteredDataKernelInterpolation leaves Mairhuber–Curtis outside.

Source independence: 7 passages compared with 1 source (Trefethen, Chapters 3, 4 and 6, two editions), none shared; largest share T, 37 of 70 locators; contents compared with T (chapter list of the extended edition): independent (Chapters 3, 4, 7 merge into Layer 3; 15–16 with DeVore–Lorentz form Layer 4 before Chapter 8 as Layer 5; Chapter 10 is split over Layers 1–2). Trefethen Chapters 7–27, DeVore–Lorentz, Baker–Graves-Morris, Wendland, Han–Atkinson and Canuto et al. could not be read.

Research link: Layers 3–5 are the convergence theory of Chebyshev projections and interpolants in Trefethen (2013, 2019), used for quadrature and spectral methods; Layers 8–10 are the Padé theory of Baker and Graves-Morris (1996): de Montessus de Ballore and Stieltjes series. Rests on the README's sources and its Downstream consumers.

## Not verifiable

- Trefethen, Chapters 7, 8, 10, 15, 16, 24, 27 (Theorems 7.1–7.2, 8.1–8.3, 10.1, 15.2–15.3, 16.1, 24.1, 27.1–27.4): the author's page has only Chapters 1–6. Samples 4.1, 5.2, 5.3, 7.2, 8.2 were checked mathematically only.
- DeVore–Lorentz (Springer): paywalled, no restatement in the texts held. Samples 1.1, 1.4, 2.1, 4.3, 6.3 were checked mathematically only; the README's remark that (5.9) of Ch. 9 writes an equality could not be checked.
- Baker–Graves-Morris (Cambridge): no legal copy found. Samples 10.1, 10.3, 10.4, and §§8.4, 10.2 and Layer 9, were checked mathematically only.
- Wendland (Cambridge), Han–Atkinson and Canuto–Hussaini–Quarteroni–Zang (Springer): paywalled; §§1.1–1.3, 6.1, 6.2 checked mathematically only.

Automatic checks set aside as false positives: the choice in the body of `pade` is among Padé pairs, all of which give the same quotient by §8.2, and the docstring says so; the closing section of `Suggested.lean` holds only `#check` lines that pin library declarations, which is their permitted use.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" says most Lean names follow `NASC/Approximation.lean` of the public repository lean-NASC (commit 92a6dba, Apache-2.0, by the pull request's author); the repository was not opened in this review.
- Not tested: Trefethen holds 37 of 70 locators; only Chapters 3, 4, 6 and the chapter list were read. DeVore–Lorentz, Baker–Graves-Morris, Wendland, Han–Atkinson and Canuto et al. were unreadable, so wording and arrangement were not compared with them.
- Not tested: README §4.3 and the description report that DeVore–Lorentz, Ch. 9, (5.9) states an equality where only an inequality holds; the mathematics of the README's version was recomputed, the source was not read.
