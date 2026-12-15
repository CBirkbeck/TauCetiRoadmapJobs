# Review of KPZUniversalityClassDictionary (pull request #6444 at 2f4ea7a)

**Verdict:** accepted. There are no findings. Two small corrections and one format note follow; none of them blocks.

**Summary.** The seeded source sample, all six headline statements and the Checks recompute correctly against the sources and by independent computation. The Lean file elaborates with only `sorry` warnings. No theorem closes with a single tactic. The StochasticCalculus §8.4 supplier addition is true, sits at the end of Layer 8, and has a sound route. Two locators point at the wrong item of the source.

## C01 — The one-dimensional polymer's chaos description is QRV Theorem 4, not Theorem 3

Two places cite QRV Theorem 3 for the continuum directed random polymer of 9.1:

- README 9.1: "its description as a Gaussian multiplicative chaos over Brownian bridges (QRV Theorem 3)".
- Scope and ownership: "the randomized-shift description of the polymer (QRV Theorem 3)".

QRV Theorem 3 (p. 6) is the GMC representation for the planar Wick-ordered equation, stated in the notation of its Theorem 2. That polymer is not an object of this roadmap. The one-dimensional statement is QRV Theorem 4 (p. 7). It gives:

- the solution of (13) as a limit of Wick exponentials over a Brownian bridge;
- its agreement with the Itô solution;
- the identification of the polymer with the AKQ polymer;
- the shift representation (15).

Fix: cite "QRV Theorem 4 and (15)" in both places.

## C02 — The semidiscrete metric is DV21 Example 1.5; (1.2) is its path length

README 3.2 says "the semidiscrete metric of DV21 (1.2)" twice: in the composition bullet and in Examples. DV21 defines the semidiscrete metric in Example 1.5 (p. 8). Display (1.2), just after it, is the length |π|_f of a path in that setting. Fix: "DV21 Example 1.5, with (1.2) the length of a path".

## N01 — StochasticCalculus §8.4 names no source

The added §8.4 proves full support of Wiener measure by its own route and gives no source. Its last sentence is the full support of the standard Brownian bridge law on paths vanishing at both ends. That is CH14 Corollary 2.10 (p. 8), which this roadmap already lists and which 2.1 relies on. Adding that locator to the §8.4 statement would tie the supplier contract to the source that 2.1 uses.

## Verified sound

**Adversarial table.** One row per sampled target, per headline and per target a remark touches.

