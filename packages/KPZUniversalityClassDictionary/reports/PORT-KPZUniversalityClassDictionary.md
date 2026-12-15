# PORT-KPZUniversalityClassDictionary

- Branch: `roadmap/kpz-universality-class-dictionary`, from `75c826b` (main at `c85dc907d` plus the
  worker's supplier-addition commit, StochasticCalculus §8.4).
- Head commit: `2f4ea7abf` — "KPZUniversalityClassDictionary: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/KPZUniversalityClassDictionary/{README.md,Suggested.lean,metadata.toml}`.
  Nothing outside the folder was edited by the port.

## Build

`lake build TauCetiRoadmap.KPZUniversalityClassDictionary.Suggested`:

    Build completed successfully (8148 jobs).

12 warnings, all "declaration uses sorry" (one per theorem); no errors, no other warning.

## Gate

    gate KPZUniversalityClassDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

Dependency check (`gate --depcheck … --movable --content …`):

    depcheck: 31 roadmaps, 121 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Draft pull request body

This pull request adds the roadmap KPZUniversalityClassDictionary, a dictionary of the objects in
which current research on the Kardar–Parisi–Zhang universality class states its theorems, at the
generality those theorems need and with computed Checks that pin every normalisation the sources
disagree on (Airy ensembles of rate 1 and 2, Robin data with and without the half shift, the KPZ
constants, time-first versus space-first coordinates). Its zero-temperature strand defines line
ensembles, the stationary Airy line ensemble through the extended Airy kernel, avoiding Brownian
bridge ensembles and the Brownian Gibbs property, directed metrics and last passage values, the
Airy sheet, the directed landscape and geodesic networks; its positive-temperature strand defines
space-time white noise with the Walsh and L¹ Skorokhod integrals, Robin heat kernels on an
interval, Itô–Walsh and Wick-ordered mild solutions of the stochastic heat equation, Hopf–Cole
solutions of the KPZ equation (including the open KPZ equation and its stationarity notion), the
KPZ one-point and crossover laws, the Hariya–Yor law and the continuum directed random polymer.
Existence and uniqueness of these random objects are the theorems of the field and stay outside,
so each main object is a predicate on a law or a random field; `Suggested.lean` states the
theorems the definitions carry by themselves: the Tracy–Widom one-point law of the Airy line
ensemble, positivity of the acceptance probability of avoiding bridges (which makes the Brownian
Gibbs property well defined), the Dirichlet metric as a directed metric with straight geodesics,
uniqueness and the product formula for the L¹ Skorokhod integral, the Robin heat kernel
(existence of a classical eigenbasis, uniform convergence, basis independence,
Chapman–Kolmogorov, the exponential eigenfunction), and integrability of the Hariya–Yor weight.
The roadmap builds on StochasticCalculus (to which it adds §8.4, full support of Wiener measure),
WienerChaosAndMalliavinCalculus, DeterminantalPointProcesses, SpatialPointProcessFoundations,
SpecialFunctionsAiry and RandomMatrices, all on main; no other roadmap on main or in an open pull
request owns any of these objects.

## Dependencies that are still pull requests

None. Every supplier is on main: StochasticCalculus (including the new §8.4, applied on this
branch by the worker's commit `75c826b`), WienerChaosAndMalliavinCalculus,
DeterminantalPointProcesses, SpatialPointProcessFoundations, SpecialFunctionsAiry, RandomMatrices.
No id this README cites is defined only by an open revision.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the acceptance-test form: 12 headline theorems
with `sorry`, 12 definitions with real bodies that their statements need, no sorry'd data, no
padding, no `set_option`, specific Mathlib imports and five `TauCeti.*` modules. It is byte-identical
to the package's file. The two summary headlines that are not statable at the pins (agreement of
the L¹ Skorokhod integral with the Malliavin divergence — no divergence at the pin, whose Malliavin
files are `Isonormal`, `Cylinder` and `WickPower`; and the identification of `F · W(h)` with the
Walsh integral — no Walsh integral at the pin) are named in the module docstring with the missing
carrier. No statable headline is absent: the one-point laws of the Airy sheet and of the directed
landscape (4.1, 4.2) follow in a line from 1.2 once their README-defined law predicates exist and
are not headlines of the summary.

Mechanical binder check: I appended `#check @name` for all 24 declarations of the file and for 44
library declarations the README names (with temporary extra imports) to the module, elaborated it
once with the brief's `lake build` command, and restored the file. All 68 elaborate. The 24
elaborated types are those of the package's signature file; each matches its README statement (the
three section binders of the Skorokhod block appear in `IsSkorokhodIntegral`,
`IsSkorokhodIntegral.ae_eq` and `isSkorokhodIntegral_mul`; `TauCeti.IsIsonormal` carries the
probability-measure hypothesis through `IsIsonormal.isProbabilityMeasure`). Nothing changed.

