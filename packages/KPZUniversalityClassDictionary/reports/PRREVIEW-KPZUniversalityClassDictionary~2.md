# Review of KPZUniversalityClassDictionary (pull request #6444 at 2f4ea7a)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the sample, every headline and every Check I recomputed agrees with its source and with an independent computation; the Lean file elaborates with `sorry` as its only warning, no theorem closes in one tactic, and the StochasticCalculus §8.4 addition is true and placed at the end of its layer. There are four small corrections (two wrong locators, one attribution of a definition, one sentence of the merge-order block) and one format note, none blocking. The head is the one the previous review read, so its two corrections and its note are not repaired yet and are carried here. Two bibliographic points are left to the human reviewers.

## C01 — The chaos description of the one-dimensional polymer is QRV Theorem 4 with (15), not Theorem 3

In 9.1 (line 1198) the polymer's "description as a Gaussian multiplicative chaos over Brownian bridges (QRV Theorem 3)" and in Scope and ownership (line 1288) "the randomized-shift description of the polymer (QRV Theorem 3)" point a reader at the planar statement. QRV Theorem 3 is written in the notation of Theorem 2, for planar white noise and a planar Brownian bridge (QRV line 241). The statement about the continuum directed random polymer of 9.1 is Theorem 4: the Wick-ordered solution over a one-dimensional bridge, its agreement with the Itô solution, the identification with the AKQ polymer and the shift representation (15) (QRV lines 290–311).

Write "QRV Theorem 4 and (15)" in both places. Not repaired since the previous review (its C01).

## C02 — The semidiscrete metric is DV21 Example 1.5; (1.2) is the length of a path in it

In the Composition bullet of 3.2 and in the Examples of Layer 3 the text reads "the semidiscrete metric of DV21 (1.2)". DV21 defines the semidiscrete metric of a sequence of functions in Example 1.5 (DV21 line 226); display (1.2), a few lines below, is the length of a path in that setting (DV21 line 250). Write "DV21 Example 1.5, with (1.2) the length of a path". Not repaired since the previous review (its C02).

## C03 — DOV (1) prescribes the endpoint values that the endpoint Check of 3.2 rules out

3.2 gives the jump-time supremum and cites "(DOV (1); Dau23 (13))" for it, then says that no endpoint values are prescribed and, in the Check on the endpoint convention, that a path form with π(x) = k and π(y) = ℓ gives −∞ from (0, 3) to (0, 2). DOV (1) is exactly that form: an integral of f′ along nonincreasing π with π(x) = m and π(y) = n (DOV line 47). The two agree when x < y and differ at x = y with k > ℓ (0 here, the empty supremum there), so a reader who opens DOV (1) finds the variant the Check excludes.

Cite Dau23 (13) for the definition, and say that DOV (1) is the same value for x < y, written with prescribed endpoint values.

## C04 — The merge-order block names a pull request that this roadmap does not depend on

The generated merge-order block of the description says the pull request "also depends on other authors' pull requests that add roadmaps it cites, which must merge first: #6410 (StochasticCalculus, RemyDegenne)". StochasticCalculus is on main, as the prose of the same description says ("all on main"), and every section cited here (§1.1–§1.4, §§3.1–3.2, §6.1–§6.2, Layer 8 with §8.2–§8.3) is in main's text; #6410 revises that roadmap, keeps those headings and adds no §8.4. The block should read that no other pull request must merge first. Both pull requests change `TauCetiRoadmap/StochasticCalculus/README.md`, in different places, so whichever merges second rebases.

## N01 — 2.1 could name the source statement for the full support of the bridge law

The positivity of the acceptance probability in 2.1 rests on StochasticCalculus §8.4, which derives full support by its own route and names no source. The statement used, that a standard Brownian bridge charges every open set of paths meeting the paths that vanish at both ends, is CH14 Corollary 2.10 (p. 8). Adding that locator in 2.1 beside the citation of §8.4 would let a reader find it in the source the section already follows.

## Verified sound

**Earlier review.** It had no finding. Its C01 (QRV Theorem 3) and C02 (DV21 (1.2)) stand unrepaired at this head, the same commit, and are C01 and C02 above; its N01 is N01 above, reworded so that the locator goes into this roadmap's 2.1.

**Adversarial table.**

