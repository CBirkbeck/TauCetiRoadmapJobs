<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34902#issuecomment-7728806378 -->
Review (claude) of 31d1ce5

Verdict: accepted

**Source independence:** 24 passages compared with 12 sources, none shared beyond what a definition forces (longest common run 14 words, DDV2024 line 718); largest share QRV2022 and BCY2023, 18 each of 127 source citations in the layers; contents compared with QRV2022 and BCY2023: independent.

**Research link:** The sections are the vocabulary in which Dauvergne 2025 (geodesic networks), Das–Dauvergne–Virág 2026 (large deviations), Aggarwal–Huang 2025 and 2026 (Airy line ensemble), Quastel–Ramírez–Virág 2025 and Barraquand–Corwin–Yang 2024 state their main theorems; rests on the README's Downstream consumers and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the previous review (uniqueness of mild solutions attributed beyond the second-moment class the sources prove it in) and its five other remarks are repaired, and the repaired passages, the fifteen sampled targets, the supplier sections and the pinned declarations all check out. No statement was found false or unsupported. There are three small corrections and one format note, none blocking; the next stage applies them.

## Repairs of the previous review

| previous remark | state | repaired passage |
|---|---|---|
| F01, uniqueness only in a second-moment class | repaired | 7.1, paragraph *Second-moment classes*: "the sources prove uniqueness only among solutions with a second-moment bound. For continuous data on [0, L] the class is sup over r ≤ T and x of E Z(r, x)² < ∞ … From δ_x on the line no solution has bounded second moments … There the class is the heat-kernel-weighted second-moment bound AKQ (19)". 8.1, *Stationarity*: "every Hopf–Cole solution h … with Z = e^h in the second-moment class of 7.1", for laws ρ with "sup over x of E e^(p h₀(x)) < ∞ for every p > 0". 8.2: "all narrow-wedge solutions in the second-moment class of AKQ (19)". 9.1 and Scope qualified likewise. |
| C01, empty API bullet of 8.1 | repaired | 8.1, *Recentring*: "h − h₀(0) is a solution from h₀ − h₀(0), and recentring removes the constant", with the bullet on h + (κ/λ) log c extended to "a positive random variable c measurable at time t₀" |
| C02, law on C([0, L]) against a field | repaired | 8.1: "the finite-dimensional laws of x ↦ h(t, x) − h(t, 0) are those of ρ" |
| C03, three works without a manifest entry | repaired | 8.1: "Mueller's positivity as AKQ Theorem 3.1(iv) records it"; the References no longer list Walsh, Hariya–Yor or Mueller, and 5.2 and 8.3 attribute through DQS §2 and BCY Definition 1.7 |
| C04, bullet of 4.1 true by definition | repaired | the bullet is gone; 4.1 keeps the scale law and the one-point law |
| N01, hand-off phrase | repaired | contract: "§8.4 (*full support of Wiener measure*), the last section of Layer 8" |

The author's repair of F01 differs from the one suggested, and rightly: the bounded class suggested for all data is empty from δ data (computed below), so the line uses AKQ's weighted class, and the stationarity notion gained the data condition without which it would hold vacuously.

## C01 — The parenthesis of 4.1 cites Dau23 Definition 2.11 and DV21 Definition 1.22 for a definition those two give in another form

A reader who opens either locator to compare the two conditions finds a limit formula instead. Conditions 1 and 2 of 4.1 are DOV Definition 1.2 (DOV2022 lines 89–98). Dau23 Definition 2.11 (Dau2023 lines 641–661) and DV21 Definition 1.22 (DV2021 line 704) define the sheet from a parabolic Airy line ensemble by a limit of last passage differences, with the reflected ensemble for negative x, and extend by continuity; that this agrees with the two-condition form is a theorem. The next sentence of 4.1 already says so for Dau23. Smallest change: keep "(DOV Definition 1.2)" at the definition and move the other two to the sentence on the constructions that stay outside.

