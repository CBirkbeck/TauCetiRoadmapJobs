<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35062#issuecomment-7733819197 -->
Red team round 1 pass b (claude) of 6835874

Verdict: accepted

**Source independence:** 12 passages compared with 9 sources (CH14, AH23, DOV, DDV, Dau23, QRV, BCY, CS18, AKQ), none copied, one shared run of 13 words that is the name and type of a definition (N02); largest share QRV2022, 24 of 164 source citations; contents compared with QRV2022 (its §§1–7): independent, only 5.3 and 7.2 draw on its §§2–3 and the other seven layers have no counterpart there.

**Research link:** Layers 1–2 are the vocabulary of Corwin–Hammond (2014) and Aggarwal–Huang (2023) on the Airy line ensemble; Layers 3–4 that of Dauvergne–Ortmann–Virág (2022) and Dauvergne (2023) on the directed landscape; Layers 5–9 that of Quastel–Ramírez–Virág (2025) and Barraquand–Corwin–Yang (2024); README "Downstream consumers" and the texts read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2) survived verification. Three small corrections and three format notes follow;
none blocks. The whole README (1383 lines), the whole `Suggested.lean` (304 lines), the supplier
addition (`additions/wiener-full-support.md`, `.lean`, `additions.json`) and `sources.toml` were
read. No Lean was run; the elaborated signatures supplied with the job were compared with the
README, declaration by declaration.

## C01 — RandomMatrices §8.4 is cited for "the Airy point process", which that section does not name

In the Check of 1.2 ("each one-time slice of A is the Airy point process of RandomMatrices §8.4",
line 200), in "How it sits in Tau Ceti" (line 39) and under "Cited, not redefined" (line 1232), a
reader who opens RandomMatrices §8.4 finds F₂ = det(I − K_Ai) on L²(s, ∞), the trace bound and the
convergence of the joint count laws to those "of the Airy and sine kernels (§8.3)", but no object
called the Airy point process: the determinantal process of a continuous kernel is the subject of
RandomMatrices §8.3 (`TauCetiRoadmap/RandomMatrices/README.md`, headings "8.3 Determinantal point
processes from continuous kernels" and "8.4 Bulk and edge limits"). The one-point route of 1.2 uses
only what §8.4 does state (F₂ and the trace bound), so no result is affected. The smallest change:
write "the determinantal process of the Airy kernel (RandomMatrices §§8.3–8.4)" in those three
places.

## C02 — DOV Corollary 10.7 is a bound, not the statement that L_ε → d

In 4.2 (line 517) the convergence L_ε → d as ε → 0 is attributed to "DOV Lemma 10.2 and
Corollary 10.7". Corollary 10.7 (DOV2022 line 2476) is the uniform bound of
|L(x, t; y, t + s) + (x − y)²/s| by a random constant times s^(1/3) and logarithms; it does not
mention the rescaling. The sentence that L_ε → d uniformly on bounded sets is DDV §1, right after
(1.2) (DDV2024 lines 54–56), which itself points to Corollary 10.7 for a quantitative version. The
smallest change: "that L_ε → d as ε → 0 (DDV §1, after (1.2); it follows from the bound of DOV
Corollary 10.7)".

## C03 — Two Checks use sections that their *Needs:* lines do not list

The Check "Agreement with the Walsh integral" of 5.3 (line 755) rests on 5.2 (its last bullet and
its deterministic Check), and the *Needs:* line of 5.3 (line 713) lists 5.1 only among this
roadmap's sections. The Checks of 9.1 (lines 1184–1191) use the bridge map of 2.1 and the
independence over disjoint slabs of 5.1, and the *Needs:* line of 9.1 (line 1175) lists 7.1 only;
2.1 lies in the other strand, which the guide (line 53) calls independent. Neither creates a
cycle. Add "5.2 (Check only)" to 5.3 and "2.1 and 5.1 (Checks only)" to 9.1.

## N01 — `ProbabilityTheory.gaussianPDFReal 0 t x` (Conventions, line 84)

The variance argument of `ProbabilityTheory.gaussianPDFReal` is of type `ℝ≥0` at the pin
(`Mathlib/Probability/Distributions/Gaussian/Real.lean`); for real t > 0 the expression is
`gaussianPDFReal 0 t.toNNReal x`. One word.

