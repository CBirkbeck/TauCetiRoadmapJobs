# Review of KPZUniversalityClassDictionary (pull request #6444 at e2acd21)

**Verdict:** accepted

**Summary.** Accepted: no finding. The whole roadmap was read again at this head: every Check and worked value was recomputed, the fifteen sampled sections were read against all fourteen sources at their locators, and the passages rewritten since the previous review (time order in the Walsh statement, noise-measurable versions, solutions up to modification, small times of the Robin kernel, the corrected Checks) are mathematically sound. There is no small correction and one format note, carried over. Two bibliographic points are left to the human reviewers, as before.

## N01 — 2.1 could name the source statement for the full support of the bridge law

Carried from the two previous reviews, unchanged at this head. The positivity of the acceptance probability in 2.1 (line 288) rests on StochasticCalculus §8.4, which derives full support by its own route and names no source. The statement used is CH14 Corollary 2.10 (p. 8); that locator beside the citation of §8.4 would let a reader find it in the source the section already uses.

## Previous findings

The previous report (at f287879) had no finding. Its other remarks at this head:

- C01 of the previous report (the description's validation line said that nothing outside the folder changes) — repaired: the line now reads "outside the roadmap folder the diff changes only `TauCetiRoadmap/StochasticCalculus/README.md` and `TauCetiRoadmap/StochasticCalculus/Suggested.lean`, where it adds §8.4", which is what the diff shows (44 and 12 lines added).
- N01 of the previous report — not applied: N01 above.

The 242 lines changed since that head were each read; none removes a section, a target or a Lean declaration (the Lean change is seven lines of the module docstring), and each new claim is in the table below.

## Verified sound

**Adversarial table.**

| statement | instances tried | values on the README side | values computed independently | result | change |
|---|---|---|---|---|---|
| 1.1 strict ordering is Borel, not open on ℝ or for infinitely many curves | L₁⁽ⁿ⁾ = 1/(1+t²) − max(0, \|t\|−n); L_i ≡ −i with L_(N+1) = L_(N+2) | crossing before \|t\| = n+1; neighbourhood sees only i ≤ N | at \|t\| = n+1: 1/(1+(n+1)²) − 1 < 0; compact sets of ℤ≥1 × [0,1] meet finitely many curves | true | none |
| 1.2 extended Airy kernel, convergence and sign | s < t, u → −∞; s = t; transpose against PS02 (4.8) | −∫_(−∞)^0 e^(−u(s−t)); bound C²/(t−s); K → −(4π(t−s))^(−1/2) | e^(−\|u\|(t−s)) decays; ∫₀^∞ e^(−vδ)/(2π√v) dv = (4πδ)^(−1/2); PS02 form at y > y′ equals K(t,y;s,x) | match | none |
| 1.2 one-point law, README and `IsStationaryAiryLineEnsemble.measure_le` | P = 0; k = 0 term; ℒ₁ at time t; Gram form of K_Ai | F₂(s); F₂(√2 s + t²) for ℒ₁ | P = 0 excluded by the n = 0 moment of `TauCeti.IsDeterminantal`; empty determinant 1; P(2^(−1/2)(A₁ − t²) ≤ s) = F₂(√2 s + t²) | true | none |
| 1.2 Checks: 2 × 2 determinant, first Fredholm terms | (s,x),(t,x), s ≠ t; x → −∞ | off-diagonal product negative; K_Ai(x,x) ~ √(−x)/π | signs + and −; Ai² averages 1/(2π√z), integrated gives √(−x)/π | true | none |
| 2.1 positivity of acceptance, README and `avoidingAcceptance_pos` | k = 0; k = 1 no barriers; g ≡ −1; g ≡ 0 touching | 1; 1; 1 − e^(−2) ≈ 0.865; 0 | empty product measure of the whole space 1; e^(−2m²) at m = 1 gives 0.8647; bridge starts on barrier, 0 | true | none |
| 2.1 bridge map and rate | rate θ on [a,b], time t; θ = 1 at ½ | variance θ(t−a)(b−t)/(b−a); θ/4 | θ(b−a)·u(1−u) with u = (t−a)/(b−a): same; ¼ | match | none |
| 2.2 Brownian Gibbs, rate Checks | rate-2 motion at a = 0, b = 1; deterministic ensemble | residual variance ½ against bridge ¼ | Var(B(½) − B(1)/2) = 2(½ − ½ + ¼) = ½; rate-1 bridge ¼; Dirac law has variance 0 | true | none |
| 3.1 Dirichlet metric, README and `isNegativeDirectedMetric_dirichletMetric` | p=(0,0), q=(1,1), r=(2,2); q=(0,1); r=(5,½); Lean cases x = y, x = z ≠ y | −2 = −1 − 1; −4 < −2; −50 | −4/2 = −2; 0 + (−4/1); −25/(½) = −50; one of e(x,y), e(y,x) is ⊥ when x ≠ y | true | none |
| 3.1 E strictly finer than compact convergence | f_n(r) = max(0, 1 − nr) | sup \|e_n − d\| = 1 on a bounded set | f_n(a+b) ≤ f_n(a) ≤ f_n(a) + f_n(b); sup f_n = 1 as t − s → 0 | true | none |
| 3.2 last passage values | f₂ = 2t, f₁ = t; c_i t; two Brownian lines | 2 at t₁ = 1; (y−x) max c_i; mean ≥ √(t/π) | 2t₁ + 1 − t₁ ≤ 2; linear in each t_i; E max of two N(0,t) = √(t/π) | match | none |
| 4.1 Airy sheet one-point law and scale | x = 2, k = 4; (S_σ)_τ | start −1; S_(στ) | −√(4/4) = −1; στ S(x/(σ²τ²), ·) both ways; S(x,y) has law of R₁(y−x) | true | none |
| 4.2 landscape one-point law, rescalings, skew sign | scale σ = (t−s)^(1/3); q-transform; x=y=t=0, s=c=1 | σT − (y−x)²/(t−s); d fixed; +1 gives F₂ | σ(T − (y−x)²/σ⁴); q·q^(−4)/q^(−3) = 1; L(0,0;1,1) ~ T − 1, so +1 ~ T and −1 ~ F₂(· + 2) | true | none |
| 4.3 path length, README and `isGeodesic_dirichletMetric_iff` | π = r² on [0,1], n = 1, 2, n → ∞; affine path; e = t − s; e = −∞ before time 0 | −(4n²−1)/(3n²) → −4/3 < −1 | Σ(2i−1)² = n(4n²−1)/3; n=1: −1, n=2: −1.25; affine: equality in Cauchy–Schwarz; first segment −∞ | true | none |
| 5.1 white noise Checks | φ = 1_[0,1], ψ = 1_[0,2], r = 1, r′ = 3; 2ⁿ dyadic intervals | covariance 1; mean 2^(n/2)√(2/π), variance 1 − 2/π | min(1,3)·1 = 1; 2ⁿ·2^(−n/2)√(2/π); 2ⁿ·2^(−n)(1 − 2/π) | match | none |
| 5.2 Walsh integral | g = M_r([0,1]); deterministic g | ½(M₁² − 1), variance ½ | Var(½(N² − 1)) = ¼·2 = ½ = ∫₀¹ r dr; ½M₁² has mean ½ | match | none |
| 5.3 uniqueness and product, README and Lean | S + Y with Y independent; Wick square; K = 0, F ≡ 1; n = 0 in Lean; F = 1(W(k) > 0) with k later | W(h)² − 1; F·W(h); F h not predictable | E[W(h)² − 1] = 0; E[F W(h)Φ] = E[F Σ⟨e_j,h⟩∂_jΦ] as DF ⊥ h; n = 0 gives E S = E[0]; F independent of 𝓕_r, not constant | true | none |
| 5.3 measurability clauses (new) | Bδ₀ with e_n(0) = 0; ε independent sign and u = 0 | coordinates 0, mass not a noise functional; 0 and ε both divergences | ∫e_n d(Bδ₀) = B e_n(0) = 0; E[Fε] = 0 for F in 𝔻¹,² of σ(W) | true | none |
| 6.1 Robin form and convergence, README and Lean | u = e^(cx), μ = ν = c; ε with (\|μ\|+\|ν\|)ε ≤ ½; tail λ_n ≥ Λ; negative eigenvalues on [t₁, ∞) | q(u,w) = −c²⟨u,w⟩; coercive; tail ≤ C sup e^(−λt₁/2)(λ+c) | boundary terms (c−ν)e^(cL)w(L) + (μ−c)w(0) vanish; ½‖u′‖² + ½‖u‖² left; negative eigenvalues are finitely many, all in the partial sums | true | none |
| 6.1 small times (new) | λ ≥ c against λ < c | contribution ≤ 2C | ∫₀^T e^(−λr) dr ≤ 1/λ ≤ 2/(λ+c) exactly when λ ≥ c | true | none |
| 6.1 heat-kernel convention | t = 1, x = 0 | g₁(0) ≈ 0.399; `TauCeti.heatKernel 1 0` ≈ 0.282 | (2π)^(−1/2) = 0.3989; pinned definition (4πt)^(−1/2)e^(−x²/(4t)) gives 0.2821; at t/2 it is g_t | match | none |
| 7.1 mild solutions, classes, modification (new) | β = 0 from δ_x; Z(1 + 1(x = U)) | E Z² ≥ (2πκr)^(−1); same solution, discontinuous | g_(κr)(0)² = 1/(2πκr); P(U = x) = 0 and {y = U} is Lebesgue-null, so same Walsh integrand | true | none |
| 7.2 Wick-ordered solutions, order β² (new) | α = 1, ς = δ₀, x = 0, t = 1 | ∫H(y,y) dy = (4π²)^(−1)∫₀¹ dv/v | ∫q_(1−s)(y)q_r(y) dy = q_(1−v)(0); weight (1−v); (1−v)/(4π²v(1−v)) | match, diverges | none |
| 8.1 Hopf–Cole | σ = 0; μ = ν = c, h₀ = cx; h₀ = xN² | cancellation; h = cx + c²t/2; no solution in the class | (κ²/(2λ))(Z_x/Z)² cancels; e^(c²t/2)e^(cx); E e^(2xN²) = (1−4x)^(−1/2), infinite for x ≥ ¼ | true | none |
| 8.2 one-point laws | T = 1 | F₁(s) = F_KPZ(1, (2π)^(−1/2)e^(s−1/24)) | {log(z/p) + 1/24 ≤ s} = {z ≤ p e^(s−1/24)}; Jensen gives E log(z/p) ≤ 0 | match | none |
| 8.3 Hariya–Yor weight, README and `integrable_hariyaYorWeight` | u = v = 0; u + v = 0; u = 1, v = 0; 0 < 2m < 1 | 1; e^(u²L); ≥ 1/(e^L − 1); A^(2m) ≤ 1 + A | Var(B₁−B₂)(s) = 2s: E e^(−2vX) = e^(4v²L), root e^(2v²L); E e^(−2mD_s) = e^(4m²s); E A = e^L − 1 | true | none |
| 9.1 polymer | β = 0; null event {W(k) = 0} | bridge densities; Z(x,0;1,∗) = 1; agreement only almost surely | ∏g/g is the bridge density; ∫g = 1; a kernel changed on a null event has the same densities almost surely | true | none |
| StochasticCalculus §8.4 (cited by 2.1) | ε = 1, T = 1, δ = 1/16 | 4P(B_δ ≥ ¼) ≈ 0.635, bound (½·0.365)^16 | P(N ≥ 1) = 0.1587; grid values stay below ε/2, between below 3ε/4 | true | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpecialFunctionsAiry §1.1 | yes, on main | yes | Ai as pinned |
| 1.2 | SpecialFunctionsAiry §3.4 | yes | yes | expansion of Ai(−z), giving boundedness on (−∞, 0] |
| 1.2 | SpecialFunctionsAiry §3.6 | yes | yes | 0 < Ai(x) ≤ Ai(0)e^(−(2/3)x^(3/2)) for x ≥ 0 |
| 1.2 | SpecialFunctionsAiry §8.5 | yes | yes | K_Ai, absolute convergence, exponential bound |
| 1.2 | DeterminantalPointProcesses §1.1 | yes | yes | Hadamard's inequality for positive semidefinite kernels |
| 1.2 | DeterminantalPointProcesses §2.1 | yes | yes | count form `IsDeterminantal`; the scope note excludes only the theory of non-Hermitian kernels |
| 1.2 | DeterminantalPointProcesses §2.4 | yes | yes | void probability series, positive semidefinite kernel, locally integrable diagonal, bounded window |
| 1.2 | SpatialPointProcessFoundations §1.1 | yes | yes | point measures and counts |
| 1.2 | RandomMatrices §8.4 | yes | yes | F₂ = det(I − K_Ai); its Check gives ∫_s^∞ K_Ai(x,x) dx < ∞ |
| 1.2 | RandomMatrices §8.3 | yes | yes | joint count laws of continuous kernels, for a Check |
| 2.1 | StochasticCalculus §1.4 | yes | yes | bridge law and covariance |
| 2.1 | StochasticCalculus §6.2 | yes | yes | reflection, P(∃s ≤ t, B_s ≥ a) = 2P(B_t ≥ a) |
| 2.1 | StochasticCalculus §8.4 | yes, added by this pull request | yes | full support of Wiener measure and of the standard bridge law |
| 5.1 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes | isonormal processes, existence |
| 5.1 | StochasticCalculus §1.1, §1.3 | yes | yes | continuous modification; filtered Brownian motion |
| 5.2 | StochasticCalculus §§3.1–3.2 | yes | yes | predictable measure, Brownian integral on a filtration |
| 5.3 | WienerChaosAndMalliavinCalculus §§4.1–4.3 | yes | yes | integration by parts, 𝔻¹,², chain rule for C¹ with bounded derivative |
| 5.3 | WienerChaosAndMalliavinCalculus §5.1 | yes | yes | divergence as any G with E[FG] = E⟨DF,u⟩; unique under generation |
| 8.3 | StochasticCalculus §1.2, Layer 8 | yes | yes | Wiener space; Cameron–Martin density |
| 9.1 | StochasticCalculus §1.4 | yes | yes | bridge law, for the β = 0 Check |

Downstream use: the Airy line ensemble characterisation of AH23 (from Downstream consumers), 5 clauses: line ensemble → 1.1; Brownian Gibbs property of rate 1 → 2.2 with the avoiding law of 2.1; parabola bound on the top curve → elementary; the ensemble ℒ → 1.2 and Conventions; independent affine shift → 2.2 (third bullet).
Downstream use: stationarity of the Hariya–Yor law, BCY Theorem 1.8 (from Downstream consumers), 5 clauses: the law → 8.3 with `hariyaYorWeight`; open KPZ with parameters u, v → 8.1; mild solution → 7.1; Robin kernel → 6.1; stationarity notion with its data condition → 8.1, met by the Moments bullet of 8.3.
Downstream use: geodesic networks of the directed landscape, Dau23 (from Downstream consumers), 4 clauses: directed landscape → 4.2; Airy sheet of scale s → 4.1; length and geodesic → 4.3 with `pathLength`, `IsGeodesic`; network graph → 4.3.
In Lean: three probe statements written against the file elaborate with no further hypothesis (time shift of `IsStationaryAiryLineEnsemble` by composition; the parabolic one-point law `P {ω | A ω (0, t) - t ^ 2 ≤ s} = ENNReal.ofReal (tracyWidomCDF (s + t ^ 2))`; the Hariya–Yor law as `withDensity` of `hariyaYorWeight` mapped by `Prod.fst`).

- Source locators checked against the text: 71, in all 14 sources (CH14 Definitions 2.1–2.3, Theorem 3.1; AH21 Definitions 2.6–2.7; AH23 abstract, §1.8, Definitions 2.1–2.4, Lemmas 2.5, 4.8, 21.1; PS02 (4.8)–(4.10); DOV §1 p. 3, Definitions 1.2, 1.4, 10.1, Theorem 1.3, Lemma 10.2, Corollary 10.7; Dau23 (2), (10), (13), §1 p. 3, Definitions 2.1, 2.11, Lemma 2.2; DDV (1.1)–(1.3), Definitions 3.1–3.2, p. 17; DV21 Examples 1.5–1.6, (1.2), Definition 1.22; DQS §2.1, (2.1), (2.5), Definition 2.1, Propositions 2.5–2.6; BCY §1.4, Definition 1.7 with (8)–(10), Theorem 1.8, Definition 4.1, (100)–(101), Conjecture 4.2; CS18 (2.5)–(2.6), Definition 2.5, Remark 2.6, Proposition 2.7, (2.11); ACQ (1.1), (1.4)–(1.6), (1.9)–(1.13), Corollary 1.3, Proposition 1.4; AKQ (14)–(15), (18)–(19), Theorem 3.1, Definition 4.1, Lemma 4.2, §§5.1–5.2; QRV §2.1, Definitions 1, 8, 10, 34, Remark 9, Proposition 12, Lemma 25, Theorems 2, 4, 5, 6, (2)–(4), (12)–(13), (15), (16), (18), (27)); all agree.
- Library declarations opened at the pin: 28 of Tau Ceti (among them `TauCeti.IsDeterminantal` in `TauCeti/Probability/Determinantal/PointProcess.lean`, `TauCeti.IsIsonormal` and `TauCeti.isonormalSigma` in `TauCeti/Probability/Malliavin/Isonormal.lean`, `TauCeti.heatKernel`, `TauCeti.gaussWeierstrass`, `TauCeti.standardBrownianBridgeMeasure`, `TauCeti.wienerMeasure`, `IsCoercive.exists_hilbertBasis_formOperator`, `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith_of_affineIsometryEquiv`, `TauCeti.PDE.mixedEigenvalue_laplacian_intervalDomain_empty`, `TauCeti.Probability.IsFilteredPreBrownianReal.isBrownianReal_sub_mul_min_tilted_mul_eval`) and 9 of Mathlib (among them `ContinuousMap.borel_eq_iSup_comap_eval` with its second-countable, locally compact, regular hypotheses); every name the README cites exists.
- Cross-roadmap citations resolved: 22 (table above), plus the comparison-only mentions (GeneralEllipticBoundaryProblems §5.2, HamiltonJacobiAndConservationLaws §6.3, LorentzianGeometry §6.1, DysonBrownianMotion scope); all on main.
- Automatic checks at this head: all pass. Dependency check: `depcheck: 34 roadmaps, 132 edges, 0 problem(s)`, no UPWARD or CYCLE line. Four of the README's own Lean names were listed as found nowhere in the libraries; they are declarations of this roadmap's `Suggested.lean`.
- Elaboration of `TauCetiRoadmap/KPZUniversalityClassDictionary/Suggested.lean`: 12 `sorry` warnings, no error. The 24 elaborated types were compared with the README statements: no binder lost, generality equal (barriers into `EReal`, any `k`, all real μ, ν, u, v). One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`): closes 0 of 12 theorems.
- Headline theorems of the Summary: all six groups are stated (12 theorems); the two not statable (agreement with the divergence, identification with the Walsh integral) are named in the module docstring with the missing carrier, and neither carrier exists at the pins.
- Changes outside the two folders of this pull request: none. Title and description agree with this head.
- Remarks: 0 findings, 0 small corrections, 1 format note.

Overlap check: read WienerChaosAndMalliavinCalculus (§5.1, §7.2: the L² divergence and its Itô case, owner WienerChaosAndMalliavinCalculus; the L¹ form here is a different object, compared in a Check), DysonBrownianMotion (Airy line ensembles outside its scope), MalliavinSteinAndFourthMoment, StochasticCalculus (main and its two open revisions); nothing shared. No roadmap on main or among the open pull requests whose files were given defines the Airy line ensemble, the Brownian Gibbs property, directed metrics, the directed landscape, space-time white noise, the Walsh integral, Robin heat kernels, the stochastic heat equation or the polymer.

Source independence: 13 passages compared with 9 sources (CH14, AH23, DOV, Dau23, DDV, DQS, QRV, BCY, AKQ), none shared beyond formulas and the three clauses of the landscape definition, which the mathematics fixes; largest share QRV, 21 of 120 locators; contents compared with QRV (7 sections: Skorokhod integral, Wick-ordered equations, randomized shifts, intersection local time, exponential moments, proofs): independent, only 5.3 and 7.2 draw on its §§2–3.

Research link: Layers 1–4 are the vocabulary of Dauvergne 2025 (geodesic networks), Das–Dauvergne–Virág 2026 and Aggarwal–Huang 2025 and 2026; Layers 5–9 that of Quastel–Ramírez–Virág 2025, Barraquand–Corwin–Yang 2024, Alberts–Khanin–Quastel 2014 and Amir–Corwin–Quastel 2011. It rests on the README's Downstream consumers and on the sources read.

## Not verifiable

- The journal volumes and years the References give for AH21, AH23, DDV, QRV and Dau23: only the arXiv versions were read.
- The description's account of how the package was prepared (the number of review and red-team rounds): not checked.

## Source issues

- **Misprint** in CH14 at Definition 2.2, p. 6: the source says the entrance and exit data are taken at times s and t and the complement removes a set written Λ; it should be times a and b, and the complement of D_(K,a,b); affects nothing.
- **Misprint** in Dau23 at Lemma 2.2, item 4, p. 14: the source says the skew correction is s⁻¹[(x − y)² − (x − y − sc)²]; it should be s⁻¹[(x − y − sc)² − (x − y)²], as in DOV Lemma 10.2, item 4; affects a stated result.
- **Misprint** in BCY at Definition 4.1, p. 40: the source says the boundary condition at L is the x-derivative of h equal to νZ(t, 0); it should be ∂ₓZ(t, L) = νZ(t, L), as in (101); affects nothing.
- **Misprint** in AKQ at Definition 4.1, (24), p. 11, and again in §5.1, p. 16: the source says each factor is Z(t_j, x_j; t_(j+1), t_(j+1)); it should be Z(t_j, x_j; t_(j+1), x_(j+1)); affects nothing.
- **Misprint** in QRV at Definition 34, (61), p. 28: the source says the kernel in the integral has time first and space second; it should be q(x − ·, t − ·), space first, as in (14) and (60); affects nothing.

## For the human reviewers

- Licence: DV21 (Dauvergne–Virág, arXiv:2104.08210v4) is cited as a preprint only, for locators in 3.1, 3.2 and 4.1; the other thirteen sources are given with journals.
- Not tested: AH21 and AH23 were read as OCR text, which drops the signs in the extended Airy kernel; the sign was confirmed from PS02 (4.8) instead of from those two papers.