## C02 — Headline 6 of the Summary omits the hypothesis under which the comparison with the divergence is stated in 5.3

The Summary says the L¹ Skorokhod integral "agrees with the Malliavin divergence on its domain". The Check of 5.3 that states this assumes `TauCeti.gaussianL2 W P = ⊤`, and it has to: WienerChaosAndMalliavinCalculus §5.1 gives uniqueness of the divergence only "when `W` generates the σ-algebra", while 5.3 asks S to be σ(W)-measurable. On a larger probability space δ(u) + Y, with Y centred, square integrable and orthogonal to the functionals of W, is again a divergence of u and is not the Skorokhod integral. Add "when the noise generates the σ-algebra" to the headline.

## C03 — The uniqueness class on the line is named by a locator and never written

7.1 says "the class is the heat-kernel-weighted second-moment bound AKQ (19)", and 8.2, 9.1 and the Scope refer to "the class of AKQ (19)". AKQ write (19) for κ = 1 and horizon 1 (AKQ2014 lines 384–394), and 7.1 works with general κ and T, so a reader cannot tell which condition is meant without redoing the scaling. The sufficient bound E Z(r, y)² ≤ C g_(κr)(y − x)² is written and is what the later sections use. Either write the weighted condition once with κ and T, or define the class on the line by that sufficient bound and cite AKQ (18)–(19) for uniqueness within it; both readings contain the field AKQ construct, so no statement changes.

## N01 — Three library names appear without their namespace

