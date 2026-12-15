<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35062#issuecomment-7733093483 -->
Review (claude) of 6835874

Verdict: accepted

**Source independence:** 26 passages compared with 13 sources (the definitions and remarks at the sampled locators, and the docstrings of `IsStationaryAiryLineEnsemble`, `IsSkorokhodIntegral` and `hariyaYorWeight`), none shared beyond what the mathematics forces (the three conditions of the directed landscape, the two of the Airy sheet, formulas); largest share QRV2022 and BCY2023, 20 each of 151 mentions; contents compared with both (QRV §§1–7, BCY §§1–4): independent, no run of layers follows either.

**Research link:** The layers are the definitions in which Corwin–Hammond (2014), Dauvergne–Ortmann–Virág (2022), Dauvergne (2023), Das–Dauvergne–Virág (2024), Aggarwal–Huang (2021, 2023), Quastel–Ramírez–Virág (2022), Barraquand–Corwin–Yang (2023), Alberts–Khanin–Quastel (2014) and Amir–Corwin–Quastel (2011) state their main theorems; README consumers list and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding of the first round (the Check of 1.1 on openness of strict ordering) is repaired and its repair is correct, the three small corrections and one of the two format notes are applied, and I found no new finding in the repaired passages, in the fifteen sampled targets or in the twelve `sorry`'d theorems. `Suggested.lean` elaborates with `sorry` as its only warning, no theorem closes under the one-tactic probe, every sampled locator agrees with its source, and every supplier section and library declaration cited exists where it is cited. There are three small corrections and one format note, none blocking.

## Repair of the first round, finding by finding

- **F01 (P2), the Check of 1.1 on openness: repaired.** The third Check of 1.1 now reads "On a compact Λ with Σ finite the condition is open: it is the finite intersection over i < j of the sets where L_i − L_j has a positive minimum on Λ", and a new Check "Negative control: infinitely many curves" gives Σ = ℤ≥1, Λ = [0, 1], L_i ≡ −i with the neighbour L_(N+1) = L_(N+2) ≡ −(N + 1). Recomputed: with Σ = {1, 2}, L₁ ≡ 1, L₂ ≡ 0 the sup-norm ball of radius ½ keeps M₁ − M₂ > 0; with N = 3 the neighbour (−1, −2, −3, −4, −4, −6, …) agrees with L on the curves i ≤ 3 and is not strictly ordered. The same pattern elsewhere: the bullet of 1.1 claims only "Borel" (a countable intersection of sets, each for one pair on one compact K_n), and "NC is open" in 2.1 concerns k curves on the compact [a, b]; both are the finite-and-compact case.
- **C01, the contract for DeterminantalPointProcesses §2.1: repaired.** The contract now says "§2.1 (the count form of the definition; that roadmap's scope section excludes the theory of non-Hermitian kernels, none of which is used here)". On main, §2.1 is "2.1 The definition" and the exclusion stands in the scope section, as now written.
- **C02, integration by parts and the test class in 5.3: repaired.** The route of the product theorem now uses the chain rule (WienerChaosAndMalliavinCalculus §4.3) for FΦ(ξ) with F = f(W(k₁), …, W(k_m)), f smooth and bounded with bounded derivatives, then integration by parts (§4.1, extended to 𝔻¹,² in §4.2); the divergence Check says each test functional "lies in 𝔻¹,² with derivative Σ_j ∂_jF e_j, by the chain rule". Checked against main: §4.1 states E⟪DF, h⟫ = E[F W(h)] for smooth cylinder F, §4.2 states it on 𝔻¹,², §4.3 is the chain rule for C¹ φ with bounded derivative; φ(x, y) = f(x)Φ(y) has gradient (f′Φ, f∇Φ), bounded because f, f′, Φ, ∇Φ are.
- **C03, the Walsh clause of the fourth headline: repaired.** The module docstring of `Suggested.lean` lists, under "Not statable at the pins", the identification of `F · W(h)` with the Walsh integral of `F h`, with the reason (the Walsh integral of 5.2 is not defined in the file or at the pins); the docstring of `isSkorokhodIntegral_mul` says the same. No statement changed.
- **N01, Layer 8's Dependencies in StochasticCalculus: not applied, and the reason holds.** A package carries a supplier addition as its unit alone. It is kept below as N01 for the port.
- **N02, the test class against QRV Definition 8: repaired.** 5.3 and the docstring of `IsSkorokhodIntegral` now say that QRV admit every bounded differentiable F with bounded gradient and that the C¹ class gives the same integrals by QRV Remark 9 (QRV2022 lines 550–553, read).

