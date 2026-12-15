<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35062#issuecomment-7735496176 -->
Red team round 2 pass b (claude) of 80a3448

Verdict: accepted

**Source independence:** 14 passages compared with 9 sources (QRV, ACQ, AKQ, AH23, CS18, BCY, DDV, DOV, Dau23), none shared beyond formulas and names; largest share QRV2022, 24 of 166 source citations; contents compared with QRV2022 (its §§1–7): independent, only 5.3 and 7.2 draw on its §§2–3 and no other layer has a counterpart there.

**Research link:** Layers 1–2 state the objects of Corwin–Hammond (2014) and Aggarwal–Huang (2023); Layers 3–4 those of Dauvergne–Ortmann–Virág (2022), Dauvergne (2023) and Das–Dauvergne–Virág (2024); Layers 5–9 those of Quastel–Ramírez–Virág (2025), Barraquand–Corwin–Yang (2024) and Alberts–Khanin–Quastel (2014). Rests on the README's "Downstream consumers" and on these texts as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction and one format note, neither blocking. The whole README (1401
lines), the whole `Suggested.lean` (304 lines), the supplier addition
(`additions/wiener-full-support.md`, `additions/wiener-full-support.lean`, `additions.json`) and
`sources.toml` were read. No Lean was run in this pass: the elaborated types supplied with the job
(24 declarations) were compared with the README statements one by one, and no declaration has lost
a binder (the only `variable` block, in the Skorokhod section, carries Ω, H and three instances,
and all appear in the three elaborated types).

## Round 1 findings at this head

Round 1 had no finding; its five small corrections and five format notes (nine items, two of them
the same) are all repaired, and no repair introduced an error.

| round-1 item | repaired passage at this head | status |
|---|---|---|
| pass a C01 (Hadamard was cited for the series identity) | 1.2 route, lines 191–198: "the void probability series of DeterminantalPointProcesses §2.4 … applies to the one-time process (m = 1) on the bounded window {0} × (s, R]", Hadamard now only dominates the terms as R → ∞; §2.4 is in the *Needs:* line (180), the Layer 1 Dependencies (235) and the contract (1350) | repaired |
| pass a C02 (i) (StochasticCalculus cited for 3.2) | contract, lines 1324–1325: "the noise filtration and the Hariya–Yor law (5.1, 8.3)" | repaired |
| pass a C02 (ii)–(iii), pass b C03 (*Needs:* of 5.3 and 9.1) | line 722: "5.1, and 5.2 for the Walsh Check"; line 1186: "7.1, and 2.1 and 5.1 for the Checks"; guide, lines 54–55: "except that Checks of Layer 9 borrow the bridge map of Layer 2" | repaired |
| pass a N01 (docstring of `IsNegativeDirectedMetric`) | `Suggested.lean` line 146: "(DDV Definition 3.1)" | repaired |
| pass a N02 (noise carrier of 7.2) | lines 977–979: "a space-time white noise on ℝ × ℝ (5.1 with D = ℝ; no filtration is involved, and only its values on functions vanishing outside (0, T] × ℝ enter)" | repaired |
| pass b C01 ("Airy point process" of RandomMatrices §8.4) | lines 39–40, 204–207, 1218, 1245, 1366–1369: "the joint count laws of the Airy kernel (RandomMatrices §§8.3–8.4)"; RandomMatrices §8.3 on main does define joint count laws | repaired |
| pass b C02 (DOV Corollary 10.7) | lines 525–526: "L_ε → d uniformly on bounded sets as ε → 0 (DDV §1, after (1.2); it follows from the bound of DOV Corollary 10.7)"; DDV2024 lines 54–56 say exactly this | repaired |
| pass b N01 (`gaussianPDFReal`) | line 86: `ProbabilityTheory.gaussianPDFReal 0 t.toNNReal x`; the variance argument is `ℝ≥0` at the pin | repaired |
| pass b N02 (wording of 3.1) | lines 366–368: "A function e : X × X → (−∞, +∞] that vanishes on the diagonal … is called a directed metric of positive sign on X" | repaired |
| pass b N03 (Check for the addition) | last Check of `additions/wiener-full-support.md`: the tube around the zero path has positive bridge measure, {X(1) > 0} has measure 0 | repaired |

