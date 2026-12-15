<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35062#issuecomment-7733717547 -->
Red team round 1 pass a (claude) of 6835874

Verdict: accepted

**Source independence:** 12 passages compared with 9 sources, none shared (longest run in common is the name of an equation, 7 words); largest share QRV2022, 25 of 178 locators; contents compared with QRV2022 (its sections 1–6: Skorokhod integral, Wick-ordered equations, randomized shifts, intersection local time, exponential moments): independent, only 5.3 and 7.2 draw on it and Layers 1–9 follow the two dependency chains 1 → 2, 3 → 4 and 5 → 6 → 7 → 8 → 9.

**Research link:** the definitions are those in which Dauvergne–Ortmann–Virág (2022), Dauvergne (2025), Das–Dauvergne–Virág (2026), Aggarwal–Huang (2025, 2026), Quastel–Ramírez–Virág (2025), Barraquand–Corwin–Yang (2024) and Alberts–Khanin–Quastel (2014) state their main theorems; README "Downstream consumers" and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Two small corrections and two format notes, none blocking. Every line of
`packages/KPZUniversalityClassDictionary/README.md` (1383 lines), of `Suggested.lean` (304 lines)
and of the supplier addition (`additions/wiener-full-support.md`, `.lean`, `additions.json`) was
read; the tables below record the values computed on each side.

## C01 — The route to the one-point law of 1.2 re-derives two statements that DeterminantalPointProcesses §2.4 already owns

An implementer who follows the second step of the route in 1.2 (README lines 188–191) would prove,
inside this roadmap, that the factorial moments of N(s, R] are dominated by powers of
∫ K_Ai(x, x) dx and that the inclusion–exclusion series for P(N(s, R] = 0) converges to the
Fredholm series on (s, R]. Both are stated targets of the supplier:
`TauCetiRoadmap/DeterminantalPointProcesses/README.md` §2.4, "Domination by Poisson moments"
(`lintegral_factorialCountMoment_le_prod`) and "The void probability series"
(`void_probability_eq_tsum`): for an a.e. positive semidefinite kernel with locally integrable
diagonal and a bounded window W, P(N(W) = 0) = Σₙ ((−1)ⁿ/n!) ∫_{Wⁿ} det[K(xᵢ, xⱼ)] dμⁿ. The
hypotheses hold in the use made here: at one time the kernel on Fin 1 × ℝ is K_Ai, a Gram kernel
(the first step of the route), its diagonal is locally integrable (RandomMatrices §8.4), and
{0} × (s, R] is bounded. The roadmap cites only §1.1 and §2.1 of that supplier.

Smallest change: in the second step of the route say "by DeterminantalPointProcesses §2.4 (the
void probability series, on the bounded window (s, R])" in place of the derivation from Hadamard's
inequality, and add §2.4 to the `*Needs:*` line of 1.2, to the Layer 1 Dependencies and to the
entry for DeterminantalPointProcesses under "Exact supplier contracts". The third step (R → ∞ and
the ordering) is this roadmap's own and stays. The target `IsStationaryAiryLineEnsemble.measure_le`
is unaffected: it is not a restatement of §2.4 (unbounded window, a line ensemble, F₂).

## C02 — Three `*Needs:*` lines omit a section that the same unit, or the supplier contracts, say is used

A reader who builds from the `*Needs:*` lines gets a different dependency list from the one the
text uses. (i) "Exact supplier contracts", StochasticCalculus entry for §1.2 and §1.3 (README
lines 1311–1312), says these serve Brownian last passage (3.2); the `*Needs:*` line of 3.2 (line
424) and the Layer 3 Dependencies (line 463) name only Mathlib's `ProbabilityTheory.IsBrownianReal`.
(ii) The Check "Agreement with the Walsh integral" of 5.3 (lines 755–759) uses the last bullet and
the deterministic Check of 5.2; the `*Needs:*` line of 5.3 (line 713) lists 5.1 only. (iii) The
Checks of 9.1 use the bridge map of 2.1 (line 1185) and the independence over disjoint slabs of
5.1 (line 1191); the `*Needs:*` line of 9.1 (line 1175) lists 7.1 only. None creates a cycle (each
cited section is earlier). Smallest change: in (i) drop "3.2" from the contract line, or add
StochasticCalculus §1.2 to 3.2; in (ii) and (iii) add the sections, marked as used by the Checks
only.