`ae_det_nonneg` (1.2 and the Tau Ceti contract) is the field `TauCeti.IsDeterminantal.ae_det_nonneg`; `heatKernel` and `gaussWeierstrass` in the Conventions are `TauCeti.heatKernel` and `TauCeti.gaussWeierstrass`, written in full a line earlier.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.1 bounded class on [0, 1] against CS18 (2.11) | a > 0, X ∈ [0, 1] | e^(−aX) ∈ [e^(−a), 1], so the weighted sup is finite iff sup E Z² is | same class | none |
| 7.1 no bounded moments from δ_x | D = ℝ, bound M | E ∫₀^r ∫ g_(κ(r−s))² Z² ≤ M ∫₀^r (4πκ(r − s))^(−1/2) ds = M √(r/(πκ)); mean g_(κr)(0); E Z² ≥ (2πκr)^(−1) → ∞ | class empty, as stated | none |
| 7.1 AKQ (18) ⇒ (19) | δ data | AKQ2014 line 398 says so; at β = 0, Z = g and C = 1 | consistent | C03 |
| 7.1 Checks | β = 0, μ = ν = c, Z₀ = e^(cy) dy; κ = 1 on ℝ | eigenvalue −c² gives e^(c²κr/2) e^(cx); `TauCeti.heatKernel (r/2) x` = (2πr)^(−1/2) e^(−x²/(2r)) = g_r(x) | hold | none |
| 8.1 data condition needed | h₀ = xN², L > ¼ | E e^(2xN²) = (1 − 4x)^(−1/2) for x < ¼, ∞ for x ≥ ¼; in the class E∫∫p²Z² < ∞, so E[I given 𝓕₀] = 0 and E Z² = E(P_r Z₀)² + β² E I²; already E(P_r Z₀(x))² = ∞ since the kernel charges y > ¼ | no solution in the class | none |
| 8.1 random c | c 𝓕₀-measurable, Ω_n = {c ≤ n} | F = c 1_(Ω_n) bounded, so F·I is the integral of F·g (5.2 with r = 0); 1_(Ω_n) I(cg) = I(1_(Ω_n) c g) | holds on each Ω_n, hence a.s. | none |
| 8.1 recentring | κ = λ = 1, c = e^(−h₀(0)) | datum e^(h₀ − h₀(0)); (h − h₀(0))(t, x) − (h − h₀(0))(t, 0) = h(t, x) − h(t, 0) | as stated | none |
| 8.1 sign bullet | (κ, λ, σ) → (κ, −λ, −σ) with −h | Z = e^((−λ)(−h)/κ) unchanged; β = (−λ)(−σ)/κ unchanged | holds | none |
| 8.1 half shift | σ = 0, μ = ν = c, h₀ = cx | Z = e^(c²t/2) e^(cx), h = cx + c²t/2, slope c = u − ½ | as stated | none |
| 8.2 two forms | log(z/p) + T/24 ≤ s | z ≤ p e^(s − T/24); p(1, 0) = 0.399 | F_T(s) = F_KPZ(T, p e^(s − T/24)) | none |
| 8.3 integrability (headline 5) | D = B₁ − B₂, variance 2s | E e^(−2vD(L)) = e^(4v²L), root e^(2v²L); E e^(−2mD(s)) = e^(4m²s); Jensen L^(2m−1) ∫₀^L e^(4m²s) ds | finite for all u, v | none |
| 8.3 Moments | p > 0, x ≤ L | (E e^(2pB₁(x)))^(1/2) = e^(p²x); 𝒲² = A^(−2(u+v)) e^(−2v(B₁(L) − B₂(L))), the weight of (2u, 2v) | bound e^(p²L)(E𝒲²)^(1/2)/E𝒲 | none |
| 8.3 u + v = 0 against the drift form | v = −u | 𝒲 = e^(uB₁(L)) e^(−uB₂(L)), mean e^(u²L); drift form gives drifts −v = u and v = −u | agree | none |
| 8.3 Check E[A] | u = 1, v = 0 | E e^(−D(s)) = e^s, E A = e^L − 1, E[1/A] ≥ 1/(e^L − 1) | holds | none |
| 9.1 mean | slabs (s_(i−1), s_i] | each factor is measurable for the noise after s_(i−1) up to s_i (7.1, natural filtration), so the factors are independent; product of g's = g_(t−s)(y − x) × bridge density | holds | none |
| §8.4 route | block of length δ, start in [0, ε/2) | P(sup abs B < ε/4 on the block) ≥ 1 − 4P(B_δ ≥ ε/4); half of it with end increment ≤ 0; next grid value in (−ε/4, ε/2); inside the block abs B < 3ε/4 | tube probability ≥ (½(1 − 4P))^⌈T/δ⌉ > 0 | none |
| 1.1 non-open ordering | L₁⁽ⁿ⁾ at abs t = n + 1 | 1/(1 + (n + 1)²) − 1 < 0 | crosses; converges on compacts | none |
| 1.2 kernel near the diagonal | Ai(−z)² averaged ≈ 1/(2π√z), gap Δ | (2π)^(−1) Γ(½) Δ^(−1/2) = (4πΔ)^(−1/2) | as stated, with sign − | none |
| 1.2 one-point law (headline 1) | ℒ₁(t) ≤ s | A₁(t) ≤ √2 s + t² | F₂(√2 s + t²) | none |
| 1.2 transpose | PS02 (4.8), first time later | sign −1, λ > 0; λ → −λ gives −∫_(−∞)^0 e^(μΔ) Ai Ai, the README's branch s < t | K_PS is the transpose | none |
| 2.1 positivity (headline 2) | k = 1, g ≡ −1, f ≡ +∞ | Z = 1 − e^(−2) ≈ 0.865; variance θ(t − a)(b − t)/(b − a), θ/4 at the midpoint of [0, 1] | positive | none |
| 2.2 one curve | X = B(t) − B(a) − ((t − a)/(b − a))(B(b) − B(a)) | Cov(X(t), B(r)) = 0 for r ≤ a and r ≥ b; rate 2 gives variance ½ ≠ ¼ at the midpoint | property at rate 1 only | none |
| 2.2 restriction in time | Λ′ ⊆ Λ | the right side depends on values in Λ′ outside K × (a, b) only, so the tower property applies | holds | none |
| 3.1 extension | (p; r) not increasing, p ≠ r; p = r, q ≠ p | both pairs finite forces s_p < s_q < s_r or p = q, each excluded; one of (p; q), (q; p) is −∞ | reverse triangle holds | none |
| 3.1 Dirichlet (headline 3) | (0,0), (1,1), (2,2); middle (0,1) | −2 = −1 − 1; 0 − 4 = −4 < −2 | holds | none |
| 3.1 E strictly finer | f_n(r) = max(0, 1 − nr) | nonincreasing, ≥ 0, so subadditive; sup 1 on a bounded set; 0 once t − s ≥ 1/n | holds | none |
| 3.2 two forms | Dau23 (13): π_i = inf{π < i} | t_(i−1) = π_i; t_k = x since π(x) ≤ k; t_(ℓ−1) = y (empty set) | same sum | none |
| 3.2 Checks | f₂ = 2t, f₁ = t; f₂ = t, f₁ = 2t | 1 + t₁, maximum 2 at t₁ = 1; 2 − t₁, maximum 2 at t₁ = 0; E max of two N(0, t) = √(t/π) | hold | none |
| 4.1 scale and one-point law | σ, τ; (x, y) | τσ S(x/(σ²τ²), y/(σ²τ²)); S(x, y) ~ A₁(y − x) − (y − x)² | S_(στ); F₂ after adding (y − x)² | C01 (locator only) |
| 4.2 one-point law | σ = (t − s)^(1/3) | σ(T − (y − x)²/σ⁴) = σT − (y − x)²/(t − s) | DDV (1.1) | none |
| 4.2 skew sign | x = y = t = 0, s = c = 1 | DOV: L(0,0;1,1) + 1 ~ T; Dau23: L(0,0;1,1) − 1 ~ T − 2 | DOV right, Dau23 misprint | none |
| 4.2 rescalings | Dirichlet metric | ε · ε^(−1) = 1; q · q^(−4)/q^(−3) = 1 | fixed | none |
| 4.3 parabola | n uniform pieces | −Σ(2i − 1)²/n³ = −(4n² − 1)/(3n²) ↓ −4/3 < −1 | not a geodesic | none |
| 5.1 dyadic variation | 2ⁿ intervals, each N(0, 2^(−n)) | mean 2^(n/2)√(2/π), variance 1 − 2/π | unbounded | none |
| 5.2 self-integral | g = M_r([0, 1]) | ½(M₁² − 1), variance ¼ · 2 = ½ = ∫₀¹ r dr | isometry holds | none |
| 5.3 Wick square (headline 6) | G = W(h)h, ‖h‖ = 1 | E[W(h)·W(h)F] = E F + E[W(h) Σ⟨h, e_j⟩∂_jF] | S = W(h)² − 1 | none |
| 5.3 against the divergence | larger probability space | δ(u) + Y is a divergence, not σ(W)-measurable | hypothesis needed; the Check has it, the Summary does not | C02 |
| 6.1 weak form (headline 4) | u′(0) = μu(0), u′(L) = νu(L) | −∫u″w = ∫u′w′ − νu(L)w(L) + μu(0)w(0) | sign convention right | none |
| 6.1 trace and coercivity | (abs μ + abs ν)ε ≤ ½ | u(x)² ≤ ‖u‖²/L + 2‖u‖‖u′‖ ≤ (1/L + 1/ε)‖u‖² + ε‖u′‖²; q + c‖u‖² ≥ ½‖u′‖² + ½‖u‖² | holds | none |
| 6.1 convergence | λ_n ≥ Λ ≥ 0, t ≥ t₁ | Σ φ_n(x)²/(λ_n + c) ≤ C; tail ≤ C sup over λ ≥ Λ of e^(−λt₁/2)(λ + c) → 0 | uniform | none |
| 7.2 kernel | ∫ q_t | (2πt√α)^(−1) √(2παt) √(2πt) = 1 | normalised | none |
| Conventions, conditioning | event of measure 0 | (μ s)⁻¹ • μ.restrict s = ∞ • 0 = 0 | zero measure | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.3 | StochasticCalculus §1.2 | yes, on main ("1.2 Wiener space") | yes | Wiener measure on C(ℝ≥0, ℝ) |
| 8.3 | StochasticCalculus Layer 8 | yes, on main | yes | Cameron–Martin equivalence and density on finite horizons |
| 9.1 | StochasticCalculus §1.4 | yes, on main ("1.4 transformations") | yes | bridge law and covariance min(s, t) − st/T |
| contract of §8.4 | StochasticCalculus §6.1 | yes, on main ("6.1 restart") | yes | independence of increments after deterministic times |
| contract of §8.4 | StochasticCalculus §6.2 | yes, on main | yes | `P(∃ s ≤ t, B_s ≥ a) = 2P(B_t ≥ a)` |
| contract of §8.4 | StochasticCalculus Layer 8 | yes, on main | yes | density for Cameron–Martin shifts |
| 2.1, contract | StochasticCalculus §8.4 | not on main: the unit this design plans for the end of Layer 8 | statement and route are in the contract | Layer 8 ends at 8.3; the supplier's text names no 8.4; the statement is found neither in the supplier, nor in another roadmap, nor at the pins |

