# PKG-KPZUniversalityClassDictionary

Package of the accepted design (REV-DESIGN-KPZUniversalityClassDictionary~3, accepted, 0
findings, notes C01, C02, C03, N01). Files written under `packages/KPZUniversalityClassDictionary/`:

- `README.md`;
- `Suggested.lean`;
- `metadata.toml` (`topic = "math.PR"`);
- `additions.json` and `additions/wiener-full-support.md` / `.lean` (the record of the plan's one
  gap);
- `sources.toml` (two entries changed).

`design/plan.json` is unchanged.

The README follows the design's text and order: Summary, Conventions, Layers 1–9 with nineteen
units, Downstream consumers, Scope and ownership, Exact supplier contracts and References. On top
of that text it has:

- the review notes applied;
- the corrections listed below;
- the Lean names of `Suggested.lean`, placed at the items they state;
- six new Checks.

All 19 targets keep their ids (1.1–1.2, 2.1–2.2, 3.1–3.2, 4.1–4.3, 5.1–5.3, 6.1, 7.1–7.2,
8.1–8.3, 9.1). Every worked example of the design is kept. Every Check is kept, with two
exceptions, both reworded rather than dropped:

- the design's 4.3 Check "the only Dirichlet geodesic is the straight segment" is now the theorem
  bullet `isGeodesic_dirichletMetric_iff` of 4.3;
- the first half of the design's 6.1 Check "Mass is not conserved" is now the API bullet
  `IsRobinEigenbasis.integral_robinHeatKernel_mul_exp`, and the Check cites it.

## Headline theorems

I listed these before writing the Lean file. They are the six summary headlines of the design,
split into the statements `Suggested.lean` makes.

| design headline | README | statement | Lean name | status |
|---|---|---|---|---|
| 1 Airy one-point law | 1.2 | stationary Airy line ensemble ⇒ `P(A₁(t) ≤ s) = F₂(s)` for all real `t, s` | `IsStationaryAiryLineEnsemble.measure_le` | stated |
| 2 avoiding bridges | 2.1 | `a < b`, `θ > 0`, strictly decreasing data, barriers `g < f` continuous on `[a, b]` into `[−∞, +∞]` clearing the data at both ends ⇒ the avoiding event has positive probability | `avoidingAcceptance_pos` | stated |
| 3 Dirichlet metric | 3.1 | the Dirichlet metric is a directed metric of negative sign on `ℝ²` | `isNegativeDirectedMetric_dirichletMetric` | stated |
| 3 Dirichlet metric | 4.3 | for `s < t`: geodesic on `[s, t]` ⇔ affine on `[s, t]` | `isGeodesic_dirichletMetric_iff` | stated |
| 4 Robin heat kernel | 6.1 | a Robin eigenbasis exists for `L > 0`, all real `μ, ν` | `exists_isRobinEigenbasis` | stated |
| 4 Robin heat kernel | 6.1 | the eigenfunction series converges uniformly on `[t₁, ∞) × [0, L]²`, `t₁ > 0` | `IsRobinEigenbasis.tendstoUniformlyOn_robinHeatKernel` | stated |
| 4 Robin heat kernel | 6.1 | the kernel does not depend on the eigenbasis (`t > 0`, `x, y ∈ [0, L]`) | `IsRobinEigenbasis.robinHeatKernel_eq` | stated |
| 4 Robin heat kernel | 6.1 | Chapman–Kolmogorov | `IsRobinEigenbasis.integral_robinHeatKernel_mul` | stated |
| 4 Robin heat kernel | 6.1 | `μ = ν = c`: the heat flow multiplies `e^(cx)` by `e^(c²t/2)` | `IsRobinEigenbasis.integral_robinHeatKernel_mul_exp` | stated |
| 5 Hariya–Yor weight | 8.3 | `L > 0`, real `u, v`: the weight is integrable under two independent Wiener measures, with positive mean | `integrable_hariyaYorWeight` | stated |
| 6 Skorokhod integrals | 5.3 | uniqueness of the L¹ Skorokhod integral | `IsSkorokhodIntegral.ae_eq` | stated |
| 6 Skorokhod integrals | 5.3 | bounded `F` measurable for the noise on `K`, `h ⊥ K` ⇒ `(F⟪e_n, h⟫)_n` has integral `F·W(h)` (the Walsh-agreement form) | `isSkorokhodIntegral_mul` | stated |
| 6 Skorokhod integrals | 5.3 | when the noise generates the σ-algebra, agreement with the Malliavin divergence on its domain | — | not statable at the pins: no divergence operator and no domain of it exist in pinned Mathlib or Tau Ceti; WienerChaosAndMalliavinCalculus §5.1 plans both |