## C01 — The self-integral Check of 5.2 calls sums with unbounded coefficients "elementary sums", which the definition of 5.2 does not allow

A reader who checks the third Check of 5.2 against the definition above it is stuck at the first step: the definition asks each coefficient a_(n,j) of an elementary integrand to be bounded, and the step integrands of the Check have the coefficients M_(r_i)([0, 1]), Gaussian variables of variance r_i. The value I = ½(M₁([0, 1])² − 1) is right (mean 0, variance ¼ · 2 = ½ = ∫₀¹ r dr), so nothing stated is false; only the approximating sequence is not of the admitted kind. One clause repairs it: take the coefficients truncated at ±n, that is max(−n, min(n, M_(r_i)([0, 1]))); they are bounded and 𝓕_(r_i)-measurable, the energy of the difference tends to 0 in probability, and the truncated sums differ from Σ M(r_i)(M(r_(i+1)) − M(r_i)) only on the event {sup_(r ≤ 1) |M_r| > n}, whose probability tends to 0.

## C02 — In 4.2 the convergence L_ε → d is attributed to DOV Corollary 10.7, which states a uniform bound and not that convergence

In the paragraph "Rescalings" of 4.2, "that L_ε → d as ε → 0" is given as a theorem with the locator "DOV Lemma 10.2 and Corollary 10.7". DOV Corollary 10.7 (DOV2022 line 2476) is the bound |L(x, t; y, t + s) + (x − y)²/s| ≤ C s^(1/3) times logarithmic factors, with a random constant C; the convergence uniformly on bounded sets is stated in DDV §1, in the sentence after (1.2), which names that corollary as its quantitative version (DDV2024 lines 53–56). A reader who opens DOV at the locator finds no L_ε. Since the statement stays outside the roadmap nothing depends on it; the accurate pointer is "DDV §1, after (1.2); DOV Corollary 10.7 for the quantitative bound it follows from".

## C03 — 4.3 states its facts for "a function e on ℝ⁴↑", and the bullet on restrictions needs e real-valued

The section opens "Let e be a function on ℝ⁴↑ with the reverse triangle inequality" without a codomain, while `pathLength` and `IsGeodesic` in `Suggested.lean` take extended-real values, so a reader may take the bullets at that generality. The third bullet, "Restrictions of geodesics to subintervals are geodesics", then fails: let e(x, s; y, t) = −∞ when s < 0 and −(y − x)²/(t − s) otherwise. The reverse triangle inequality holds (a pair starting before time 0 contributes −∞ on the right as well), every path on [−1, 1] has length −∞ = e of its endpoints and is a geodesic, and its restriction to [0, 1] is a geodesic only when it is affine there. For real-valued e the bullet is true (if a restriction lost length, refining a partition of the whole path through the two cut times would give a sum below e(p; q)). Every example of the section and the space E are real-valued, so this is a matter of saying it: "Let e be a real-valued function on ℝ⁴↑ …".

## N01 — When the addition StochasticCalculus §8.4 is ported, Layer 8's Dependencies paragraph should name §§6.1–6.2