The changed 7.1, 8.1 and 8.2 cite no other roadmap. The unchanged citations were resolved again on main: StochasticCalculus §1.1, §1.3, §§3.1–3.2; WienerChaosAndMalliavinCalculus §1.1, §§4.1–4.3, §5.1; DeterminantalPointProcesses §1.1, §2.1 (with its scope note excluding non-Hermitian kernels from the Hermitian theory); SpatialPointProcessFoundations §1.1; SpecialFunctionsAiry §1.1, §3.4, §3.6, §8.5; RandomMatrices §8.4 (F₂ and the trace bound are in its text and Checks). The comparison roadmaps GeneralEllipticBoundaryProblems §5.2, HamiltonJacobiAndConservationLaws §6.3, LorentzianGeometry §6.1, GaussianMarkovRandomFieldsAndTheSPDELink, HeatEquationOnTheLineAndWidder and DysonBrownianMotion are on main with those sections.

## Duplication and overlap

Searched by object on main and at the heads of the open roadmap pull requests: directed landscape, Airy sheet, Brownian Gibbs, Airy line ensemble (only DysonBrownianMotion, which names it as outside its scope), last passage, directed metric, Robin heat kernel, space-time white noise, Walsh integral, Skorokhod integral (WienerChaosAndMalliavinCalculus owns the L² divergence and lists the anticipating integral as outside), stochastic heat equation, Hopf–Cole, Hariya–Yor, continuum directed polymer, full support and small-ball probabilities of Wiener measure (one mention, as motivation, in BayesianInverseProblemsAndGaussianPriors). No second owner. No board package on these subjects is listed. The planned unit on the support of Wiener measure goes to StochasticCalculus, a roadmap on main under `TauCetiRoadmap/`, at the end of its Layer 8, whose subject it is.