New errors from the repairs: none. The repaired route of 1.2 was recomputed (K_Ai is a Gram kernel,
Σ cᵢcⱼK_Ai(xᵢ, xⱼ) = ∫₀^∞ (Σ cᵢAi(xᵢ + u))² du ≥ 0, so §2.4's positive semidefinite hypothesis
holds; the window {0} × (s, R] has compact closure; the k-th term is at most Tᵏ/k! with
T = ∫_s^∞ K_Ai(x, x) dx). The new bridge Check was recomputed (|ω(t) − tω(1)| ≤ ε/2 + ε/2 on
{sup |ω| < ε/2}).

## C01 — The Check of 5.2 that computes ½(M₁² − 1) uses step integrands that the definition of 5.2 does not admit

An implementer who tests the definition of the Walsh integral on this Check cannot use the
approximating sequence it names. The definition (5.2, line 662) asks the heights a_(n,j) of an
elementary integrand to be bounded and 𝓕_(r_(n,j))-measurable; the Check (lines 691–695) takes the
step integrands equal to M_(r_i)([0, 1]) on (r_i, r_(i+1)], whose heights are Gaussian of variance
r_i and so unbounded. The value I = ½(M₁² − 1), its mean 0 and its variance ½ are right (the
truncated heights max(−n, min(n, M_(r_i))) are bounded, and their sums differ from the untruncated
ones only on the event {sup over r ≤ 1 of |M_r| > n}, whose probability tends to 0). The smallest
change is one of two: say in the Check that the heights are truncated at ±n, or drop "bounded"
from the definition, as the pinned `TauCeti.Probability.IsItoIntegral` does (its heights are only
`StronglyMeasurable[ℱ (τ k j)]`), which would also make "the space-time form of" that predicate
exact.

## N01 — 9.1 writes AKQ's endpoints time first

"stated there from (0, 0) to (1, x)" (line 1174) is in AKQ's order (time, space), while the README
writes space-time points as (x, s) (Conventions, line 82). "from the origin to (x, 1)" would match.

## The adversarial pass: `Suggested.lean`

24 declarations. No `variable` block carries a hypothesis outside the Skorokhod section. Values
computed in this pass:

| declaration (layer; context) | instances tried | values on each side | result |
|---|---|---|---|
| `extendedAiryKernel` (1) | s = t; s < t at x = y; t ↓ s | s = t: weight e⁰ = 1, value K_Ai(x, y); s < t: −∫_(−∞)^0 e^(u(t−s))Ai(x+u)² du, bounded in modulus by C²/(t − s); with Ai(−z)² averaging 1/(2π√z), ∫₀^∞ e^(−zδ)/(2π√z) dz = (4πδ)^(−1/2) | README 1.2 |
| `tracyWidomCDF` (1) | k = 0; k = 1 | k = 0: integral over the one-point space `Fin 0 → ℝ` of the empty determinant, 1; k = 1: −∫_s^∞ K_Ai(x, x) dx | README 1.2 |
| `IsStationaryAiryLineEnsemble` (1) | P = 0; m = 0; m = 2 at equal positions | `TauCeti.IsDeterminantal.lintegral_factorialCountMoment` with n = 0 reads P(Ω) = 1, so P = 0 fails and no probability instance is missing; m = 0: `Fin 0 × ℝ` is empty, the condition is P(Ω) = 1 only; m = 2: det = K_Ai(x,x)² − (positive)(negative) > 0, consistent with the `ae_det_nonneg` field | README 1.2 |
| `IsStationaryAiryLineEnsemble.measure_le` (1) | m = 1; s → +∞; s → −∞ | {A₀(t) ≤ s} = {N({0} × (s, ∞)) = 0} by `ae_lt`; series dominated by Σ Tᵏ/k! = e^T; s → +∞: T → 0, value 1; s → −∞: the terms stay finite for each real s (T < ∞) | true as typed |
| `bridgePath` (2) | t = a; t = b; a = 0, b = 1, t = ½ | x + √(θ(b−a))X(0) = x; y + √(θ(b−a))X(1) = y on bridge paths; variance θ·½·½ = θ/4 | README 2.1 |
| `avoidingAcceptance_pos` (2) | k = 0; k = 1, f ≡ ⊤, g ≡ −1, θ = 1; g(a) = x₀ | k = 0: both quantifiers over `Fin 0` are empty, the set is `univ`, measure 1; second: 1 − e^(−2) ≈ 0.865; third: `ha` is false, and the probability would be 0; `hgf` gives g ≠ ⊤ and f ≠ ⊥ on [a, b], so a real continuous function fits strictly between and the k ordered polygonal paths exist | true as typed |
| `IsNegativeDirectedMetric` (3) | e ≡ 0; e ≡ ⊥; e(x, y) = y − x on ℝ | holds; fails the diagonal; holds with equality | README 3.1 |
| `dirichletMetric` (3) | (0,0)→(0,1); (0,1)→(2,2); (0,0)→(5,0) | 0; −4; ⊥ | README 3.1 |
| `isNegativeDirectedMetric_dirichletMetric` (3) | p = q; one leg ⊥; p = (0,0), q = (0,1), r = (2,2) | 0 + e(q, r) = e(p, r); ⊥ + anything = ⊥ in `EReal` (⊥ + ⊤ = ⊥); 0 − 4 = −4 ≤ −2 | true |
| `pathLength`, `IsGeodesic` (4) | n = 0; s ≥ t; γ(r) = r² on [0, 1], n equal pieces | the single term e(p; q); empty infimum ⊤ (theorem has s < t); −Σ(2i − 1)²/n³ = −(4n² − 1)/(3n²) → −4/3 < −1 | README 4.3 |
| `isGeodesic_dirichletMetric_iff` (4) | affine γ; γ off the chord at one r ∈ (s, t); γ discontinuous | every partition sum equals d(p; q); the partition {s, r, t} is strictly smaller (equality in α²/a + β²/b ≥ (α+β)²/(a+b) only for α/a = β/b); no continuity is used in either direction | true both ways |
| `IsSkorokhodIntegral` (5; Ω, H) | n = 0; S + Y with Y centred, independent of W | n = 0: E[S] = 0; S + Y satisfies the identities and fails `Measurable[isonormalSigma W]` | QRV Definition 8 (QRV2022 lines 538–551) with the σ(W) clause of README 5.3 |
| `IsSkorokhodIntegral.ae_eq` (5) | P = 0; H finite-dimensional | `IsIsonormal` gives Gaussian laws, so P(Ω) = 1; no `HilbertBasis ℕ ℝ H` exists on a finite-dimensional H, vacuous there; in general E[(S − S′) | σ(ξ₀..ξ_(n−1))] = 0 and Lévy's upward theorem | true |
| `isSkorokhodIntegral_mul` (5) | K = ⊥, F ≡ 1; n = 0; F = W(h) (excluded) | E[W(h)Φ(ξ)] = Σ_j ⟨e_j, h⟩E[∂_jΦ]; n = 0: E[F W(h)] = E[F]E[W(h)] = 0; excluded case: the true integral W(h)² − 1 differs from W(h)² by 1; general: ⟨D(FΦ), h⟩ = F Σ_j ⟨e_j, h⟩∂_jΦ since DF ∈ K ⊥ h | true |
| `IsRobinEigenbasis` (6) | L ≤ 0; μ = ν = 0; an eigenvalue named wrongly | L² of a null set is 0, no Hilbert basis over ℕ; cosines with (kπ/L)²; φ_n ≠ 0 on [0, L] and −φ_n″ = eig·φ_n fix eig n | README 6.1 |
| `robinHeatKernel` (6) | t ≤ 0 | junk value, every theorem has t > 0 | fine |
| `exists_isRobinEigenbasis` (6) | λ < 0 (μ = ν = c ≠ 0) | e^(cx) with λ = −c², smooth on ℝ | true |
| `…tendstoUniformlyOn_robinHeatKernel` (6) | negative eigenvalue and t → ∞; arbitrary order of the basis | for N past the finitely many n with λ_n < Λ (Λ ≥ 0) the tail has only λ_n ≥ 0, where e^(−λ_n t/2) ≤ e^(−λ_n t₁/2); tail ≤ C sup_(λ ≥ Λ) e^(−λt₁/2)(λ + c) → 0 | true on [t₁, ∞) |
| `…robinHeatKernel_eq` (6) | φ_n ↦ −φ_n; a permutation | terms unchanged; the sum is absolutely convergent | true |
| `…integral_robinHeatKernel_mul` (6) | Neumann, x = y, r = t | Σ e^(−λ_n(r+t)/2)φ_n(x)² both sides by orthonormality | true |
| `…integral_robinHeatKernel_mul_exp` (6) | c = 0; ν = −c | mass 1; ce^(cL) ≠ −ce^(cL), so e^(cx) is then outside the domain | true |
| `hariyaYorWeight` (8) | u = v = 0; u = −v | 1; e^(uB₁(L))e^(−uB₂(L)), mean e^(u²L/2)·e^(u²L/2) = e^(u²L) | BCY (8) (BCY2023 lines 386–392) |
| `integrable_hariyaYorWeight` (8) | m = −(u+v): 2m ≥ 1, 2m ≤ 0, 0 < 2m < 1 | E e^(−2vD(L)) = e^(4v²L), D of variance 2L; E A^(2m) ≤ L^(2m−1)∫₀^L e^(4m²s) ds; A^(2m) ≤ 1 + A, E A = e^L − 1 | true |