## N01 — The docstring of `IsNegativeDirectedMetric` says "DDV Definition 3.1 with the sign reversed"

DDV Definition 3.1 defines the negative sign itself (its second sentence), as README 3.1 says;
"DDV Definition 3.1" alone is the accurate locator (`Suggested.lean` line 146).

## N02 — 7.2 takes "a space-time white noise on (0, ∞) × ℝ", a carrier 5.1 does not define

5.1 defines space-time white noise on ℝ × D with a noise "after t₀" (README line 604); the
one-dimensional equation of 7.2 (line 967) would read more exactly as "a space-time white noise on
ℝ × ℝ after t₀ = 0".

## Dependency check

    depcheck: 30 roadmaps, 120 edges, 0 problem(s)

No UPWARD or CYCLE line. The merge order lists StochasticCalculus immediately before this roadmap;
RandomMatrices, SpecialFunctionsAiry, DeterminantalPointProcesses, SpatialPointProcessFoundations
and WienerChaosAndMalliavinCalculus are on main under `TauCetiRoadmap/`.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpecialFunctionsAiry §1.1 | yes | yes | definition of Ai; pinned `Real.airyAi` |
| 1.2 | SpecialFunctionsAiry §3.4 | yes | yes | Ai(−z) = O(z^(−1/4)): bounded on (−∞, 0] |
| 1.2 | SpecialFunctionsAiry §3.6 | yes | yes | 0 < Ai(x) ≤ Ai(0)e^(−(2/3)x^(3/2)) on [0, ∞) |
| 1.2 | SpecialFunctionsAiry §8.5 | yes | yes | K_Ai = ∫₀^∞ Ai(x+t)Ai(y+t) dt, absolute convergence, bounds |
| 1.2 | DeterminantalPointProcesses §1.1 | yes | yes | Hadamard for positive semidefinite kernel matrices |
| 1.2 | DeterminantalPointProcesses §2.1 | yes | yes | count form `IsDeterminantal P N K μ`, no Hermitian hypothesis; scope note on non-Hermitian kernels is at "Scope and ownership" there |
| 1.2 | SpatialPointProcessFoundations §1.1 | yes | yes | point measures and counts |
| 1.2 | RandomMatrices §8.4 | yes | yes | F₂ = det(I − K_Ai) on L²(s, ∞); ∫_s^∞ K_Ai(x,x) dx < ∞ is a Check there |
| 2.1 | StochasticCalculus §1.4 | yes | yes | bridge law and covariance min(s,t) − st/T |
| 2.1 | StochasticCalculus §6.2 | yes | yes | reflection P(max ≥ a) = 2P(B_t ≥ a); used by a Check |
| 2.1 | StochasticCalculus Layer 8 | yes | yes | Cameron–Martin shifts and density |
| 2.1 | StochasticCalculus §8.4 | the package's addition | yes | next free id after §8.3; no other mention of 8.4 in the supplier |
| 5.1 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes | `IsIsonormal`, `isonormalSigma`, `gaussianL2`, existence, linearity, independence |
| 5.1 | StochasticCalculus §1.1, §1.3 | yes | yes | continuous modification; filtered Brownian laws |
| 5.2 | StochasticCalculus §§3.1–3.2 | yes | yes | predictable measures, simple-process completion |
| 5.3 | WienerChaosAndMalliavinCalculus §4.1 | yes | yes | E⟨DF, h⟩ = E[F W(h)] for smooth cylinder F |
| 5.3 | WienerChaosAndMalliavinCalculus §4.2 | yes | yes | extension to 𝔻¹,² (`integral_inner_malliavinDeriv`) |
| 5.3 | WienerChaosAndMalliavinCalculus §4.3 | yes | yes | chain rule for C¹ φ with bounded derivative: covers (x, y) ↦ f(x)Φ(y) with f, Φ bounded with bounded derivatives |
| 5.3 | WienerChaosAndMalliavinCalculus §5.1 | yes | yes | `IsDivergence`: E[FG] = E⟨DF, u⟩ on 𝔻¹,²; uniqueness only under generation, as the Check says |
| 8.3 | StochasticCalculus §1.2, Layer 8 | yes | yes | Wiener space; Cameron–Martin density e^(∫h′dB − ½∫h′²) |
| 9.1 | StochasticCalculus §1.4 | yes | yes | bridge law |
| addition §8.4 | StochasticCalculus §1.2, §1.4, §6.1, §6.2, §8.2, §8.3 | yes | yes | restart at a.s. finite stopping times covers deterministic times; reflection; density; polygonal interpolation |