These statements differ in form from the design's headlines.

- **Headline 2.** The design's "k ≥ 1" is not a hypothesis. For `k = 0`, `Measure.pi` over
  `Fin 0` is a Dirac mass and the event is everything, so the statement holds with value 1.
- **Headline 4.** The design's "continuous symmetric kernel":
  - symmetry holds term by term, by the definition `robinHeatKernel`;
  - continuity follows from the uniform-convergence theorem, since the partial sums are
    continuous;
  - neither is a separate Lean theorem;
  - the README's convergence bullet says both.
- **Headline 5.** "Finite mean" is strengthened to "finite positive mean". The weight is positive
  at every pair of paths when `L > 0`.
- **Headline 6, the Walsh agreement.**
  - For a bounded past functional `F` and a deterministic future `h`, the Walsh integral of
    `F h` is by definition (5.2) `F W(h)`.
  - The content is that this is also the Skorokhod integral. That is `isSkorokhodIntegral_mul`,
    with `K` the functions vanishing outside `(t₀, a] × D`.
  - The Walsh integral itself is not defined in the Lean file, and no headline needs it.

`Suggested.lean` has 24 declarations: the 12 theorems above, each with `sorry`, and 12
definitions with real bodies:

- `extendedAiryKernel`, `tracyWidomCDF`;
- `IsStationaryAiryLineEnsemble` (a structure);
- `bridgePath`;
- `IsNegativeDirectedMetric`, `dirichletMetric`, `pathLength`, `IsGeodesic`;
- `IsSkorokhodIntegral`;
- `IsRobinEigenbasis`, `robinHeatKernel`;
- `hariyaYorWeight`.

Each is used by a headline. `tracyWidomCDF` is the Fredholm series of `det(I − K_Ai)` on
`L²(s, ∞)`. RandomMatrices §8.4 owns `F₂` but is a roadmap, not a pinned library. The local
series is there only to state the one-point law. Its docstring, the README Scope section and the
module docstring all say so.

## Review notes applied

### REV-DESIGN~3/C01 (small correction) — applied

4.1 now cites only DOV in its definition parenthesis: "(DOV Definition 1.2)". Dau23 Definition
2.11 and DV21 Definition 1.22 moved to the construction sentence after the scale rule. That
sentence cites them, together with their agreement with the two conditions, as a theorem of the
field.

### REV-DESIGN~3/C02 (small correction) — applied

The Skorokhod headline in the Summary reads: "the L¹ Skorokhod integral is unique; when the noise
generates the σ-algebra it agrees with the Malliavin divergence on its domain; …". The matching
5.3 Check says that the generation hypothesis is needed: without it, `δ(u) + Y` is another
divergence. In Tau Ceti's terms the hypothesis is `TauCeti.gaussianL2 W P = ⊤`.

### REV-DESIGN~3/C03 (small correction) — applied

7.1 writes the weighted second-moment class as a display on the line with κ and T:
`E Z(r, y)² ≤ C g_(κr)(y − x)²` for all `r ∈ (0, T]` and `y ∈ ℝ`. It is followed by: "This is
AKQ (18), written there with κ = T = 1; it implies the heat-kernel-weighted second-moment
condition AKQ (19), within which AKQ quote uniqueness, and the field AKQ construct satisfies it."

- Witness: AKQ2014 lines 380–398 (the two displays and the sentence quoting uniqueness).
- 7.1 (uniqueness outside), 8.2 and 9.1 now say "the weighted second-moment class of 7.1".
- New 7.1 Check: at β = 0 the solution from `δ_x` has `E Z² = g_(κr)(y − x)²`, so `C = 1`.
  Meanwhile `sup_y E Z(r, y)² = (2πκr)^(−1)` is unbounded as `r → 0`. So the class is the
  weighted one, not a uniform bound.

### REV-DESIGN~3/N01 (format note) — applied