Headline theorems of the README (Summary): the Airy one-point law, avoiding bridges, the Robin heat
kernel, uniqueness of the L¹ Skorokhod integral and its value on a product, the Dirichlet metric
with its geodesics, the Hariya–Yor weight. Each is stated. The agreement with the Malliavin
divergence and with the Walsh integral are named in the module docstring as not statable; at the
pin `TauCeti/Probability/Malliavin/` has no divergence operator and no space-time integral exists.
One-tactic probe: no declaration follows from one library lemma (`exists_isRobinEigenbasis` needs
the regularity of the eigenvectors beyond `IsCoercive.exists_hilbertBasis_formOperator`). No
`set_option`, no `lemma`, no sorry'd data, no machine path, no pull-request number.

## The adversarial pass: README targets

| target | instances tried | values computed | result |
|---|---|---|---|
| Conventions, three Airy ensembles | t = 0 and general t | R₁(t): F₂(s + t²); ℒ₁(t): F₂(√2 s + t²); AH23 Definition 2.4 defines R = A − t² and the scaled S (AH2023 lines 1062–1064) | holds |
| Conventions, conditioning on a null event | μ(s) = 0 | `cond` = ∞ · (restriction to a null set) = 0 | holds |
| 1.1 infinite Σ, compact Λ | L_(N+1) = L_(N+2) ≡ −(N+1) | agrees with L on the first N curves, not ordered | holds |
| 1.2 kernel near equal times | δ = t − s ↓ 0 | −(4πδ)^(−1/2) | holds |
| 1.2 first Fredholm terms | k = 0, 1 | 1 and −∫_s^∞ K_Ai(x,x) dx; Markov: P(N ≥ 1) ≤ E N | holds |
| 2.1 scaling by c, translation | c = √2 | rate θ ↦ 2θ; variance θ(t−a)(b−t)/(b−a) scales by c² | holds |
| 2.1 weakly ordered data | x₁ = f(a), x_k = g(a) | x₁ − ε < f(a); x_k − kε > g(a) − (k+1)ε; matches AH23 Definition 2.1 with the barriers named the other way (AH2023 lines 1017–1020) | holds |
| 2.2 one-curve Brownian motion | Cov(X(t), B(r)), r ≤ a and r ≥ b | r − r − ((t−a)/(b−a))(r − r) = 0; t − a − ((t−a)/(b−a))(b − a) = 0 | holds |
| 2.2 rate | rate 2 at t = ½ | ½ ≠ ¼ | holds |
| 3.1 closure | c = 0 with a value ±∞; infimum of two | 0·⊤ = 0·⊥ = 0 in `EReal`; inf_i e_i(x,z) ≥ inf_i e_i(x,y) + inf_i e_i(y,z) | holds |
| 3.1 backward pairs | p = (0,0), q = (0,1), r = (5,½) | d(p; r) = −25/½ = −50 < 0 | holds |
| 3.1 E strictly finer | f_n(r) = max(0, 1 − nr) | f_n(a+b) ≤ f_n(a) + f_n(b); sup over the box is 1 as t − s → 0 | holds |
| 3.2 endpoint convention | three lines, f₁ = 2t | t₃ = t₂ = t₁ = 0, t₀ = 1, value 2 | holds |
| 3.2 two lines | (2t, t), (t, 2t) | 1 + t₁, max 2 at t₁ = 1; 2 − t₁, max 2 at t₁ = 0 | holds |
| 4.1 scale | σ, τ | τσ S(x/(σ²τ²), y/(σ²τ²)) | holds |
| 4.2 one-point law | σ = (t−s)^(1/3) | σT − (y−x)²/σ³ = DDV (1.1) (DDV2024 lines 47–51) | holds |
| 4.2 skew sign | x = y = t = 0, s = c = 1 | DOV: L(0,0;1,1) + 1 ~ T; Dau23: L(0,0;1,1) − 1 ~ T − 2 | README right; Dau23 misprint (below) |
| 4.3 concatenation | partition through the time of q | sums split, each ≥ the length of its piece | holds |
| 5.1 dyadic variation | 2ⁿ intervals | mean 2ⁿ·2^(−n/2)√(2/π), variance 2ⁿ·2^(−n)(1 − 2/π) | holds |
| 5.2 M against itself | D = [0, 1], T = 1 | ½(M₁² − 1), variance ¼·2 = ½ = ∫₀¹ r dr | value holds; see C01 |
| 5.3 Wick square | ‖h‖ = 1 | E[W(h)²F] = E[F] + E[W(h)Σ⟨h, e_j⟩∂_jF] | holds |
| 6.1 trace inequality and coercivity | (|μ|+|ν|)ε ≤ ½ | u(x)² ≤ (1/L)‖u‖² + 2‖u‖‖u′‖; q + c‖u‖² ≥ ½‖u′‖² + ½‖u‖² | holds |
| 6.1 sign of the form | u′(0) = μu(0), u′(L) = νu(L) | ∫u′w′ = νu(L)w(L) − μu(0)w(0) − ∫u″w, so q(u, w) = −∫u″w | holds |
| 6.1 weak form | u = e^(cx) | (c − ν)e^(cL)w(L) + (μ − c)w(0) − c²⟨u, w⟩ | −c²⟨u, w⟩ iff μ = ν = c |
| 7.1 δ data | r → 0 | E Z² ≥ (g_(κr)(0))² = (2πκr)^(−1) | holds; AKQ (18)–(19) at AKQ2014 lines 383–398 |
| 7.2 first order in β | ς = δ₀, plane | k has logarithmic singularities at y = 0 and y = x, square integrable in two dimensions | holds |
| 8.1 Hopf–Cole | general (κ, λ, σ) | (κ/2)Z_xx = (λ/2)Zh_xx + (λ²/(2κ))Zh_x², β = λσ/κ; ACQ: β = −1 | holds |
| 8.1 data condition | h₀ = xN² | E e^(2xN²) = ∞ iff 2x ≥ ½; the cross term E[aI] vanishes since I is centred given time t₀ and both are square integrable in the class | holds |
| 8.2 | T = 1; ACQ Corollary 1.3 | p(1, 0) = 0.399; the corollary is about F_T(T^(1/3)s) (ACQ2011 lines 262–264) | holds |
| 8.3 drift form, moments | v; p | e^(−v(B₁−B₂)(L)) = e^(v²L)·(two Cameron–Martin densities), BCY (9); (E e^(2pB₁(x)))^(1/2) = e^(p²x) | holds |
| 9.1 point-to-line | β = 0 | Z(x, 0; 1, ∗) = ∫g₁(y − x) dy = 1; the product form agrees with AKQ (24) | holds |
| addition §8.4 | ε = 1, T = 1, δ = 1/16; grid step | P(N ≥ 1) ≈ 0.159, 4× ≈ 0.635 < 1, 16 steps; |p| < ε/2 and an opposite increment below ε/4 give |p′| < ε/2, and < 3ε/4 in between; translation by a polygonal h carries the tube at 0 to the tube at h | holds |