The unit's own `*Needs:*` line is complete (§1.2, §1.4, §6.1, §6.2, §8.2, §8.3) and no cycle arises, but the layer's Dependencies paragraph on main names only Layers 1 and 3. One sentence appended there at the port ("§8.4 also uses §6.1 and §6.2") keeps it true; the package format cannot carry it, as the repair report says.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 (route of the product theorem) | WienerChaosAndMalliavinCalculus §4.1 | yes, "4.1 Smooth cylinder functionals" | yes | E⟪DF, h⟫ = E[F W(h)] for smooth cylinder F |
| 5.3 (route) | WienerChaosAndMalliavinCalculus §4.2 | yes, "4.2 Closability and the Sobolev space" | yes | integration by parts on 𝔻¹,² |
| 5.3 (route, divergence Check) | WienerChaosAndMalliavinCalculus §4.3 | yes, "4.3 The chain rule" | yes | φ ∈ C¹ with bounded derivative, Fᵢ ∈ 𝔻¹,² |
| 5.3 (divergence Check) | WienerChaosAndMalliavinCalculus §5.1 | yes, "5.1 Definition and domain" | yes | E[FG] = E⟪DF, u⟫ on 𝔻¹,²; uniqueness under generation |
| 5.1, 5.3 | WienerChaosAndMalliavinCalculus §1.1 | yes, "1.1 Definition, existence and laws" | yes | isonormal processes |
| contracts, 1.2 | DeterminantalPointProcesses §1.1, §2.1 | yes, "1.1 Hadamard's inequality", "2.1 The definition" | yes | count form; the exclusion of non-Hermitian kernels is in its scope section |
| 1.2 | SpecialFunctionsAiry §1.1, §3.4, §3.6, §8.5 | yes, all four headings | yes | Ai, oscillatory expansion, decay on the real line, the Airy kernel |
| 1.2 | SpatialPointProcessFoundations §1.1 | yes | yes | point measures and counts |
| 1.2 | RandomMatrices §8.4 | yes, "8.4 Bulk and edge limits" | yes | F₂ and the Airy kernel process |
| 2.1, 9.1 | StochasticCalculus §1.4 | yes, "1.4 transformations" | yes | bridge law and covariance |
| 2.1 | StochasticCalculus §6.2 | yes | yes | `P(∃s ≤ t, B_s ≥ a) = 2P(B_t ≥ a)` |
| 2.1, 8.3 | StochasticCalculus Layer 8, §1.2 | yes | yes | Cameron–Martin density; Wiener measure on `C(ℝ≥0, ℝ)` |
| 2.1 | StochasticCalculus §8.4 | the package's addition; 8.1–8.3 exist on main, 8.4 is free on main and at both open heads that change that roadmap | yes | full support; reviewed below |
| 5.1, 5.2 | StochasticCalculus §1.1, §1.3, §§3.1–3.2 | yes | yes | continuous modification; filtered laws; predictable measures and the Brownian integral |
| addition §8.4 | StochasticCalculus §1.2, §1.4, §6.1, §6.2, §8.2, §8.3 | yes, all six | yes | `exists_wienerMeasure`; bridges; `brownian_strongMarkov` used at deterministic times; `brownian_reflection`; positive Cameron–Martin density; polygonal interpolation |

Dependency check output: `depcheck: 30 roadmaps, 120 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The merge order lists this roadmap directly after StochasticCalculus; the other six suppliers are roadmaps on main. No `gap:` token and no "must provide" line in any file of the package; the one planned gap has its record in `additions.json`.

## The supplier addition (StochasticCalculus §8.4, full support of Wiener measure)

Unchanged since the first round; rechecked against main. It belongs to Layer 8 (its route is the Cameron–Martin density), stands in the form of `### 8.3 constructive proof dictionary`, and 8.4 is mentioned nowhere in the supplier's README. It is stated in the supplier's generality (any probability measure on `C(ℝ≥0, ℝ)` whose coordinate process is `IsBrownianReal`). No statement of full support, small balls or tubes exists in StochasticCalculus on main or at its two open heads, in the pinned Brownian-motion files or in the open roadmaps. Route recomputed: P(sup_[0,δ] |B| ≥ ε/4) ≤ 2 · 2P(B_δ ≥ ε/4); the event is symmetric under B ↦ −B, so either sign of the end increment keeps at least half of 1 − 4P(B_δ ≥ ε/4); from a grid position in (−ε/2, ε/2), say p ≥ 0, a nonpositive increment of size < ε/4 lands in (p − ε/4, p] ⊂ (−ε/4, ε/2) and stays within ε/2 + ε/4 in between. Numerical Check: δ = 1/16 gives B_δ ≥ ¼ iff N ≥ 1, 0.1587; 4 × 0.1587 = 0.635; (½ × 0.365)^16 > 0. Negative control: {ω(0) > 1} is open and null. Its Lean declaration elaborates on its own with `sorry` as the only warning; `brownian_fullSupport` is not declared in the supplier's `Suggested.lean`. No record line, no gap wording, no source line (the statement is derived from the cited sections, and the derivation is in the route).

## Adversarial table

