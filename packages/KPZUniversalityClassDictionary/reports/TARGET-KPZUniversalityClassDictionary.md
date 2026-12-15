# TARGET-KPZUniversalityClassDictionary: report

**Verdict: design**, under the name KPZUniversalityClassDictionary, with no base and no owner.

Nothing owns the line-ensemble, last-passage, Airy-sheet or landscape strand, or the SPDE strand of this target:
- no roadmap on main;
- no open roadmap pull request;
- no board package or board issue;
- neither pinned library.

No open target or design on the board overlaps it, so there is no merge.

The filed text needed corrections, recorded in `target.md` as changes 1–12:
- two dependency cycles in its layer order;
- a "planned Walsh integral" that no roadmap plans;
- a "proposed" GaussianMultiplicativeChaos roadmap that does not exist;
- QRV's main theorems, which concern a different (Wick-ordered, planar) heat equation;
- several narrower-than-source definitions and Checks.

The brief has nineteen sections in nine layers.

## What I read

- **The filed text.** I fetched board issue #34084 in TauCetiProject/TauCetiRoadmapJobs with `gh issue view`. Its body matches the brief's quoted statement, and nothing was truncated. It has fifteen definitions in nine layers, the rules and six known sources.
- **Roadmaps on main** (content checkout, commit 4d3f2a7ad):
  - StochasticCalculus: Layer 1 (§§1.1–1.5), §§3.1–3.2, Layers 7–8, §9.4, "Scope and ownership" (SPDEs excluded).
  - WienerChaosAndMalliavinCalculus: Layer 1, §§4.1–4.3, §5.1, Layer 7, "Beyond this roadmap".
  - DeterminantalPointProcesses: Conventions, §2.1, "Scope and ownership" (non-Hermitian space-time kernels excluded as a subject).
  - SpecialFunctionsAiry: §1.1, §8.5.
  - RandomMatrices: §§8.3–8.4.
  - PDE: "Scope and ownership", §6.3.
  - HeatEquationOnTheLineAndWidder: Conventions, §§1.1–1.2.
  - GeneralEllipticBoundaryProblems: §5.2 (Robin only in an index Check).
  - OperatorTheory/UnboundedOperators: §4.7.
  - SchrodingerOperatorsAndSpectralTypes: form-order Checks; the Neumann Laplacian on H¹.
  - SpecialFunctionsMathieu: §3.1 (separated Sturm–Liouville, Dirichlet and Neumann only).
  - DysonBrownianMotion: "Scope and ownership" (Airy line ensembles excluded).
  - HamiltonJacobiAndConservationLaws: §6.3 (Hopf–Cole for Burgers, in a Check).
  - MonteCarloMultilevelAndSDESchemes: "Beyond" (no Q-Wiener carrier anywhere).
  - LorentzianGeometry: §6.1 (time separation).
  - SpatialPointProcessFoundations: §1.1.