Comparison-only citations checked: GeneralEllipticBoundaryProblems §5.2 (Robin problem, line 654
there), HamiltonJacobiAndConservationLaws §6.3 (Hopf–Cole, line 965 there), LorentzianGeometry
§6.1 (time separation), GaussianMarkovRandomFieldsAndTheSPDELink (white noise as an isonormal
process), DysonBrownianMotion (Airy line ensembles named as outside).

## Suggested.lean: declarations, context and values

No `variable` is in scope except in `section Skorokhod` (`Ω`, `H`, `MeasurableSpace Ω`,
`NormedAddCommGroup H`, `InnerProductSpace ℝ H`), and each of its three declarations mentions all
of them. No Lean was run in this pass; the types below are read from the file and from the
elaboration recorded for this head.

| declaration | README | instances tried, values on each side | result |
|---|---|---|---|
| `extendedAiryKernel` (def) | 1.2 | s = t: `t ≤ s` branch, e⁰ = 1, gives ∫₀^∞ Ai(x+u)Ai(y+u) = K_Ai; s < t: −∫_(−∞)^0 e^(u(t−s))…, bounded by C²/(t−s); AH23 Def 2.3 has e^(u(t−s)) = e^(−u(s−t)) | agrees |
| `tracyWidomCDF` (def) | 1.2 | k = 0 term: integral over the one-point space of the empty determinant = 1; k = 1: −∫_s^∞ K_Ai(x,x) dx | agrees with the README's first two terms |
| `IsStationaryAiryLineEnsemble` (structure) | 1.2 | P = 0: the pinned `IsDeterminantal` identity with no index gives P(Ω) = 1, so P = 0 fails; m = 0: empty product; index i ↦ A_(i+1) | not vacuous, forces a probability measure |
| `.measure_le` (theorem) | 1.2 headline | m = 1, τ = (t): {A(0,t) ≤ s} = {N({0} × (s,∞)) = 0} by `ae_lt`; windows {0} × (s, R] have compact closure; limit R → ∞ | true as typed |
| `bridgePath` (def) | 2.1 | t = a: x + √(θ(b−a))X(0); t = b: y + √(θ(b−a))X(1); variance θ(t−a)(b−t)/(b−a); θ = 1, [0,1], t = ½: ¼ | agrees |
| `avoidingAcceptance_pos` (theorem) | 2.1 headline | k = 0: event = univ, measure 1; k = 1, f ≡ ⊤, g ≡ −1, x = y = 0: 1 − e^(−2) > 0; g ≡ 0, x = 0: hypothesis `ha` fails (0 < 0), as it must since Z = 0; `g < f` forces f ≠ ⊥, g ≠ ⊤, the README's ranges | true as typed, same generality |
| `IsNegativeDirectedMetric` (def) | 3.1 | e = constant ⊥ fails the diagonal; e(s,t) = (t−s)² for s ≤ t, ⊥ otherwise: passes | agrees |
| `dirichletMetric` (def) | 3.1 | p = q: 0; (0,0)→(1,1): −1; (0,1)→(5,½): ⊥; (0,0)→(3,0): ⊥ | agrees |
| `isNegativeDirectedMetric_dirichletMetric` | 3.1 | x = z ≠ y: one summand is ⊥; three increasing times: α²/a + β²/b ≥ (α+β)²/(a+b); p=(0,0), q=(1,1), r=(2,2): −2 = −1 − 1; q=(0,1): −4 ≤ −2 | true |
| `pathLength` (def) | 4.3 | s ≥ t: no partition, value ⊤; s < t, n = 0: the single term e(p; q) | agrees for s < t (the only use) |
| `IsGeodesic` (def) | 4.3 | — | agrees |
| `isGeodesic_dirichletMetric_iff` | 4.3 | γ(r) = r² on [0,1]: partition {0, ½, 1} gives −(¼)²/½ − (¾)²/½ = −1.25 < −1, not a geodesic; affine γ: every sum = d(p; q); a discontinuous γ fails at the point off the chord | true in both directions, for arbitrary functions |
| `IsSkorokhodIntegral` (def) | 5.3 | n = 0, F ≡ 1: E[S] = 0; S + Y with Y independent centred: excluded by `Measurable[isonormalSigma W] S` | agrees; n = 0 adds nothing beyond n ≥ 1 |
| `.ae_eq` | 5.3 | `HilbertBasis ℕ ℝ H` forces H ≠ 0, so ξ₀ ~ N(0,1) and P is a probability measure | true |
| `isSkorokhodIntegral_mul` | 5.3 headline | K = ⊥, F ≡ 1: E[W(h)Φ(ξ)] = Σ_(j<n) ⟨h, e_j⟩E[∂_jΦ]; K = span e₀, F = f(ξ₀), h = e₁, n = 2: E[f(ξ₀)ξ₁Φ] = E[f(ξ₀)∂₁Φ]; F = W(h) (not ⊥): value would be W(h)², wrong by 1, excluded by `h ∈ Kᗮ` | true |
| `IsRobinEigenbasis` (def) | 6.1 | L ≤ 0: L² is zero, no `HilbertBasis ℕ`; Neumann cosines on [0, L]: pass; cosines with μ = 1: fail `deriv (φ n) 0 = μ φ n 0` | agrees |
| `robinHeatKernel` (def) | 6.1 | μ = ν = 0, L = 1, t → ∞: 1 | agrees |
| `exists_isRobinEigenbasis` | 6.1 headline | coercivity: q(u,u) + c‖u‖² ≥ ½‖u′‖² + ½‖u‖² for the README's c | true |
| `.tendstoUniformlyOn_robinHeatKernel` | 6.1 headline | negative eigenvalue −c² (μ = ν = c): only finitely many n have λ_n < 0, all inside `range N` for large N; tail ≤ C sup_(λ ≥ Λ) e^(−λt₁/2)(λ + c) uniformly in t ≥ t₁; arbitrary enumeration allowed | true on [t₁, ∞) |
| `.robinHeatKernel_eq` | 6.1 headline | φ ↦ −φ, reordering: same sum | true |
| `.integral_robinHeatKernel_mul` | 6.1 headline | Neumann, leading terms as r, t → ∞: ∫₀^L (1/L)(1/L) dz = 1/L, the leading term of p_(r+t); cross terms vanish by orthonormality | true |
| `.integral_robinHeatKernel_mul_exp` | 6.1 headline | c = 0: mass 1; weak form: ∫u′w′ = ce^(cL)w(L) − cw(0) − c²∫uw, so q(u,w) = −c²⟨u,w⟩ iff μ = ν = c; ν = −c: fails | true |
| `hariyaYorWeight` (def) | 8.3 | u = v = 0: 1; u + v = 0: e^(−v(B₁(L) − B₂(L))); BCY (8) has the same exponents and standard Brownian motions | agrees |
| `integrable_hariyaYorWeight` | 8.3 headline | second Cauchy–Schwarz factor (E e^(−2vX))^(1/2), X ~ N(0, 2L): e^(2v²L); E e^(−2mD(s)) = e^(4m²s); 0 < 2m < 1: A^(2m) ≤ 1 + A, E A = e^L − 1 | true |