| statement | instances tried | values on the README / Lean side | values computed independently | result | change |
|---|---|---|---|---|---|
| 1.1 line ensembles (CH14 Def. 2.1) | Σ = ℤ≥1, Λ = ℝ; L₁⁽ⁿ⁾ = 1/(1+t²) − max(0, \|t\|−n) | ordering not open on ℝ; open for Σ finite, Λ compact | at \|t\| = n+1 value 1/(1+(n+1)²) − 1 < 0; uniform on compacts | match | none |
| 1.2 extended Airy kernel (AH21 Def. 2.6; PS02 (4.8)) | s ≥ t; s < t; PS02 with y > y′ | e^(−u(s−t)) on (0,∞); minus sign on (−∞,0) | PS02: sign(y′−y), λ → −w gives −∫_(−∞)^0 e^(w(y−y′)): the transpose | match | none |
| 1.2 near-diagonal size | x = y, τ = t − s ↓ 0 | −(4πτ)^(−1/2) | ∫_ℝ e^(uτ)Ai(x+u)²du = (4πτ)^(−1/2)e^(−τx+τ³/12) | match | none |
| Headline `IsStationaryAiryLineEnsemble.measure_le` | m = 1; P = 0; k = 0 term | K(t,x;t,y) = K_Ai; series term 1 at k = 0 | `IsDeterminantal` forces a probability measure (n = 0 identity); Hadamard bound (∫_s^∞K_Ai)ᵏ/k! | true | none |
| 1.2 one-point laws of R₁, ℒ₁ | time t | F₂(s + t²), F₂(√2 s + t²) | 2^(−1/2)(A₁ − t²) ≤ s iff A₁ ≤ √2 s + t² | match | none |
| 1.2 Check, 2 × 2 determinant | s > t, same x | K_Ai(x,x)² − K(s,x;t,x)K(t,x;s,x) > 0 | entries ∫₀^∞e^(−uτ)Ai² > 0 and −∫_(−∞)^0 e^(uτ)Ai² < 0 | match | none |
| 2.1 bridge map (CH14 Defs 2.2–2.3) | rate θ, time t | variance θ(t−a)(b−t)/(b−a) | θ(b−a)·u(1−u) with u = (t−a)/(b−a) | match | none |
| 2.1 Check, acceptance | k = 1, g ≡ −1, [0,1] | 1 − e^(−2) ≈ 0.865 | CH14 Lemma 2.11: e^(−2r²/T) at r = T = 1 | match | none |
| Headline `avoidingAcceptance_pos` | k = 0; g ≡ 0 with x = y = 0 | k = 0: whole space, mass 1; touching data excluded by clearance | Fin 0 product is a point; x = g(a) violates `g a < x i` | true | none |
| 2.2 rate | θ = 2, bridge at ½ | variance ½, not ¼ | 2·½·½ = ½ | match | none |
| 3.1 directed metrics (DDV Def. 3.1, p. 17) | p=(0,0), q=(1,1), r=(2,2); q=(0,1); r=(5,½) | −2 = −1 − 1; −4 < −2; 0 > −50 | −4/2; 0 + (−4/1); −25/(½) = −50 | match | none |
| 3.1 Check, E finer | f_n(r) = max(0, 1−nr) | sup\|e_n − d\| = 1 on a bounded set | f_n decreasing so subadditive; sup over t−s ↓ 0 is 1 | match | none |
| Headline `isNegativeDirectedMetric_dirichletMetric` | p = r ≠ q; equal times; chain | never ⊤; ⊥ + x = ⊥ | one of e(p,q), e(q,p) is ⊥; chain is Cauchy–Schwarz | true | none |
| 3.2 last passage (Dau23 (13); DOV (1)) | f₂ = 2t, f₁ = t; f₃ = f₂ = 0, f₁ = 2t | 2 at switch time 1; 2 by π ≡ 1; 0 from (0,3) to (0,2) | 1 + t₁ maximal at 1; DOV form gives −∞ at x = y | README consistent; DOV differs | C03 |
| 3.2 Brownian Check | two lines | mean ≥ √(t/π) | E max of two N(0,t) is √(t/π) | match | none |
| 4.1 Airy sheet (DOV Def. 1.2, p. 5) | x = 2, k = 4; scales σ, τ | start −1; (S_σ)_τ = S_(στ) | √(4/4) = 1; τσS(x/(σ²τ²), ·) | match | none |
| 4.2 directed landscape (DOV Def. 10.1, Lemma 10.2; DDV Def. 3.2) | one-point law; x=y=t=0, s=c=1 | σT − (y−x)²/(t−s); skew gives L(0,0;1,1)+1 | σS(x/σ², y/σ²) with σ³ = t−s; (T−1)+1 = T | match | none |
| 4.3 path length (DDV (1.3); Dau23 (2)) | r ↦ r², n equal pieces | −(4n²−1)/(3n²) → −4/3 | −n⁻³Σ(2i+1)², Σ = n(4n²−1)/3 | match | none |
| Headline `isGeodesic_dirichletMetric_iff` | affine; one point off the chord | all sums equal d(p;q); else strictly smaller | equality case of Cauchy–Schwarz at partition {s, r, t} | true | none |
| 5.1 white noise (DQS (2.5), Prop. 2.5) | 2ⁿ dyadic cells | mean 2^(n/2)√(2/π), variance 1 − 2/π | E\|N(0,2⁻ⁿ)\| = 2^(−n/2)√(2/π); 2ⁿ·2⁻ⁿ(1−2/π) | match | none |
| 5.2 Walsh integral (DQS (2.1), Prop. 2.6(a)) | ∫₀¹ M dM | ½(M₁² − 1), variance ½ | E(N²−1)²/4 = ½ = ∫₀¹ r dr | match | none |
| 5.3 Skorokhod integral (QRV Defs 8, 10, Rem. 9, Prop. 12, Lemma 25) | F ≡ 1; W(h)h | mean 0; W(h)² − 1 | E[W(h)·W(h)F] = E[F] + E[W(h)⟨DF,h⟩] | match | none |
| Headline `isSkorokhodIntegral_mul` | K = span e₁, h = e₂ | integral f(ξ₁)ξ₂ | E[f(ξ₁)ξ₂Φ] = E[f(ξ₁)∂₂Φ] by one-variable Gaussian parts | true | none |
| Headline `IsSkorokhodIntegral.ae_eq` | S, S′ | S = S′ a.s. | difference σ(W)-measurable, null against a determining class; P is a probability by `IsIsonormal` | true | none |
| 6.1 Robin form and coercivity | u = e^(cx) | q(u,w) = −c²⟨u,w⟩ iff μ = ν = c | ∫u′w′ = ce^(cL)w(L) − cw(0) − c²∫uw | match | none |
| Headline Robin convergence | arbitrary enumeration; negative eigenvalues | uniform on [t₁,∞) × [0,L]² | tail ≤ C·sup_(λ≥Λ) e^(−λt₁/2)(λ+c); finitely many λ_n < Λ | true | none |
| Headline Robin exponential; L ≤ 0 | μ = ν = c; L = 0 | factor e^(c²t/2); no eigenbasis | eigenvalue −c²; L²(Icc 0 0) is zero, no ℕ-indexed basis | true | none |
| 6.1 Robin data (BCY Def. 4.1; CS18 (2.9)) | u = v = ½; A = B = 0 | μ = u − ½, ν = ½ − v; μ = A, ν = −B | BCY line 3030; CS18 line 483 | match | none |
| 7.1 mild solutions (BCY (100); CS18 Def. 2.5, Prop. 2.7; AKQ (18)–(19)) | δ_x data; β = 0 | E Z² ≥ (2πκr)⁻¹; C = 1 | g_(κr)(0)² = (2πκr)⁻¹; AKQ line 383 | match | none |
| 7.2 planar equation (QRV Def. 1, (18), Def. 34) | α, t | normaliser (2πt√α)⁻¹ | √(2παt)·√(2πt) | match | none |
| 8.1 Hopf–Cole (ACQ (1.1), (1.4)–(1.5)) | Z = exp(λh/κ); κ=1, λ=−1 | β = λσ/κ; ∂Z = ½Z″ − ZẆ | chain rule term by term; ACQ line 61 | match | none |
| 8.1 data condition | h₀ = xN², L > ¼ | E e^(2xN²) = ∞ for x ≥ ¼ | (1 − 4x)^(−1/2) for x < ¼ | match | none |
| 8.2 one-point laws (QRV Thm 5; ACQ (1.13), Cor. 1.3, Prop. 1.4) | T = 1 | F₁(s) = F_KPZ(1, 0.399e^(s−1/24)) | T/4! = 1/24; (2π)^(−1/2) = 0.3989 | match | none |
| 8.3 and headline `integrable_hariyaYorWeight` (BCY Def. 1.7, (8)–(10)) | u+v = 0; first moment; drift form | E𝒲 = e^(u²L); E A = e^L − 1; factor e^(v²L) | e^(u²L/2)²; Var(B₁−B₂)(s) = 2s; two densities e^(−v²L/2) | true | none |
| 9.1 polymer (AKQ Def. 4.1, §§5.1–5.2, Thm 3.1, Lemma 4.2) | β = 0 | bridge and Brownian laws, total mass 1 | AKQ line 562: Wiener measure at β = 0 | match | none |
| 9.1 and Scope, QRV locator | Theorem 3 against 4 | cites Theorem 3 | Theorem 3 planar; Theorem 4 with (15) is the 1D polymer | wrong locator | C01 |
| 3.2, DV21 locator | (1.2) against Example 1.5 | cites (1.2) | Example 1.5 the metric; (1.2) a path length | wrong locator | C02 |
| StochasticCalculus §8.4 `brownian_fullSupport` | ε = 1, T = 1, δ = 1/16; {ω(0) > 1} | 4P(N ≥ 1) ≈ 0.635; bound (½·0.365)^16 > 0; measure 0 | position stays in (−ε/4, ε/2) per step, \|B\| < 3ε/4 between | true | N01 |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpecialFunctionsAiry §1.1, §3.4, §3.6, §8.5 | yes | yes | tail bound Ai(x) ≤ Ai(0)e^(−(2/3)x^(3/2)); oscillatory expansions; K_Ai and its bounds |
| 1.2 | DeterminantalPointProcesses §1.1, §2.1, §2.4 | yes | yes | Hadamard; count form; void series on a bounded window for an a.e. positive semidefinite kernel |
| 1.2 | SpatialPointProcessFoundations §1.1 | yes | yes | point measures and counts |
| 1.2 | RandomMatrices §8.4; §8.3 for a Check | yes | yes | F₂ = det(I − K_Ai), finite trace on (s, ∞); joint count laws |
| 2.1 | StochasticCalculus §1.4, §6.2 | yes | yes | bridge law and covariance; reflection P(∃s ≤ t, B_s ≥ a) = 2P(B_t ≥ a) |
| 2.1 | StochasticCalculus §8.4 | added by this pull request | yes | full support; its needs (§1.2, §1.4, §6.1, §6.2, §8.2, §8.3) exist and state what the route uses |
| 5.1 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes | `IsIsonormal`, `isonormalSigma`, `gaussianL2`, existence, almost sure linearity |
| 5.1 | StochasticCalculus §1.1, §1.3 | yes | yes | continuous modification; filtered Brownian motion |
| 5.2 | StochasticCalculus §§3.1–3.2 | yes | yes | predictable measure; elementary integrands and completion |
| 5.3 | WienerChaosAndMalliavinCalculus §§4.1–4.3, §5.1 | yes | yes | integration by parts, 𝔻¹,², chain rule; divergence, unique under generation |
| 8.3 | StochasticCalculus §1.2, Layer 8 | yes | yes | Wiener measure on C(ℝ≥0, ℝ); Cameron–Martin density |
| 9.1 | StochasticCalculus §1.4 | yes | yes | bridge law for the β = 0 Check |

