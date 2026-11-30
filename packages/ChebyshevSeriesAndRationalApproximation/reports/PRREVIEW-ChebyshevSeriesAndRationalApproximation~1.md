# Review of ChebyshevSeriesAndRationalApproximation (pull request #3260 at 93a7a00)

**Verdict:** needs changes

**Summary.** Changes are needed, for two false sentences beside the stated results; no stated theorem was found false. A Check of §8.2 lists `(1, 1)` as a Padé pair of `cos z` of type (1, 1), which it is not, and the route of §4.3 says the rotation average is the Fourier projection when it is `(S_n + S_0)/2`, so the stated bound needs one more inequality. There are two small corrections and two format notes, none blocking. For the human reviewers: the Trefethen page numbers follow an unpublished manuscript, most cited books could not be read, and the Lean names follow the author's own public formalisation.

## R01 (P2) — The Check of §8.2 lists (1, 1) as a Padé pair of cos z of type (1, 1); the only pairs are the multiples of (z, z)

The Check (README line 632) says "the pairs are (1, 1) and (z, z) up to scaling, c ∈ {1, z}". A reader who tests `IsPadePair` on it finds the definition refuted, and the Check contradicts three others: if `(1, 1)` were a pair it would be a Baker pair (`B(0) = 1`), while the Checks of §§8.1, 8.4 and 8.5 say that the Baker approximant [1/1] of `cos z` does not exist.

Computation: with `p = a₀ + a₁z`, `q = b₀ + b₁z`, `p − q cos z = (a₀ − b₀) + (a₁ − b₁)z + (b₀/2)z² + O(z³)`, so `O(z³)` forces `b₀ = a₀ = 0`, `a₁ = b₁`: the pairs are `t·(z, z)`, `t ≠ 0`. For `(1, 1)`, `1 − cos z = z²/2 − …` has order 2 < 3. This is the deficiency factor that §8.2 mentions and leaves unstated: `c` is divisible by `z`.

Smallest change: "the pairs are the multiples `t·(z, z)`, `t ≠ 0`, so `c = t z` has degree 1 = d; `(1, 1)` is not a pair, since `1 − cos z` has order 2". The pair `(1, 1)` then serves as a negative control for the order condition.

## R02 (P2) — In the route of §4.3 the average over rotations is (S_n + S_0)/2, not the Fourier projection, so ‖U‖ ≥ Λ_n/2 needs one more step

The route (README lines 367–370) says "the average is the Fourier projection, whose norm Λ_n is at most 2‖U‖". An implementer who carries out the averaging obtains another operator and a bound in which Λ_n does not yet appear.

Computation: lift `U` to `C(𝕋)` by `Ũ g = (U f) ∘ cos`, where `f ∘ cos` is the even part of `g`, and average `τ₋ₛ Ũ τₛ` over `s`. On `cos kθ` and `sin kθ` with `1 ≤ k ≤ n` the average is multiplication by `(1/2π)∫cos² ks ds = 1/2`; on constants it is 1; on higher frequencies it is 0. So the average is `(S_n + S_0)/2`, with kernel `(D_n + 1)/2`, and the argument gives `‖U‖ ≥ (1/4π)∫|D_n + 1|`. At `n = 1` this is `(1/4π)∫|2 + 2cos t| dt = 1`, the norm of the chord projection of the section's own negative control, whereas `Λ₁ = 1.4360`; the average equals `S_n` only for `n = 0`.