Headline theorems of the README (Summary): the Airy one-point law, positivity of acceptance, the
Robin heat kernel (five statements), the Skorokhod integral (uniqueness, product formula,
agreement with the divergence, identification with the Walsh integral), the Dirichlet metric and
its geodesics, integrability of the Hariya–Yor weight. All are stated except the agreement with
the divergence (no divergence operator at the pins: checked, the pinned
`TauCeti/Probability/Malliavin/` has only `Isonormal`, `Cylinder`, `WickPower`) and the Walsh
identification (needs the noise filtration and the Walsh integral as limits in probability); the
module docstring names both. One-tactic probe: no declaration follows by one tactic or one pinned
lemma, restates a definition or computes a small value; no padding found. All 24 Lean names occur
in the README, and every backticked name of the roadmap's own in the README is declared.

## The adversarial pass (README targets)

| statement | instances tried | values computed | result |
|---|---|---|---|
| Conventions: rates | bridge of rate θ at ½ | θ/4; ℒ = 2^(−1/2)R turns rate 2 into rate 1 | holds |
| Conventions: heat kernels | g₁(0) vs `TauCeti.heatKernel 1 0` | (2π)^(−1/2) ≈ 0.399; pinned definition (4πt)^(−n/2)e^(−‖x‖²/4t) gives 0.282; `heatKernel (t/2)` = g_t | holds |
| Conventions: Robin data | BCY u = v = ½; CS18 A = B = 0 | μ = ν = 0 in both | holds |
| Conventions: KPZ constants | Z = exp(λh/κ) | (κ/2)Z_xx = (λ/κ)Z[(κ/2)h_xx + (λ/2)h_x²]; β = λσ/κ; ACQ: β = −1 | holds |
| 1.1 Borel set, openness | Λ = ℝ sequence L₁⁽ⁿ⁾; Σ infinite | at |t| = n+1: 1/(1+(n+1)²) − 1 < 0; neighbourhoods constrain finitely many curves | holds |
| 1.2 kernel near equal times | t ↓ s | ∫₀^∞ e^(−vδ)(2π√v)^(−1) dv = (4πδ)^(−1/2) | holds |
| 1.2 one-point laws of R₁, ℒ₁ | time t | F₂(s + t²); F₂(√2 s + t²) | holds |
| 1.2 transpose (PS02 (4.8)) | y > y′ and y < y′ | sign(y′−y)∫θ(λ(y−y′))e^(λ(y′−y))Ai Ai equals K with arguments swapped in both cases | holds |
| 1.2 2 × 2 determinant | s ≠ t | K_Ai(x,x)² − (positive)(negative) > 0 | holds |
| 2.1 acceptance, clearance | g ≡ −1; g ≡ 0 | 1 − e^(−2) ≈ 0.865; 0 | holds |
| 2.1 scaling Check | c = √2 | rate θ ↦ c²θ: 1 ↦ 2 | holds |
| 2.1 weak limit | AH23 Def 2.1 | u_j − jε, lower barrier − (n+1)ε, upper unchanged; README matches with f, g exchanged as the Conventions say | holds |
| 2.2 restriction in time | Λ′ ⊂ Λ | tower property; P_avoid depends only on 𝓕′_ext-measurable data | holds |
| 2.2 affine covariance, rate | rate-2 motion | conditional variance at ½: ½ ≠ ¼ | holds |
| 2.2 Brownian motion | Σ = {1} | Cov(X(t), B(r)) = 0 for r ∉ (a, b) | holds |
| 3.1 closure properties | empty family; c = 0 | sup ∅ ≡ −∞, inf ∅ ≡ +∞, not 0 on the diagonal; 0·(+∞) = 0 in `EReal` | holds |
| 3.1 E finer than compact convergence | f_n(r) = max(0, 1 − nr) | nonincreasing nonnegative, so subadditive; sup f_n = 1 on the unit box, 0 on compacts for large n | holds |
| 3.2 recursion, composition, continuity | linear f; three lines | (y − x) max c_i; 2 = 2; f[(0,3) → (0,2)] = 0; bound 2Σ sup|f_i − h_i| | holds |
| 3.2 Brownian Check | two lines | E max(B₁(t), B₂(t)) = √(t/π) | holds |
| 4.1 scale, one-point law | (S_σ)_τ; x = 2, k = 4 | στS(x/(σ²τ²), ·); start −1; S(x,y) + (y−x)² ~ F₂ | holds |
| 4.2 one-point law | scale (t−s)^(1/3) | σT − (y−x)²/σ³ | holds, DDV (1.1) |
| 4.2 skew sign | x = y = t = 0, s = c = 1 | DOV: L(0,0;1,1) + 1 ~ F₂; Dau23's sign gives law F₂(· + 2) | holds; source slip recorded below |
| 4.2 rescalings | d | ε·ε^(−1) = 1; q·q^(−4)/q^(−3) = 1 | holds |
| 4.3 length of the parabola | uniform n-partition | −(4n² − 1)/(3n²) ↓ −4/3 < −1 | holds |
| 4.3 restriction, concatenation | partition through the junction | equalities forced by the reverse triangle inequality | holds |
| 5.1 covariance, M_r | φ = 1_[0,1], ψ = 1_[0,2], r = 1, r′ = 3 | 1; Σ|M₁(I)| mean 2^(n/2)√(2/π), variance 1 − 2/π | holds |
| 5.2 Itô Check | g = M_r([0,1]) | ½(M₁² − 1), mean 0, variance ½ = ∫₀¹ r dr | holds |
| 5.3 Wick square | ‖h‖ = 1 | E[W(h)²F] = E[F] + E[W(h)Σ⟨h,e_j⟩∂_jF] | holds |
| 5.3 divergence Check | no generation | δ(u) + Y satisfies the §5.1 identity and is not σ(W)-measurable | holds |
| 6.1 trace inequality, Bessel | average over y | u(x)² ≤ ‖u‖²/L + 2‖u‖‖u′‖ ≤ (1/L + 1/ε)‖u‖² + ε‖u′‖² | holds |
| 6.1 Neumann, images | L, k | φ₀ = L^(−1/2), φ_k = (2/L)^(1/2)cos(kπx/L), λ_k = (kπ/L)², pinned `mixedEigenvalue_laplacian_intervalDomain_empty` | holds |
| 7.1 δ data | bounded second moments | E Z² ≥ g_(κr)(0)² = (2πκr)^(−1) | holds; AKQ (18) ⇒ (19) read |
| 7.1 Checks | β = 0 | g_(κr)(x − x₀); c; e^(c²κr/2)e^(cx); `gaussWeierstrass Z₀ (r/2)` | holds |
| 7.2 first order in β | ς = δ₀ in the plane | k has logarithmic singularities, in L²(ℝ²) | holds |
| 8.1 bijection, sign changes, shift | (κ, −λ, −σ); −W | same Z and β; β ↦ −β with W ↦ −W | holds |
| 8.1 data condition | h₀ = xN² | E e^(2xN²) = ∞ iff x ≥ ¼ | holds |
| 8.2 reparametrisation | T = 1 | F₁(s) = F_KPZ(1, 0.399e^(s − 1/24)); Jensen mean ≤ T/24 | holds |
| 8.3 drift form, moments | CM densities | product e^(−v(B₁(L) − B₂(L)))e^(−v²L); E𝒲 = e^(u²L) at u + v = 0; 𝒲² = weight of (2u, 2v) | holds, BCY (9) |
| 9.1 β = 0, mean | — | bridge and Brownian motion; product of heat-kernel means | holds, AKQ Lemma 4.2 |
| addition §8.4 | ε = T = 1, δ = 1/16 | 4P(N ≥ 1) ≈ 0.635; positions stay < ε/4 at grid times by induction, < 3ε/4 between; bound (0.1825)^16 > 0 | holds |