- Source locators checked against the text: the 15 sampled sections and four more (2.1, 2.2, 4.1, 4.3), in all 14 sources; the README flags none as unverified. Two wrong (C01, C02), one attribution (C03).
- Library declarations opened at the pin: 27 of Tau Ceti and 5 of Mathlib, among them `TauCeti.IsDeterminantal` (it implies a probability measure), `TauCeti.IsIsonormal`, `TauCeti.heatKernel`, `IsCoercive.exists_hilbertBasis_formOperator`, `ContinuousMap.borel_eq_iSup_comap_eval`. All exist and say what the README says of them; none states a target of this roadmap.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and no error; 24 declarations, no sorry'd data, no `set_option`. The StochasticCalculus file with the added theorem elaborates too. Elaborated types compared with the README: no binder lost, nothing changed.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `norm_num`, `positivity`, `simp_all` with the definitions unfolded, `aesop`): 0 of 12 theorems close.
- Dependency check: `depcheck: 31 roadmaps, 121 edges, 0 problem(s)`; no change outside the two folders.
- Remarks: 0 findings, 4 small corrections, 1 format note.

Downstream use: stationarity of the Hariya–Yor law for the open KPZ equation (BCY Theorem 1.8; taken from Downstream consumers and 8.3), 7 clauses: Hariya–Yor law → 8.3 with `integrable_hariyaYorWeight`; data condition → Moments bullet of 8.3; stationarity → 8.1; open KPZ equation with μ = u − ½, ν = ½ − v → 8.1; Hopf–Cole and mild solution → 8.1, 7.1; Walsh integral and noise filtration → 5.2, 5.1; Robin kernel → 6.1.
Downstream use: the geodesic networks of the directed landscape (Dau23; from Downstream consumers), 5 clauses: directed landscape → 4.2; Airy sheet → 4.1; parabolic Airy line ensemble and last passage → 1.2, 3.2; geodesic → 4.3; network graph → 4.3.
Downstream use: characterisation of the Airy line ensemble by the Brownian Gibbs property (AH23; from Downstream consumers), 4 clauses: line ensemble → 1.1; avoiding law and its measurability in the data → 2.1; Brownian Gibbs property of a rate → 2.2; Airy line ensemble and its normalisations → 1.2.
Downstream use, in Lean: none of the three is statable at the pins (each needs the Walsh integral, the Airy sheet or the Brownian Gibbs property, which are README targets). A scratch file written against `Suggested.lean` states the Hariya–Yor law as the first marginal of the normalised weight and the one-point law of R₁ with `tracyWidomCDF (s + t ^ 2)`; both elaborate with no further instance or hypothesis.