Rows of the first round that carry computed values and whose text is unchanged were relied on; the rows below are the repaired passages, the sampled targets, the headline theorems and the three corrections, recomputed in this round.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Check, open for Σ finite and Λ compact | Σ = {1, 2}, L₁ ≡ 1, L₂ ≡ 0 | min(L₁ − L₂) = 1; radius-½ ball keeps M₁ − M₂ > 0 | true | none |
| 1.1 negative control | Σ = ℤ≥1, L_i ≡ −i, N = 3 | neighbour (−1, −2, −3, −4, −4, −6, …), M₄ − M₅ = 0 | not open, as stated | none |
| 1.1 Check on Λ = ℝ | n = 2, t = 3 | 1/10 − 1 = −0.9 < 0; equal to L₁ on \|t\| ≤ n | true | none |
| 1.2 kernel, convergence and blow-up | s < t bound; t ↓ s | ∫_(−∞)^0 e^(u(t−s)) du = 1/(t − s); ∫₀^∞ e^(−vδ)/(2π√v) dv = (4πδ)^(−1/2) | as stated | none |
| 1.2 Check, K_Ai(x, x) at −∞ | Ai′(x)² − x Ai(x)² with the oscillatory expansions | (√\|x\|/π)(cos² + sin²) = √(−x)/π | true | none |
| 1.2 one-point laws of R₁, ℒ₁ | P(A₁(t) − t² ≤ s); P(2^(−1/2)R₁ ≤ s) | F₂(s + t²); F₂(√2 s + t²) | true | none |
| `IsStationaryAiryLineEnsemble.measure_le` | P = 0; m = 0; k = 0 term of `tracyWidomCDF`; scratch corollary for R₁ | `IsDeterminantal.isProbabilityMeasure` excludes P = 0; 0 × 0 determinant is 1; the corollary P(A₁(t) − t² ≤ s) = F₂(s + t²) elaborates and follows by rewriting | not vacuous; usable | none |
| `avoidingAcceptance_pos` | k = 0; f = ⊥ somewhere; touching data | set is everything, measure 1; excluded by `hgf` (g t < f t forces f t ≠ ⊥); excluded by `ha` | true | none |
| 2.1 Checks | flat barrier at −1; variance at time t | e^(−2·1²), Z = 1 − e^(−2) = 0.865; θ(b − a)u(1 − u) = θ(t − a)(b − t)/(b − a) | true | none |
| 2.2 Check, Σ = {1} | Cov(X(t), B(r)), r ≤ a and r ≥ b | r − r − u(r − r) = 0; (t − a) − u(b − a) = 0 | independent of 𝓕_ext | none |
| 2.2 Check, rate | rate-2 motion at ½ given 0 at 0, 1 | 2 · ¼ = ½ ≠ ¼ | true | none |
| 3.1 `isNegativeDirectedMetric_dirichletMetric` | p = q; one leg back in time; chain (0,0), (1,1), (2,2); q = (0,1) | 0 + e = e; ⊥ + real = ⊥; −2 = −1 − 1; 0 − 4 = −4 < −2 | true | none |
| 3.1 Check, back in time | p = (0,0), q = (0,1), r = (5,½) under the rule "0" | 0 + 0 > −25/(½) = −50 | rule excluded | none |
| 3.1 Check, E finer | f_n(r) = max(0, 1 − nr) | f_n(a + b) ≤ f_n(a); f_n = 0 for r ≥ 1/n; sup f_n(t − s) = 1 | true | none |
| 3.2 Checks | (2t, t); (t, 2t); lines 0, 0, 2t; one-point path (0,3) → (0,2) | 1 + t₁ ≤ 2 at t₁ = 1; 2 − t₁ ≤ 2 at t₁ = 0; 2 at t₃ = t₂ = t₁ = 0; 0 | true | none |
| 3.2 Check, Brownian | E max of two independent N(0, t) | √(t/π) | true | none |
| 4.2 one-point law | scale σ = (t − s)^(1/3) | σ(T − (y − x)²/σ⁴) = σT − (y − x)²/(t − s) | DDV (1.1) | none |
| 4.2 Check, skew sign | x = y = t = 0, s = c = 1 | DOV form: L(0,0;1,1) + 1 ~ T; Dau23 form: − 1 ~ T − 2 | slip in Dau23 is real | none |
| 4.2 locator for L_ε → d | DOV Corollary 10.7 as read | a bound with s^(1/3) log factors, no L_ε | follows from it; stated in DDV §1 | C02 |
| 4.3 `isGeodesic_dirichletMetric_iff` | affine γ; γ off the segment at r; scratch use at s = 0, t = 1, r = ½ | Σ slope² Δt_i = (Δx)²/(t − s); strict Cauchy–Schwarz at {s, r, t}; γ(½) = γ(0) + ½(γ(1) − γ(0)) elaborates | true both ways | none |
| 4.3 Check, parabola | uniform partition, n pieces | −n⁻³ Σ(2i − 1)² = −(4n² − 1)/(3n²) ↓ −4/3 < −1 | true | none |
| 4.3 bullet on restrictions | e = −∞ for s < 0, Dirichlet otherwise, path on [−1, 1] | whole path: −∞ = −∞; restriction to [0, 1] geodesic only if affine | needs e real-valued | C03 |
| 5.1 Checks | r = 1, r′ = 3, φ = 1 on [0,1], ψ = 1 on [0,2]; dyadic sums | min(1,3) · 1 = 1; mean 2^(n/2)√(2/π), variance 1 − 2/π | true | none |
| 5.1, datum independent of the later noise | a linear combination of W(φ₁), W(φ₂) | it is W(a₁φ₁ + a₂φ₂), independent of 𝓕₀; Cramér–Wold gives joint independence | true | none |
| 5.2 Check, self-integral | I = ½(M₁² − 1); coefficients of the step integrands | mean 0, variance ½ = ∫₀¹ r dr; coefficients N(0, r_i), unbounded | value true; sums not elementary | C01 |
| 5.3 `isSkorokhodIntegral_mul` | h = 0; K = 0, F ≡ 1; F = W(h) | 0; Stein's identity; W(h)² − 1 ≠ W(h)², excluded by h ∈ Kᗮ | true | none |
| 5.3 route after repair | φ(x, y) = f(x)Φ(y), f = sin, Φ = arctan | gradient (cos x · arctan y, sin x/(1 + y²)), bounded by π/2 and 1 | chain rule of §4.3 applies | none |
| 6.1 form and coercivity | −u″ = λu with the Robin conditions | ∫u′w′ = νu(L)w(L) − μu(0)w(0) + λ⟨u, w⟩, so q = λ⟨u, w⟩; q + c‖·‖² ≥ ½‖u‖²_H¹ | true | none |
| 6.1 `tendstoUniformlyOn_robinHeatKernel` | negative eigenvalue on [t₁, ∞); arbitrary enumeration; L ≤ 0 | tail has λ_n ≥ Λ ≥ 0, e^(−λt/2) ≤ e^(−λt₁/2); finitely many n below Λ; no `HilbertBasis ℕ` of the zero space | true | none |
| 6.1 exponential eigenfunction | μ = ν = c; ν = −c | eigenvalue −c², factor e^(c²t/2); ce^(cL) ≠ −ce^(cL) | true | none |
| 7.1 second-moment classes | δ_x datum | ∫₀^r (4πκ(r − s))^(−1/2) ds < ∞, mean g_(κr)(0), E Z² ≥ (2πκr)^(−1) | unbounded, as stated | none |
| 7.1 Checks | β = 0 with δ, constant and e^(cy) data | g_(κr)(x − x₀); c; e^(c²κr/2)e^(cx) | true | none |
| 7.2 kernel | variances αt, t | (2πt√α)^(−1) exp(−z₁²/(2αt) − z₂²/(2t)) | true | none |
| 8.1 Hopf–Cole algebra | h = (κ/λ) log Z | (κ/2)h_xx + (λ/2)h_x² = (κ²/(2λ))Z_xx/Z = h_t | true | none |
| 8.1 Checks | (κ, −λ, −σ); h₀ = xN²; σ = 0, h₀ = cx | same Z and β; E e^(2xN²) = ∞ iff x ≥ ¼; h = cx + c²t/2, slope c = u − ½ | true | none |
| 8.2 | F_T against F_KPZ; scaled form | P(z ≤ p e^(s − T/24)); ACQ Corollary 1.3 has F_T(T^(1/3)s) → F_GUE(2^(1/3)s); Jensen gives mean ≤ T/24 | true | none |
| 8.3 `integrable_hariyaYorWeight` | u = v = 0; u + v = 0; 0 < 2m < 1; general | 1; e^(u²L); A^(2m) ≤ 1 + A, E A = e^L − 1; E e^(−2vD_L) = e^(4v²L), E e^(−2mD_s) = e^(4m²s) | true | none |
| 8.3 drift form and moments | product of Cameron–Martin densities; E[e^(pB₁(x)) 𝒲] | e^(−v(B₁ − B₂)(L)) e^(−v²L); ≤ e^(p²x)(E 𝒲²)^(1/2) | BCY (9); true | none |
| 9.1 Checks | β = 0; mean | bridge densities; ∏ g = g_(t−s)(y − x) × bridge density | true | none |
| addition §8.4 | {ω(0) > 1}; ε = T = 1, δ = 1/16 | measure 0; 0.635 < 1, (0.1825)^16 > 0 | true | none |