The three names now carry their namespaces everywhere they occur: Conventions, the 1.2 Checks,
6.1, 7.1 (*Needs* and Checks), the Layer 7 Dependencies and the Tau Ceti contracts. The names are
`TauCeti.IsDeterminantal.ae_det_nonneg`, `TauCeti.heatKernel` and `TauCeti.gaussWeierstrass`.

## Corrections made at the package stage

- **Summary rewritten to the house shape.**
  - Four headline bullets carry their hypotheses: Airy one-point law, avoiding bridges, Robin
    heat kernel, Skorokhod integrals with C02.
  - A paragraph follows with the two further statements: the Dirichlet metric and its geodesics,
    and Hariya–Yor integrability.
  - Then "How it sits in Tau Ceti" and a guide to the layers.
  - No Lean identifiers and no locators in the Summary.
- **Layer 3 gained `### Examples` and `### Dependencies`.** The design's Layer 3 ended after 3.2
  without them; every other layer had both. Examples: the Dirichlet metric with equality in the
  reverse triangle inequality along a straight segment, and last passage across linear functions
  with the semidiscrete metric of DV21 (1.2). Dependencies: Mathlib `EReal`, `UniformOnFun`,
  `ProbabilityTheory.IsBrownianReal` and compactness.
- **5.3 generalised to an isonormal process.**
  - The design worked on white noise on `(R, μ)` with `H = L²(μ)`. The README now states the
    definition for `TauCeti.IsIsonormal` on an infinite-dimensional separable real Hilbert space
    with a fixed orthonormal basis. White noise is the case `H = L²(μ)`, with bounded `e_n` for
    the measure form.
  - The design's "agreement with the Walsh integral" Check needed a product statement that 5.3
    did not have. A new theorem bullet, "a past functional times a future integrand"
    (`isSkorokhodIntegral_mul`), gives it, with its route (Gaussian integration by parts,
    WienerChaosAndMalliavinCalculus §4.3, then L² approximation of `F`).
  - The Walsh Check now applies that bullet with `K` the functions vanishing outside
    `(t₀, a] × D`.
  - The deterministic Check is now "the case `K = 0`, `F ≡ 1`".
  - The uniqueness bullet now writes out its route through Lévy's upward theorem and
    `σ(ξ_n : n ≥ 1) = σ(W)` up to null sets.
  - The σ(W)-measurability clause of the definition is explained: on a general probability space
    `S + Y` would otherwise satisfy the same identities. QRV work on the canonical space, where
    the clause is automatic.
  - *Needs* gained Tau Ceti `TauCeti.isonormalSigma`, `TauCeti.gaussianL2`,
    `TauCeti.cylinderGrad`, and Mathlib conditional expectation and Lévy's upward theorem.
- **6.1 Robin eigenbases.**
  - The design defined the Robin Laplacian as the form operator of the Robin form on the pinned
    `TauCeti.W1p`, with eigenbasis from `IsCoercive.exists_hilbertBasis_formOperator`. That is
    kept.
  - A Lean predicate on the form operator would need the operator's domain spelled out on `W1p`,
    and the headline statements only need the eigenfunctions. So a paragraph "Robin eigenbases"
    now defines the classical object:
    - `C²` functions on `ℝ` with `−φ_n″ = λ_nφ_n` on `[0, L]`;
    - the Robin conditions at 0 and L;
    - almost-everywhere agreement with an orthonormal basis of `L²(0, L)`.
  - The paragraph proves it equivalent to the form-operator basis. The eigenfunctions are
    explicit combinations of trigonometric or hyperbolic functions, smooth on `ℝ`; integration by
    parts gives the converse.
  - It notes that no eigenbasis exists for `L ≤ 0`.
  - The heat kernel is defined from any Robin eigenbasis. Basis independence is a theorem
    bullet: the integral against `f` is `e^(−tA/2)f`, and the kernel is continuous.
  - The design's single convergence bullet is split into four bullets: convergence (with the
    Bessel bound written out), independence, Chapman–Kolmogorov, and the exponential
    eigenfunction.
- **Indexing convention.** A Conventions bullet, "Indexing in `Suggested.lean`", says:
  - curves are indexed from 0 there, so curve `i` is `A_(i+1)`;
  - space-time points are `(x, s)`, space first;
  - bases and test-functional coordinates start at 0.