Overlap check: read WienerChaosAndMalliavinCalculus, DysonBrownianMotion, MalliavinSteinAndFourthMoment, StochasticCalculus (main, and its open revision); nothing shared. The divergence of WienerChaosAndMalliavinCalculus §5 is the L² object, cited here and not redefined; DysonBrownianMotion puts the Airy line ensembles outside its scope; F₂ is owned by RandomMatrices §8.4 and the Lean copy here is a local series under this roadmap's namespace. No roadmap on main or open defines the extended Airy kernel, the Brownian Gibbs property, directed metrics, the directed landscape, the Walsh integral, the Robin heat kernel, Hopf–Cole solutions or the polymer; no library declaration at the pin does.

Source independence: 19 passages compared with 14 sources, none shared (definitions restated in the roadmap's own words; the three conditions of 4.2 and the Jensen step of 8.3 are forced by the mathematics); largest share QRV, 26 of 182 locators; contents compared with QRV: independent (its sections are the Skorokhod integral, Wick-ordered equations, randomized shifts and intersection local time; the nine layers map onto none of them in order).

Research link: Layers 1–4 are the vocabulary of Dauvergne 2025 (geodesic networks), Das–Dauvergne–Virág 2026 and Aggarwal–Huang 2026; Layers 5–9 that of Quastel–Ramírez–Virág 2025, Barraquand–Corwin–Yang 2024, Alberts–Khanin–Quastel 2014 and Amir–Corwin–Quastel 2011. It rests on the README's Downstream consumers and on the sources read.

## Not verifiable

- The journal volumes and years the References give for AH21, AH23, DDV, QRV and Dau23: only the arXiv versions were read.
- The compactness route of 6.1 through the slab and an affine isometry: the two declarations exist at the pin, the application was not elaborated.

Automatic checks set aside as false positives: four names reported as found nowhere (the Robin convergence, basis-independence, Chapman–Kolmogorov and exponential theorems) are declarations of this roadmap's own Lean file, not library names.

## Source issues

- **Misprint** in CH14 at Definition 2.2, p. 6: the source says the entrance and exit data are taken at times s and t and the complement removes a set written Λ; it should be times a and b, and the complement of D_(K,a,b); affects nothing.
- **Misprint** in Dau23 at Lemma 2.2, item 4, p. 14: the source says the skew correction is s⁻¹[(x − y)² − (x − y − sc)²]; it should be s⁻¹[(x − y − sc)² − (x − y)²], as in DOV Lemma 10.2, item 4; affects a stated result.
- **Misprint** in BCY at Definition 4.1, p. 40: the source says the boundary condition at L is the x-derivative of h equal to νZ(t, 0); it should be ∂ₓZ(t, L) = νZ(t, L), as in (101); affects nothing.
- **Misprint** in AKQ at Definition 4.1, (24), p. 11, and again in §5.1, p. 16: the source says each factor is Z(t_j, x_j; t_(j+1), t_(j+1)); it should be Z(t_j, x_j; t_(j+1), x_(j+1)); affects nothing.
- **Misprint** in QRV at Definition 34, (61), p. 28: the source says the kernel in the integral has time first and space second; it should be q(x − ·, t − ·), space first, as in (14) and (60); affects nothing.

## For the human reviewers

- Licence: DV21 (Dauvergne–Virág, arXiv:2104.08210v4) is cited as a preprint only, for six locators in 3.1, 3.2 and 4.1; the other thirteen sources are given with journals.
- Not tested: AH21 and AH23 were read as OCR text, which drops the signs in the extended Airy kernel; the sign was confirmed from PS02 (4.8) instead of from those two papers.