## Verified sound

- **Declarations read:** 24 of 24 in `Suggested.lean`, plus the one declaration of the addition.
  No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder, no hypothesis containing a
  conclusion; imports are individual Mathlib and Tau Ceti modules.
- **Targets read:** all 19 sections, every bullet, Check and Example (table above).
- **Checks tested:** the 80 Check bullets of the README and the 2 of the addition were each read against the statements of their section, and every one with a numerical value, a sign or a counterexample was recomputed (tables above); none false, none vacuous. The
  negative controls each separate the intended object from a named wrong one (equal curves,
  touching data, backward pairs with value 0, the empty family, prescribed endpoint values, ν = −c,
  the pathwise square, the missing data condition).
- **Locators verified against the texts:** 100, in all 14 sources. CH14 Definitions 2.1–2.3, Theorem 3.1; AH21
  Definitions 2.6, 2.7; AH23 abstract, Definitions 2.1–2.4, Lemma 2.5, Lemma 21.1 and its use of
  Lemma 4.8; PS02 (4.8)–(4.10); DOV (1), §1 (rate 2, scale), Definitions 1.2, 1.4, 10.1,
  Theorem 1.3, Remark 8.1, Proposition 8.2, Lemma 10.2 items 4–5, Corollary 10.7; DV21 §1.3,
  (1.2), Example 1.6, Definition 1.22; Dau23 (2), (10), (13), Definitions 2.1, 2.11, Lemma 2.2,
  the network graph in §1; DDV §1, (1.1)–(1.3), Definitions 3.1, 3.2, §3 p. 17; QRV §2.1,
  Definitions 1, 8, 10, 34, Remark 9, Proposition 12, Lemma 25, Theorems 4–6, (2)–(4), (12)–(13),
  (18); DQS (2.1), (2.5), Definition 2.1, Propositions 2.5, 2.6(a); AKQ (14), (15), (18), (19),
  Theorem 3.1, Definition 4.1, Lemma 4.2, §5.1, §5.2; ACQ (1.1), (1.4)–(1.6), (1.9)–(1.13),
  Corollary 1.3, Proposition 1.4; BCY §1.4, Definition 1.7 with (8)–(10), Theorem 1.8,
  Definition 4.1 with (100)–(101), the sentence after (101), Conjecture 4.2; CS18 (2.5)–(2.6),
  Definition 2.5, Remark 2.6, Proposition 2.7 with (2.11). Printed page numbers (DOV pp. 3, 5;
  DDV p. 17; AH23 p. 223; Dau23 p. 3) agree with the numbers printed on those pages.