- **Scope.** "No other roadmap defines any of these." The design's sentence placing material in
  a Part II was dropped: the plan has no Part II, and the material it named stays under "Outside
  this roadmap". "Cited, not redefined" now says why `Suggested.lean` writes `F₂` as a series.
- **Exact supplier contracts.**
  - The StochasticCalculus §8.4 contract states only what is used, with no "must provide": every
    open set of paths in `C(ℝ≥0, ℝ)` (compact-open topology) containing a path that starts at 0
    has positive Wiener measure, so the standard Brownian bridge law has full support among
    paths vanishing at both ends; used by 2.1 and through it by 2.2.
  - Mathlib gained `MeasureTheory.Measure.pi`, `HilbertBasis` and `iteratedDeriv`, which the
    Lean statements use.
- **Checks added** (values recomputed in the table below):
  - 1.2 Fredholm series at its first terms;
  - 2.1 the clearance conditions are needed;
  - 3.1 pairs going back in time (why the extension off time-increasing pairs is −∞ and not 0);
  - 6.1 an eigenbasis is not unique;
  - 7.1 the weighted class at β = 0 (C03);
  - the 5.3 Wick-square Check now explains why the product theorem does not apply: `F = W(h)` is
    unbounded and not orthogonal to `h`.
- **Manifest** (`sources.toml`):
  - AKQ2014 `cited_for` drops 8.2: the README's 8.2 cites ACQ and QRV, not AKQ. Checked by
    comparing every source's `cited_for` with the README sections that cite it.
  - AH2023 locator gains "Lemma 4.8" (2.1 cites it, AH2023 line 1701).
  - DOV2022 keeps 2.2 in `cited_for`: 2.2 states the rate convention from DOV §1.

## What the README could not support

Nothing of the design was dropped or weakened. One headline clause has no Lean statement:
agreement of the Skorokhod integral with the Malliavin divergence. The pins have no divergence
operator and no domain for it, and WienerChaosAndMalliavinCalculus §5.1 is where they are
planned. The README keeps it as a 5.3 Check citing that section, and the module docstring of
`Suggested.lean` names it as not stated.

No notion was moved down from a later roadmap.

## The gap record

The plan has one gap: `wiener-full-support`, owed to StochasticCalculus "Layer 8: Cameron–Martin
and Wiener translations". Its record:

- `additions.json`: `{"slug": "wiener-full-support", "supplier": "StochasticCalculus", "layer":
  "Layer 8: Cameron–Martin and Wiener translations", "id": "8.4", "title": "full support of Wiener
  measure"}`.
  - On main, Layer 8 of StochasticCalculus has 8.1–8.3, so 8.4 is the next free id.
  - No open roadmap pull request has a StochasticCalculus §8.4 (I checked the two open heads that
    touch StochasticCalculus).
  - No other board package adds to StochasticCalculus.
- `additions/wiener-full-support.md`, the unit `### 8.4 full support of Wiener measure`:
  - the statement `brownian_fullSupport`: every nonempty open set of paths through a path
    starting at 0 has positive Wiener measure;
  - the route: restart at times `jδ` (§6.1), reflection (§6.2), the bound
    `(½(1 − 4P(B_δ ≥ ε/4)))^⌈T/δ⌉` near the zero path, Cameron–Martin translation by
    piecewise-linear paths (§8.2–§8.3) and their density, and the bridge consequence through §1.4;
  - two Checks;
  - *Needs* §1.2, §1.4, §6.1, §6.2, §8.2, §8.3.