- **Open pull requests.** I searched with `roadmaps grep` over the heads of every open roadmap pull request and main, for:
  - KPZ / Kardar / Hopf–Cole, Airy line ensemble / Airy sheet / Airy process, directed landscape, line ensemble, Brownian Gibbs, last passage;
  - stochastic heat equation, Walsh integral, martingale measure, white noise, cylindrical / Q-Wiener;
  - directed / random polymer, Tracy–Widom, Robin boundary / Robin heat;
  - directed metric, quasi-metric / reverse triangle, Hariya / Matsumoto–Yor, multiplicative chaos, mild solution.

  The only hits are:
  - Kisin–Pappas–Zhou citations ("KPZ") in #4629, a different subject;
  - the Hopf–Cole Check in HamiltonJacobiAndConservationLaws;
  - DysonBrownianMotion's exclusion of Airy line ensembles;
  - RandomMatrices' Airy kernel and F₂;
  - "Walsh" in unrelated senses (Bernstein–Walsh, Walsh functions, Walsh maps);
  - "quasi-metric" in InjectiveMetricSpacesAndTightSpans (#3911) and RealVariableHarmonicAnalysis, both a different notion;
  - "predictable σ-field" in PointProcesses (#417), for marked point-process integrands.

  `roadmaps list` shows no KPZ, SPDE or polymer roadmap among the open pull requests. The nearest are FirstPassagePercolationShapeTheorem (#6081) and TurningPointsAndUniformAiryExpansions (#3471), neither of which defines these objects. The job's open-pull-request file lists 29 new roadmaps, none on this subject.
- **Board packages and issues.**
  - A grep of `packages/` for the same objects finds only "martingale measure" in DiscreteTimeFinance reviews (finance).
  - `board-packages-index.txt` lists no package under review.
  - `gh issue list` on TauCetiProject/TauCetiRoadmapJobs for GaussianMultiplicativeChaos, multiplicative chaos, stochastic heat, SPDE, Walsh, white noise, directed landscape and Airy finds only this issue, plus closed RandomMatrices errata and PDE gate jobs.
- **Open targets and designs listed in the brief.** I compared against all twelve by object. Ten are dictionary targets on other subjects: triangulated categories, hyperkähler geometry, harmonic maps, Donaldson–Thomas theory, Einstein evolution, motivic homotopy, tensor-triangular geometry, fluid interfaces, wrapped Fukaya categories, and the minimal model program. The other two are DESIGN-PolyhedralAndCubicalComplexesDictionary (metric cell complexes) and TARGET-EmbeddedContactHomologyDictionary. None defines a random line ensemble, a directed metric, an SPDE or a polymer, so there is no merge.
- **Pinned libraries.**
  - Mathlib:
    - `ContinuousMap.measurableSpace` (= `borel`) and `ContinuousMap.borel_eq_iSup_comap_eval` (hypotheses read: X second countable and locally compact, Y second countable and regular);
    - `ProbabilityTheory.cond`, `ProbabilityTheory.condExpKernel`, `MeasureTheory.Filtration.predictable`;
    - `ProbabilityTheory.IsBrownianReal`, `ProbabilityTheory.gaussianPDFReal`.
  - Tau Ceti:
    - `Real.airyAi`;
    - `TauCeti.IsDeterminantal` with `PointMeasure` (`Probability/Determinantal/PointProcess.lean`; no Hermitian requirement on K);
    - `TauCeti.IsIsonormal`, `TauCeti.exists_isIsonormal`, `TauCeti.isonormalSigma`, `TauCeti.cylinderGrad`;
    - `TauCeti.wienerMeasure` on `C(ℝ≥0, ℝ)`;
    - `TauCeti.brownianBridge`, `brownianBridgeMeasure`, `brownianBridgeKernel`, `standardBrownianBridgeMeasure`;
    - `TauCeti.heatKernel`, the kernel of ∂_t = Δ.

    A grep for quasimetric, Lawvere metric, hemimetric, Walsh-integral and SPDE carriers found nothing relevant.

## Why the verdict

- **Not a duplicate.** Every object of the target is either unowned or owned only in a narrower or one-time form, which the brief cites:
  - RandomMatrices §8.4: the one-time Airy kernel process and F₂;
  - WienerChaosAndMalliavinCalculus §5.1: the L² divergence;
  - StochasticCalculus §1.4 and Tau Ceti: Brownian bridges;
  - PDE §6.3 and Tau Ceti: the whole-line heat kernel.
- **Not a Part II.** No existing roadmap is continued in its own direction. StochasticCalculus explicitly excludes SPDEs. DysonBrownianMotion excludes Airy line ensembles. RandomMatrices stops at fixed-time edge statistics.
- **Not a merge.** No open target or design plans any of these objects.

## Changes to the filed text, with the evidence

The numbering is that of `target.md`.

1. **Cycles in the filed order.**
   - Filed Layer 4 uses p^B, defined in filed Layer 6, whose Needs line cites filed Layer 4.
   - The filed landscape entry uses the directed-metric convention of filed Layer 7.
   - Both are reordered (§6.1 before §7.1; §3.1 before §3.2 and §4.x).
2. **Walsh integral.**
   - WienerChaosAndMalliavinCalculus §7.2 reads "every square-integrable process adapted to the Brownian filtration is in the domain of δ, and δ(u) is its Itô integral", for one Brownian motion on [0, T].
   - Its Beyond section has no space-time integral.
   - StochasticCalculus "Scope and ownership": "General SPDEs and infinite-dimensional noise are outside this finite-dimensional roadmap".
   - MonteCarloMultilevelAndSDESchemes, Beyond: "No carrier for Hilbert-space-valued Q-Wiener processes and their stochastic integrals exists in Mathlib, Tau Ceti or a roadmap".

   So §5.1–§5.2 are this roadmap's own. DQS (2.1) and Proposition 2.6 give the series and Walsh forms (DQS2011 lines 151–206, 342–384, 464–467).
3. **QRV's equation.**
   - QRV Definition 1 (QRV2022 lines 88–102) is the planar Wick-ordered equation with time-independent planar white noise, through a Skorokhod integral (Definitions 8 and 10, lines 538–568).
   - Theorem 5 (lines 315–319) is QRV's main KPZ-fluctuation statement. It is about that u, and defines F_KPZ(t, a) = P(z(0, t) ≤ a).
   - The one-dimensional Wick-ordered equation is Definition 34 (lines 1501–1513), equal to the Itô solution by Theorem 4 (lines 290–311).

   Hence §5.3 and §7.2.
4. **GMC.** No roadmap, pull request, package or board issue exists (searches above). The CDRP is defined by finite-dimensional densities: AKQ Definition 4.1 and §5.1 (AKQ2014 lines 556–564, 830–833). The randomized-shift form is QRV Theorems 3–4.
5. **Brownian Gibbs generality.**
   - CH14 Definition 2.2 is for any interval Σ ⊆ ℤ, with +∞ and −∞ for missing neighbours (CH2014 lines 248–288).
   - Rate 2 for the unscaled parabolic ensemble: Dauvergne 2023 Lemma 2.8 (Dau2023 lines 586–592) and DOV §1 (DOV2022 lines 77–81, "variance 2").
6. **Random initial data.**
   - BCY's notion of stationarity starts the equation from a random h₀ (BCY2023 lines 356–363).
   - CS18 Definition 2.5 adapts the solution to σ{Z₀, W|[0,T]} (CS2018 lines 461–493).
7. **Hopf–Cole through h.** BCY Definition 4.1 requires Z with values in ℝ_{>0} (BCY2023 lines 3013–3032). Positivity is CS18 Proposition 2.7 and AKQ Theorem 3.1(iv), both theorems.
8. **Robin kernel.**
   - BCY (101) characterises p^{μ,ν} as "the unique solution" (BCY2023 lines 3042–3056).
   - GeneralEllipticBoundaryProblems has the Robin problem only in a Check of §5.2.
   - SpecialFunctionsMathieu §3.1 covers only the four Dirichlet/Neumann combinations.
   - PDE §6.3 is the whole-space semigroup.
9. **Crossover.** ACQ (1.13): F_T(s) = P(F(T, X) + T/4! ≤ s), with Z = p·e^F by (1.10) (ACQ2011 lines 122–155). QRV Theorem 5 uses the law of z itself.
10. **Hariya–Yor law.** BCY Definition 1.7, (8)–(9) (BCY2023 lines 383–395). Theorem 1.8 is "proved here modulo Conjecture 4.2" (line 396). The earlier results for u + v ≥ 0, L = 1 are at lines 363–366.
11. **Wording.**
    - The filed KPZ Check 2 is self-contradictory as written.
    - The filed bridge Check 2 should read "almost every".
    - The independence clause: DOV Definition 1.4 uses disjoint open intervals (DOV2022 lines 161–167); DDV Definition 3.2 uses closed ones (DDV2024 lines 744–745).
12. **Suppliers.** Corrected as in `target.md`.

**Checks verified by hand.** I recomputed every filed Check:
- the LPP values for linear curves;
- the scale-composition laws S_σ and L_ε;
- the Dirichlet-metric reverse triangle inequality (Cauchy–Schwarz);
- the zero-noise Hopf–Cole profile;
- the Hopf–Cole differentiation for σ = 0. The (λ/2)h_x² term comes out exactly, with no remainder.

I also computed these new Checks:
- the non-Hermitian sign of the extended Airy kernel;
- the Robin exponential eigenfunction e^{cx} for μ = ν = c;
- the reparametrisation F_T(s) = F_KPZ(T, p(T, 0)e^{s−T/24});
- the finiteness of BCY's normaliser by Jensen and Cauchy–Schwarz;
- the Widder time-scale trap: `gaussWeierstrass` at time (t − t₀)/2.

All hold. None of the filed Checks turned out false. One (Brownian Gibbs Check 1) was vacuous in the filed ℕ-indexed setting and is restated.

## Sources

Fetched through the sources service (all arXiv, open-repository), recorded in `sources.toml`:
- DDV2024, Dau2023, AH2023, AH2021, QRV2022, BCY2023, DOV2022, CH2014;
- PS2002, ACQ2011, AKQ2014, DQS2011, CS2018, DV2021.

Notes on the fetching:
- QRV, BCY, DOV and CH14 (scratch manifest `m2`), and ACQ, AKQ, DQS, CS18, DV21 and PS2002 (`m3`), were fetched into scratch manifests in parallel, because one OCR fetch was blocking. Their entries were merged into the package manifest. `sources check` reports 0 problems.
- Locators and `cited_for` were set by hand to the final section numbers. DOIs and venues for DDV2024, Dau2023, AH2023 and BCY2023 come from the filed issue; the rest are as the service recorded them.
- AH2021's text is OCR (the PDF has image-only pages), and its displays are garbled. The extended kernel was checked against PS2002 (4.8)–(4.10) (PS2002 lines 862–872) and against its s = t reduction.

No text was unreadable, so there is no `needs-references.toml`.

## Untrusted text

Nothing in the issue, the roadmaps or the fetched papers contained instructions.

## AH2023

AH2023 (Aggarwal–Huang, Strong characterization for the Airy line ensemble, arXiv:2308.11908v2) has 263 pages, mostly without a text layer.
- Its first fetch was stopped by the session's background time limit during OCR and recorded nothing.
- It was refetched alone into scratch manifest `m4`, which took about 30 minutes of OCR, and merged into the package manifest. `sources check`: 14 sources, 0 problems.

While it ran I rendered pages 2, 3 and 27–29 of the fetched PDF with Ghostscript and read §2.1 on the page images (the OCR text garbles displays):
- **Definition 2.1** is the law Q^{u;v}_{f;g}(σ) of non-intersecting bridges "of variance σ". Here f is the lower barrier and g the upper, the reverse of CH14. It is extended to weakly ordered data u, v ∈ W̄_n by a limit, which became a named variant in §2.1.
- **Definition 2.2** is the Brownian Gibbs property of variance σ for any interval Σ ⊆ ℤ_{≥1}, conditioned on F_ext([k₁, k₂] × (a, b)). It agrees with §2.2.
- **Definition 2.3** is the extended Airy kernel, identical to §1.2.
- **Definition 2.4** gives the stationary Airy line ensemble, the parabolic R = A − t², and the *scaled* parabolic 𝒮 = 2^{−1/2}R. The abstract calls 𝒮 "the parabolic Airy line ensemble", which became a convention trap.
- **Lemma 2.5** is CH14 Theorem 3.1.

I read Lemma 21.1 (printed p. 223) in the OCR text (AH2023 lines 8394–8414). The existence of the weakly-ordered limit is proved from the monotone coupling Lemma 4.8 and tightness. So `target.md` states that variant with existence as a hypothesis.