- **Sibling citations checked:** 22 rows above, all found and stating what is used; 5
  comparison-only citations found.
- **Pinned declarations opened:** all 30 Tau Ceti and Mathlib names in the README exist at the
  pins with the stated content, among them `TauCeti.IsDeterminantal` (count form on windows with
  compact closure, fields `measurable`, `measurable_kernel`, `ae_det_nonneg`),
  `TauCeti.standardBrownianBridgeMeasure` (a measure on C([0,1], ℝ), image of `wienerMeasure`),
  `TauCeti.brownianBridgeMeasure` (on a product space, as 2.1 says), `TauCeti.heatKernel`,
  `TauCeti.gaussWeierstrass` (of a measure), `IsCoercive.exists_hilbertBasis_formOperator`
  (eigenvalues > −c, finitely many below each bound, the form identity),
  `TauCeti.PDE.mixedEigenvalue_laplacian_intervalDomain_empty` ((kπ/(b−a))²),
  `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith_of_affineIsometryEquiv` (bounded
  domain required; the slab over the zero space is bounded),
  `…isBrownianReal_sub_mul_min_tilted_mul_eval`, `ContinuousMap.borel_eq_iSup_comap_eval`
  (second countable, locally compact source, regular second countable target).
- **Ownership:** searched main and the open roadmaps by object (line ensembles, Brownian Gibbs,
  directed metrics, last passage, the directed landscape, space-time white noise, Walsh and
  cylindrical integrals, Skorokhod integral, Robin and Neumann heat kernels, mild solutions,
  Hopf–Cole, support of Wiener measure). No second owner; the only overlap is the proof step of
  C01. No declaration shares a fully qualified name with another roadmap. The pinned libraries
  contain none of the targets and no statement of the full support of Wiener measure.