## Headline theorems, padding, signatures

Headlines of the summary: the Airy one-point law (stated, `IsStationaryAiryLineEnsemble.measure_le`); positivity of avoiding bridges (stated, `avoidingAcceptance_pos`); the Robin heat kernel (stated in five theorems: existence of an eigenbasis, uniform convergence, independence of the basis, Chapman–Kolmogorov, the exponential eigenfunction); the Skorokhod integral (uniqueness and the product value stated; agreement with the divergence and with the Walsh integral named in the module docstring as not statable, each with its missing carrier; correct at the pin, whose Malliavin files are `Isonormal`, `Cylinder` and `WickPower`, with no divergence and no Walsh integral); the Dirichlet metric and its geodesics (stated); the Hariya–Yor weight (stated). No statable headline is absent and none goes through a stand-in.

One-tactic probe on a copy of the file, all twelve theorems, with `first | rfl | simp | infer_instance | (constructor <;> simp) | aesop | simp [the file's definitions]`: none closes. By reading, none restates a definition, mirrors a Check, computes a small value or treats a boundary case. No padding.

Elaboration: `lake env lean` on `packages/KPZUniversalityClassDictionary/Suggested.lean` from the content repository gives twelve `declaration uses sorry` warnings and nothing else. No `set_option`, no `lemma`, no sorry'd data, no line over 100 characters, no machine path in any file of the folder. `#check @name` for all 24 declarations: each elaborated type matches its README statement; the three section variables of the Skorokhod block appear in `IsSkorokhodIntegral`, `IsSkorokhodIntegral.ae_eq` and `isSkorokhodIntegral_mul`; nothing changed since the first round but docstrings. All 24 backticked names the README gives as its own are declared; the four Robin names a search of the libraries does not find are this file's own declarations and elaborate; `brownian_fullSupport` is declared by the addition.