| statement | instances tried | values computed, README / Lean side | values computed, independent side | result | change |
|---|---|---|---|---|---|
| 1.1 line ensemble space (CH14 Def. 2.1, p. 5) | index set ℕ against an interval Σ of ℤ; compact-open topology | ℕ-indexed curves in C(ℕ×ℝ, ℝ), compact-open Borel | Σ an interval of ℤ, compact-open, Borel; non-intersecting a.s. | match | none |
| 1.2 extended Airy kernel (AH21 Def. 2.6, p. 9) | branch t ≤ s; branch s < t | t ≤ s: ∫₀^∞ e^(−u(s−t))AiAi; else −∫_(−∞)^0 | rendered page: s ≥ t gives ∫₀^∞ e^(u(t−s)); s < t gives −∫_(−∞)^0; PS02 (4.8) transpose | match | none |
| Headline: Airy one-point law | one time, window m = 1, threshold s | K(t,x;t,y) = ∫₀^∞Ai(x+u)Ai(y+u)du = K_Ai; no point above s ⇔ A₁(t) ≤ s | void probability (s,∞) = det(I − K_Ai) = F₂(s), RandomMatrices §8.4 | true | none |
| `tracyWidomCDF` | k = 0 term; large k | k = 0: empty determinant 1, Fin 0 → ℝ has mass 1 | Hadamard: k-th term ≤ k^(k/2)C^k/k!, summable | true | none |
| 2.1 Brownian bridge (CH14 Defs 2.2–2.3, pp. 5–6) | rate θ, endpoints (a,x), (b,y), time t ∈ (a,b) | √(θ(b−a))·X(u), u = (t−a)/(b−a): variance θ(t−a)(b−t)/(b−a) | rate-θ bridge variance from (a,x) to (b,y): θ(t−a)(b−t)/(b−a) | match | none |
| 2.1 Check, acceptance | k = 1, θ = 1, [0,1], x = y = 0, f ≡ +∞, g ≡ −1 | 1 − e^(−2) ≈ 0.8647 | CH14 Lemma 2.11: P(min < −1) = e^(−2·1²/1) | match | none |
| Headline: avoiding bridges, positivity | k = 0; k ≥ 1 | k = 0: whole space, mass 1; k ≥ 1 needs a tube around ordered paths | uniform gap by compactness and continuity into EReal; StochasticCalculus §8.4 full support | true | none |
| 2.2 rate-2 normalisation (AH23 Defs 2.1–2.2, Lemma 2.5) | θ = 2, B(0) = B(1) = 0, time ½ | Var B(½) = 2·¼ = ½ | rate-θ bridge variance θ·u(1−u) at θ = 2, u = ½: ½ | match | none |
| 3.1 Dirichlet triangle (DV21 §1.3; DDV Def. 3.1, p. 17) | (0,0)→(1,1)→(2,2); bent path via (2,1) | straight: −1 − 1 = −2 = d((0,0),(2,2)) | bent path (0,0)→(2,1)→(2,2) gives −4 < −2; Cauchy–Schwarz | true | none |
| Headline: Dirichlet directed metric | pairs with s ≥ t; ⊥ + x | ⊥ off time-increasing pairs; never ⊤; ⊥ + x = ⊥ in EReal | all triangle cases reduce to Cauchy–Schwarz or ⊥ ≤ · | true | none |
| 3.2 last passage (DV21 Ex. 1.5, (1.2); DOV (1), p. 2) | two lines, time t | E max(B₁(t), B₂(t)) = √(t/π) | max of iid N(0,t): √t·E max(N,N′) = √(t/π) | match | none |
| 4.1 Airy sheet scaling (DOV Def. 1.2, p. 3; DDV Def. 3.2, p. 18) | scale s > 0 | S_s(x,y) = sS(x/s², y/s²) | DOV §1, p. 5, same; Dirichlet metric fixed by both rescalings | match | none |
| 4.2 skew invariance (DOV Def. 10.1, Lemma 10.2) | x = y = t = 0, s = c = 1 | L(0,0;1,1) + 1, law F₂ | TW − 1 + 1 = F₂; Dau23 Lemma 2.2(4) sign would give F₂(· + 2) | README right | none |
| 4.3 path length (DDV (1.3); Dau23 (2), Def. 2.11) | parabola r ↦ r² on [0,1], uniform n-partition | −(4n²−1)/(3n²) → −4/3 | −n⁻³Σ(2i+1)² = −(4n²−1)/(3n²); −∫₀¹(2r)²dr = −4/3 | match | none |
| Headline: straight geodesics | non-affine path; affine path | partition {s, r, t} with (r, γr) off chord: sum strictly below d(endpoints) | strict Cauchy–Schwarz; affine: every sum = −v²(t−s) | true | none |
| 5.1 white noise not a measure (DQS Def. 2.1, Prop. 2.5; QRV §2.1) | dyadic partition of [0,1] into 2ⁿ cells | variation mean 2^(n/2)√(2/π) → ∞, variance 1 − 2/π | E\|W(A)\| = √(2\|A\|/π) on cells of size 2⁻ⁿ, summed over 2ⁿ cells | match | none |
| 5.2 Walsh Check | ∫₀¹ M dM, M Brownian on [0,1] | ½(M₁² − 1), variance ½ | E[(N² − 1)²]/4 = 2/4 = ½ | match | none |
| 5.3 Skorokhod test class (QRV Def. 8, Rem. 9, Def. 10, Prop. 12(1)) | README class against QRV class | bounded C¹, bounded derivative | QRV: bounded differentiable, bounded gradient; Remark 9: smaller class suffices | match | none |
| Headline: `isSkorokhodIntegral_mul` | F bounded noise functional, h ⊥ K | integral of (F⟨eₙ,h⟩)ₙ is F·W(h) | condition on σ(W\|K); ⟨h, e_j − k_j⟩ = ⟨h,e_j⟩ for h ⊥ K | true | none |
| Headline: Skorokhod uniqueness | S, S′ noise-measurable with equal pairings | S = S′ a.s. | σ(ξ_j) = σ(W) mod null sets for a Hilbert basis | true | none |
| 6.1 Robin data (BCY Def. 4.1, (100)–(101), p. 40) | BCY (u, v); CS18 (A, B) | μ = u − ½, ν = ½ − v; CS18 μ = A, ν = −B | BCY µ = u − 1/2, ν = −(v − 1/2); CS18 (2.9) | match | none |
| Headline: Robin heat kernel | μ = ν = c, eigenfunction e^(cx) | factor e^(c²t/2) | f′ = cf at both ends, f″ = c²f; orthogonal to other eigenfunctions | true | none |
| Headline: Robin uniform convergence | finitely many λ < 0; t ≥ t₁ > 0 | uniform on [t₁, ∞) | tail ≤ ΣC²e^(−λₙt₁/2), finitely many negative terms | true | none |
| 7.1 δ initial data (BCY (100); CS18 Def. 2.5, Prop. 2.7; AKQ (18)–(19)) | δ₀ data, time r > 0 | E Z(r,x)² ≥ (2πκr)⁻¹ | Jensen with mean g_(κr)(0) = (2πκr)^(−1/2), squared | match | none |
| 7.1 Check | μ = ν = c, data e^(cx) | Z = e^(c²κr/2)e^(cx) | (κ/2)∂²e^(cx) = (κc²/2)e^(cx) | match | none |
| 7.2 planar kernel (QRV Def. 1, Def. 34) | parameter α > 0, time t | normaliser (2πt√α)⁻¹ | √(2παt)·√(2πt) = 2πt√α | match | none |
| 8.1 Hopf–Cole constants (ACQ (1.1), (1.4)–(1.5)) | κ = 1, λ = −1, σ = 1 | h = −log Z, β = −1 | ACQ (1.5): ∂Z = ½Z″ − ZẆ | match | none |
| 8.1 data condition | L > ¼, h₀(x) = xN², N standard normal | E e^(2xN²) = ∞ iff x ≥ ¼ | E e^(aN²) = (1−2a)^(−1/2) for a < ½, infinite at a = 2x ≥ ½ | match | none |
| 8.2 one-point law (ACQ (1.9)–(1.13), Cor. 1.3, Prop. 1.4) | T = 1 | F₁(s) = F_KPZ(1, 0.399·e^(s−1/24)) | T/4! = 1/24; (2π)^(−1/2) = 0.3989 | match | none |
| Headline: Hariya–Yor weight (BCY Def. 1.7, (8)–(10)) | L > 0, first moment of A | E[A] = e^L − 1, A = ∫₀^L e^(−(B₁−B₂)) | E e^(−(B₁−B₂)(s)) = e^s, integrated to e^L − 1; Cauchy–Schwarz and Jensen for other powers | true | none |
| 9.1 CDRP (AKQ Def. 4.1, §§5.1–5.2, Thm 3.1, Lemma 4.2) | β = 0 | Z(x,0;1,∗) = ∫g₁ = 1; bridge densities | AKQ: at β = 0 the path law is Wiener measure, total mass 1 | match | none |
| StochasticCalculus §8.4 (`brownian_fullSupport`) | tube δ = 1/16, 16 steps | P(N ≥ 1) ≈ 0.1587, 4P ≈ 0.635, (½·0.365)^16 > 0 | reflection P(sup ≥ a) = 2P(B ≥ a); sign symmetry halves | true | N01: add CH14 Cor. 2.10 |
| QRV polymer locator (9.1, Scope) | Theorem 3 against Theorem 4 | README cites Theorem 3 | Theorem 3 planar (p. 6); Theorem 4 with (15) is the 1D CDRP (p. 7) | wrong locator | C01: cite Theorem 4 and (15) |
| DV21 semidiscrete metric locator (3.2) | (1.2) against Example 1.5 | README cites (1.2) | Example 1.5 defines the metric (p. 8); (1.2) is path length | wrong locator | C02: cite Example 1.5 |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpecialFunctionsAiry §1.1, §3.4, §3.6, §8.5 | yes | yes | Ai, oscillatory expansions, tail bound Ai(x) ≤ Ai(0)e^(−(2/3)x^(3/2)), Airy kernel bounds |
| 1.2 | DeterminantalPointProcesses §1.1, §2.1, §2.4 | yes | yes | Hadamard, count-form definition, void series on bounded windows; README route passes to (s, ∞) |
| 1.2 | SpatialPointProcessFoundations §1.1 | yes | yes | point measures |
| 1.2 | RandomMatrices §8.4; §8.3 for a Check | yes | yes | F₂ = det(I − K_Ai) on L²(s,∞); one-time count laws |
| 2.1 | StochasticCalculus §1.4, §6.2 | yes | yes | bridge law and covariance; reflection |
| 2.1 | StochasticCalculus §8.4 | added here | yes | full support; Lean `brownian_fullSupport` elaborates |
| 5.1 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes | `IsIsonormal`, `isonormalSigma`, existence, laws |
| 5.1 | StochasticCalculus §1.1, §1.3 | yes | yes | continuous modification; filtered Brownian motion |
| 5.2 | StochasticCalculus §§3.1–3.2 | yes | yes | predictable measure; completion and `IsItoIntegral`; #6410 keeps both |
| 5.3 | WienerChaosAndMalliavinCalculus §§4.1–4.3, §5.1 | yes | yes | cylinder IBP, 𝔻^(1,2), chain rule; divergence predicate, unique under generation |
| 8.3 | StochasticCalculus §1.2, Layer 8 | yes | yes | Wiener measure; Cameron–Martin and tilting |
| 9.1 | StochasticCalculus §1.4 | yes | yes | bridge map for the β = 0 Check |