- **The supplier addition:** placed after §8.3 and before the Examples of Layer 8, id 8.4 free and
  mentioned nowhere in the supplier, title and form as §8.1–§8.3, a `*Needs:*` line, no record
  line, no source cited (the route derives the statement from the cited sections), no gap wording.
  Statement general (any probability measure on C(ℝ≥0, ℝ) with Brownian coordinates), not shaped
  by this consumer. Both of its Checks recomputed.
- **Policy:** no pull-request number, process word, machine path or line-number locator in the
  README, the Lean file, the addition or `sources.toml` (14 entries, no local path).

## Not verifiable

- Elaboration of `Suggested.lean` and of `additions/wiener-full-support.lean` appended to the
  supplier's file: this pass runs no Lean. The addition's signature was read against the pinned
  `ProbabilityTheory.IsBrownianReal` only.
- QRV Theorem 3 and the basis-independence clause of QRV Theorem 2 (cited as outside results; the
  statements were not read in full), DQS §2.1 for the natural filtration, and the statement of
  AH23 Lemma 4.8 (only its use in the proof of Lemma 21.1 was read).
- Agreement of arXiv numbering with the journal versions of the 13 published sources: the README
  cites the arXiv versions it names, and those were the texts read.
- The journal data of the References (volumes and years) were not checked.