## Duplication and ownership

Library declarations opened at the pins: `TauCeti.IsDeterminantal` with its fields `ae_det_nonneg` and `lintegral_factorialCountMoment` and the theorem `IsDeterminantal.isProbabilityMeasure` (`TauCeti/Probability/Determinantal/PointProcess.lean`); `TauCeti.IsIsonormal`, `TauCeti.isonormalSigma`, `TauCeti.gaussianL2` (a submodule of `Lp ℝ 2 P`, so "`= ⊤`" is the generation hypothesis as the README reads it), `TauCeti.exists_isIsonormal` (`TauCeti/Probability/Malliavin/Isonormal.lean`); `TauCeti.cylinderGrad`; `TauCeti.standardBrownianBridgeMeasure` on `C(unitInterval, ℝ)`; `TauCeti.brownianBridgeMeasure` on `Set.Iic T → ℝ`; `TauCeti.wienerMeasure` on `C(ℝ≥0, ℝ)`; `TauCeti.Probability.IsFilteredPreBrownianReal`, `TauCeti.Probability.IsItoIntegral`, `TauCeti.Probability.isItoIntegral_unique`, `TauCeti.BrownianIntegrable.exists_isItoIntegral`; `TauCeti.W1p.intervalTraceL`, `TauCeti.W1p.intervalRepresentativeL`, `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith_of_affineIsometryEquiv`, `TauCeti.isLipschitzDomainWith_setOf_fst_mem_Ioo`; `IsCoercive.formOperator`, `IsCoercive.exists_hilbertBasis_formOperator`; `TauCeti.PDE.mixedEigenvalue_laplacian_intervalDomain_empty`; `TauCeti.heatKernel`, `TauCeti.gaussWeierstrass`; `TauCeti.Probability.IsFilteredPreBrownianReal.isBrownianReal_sub_mul_min_tilted_mul_eval`; `Real.airyAi`. Mathlib: `ContinuousMap.measurableSpace`, `ContinuousMap.borel_eq_iSup_comap_eval` (second countable X and Y, locally compact X, regular Y, as the README says), `ProbabilityTheory.IsBrownianReal`, `ProbabilityTheory.IsPreBrownianReal`, `ProbabilityTheory.gaussianPDFReal`, `jacobiTheta₂_functional_equation`, `MeasureTheory.Filtration.predictable`, `UniformOnFun`, `MeasureTheory.Measure.tilted`. All exist. The pinned libraries have no Tracy–Widom function, directed metric, Robin kernel, Walsh integral or L¹ Skorokhod integral, so none of the twelve theorems is already proved.