Overlap check: read WienerChaosAndMalliavinCalculus, DysonBrownianMotion, MalliavinSteinAndFourthMoment (and StochasticCalculus as supplier); nothing shared.

Dependency check output:

    candidate: KPZUniversalityClassDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
    depcheck: 29 roadmaps, 119 edges, 0 problem(s)

No maintainer note was left for this roadmap.

## Copyright and sources

Wording was compared at every locator verified below and in the prose of 1.1, 2.2, 3.1, 4.2, 5.3, 7.1, 7.2, 8.1 and 9.1. The closest passages are definitions whose content fixes the words (3.1 against DDV Definition 3.1, 14 words; 7.2 against QRV Definition 1, 9 words); no proof plan or remark follows a source. The layers do not follow a source's contents: QRV's order (Skorokhod integral, planar equation, one-dimensional equation) is cut across by the Walsh integral, the heat kernels and 7.1, and BCY's sections 1–4 (last passage, log-gamma, open KPZ) have no counterpart in the order of Layers 6–8. The order is forced within each strand (1 → 2; 1, 3 → 4; 5, 6 → 7 → 8, 9) by the *Needs* lines and free between strands. No table, figure or list is taken over.

Source independence: 24 passages compared with 12 sources, none shared beyond what a definition forces (longest common run 14 words, DDV2024 line 718); largest share QRV2022 and BCY2023, 18 each of 127 source citations in the layers; contents compared with QRV2022 and BCY2023: independent.