The stated bound survives: `|D_n + 1| − |D_n| ≥ 1` where `D_n ≥ 0` and `≥ −1` elsewhere, and `D_n ≥ 0` on more than half the circle (on `(0, π)` its sign changes at `jπ/(n + ½)`, and the positive set exceeds the negative one by `π/(2n + 1)`), so `∫|D_n + 1| ≥ ∫|D_n|`. Numerically `(1/2π)∫|D_n + 1| = 2, 2.0552, 2.1385, 2.2703` against `Λ_n = 1.4360, 1.6422, 1.7783, 1.9614` for `n = 1, 2, 3, 5`. Smallest change: replace the clause by "the average is `(S_n + S_0)/2`, with kernel `(D_n + 1)/2`, and `∫|D_n + 1| ≥ ∫|D_n|` because `D_n ≥ 0` on at least half the circle". If [DL, Ch. 9, Corollary 5.4] states the bound in another form (for instance with `Λ_n − 1`), the citation should say that the form here is an adaptation; that text could not be read.

## C01 — The page numbers given for Trefethen's book are those of neither published edition

The References (README lines 938–940) say that pages follow "the author's manuscript dated January 30, 2018". A reader with the SIAM book cannot use them, and the manuscript is not on the author's page, which offers only the first six chapters. In the extended edition (author's page, first six chapters) Theorem 3.1 is on p. 17, Theorem 4.1 with (4.4) on p. 26, Theorem 4.2 and (4.8)–(4.9) on p. 27; in the first edition they are on pp. 16, 25, 26, 27. The README gives pp. 19–20, 30, 31, 32. The extended edition's contents put Chapters 7, 8, 10, 15, 16, 24, 27 at pp. 49, 55, 73, 107, 117, 199, 235, so every later page cited (62–64, 69–73, 93, 137–154, 260, 307–313) falls outside its chapter in print. The theorem and equation numbers agree in both editions. Would you give the pages of one published edition, or keep theorem and equation numbers only?

## C02 — Two Lean statements carry hypotheses that their conclusions do not need

In `eq_pade_iff` (Suggested.lean line 591) `h0 : r.denom.eval 0 ≠ 0` follows from either side: `m + n + 1 − d ≥ m + 1 ≥ 1`, so the divisibility gives `num(0) = f(0)·denom(0)`, which with coprimality excludes `denom(0) = 0`; and the left side gives it by `pade_lowest_terms`. In `pade_eq_of_rational` (line 626) `hcop` is unused: `f·q₀ = p₀` with `q₀ ≠ 0` and the degree bounds makes `(p₀, q₀)` a Padé pair, so the statement is §8.2's uniqueness applied to that pair. The README says "regular at 0" and "in lowest terms"; either drop the two hypotheses or say that they are kept for agreement with the sources.

## N01 — In `exists_trigPoly_sub_le_favard` the smoothness index elaborates as `↑m - 1`, a subtraction in `WithTop ℕ∞`, while the derivative order is `m - 1` in ℕ

The values agree for `m ≥ 1`, but an implementer must convert between them; `((m - 1 : ℕ) : WithTop ℕ∞)` in the `ContDiff` hypothesis (Suggested.lean line 476) avoids it.

## N02 — Two names do not say what is stated

