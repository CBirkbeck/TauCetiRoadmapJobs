# Triage report: TARGET-PositiveHermiteInterpolation (board issue #50371)

Verdict: **design**, roadmap `PositiveHermiteInterpolation` (new; Part I of a two-part family whose
Part II is board target #50372). The brief is `packages/PositiveHermiteInterpolation/target.md`.

## What the target asks

A supplier roadmap of the collection's BSD family (library folder BSD/P1, manuscript "Artin holomorphy
and positive interpolation", A0). Six filed sections in three layers:

- §1: the spaces 𝓔_a of smooth maps with exponential weight, their seminorms, rules, cutoffs,
  bilateral Laplace transforms, limits and normal summability;
- §2: logarithmically sparse multiplicities and the kernel bound;
- §3: the interior corkscrew condition at a point on large scales, and banks;
- §4: matching of transform derivatives along a multiplicity function;
- §5: smooth majorization by mollifying a local supremum;
- §6: "conventions" (cutoffs, derivatives and complex reading of bounded families, and the open
  strip of absolute convergence).

## Board (consolidation)

I compared the target with every open target and design listed in the brief, by object.

- **PositiveHermiteInterpolationPartII (#50372).** I saved its issue body to scratch and read its
  form. It cites "PH" 38 times, all in §§1–4 (§1 fifteen times, §2 eleven, §3(b) once, §4 six, and
  grouped "§§1–4" citations five times), and never §5 or §6. Its own objects are the Blaschke
  product on a strip, contours, cluster transforms, inversion, a positive majorant from Rademacher
  series, packets, one step and the theorem (A0 Theorem 6.4). So it is a consumer, not an overlap.
  It is being triaged in parallel on another worker. Its scratch was empty when I looked, so there
  was nothing to align beyond the name, which I kept as filed.
- **The other open targets and the designs.** None treats weighted smooth function spaces, Laplace
  transforms, sparse multiplicities, corkscrew sets or majorants. The analytic ones nearest in
  wording are:
  - RelayPathsAndTimeProjections (#50380): Rademacher projections of time, a different object;
  - RadialInterpolationAndSimplexCohomology (#50384): interpolation of graded radial systems on
    abelian groups;
  - SurfaceEnergyAndPathLifts (#50373): energy of maps from Riemann surfaces.

  SwitchesAndEquationsPreservingIntersectionLengths (#50374) is Part I of a family that names this
  part as a supplier of its Part III, but its own filing does not cite it.
- **Board packages.** `git grep` on the board's origin/main over packages/ found no package stating
  these objects (phrases: corkscrew, logarithmically sparse, flat dilation, Hermite data, positive
  interpolation). The hits for "bilateral Laplace" and for e^{a|x|} are other matters: ProbabilisticAndMetricNumberTheoryPartII's
  own package, a tent-sum package, and a moment-determinacy citation in ConstructiveFieldTheoryPhi4.
- A `gh issue list --search '"PositiveHermiteInterpolation" in:body'` on the board returns only
  #50371 and #50372.

## Searches (ownership)

`roadmaps grep -i --fixed`, one phrase per call, over the open roadmap pull requests and main:

| phrase | result |
|---|---|
| corkscrew | no match |
| logarithmically sparse | no match |
| positive interpolation | no match |
| weightedSup | no match |
| flat dilation | no match |
| P1/Decay, Interpolation/Match, InterpolationUpper, P1/Sparse, P1/Room, P1/Laplace | no match |
| PositiveHermiteInterpolation | no match (first try failed with a revision error; the rerun gave no match) |
| Hermite interpolation | polynomial Hermite interpolation only: ArithmeticInterpolationDeterminants Layer 1, IntegralIwasawaTheory §4.1c, GenericDoublePointInterpolation, RungePhenomenonAndLebesgueConstants. Not transforms of functions on ℝ |
| bilateral Laplace | ZerosOfEllipticLFunctions (transforms of tents and ramp sums), AnalyticNumberTheoryPartIII (a source note) |
| two-sided Laplace | AnalyticNumberTheoryPartIII §7.3 (pointwise inversion), AnalyticNumberTheoryPartI (explicit formula), AsymptoticExpansions, FourierTransformPositivityInversionAndClassicalPairs (consumes §7.3), LaplaceTransformConditionalConvergenceAndAbscissae (one-sided; defers two-sided to ProbabilisticAndMetricNumberTheoryPartII §2.5) |
| local supremum | GeometricCurrents (mass), MathematicalStatisticsAsymptotic (risk): other notions |
| mollification of | PDE §1.2 and users (mollification of compactly supported functions), not majorization |
| upper envelope | potential theory and Choquet's lemma: other notions |
| exponential weight | orthogonal polynomials, percolation, Hodge theory and similar: no smooth-function space with weight e^{a|x|} |
| smoothTransition | uses of `Real.smoothTransition` as a cutoff in other roadmaps; no rescaled-transition calculus |
| majoriz, amalgam | too many hits (over 800 each); the narrower phrases here replace them |
| Wiener amalgam | TimeFrequencyAnalysis §5.5 (on main): the unweighted amalgam norm N(u) = Σ_k sup_{Q+k}|u| of Feichtinger-algebra representatives and sampling. Not the weighted estimate of filed §2(b) for a measure with μ(x + Q) ≤ D·v(x); recorded as a comparison |
| strip of absolute convergence | AnalyticNumberTheoryPartIII and MellinTransformOnWeightedSpaces, for Mellin transforms (common strips, X_(a,b)); no definition for the two-sided transform of filed §6(d) |
| Gelfand–Shilov, exponentially decreasing | a reference list in FractionalFourierTransform; parabolic cylinder functions. No space of smooth functions with weight e^{a|x|} |
| sparse multiplicit, interior corkscrew | no match |
| smooth majorant | EffectiveClassNumbers (a majorant of Euler factors) and ArithmeticStatisticsPartVI (smooth majorants of height regions in a counting argument): other notions |
| smooth cutoff | many roadmaps use cutoffs as a tool (EllipticSystemsAndElasticity, HolderMapsBetweenManifolds and others: partitions of unity, products in Sobolev spaces). None states a calculus of rescaled transitions with derivative bounds in weighted seminorms |
| plateau, large scales | unrelated uses (Brownian plateaus, large-scale limits) |

Pinned libraries (`rg` over Mathlib and Tau Ceti):

- "corkscrew": Tau Ceti Analysis/Normed/Module/InfDist.lean, Analysis/Sobolev/LipschitzDomain/MeasureDensity.lean,
  Analysis/InnerProductSpace/ReifenbergFlat.lean and Analysis/Holder/LipschitzDomain.lean. Every one
  is the small-scale condition at frontier points: balls of radius ρ ≤ R centred on the frontier
  contain balls of radius cρ. I read `TauCeti.exists_ball_subset_inter_ball_of_mem_closure` and the
  statement of `Set.IsLipschitzDomain.exists_ball_subset_inter_ball` (namespace checked). They are
  recorded as comparisons, not owners.
- "logarithmically sparse", "flat dilation", "sup-convolution": none.
- "exponential weight", "expWeight", and the pattern exp(a·|x|): integrability and ODE/PDE estimates,
  but no space of smooth functions with these seminorms. Tau Ceti
  Analysis/Distribution/TestFunction/WeightedENorm.lean is a weighted extended norm on
  compactly supported test functions, another object.
- "mollif": approximate identities and Sobolev mollifiers; Tau Ceti
  `HasCompactSupport.norm_iteratedFDeriv_convolution_left_le` (globally bounded input, which the
  filing compares). No local-supremum majorant.
- Tau Ceti Analysis/LaplaceTransform/: I listed its theorems. Basic.lean has the operational rules
  that §1(d) needs (C4 of the brief). Fourier.lean has the line Re z = 0 as a Fourier integral.
  Conj.lean is about meromorphic orders, not needed.
- Tau Ceti Analysis/SpecialFunctions/SmoothTransition.lean has the derivative facts for the
  transition that §1(c)'s route uses (C4).

Conclusion: no roadmap, package or library declaration owns the target's objects. It is not
`duplicate` and not `merge-into`. It continues no existing roadmap: the three roadmap suppliers are
cited at single sections for tools, which makes it a new roadmap, not a Part II. So: `design`.

## Suppliers read on main

- ProbabilisticAndMetricNumberTheoryPartII §2.5, "Two-sided Laplace and Mellin adapters". It has
  `HasLaplace f s z volume` with splitting, zero extension, holomorphy on strips, the Mellin adapter
  and translation (e^{−sc}z). The filing's f̂(z) = ∫ e^{zx}f(x) dx is HasLaplace at s = −z, so the
  translation rule agrees with filed §1(d) (e^{cz}f̂(z)).
- MellinTransformOnWeightedSpaces §1.2, "Holomorphy, the logarithm rule and decay on vertical
  lines". It has `iteratedDeriv_mellin` on X_(a,b), with X_(a,b) defined in its Conventions as
  MellinConvergent for σ ∈ (a, b). Under t = e^x this is the filed k-th derivative formula.
- AutomorphicSpectralTheory §0.12, "Quasi-complete vector integration and summation". It has
  unordered sums of absolutely seminorm-summable families for quasi-complete Hausdorff locally
  convex spaces. The filing calls §1(e) its "instance" but proves no quasi-completeness of 𝓔_a.
  Hence G3 of the brief.
- All three roadmaps are on main. ArithmeticDirichletSeriesPartII (§0.1, the HasLaplace API) and
  ProbabilisticAndMetricNumberTheoryPartII are entries 114 and 115 of ORDER.txt, and
  AutomorphicSpectralTheory is entry 118. MellinTransformOnWeightedSpaces has no entry there; it is
  merged on main (its last commit on main is a progress report).

## Library check

I built an index of declaration lines of both pins (1.56 million lines) and looked up every name
of the filing and of the brief by its last component, then confirmed the namespace by hand where
the last component is common.

- All 32 names of the filing are present. The ones whose namespace I confirmed by reading the file:
  `WithSeminorms.tendsto_nhds` (Mathlib LocallyConvex/WithSeminorms.lean), `IsOpen.mul_left`
  (Topology/Algebra/Group/Pointwise.lean), `Real.summable_abs_int_rpow` (PSeries.lean, namespace
  Real), `Complex.norm_exp` (Complex/Trigonometric.lean, namespace Complex),
  `HasCompactSupport.contDiff_convolution_left` and `HasCompactSupport.hasDerivAt_convolution_left`
  (Calculus/ContDiff/Convolution.lean, `_root_`), and `TauCeti.HasLaplace`,
  `TauCeti.hasDerivAt_integral_of_dominated_of_differentiableOn`,
  `TauCeti.analyticOnNhd_integral_of_dominated` and `Seminorm.weightedSup` (Tau Ceti).
- The names added by this triage are present: `TauCeti.integral_laplace_conj`,
  `TauCeti.HasLaplace.conj`, `TauCeti.hasLaplace_cexp_mul_smul_iff`, `TauCeti.HasLaplace.add`,
  `TauCeti.HasLaplace.const_smul`, `ContinuousLinearMap.hasLaplace`,
  `TauCeti.HasLaplace.ofReal_re_of_conj` and `TauCeti.HasLaplace.fourierIntegral_probChar_eq`, all
  inside `namespace TauCeti` of LaplaceTransform/Basic.lean or Fourier.lean, except the `_root_` one.
  So are `Real.smoothTransition.iteratedDeriv_eq_zero_of_notMem_Ioo`,
  `Real.smoothTransition.exists_forall_norm_iteratedDeriv_le` and `Real.smoothTransition.one_sub`
  (Tau Ceti, inside `namespace Real.smoothTransition`), and Mathlib's `deriv_conj_conj`
  (Calculus/Deriv/Star.lean), `integral_conj` and `iteratedDeriv_sub`.
- Statements read, not only names:
  - `Real.zero_at_infty_fourier` takes any f;
  - `MeasureTheory.Integrable.fourierInv_fourier_eq` needs f and 𝓕 f integrable and continuity at the
    point, as filed;
  - `deriv_conj_conj` is an equality of functions with no differentiability hypothesis, which G1
    needs;
  - `TauCeti.integral_laplace_conj` says explicitly that no integrability is needed;
  - `TauCeti.exists_contDiff_plateau` has equal widths δ, as the filing says.

## Locator check (OAI26AHPIlib)

I fetched the thirteen library files through the sources service at commit a2bbc6f and listed
their declarations; file line = extraction line − 4. Every filed range starts and ends at the
declarations it names:

- P1/Decay.lean: HasDecay, decayNorm and laplace at file lines 20, 26 and 30; the filing
  says 20–31. Extraction witness: P1/Decay line 24 for HasDecay.
- I/Match.lean:
  - 26–39: shift, realPart, complexify, jetC;
  - to 48: jet, SameJet, JetMatch;
  - 54–101: jet_realPart to jet_shift;
  - 106–188: of_eq to limit;
  - 190: jets (Match extraction line 194);
  - 214: clusters (Match extraction line 218).
- P1/Sparse.lean:
  - 13 and 19: LogSparse and ZeroGap;
  - 26–74: W to summable_log_W;
  - 84: mono;
  - 89–137: kernelC to tsum_kernel;
  - 139–158: countable, finite, exists_zeroGap.
- P1/Room.lean: 14 Room; 19–47 Ici to shift; 54–134 bank to room_bank.
- P1/InterpolationUpper.lean: 20–169 φ to rescale_bd; 177–255 smoothHull to
  decay_smoothHull.
- P1/Laplace.lean: 25–276 HolomorphicIntegralAt to iterated_conj; 132 LaplaceAt;
  139 laplace_kernel_norm.
- P1/Inversion.lean: 31 laplace_inversion; 53 tendsto_laplace_cocompact.
- P1/Continuous.lean: 25–106 laplace_kernel_le to laplace_jet_sub; 109–288 DecayLimit to
  DecaySeries.exists_limit.
- BSD/CommonStep.lean: 24 trStep; 198 trPlateau.
- P1/Window.lean: 22–159 stepCost to `tendsto_tail`.
- The §6 locators: P1/DecayBasic.lean 203–208 is deriv and norm_deriv, and
  P1/DecayExp.lean 146–152 is ofReal and norm_ofReal. P1/DecayExp.lean 82–96 is
  sech_iterated; as the filing says, it states only "1/cosh(ax) times a smooth function of
  tanh(ax)".

No `sorry`, `axiom` or `admit` occurs in any of the thirteen files. jets (Match extraction lines
194–213) uses the decay hypothesis only for `iteratedDeriv_sub` and for conjugation of jets; this is
what G1 removes.

## Manuscript (OAI26AHPI)

The paper is read from the collection at commit a2bbc6f: 34 pages, and the running heads show that
printed pages equal positions (OAI26AHPI lines 1171 and 1222, at page markers 22 and 23). Section 6
opens on p. 22 (line 1180). The items:

- Definition 6.1, line 1193: a > 0, J a nonempty finite set of labels (line 1192).
- Definition 6.2 with (6.1), lines 1202–1207: Γ discrete and symmetric, positive multiplicities,
  the counting bound D·log(2 + |u|).
- Definition 6.3 with (6.2), lines 1215–1217: E closed, C ≥ 1.
- The example E = ⋃[4^m, 2·4^m] with T = 0 and C = 5, lines 1218–1220.
- Theorem 6.4 (positive Hermite interpolation), p. 23, line 1223, with (6.3) and (6.4): Part II's.
- Corollary 6.5, line 1247: neither part's.

The filing's definitions are more general than the manuscript's and contain them: any real a, any
label set, m : ℝ → ℕ, any set E, any real C. I checked that no filed statement needs the
manuscript's restrictions beyond the hypotheses it states itself (a > 0 where transforms are used,
C ≥ 0 for the ball form).

## Mathematics (rechecked by hand)

- **§1(b) bilinear rule.** By Leibniz, (β(g, h))^{(l)} = Σ_i C(l, i)β(g^{(i)}, h^{(l−i)}), which gives
  the factor 2^l ≤ 2^k.
- **§1(b) affine rule.** The l-th derivative of x ↦ g(cx + t) is c^l g^{(l)}(cx + t).
- **§1(b) translation factor.** e^{a|x|} ≤ e^{|a||t|}e^{a|x−t|} for both signs of a.
- **§1(b) 1/cosh.** The recursion P_{n+1} = (1 − u²)P_n′ − uP_n follows by differentiating
  P_n(tanh(ax))·sech(ax). The bounds e^{a|x|}/cosh(ax) ≤ 2 (any real a) and e^{−a|x|} ≤ 1/cosh(ax)
  (a ≥ 0) hold.
- **§1(c) cutoffs.** χ_T = s_{−T−1,−T}(x)·s_{−T−1,−T}(−x) is even. It is 0 for T < 0, consistent with
  "1 on [−T, T]" and "0 for |x| ≥ T + 1". The tail bound uses N = e^{(b−a)T}; for T < 0 this is ≥ 1
  and still valid. κ_k = 1 + 4^k c(k,1)² comes from ‖(1 − χ_T)f‖ ≤ ‖f‖ + ‖χ_T f‖.
- **§1(d) bounds.** |e^{zx}f_j(x)| ≤ ‖f‖_{a,0}e^{−(a−b)|x|}, and ∫ e^{−(a−b)|x|} = 2/(a − b).
  Σ C(k, l)2^{k−l} = 3^k. The shift rule is unconditional, because integrability is invariant under
  translation.
- **§2 amalgam estimate and instance.** Tile by t + n + Q. W(s + t) ≤ W(s)W(t), and
  a + b ≤ 4ab for a, b ≥ 1/2 (log 2 > 1/2). sup_{[n,n+1)} W^{−2} ≤ 4/W(n)². The product of the
  factors is 4·D·log W(t)·Σ log W(n)·4/W(n)², that is κ·D·log W(t) with κ = 16·Σ log W(n)/W(n)².
- **§3(a) ball form.** With R = (2C + 1)L/2, L ≥ 1 iff R ≥ C + 1/2. The radius is L/2 = R/(2C + 1).
  [u − L/2, u + L/2] ⊆ [T − R, T + R] iff |u − T| ≤ C·L.
- **§4(c) and G1.** For real f, f̂(conj z) = conj f̂(z) by `integral_conj`, for all z. `deriv_conj_conj`
  carries this to every iterated derivative with no hypothesis. So the offsets are real and
  independent of j for arbitrary real families, once stated as differences of derivatives.
- **§5(a)–(b).** The superlevel sets of S_s f are those of f plus the open ball. The majorant and
  derivative bounds come from supp ρ ⊆ closed s-ball and the null sphere. The substitution y = rt
  identifies (b) with (a) at s = r/4 and ρ(u) = r⁻¹ψ(u/r). The weighted bound holds because, for
  a ≥ 0, |f_j| ≤ N e^{ar − a|x|} on (x − r, x + r).
- **§6(d).** |e^{wx}f(x)| = e^{(Re w)x}|f(x)|, which gives the integrableExpSet description. This
  definition is used in §1(d), which is why the brief's C2 moves it forward.

I found no error in the filed mathematics.

## Generality (why G1–G4)

- **G1.** The offsets hold for arbitrary real families, as shown above. The sum and translate rules
  need only absolute convergence near the nodes. The filed forms restrict both to 𝓔_a.
- **G2.** The corkscrew definition and its ball form are metric notions. ℝ with intervals is an
  instance; banks stay on ℝ.
- **G3.** The filing's appeal to AutomorphicSpectralTheory §0.12 needs 𝓔_a quasi-complete. Proving
  𝓔_a Fréchet for every real a supplies that, and it also drops the filed restriction a ≥ 0 in
  normal summability, which is an artefact of `contDiff_tsum`'s global bounds.
- **G4.** Filed §5(a) is already general on ℝ^d. Mathlib's convolution API works on finite-
  dimensional normed spaces with Haar measure, and the route uses no inner product.

## Organisation

Filed Layer 3 is a "conventions" section. Its items (a)–(c) restate §1 rules, and (d) defines the
strip that §1(d) uses. Constraints C2 and C3 of the brief move the definition to 1.1 and keep Layer 3
to at most the integrableExpSet description. The other layers are named by their mathematics and
follow the dependencies (§4 uses §1; §5's weighted instance uses §1).

## Sources

`packages/PositiveHermiteInterpolation/sources.toml` records two keys, both fetched by the sources
service (author-page, certified, openai/math commit a2bbc6f, Apache-2.0):

- OAI26AHPI, the paper;
- OAI26AHPIlib, the library keyed by P1/Decay.lean. The other twelve files were read at the same
  commit through the service without the manifest.

I added authors, title, year, venue and version notes by hand, because the service does not write
them. No text is missing, and no needs-references file was written.

## Suspicious text

None. The filing and Part II's issue body contain no instructions to the triager.