- Seeded sample: 15 targets against 14 sources. The only locator errors are C01 and C02.
- Lean: 24 declarations (12 definitions, 12 theorems). The file elaborates with 12 `sorry` warnings, no errors and no `sorry`'d data. The supplier file elaborates the same way.
- One-tactic probe (`rfl`, `simp`, `norm_num`, `positivity`, `aesop`): 0 of 12 theorems close.
- Every Tau Ceti and Mathlib declaration named in the README and Lean resolves at the pins.
- Supplier citations: 12 rows. All resolve on main and state what is used.
- Locators by source: QRV 26, BCY 23, DOV 18, AH23 16, AKQ 14, ACQ 13, DDV 13, Dau23 12, CS18 12, CH14 11, DQS 8, AH21 6, DV21 6, PS02 4.
- Remarks: 0 findings, 2 corrections, 1 format note.

Downstream use: `IsStationaryAiryLineEnsemble.measure_le` → 1.2 Checks and 4.1, whose Airy sheet needs 1.2.
Downstream use: `avoidingAcceptance_pos` → 2.2, whose Brownian Gibbs property conditions on the avoiding event.
Downstream use: `isNegativeDirectedMetric_dirichletMetric`, `isGeodesic_dirichletMetric_iff` → 4.2 (limit of L_ε) and 4.3 (geodesics).
Downstream use: `IsSkorokhodIntegral.ae_eq`, `isSkorokhodIntegral_mul` → 7.2 (Wick-ordered solutions) and the Walsh Check of 5.3.
Downstream use: Robin kernel theorems → 7.1 on [0, L] and the open KPZ equation of 8.1.
Downstream use: `integrable_hariyaYorWeight` → 8.3, where the law is the normalised weight.
Downstream use: `brownian_fullSupport` (StochasticCalculus §8.4) → 2.1.
Downstream use: no roadmap on main consumes these definitions; the README's Downstream consumers section names research uses (Dau23, BCY, AKQ, ACQ).