## Supplier citations

Dependency check: `depcheck: 31 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every
supplier is on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpecialFunctionsAiry §1.1, §3.4, §3.6, §8.5 | yes | yes | definitions, oscillatory expansion, decay on the real line, the Airy kernel |
| 1.2 | DeterminantalPointProcesses §1.1 | yes | yes | Hadamard's inequality |
| 1.2 | DeterminantalPointProcesses §2.1 | yes | yes | the definition in count form; that roadmap's scope note excludes the theory of non-Hermitian kernels, and only the definition is used with one |
| 1.2 | DeterminantalPointProcesses §2.4 | yes | yes | the void probability series (`void_probability_eq_tsum`), used at one time with K_Ai |
| 1.2 | SpatialPointProcessFoundations §1.1 | yes | yes | point measures and counts |
| 1.2 | RandomMatrices §8.4; §8.3 (Check) | yes | yes | F₂ and the trace bound; joint count laws |
| 2.1 | StochasticCalculus §1.4, §6.2, Layer 8 | yes | yes | bridge law, reflection P(∃ s ≤ t, B_s ≥ a) = 2P(B_t ≥ a), Cameron–Martin |
| 2.1 | StochasticCalculus §8.4 | added by this package | yes | Layer 8 ends at §8.3 on main and its README does not mention 8.4 |
| 5.1 | WienerChaosAndMalliavinCalculus §1.1; StochasticCalculus §1.1, §1.3 | yes | yes | isonormal processes; construction and filtered laws |
| 5.2 | StochasticCalculus §§3.1–3.2 | yes | yes | predictable measures, simple-process completion |
| 5.3 | WienerChaosAndMalliavinCalculus §1.1, §§4.1–4.3, §5.1 | yes | yes | cylinder functionals, closability, chain rule, the divergence |
| 8.3 | StochasticCalculus §1.2, Layer 8 | yes | yes | Wiener space, the density |
| 9.1 | StochasticCalculus §1.4 | yes | yes | bridge law |
| addition §8.4 | StochasticCalculus §1.2, §1.4, §6.1, §6.2, §8.2, §8.3 | yes | yes | §6.1's restart covers deterministic times; §8.2 gives the density of the pushforward under ω ↦ ω + h; §8.3 polygonal interpolation |

The addition: it stands after §8.3, the last unit of Layer 8, with the next free id and the
supplier's heading form; it is stated for every law whose coordinate process is
`ProbabilityTheory.IsBrownianReal`, not for this roadmap's case; it cites no source and its route
derives the statement from the sections of its needs line; it has no record line and no gap. No
roadmap on main or at an open head, and nothing under `TauCeti/Probability/BrownianMotion/` at the
pin, states the support of Wiener measure. Its Lean statement is true as typed.

Ownership by object, searched on main and at the open heads: directed landscape, Brownian Gibbs,
Walsh integral, Robin heat kernel, stochastic heat equation, space-time white noise, support of
Wiener measure: no match anywhere. Airy line ensemble: only DysonBrownianMotion, which names it as
outside its scope. Skorokhod integral: WienerChaosAndMalliavinCalculus owns the L² divergence,
which 5.3 cites; the L¹ form on a fixed basis is this roadmap's. The pinned Tau Ceti has no Robin,
Airy line ensemble, landscape, Walsh or Skorokhod declaration.

## Verified sound

- Declarations read: 24 of 24, each against its elaborated type and its README statement.
- README targets read: all nineteen sections, the Conventions and the supplier addition; 31 rows
  of computed instances above.
- Pinned declarations opened: `TauCeti.IsDeterminantal`, `TauCeti.IsIsonormal`,
  `TauCeti.isonormalSigma`, `IsCoercive.formOperator`, `IsCoercive.exists_hilbertBasis_formOperator`,
  `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomainWith_of_affineIsometryEquiv`,
  `TauCeti.isLipschitzDomainWith_setOf_fst_mem_Ioo`,
  `TauCeti.PDE.mixedEigenvalue_laplacian_intervalDomain_empty` (value (kπ/(b − a))²),
  `TauCeti.Probability.IsItoIntegral`, `TauCeti.Probability.isItoIntegral_unique`,
  `TauCeti.brownianBridgeMeasure` (on `Set.Iic T → ℝ` with the product σ-algebra, as 2.1 says),
  `TauCeti.standardBrownianBridgeMeasure`, `TauCeti.wienerMeasure`,
  `ContinuousMap.borel_eq_iSup_comap_eval` (its four hypotheses are those 1.1 lists),
  `ProbabilityTheory.gaussianPDFReal`, `ProbabilityTheory.IsBrownianReal`. The other backticked
  library names resolve at the pins.
- Locators verified against the texts in this pass (25): QRV Definitions 1, 8, 10, Remark 9,
  Proposition 12, Theorems 4 and 5, (13), (18); ACQ (1.13), Corollary 1.3, Proposition 1.4; AKQ
  (18), (19), Definition 4.1 with (24); AH23 Definitions 2.1 and 2.4; CS18 Proposition 2.7; BCY
  Definition 1.7 with (8)–(9), Theorem 1.8 and the stationarity notion of §1.4; DDV §1 with
  (1.1)–(1.2); DOV Lemma 10.2; Dau23 Lemma 2.2.
- Checks tested: 31 (the rows above); one names an inadmissible approximating sequence (C01), none
  is false or vacuous.
- Sibling citations checked: 14 rows, 24 sections, all found and all stating what is used.

## Not verifiable

- The two kernel displays of AH21 Definition 2.6 and AH23 Definition 2.3 and the display (2.1) of
  AH23 Definition 2.4: the text of AH23 is an OCR of a scan and the displays are garbled (AH2023
  lines 1055–1057). The kernel of 1.2 was checked instead by its three computed properties (equal
  times, sign of the off-diagonal entries, the (4πδ)^(−1/2) blow-up).
- Page locators "p. 3", "p. 5", "p. 17", "p. 223": the printed page numbers were not read against
  the page text in this pass.
- Elaboration: no Lean was run here; the supplied elaborated types were used.

## Source issues

- **Misprint** in Dau2023 at Lemma 2.2, item 4: the source says the skew correction is
  s⁻¹[(x − y)² − (x − y − sc)²]; it should be s⁻¹[(x − y − sc)² − (x − y)²], as DOV Lemma 10.2,
  item 4, has it; affects nothing.
- **Misprint** in AKQ2014 at Definition 4.1, display (24), and the point-to-point display that repeats it: the
  source says the factors are Z(t_j, x_j; t_(j+1), t_(j+1); β); it should be
  Z(t_j, x_j; t_(j+1), x_(j+1); β); affects nothing.

Source independence: 14 passages compared with 9 sources (QRV, ACQ, AKQ, AH23, CS18, BCY, DDV, DOV, Dau23), none shared beyond formulas and names; largest share QRV2022, 24 of 166 source citations; contents compared with QRV2022 (its §§1–7): independent, only 5.3 and 7.2 draw on its §§2–3 and no other layer has a counterpart there.

Research link: Layers 1–2 state the objects of Corwin–Hammond (2014) and Aggarwal–Huang (2023); Layers 3–4 those of Dauvergne–Ortmann–Virág (2022), Dauvergne (2023) and Das–Dauvergne–Virág (2024); Layers 5–9 those of Quastel–Ramírez–Virág (2025), Barraquand–Corwin–Yang (2024) and Alberts–Khanin–Quastel (2014). Rests on the README's "Downstream consumers" and on these texts as read.

## For the human reviewers

- **Scope.** The Summary (README lines 12–14) puts every existence and uniqueness theorem of the
  field outside; the headline theorems are facts the definitions carry. Whether a roadmap of
  definitions is wanted is yours to decide.
- **Scope.** DV21 (arXiv:2104.08210v4) is cited without a journal in the References; it is
  cited in 3.1 and 4.1 beside published sources, and alone for the name of the semidiscrete
  metric in 3.2.
- **Not tested.** The text of AH2023 was recognised by OCR; its kernel displays could not be
  compared (see "Not verifiable").

<!-- tauceti-roadmap-review {"agent": "claude", "head": "80a34487926f31dea878c3d812a53d32d9392833", "job": "RT-KPZUniversalityClassDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