## Questions for the author

- The Walsh identification is named as not statable. A predicate form of the Walsh integral of
  5.2 on native carriers (`MeasureTheory.Lp`, `MeasureTheory.Filtration`, convergence in measure)
  looks writable; was it left out because the encoding is long, as the docstring suggests? No
  change is asked.

## Source issues

- **Misprint** in Dau2023 at Lemma 2.2, item 4 (printed p. 14): the source says the skew correction is s⁻¹[(x − y)² − (x − y − sc)²]; it should be s⁻¹[(x − y − sc)² − (x − y)²], as in DOV Lemma 10.2 item 4 and as the one-point law requires; affects nothing.
- **Misprint** in BCY2023 at Definition 4.1, the display of the Robin stochastic heat equation: the source says the condition at x = L is on ∂ₓh and equals νZ(t, 0); it should be ∂ₓZ(t, x) at x = L equal to νZ(t, L); affects nothing.
- **Misprint** in AKQ2014 at Definition 4.1, (24), and the display of §5.1: the source says each factor is Z(t_j, x_j; t_(j+1), t_(j+1)); it should be Z(t_j, x_j; t_(j+1), x_(j+1)); affects nothing.

Source independence: 12 passages compared with 9 sources, none shared (longest run in common is the name of an equation, 7 words); largest share QRV2022, 25 of 178 locators; contents compared with QRV2022 (its sections 1–6: Skorokhod integral, Wick-ordered equations, randomized shifts, intersection local time, exponential moments): independent, only 5.3 and 7.2 draw on it and Layers 1–9 follow the two dependency chains 1 → 2, 3 → 4 and 5 → 6 → 7 → 8 → 9.

Research link: the definitions are those in which Dauvergne–Ortmann–Virág (2022), Dauvergne (2025), Das–Dauvergne–Virág (2026), Aggarwal–Huang (2025, 2026), Quastel–Ramírez–Virág (2025), Barraquand–Corwin–Yang (2024) and Alberts–Khanin–Quastel (2014) state their main theorems; README "Downstream consumers" and the sources read.

## For the human reviewers

- **Scope.** The roadmap is a dictionary: every main object is a predicate, and existence and uniqueness of the Airy line ensemble, Airy sheet, directed landscape, mild solutions and polymer are declared outside (README "Scope and ownership"). The stated headlines are elementary consequences of the definitions.
- **Scope.** One source, DV21 (arXiv:2104.08210v4), is cited as a preprint with no journal reference; it is used for directed metrics (3.1), with DDV Definition 3.1 as a published second locator.
- **Scope.** BCY Theorem 1.8 (stationarity of the Hariya–Yor law) is conditional on BCY Conjecture 4.2 for general parameters; the README says so in 8.3 and keeps it outside.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6835874f6a81339ae34516f398efa1dda39cf462", "job": "RT-KPZUniversalityClassDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