## Supplier replacements and duplication removals

None needed; nothing removed.

- Library: the pinned Tau Ceti (`f98bd9c`) has no Tracy–Widom function, Airy kernel (`airyKernel`
  is only a local copy in RandomMatrices' `Suggested.lean`), directed metric, last passage value,
  Robin kernel, Walsh integral, space-time white noise, L¹ Skorokhod integral or Malliavin
  divergence; Mathlib (`9a422c5`) has none either. `tracyWidomCDF` stays a local copy in this
  roadmap's namespace of the object RandomMatrices §8.4 owns, as the README says (a roadmap module
  cannot be imported).
- Roadmaps on main and the open heads, searched by object (`roadmaps grep` at the heads of the 319
  open roadmap pull requests and on main, plus a direct grep of the 33 checkouts the brief lists):
  directed landscape, Airy sheet, Airy line ensemble, Brownian Gibbs, line ensemble, extended Airy
  kernel, Airy process, last passage, directed metric, geodesic network, space-time white noise,
  cylindrical Wiener, Walsh integral, stochastic heat equation, KPZ, Kardar, Hopf–Cole, Robin heat
  kernel/eigenbasis/Laplacian, Hariya, directed polymer, full support of Wiener measure, Gaussian
  multiplicative chaos. Hits are only the ones the README already handles: DysonBrownianMotion
  (Airy line ensembles outside its scope), RandomMatrices §§8.3–8.4 (F₂, cited),
  WienerChaosAndMalliavinCalculus §5.1 and §7.2 (the divergence on its L² domain, cited; its
  "anticipating calculus" exclusion is a different object from the L¹ integral of 5.3),
  HamiltonJacobiAndConservationLaws §6.3 (deterministic Hopf–Cole, comparison),
  GeneralEllipticBoundaryProblems §5.2 (Robin problem, comparison), LorentzianGeometry §6.1 (time
  separation, comparison). One mention the README does not list: YoungIntegrationAndRoughPaths
  names KPZ among the singular SPDE (renormalised models) it leaves outside its scope; that is the
  regularity-structures solution theory, not the Hopf–Cole objects owned here, so there is no
  overlap. The only open-checkout hit (LengthSpacesAndPointedLimitsDictionary, "full support" of a
  limit measure) is unrelated.
- This roadmap is the owner of the nineteen sections of its "Scope and ownership": no roadmap on
  main or in an open pull request defines them, and none of its declarations shares a fully
  qualified name with a declaration in a roadmap I can read.

## Upstream-reviewer fixes made in the port