Roadmaps: a search of main and of the open heads for the directed landscape, Brownian Gibbs, the Airy sheet, directed metrics, the Walsh integral, space-time white noise, the stochastic heat equation, the Robin heat kernel, the Hariya–Yor law and directed polymers finds no other owner. The Skorokhod integral appears in WienerChaosAndMalliavinCalculus as the divergence on its L² domain, which this roadmap cites and does not restate; the L¹ form with a fixed basis is defined only here. `tracyWidomCDF` is a local copy, in this roadmap's namespace and said to be one, of the object RandomMatrices §8.4 owns. The list of packages under review names no other package on the subject. No dropped id, no second copy, no other pull request changing this roadmap, no second adder of StochasticCalculus §8.4.

Overlap check: read WienerChaosAndMalliavinCalculus, DysonBrownianMotion, MalliavinSteinAndFourthMoment, StochasticCalculus; nothing shared (the divergence stays with WienerChaosAndMalliavinCalculus and is cited; Airy line ensembles are outside DysonBrownianMotion by its own scope section; StochasticCalculus owns Wiener measure and receives §8.4).

## Verified sound

- Principles: a dictionary of definitions with the elementary theorems they carry; no route-specific shortcut, no re-planned roadmap, a single direction of supply, no algorithm, no copied passage, no sorry'd data, no `set_option`. The layers are named by their mathematics; two strands (Layers 1–4 and 5–9) whose internal order the `*Needs:*` lines force.
- Sources, the fifteen sampled targets, each locator read in the cached text: 1.1 (CH2014 Definition 2.1); 1.2 (AH2021 Definitions 2.6–2.7; AH2023 Definitions 2.3–2.4 and Lemma 2.5; PS2002 (4.8)–(4.9); CH2014 Theorem 3.1; DOV2022 §1, p. 3); 2.2 (CH2014 Definition 2.2; AH2023 Definition 2.2); 3.1 (DDV2024 Definition 3.1, §1, (1.1), §3 p. 17; DV2021 §1.3 and Example 1.6); 3.2 (DOV2022 (1); Dau2023 (13); DV2021 (1.2)); 4.2 (DOV2022 Definitions 1.4 and 10.1, Lemma 10.2 items 4–5, Corollary 10.7; DDV2024 Definition 3.2, (1.1), (1.2); Dau2023 Definition 2.1 and Lemma 2.2); 4.3 (DDV2024 (1.3); Dau2023 (2), (10), §1 p. 3); 5.1 (QRV2022 §2.1; DQS2011 Definition 2.1, (2.1), Proposition 2.5, (2.5), Proposition 2.6); 6.1 (BCY2023 Definition 4.1, (100)–(101); CS2018 Definition 2.5); 7.1 (AKQ2014 (14), (15), (18), (19), Theorem 3.1; CS2018 Proposition 2.7 with (2.11); BCY2023 §4.1 after (101); ACQ2011 (1.5); QRV2022 (18), Theorem 6); 7.2 (QRV2022 Definition 1, (2)–(4), Definition 34, Theorem 4); 8.1 (BCY2023 §1.4; ACQ2011 (1.1), (1.4)–(1.6); CS2018 (2.5)–(2.6), Remark 2.6; QRV2022 (12)–(13)); 8.2 (QRV2022 Theorem 5; ACQ2011 (1.9)–(1.13), Corollary 1.3, Proposition 1.4); 8.3 (BCY2023 Definition 1.7 with (8)–(10), Theorem 1.8, the paragraph on u + v ≥ 0 and L = 1, Conjecture 4.2); 9.1 (AKQ2014 Definition 4.1, Lemma 4.2, §§5.1–5.2; QRV2022 Theorem 3). One locator names a consequence rather than the statement (C02); no other slip. The author flagged no locator as unverified. Every cited work is in the manifest, with no local path.
- Checks: the Checks of the fifteen sampled sections and of 2.1, 4.1 and 5.2–5.3 recomputed (table above); all true, and each separates a plausible wrong variant.
- Downstream use: the Brownian Gibbs property of the rate-one Airy line ensemble (CH2014 Theorem 3.1; the consumers list, "Layers 1–2"), 5 clauses: line ensemble → 1.1; stationary, parabolic and rate-one ensembles → 1.2; avoiding law with extended-real barriers → 2.1 with StochasticCalculus §8.4; its measurability in the data → 2.1; the conditional-expectation identity → 2.2 with Mathlib `MeasureTheory.condExp`.
- Downstream use: stationarity of the Hariya–Yor law for the open KPZ equation (BCY2023 Theorem 1.8; the consumers list), 7 clauses: noise on ℝ × [0, L] with a filtration → 5.1; Walsh integral → 5.2; Robin kernel with μ = u − ½, ν = ½ − v → 6.1; mild solution from a random datum measurable at t₀ → 7.1; Hopf–Cole solution → 8.1; the stationarity notion with its class and data condition → 8.1; the law and its exponential moments → 8.3.
- Downstream use: geodesic networks of the directed landscape (Dau2023; the consumers list), 5 clauses: last passage across the parabolic ensemble → 3.2 and 1.2; Airy sheet → 4.1; landscape → 4.2; length and geodesics → 4.3; network graph → 4.3.
- In Lean these three statements need carriers that are README definitions by design (the avoiding law, mild solutions, the landscape). What the file's carriers do support was tried in two scratch statements against the file: the one-point law of the parabolic ensemble, P(A₁(t) − t² ≤ s) = F₂(s + t²), and the midpoint of a Dirichlet geodesic on [0, 1]; both elaborate and follow from the stated headlines with no further hypothesis, instance or coercion.