`exists_padePair_of_stieltjes` (§10.2) states the existence of a Baker approximant, not of a Padé pair (which §8.2 gives for every series); `exists_best_rational_uniform` (§7.2) states existence and uniqueness. The Check of §6.1 that mentions "Lean's junk value" names a Lean counterpart, which Checks elsewhere do not.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 zero count, determinant | N = 0; span{x} on [−1,1]; f = 1 − \|x\| | N = 0: both sides true; errors 1 for \|c\| ≤ 1, 1.2 at c = 1.2 | sound |
| 1.4 alternation in a Haar space (sample) | f ∈ V; a = b; x² vs degree ≤ 1; constants, v = 0.9 | f − v = 0 equioscillates iff a < b; x² − ½ at −1, 0, 1; 1.9 > 1 | sound; DL text unread |
| 1.5 Haar's theorem | N = 0; K a point; \|K\| < N impossible | dim C(K) ≤ \|K\|; both sides true | sound |
| 2.1 trigonometric Haar space (sample) | n = 0; \|sin θ\| degree 0, 1; span{cos, sin} | dim 2n+1 (sin 0θ = 0); error ½ twice by π-shift symmetry; cos vanishes at ±π/2 | sound |
| 2.2 complex polynomials (sample) | e^{iπx}, n = 0 | ‖f − c‖ = 1 + \|c\|, best c = 0 | sound; T Ch. 10 unread |
| 3.1 coefficients | \|x\|; T_m; f = 1; n = 0 node | 2/π, 4/(3π), −4/(15π), 4/(35π); δ; 1; node 0 0 = cos(0) = 1 | sound |
| 3.2 convergence, uniqueness (sample) | Lipschitz ⇒ Σ\|a_k\| < ∞ (Bernstein); step function at 0 | a_k T_k(0) = (2/πk) sin(kπ/2)cos(kπ/2) = 0, sum ½ ≠ 1 | sound; T Thm 3.1 read |
| 3.3 aliasing, expansions (sample) | n = 2, k ≤ 5; n ≤ 5, k < 60; n = 0; e^x, n = 4, x = 0.3 | 0,1,2,1,0,1; all agree, m ≤ n; m = k at n = 0; 0.0010166302825 | sound; T (4.4), (4.8)–(4.9) read |
| 3.4 bounded variation | \|x\|, ν = 1, V = 2, n = 2, 5, 10, 20 | ‖f − f_n‖ 0.21221, 0.12732, 0.05787, 0.03032; ‖f − p_n‖ 0.25, 0.2, 0.05922, 0.02979; bounds 1.27324 … 0.06701 | sound |
| 4.1 Λ_n | n = 0, 1, 2, 10, 100 | 1, 1.435991, 1.642188, 2.223357, 3.138780; lower 0.280922 …; upper 3.280922 … | sound |
| 4.2 near-best | n = 0; \|x\|, n = 2 | factor 2 ≤ 4; 0.21221 ≤ 4.445251 · 0.125 | sound |
| 4.3 minimal projections (sample) | n = 0, 1, 2, 3, 5; chord projection | (1/4π)∫\|D_n+1\| = 1, 1, 1.0276, 1.0693, 1.1352 ≥ Λ_n/2 = 0.5, 0.718, 0.821, 0.889, 0.981 | statement sound; route R02 |
| 4.4 node bound, Faber | n = 1, 2, 4, 8, 16; a = b | Chebyshev 1, 1.25, 1.7988, 2.2747, 2.7247; equispaced … 934.51; bounds 0.1405 … 0.5741; a = b vacuous | sound |
| 5.1 ellipse, Bernstein's lemma | α = 2; β = 1, 0.2; 1 + z, ρ = 2; T₅ | ρ = 3.732051; 1 + √2, 1.219804; 2.25 ≤ 4; 16.0156 ≤ 32 | sound |
| 5.2 geometric convergence (sample) | f = z; f = M; n = 0 | a₁ = 1 ≤ 1 + ρ⁻²; a₀ = M; p₀ = f(1), Σ_{k≥1} 2Mρ⁻ᵏ·2 = 4M/(ρ−1) | sound; T Ch. 8 unread |
| 5.3 converse (sample) | Taylor sections of 1/(x − 2); C < 0 | error 2⁻ⁿ⁻¹ ≤ 2⁻ⁿ; E₂ semi-axis 1.25 < 2; C < 0 vacuous; n·E_n ≥ 0.0955, 0.1164, 0.1159 | sound |
| 6.1 Jackson | k = 0; reduction E_n(f) ≤ (c/n)E_{n−1}(f′); n = k | c = 5.934802; bound holds for n > k; n = k: right side 0 < ½ | sound; HA unread |
| 6.2 Favard (sample) | m = 1, 2, 3; zigzag, N = 1..4 | K_m = 1.5708, 1.2337, 1.2919 ≤ π/2; error π/(2N) attained | sound; DL, CHQZ unread |
| 6.3 inverse theorem (sample) | Σ2⁻ʲcos 2ʲθ and its r-fold integral | tail Σ_{j>J} 2^{−j(r+1)} ≤ C n^{−r−1}; r = 0 nowhere differentiable (ab = 1) | sound; DL unread |
| 7.2 rational equioscillation (sample) | r = 0; x², (1, 1); a > b; a = b | d = n gives m + 2 points; d = 1, 3 points −1, 0, 1; unique g in both degenerate intervals | sound; T Ch. 24 unread |
| 8.1 Hankel determinant | e^z (2/2); cos (1/1), (2/1); n = 0 | −1/12; 0; −½; empty determinant 1 | sound |
| 8.2 pairs, lowest terms (sample) | cos z (1,1); r = 0 | pairs t·(z, z) only; q̂(0) ≠ 0 from order ≥ 1; r = 0: c = q, deg ≤ n | theorems sound; Check R01 |
| 8.3 order of contact (sample) | cos z, r = 1; r = 0; h0 dropped | order 2 = 3 − d; f = O(z^{m+1}); exponent ≥ m + 1 forces denom(0) ≠ 0 | sound; C02 |
| 8.4 Baker | cos (1,1), (2,1); f = 1 at (1,1) | none; 1 − z²/2; C = 0 yet A = B = 1 exists | sound |
| 8.5 blocks | cos z, k = 1; r₀₂; general (m, n) | block condition ⇔ max(m + μ, n + λ) ≤ λ + μ + k; r₀₂ = 2/(2 + z²) | sound |
| 9 de Montessus | e^z/(1 − z), L = 2, 5, 10, 20; M = 0 | poles 0.9375, 0.999489, 0.99999999, 1; errors at 2: 3.57, 0.211, 1.13e−4, 8.6e−14; Taylor 22.39 … 5.70e6 | sound; BGM unread |
| 10.2 existence, poles (sample) | Lebesgue on [0,1]: [0/1], [1/2], [3/3]; δ₁ + δ₂ | (−2, 2); (−4.732051, 2.366025), (−1.267949, 0.633975); [3/3] as stated; degree 2 ≠ 3 | sound; BGM unread |
| 10.3 paradiagonals (sample) | z = 1: [0/1], [1/1], [1/2], [2/2], [3/3] | 0.666667, 0.7, 0.692308, 0.693333, 0.693152; log 2 = 0.693147 | sound; BGM unread |
| 10.4 Carleman | moments j!; lognormal | (j!)^{−1/2j} ∼ √(e/j) diverges; e^{−j/4} converges | sound |

