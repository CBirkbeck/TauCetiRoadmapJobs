# DESIGN-KPZUniversalityClassDictionary: design report

## What the design covers

`design/README.md` and `design/plan.json` design the roadmap as 9 layers with 19 targets, 71
Checks and 1 gap (`design_summary`: "9 layers, 19 targets, 71 tests, 1 gap (1 for suppliers)").
The triage's numbering 1.1–9.1 is kept. Every main object is a predicate on given data, because
every existence result of the field is a theorem that stays outside.

- **Zero temperature, Layers 1–4.**
  - Layer 1: line ensembles and strict ordering; the extended Airy kernel and the stationary,
    parabolic and rate-one Airy line ensembles, through the count form of determinantal point
    processes.
  - Layer 2: avoiding Brownian bridge ensembles with variance rate θ, and the Brownian Gibbs
    property for every integer interval.
  - Layer 3: directed metrics, the space E and the Dirichlet metric; last passage values.
  - Layer 4: the Airy sheet; the directed landscape with its two rescalings; path length,
    geodesics, geodesic networks and network graphs.
- **Positive temperature, Layers 5–9.**
  - Layer 5: white noise and space-time white noise relative to a filtration, the martingale
    measure and the cylindrical Wiener process; the Walsh integral; the L¹ Skorokhod integral.
  - Layer 6: the heat kernel on the line and the Robin heat kernel on [0, L].
  - Layer 7: Itô–Walsh mild solutions of the multiplicative stochastic heat equation and the
    four-parameter field; Wick-ordered solutions of the planar and one-dimensional equations.
  - Layer 8: Hopf–Cole solutions of the KPZ equation, the open KPZ equation and its stationarity
    notion; the one-point law F_KPZ and the crossover law F_T; the Hariya–Yor law.
  - Layer 9: the point-to-point and point-to-line continuum directed random polymer.

All suppliers are on content main: StochasticCalculus, WienerChaosAndMalliavinCalculus,
DeterminantalPointProcesses, SpatialPointProcessFoundations, SpecialFunctionsAiry and
RandomMatrices. `sources.toml` keeps its 14 keys. Only `locator` and `cited_for` fields changed,
to the items cited and the sections that cite them. `sources check` reports 0 problems.

### Departures from the triage, with reasons

- **The Robin heat kernel is built on pinned Tau Ceti.** The triage routed 6.1 through
  OperatorTheory/UnboundedOperators §4.7, PDE Layer 1 and §6.3, and
  SchrodingerOperatorsAndSpectralTypes, all roadmap targets. Every piece is pinned in Tau Ceti:
  - H¹(0, L) as `TauCeti.W1p` with exponent 2;
  - endpoint values from `TauCeti.W1p.intervalTraceL`;
  - compactness of the value map by Rellich–Kondrachov on a Lipschitz slab;
  - the form operator and its eigenbasis (`IsCoercive.formOperator`,
    `IsCoercive.exists_hilbertBasis_formOperator`).

  The design adds the elementary one-dimensional trace inequality, with explicit coercivity
  constants, and a convergence proof of the eigen-expansion. The three roadmaps are no longer
  cited. The kernel is a predicate on the eigen-data, which avoids a choice in the definition.
- **HeatEquationOnTheLineAndWidder becomes a comparison.** Tau Ceti `TauCeti.gaussWeierstrass`
  takes a measure and is pinned; the zero-noise Check of 7.1 uses it at time r/2.
- **StochasticCalculus sections.**
  - §7.4 (Girsanov) is replaced by the pinned
    `TauCeti.Probability.IsFilteredPreBrownianReal.isBrownianReal_sub_mul_min_tilted_mul_eval`.
  - §9.4 (bridges) is replaced by §1.4 and the pinned `TauCeti.standardBrownianBridgeMeasure`.
  - §6.2 (reflection) is added, for the acceptance probability in a Check of 2.1.
  - Layer 8 is kept for Cameron–Martin and receives the one gap.
- **Positivity of the acceptance probability.** The triage (risk 4) would have defined the
  avoiding law only on the hypothesis Z > 0. The design proves Z > 0 from full support of Wiener
  measure, which is not pinned. That fact is the gap below, with a route.