Overlap check: no roadmap on main, and none of the 33 open roadmap pull requests, owns any object defined here. These include:

- the Walsh integral and space-time white noise;
- SHE and KPZ solutions;
- the directed landscape and the Airy line ensemble;
- Brownian Gibbs and last passage;
- the Robin heat kernel, Hariya–Yor and the CDRP;
- the extended Airy kernel.

The closest vocabulary belongs to WienerChaosAndMalliavinCalculus (supplier; its §5.2 δ(Fh) is the L² divergence, a different object), DysonBrownianMotion (it puts the Airy line ensembles outside its scope) and RandomMatrices (owns F₂; the Lean copy is marked local). Open #6410 rewrites StochasticCalculus Layers 0–3 but keeps every heading and the content cited here, and it does not touch Layer 8.

Source independence: locators spread over 14 sources; the largest share is QRV, with 26 of 182. The layer order (line ensembles, metrics, landscape, white noise, kernels, SHE, KPZ, polymer) follows no source's table of contents. Five passages were compared and restate the source in their own words: 2.1 against CH14 Definition 2.2, 6.1 against BCY (101), 7.1 against CS18 Definition 2.5, 8.2 against ACQ (1.13), and 9.1 against AKQ Definition 4.1 and §5.1.

Research link: these are the definitions in which DDV (Duke 2026), Dau23 (Invent. 2025), AH23 (Invent. 2026), QRV (Duke 2025) and BCY (Invent. 2024) state their main theorems. The Downstream consumers section names, layer by layer, the roadmaps that would use them.