Research link: The sections are the vocabulary in which Dauvergne 2025 (geodesic networks), Das–Dauvergne–Virág 2026 (large deviations), Aggarwal–Huang 2025 and 2026 (Airy line ensemble), Quastel–Ramírez–Virág 2025 and Barraquand–Corwin–Yang 2024 state their main theorems; rests on the README's Downstream consumers and the sources read.

## Verified sound

- Sampled targets, each read at its locators this round: 1.1 (CH14 Definition 2.1); 1.2 (AH23 Definitions 2.3–2.4, CH14 Theorem 3.1, PS02 (4.8)–(4.9), DOV §1 p. 3); 2.2 (CH14 Definition 2.2, AH23 Definition 2.2); 3.1 (DDV Definition 3.1, §1, (1.1), §3 p. 17; DV21 §1.3, Example 1.6); 3.2 (DOV §1, Dau23 (13), DV21 (1.2)); 4.1 (DOV Definition 1.2, Theorem 1.3, p. 5, Remark 8.1, Proposition 8.2; Dau23 Definition 2.11; DV21 Definition 1.22); 4.2 (DOV Definition 1.4, Lemma 10.2, Corollary 10.7; DDV Definition 3.2, (1.2); Dau23 Definition 2.1, Lemma 2.2); 4.3 (DDV (1.3); Dau23 (2), (10), §1 p. 3); 5.1 (DQS Definition 2.1, Proposition 2.5, (2.5)); 5.2 (DQS (2.1), Proposition 2.6(a)); 6.1 (BCY Definition 4.1, (100)–(101); CS18 Definition 2.5); 7.1 (AKQ (14)–(15), (18)–(19), Theorem 3.1; CS18 Proposition 2.7 and (2.11); BCY after (101); QRV (18), Theorem 6); 7.2 (QRV Definition 1, (2)–(4), (18), Definition 34, Theorem 4); 8.3 (BCY Definition 1.7, (8)–(9), Theorem 1.8); 9.1 (AKQ Definition 4.1, Lemma 4.2). Also 2.1 (CH14 Definition 2.3; AH23 Definition 2.1, Lemma 21.1 with its use of Lemma 4.8), 5.3 (QRV Definitions 8 and 10, Proposition 12, Lemma 25) and 8.1 (BCY §1.4; CS18 Remark 2.6). Every hypothesis of a cited statement is carried. The author flagged no locator as unverified.
- Library at the pins, 43 backticked names resolved. Opened: `ProbabilityTheory.IsBrownianReal` and `ProbabilityTheory.IsPreBrownianReal` (Mathlib `Probability/BrownianMotion/Basic.lean`, indexed by ℝ≥0); `TauCeti.IsDeterminantal` (`Probability/Determinantal/PointProcess.lean`: fields `measurable`, `measurable_kernel`, `ae_det_nonneg`, and the factorial-moment identity on pairwise disjoint windows of compact closure; no Hermitian condition); `TauCeti.wienerMeasure`, a measure on `C(ℝ≥0, ℝ)` (`Probability/BrownianMotion/WienerMeasure.lean`); `TauCeti.standardBrownianBridgeMeasure`, its image on `C(unitInterval, ℝ)` (`Probability/BrownianMotion/Bridge/Standard.lean`); `TauCeti.heatKernel t x = (4πt)^(−n/2) exp(−‖x‖²/(4t))` and `TauCeti.gaussWeierstrass ν t x = ∫ heatKernel t (x − y) dν` (`Analysis/PDE/HeatKernel/`); `TauCeti.gaussianL2 W P`, the L² classes measurable for `TauCeti.isonormalSigma W` (`Probability/Malliavin/Isonormal.lean`). The remaining names were found by declaration in the files the contract's subjects indicate.
- Principles: no gap token or "must provide" line in the README; no algorithm; no layer named after a source; statements in the roadmap's own words; no machine path.
- Lean form: not available (this lane does not elaborate); the design has no `Suggested.lean`, so there was no padding probe and no `#check` comparison.
- Headline theorems: the six of the Summary are stated in 1.2, 2.1, 3.1 with 4.3, 6.1, 8.3 and 5.3 with the same hypotheses, except the generation hypothesis of headline 6 (C02).
- Downstream use: geodesic networks of the directed landscape (Dau23, from Downstream consumers), 4 clauses: ℝ⁴↑ → Conventions; directed landscape → 4.2 (Airy sheet 4.1, last passage 3.2, parabolic ensemble 1.2); geodesic → 4.3; network graph → 4.3.
- Downstream use: the rate-one ensemble has the Brownian Gibbs property (CH14 Theorem 3.1), 3 clauses: ensemble ℒ → 1.2; avoiding law → 2.1 (positivity through StochasticCalculus §8.4); conditional law given 𝓕_ext → 2.2.
- Downstream use: the Hariya–Yor law is stationary for the open KPZ equation (BCY Theorem 1.8), 5 clauses: the law → 8.3; it lies in the domain of the notion → 8.3 *Moments*; Hopf–Cole solution with Robin data → 8.1, 7.1, 6.1; "the solution" → the second-moment class of 7.1, where the sources give uniqueness; Walsh integral and noise filtration → 5.2, 5.1.