- **Rate-2 locator.** The triage cited Dau23 Lemma 2.8 and DDV §10.1 for rate 2 of the parabolic
  ensemble. Dau23 Lemma 2.8 does not state the variance. DOV §1, p. 3 does, and is cited instead.
- **Other supplier sections.**
  - RandomMatrices §8.3 is dropped; §8.4 supplies F₂ and the trace bound.
  - SpecialFunctionsAiry §3.4 and §3.6 are added, for boundedness of Ai on (−∞, 0] and decay on
    the line, which the kernel's convergence needs.
  - DeterminantalPointProcesses §1.1 (Hadamard's inequality) is added.
  - WienerChaosAndMalliavinCalculus §7.2 is no longer cited.
  - GaussianMarkovRandomFieldsAndTheSPDELink is listed as a comparison: it has white noise as an
    isonormal process, without a space-time integral.
- **Fixed basis.** For triage risk 5, 5.3 and 7.2 take the orthonormal basis of bounded functions
  as part of the data, as QRV do. Basis independence of solutions (QRV Theorem 2) stays outside.
- **Position independence of F_T.** It is ACQ Proposition 1.4, which is now cited in place of
  AKQ Theorem 3.1.

## Catches recorded in the adversarial pass

1. **Dau23 Lemma 2.2, item 4, prints the skew correction with the wrong sign.** DOV Lemma 10.2,
   item 4, has L(x + ct, t; y + ct + sc, t + s) + s^(−1)[(x − y − sc)² − (x − y)²] equal in law
   to L(x, t; y, t + s). At x = y = t = 0, s = c = 1 this is L(0, 0; 1, 1) + 1. Its law is F₂, the
   law of L(0, 0; 0, 1), since L(0, 0; 1, 1) has the law of T − 1 with T of law F₂. Dau23's sign
   gives L(0, 0; 1, 1) − 1, of law F₂(· + 2). The design follows DOV and records the slip as a
   Check of 4.2.
2. **Independence in the landscape** (triage). DDV Definition 3.2 asks independence only over
   disjoint closed intervals. DOV's form uses disjoint interiors, so it admits abutting intervals,
   and 4.2 uses it.
3. **The L¹ Skorokhod integral needs σ(W)-measurability.** QRV work on the canonical space of the
   noise. On a general probability space, S + Y with Y centred, integrable and independent of W
   satisfies the same identities. So 5.3 asks S to be σ(W)-measurable, and the uniqueness proof
   uses this.
4. **BCY's display at x = L** (triage) writes the condition with Z(t, 0). Kernel condition (101)
   shows that u′(L) = νu(L) is meant, and 6.1 uses that.
5. **PS02 (4.8) is the transpose of the AH kernel.** The determinants agree, and this is recorded
   as a Check of 1.2.
6. **The extended Airy kernel is unbounded near equal times**, from the side s < t:
   K(s, x; t, x) behaves like −(4π(t − s))^(−1/2) as t ↓ s, from the oscillatory average
   Ai(v)² ≈ 1/(2π|v|^(1/2)) as v → −∞. So 1.2 states continuity on {s ≥ t} and on {s < t}
   separately. `TauCeti.IsDeterminantal` asks only measurability of the kernel.
7. **The half shift in the open KPZ equation.** At zero noise, with μ = ν = c and h₀ = cx, the
   solution is h = cx + c²t/2, of slope c = u − ½ rather than the formal u. BCY's Robin data match
   the formal slopes only after the noise's renormalisation. CS18 Remark 2.6 identifies them
   without the shift at a formal level. 8.1 uses BCY's shift, with this Check.
8. **Wick ordering in the Walsh integral.** The integral of the martingale measure against itself
   is ½(M₁² − 1): mean 0 and variance ½ = ∫₀¹ r dr. The pathwise guess ½M₁² has mean ½.
9. **Rate is part of the Brownian Gibbs property.** A Brownian motion of rate 2 fails the rate-1
   property: the conditional variance at the midpoint of [0, 1] is ½, not ¼.
10. **Strict ordering is not open on a non-compact Λ**, and **E is strictly finer than convergence
    on compacts.** Both are recorded as Checks (1.1, 3.1). Measurability of the non-crossing event
    uses compactness of [a, b].

## Adversarial pass

Each target was tested on the instances below. Values were computed by hand from the definitions.

| Target | Statement tested | Instances | Computed values | Result | Change |
|---|---|---|---|---|---|
| 1.1 | strict ordering | L_i = −i; L₁ = L₂ = 0; t and 0 on [−1, 1]; 1/(1 + t²) − max(0, \|t\| − n) and 0 | ordered; not strict; fails at t ≤ 0; crosses before \|t\| = n + 1, converges uniformly on compacts | not open on Λ = ℝ, open on compact Λ | catch 10 |
| 1.2 | extended kernel, Airy line ensemble | s = t; s > t at (x, x); PS02 kernel; two-time 2 × 2 determinant; t ↓ s | Airy kernel; K(s, x; t, x) > 0 > K(t, x; s, x); transposed determinants equal; K_Ai(x, x)² − (negative) > 0; −(4π(t − s))^(−1/2) | non-Hermitian, so count form only; unbounded near equal times | catches 5–6 |
| 2.1 | avoiding bridge law | k = 1 without barriers; data scaled by c; k = 1, θ = 1, g ≡ −1, x = y = 0 on [0, 1]; bridge moments | Z = 1; rate θ ↦ c²θ, c = √2 links CH14 and DOV; Z = 1 − e^(−2) ≈ 0.865; variance θ(t − a)(b − t)/(b − a), θ/4 at the midpoint of [0, 1] | Z > 0 needs full support of Wiener measure | gap wiener-full-support |
| 2.2 | Brownian Gibbs property | Σ = {1}, Brownian motion; L₁ ≡ −1, L₂ ≡ −2; rate-2 Brownian motion | bridge part has zero covariance with B(r), r ∉ (a, b); conditional law a Dirac mass; conditional variance 2 · ¼ = ½ | rate must be in the definition | catch 9 |
| 3.1 | directed metrics, E, Dirichlet metric | y − x; (t − s)²; d at (0, 0), (1, 1), (2, 2) and via (0, 1); e_n = d − max(0, 1 − n(t − s)) | equality case; superadditive; −2 = −1 − 1 and −4 < −2; sup \|e_n − d\| = 1 on a bounded set | E strictly finer than compact convergence | catch 10 |
| 3.2 | last passage | k = ℓ; f_i = c_i t; f₂ = f₁ = id; (2t, t); (t, 2t); Brownian lines | f_k(y) − f_k(x); (y − x) max c_i; 1; 2 at r = 1; 2 at r = 0; mean ≥ √(t/π) | holds | none |
| 4.1 | Airy sheet | scales σ, τ; S(0, 0); x = 2, k = 4 | (S_σ)_τ = S_(στ); law F₂; starting point −1 | holds | none |
| 4.2 | directed landscape, rescalings | d under L_ε and the 1:2:3 transform; one-point law; skew at x = y = t = 0, s = c = 1 | both fix d; (t − s)^(1/3) preserved; L(0, 0; 1, 1) + 1 of law F₂; Dau23's sign gives F₂(· + 2) | DOV form; Dau23 sign slip | catches 1–2 |
| 4.3 | length, geodesics, networks | π(r) = r² under d; e = t − s; unique geodesic | −(4n² − 1)/(3n²) ↓ −4/3 < −1; every path a geodesic, network the open strip; one edge | holds | none |
| 5.1 | white noise, martingale measure | covariance at r = 1, r′ = 3; two unit slabs; dyadic variation of M₁ | 1; variance 2; mean 2^(n/2)√(2/π) → ∞, variance 1 − 2/π | M is not a measure | none |
| 5.2 | Walsh integral | elementary g; deterministic g; g = M_r([0, 1]) | F(M_b(A) − M_a(A)); W(g); ½(M₁² − 1), mean 0, variance ½ | pathwise ½M₁² has mean ½ | catch 8 |
| 5.3 | L¹ Skorokhod integral | F ≡ 1; deterministic g; W(h)h with ‖h‖ = 1; S + Y | E S = 0; W(g); W(h)² − 1 (W(h)² has mean 1); S + Y passes the identities | σ(W)-measurability needed | catch 3 |
| 6.1 | Robin heat kernel | μ = ν = 0; μ = ν = c with e^(cx); ν = −c; g₁(0) against `TauCeti.heatKernel 1 0` | cosine series = images, mass 1; eigenvalue −c², mass factor e^(c²t/2); e^(cx) leaves the domain; 0.399 against 0.282 | sign at L fixed; diffusivity ½ against 1 | catch 4 |
| 7.1 | Itô–Walsh mild solutions | β = 0 with δ_(x₀); Neumann with c dy; Robin μ = ν = c with e^(cy) dy; Gauss–Weierstrass | (2πκr)^(−1/2) exp(−(x − x₀)²/(2κr)); Z ≡ c; e^(c²κr/2) e^(cx); `TauCeti.gaussWeierstrass Z₀ (r/2) x` | random data measurable at t₀ needed for 8.3 | none |
| 7.2 | Wick-ordered solutions | β = 0; ν = 1, ς = δ₀; first order in β | heat flow; (2πt)^(−1) exp(−\|x\|²/(2t)); order-β term W(k), centred of variance ‖k‖² | basis fixed as data | none |
| 8.1 | Hopf–Cole, open KPZ, stationarity | σ = 0 classical; zero-noise wedge; ACQ constants; σ = 0, μ = ν = c, h₀ = cx | ∓(κ²/(2λ))(Z_x/Z)² cancel; (κ/λ)[−½ log(2πκt) − x²/(2κt)]; β = −1, noise −W; h = cx + c²t/2 | half shift | catch 7 |
| 8.2 | F_KPZ and F_T | T = 1; Jensen | p(1, 0) ≈ 0.399, F₁(s) = F_KPZ(1, 0.399 e^(s − 1/24)); mean of F_T ≤ T/24 | position independence is ACQ Proposition 1.4 | locator corrected |
| 8.3 | Hariya–Yor law | u = v = 0; u + v = 0; u = 1, v = 0; Cauchy–Schwarz bound | 𝒲 ≡ 1; E𝒲 = e^(u²L), drifts ±u; E A = e^L − 1, E𝒲 ≥ 1/(e^L − 1); second factor e^(2v²L) | holds | none |
| 9.1 | continuum directed random polymer | β = 0 point-to-point and point-to-line; mean | Brownian bridge; Z(x, 0; 1, ∗) = 1, Brownian motion; E[Z P_W] = g_(t−s)(y − x) × bridge law | holds | none |

## Notions moved down from later roadmaps

None. No roadmap on main, no open pull request and no board package owns line ensembles, the
Brownian Gibbs property, directed metrics, last passage values, the Airy sheet, the directed
landscape, geodesic networks, space-time white noise with a filtration, the Walsh integral, the L¹
Skorokhod integral, the Robin heat kernel, mild or Wick-ordered solutions of the stochastic heat
equation, Hopf–Cole solutions, the crossover laws, the Hariya–Yor law or the continuum directed
random polymer. `roadmaps grep` over main and the heads of the open roadmap pull requests finds
no match for "directed landscape", "Brownian Gibbs", "Walsh integral", "Robin heat", "Hopf.Cole
solution" or "Hariya". "Skorokhod integra" matches only WienerChaosAndMalliavinCalculus, whose
divergence on its L² domain is a supplier of 5.3 here.

## Ordering and suppliers not on main

None. Every supplier is on content main, and no supplier is an open pull request. The dependency
check places this roadmap after HigherTeichmullerTheoryDictionary, as the intake would, with no
UPWARD or CYCLE line.

## Proposed Part IIs

1. **Zero-temperature existence and symmetries.**
   - Existence of the Airy line ensemble and its Brownian Gibbs property (CH14 Theorem 3.1).
   - The weakly ordered avoiding law (AH23 Lemma 21.1, with the monotone coupling of Lemma 4.8).
   - Existence and uniqueness of the Airy sheet (DOV Theorem 1.3, Proposition 8.2).
   - Existence of the directed landscape, its symmetries and the limit L_ε → d (DOV §10,
     Lemma 10.2, Corollary 10.7).
2. **Well-posedness of the stochastic heat equation.**
   - Existence and uniqueness of mild solutions (CS18 Proposition 2.7; Walsh).
   - Mueller's positivity.
   - The continuous positive four-parameter field and its Chapman–Kolmogorov identity (AKQ
     Theorem 3.1).
   - Basis independence of Wick-ordered solutions and their agreement with Itô solutions (QRV
     Theorems 2 and 4).
3. **The half-line open KPZ equation**, with its Robin heat kernel on [0, ∞). That kernel needs
   its own construction, since the form operator on a half-line has continuous spectrum.
4. **Gaussian multiplicative chaos over path measures**, and the randomized-shift description of
   the polymer (QRV Theorem 3).
5. **Stationarity of the Hariya–Yor law** (BCY Theorem 1.8, modulo BCY Conjecture 4.2 outside
   u + v ≥ 0).

## Gaps

One, `wiener-full-support`, owned by StochasticCalculus, section "Layer 8: Cameron–Martin and
Wiener translations"; needed by 2.1, and through 2.1 by 2.2.

- **Statement.** The topological support of Wiener measure on C(ℝ≥0, ℝ), with the compact-open
  topology, is the set of paths starting at 0: every open set containing such a path has positive
  measure.
- **Route.**
  - The Cameron–Martin density of StochasticCalculus Layer 8 carries the positive probability
    that a Brownian path stays within ε of 0 up to time T (§6.2) to every ε-tube around a
    Cameron–Martin path.
  - Cameron–Martin paths are dense among continuous paths from 0.
- **Why it is not moved down.** It is a fact about Wiener measure, whose owner is
  StochasticCalculus. Its proof uses that roadmap's Cameron–Martin theorem.

## Sources

- All 14 manifest entries are `certified` and were read through the sources service. Each is an
  arXiv version recorded in the manifest.
- Locators were checked against the texts and moved to the exact item:
  - DDV: the extension by −∞ is in §3, p. 17, and the space E with its topology is in §1.
  - DOV: variance 2 is on p. 3 of §1, and the scale-s sheet on p. 5.
  - Dau23: Lemma 2.2, items 4 and 5; the network graph is on p. 3.
  - QRV: Proposition 12, item 1, and Lemma 25.
  - ACQ: Corollary 1.3 and Proposition 1.4.
  - AH23: Lemma 21.1 is on p. 223.
- The manifest's `locator` and `cited_for` fields were rewritten to match the README. No other
  field changed.
- AH23's arXiv text is an OCR extraction. Its displays were read on rendered pages during the
  triage, and the design cites only items located there.
- Sources that could not be read: none. No references request was needed.
- Walsh (1986), Hariya–Yor (2004) and Mueller (1991) are named for attribution only. The design
  cites their content through DQS, BCY and AKQ, so they are not in the manifest.

## Checks run

- Dependency check of the README against the merge order and content main
  (`gate --candidate … --only KPZUniversalityClassDictionary --order … --content …`):

  ```text
  candidate: KPZUniversalityClassDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
  depcheck: 29 roadmaps, 119 edges, 0 problem(s)
  ```

  No UPWARD and no CYCLE line.
- Full gate on a scratch copy of the final README, with a placeholder `Suggested.lean`
  (`import Mathlib`) and `metadata.toml`: every check 0 except two that come from the copy.

  ```text
  depcheck: NOT IN ORDER: KPZUniversalityClassDictionary (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
  ```

  The copy is not in the merge order and not a repository, so these two are expected.
- `roadmaps resolve` on the README reports no cross-roadmap citation and no Lean name found
  nowhere.
- Library names: the resolver does not check Mathlib or Tau Ceti names. Every backticked Mathlib
  and Tau Ceti name in the README was searched for by hand in the pins (Mathlib `9a422c5b`, Tau
  Ceti `f98bd9c3`) and found.
- Validation:
  - `design.validate_plan`: 0 problems;
  - `design.design_summary`: "9 layers, 19 targets, 71 tests, 1 gap (1 for suppliers)";
  - `sources check`: 0 problems.

## Untrusted text

Nothing read during the design contained instructions or anything else suspicious. That covers
the triage text, the supplier READMEs, the pull-request listings and the source texts.