Source independence: 26 passages compared with 13 sources (the definitions and remarks at the sampled locators, and the docstrings of `IsStationaryAiryLineEnsemble`, `IsSkorokhodIntegral` and `hariyaYorWeight`), none shared beyond what the mathematics forces (the three conditions of the directed landscape, the two of the Airy sheet, formulas); largest share QRV2022 and BCY2023, 20 each of 151 mentions; contents compared with both (QRV §§1–7, BCY §§1–4): independent, no run of layers follows either.

Research link: The layers are the definitions in which Corwin–Hammond (2014), Dauvergne–Ortmann–Virág (2022), Dauvergne (2023), Das–Dauvergne–Virág (2024), Aggarwal–Huang (2021, 2023), Quastel–Ramírez–Virág (2022), Barraquand–Corwin–Yang (2023), Alberts–Khanin–Quastel (2014) and Amir–Corwin–Quastel (2011) state their main theorems; README consumers list and the sources read.

## Not verifiable

- Dau2023 Definition 2.11, DV2021 Definition 1.22, DOV2022 Remark 8.1 and Proposition 8.2, QRV2022 Lemma 25, Proposition 12 and Theorems 2–3, AH2023 Lemma 4.8 and Lemma 21.1: located under the cited numbers with the right subjects, their statements not read in full in this round (all cited for results the README leaves outside).
- The journal data of the reference list (volumes and years, some 2025 and 2026) and the agreement of the arXiv numbering with the journal versions: the arXiv texts do not carry them; the README cites the arXiv versions by number.
- The extractions of AH2021 and AH2023 are recognised from page images; signs and subscripts in their Definitions 2.6 and 2.3 are partly lost, and the kernel was confirmed through the surviving exponent e^(u(t−s)), the case split and PS2002 (4.8).
- Ownership against open pull requests was checked through the search of their heads, and by reading StochasticCalculus at its two open heads; the other open roadmaps were not read in full.

## Source issues

- **Misprint** in Dau2023 at Lemma 2.2, item 4, printed p. 14: the source says the skew correction is s⁻¹ times (x − y)² minus (x − y − sc)²; it should be the opposite difference, as in DOV Lemma 10.2 item 4, so that one-point laws match; affects a stated result.
- **Misprint** in ACQ2011 at (1.11), printed p. 3: the source says the integral equation for Z has a plus sign before the stochastic integral; it should be a minus sign, to agree with (1.5) and the series (1.8); affects nothing.
- **Misprint** in BCY2023 at Definition 4.1, the display (SHE) for the boundary at x = L, printed p. 40: the source says the x-derivative of h at L equals ν times Z(t, 0); it should be the x-derivative of Z at L equals ν times Z(t, L), as in (101); affects nothing.

## For the human reviewers

- Licence and bibliography: the reference list gives journal volumes for AH21, AH23, DDV, QRV and Dau23 (some dated 2025–2026) that the arXiv texts read do not confirm; see the References section of `packages/KPZUniversalityClassDictionary/README.md`.
- Scope: BCY Theorem 1.8, which 8.3 serves, is proved in the source modulo its Conjecture 4.2 for general u, v (BCY2023 line 396); the README says so and keeps it outside.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6835874f6a81339ae34516f398efa1dda39cf462", "job": "REV-PKG-KPZUniversalityClassDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