Depcheck: `depcheck: 31 roadmaps, 121 edges, 0 problem(s)`.

## Not verifiable

- none

Automatic checks set aside as false positives: four citation leads on `IsRobinEigenbasis.*` names. These are declarations of this roadmap's own Lean file, not supplier names.

## Source issues

- **Misprint** in CH14 at Definition 2.2, p. 6: the source says the entrance and exit data are the curves at times s and t, and the complement removes Λ_(K,a,b); it should be times a and b, and the complement of D_(K,a,b); affects nothing.
- **Misprint** in Dau23 at Lemma 2.2, item 4, p. 14: the source says the skew correction is s⁻¹[(x−y)² − (x−y−sc)²]; it should be s⁻¹[(x−y−sc)² − (x−y)²], as in DOV Lemma 10.2, item 4; affects a stated result.
- **Misprint** in QRV at Definition 34, (61), p. 28: the source says the kernel is q evaluated with time first and space second; it should be q(x − y, t − s), space first, as in (14) and (60); affects nothing.
- **Misprint** in BCY at Definition 4.1, p. 40: the source says the right boundary condition is the x-derivative of h at L equal to νZ(t, 0); it should be ∂ₓZ(t, L) = νZ(t, L), as in (101); affects nothing.
- **Misprint** in AKQ at Definition 4.1, (24), p. 11, and again in §5.1, p. 16: the source says each factor is Z(t_j, x_j; t_(j+1), t_(j+1)); it should be Z(t_j, x_j; t_(j+1), x_(j+1)); affects nothing.

## For the human reviewers

- The PR text says the supplier roadmaps are "all on main", but its merge-order block lists #6410 (StochasticCalculus) as a pull request that must merge first. Nothing cited here needs #6410. That pull request rewrites StochasticCalculus Layers 0–3 but keeps the headings and the content of §1.1–§1.4 and §3.1–§3.2. Its hunks end before Layer 8 and well before the Lean lines this pull request appends. Either order should merge without a conflict on these lines.
- AH21 and AH23 were read from their extracted text. The sign of the extended Airy kernel, which that text drops, was confirmed on the rendered page of AH21 Definition 2.6.
