<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35062#issuecomment-7735120044 -->
Red team round 2 pass a (claude) of 80a3448

Verdict: accepted

**Source independence:** 12 passages compared with 8 sources (DDV, DOV, QRV, BCY, AH23, AKQ, ACQ, CS18), none copied, longest shared run ten words (N03); largest share QRV2022, 24 of 164 locators; contents compared with QRV2022 (its sections 1–7: introduction, Skorokhod integral, Wick-ordered equations, randomized shifts, intersection local time, exponential moments, proofs): independent, only 5.3 and 7.2 draw on its sections 2–3, and the layer order is forced by 1 → 2, 3 → 4 and 5 → 6 → 7 → 8 → 9.

**Research link:** the definitions are those in which Corwin–Hammond (2014), Aggarwal–Huang (2025, 2026), Dauvergne–Ortmann–Virág (2022), Dauvergne (2025), Das–Dauvergne–Virág (2026), Quastel–Ramírez–Virág (2025), Barraquand–Corwin–Yang (2024) and Alberts–Khanin–Quastel (2014) state their main theorems; README "Downstream consumers" and the texts read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three format notes, none blocking. No finding (S-numbered) and no small correction was
found in this round. The nine items of the first round are all repaired at this head, and no repair
introduced an error.

## Round 1 items at this head

Both first-round passes accepted with small corrections and format notes only. Each is checked
against the head below.

| first-round item | repaired passage at this head | state |
|---|---|---|
| pass a, C01 (the route of 1.2 re-derived the void series) | 1.2, route, second step: "so the void probability series of DeterminantalPointProcesses §2.4 (a positive semidefinite kernel with continuous, hence locally integrable, diagonal) applies to the one-time process (m = 1) on the bounded window {0} × (s, R]"; Hadamard (§1.1) is now used only for the domination as R → ∞; §2.4 stands in the *Needs:* line of 1.2, the Layer 1 Dependencies and the contract | repaired |
| pass a, C02 and pass b, C03 (three *Needs:* lines) | StochasticCalculus contract: "§1.2 (Wiener space) and §1.3 (filtered Brownian motion): the noise filtration and the Hariya–Yor law (5.1, 8.3)", no 3.2; 5.3: "*Needs:* 5.1, and 5.2 for the Walsh Check"; 9.1: "*Needs:* 7.1, and 2.1 and 5.1 for the Checks"; guide: "except that Checks of Layer 9 borrow the bridge map of Layer 2" | repaired |
| pass a, N01 (docstring "with the sign reversed") | `IsNegativeDirectedMetric`: "A directed metric of negative sign on `X` (DDV Definition 3.1)"; DDV Definition 3.1 defines the negative sign in its second sentence (DDV2024 line 720) | repaired |
| pass a, N02 (noise carrier of 7.2) | 7.2: "a space-time white noise on ℝ × ℝ (5.1 with D = ℝ; no filtration is involved, and only its values on functions vanishing outside (0, T] × ℝ enter)" | repaired |
| pass b, C01 ("Airy point process" of RandomMatrices) | 1.2, first Check: "have the joint count laws of the Airy kernel (RandomMatrices §§8.3–8.4)"; the same wording in "How it sits", "Cited, not redefined", "Downstream consumers" and the contract; RandomMatrices §8.3 defines joint count laws of an accepted kernel and K_Ai is one (continuous, Hermitian, positive semidefinite, a contraction) | repaired |
| pass b, C02 (DOV Corollary 10.7 is a bound) | 4.2: "that L_ε → d uniformly on bounded sets as ε → 0 (DDV §1, after (1.2); it follows from the bound of DOV Corollary 10.7)"; DDV2024 lines 54–56 say exactly this | repaired |
| pass b, N01 (`gaussianPDFReal` argument) | Conventions: "`ProbabilityTheory.gaussianPDFReal 0 t.toNNReal x`" | repaired |
| pass b, N02 (wording of 3.1) | 3.1 now opens "Let X be a set. A function e : X × X → (−∞, +∞] that vanishes on the diagonal …"; the longest run shared with DDV Definition 3.1 is the name "directed metric of positive sign on" | repaired |
| pass b, N03 (extra Check for the addition) | the supplier unit's third Check: the bridge law gives the tube around the zero path positive measure and {X(1) > 0} measure 0; recomputed: sup\|ω\| < ε/2 gives \|ω(t) − tω(1)\| < ε/2 + ε/2 | repaired |