## Not verifiable

- AH21 Definitions 2.6–2.7: the displays are damaged in the extraction; the kernel was checked through AH23 Definition 2.3 (also damaged: exponent and ranges legible, the minus sign of the second branch not) and the sign through PS02 (4.8).
- ACQ (1.1)–(1.13), Corollary 1.3 and Proposition 1.4 (8.1, 8.2, outside the sample) were not reopened this round; the earlier round read them and its rows for 8.2 carry computed values, which I recomputed.
- The plan file was read for its layers, suppliers and its one planned supplier statement, not field by field.
- Automatic checks set aside as false positives: the lead that StochasticCalculus has no §8.4 is the unit this design plans for the end of that roadmap's Layer 8, not a broken citation.

## Source issues

- **Misprint** in Dau2023 at Lemma 2.2, item 4, printed page 14: the source says the skew correction is s⁻¹[(x − y)² − (x − y − sc)²]; it should be s⁻¹[(x − y − sc)² − (x − y)²], as in DOV Lemma 10.2; affects nothing.
- **Misprint** in BCY2023 at Definition 4.1, the display before (100): the source says the condition at x = L is on ∂_x h and equals νZ(t, 0); it should be ∂_x Z(t, x) at x = L equals νZ(t, L); affects nothing.
- **Misprint** in AKQ2014 at Definition 4.1, (24): the source says the factors are Z(t_j, x_j; t_(j+1), t_(j+1)); it should be Z(t_j, x_j; t_(j+1), x_(j+1)); affects nothing.

## For the human reviewers

- Scope: the roadmap is a dictionary; it proves no theorem of the papers it serves, and its six headline statements are elementary facts about the definitions (README Summary). Its 14 sources are research articles read on arXiv.
- Scope: BCY Theorem 1.8, the statement 8.3 serves, is proved in its source only modulo a conjecture (BCY2023 line 396); the roadmap leaves it outside.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "31d1ce5724e514976680d1723f5e6a1025bbe84d", "job": "REV-DESIGN-KPZUniversalityClassDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