- Source locators checked against the text: 5 (Trefethen Theorems 3.1, 4.1, 4.2, equations (4.4), (4.8)–(4.9)), in two editions; statements agree, pages do not (C01).
- Library declarations opened at the pin: `Polynomial.Chebyshev.node` (Mathlib, `Analysis/SpecialFunctions/Trigonometric/Chebyshev/Extremal.lean` line 52), `TauCeti.hasSum_chebyshevT_expansion` (Tau Ceti, `Analysis/SpecialFunctions/Trigonometric/Chebyshev/Parseval.lean` line 76); the 20 `#check` lines elaborate. No Haar space, Padé, Bernstein ellipse, Jackson or Favard declaration in either pinned library.
- Cross-roadmap citations resolved on main: 15 (PolynomialInterpolationAndBestApproximation 2.1–2.4, 3.1, 4.1, 5.1–5.2; RungePhenomenonAndLebesgueConstants 2.1; ClassicalApproximationSpaces CA-C04, CA-C07; SpecialFunctionsOrthogonalPolynomialsGeneral 2.1, 5.1, 5.3, 7.4, 9.2, 9.3; HankelFormsAndRealMomentProblems 3.1). The six local copies agree with their originals character for character.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 48 `sorry` warnings, no error, no other warning. One-tactic probe (`rfl`, `simp`, `simp` with the roadmap's definitions unfolded, `infer_instance`) on all 48: none closes.
- Elaborated signatures compared with the README for all 79 declarations: no binder lost; one index elaborates in another type (N01).
- No change outside the folder; no `set_option`, no sorry'd data.

Overlap check: read PolynomialInterpolationAndBestApproximation, RungePhenomenonAndLebesgueConstants, ClassicalApproximationSpaces (main), ParabolicAndSpectralGalerkinMethods, FastAndNonequispacedFourierTransforms, ZerosOfOrthogonalPolynomials, KrylovMethodsAndOrthogonalPolynomials, MatrixFunctionsAndMatrixEquations, ScatteredDataKernelInterpolation (open); nothing shared. The first two exclude Faber's theorem, lower bounds for arbitrary nodes, smooth Jackson theorems and Chebyshev series in their scope; MatrixFunctionsAndMatrixEquations 4.1 owns the explicit Padé approximants of the exponential, this roadmap the general table; the Fourier aliasing of FastAndNonequispacedFourierTransforms 5.1 is another object.

Source independence: 7 passages compared with 1 source (Trefethen, Chapters 3–4, two editions), none shared; largest share T, 38 of 76 locators; contents compared with T (chapter list of the extended edition): independent (Chapters 3, 4, 7 merge into Layer 3, 15–16 with DeVore–Lorentz into Layer 4, 8 follows them as Layer 5, 10 is split over Layers 1–2). Trefethen Chapters 7–27, DeVore–Lorentz, Baker–Graves-Morris, Wendland, Han–Atkinson and Canuto et al. could not be read.

Research link: Layers 3–5 are the convergence theory of Chebyshev projections and interpolants in Trefethen (2013, 2019), used for quadrature and spectral methods; Layers 8–10 are the Padé theory of Baker and Graves-Morris (1996): de Montessus de Ballore and Stieltjes series. Rests on the README's sources and its Downstream consumers.

## Not verifiable

- Trefethen, Chapters 7, 8, 10, 15, 16, 24, 27 (Theorems 7.1–7.2, 8.1–8.3, 10.1, 15.2–15.3, 16.1, 24.1, 27.1–27.4): the author's page has only Chapters 1–6; the publisher's page refuses. Samples 2.2, 5.2, 5.3, 7.2, 8.2, 8.3 were checked mathematically only.
- DeVore–Lorentz (Springer): paywalled. Samples 1.4, 2.1, 4.3, 6.2, 6.3 were checked mathematically only; whether Ch. 9, Corollary 5.4 states `Λ_n/2` is open (R02).
- Baker–Graves-Morris (Cambridge): no legal copy found. Samples 10.2, 10.3, and Layers 8.4, 9, 10.4, were checked mathematically only.
- Wendland (Cambridge), Han–Atkinson and Canuto–Hussaini–Quarteroni–Zang (Springer): paywalled; §§1.1–1.3, 6.1, 6.2 checked mathematically only.
- The manuscript of January 30, 2018, whose pages the README cites: not found on the author's page.

Automatic checks set aside as false positives: the choice in the body of `pade` is among Padé pairs, all of which give the same quotient by §8.2, and the docstring says so; the closing section of `Suggested.lean` holds only `#check` lines that pin library declarations, which is their permitted use.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" says the Lean names follow `NASC/Approximation.lean` of the public repository lean-NASC (commit 92a6dba, Apache-2.0, by the pull request's author); the repository was not opened in this review.
- Licence: Trefethen's pages are cited from a manuscript dated January 30, 2018 (README, References); the author's page offers only Chapters 1–6, in a pagination that differs.
- Not tested: Trefethen holds 38 of 76 locators; only Chapters 3–4 and the chapter list were read. DeVore–Lorentz, Baker–Graves-Morris, Wendland, Han–Atkinson and Canuto et al. were unreadable, so wording and arrangement were not compared with them.