New errors from the repairs: none. The repaired route of 1.2 was recomputed (R ≤ s: empty window,
both sides 1; k-th term ≤ T^k/k! with T = ∫_s^∞ K_Ai(x, x) dx < ∞; the events {N(s, R] = 0}
decrease to {N(s, ∞) = 0}).

## N01 — 2.1 and the Layer 2 Dependencies list all of StochasticCalculus Layer 8, of which 2.1 uses only §8.4

The *Needs:* line of 2.1 (line 268) reads "StochasticCalculus §1.4, §6.2, Layer 8 and §8.4", and the
Layer 2 Dependencies (line 353) "Layer 8 (Cameron–Martin)". Nothing in 2.1 or 2.2 uses a
Cameron–Martin statement: positivity of the acceptance probability uses the full support (§8.4)
and the bridge map (§1.4), the Check uses reflection (§6.2). The contract agrees: it gives Layer 8
to "the drift form of the Hariya–Yor law (8.3)" only. Would "§1.4, §6.2 and §8.4" do in both places?

## N02 — Two orders of the space-time coordinates are in use, and 7.2 uses both in one sentence

The Conventions say a point of space-time is (x, s), space first; 5.1 takes the noise on ℝ × D
"time first"; 7.2 (lines 981–984) then writes "vanishing outside (0, T] × ℝ" (time first) and "a
random function of (y, s)" (space first) for the same noise. Nothing stated is wrong, since 5.1
says which factor is time. A clause in the Conventions bullet "Space-time" ("domains of a noise are
written time first, ℝ × D") would save a reader the comparison.

## N03 — The second condition of 4.1 opens with a ten-word run of DOV Definition 1.2

"S can be coupled with a parabolic Airy line ensemble", then "so that S(0, ·) =", stand in the same
order in 4.1 (line 484) and in DOV Definition 1.2(ii) (DOV2022 line 91). The content is forced
(a definition, its formula and its quantifiers) and the run is under a dozen words, so this is not
copying; it is the longest shared run found. If wanted: "There is a coupling of S with a parabolic
Airy line ensemble R (1.2) in which S(0, ·) = R₁ and, for every …".

## Dependency check

    depcheck: 31 roadmaps, 121 edges, 0 problem(s)

No UPWARD or CYCLE line. Suppliers named: StochasticCalculus, WienerChaosAndMalliavinCalculus,
DeterminantalPointProcesses, SpatialPointProcessFoundations, SpecialFunctionsAiry, RandomMatrices,
all on main. Comparison-only mentions (GeneralEllipticBoundaryProblems §5.2,
HamiltonJacobiAndConservationLaws §6.3, LorentzianGeometry §6.1,
GaussianMarkovRandomFieldsAndTheSPDELink, HeatEquationOnTheLineAndWidder, DysonBrownianMotion) are
on main and none is in the list of roadmaps never to be cited.

## Supplier citations

Every cited section was opened on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpecialFunctionsAiry §1.1 | yes | yes | Ai |
| 1.2 | SpecialFunctionsAiry §3.4 | yes ("Oscillatory and rotated expansions") | yes | boundedness of Ai on (−∞, 0] |
| 1.2 | SpecialFunctionsAiry §3.6 | yes ("Consequences on the real line") | yes | 0 < Ai(x) ≤ Ai(0)e^(−(2/3)x^(3/2)) for x ≥ 0 |
| 1.2 | SpecialFunctionsAiry §8.5 | yes | yes | K_Ai = ∫₀^∞ Ai(x+t)Ai(y+t) dt, absolutely convergent, with exponential bounds |
| 1.2 | DeterminantalPointProcesses §1.1 | yes | yes | Hadamard |
| 1.2 | DeterminantalPointProcesses §2.1 | yes | yes | `IsDeterminantal P N K μ` in count form; the pinned structure has the four fields the README describes |
| 1.2 | DeterminantalPointProcesses §2.4 | yes | yes | `void_probability_eq_tsum`: a.e. positive semidefinite kernel, locally integrable diagonal, bounded window |
| 1.2 | SpatialPointProcessFoundations §1.1 | yes | yes | point measures and counts |
| 1.2 | RandomMatrices §8.4 | yes | yes | F₂ = det(I − K_Ai) on L²(s, ∞); ∫_s^∞ K_Ai(x, x) dx < ∞ is its first Check; that roadmap's Lean also writes F₂ as the series on (s, ∞) |
| 1.2 (Check) | RandomMatrices §8.3 | yes | yes | joint count laws of accepted kernels |
| 2.1 | StochasticCalculus §1.4 | yes | yes | bridge law and covariance min(s, t) − st/T |
| 2.1 | StochasticCalculus §6.2 | yes | yes | `brownian_reflection`, P(∃ s ≤ t, B_s ≥ a) = 2P(B_t ≥ a) |
| 2.1 | StochasticCalculus Layer 8 | yes | not used by 2.1 | N01 |
| 2.1 | StochasticCalculus §8.4 | the package's addition | yes | reviewed below |
| 5.1 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes | isonormal processes, existence |
| 5.1 | StochasticCalculus §1.1, §1.3 | yes | yes | continuous modification; filtered Brownian motion |
| 5.2 | StochasticCalculus §§3.1–3.2 | yes | yes | predictable measure, elementary integrands with bounded 𝓕_(sᵢ)-measurable heights, isometry |
| 5.3 | WienerChaosAndMalliavinCalculus §§4.1–4.3 | yes | yes | integration by parts E⟪DF, h⟫ = E[F W(h)], its extension to 𝔻¹,², the chain rule for C¹ φ with bounded derivative |
| 5.3 | WienerChaosAndMalliavinCalculus §5.1 | yes | yes | `IsDivergence`; uniqueness only under `gaussianL2 W P = ⊤`, as the Check says |
| 8.3 | StochasticCalculus §1.2, Layer 8 | yes | yes | Wiener space; Cameron–Martin density exp(∫h′ dB − ½∫h′²) |
| 9.1 | StochasticCalculus §1.4 | yes | yes | bridge law |

Mentions with no citation that carry a dependency: none found.

## The supplier addition (StochasticCalculus §8.4, full support of Wiener measure)

- Not stated already: no statement on the support of Wiener measure in StochasticCalculus on
  main, in the other roadmaps on main, or in the pinned Tau Ceti (the only `IsOpenPosMeasure`
  instances there are for finite-dimensional Gaussians).
- Placement and form: Layer 8 on main ends with `### 8.3 constructive proof dictionary`; the unit
  is `### 8.4 …`, same heading level, "Prove `…`" as the layer's units open. No bare "§8.4" occurs
  in that README. It belongs to that layer: its route ends with the Cameron–Martin density.
- Statement and route, recomputed: reflection gives P(sup over [0, δ] of |B| ≥ ε/4) ≤
  4P(B_δ ≥ ε/4); the sign choice keeps the grid values in (−ε/2, ε/2) (from p ∈ [0, ε/2) a
  nonpositive increment of size < ε/4 lands in (−ε/4, ε/2)) and the path within 3ε/4; the product
  bound has ⌈T/δ⌉ factors. Check: δ = 1/16 gives P(N ≥ 1) = 0.1587, 4 · 0.1587 = 0.635,
  (½ · 0.365)^16 > 0. Tubes around polygonal paths: the shift by a Cameron–Martin path has a
  positive density (§8.2), and a compact-open neighbourhood of a based path contains a tube of
  radius ε around a polygonal path within ε.
- Generality: any probability measure on C(ℝ≥0, ℝ) whose coordinate process is
  `IsBrownianReal`, not shaped by this consumer. No record line, no gap wording, no source line
  (it derives from §§1.2, 1.4, 6.1, 6.2, 8.2, 8.3, each of which exists and states what is used).
- Lean: one `theorem`, fully qualified in the supplier's namespace, no new command; hypotheses
  `IsOpen U`, `ω ∈ U`, `ω 0 = 0`; the negative control {ω(0) > 1} shows `ω 0 = 0` is needed.

## Suggested.lean: declarations, context and values

24 declarations, one `section` with variables (`Skorokhod`: Ω, H, `MeasurableSpace Ω`,
`NormedAddCommGroup H`, `InnerProductSpace ℝ H`). I ran no Lean in this pass; I compared the
recorded elaborated type of each declaration with the file and the README: no binder is lost, and
the three `Skorokhod` declarations keep all three instances.

| declaration | README | instances tried and values | result |
|---|---|---|---|
| `extendedAiryKernel` | 1.2 | s = t: first branch, ∫₀^∞ Ai(x+u)Ai(y+u) = K_Ai; s < t: −∫_(−∞)^0 e^(u(t−s))…, bounded by C²/(t − s); s > t at x = y positive, transposed entry negative | as README |
| `tracyWidomCDF` | 1.2 | k = 0 term: integral over the one-point space of the empty determinant = 1; k = 1: −∫_s^∞ K_Ai(x, x); terms ≤ T^k/k!, summable | F₂, a real body |
| `IsStationaryAiryLineEnsemble` | 1.2 | P = 0: excluded, the n = 0 moment identity of `TauCeti.IsDeterminantal` forces P(Ω) = 1 (`isProbabilityMeasure`), and m = 0 is allowed; transposed kernel: same determinants | as README |
| `IsStationaryAiryLineEnsemble.measure_le` | 1.2 | route at m = 1; R ≤ s; s → −∞ (T finite for every s) | true |
| `bridgePath` | 2.1 | t = a: x + √(θ(b−a))X(0); variance θ(t−a)(b−t)/(b−a); t outside [a, b]: clamped, never read | as README |
| `avoidingAcceptance_pos` | 2.1 | k = 0: set is everything, measure 1; k = 1, f ≡ ⊤, g ≡ ⊥: 1; g ≡ −1, x = y = 0: 1 − e^(−2) = 0.865; x = g(a): excluded by `ha` (then Z = 0); f, g real unbounded-in-ℝ̄: f bounded below and g above on [a, b] by compactness, so real barriers G = max(g, −M) < F = min(f, M) and k interpolating paths exist; a δ-neighbourhood of them in C(I, ℝ)^k lies in the set, paths off the support included | true |
| `IsNegativeDirectedMetric` | 3.1 | e ≡ ⊥ fails e(x, x) = 0; e = 0 passes; ⊤ excluded, so no ⊤ + ⊥ | as README |
| `dirichletMetric` | 3.1 | (0,0)→(2,2): −2; (0,0)→(0,1)→(2,2): 0 + (−4); (0,1)→(5,½): ⊥ | as README |
| `isNegativeDirectedMetric_dirichletMetric` | 3.1 | p = q, q = r: equality; p = r ≠ q: one of the two terms is ⊥; chain: Cauchy–Schwarz | true |
| `pathLength`, `IsGeodesic` | 4.3 | n = 0 partition (s, t) exists when s < t; parabola: −(4n² − 1)/(3n²) ↓ −4/3 | as README |
| `isGeodesic_dirichletMetric_iff` | 4.3 | affine: every sum is d(p; q); non-affine at r: the three-point sum is strictly smaller; discontinuous γ allowed, as the README says | true in both directions |
| `IsSkorokhodIntegral` | 5.3 | n = 0: E[S] = 0 (implied by n = 1, F constant); S + Y, Y independent of W: excluded by σ(W)-measurability | as README |
| `IsSkorokhodIntegral.ae_eq` | 5.3 | `IsIsonormal` gives Gaussian laws, so P is a probability measure; σ(ξ) = σ(W) mod null sets | true |
| `isSkorokhodIntegral_mul` | 5.3 | K = span e₀, h = e₁, F = f(ξ₀): E[f(ξ₀)ξ₁Φ] = E[f(ξ₀)∂₁Φ]; K = ⊤: h = 0, both sides 0; K = 0: F constant, W(h); F = W(h) (not ⊥): excluded, value would be off by 1 | true |
| `IsRobinEigenbasis` | 6.1 | L ≤ 0: L² is zero, no Hilbert basis indexed by ℕ; Neumann cosines pass; sign flip and reordering pass | as README |
| `robinHeatKernel` | 6.1 | absolutely convergent for t > 0 on [0, L]² | as README |
| `exists_isRobinEigenbasis` | 6.1 | coercivity constant recomputed; μ = ν = c: eigenvalue −c² < 0 allowed | true |
| `….tendstoUniformlyOn_robinHeatKernel` | 6.1 | tail ≤ C sup over λ ≥ Λ of e^(−λt₁/2)(λ + c); any enumeration, since finitely many λ_n < Λ | true |
| `….robinHeatKernel_eq` | 6.1 | φ ↦ −φ, reordering | true |
| `….integral_robinHeatKernel_mul` | 6.1 | term by term from orthonormality | true |
| `….integral_robinHeatKernel_mul_exp` | 6.1 | c = 0: mass 1; ν = −c: e^(cx) fails the condition at L | true |
| `hariyaYorWeight` | 8.3 | u = v = 0: 1; u + v = 0: e^(u(B₁(L) − B₂(L))), mean e^(u²L) | as README |
| `integrable_hariyaYorWeight` | 8.3 | E e^(−2v(B₁−B₂)(L)) = e^(4v²L); E e^(−2m(B₁−B₂)(s)) = e^(4m²s); 0 < 2m < 1: A^(2m) ≤ 1 + A, E A = e^L − 1 | true |

Headline theorems of the README (Summary): the Airy one-point law, positivity for avoiding
bridges, the Robin heat kernel (existence, convergence, independence, Chapman–Kolmogorov,
exponential eigenfunction), the Skorokhod integral (uniqueness, product value, agreement with the
divergence, agreement with the Walsh integral), the Dirichlet metric and its geodesics, the
Hariya–Yor weight. All statable ones are stated; the two that are not (the divergence, the Walsh
identification) are named in the module docstring with the missing carrier, and I confirmed that
the pinned Tau Ceti has no divergence operator (its Malliavin folder holds the isonormal process,
cylinder functionals and Wick powers only) and no space-time integral. Padding: none found by the
one-tactic probe; `isNegativeDirectedMetric_dirichletMetric` needs the Cauchy–Schwarz step and is a
Summary headline.

## The adversarial pass (README targets)

| statement | instances tried | values on each side | result |
|---|---|---|---|
| Conventions, ensembles | t = 0; scaling | R₁(0) = A₁(0) ~ F₂; P(ℒ₁(t) ≤ s) = F₂(√2 s + t²) | holds |
| Conventions, heat kernels | t = 1, x = 0 | g₁(0) = 0.399; `TauCeti.heatKernel 1 0` = (4π)^(−1/2) = 0.282; g_t = heatKernel(t/2) from the pinned formula | holds |
| Conventions, KPZ constants | ∂_t of exp(λh/κ) | (λ/2)Z h_xx + (λ²/(2κ))Z h_x² on both sides, β = λσ/κ; ACQ: λ = −1 gives β = −1 | holds |
| 1.1 Checks | L₁⁽ⁿ⁾ at \|t\| = n + 1 | 1/(1 + (n+1)²) − 1 < 0; Σ infinite: neighbourhood constrains finitely many curves | holds |
| 1.2 kernel near equal times | t ↓ s | ∫₀^∞ e^(−vδ)(2π√v)^(−1) dv = (4πδ)^(−1/2) | holds |
| 1.2 Checks | 2 × 2 determinant; left tail | K_Ai(x,x)² − (positive)(negative) > 0; K_Ai(x,x) ~ √(−x)/π | holds |
| 2.1 weakly ordered data | touching data | xᵢ − iε strictly decreasing; x_k − kε > g(a) − (k+1)ε; x₁ − ε < f(a); agrees with AH23 Definition 2.1 (their f is the lower barrier) | holds |
| 2.1 Checks | scaling by c; flat barrier | rate c²θ; e^(−2m²) at m = 1 | holds |
| 2.2 restriction, scaling | Λ′ ⊂ Λ; cL + φ | tower property, the right side is measurable for the smaller σ-algebra; rate c²θ | holds |
| 2.2 Checks | Σ = {1}; rate 2 | Cov(X(t), B(r)) = 0 for r ∉ (a, b); conditional variance ½ ≠ ¼ | holds |
| 3.1 extension, closure | non-increasing pair; empty family; c = 0 | ⊥ + finite = ⊥; sup ∅ = ⊥, inf ∅ = ⊤, not 0 on the diagonal; 0 · e = 0 | holds |
| 3.1 Check on E | f_n(r) = max(0, 1 − nr) | subadditive; sup of f_n(t − s) on the bounded box is 1 | holds |
| 3.2 | k = ℓ; linear f; two and three lines; two Brownian lines | f_k(y) − f_k(x); (y − x) max cᵢ; 1 + t₁ maximal 2 at t₁ = 1; 2 with t₂ = t₁ = 0; √(t/π) | holds |
| 3.2 continuity | f, h | \|difference\| ≤ 2 Σ sup\|fᵢ − hᵢ\| | holds |
| 4.1 one-point law, scale | c = −x; σ, τ | S(x, y) ~ R₁(y − x); στ S(x/(σ²τ²), ·) both ways; start point −√(4/4) = −1 | holds |
| 4.2 one-point law | scale (t − s)^(1/3) | σT − (y − x)²/σ³ | holds |
| 4.2 rescalings, skew | d under both; x = y = t = 0, s = c = 1 | d fixed; T − 1 + 1 = T with DOV's sign, T − 2 with Dau23's | holds |
| 4.3 | concatenation; e = t − s | partitions through q's time; every path a geodesic | holds |
| 5.1 Checks | covariance; dyadic sums | min(1, 3) · 1 = 1; mean 2^(n/2)√(2/π), variance 1 − 2/π | holds |
| 5.2 Check | g = M_r([0, 1]) | ½(M₁² − 1), variance ½ = ∫₀¹ r dr | holds |
| 5.3 Checks | Wick square; divergence | E[W(h)²F] = E[F] + E[W(h)Σ⟨h, eⱼ⟩∂ⱼF]; E[δ(u)F] = E Σ⟨u, eⱼ⟩∂ⱼF | holds |
| 6.1 form, trace, coercivity | integration by parts; ε | q = ∫u′w′ + μu(0)w(0) − νu(L)w(L); \|u(x)\|² ≤ (1/L + 1/ε)‖u‖² + ε‖u′‖²; q + c ≥ ½‖·‖²_(H¹) | holds |
| 6.1 Checks | u = e^(cx) | q(u, w) = −c²⟨u, w⟩ + (μ − c)w(0) + (c − ν)e^(cL)w(L) | holds |
| 7.1 second-moment classes | δ_x on the line | ∫₀^r (4πκ(r − s))^(−1/2) ds < ∞, so E Z(r, x) = g_(κr)(0) and E Z² ≥ (2πκr)^(−1); AKQ (18) as stated there | holds |
| 7.2 | planar kernel; order β | (2πt√α)^(−1); k has logarithmic singularities at y = x and y = 0, in L¹ ∩ L² of the plane | holds |
| 8.1 | sign flips; σ = 0; data condition | same Z and β for (−h, −λ, −σ); h = cx + c²t/2; E e^(2xN²) = ∞ for x ≥ ¼, conditional Jensen and Fatou | holds |
| 8.1 CS18 ranges | A, B ≥ 0 | μ = u − ½ = A, ν = ½ − v = −B, so u, v ≥ ½ | holds |
| 8.2 | T = 1 | F_T(s) = F_KPZ(T, p(T, 0)e^(s − T/24)); ACQ Corollary 1.3 has F_T(T^(1/3)s) | holds |
| 8.3 drift form, moments | Cameron–Martin; p > 0 | constants differ by e^(v²L); E e^(2pB₁(x)) = e^(2p²x); 𝒲² is the weight of (2u, 2v) | holds |
| 9.1 | β = 0; mean | bridge densities; product of heat-kernel means over disjoint slabs | holds |

## Verified sound

- README: all 1401 lines read; 19 sections; the formulas and Checks recomputed as in the two
  tables above. Section count "nineteen" in the scope paragraph: correct.
- `Suggested.lean`: 24 declarations read; no `set_option`, no `lemma`, no sorry'd data, no `True`,
  no `#eval`; imports are individual Mathlib and Tau Ceti modules.
- Pinned declarations: 35 names opened at the pins (7 Mathlib, 28 Tau Ceti), all present with the
  namespaces the README writes, among them `TauCeti.IsDeterminantal` (its four fields),
  `TauCeti.isonormalSigma`, `TauCeti.gaussianL2`, `TauCeti.cylinderGrad`,
  `TauCeti.standardBrownianBridgeMeasure` (on `C(unitInterval, ℝ)`), `TauCeti.brownianBridgeMeasure`
  (on a product space, as 2.1 says), `TauCeti.wienerMeasure`, `TauCeti.heatKernel`,
  `IsCoercive.exists_hilbertBasis_formOperator` (eigenvalues > −c, finitely many below each bound),
  the Rellich–Kondrachov and slab declarations, `TauCeti.BrownianIntegrable.exists_isItoIntegral`,
  and `ContinuousMap.borel_eq_iSup_comap_eval` with the four instance hypotheses 1.1 lists.
- Supplier citations: 21 checked (table above); comparison-only mentions: 6 checked.
- Locators verified in the texts: 66 (ACQ (1.9)–(1.11), (1.13), Corollary 1.3, Proposition 1.4;
  AH23 Definitions 2.1–2.4, Lemma 2.5, Lemma 21.1 with its printed page 223, Lemma 4.8; Dau23
  Lemma 2.2 items 4–5; DOV Definitions 1.2, 1.4, 10.1, Theorem 1.3, Lemma 10.2 items 4–5; DDV
  Definitions 3.1, 3.2, (1.1), (1.2), the sentence after (1.2), §3 printed p. 17; BCY Definitions
  1.7 and 4.1, (8)–(10), (100), Theorem 1.8, the stationarity notion of §1.4; QRV Definitions 1, 8,
  10, 34, Remark 9, Proposition 12, Lemma 25, Theorems 2–6, (2), (18); AKQ (14), (15), (18), (19),
  Theorem 3.1, Definition 4.1, Lemma 4.2, §5.1, §5.2; CS18 Remark 2.6, Proposition 2.7, (2.11);
  DQS (2.1), (2.5), Propositions 2.5 and 2.6; PS02 (4.8)–(4.10), with the transpose computed).
- Checks tested: 83 bullets read (80 in the README, 3 in the addition), each one that carries a
  number or a formula recomputed; none false, none vacuous.
- Ownership: the objects (Airy line ensemble, Brownian Gibbs, directed landscape, last passage,
  space-time white noise, Walsh integral, Robin heat kernel, Hariya–Yor, polymer) were searched by
  object in the roadmaps on main: only DysonBrownianMotion (outside its scope) and
  WienerChaosAndMalliavinCalculus (the L² divergence, cited here) mention any. The 33 open pull
  requests whose files were given are in topology, algebra and geometry; none states these objects.
- Policy: no pull-request number, process word, machine path or gap wording in the README, the
  Lean file or the addition; the manifest has 14 entries, all from an open repository, no local path.

## Not verifiable

- CH14 Definitions 2.1–2.3 and Theorem 3.1 beyond their headings, AH21 Definitions 2.6–2.7, CS18
  Definition 2.5 beyond its last lines, Dau23 (2), (10), (13) and Definition 2.11, DV21 (all five
  locators), DOV Remark 8.1, Proposition 8.2 and Corollary 10.7's statement: not reopened in this
  pass; the first-round passes report them checked.
- The kernel display of AH23 Definition 2.3 is damaged in the recognised text (signs and limits of
  integration are lost); the exponent e^(u(t−s)) and the case split s ≥ t / s < t are legible and
  agree with 1.2.
- Elaboration: not rerun here; the recorded elaborated types of the 24 declarations were compared.

## Source issues

- **Misprint** in Dau2023 at Lemma 2.2, item 4 (printed p. 14): the source says the skew correction is s⁻¹[(x − y)² − (x − y − sc)²]; it should be s⁻¹[(x − y − sc)² − (x − y)²], as in DOV Lemma 10.2 item 4 and as the one-point law requires; affects nothing.
- **Misprint** in BCY2023 at Definition 4.1, the display of the Robin stochastic heat equation: the source says the condition at x = L is on ∂ₓh and equals νZ(t, 0); it should be ∂ₓZ(t, x) at x = L equal to νZ(t, L); affects nothing.
- **Misprint** in AKQ2014 at Definition 4.1, (24), and the display of §5.1 (printed p. 16): the source says each factor is Z(t_j, x_j; t_(j+1), t_(j+1)); it should be Z(t_j, x_j; t_(j+1), x_(j+1)); affects nothing.

Source independence: 12 passages compared with 8 sources (DDV, DOV, QRV, BCY, AH23, AKQ, ACQ, CS18), none copied, longest shared run ten words (N03); largest share QRV2022, 24 of 164 locators; contents compared with QRV2022 (its sections 1–7: introduction, Skorokhod integral, Wick-ordered equations, randomized shifts, intersection local time, exponential moments, proofs): independent, only 5.3 and 7.2 draw on its sections 2–3, and the layer order is forced by 1 → 2, 3 → 4 and 5 → 6 → 7 → 8 → 9.

Research link: the definitions are those in which Corwin–Hammond (2014), Aggarwal–Huang (2025, 2026), Dauvergne–Ortmann–Virág (2022), Dauvergne (2025), Das–Dauvergne–Virág (2026), Quastel–Ramírez–Virág (2025), Barraquand–Corwin–Yang (2024) and Alberts–Khanin–Quastel (2014) state their main theorems; README "Downstream consumers" and the texts read.

## For the human reviewers

- **Scope.** By its Summary (README lines 12–14) every existence and uniqueness theorem of the field is outside; the headlines are consequences of the definitions. Whether a roadmap of definitions is wanted is yours to decide.
- **Scope.** DV21 (arXiv:2104.08210v4) is cited as a preprint with no journal reference; it is used for directed metrics (3.1), where DDV Definition 3.1 is a published second locator.
- **Scope.** BCY Theorem 1.8 (stationarity of the Hariya–Yor law) is conditional on BCY Conjecture 4.2 for general parameters; 8.3 says so and keeps it outside.
- **Not tested.** The texts of AH2021 and AH2023 were recognised by OCR; the kernel display of AH23 Definition 2.3 was compared only in part.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "80a34487926f31dea878c3d812a53d32d9392833", "job": "RT-KPZUniversalityClassDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