1. **Opening overview.** It ran to 669 words and carried an ownership sentence ("No other roadmap
   owns the space-time stochastic integrals"). The guide to the layers moved, whole, under
   `## How to read the build` directly after the overview (with one added sentence saying that
   each `*Needs:*` line lists what a section's statements and routes use); the strand sentences
   were tightened; the ownership sentence was dropped (it stands in "Scope and ownership"). The
   overview is now 548 words, four headline bullets plus the two further statements, unchanged in
   content.
2. **Overview hypotheses brought to the layers'.** The Skorokhod bullet now says "an isonormal
   process on a separable infinite-dimensional Hilbert space with a fixed orthonormal basis", as
   5.3 and `HilbertBasis ℕ ℝ H` require; the Robin bullet names the heat equation, "the heat kernel
   of ∂_t = ½∂²_x with these conditions", as 6.1 does.
3. **Accepted review's C03 (small correction), applied.** 4.3 now opens "Let e be a real-valued
   function on ℝ⁴↑", says that `pathLength` and `IsGeodesic` take e with extended-real values (such
   as the extension of 3.1) and that the facts of the section use real values, and gains the
   reviewer's instance as a negative-control Check: e = −∞ on pairs starting before time 0 and the
   Dirichlet metric otherwise has the reverse triangle inequality, every path on [−1, 1] is a
   geodesic of length −∞, but the restriction of r² to [0, 1] has length −4/3 < −1 and is not one.
4. **Timeless contract.** The StochasticCalculus §8.4 contract said "the last section of Layer 8",
   a positional claim that a later section of that layer would falsify; the clause is removed.

The accepted review's C01 (5.2, unbounded heights) and C02 (4.2 locator of L_ε → d) were already
applied in the package by the red-team repairs (FIX-RT~2 and FIX-RT~1); I confirmed both texts.

## Unresolved

- **Accepted review's N01 (format note), outside this folder.** StochasticCalculus Layer 8's
  `### Dependencies` line names "Layers 1 and 3" while the new §8.4 also rests on §6.1 and §6.2.
  The port edits no other roadmap's folder, and the worker's addition commit did not touch that
  list. The worker may append, at the end of the old line
  "*Needs:* Layers 1 and 3 for Wiener laws … supplies the finite-grid extension route.", the
  sentence "§8.4 also uses §6.1 and §6.2." (a sentence appended inside the supplier's Dependencies
  list, which the addition rules allow).
- `roadmaps resolve` checked against a newer main (`7818c59`) than this branch's base; it found
  every citation. The StochasticCalculus heading list on the depcheck content checkout
  (`c85dc907d`) still ends Layer 8 at §8.3, so §8.4 is free there.
- No suspicious text in any file read.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SpecialFunctionsAiry §1.1, §3.4, §3.6, §8.5 | yes (Definitions; Oscillatory and rotated expansions; Consequences on the real line; The Airy kernel) | yes | Ai, boundedness on (−∞, 0], decay, K_Ai and its bound on [s, ∞) |
| 1.2 | DeterminantalPointProcesses §1.1, §2.1, §2.4 | yes | yes | Hadamard; count-form definition; `void_probability_eq_tsum` for a.e. PSD kernel with locally integrable diagonal |
| 1.2 | SpatialPointProcessFoundations §1.1 | yes | yes | point measures and counts |
| 1.2 | RandomMatrices §8.4, §8.3 | yes ("Bulk and edge limits"; "Determinantal point processes from continuous kernels") | yes | F₂ = det(I − K_Ai), trace bound; joint count laws |
| 2.1, 9.1 | StochasticCalculus §1.4 | yes ("transformations") | yes | bridge map and covariance |
| 2.1 | StochasticCalculus §6.2 | yes | yes | reflection, for the e^(−2m²) Check |
| 2.1 | StochasticCalculus §8.4 | yes, on this branch ("full support of Wiener measure") | yes | open sets meeting paths from 0 have positive measure; bridge law full support |
| 5.1, 8.3 | StochasticCalculus §1.1, §1.2, §1.3 | yes | yes | continuous modification; Wiener space; filtered laws |
| 5.2 | StochasticCalculus §§3.1–3.2 | yes | yes | predictable measures; simple-process completion |
| 8.3 | StochasticCalculus Layer 8 | yes | yes | Cameron–Martin densities of the drift form |
| 5.1, 5.3 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes | isonormal processes |
| 5.3 | WienerChaosAndMalliavinCalculus §§4.1–4.3, §5.1 | yes | yes | integration by parts, 𝔻¹,², chain rule; divergence and its domain |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `extendedAiryKernel`, both branches | s = t; s < t bound; t ↓ s on the diagonal | s = t: ∫₀^∞ Ai(x+u)Ai(y+u) du = K_Ai; s < t: ≤ C²∫_(−∞)^0 e^(u(t−s)) du = C²/(t−s); diagonal ≈ −∫₀^∞ e^(−vδ)/(2π√v) dv = −(4πδ)^(−1/2) | as stated in 1.2 | none |
| `tracyWidomCDF` | k = 0 term; k = 1 term; series over (−∞, s) | det of 0×0 = 1 on the one-point space; −∫_s^∞ K_Ai(x,x) dx; K_Ai(x,x) ~ √(−x)/π diverges | as the 1.2 Check states | none |
| `IsStationaryAiryLineEnsemble` | m = 0 (Fin 0 × ℝ empty) | N = 0; ae_det_nonneg: n = 0 gives det = 1 ≥ 0, n ≥ 1 vacuous; factorial moments: n = 0 gives P(univ) = 1, n ≥ 1 gives 0 = 0 | satisfiable, not vacuous | none |
| `IsStationaryAiryLineEnsemble.measure_le` | m = 1, top curve; P = 0 | {N(s,∞) = 0} = {A₀(t) ≤ s} by ordering; P = 0 excluded by `IsDeterminantal.isProbabilityMeasure` | true | none |
| 1.2 one-point laws of R₁, ℒ₁ | P(A₁(t) − t² ≤ s); P(2^(−1/2)R₁(t) ≤ s) | F₂(s + t²); F₂(√2 s + t²) | true | none |
| `bridgePath` | a = 0, b = 1, θ = 1, t = ½; general t | variance θ(b−a)u(1−u) = ¼; = θ(t−a)(b−t)/(b−a) | rate-θ bridge | none |
| `avoidingAcceptance_pos` | k = 0; f = ⊤, g = ⊥; touching data x = g(a) | Fin 0: set = univ, measure 1 > 0; positive; excluded by `ha` (strict) | true; hypotheses needed | none |
| 2.1 Check, flat barrier | k = 1, θ = 1, [0, 1], g ≡ −1 | P(min < −1) = e^(−2) = 0.1353; Z = 0.8647 | true | none |
| `isNegativeDirectedMetric_dirichletMetric` | p = q; p = r ≠ q; chain (0,0),(1,1),(2,2); q = (0,1); leg back in time | 0 + e = e; one leg ⊥; −1 − 1 = −2 = d(p,r); 0 + (−4) = −4 < −2; ⊥ + x = ⊥ ≤ anything | true | none |
| `pathLength`, `IsGeodesic` | s ≥ t | no StrictMono partition, inf = ⊤ ≠ e(p;p) = 0 | headline assumes s < t | none |
| `isGeodesic_dirichletMetric_iff` | γ = r² on [0, 1]; affine γ | uniform n-partition: −(4n²−1)/(3n²) → −4/3 ≠ −1; affine: Σ slope²Δtᵢ = (Δx)²/(t−s) | true both ways | none |
| 4.3 restriction bullet | e = −∞ before time 0, Dirichlet after; r² on [−1, 1] | whole path: −∞ = −∞ (geodesic); restriction to [0, 1]: −4/3 < −1 | needs e real-valued | C03 applied, Check added |
| `IsSkorokhodIntegral.ae_eq` | D = S − S′ | E[D F(ξ₀..ξ_(n−1))] = 0 for all test F ⇒ E[D | σ(ξ₀..ξ_(n−1))] = 0; Lévy upward with σ(ξ) = σ(W) mod null sets ⇒ D = 0 a.s. | true | none |
| `isSkorokhodIntegral_mul` | K = 0, F ≡ 1, h = e₀; F = W(h), h ∉ Kᗮ | S = ξ₀, E[ξ₀Φ] = E[∂₀Φ] (Stein); W(h)² vs W(h)² − 1, means 1 vs 0 | true; Kᗮ needed | none |
| 6.1 form and coercivity | −u″ = λu with Robin data; trace inequality | ∫u′w′ = νu(L)w(L) − μu(0)w(0) + λ⟨u,w⟩ ⇒ q = λ⟨u,w⟩; q + c‖u‖² ≥ ½‖u‖²_H¹ for c ≥ ½ + (|μ|+|ν|)(1/L + 1/ε) | true | none |
| `exists_isRobinEigenbasis`, L ≤ 0 | L = 0, L = −1 | L²(volume.restrict(Icc 0 L)) = 0; no `HilbertBasis ℕ` of the zero space | no eigenbasis, so the four theorems are vacuous only there; the existence theorem asks 0 < L | none |
| `tendstoUniformlyOn_robinHeatKernel` | negative eigenvalue −c² on [t₁, ∞); arbitrary enumeration | finitely many n with λₙ < Λ lie in the partial sums for N large; tail has λₙ ≥ Λ ≥ 0, e^(−λt/2) ≤ e^(−λt₁/2), bound C·sup_(λ≥Λ) e^(−λt₁/2)(λ + c) → 0 | true | none |
| `integral_robinHeatKernel_mul_exp` | μ = ν = 1, L = 1; ν = −1 | u = eˣ: u′(0) = 1 = u(0), u′(1) = e = u(1), −u″ = −u, factor e^(t/2); with ν = −1, u′(1) = e ≠ −e | true; sign at L pinned | none |
| 6.1 Neumann Check | μ = ν = 0 | λ_k = (kπ/L)², as `TauCeti.PDE.mixedEigenvalue_laplacian_intervalDomain_empty` states at the pin | true | none |
| Conventions, heat kernels | `TauCeti.heatKernel` at the pin, finrank ℝ ℝ = 1 | heatKernel (t/2) x = (2πt)^(−1/2)e^(−x²/(2t)) = g_t(x); heatKernel 1 0 = (4π)^(−1/2) = 0.282; g₁(0) = 0.399 | true | none |
| 7.1 δ-datum class | E Z(r,x)² ≥ (E Z)² | g_(κr)(0)² = (2πκr)^(−1), unbounded as r → 0 | true | none |
| 8.1 Hopf–Cole algebra | Z = e^(λh/κ) | (κ/2)Z_xx = Z[(λ/2)h_xx + (λ²/(2κ))h_x²] = (λ/κ)Z[(κ/2)h_xx + (λ/2)h_x²]; noise βZξ, β = λσ/κ | true | none |
| 8.1 data-condition Check | h₀ = xN² | E e^(2xN²) = ∞ iff 2x ≥ ½ iff x ≥ ¼ | true | none |
| 8.2 F_T vs F_KPZ, T = 1 | p(1,0) | (2π)^(−1/2) = 0.399; F₁(s) = F_KPZ(1, 0.399e^(s−1/24)) | true | none |
| `integrable_hariyaYorWeight` | u = v = 0; u + v = 0; u = 1, v = 0; 0 < 2m < 1 | 𝒲 = 1; E𝒲 = e^(u²L); E A = e^L − 1, E𝒲 ≥ 1/(e^L − 1) = 0.582 at L = 1; A^(2m) ≤ 1 + A; E e^(−2vD_L) = e^(4v²L), square root e^(2v²L) | true | none |
| 8.3 moments | 𝒲² | weight of (2u, 2v); E e^(2pB₁(x)) = e^(2p²x), square root e^(p²x) | true | none |
| 9.1 β = 0 Checks | point-to-line | Z(x, 0; 1, ∗) = ∫ g₁(y − x) dy = 1 | true | none |
| `ContinuousMap.borel_eq_iSup_comap_eval` hypotheses (1.1) | read at the pin | SecondCountable X, Y; LocallyCompact X; Regular Y | as 1.1 states | none |


Pull request: #6444 (roadmap/kpz-universality-class-dictionary at 2f4ea7a)