- `additions/wiener-full-support.lean`: one theorem,
  `TauCetiRoadmap.StochasticCalculus.brownian_fullSupport`, fully qualified, over `import Mathlib`
  (the supplier file's header). Its hypotheses are:
  - `W` a probability measure on `C(ℝ≥0, ℝ)`;
  - `IsBrownianReal (fun t ω => ω t) W`;
  - `U` open, `ω ∈ U`, `ω 0 = 0`.

  The conclusion is `0 < W U`.

The README cites the supplier as StochasticCalculus §8.4 in 2.1 (its *Needs* line and its route),
the Layer 2 Dependencies, Scope and the contracts. It names no gap and has no "must provide".

The supplier's "Downstream consumers" list is not edited. The package unit format holds only the
unit, and the consumer line belongs to the supplier's own revision.

## Duplication sweep

By object, at the pins and in the roadmaps.

- **Pinned Tau Ceti (`f98bd9c`) and Mathlib.** Searched for:
  - line ensembles, Brownian Gibbs, avoiding bridges, the Airy line ensemble, extended Airy
    kernel, Airy sheet, directed landscape, directed metric, last passage;
  - space-time white noise, Walsh integral, Skorokhod integral, Robin, stochastic heat equation,
    KPZ, Hopf–Cole, Hariya–Yor, directed polymer, full support of Wiener measure.

  None of these is present. The hits are on other objects:
  - `TauCeti` "Skorokhod" is the càdlàg topology;
  - "Robin" is author names in Mathlib and Robinson–Schensted in Tau Ceti;
  - "Fredholm" in Tau Ceti is Fredholm modules.

  Neither pin has the Airy kernel or Fredholm determinants.
- **Main and the open roadmap heads.** Searched with `roadmaps grep -i` for the same objects. The
  hits are not on our objects:
  - Walsh = the Bernstein–Walsh inequality (AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials)
    and Boolean Walsh analysis (RandomSums);
  - Skorokhod integral = WienerChaosAndMalliavinCalculus's anticipating calculus, which it lists
    outside its scope;
  - Hopf–Cole = HamiltonJacobiAndConservationLaws §6.3, deterministic, compared only;
  - Airy line ensembles = DysonBrownianMotion, which names them outside its scope;
  - Tracy–Widom = RandomMatrices §8.4, cited;
  - LGV lattice paths in combinatorics roadmaps;
  - "full support" in unrelated roadmaps;
  - "Robin" = Robinson's theorem in FictitiousPlay.

  There are no matches for Brownian Gibbs, Airy sheet, stochastic heat equation, Hariya,
  directed polymer, space-time white noise, directed metric, or support of Wiener measure.
- **Board packages.** No other package defines these objects or adds to the suppliers' sections
  used here.

Removals: none. The one local copy is `tracyWidomCDF`, a series form of RandomMatrices §8.4's
`F₂`. It is not a second owner: §8.4 is cited for it in 1.2, Scope and the contracts, and the copy
exists only because the supplier is not pinned.

Ownership against open work:

- I searched the 32 open roadmap pull requests of `open-pull-requests.md` and the indexed heads as
  above; there is no second owner.
- No declaration of `Suggested.lean` shares its name with a declaration in a roadmap I can read.
  They all live in `TauCetiRoadmap.KPZUniversalityClassDictionary`; the addition lives in
  `TauCetiRoadmap.StochasticCalculus`, and that name is free there.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `extendedAiryKernel` | `s = t`; `s > t` vs `s < t` at equal `x`; PS02 transpose; 2 × 2 at two times | `K(t,x;t,y) = ∫₀^∞ Ai(x+u)Ai(y+u) du = K_Ai(x,y)`; `K(s,x;t,x) > 0`, `K(t,x;s,x) < 0`; transposed matrices, same determinants; `K_Ai(x,x)² − (neg) > 0` | non-Hermitian, determinants nonnegative as `TauCeti.IsDeterminantal.ae_det_nonneg` needs | none |
| `tracyWidomCDF` | `k = 0`, `k = 1`; series over `(−∞, s)` | `Fin 0 → ℝ` one point, Dirac volume, empty determinant `1`: term `1`; `−∫_s^∞ K_Ai(x,x) dx`; `K_Ai(x,x) ~ √(−x)/π` as `x → −∞`, divergent | Fredholm series of `det(I − K_Ai)` on `L²(s, ∞)`; `1 − F₂(s) ≤ ∫_s^∞ K_Ai(x,x) dx` | Check (1.2) |
| `IsStationaryAiryLineEnsemble` | `P = 0`; `P` of mass 2; `m = 0`; curve order | `m = n = 0` factorial moment forces `P univ = 1` (`TauCeti.IsDeterminantal.isProbabilityMeasure`); `Fin 0 × ℝ` empty, trivial; curve 0 is the top curve `A₁` | not vacuous by mass; no wrong normalisation | Conventions indexing bullet |
| `IsStationaryAiryLineEnsemble.measure_le` | `t` arbitrary; event identification; range | `K(t,x;t,y) = K_Ai(x,y)`, independent of `t`; `{A₀(t) ≤ s} = {N({0} × (s,∞)) = 0}`, since `A_i(t) < A₀(t)` for `i ≥ 1` a.s.; `F₂(s) ∈ [0,1]`, so `ENNReal.ofReal` is faithful | holds | none |
| `bridgePath` | `t = a`, `t = b`; variance; `θ = 1`, `[0,1]`, `t = ½` | `x + √(θ(b−a))·X(0) = x` a.s., `y` at `b`; `θ(b−a)·u(1−u)` with `u = (t−a)/(b−a)` `= θ(t−a)(b−t)/(b−a)`; `¼` | rate-θ bridge | none |
| `avoidingAcceptance_pos` | `k = 0`; `k = 1`, `θ = 1`, `[0,1]`, `x = y = 0`, `g ≡ −1`, `f ≡ +∞`; clearance dropped; continuity dropped; `g = f` at one point | Dirac, event `univ`, value `1`; `Z = 1 − e^(−2) ≈ 0.865`; `g ≡ 0`, `x = y = 0`: event empty, `Z = 0`; on `[0,2]`, `g = −\|t−1\|`, `f = \|t−1\|` off `1`, `g(1) = 0 < f(1) = 1`: paths squeezed to `0` at `t = 1` but must exceed `0` there, event empty; touching barriers: empty | every hypothesis needed; `k ≥ 1` not needed | Check (2.1, clearance) |
| `IsNegativeDirectedMetric` | `y − x` on `ℝ`; `(t−s)²` for `s ≤ t`, `−∞` else; why `≠ ⊤` | equality in the triangle; `(α+β)² ≥ α²+β²`; excludes `⊥ + ⊤` (`= ⊥` in `EReal`) from the inequality | as in DDV Definition 3.1 with sign reversed | none |
| `isNegativeDirectedMetric_dirichletMetric` | `p=(0,0)`, `q=(1,1)`, `r=(2,2)`; `q=(0,1)`; `0` instead of `−∞` off time-increasing pairs; `x = z ≠ y`; equal times | `−1 + −1 = −2 = d(p;r)`; `0 + −4 = −4 < −2`; `d(p;q) + d(q;r) = 0 + 0 = 0 > −50 = d(p;r)` with `r = (5, ½)`; one of `d(x;y)`, `d(y;x)` is `⊥`, sum `⊥ ≤ 0`; `⊥` | holds; the `−∞` extension is needed | Check added (3.1) |
| `pathLength`, `IsGeodesic` | trivial partition; `s = t`; `π(r) = r²` on `[0,1]` | `n = 0` gives `e(endpoints)`, so length `≤ e(endpoints)` always (geodesics maximise); no strictly monotone `τ` with `τ 0 = τ_last`, `⨅ ∅ = ⊤ ≠ 0`; uniform partitions `−(4n²−1)/(3n²)`: `−1`, `−1.25`, … `→ −4/3 < −1` | as DDV (1.3) | none |
| `isGeodesic_dirichletMetric_iff` | `γ(r) = r` on `[0,2]`; `γ(0)=0, γ(1)=0, γ(2)=2`; affine except one point; `s = t` | pieces `−Δ`, total `−2 = d`; partition `{0,1,2}`: `0 + −4 = −4 < −2`; strict Cauchy–Schwarz at that point, sum `< d`, so continuity is not needed; `s = t`: left side false, right side true | holds; `s < t` needed | promoted from design Check; `hst` |
| `IsSkorokhodIntegral` | constant `F` (`n = 0`); drop σ(W)-measurability | `∫ S · c = 0`, mean zero; `S + Y` with `Y ~ N(0,1)` independent of `W`: `E[Y F(ξ)] = 0`, identities still hold | clause needed on a general space | README explains the clause |
| `IsSkorokhodIntegral.ae_eq` | route; mass of `P` | `E[(S − S′)F(ξ_<n)] = 0` ⇒ `E[S − S′ \| σ(ξ_<n)] = 0`; Lévy upward; `W(φ) = Σ⟨φ, e_n⟩ξ_n` in `L²`; `TauCeti.IsIsonormal.isProbabilityMeasure` | holds | route written |
| `isSkorokhodIntegral_mul` | `K = 0`, `F ≡ 1`; `h ∉ Kᗮ`; Wick square; Walsh form | `W(h) = Σ_(j<n)⟨e_j,h⟩ξ_j + W(h′)`, `h′ ⊥ e_<n`, Stein: `E[ξ_jΦ] = E[∂_jΦ]`; `K = span h`, `‖h‖ = 1`, `F = tanh W(h)`: `E[F W(h)] = E[sech² ξ] > 0`, but integrals have mean 0; `E[W(h)²] = 1 ≠ 0`; supports `(t₀,a] × D` and `(a,b] × D` disjoint, so orthogonal | orthogonality needed | new bullet; Checks rewired |
| `IsRobinEigenbasis` | `L ≤ 0`; Neumann; `e^(cx)` with `μ = ν = c`; `ν = −c`; outside `[0, L]` | `volume.restrict (Icc 0 L) = 0`, `Lp = 0`, no `HilbertBasis ℕ`; `φ_k = (2/L)^(1/2)cos(kπx/L)`, `φ_k′(L) = −(2/L)^(1/2)(kπ/L) sin kπ = 0`, `λ_k = (kπ/L)²`; `u′(0) = c = c·u(0)`, `u′(L) = ce^(cL)`, eigenvalue `−c²`; `ce^(cL) ≠ −ce^(cL)`; extensions arbitrary | `L > 0` only in existence; sign at `L` pinned | Robin-eigenbasis paragraph; Check (non-uniqueness) |
| `exists_isRobinEigenbasis` | `L = 1`, `μ = ν = 0`; `μ = ν = 1` | `1, √2 cos(kπx)`, `λ_k = (kπ)²`; ground state `e^x/‖e^x‖`, `‖e^x‖² = (e² − 1)/2`, eigenvalue `−1` | as stated | none |
| `tendstoUniformlyOn_robinHeatKernel` | negative eigenvalues; unordered bases; `t₁ = 0` | finitely many `λ_n < Λ`, so the tail past them is `≤ C sup_(λ≥Λ) e^(−λt₁/2)(λ + c) → 0`, uniform on `t ≥ t₁` though partial sums grow; order-free, since all large `n` have `λ_n ≥ Λ`; at `t = 0`, `Σ φ_n(x)φ_n(y)` diverges | needs `t₁ > 0` | bullet with the Bessel bound |
| `robinHeatKernel_eq` | `φ′ = −φ`; swap two indices; `x` outside `[0, L]` | termwise equal; absolutely summable, reorder-invariant; extensions differ, kernels differ | needs `x, y ∈ [0, L]`, `t > 0` | Check (6.1) |
| `integral_robinHeatKernel_mul` | orthonormality; `r = t`, `x = y` | `∫₀^L φ_nφ_m = δ_nm` gives `Σ e^(−λ_n(r+t)/2)φ_n(x)φ_n(y)`; `p_(2t)(x,x) = ∫ p_t(x,z)² dz ≥ 0` | holds | none |
| `integral_robinHeatKernel_mul_exp` | `c = 0`; `c = 1`, `t = 2`, `x = 0` | Neumann `∫₀^L p_t(x,y) dy = 1`; `e^(c²t/2)e^(cx) = e ≈ 2.718`, growing in `t` | holds; mass not conserved for `c ≠ 0` | moved from Check to API bullet |
| `hariyaYorWeight`, `integrable_hariyaYorWeight` | `u = v = 0`; `u + v = 0`; `u = 1`, `v = 0`; `L = 0`; `L < 0` | weight `≡ 1`, mean `1`; mean `e^(u²L/2)·e^(u²L/2) = e^(u²L)`; `E[A] = ∫₀^L e^s ds = e^L − 1`, `E[1/A] ≥ 1/(e^L − 1)`; `0^(−(u+v)) = 0` for `u + v ≠ 0`, mean `0`; base `< 0`, `rpow` junk | positive everywhere for `L > 0`; `hL` needed | positivity added to the statement |
| `brownian_fullSupport` (addition) | drop `ω 0 = 0`; `ε = 1`, `T = 1`, `δ = 1/16` | `U = {ω(0) > 1}` open, `W U = 0` (`B₀ = 0`); `P(B_δ ≥ ¼) = P(N ≥ 1) ≈ 0.159`, `4P ≈ 0.635`, `(½ · 0.365)^16 ≈ 1.5·10^(−12) > 0` | `ω 0 = 0` needed | Checks in the unit |

## Elaboration

I ran `lake env lean` on `packages/KPZUniversalityClassDictionary/Suggested.lean` from the content
checkout. Output: exactly **12** warnings `declaration uses 'sorry'`, one per theorem. No other
message, no error.

The header:
- first line `module`;
- 17 Mathlib modules and 5 Tau Ceti modules (`Airy.Real`, `Determinantal.PointProcess`,
  `BrownianMotion.Bridge.Standard`, `BrownianMotion.WienerMeasure`, `Malliavin.Isonormal`);
- plain `import`s;
- no `set_option`.

Four of those Tau Ceti modules had no object files. I built them with `lake build` on the five
module names (8144 jobs, success), then elaborated.

The file was first elaborated with `import Mathlib`, also with exactly 12 `sorry` warnings and no
other message, and then narrowed to the explicit header.

`#check @name` pass:
- A scratch copy with `set_option pp.explicit true` and `#check @` of all 24 declarations was
  elaborated under both headers. The two outputs (530 lines each) are identical.
- I read the plain `#check` output against the README. Every binder the README states is in the
  elaborated type, for example:
  - `[MeasurableSpace Ω]`, `[NormedAddCommGroup H]` and `[InnerProductSpace ℝ H]` on the Skorokhod
    statements, from the section `variable`s;
  - `TauCeti.isonormalSigma (fun k : ↥K => W k)` on the product theorem;
  - `0 < L` only on `exists_isRobinEigenbasis` and `integrable_hariyaYorWeight`;
  - `s < t` on the geodesic theorem.
- Nothing changed after the pass.

The supplier addition: a scratch copy of StochasticCalculus `Suggested.lean` with
`additions/wiener-full-support.lean` appended elaborates with 41 `sorry` warnings (40 before) and
no other message.

## Checks run

Dependency check (the brief's command, after the last README edit):

    depcheck: 30 roadmaps, 120 edges, 0 problem(s)

There is no UPWARD, CYCLE or moved line. KPZUniversalityClassDictionary is in the merge order
after its suppliers.

Full gate on a scratch copy (`README.md`, `Suggested.lean`, `metadata.toml`):

    gate KPZUniversalityClassDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

`git=1` is the only failure, because the scratch copy is not a git repository.

- The worker's additions check (`additions.package_problems` on the package against the content
  checkout): `0 problem(s)`.
  - `apply_package` inserts the unit at the end of StochasticCalculus Layer 8, before its
    `### Examples`, as `### 8.4 full support of Wiener measure`.
  - It appends the declaration at the end of the supplier's `Suggested.lean`.
  - `lean_addition_problems`: `[]`.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
- The resolver does not check library names, so I checked them at the pins. A scratch file with
  `#check @` of all 51 Mathlib and Tau Ceti names the README cites elaborates with no error. This
  needed `lake build` of 13 more Tau Ceti modules (Sobolev, form operator, heat kernel, Girsanov,
  Itô and Malliavin cylinder modules; 12014 jobs, success).
- `sources.toml` parses (14 sources). Every source's `cited_for` was compared with the README
  sections citing it; the two differences are handled in the manifest bullet above.
- No text was fetched at this stage and none is requested; no `needs-references.toml` was written.
- Final sweep of the README for process words, "gap", "must provide", TeX, pull-request numbers
  and machine paths: none, apart from "the other way round" in a Conventions sentence on AH23's
  naming.

## Sources

Locators checked in the cached extractions at this stage:
- AKQ2014 lines 380–398: displays (18), (19) and the sentence on uniqueness, for C03;
- AH2023 line 1701: Lemma 4.8.

The README cites no source item the design did not already cite. The rewritten 5.3 and 6.1 cite
the same items as the design:
- QRV Definitions 8 and 10, Proposition 12 and Lemma 25;
- BCY Definition 4.1 and (100)–(101).

The design review verified these, and I did not re-read them. The new product statement
(`isSkorokhodIntegral_mul`) and the Robin-eigenbasis paragraph carry no source locator. Their
routes are written out in the README.

Manifest changes: AKQ2014 `cited_for`, AH2023 `locator` (above).

## Untrusted text

The roadmap READMEs read contained no instruction addressed to the worker. These were:
- StochasticCalculus, WienerChaosAndMalliavinCalculus, RandomMatrices, DysonBrownianMotion and
  HamiltonJacobiAndConservationLaws on main;
- the open heads named in the sweep.

Neither did the design review or the source extractions.