## N02 — The definition of directed metrics in 3.1 stays close to DDV Definition 3.1

The first sentence of 3.1 (line 359) and DDV Definition 3.1 (DDV2024 line 718) share a run of 13
words, made of the name of the notion and the type of the function, and the second sentence has
the same construction. A definition of this length can hardly be written otherwise, and the
README adds its own clauses (symmetry, nonnegativity, the reason for excluding ⊥ and ⊤), so this
is no finding; reordering the sentence ("A function e : X × X → (−∞, +∞] that vanishes on the
diagonal and satisfies the triangle inequality is a directed metric of positive sign") would
remove the resemblance.

## N03 — Suggested extra Check for the supplier addition

The unit added to StochasticCalculus Layer 8 states the full support of the standard Brownian
bridge law in prose only; its signature `brownian_fullSupport` is about Wiener measure. A Check
that could fail would help the implementer of 2.1: the tube {sup |X| < ε} around the zero path has
positive measure under `TauCeti.standardBrownianBridgeMeasure`, while {X(1) > 0} has measure 0.

## The adversarial pass: Suggested.lean declarations

24 declarations, all read with their elaborated types. No `variable` block carries a hypothesis
except the `Skorokhod` section (Ω, H with `[MeasurableSpace Ω] [NormedAddCommGroup H]
[InnerProductSpace ℝ H]`), and all three instances appear in the elaborated types of its three
declarations.

| declaration (layer) | instances tried | values on each side | result |
|---|---|---|---|
| `extendedAiryKernel` (1) | s = t; s > t and s < t at x = y; t ↓ s | s = t: e⁰ = 1, value ∫₀^∞ Ai(x+u)Ai(y+u) du = K_Ai; s > t: ∫₀^∞ e^(−u(s−t))Ai(x+u)² du > 0, transposed entry −∫_(−∞)^0 e^(u(s−t))Ai² < 0; second branch ≤ C²∫_(−∞)^0 e^(u(t−s)) du = C²/(t−s); t ↓ s: ∫₀^∞ e^(−zδ)/(2π√z) dz = (4πδ)^(−1/2) | agrees with AH21 Def. 2.6, AH23 Def. 2.3 (exponent e^(u(t−s))); PS02 (4.8) is the transpose, computed by λ ↦ −λ |
| `tracyWidomCDF` (1) | k = 0, k = 1 | k = 0: `Fin 0 → ℝ` is one point of mass 1, empty determinant 1, term 1; k = 1: −∫_s^∞ K_Ai(x,x) dx | Fredholm series of README 1.2 |
| `IsStationaryAiryLineEnsemble` (1) | P = 0; m = 0; m = 1 | `TauCeti.IsDeterminantal` with no indices reads P(Ω) = 1 (`TauCeti.IsDeterminantal.isProbabilityMeasure`), so P = 0 is excluded and no `[IsProbabilityMeasure P]` is missing; `measurable` is a field of `IsDeterminantal`, so N is measurable as the README says; m = 1: kernel K(t,x;t,y) = K_Ai | equals README |
| `IsStationaryAiryLineEnsemble.measure_le` (1) | t arbitrary, s → +∞ | m = 1, τ constant (strictly monotone on `Fin 1`); {A₀(t) ≤ s} = {N({0} × (s,∞)) = 0} by the ordering; Hadamard gives k-th factorial moment ≤ (∫_s^∞ K_Ai(x,x))^k, series Σ m^k/k! converges | true as typed |
| `bridgePath` (2) | t = a, t = b, midpoint, θ | t = a: x + √(θ(b−a))·X(0); t = b: y + √(θ(b−a))·X(1); variance θ(b−a)·u(1−u) = θ(t−a)(b−t)/(b−a); [0,1], t = ½: θ/4 | equals README |
| `avoidingAcceptance_pos` (2) | k = 0; k = 1 with f ≡ ⊤, g ≡ ⊥; g ≡ −1; g(a) = x (clearance dropped); f = ⊥ or g = ⊤ somewhere | k = 0: set is `univ`, measure of the one-point product 1 > 0; no barriers: 1; g ≡ −1, θ = 1, [0,1]: 1 − e^(−2) ≈ 0.865; g(a) = x: hypothesis `ha` fails, and the probability is 0; `hgf` forces f ≠ ⊥ and g ≠ ⊤ on [a,b] | true as typed, README generality |
| `IsNegativeDirectedMetric` (3) | e ≡ 0; e ≡ ⊥; e(x,x) = 0 with ⊤ off the diagonal | 0: holds; ⊥: fails the diagonal; ⊤: excluded by the second clause | equals README |
| `dirichletMetric` (3) | p = q; same time, x ≠ y; backward | 0; ⊥; ⊥; (0,0) → (2,2): −4/2 = −2 | equals README |
| `isNegativeDirectedMetric_dirichletMetric` (3) | x = y; y = z; x = z ≠ y; three times increasing | equalities; equality; one summand ⊥, ⊥ ≤ 0; α²/a + β²/b ≥ (α+β)²/(a+b); p = (0,0), q = (1,1), r = (2,2): −1 − 1 = −2; q = (0,1): 0 − 4 = −4 ≤ −2 | true |
| `pathLength`, `IsGeodesic` (4) | n = 0; s > t; γ(r) = r² on [0,1] | n = 0: the single term e(p; q); s > t: infimum of the empty family ⊤ (the theorem has s < t); parabola, n equal pieces: −(4n² − 1)/(3n²) → −4/3 < −1 | equals README |
| `isGeodesic_dirichletMetric_iff` (4) | affine γ; γ off the chord at one r; r = s, r = t | affine: every partition sum equals d(p; q); off the chord: the partition {s, r, t} gives a strictly smaller sum (equality case of Cauchy–Schwarz), so the infimum is < d(p; q), also when it is ⊥; at r = s, t the formula returns γ(s), γ(t) | true in both directions |
| `IsSkorokhodIntegral` (5) | n = 0; S replaced by S + Y, Y centred and independent of W | n = 0: F constant, reads E[S] = 0; S + Y satisfies the identities and is excluded by `Measurable[isonormalSigma W]` | equals README |
| `IsSkorokhodIntegral.ae_eq` (5) | P not a probability measure | `TauCeti.IsIsonormal` carries Gaussian laws, so P is one; C_c^∞ ⊂ test class; Lévy upward | true |
| `isSkorokhodIntegral_mul` (5) | K = ⊥, F ≡ 1; F = W(h), h ∉ Kᗮ (negative control) | K = ⊥: E[W(h)Φ] = Σ_j ⟨e_j,h⟩E[∂_jΦ]; F = W(h): true integral W(h)² − 1, product W(h)² has mean 1, excluded by `hh` and `hFb`; general: D(FΦ) = Φ DF + F Σ ∂_jΦ e_j and ⟨DF, h⟩ = 0 | true |
| `IsRobinEigenbasis` (6) | L ≤ 0; μ = ν = 0 | L ≤ 0: L² of a null set is 0, no Hilbert basis indexed by ℕ, predicate false; Neumann: cosines with (kπ/L)² | equals README |
| `robinHeatKernel` (6) | t ≤ 0 | junk value; every theorem has t > 0 | fine |
| `exists_isRobinEigenbasis` (6) | λ > 0, = 0, < 0 | cos/sin, 1/x, cosh/sinh: smooth on ℝ | true |
| `IsRobinEigenbasis.tendstoUniformlyOn_robinHeatKernel` (6) | negative eigenvalue with t → ∞; arbitrary enumeration | the finitely many n with λ_n < Λ lie in every late partial sum, the remainder is ≤ C·sup_(λ ≥ Λ) e^(−λt₁/2)(λ + c) → 0, uniformly in t ≥ t₁ | true |
| `IsRobinEigenbasis.robinHeatKernel_eq` (6) | φ_n ↦ −φ_n; reordering | each term and the absolutely convergent sum unchanged | true |
| `IsRobinEigenbasis.integral_robinHeatKernel_mul` (6) | r, t > 0 | orthonormality, term by term | true |
| `IsRobinEigenbasis.integral_robinHeatKernel_mul_exp` (6) | c = 0; ν = −c | c = 0: mass 1; u = e^(cx): u′ = cu at both ends, −u″ = −c²u, flow factor e^(c²t/2); ν = −c: ce^(cL) ≠ −ce^(cL) | true |
| `hariyaYorWeight` (8) | u = v = 0; u + v = 0 | 1; e^(uB₁(L))e^(−uB₂(L)), mean e^(u²L) | equals BCY (8) |
| `integrable_hariyaYorWeight` (8) | 2m ≥ 1, 2m ≤ 0, 0 < 2m < 1 (m = −(u+v)) | (E e^(−2vD(L)))^(1/2) = e^(2v²L) with D = B₁ − B₂ of variance 2L; E A^(2m) ≤ L^(2m−1)∫₀^L e^(4m²s) ds; A^(2m) ≤ 1 + A with E A = e^L − 1 | true |

Headline theorems of the README (Summary, lines 16–37) against the file: the Airy one-point law,
avoiding bridges, the Robin heat kernel (five statements), uniqueness of the Skorokhod integral and
its value on a product, the Dirichlet metric and its geodesics, the Hariya–Yor weight: all stated.
Agreement with the divergence and agreement with the Walsh integral are named in the module
docstring as not statable; the pinned `TauCeti/Probability/Malliavin/` holds `Cylinder`,
`Isonormal` and `WickPower` only, so there is no divergence and no 𝔻¹,² at the pin, and no
space-time integral exists there. One-tactic probe: no declaration follows by one tactic or one
library lemma, and none restates a definition. No `set_option`, no `lemma`, no sorry'd data, no
`#check`.

## The adversarial pass: README targets

| target | instances tried | values computed | result |
|---|---|---|---|
| 1.1 strict ordering not open on ℝ | L₁⁽ⁿ⁾ at \|t\| = n + 1 | 1/(1 + (n+1)²) − 1 < 0 | holds |
| 1.2 normalisations | t = 0; general t | P(2^(−1/2)A₁(0) ≤ s) = F₂(√2 s); R₁: F₂(s + t²); ℒ₁: F₂(√2 s + t²) | holds |
| 1.2 2 × 2 determinant | s ≠ t, equal positions | K_Ai(x,x)² − (positive)(negative) > 0 | holds |
| 2.1 scaling | c = √2 | rate 1 ↦ rate 2, ℒ ↦ R | holds |
| 2.1 acceptance | m = 1 | φ(2)/φ(0) = e^(−2) | holds |
| 2.2 rate matters | rate 2 at t = ½ | 2·¼ = ½ ≠ ¼ | holds |
| 2.2 Σ = {1} | covariance of X(t) with B(r), r ≤ a and r ≥ b | 0 in both cases | holds |
| 3.1 back-in-time rule | p = (0,0), q = (0,1), r = (5,½) | d(p; r) = −25/½ = −50, rule "0" gives 0 > −50 | holds |
| 3.1 E strictly finer | f_n(r) = max(0, 1 − nr) | subadditive since decreasing and ≥ 0; sup over the bounded box is 1 | holds |
| 3.1 closure, c = 0 | 0·⊤ in `EReal` | 0 | holds |
| 3.2 two lines | (2t, t) and (t, 2t) | 1 + t₁ ≤ 2 at t₁ = 1; 2 − t₁ ≤ 2 at t₁ = 0 | holds |
| 3.2 Brownian, two lines | r = 0, r = t | ≥ max(B₁(t), B₂(t)), mean √(t/π) | holds |
| 4.1 one-point | x, y | S(x,y) ~ R₁(y − x) = A₁(y − x) − (y − x)² | holds |
| 4.2 one-point | scale σ = (t−s)^(1/3) | σT − (y−x)²/σ³ | equals DDV (1.1) |
| 4.2 skew sign | x = y = t = 0, s = c = 1 | DOV: L(0,0;1,1) + 1 ~ T; Dau23: L(0,0;1,1) − 1 ~ T − 2 | README right, Dau23 misprint |
| 4.2 fixed points | ε, q | ε·(−ε⁻¹(y−x)²/(t−s)); q·(−q⁻⁴(y−x)²/(q⁻³(t−s))) | both d |
| 4.3 concatenation | p, q, r | every partition refines through the time of q | holds |
| 5.1 covariance | φ = 1_[0,1], ψ = 1_[0,2], r = 1, r′ = 3 | min(1,3)·1 = 1 | holds |
| 5.1 dyadic variation | 2ⁿ intervals | mean 2^(n/2)√(2/π), variance 2ⁿ·2⁻ⁿ(1 − 2/π) | holds |
| 5.2 M against itself | D = [0,1], T = 1 | ½(M₁² − 1): mean 0, variance ¼·2 = ½ = ∫₀¹ r dr | holds |
| 5.3 Wick square | ‖h‖ = 1 | E[W(h)²F] = E[F] + E[W(h)Σ⟨h,e_j⟩∂_jF] | holds; agrees with WienerChaosAndMalliavinCalculus §5.3 Check |
| 6.1 coercivity | ε(\|μ\|+\|ν\|) ≤ ½ | q + c‖u‖² ≥ ½‖u′‖² + ½‖u‖² | holds |
| 6.1 weak form | u = e^(cx) | ce^(cL)w(L) − cw(0) − c²⟨u,w⟩ + μw(0) − νe^(cL)w(L) | −c²⟨u,w⟩ iff μ = ν = c |
| 6.1, Conventions | g₁(0), `TauCeti.heatKernel 1 0` | (2π)^(−1/2) ≈ 0.399; (4π)^(−1/2) ≈ 0.282; `heatKernel (t/2)` = (2πt)^(−1/2)e^(−x²/(2t)) | holds |
| 7.1 δ data | r → 0 | (g_(κr)(0))² = (2πκr)⁻¹ | holds |
| 8.1 Hopf–Cole | (κ, λ, σ) general | (κ/2)Z_xx = (λ/κ)Z[(κ/2)h_xx + (λ/2)h_x²], β = λσ/κ; ACQ: β = −1 | holds |
| 8.1 data condition | h₀ = xN² | E e^(2xN²) = (1 − 4x)^(−1/2) for x < ¼, ∞ for x ≥ ¼ | holds |
| 8.2 | T = 1 | p(1,0) = 0.399; Jensen: E log(z/p) ≤ 0 | holds |
| 8.3 drift form | v | e^(−v(B₁−B₂)(L)) = e^(v²L)·(two Cameron–Martin densities) | equals BCY (9) |
| 8.3 moments | p > 0 | (E e^(2pB₁(x)))^(1/2) = e^(p²x); 𝒲² is the weight of (2u, 2v) | holds |
| 9.1 mean | β = 0 | ∏ g / g = bridge densities; Z(x,0;1,∗) = 1 | holds |
| addition 8.4 | ε = 1, T = 1, δ = 1/16 | P(N ≥ 1) ≈ 0.159, 4× ≈ 0.635, bound (½·0.365)^16 > 0; grid step: p ∈ (−ε/2, ε/2) and an increment of the opposite sign in (−ε/4, ε/4) give \|p′\| < ε/2 | holds |

## Supplier citations

Every supplier is on main; none is a later roadmap. The dependency check prints
`depcheck: 30 roadmaps, 120 edges, 0 problem(s)`: no UPWARD or CYCLE line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpecialFunctionsAiry §1.1 | yes | yes | definitions |
| 1.2 | SpecialFunctionsAiry §3.4 | yes | yes | oscillatory expansion of Ai(−z), hence boundedness on (−∞, 0] |
| 1.2 | SpecialFunctionsAiry §3.6 | yes | yes | 0 < Ai(x) ≤ Ai(0)e^(−(2/3)x^(3/2)) for x ≥ 0 |
| 1.2 | SpecialFunctionsAiry §8.5 | yes | yes | K_Ai, absolute convergence, bounds |
| 1.2 | DeterminantalPointProcesses §1.1 | yes | yes | Hadamard, used for the positive semidefinite K_Ai only |
| 1.2 | DeterminantalPointProcesses §2.1 | yes | yes | count form; that roadmap excludes the theory of non-Hermitian kernels, and only the definition (`TauCeti.IsDeterminantal`, which takes any kernel) is used with one |
| 1.2 | SpatialPointProcessFoundations §1.1 | yes | yes | point measures and counts |
| 1.2 | RandomMatrices §8.4 | yes | yes for F₂ and the trace bound | "the Airy point process" is not named there: C01 |
| 2.1, 2.2 | StochasticCalculus §1.4 | yes | yes | bridge law and covariance |
| 2.1 | StochasticCalculus §6.2 | yes | yes | reflection, P(∃ s ≤ t, B_s ≥ a) = 2P(B_t ≥ a) |
| 2.1 | StochasticCalculus Layer 8 | yes | yes | Cameron–Martin |
| 2.1 | StochasticCalculus §8.4 | added by this package | yes | next free id after §8.3; the supplier's README does not mention 8.4 |
| 5.1 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes | isonormal processes |
| 5.1 | StochasticCalculus §1.1, §1.3 | yes | yes | Chentsov modification; filtered Brownian motion |
| 5.2 | StochasticCalculus §§3.1–3.2 | yes | yes | predictable measure, Brownian integral |
| 5.3 | WienerChaosAndMalliavinCalculus §4.1 | yes | yes | E⟨DF, h⟩ = E[F W(h)] |
| 5.3 | WienerChaosAndMalliavinCalculus §4.2 | yes | yes | integration by parts on 𝔻¹,² |
| 5.3 | WienerChaosAndMalliavinCalculus §4.3 | yes | yes | chain rule for C¹ with bounded derivative, which covers f·Φ |
| 5.3 | WienerChaosAndMalliavinCalculus §5.1 | yes | yes | divergence, uniqueness under the generation hypothesis |
| 8.3 | StochasticCalculus §1.2, Layer 8 | yes | yes | Wiener space, Cameron–Martin density |
| 9.1 | StochasticCalculus §1.4 | yes | yes | bridge law |
| addition 8.4 | StochasticCalculus §1.2, §1.4, §6.1, §6.2, §8.2, §8.3 | yes | yes | restart, reflection, density of translations, polygonal interpolation |

The addition: it belongs to Layer 8 (it rests on the Cameron–Martin density), is stated for every
law whose coordinate process is `ProbabilityTheory.IsBrownianReal`, not in this roadmap's special
case, cites no source and derives its statement visibly from the sections of its needs line, and
carries no record line and no gap. Neither StochasticCalculus, WienerChaosAndMalliavinCalculus,
another roadmap on main, nor the pinned `TauCeti/Probability/BrownianMotion/` states the support of
Wiener measure. Its Lean statement is true as typed (U open, ω ∈ U with ω 0 = 0).

Ownership by object, searched on main and at the open heads: Airy line ensemble (DysonBrownianMotion
names it as outside its scope), directed landscape, Brownian Gibbs, last passage, space-time white
noise, Walsh integral, cylindrical Wiener process, Robin heat kernel or Robin Laplacian, stochastic
heat equation: no other owner. Skorokhod integral: WienerChaosAndMalliavinCalculus owns the L²
divergence, which 5.3 cites; the L¹ form with a fixed basis is this roadmap's. Sturm–Liouville
theory in OperatorTheory/UnboundedOperators §4.8 gives minimal and maximal operators and boundary
conditions, not the eigenbasis of the Robin problem. `Suggested.lean` shares no fully qualified name
with a roadmap read here (RandomMatrices declares `fredholmDet` and `airyKernel` in its own
namespace).

## Verified sound

- 24 declarations read with their elaborated types; 19 README sections and the addition read;
  23 declaration rows and 32 target rows computed above.
- 45 pinned names checked at the pins (27 Tau Ceti, 18 Mathlib), all present with the stated
  meaning; in particular `TauCeti.brownianBridgeMeasure` is a law on `Set.Iic T → ℝ` with the
  product σ-algebra, as 2.1 says, `TauCeti.exists_isIsonormal` needs no separability, and
  `TauCeti.gaussianL2 W P` is `lpMeas` of `isonormalSigma W`, as the Check of 5.3 reads it.
- 78 locators opened in the cached texts and found to support the claim: CH14 Definitions 2.1–2.3,
  Theorem 3.1; AH21 Definitions 2.6, 2.7; AH23 abstract, Definitions 2.1–2.4, Lemma 2.5, Lemma 4.8,
  Lemma 21.1 (printed p. 223); PS02 (4.8)–(4.10); DOV §1 (pp. 3, 5), Definition 1.2,
  Definition 10.1, Lemma 10.2 items 4–5, Remark 8.1, Proposition 8.2, Theorem 1.3, Corollary 10.7;
  DDV (1.1)–(1.3), §3 p. 17, Definitions 3.1, 3.2; DV21 §1.3, (1.2), Example 1.6, Definition 1.22;
  Dau23 §1 p. 3, (2), Definition 2.1, Lemma 2.2, Definition 2.11; QRV Definitions 8, 10, Remark 9,
  Proposition 12(1), Theorems 4, 5, (18), Definition 34; DQS §2.1, Definition 2.1, (2.1),
  Proposition 2.5, (2.5); AKQ (14), (18), (19), Theorem 3.1(iv), Definition 4.1,
  Lemma 4.2, §5.1; ACQ (1.1), (1.4)–(1.6), (1.9)–(1.13), Corollary 1.3, Proposition 1.4; BCY §1.4,
  Definition 1.7 with (8)–(10), Theorem 1.8, Definition 4.1 with (100)–(101), §4.1; CS18 (2.5)–(2.6),
  Definition 2.5, Remark 2.6, Proposition 2.7 with (2.11).
- 32 rows of Checks and bullets recomputed (the target table, the addition included); none false,
  none vacuous.
- 22 sibling citations checked (table above); `sources.toml` has 14 certified entries, no local
  path. No pull-request number, process word, `gap:` token or machine path in the README, the Lean
  file or the addition.

## Not verifiable

- The journal data of the references (volume and year of AH21, AH23, Dau23, DDV, QRV, BCY, DOV,
  CH14): the cached texts are the arXiv versions, which the README names; every locator was checked
  against those.
- The displays of AH21 Definition 2.6 and AH23 Definition 2.3 are partly lost in the character
  recognition of the cached texts; the exponent e^(u(t−s)) and the two cases s ≥ t, s < t are
  legible and agree with the README, the limits of integration are not.
- DQS Proposition 2.6(a), Dau23 (10) and (13), AKQ §5.2, QRV Lemma 25 and Theorems 2, 3, 6: the
  locator exists and its neighbourhood fits the claim; the full statement was not compared word by
  word.
- No Lean was elaborated in this pass.

## Source issues

- **Misprint** in Dau2023 at Lemma 2.2, item 4 (printed p. 14): the source says the skew
  correction is s⁻¹[(x − y)² − (x − y − sc)²]; it should be s⁻¹[(x − y − sc)² − (x − y)²], as in
  DOV Lemma 10.2, item 4; affects nothing.
- **Misprint** in BCY2023 at Definition 4.1, the display (SHE_(u,v)): the source says the condition
  at x = L is on ∂_x h and equals νZ(t, 0); it should be ∂_x Z(t, x) at x = L equal to νZ(t, L), as
  (101) has it; affects nothing.
- **Misprint** in AKQ2014 at §5.1, the display of the point-to-point densities (printed p. 16): the
  source says the factors are Z(t_j, x_j; t_(j+1), t_(j+1); β); it should be
  Z(t_j, x_j; t_(j+1), x_(j+1); β); affects nothing.
- **Misprint** in ACQ2011 at (1.11): the source says the stochastic term of the integral equation
  enters with a plus sign; it should be a minus sign to match −Z Ẇ in (1.5); affects nothing (the
  laws agree).

Source independence: 12 passages compared with 9 sources (CH14, AH23, DOV, DDV, Dau23, QRV, BCY, CS18, AKQ), none copied, one shared run of 13 words that is the name and type of a definition (N02); largest share QRV2022, 24 of 164 source citations; contents compared with QRV2022 (its §§1–7): independent, only 5.3 and 7.2 draw on its §§2–3 and the other seven layers have no counterpart there.

Research link: Layers 1–2 are the vocabulary of Corwin–Hammond (2014) and Aggarwal–Huang (2023) on the Airy line ensemble; Layers 3–4 that of Dauvergne–Ortmann–Virág (2022) and Dauvergne (2023) on the directed landscape; Layers 5–9 that of Quastel–Ramírez–Virág (2025) and Barraquand–Corwin–Yang (2024); README "Downstream consumers" and the texts read.

## For the human reviewers

- **Scope.** By its own Summary (README lines 12–14) every existence and uniqueness theorem of the
  field is outside; the headline theorems are facts the definitions carry. Whether a roadmap of
  definitions is wanted is yours to decide.
- **Not tested.** The texts of AH2021 and AH2023 were recognised by OCR; two kernel displays were
  compared only in part (see "Not verifiable").

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6835874f6a81339ae34516f398efa1dda39cf462", "job": "RT-KPZUniversalityClassDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
