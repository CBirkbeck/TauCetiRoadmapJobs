Verdict: design
Name: PositiveHermiteInterpolation
Base: none
Owner: none

# Positive Hermite interpolation, Part I: smooth functions with exponential weight and their bilateral Laplace transforms, logarithmically sparse multiplicities, interior corkscrews on large scales, matching of transform derivatives, and smooth majorization

## Scope

This is a new roadmap. It is Part I of a two-part family. Part II, PositiveHermiteInterpolationPartII
(board target #50372, being triaged in parallel), states and proves the positive Hermite
interpolation theorem. It becomes a `part-ii` roadmap on this base. The filed text
(`packages/PositiveHermiteInterpolation/filed.md`) is the specification. The report
(`reports/TARGET-PositiveHermiteInterpolation.md`) records the searches and the checks of the filed
mathematics.

**Why `design`.** No roadmap on main, no open roadmap pull request, no package on the board and
nothing in the pinned Mathlib or Tau Ceti states any of the following (report, "Searches"):

- the spaces 𝓔_a of smooth maps ℝ → V with all weighted seminorms sup_x e^{a|x|}‖g^{(l)}(x)‖
  finite, their cutoff calculus and normal summability;
- logarithmically sparse multiplicity functions and the kernel bound
  Σ_y m(y)/W(t − y)² ≤ κ·D·log W(t);
- the interior corkscrew condition at one point on all large scales;
- matching of transform derivatives along a multiplicity function, with offsets at zero;
- smooth majorization of a locally bounded function by mollifying its supremum over balls.

The bilateral transform itself is not new. Tau Ceti has `TauCeti.HasLaplace` with a general
measure, and ProbabilisticAndMetricNumberTheoryPartII §2.5 owns its two-sided adapters. This
roadmap imports both and does not replan them (Suppliers).

**Not a merge.** The nearest open target by object is PositiveHermiteInterpolationPartII (#50372). It
cites this part's §§1–4 nearly forty times and states nothing of them, so it is a consumer. Its own
objects are the Blaschke product of the nodes, contour isolation of clusters, inversion, a positive
majorant built from random signs, and the iteration. No other open target or design treats weighted
smooth spaces, Laplace transforms, sparse multiplicities or corkscrew sets (report, "Board").

**What this part owns.** Three layers, as filed, each named by its mathematics. Recommended ids:
the minor id is the filed § number, so that Part II and the later family parts can cite "§N"
unchanged. The sections are 1.1–1.4, 2.5 and 3.6.

- **Layer 1, weighted smooth spaces, sparse data, corkscrews and matching (filed §§1–4).**
  - 1.1: the spaces 𝓔_a, the seminorms ‖·‖_{a,k} and p_{w,k}, their rules, translates and
    examples (§1(a)–(b)).
  - 1.1: the rescaled transitions s_{p,q}, plateaus with independent widths, the cutoffs χ_T and
    their tail bounds (§1(c)).
  - 1.1: the bilateral transform f̂(z) = ∫ e^{zx} f(x) dx, its operational rules, bounds and
    holomorphy, and the Riemann–Lebesgue and inversion facts on Re z = 0 (§1(d)).
  - 1.1: convergence in 𝓔_a and normal summability (§1(e)).
  - 1.2: logarithmic sparsity, gaps from zero, finiteness of nodes, the weighted amalgam
    convolution estimate (a general statement on ℝ^d) and its kernel instance (§2).
  - 1.3: the interior corkscrew condition at T on large scales, its ball form, its closure
    properties, and banks (§3).
  - 1.4: matching along m, its rules, offsets at zero, and sums over clusters (§4).
- **Layer 2, smooth majorization (filed §5).** 2.5: the general statement for locally bounded
  functions on ℝ^d, and its one-dimensional instance at a radius r > 0 with the weighted bound.
- **Layer 3, the strip of absolute convergence (filed §6).** 3.6: see constraint C2. As filed, this
  layer is headed "conventions" and restates items of 1.1. It is not a layer of the mathematics.

**Boundaries.**

- The positive Hermite interpolation theorem (A0 Theorem 6.4) and everything it needs beyond
  §§1–4 belong to Part II: the Blaschke product of the nodes, contours, cluster transforms,
  inversion, the positive majorant, packets, the one-step construction and the iteration. The
  filing's phrase "positive Hermite interpolation is stated in these terms" means only that Part II
  states it with this part's vocabulary. Part I states no clause of Theorem 6.4.
- The application to zeros of Artin L-functions (A0 Corollary 6.5) is neither part's.
- Two-sided transforms as `TauCeti.HasLaplace f s z volume`, their splitting, translation, Mellin
  adapter and holomorphy on strips are ProbabilisticAndMetricNumberTheoryPartII §2.5. The logarithm
  rule for derivatives is MellinTransformOnWeightedSpaces §1.2. Unordered sums in quasi-complete
  locally convex spaces are AutomorphicSpectralTheory §0.12. All three are cited, never restated.
- Pointwise inversion of two-sided transforms at Dini points or points of bounded variation is
  AnalyticNumberTheoryPartIII §7.3. The filed inversion on Re z = 0, for an integrable transform
  at a point of continuity, is Mathlib's `MeasureTheory.Integrable.fourierInv_fourier_eq`; 1.1
  cites it and names §7.3 only as comparison.
- The small-scale corkscrew conditions of Tau Ceti (balls centred on the frontier, radii up to a
  bound: `TauCeti.exists_ball_subset_inter_ball_of_mem_closure`,
  `Set.IsLipschitzDomain.exists_ball_subset_inter_ball`) are another notion. The README says so once.

**Constraints for the design.**

- **C1, ids and the filed § map.** Minor id = filed § number: 1.1 (§1), 1.2 (§2), 1.3 (§3),
  1.4 (§4), 2.5 (§5), 3.6 (§6). Lettered items keep their filed letters, so that filed §4(c) is
  1.4(c). The README publishes this map, because Part II's filing cites "PH §1(d)", "PH §2(b)",
  "PH §4(c)" and so on.
- **C2, the strip of absolute convergence comes before its use.** Filed §6(d) defines the open strip
  of absolute convergence. Filed §1(d) already uses it: holomorphy "on an open strip of absolute
  convergence", and the shift and conjugation rules for transforms "converging absolutely near z".
  As filed, a Layer 3 definition feeds Layer 1, so the roadmap would supply in both directions. The
  design states the definition in 1.1(a) with the transform. It keeps in 3.6 at most the
  description of the strip through `ProbabilityTheory.integrableExpSet` and its convexity, which
  nothing earlier uses.
- **C3, no statement twice.** Filed §6(a)–(c) restate 1.1 items: the cutoffs (§1(c)), the
  derivative rule ‖f′‖_{a,k} ≤ ‖f‖_{a,k+1} (§1(b), Instances), and the complex reading of real
  families (§1(b), the continuous-linear-map rule with ℝ → ℂ). 3.6 cites them. If nothing remains
  in Layer 3 but the strip description, name the layer by that mathematics ("the strip of absolute
  convergence"), not "conventions".
- **C4, cite the pinned Laplace and transition API.** These are at the pins and are not in the
  filing's list; the design cites them instead of reproving:
  - conjugation: `TauCeti.integral_laplace_conj` (with no integrability hypothesis) and
    `TauCeti.HasLaplace.conj`;
  - multiplication by e^{cx}: `TauCeti.hasLaplace_cexp_mul_smul_iff`;
  - linearity: `TauCeti.HasLaplace.add`, `TauCeti.HasLaplace.const_smul` and
    `ContinuousLinearMap.hasLaplace`;
  - real parts: `TauCeti.HasLaplace.ofReal_re_of_conj`;
  - the line Re z = 0 as a Fourier integral: `TauCeti.HasLaplace.fourierIntegral_probChar_eq`;
  - the transition: `Real.smoothTransition.iteratedDeriv_eq_zero_of_notMem_Ioo` (derivatives of
    positive order vanish off (0, 1)), `Real.smoothTransition.exists_forall_norm_iteratedDeriv_le`
    (the bounds σ_i) and `Real.smoothTransition.one_sub`.
- **C5, conventions made explicit.** The filing uses the total conventions (zero for a failed
  integral, derivative or supremum) so that several rules hold with no hypothesis, for example the
  shift and conjugation formulas of §1(d) and the real-multiple rule of §4(b). The README states
  each such rule with its hypotheses written out and says where a conclusion holds only under the
  convention. Matching (1.4(a)) is defined through iterated derivatives of the transform at iy, as
  filed, so that G1 below holds for arbitrary real families. `Seminorm.weightedSup` and the
  collection's norm both take a junk value on unbounded families. ‖f‖_{a,k} is stated only for
  families bounded in 𝓔_a.
- **C6, generality.** G1–G4 under Final targets are final targets beside the filed statements. The
  filed forms stay, as instances.
- **C7, acceptance test.** Suggested.lean states the headlines listed under Final targets with
  `sorry`: the simple definitions (bounded in 𝓔_a as a Prop, the seminorm, the transform as an
  integral, the cutoff χ_T from `Real.smoothTransition`, logarithmic sparsity, the corkscrew
  condition, banks and matching) and no sorry'd data. G3 needs the space 𝓔_a as a type with its
  seminorm family; define it as a subtype of smooth maps, with the seminorm family built from the
  weighted suprema, and state completeness as a Prop. No `set_option`.
- **C8, locators.** The filing's Source lines give file:line ranges in the collection. In the README
  they become file and declaration names (for example "P1/Interpolation/Match.lean, the declaration
  jets"), never line ranges (report, "Locator check").

## Final targets

V is a real normed space, J a set of labels (possibly empty or infinite), f = (f_j) a family of maps
ℝ → V. W(t) = 2 + |t|. m : ℝ → ℕ is a multiplicity function with nodes {y : m(y) ≠ 0}. All
statements are the filing's, at the ids of C1. Source locators are to OAI26AHPIlib (files under
lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD) and to OAI26AHPI (manuscript A0).

1. **Weighted smooth spaces and their rules** (1.1(a)–(b); A0 Definition 6.1; P1/Decay.lean
   HasDecay, decayNorm, laplace; P1/DecayBasic.lean; P1/DecayExp.lean).
   - f is bounded in 𝓔_a if every f_j is smooth and, for every k, e^{a|x|}‖f_j^{(k)}(x)‖ is bounded
     uniformly in j and x. Equivalently, its members are a von Neumann bounded set of 𝓔_a.
   - For any continuous weight w > 0, p_{w,k} satisfies the derivative, sum, linear-map,
     bilinear (factor 2^k‖β‖), support-weight and affine-substitution rules of §1(b). For a > 0 and
     a.e. strongly measurable f, ∫‖f‖ ≤ (2/a)·sup_x e^{a|x|}‖f(x)‖.
   - The instances and examples of §1(b): monotonicity in a; sums; scalars; translation with factor
     e^{|a||t|}; dilation into 𝓔_{a|c|} with factor (1 + |c|)^k; products into 𝓔_{a+a′} with factor
     2^k; 1/cosh(ax) ∈ 𝓔_a with its derivative formula a^n P_n(tanh(ax))/cosh(ax).

   Definitions and T1.
2. **Cutoffs** (1.1(c); P1/Window.lean, BSD/CommonStep.lean trStep, trPlateau). Let
   κ_k = 1 + 4^k c(k, 1)². For f bounded in 𝓔_a:
   - χ_T f is bounded in 𝓔_a, with ‖χ_T f‖_{a,k} ≤ κ_k‖f‖_{a,k};
   - for b ≤ a, ‖f − χ_T f‖_{b,k} ≤ e^{(b−a)T}κ_k‖f‖_{a,k}, which tends to 0 as T → ∞ when b < a.

   Headline. T1.
3. **Transform bounds** (1.1(d); P1/Laplace.lean, P1/Continuous.lean, P1/Inversion.lean). For a
   complex family bounded in 𝓔_a with a > 0 and |Re z| ≤ b < a:
   - f̂_j is holomorphic on |Re z| < a, with f̂_j^{(k)}(z) = ∫ x^k e^{zx} f_j(x) dx;
   - (2 + |z|)^k |f̂_j(z)| ≤ (2/(a − b))·3^k·‖f‖_{a,k};
   - |f̂_j^{(k)}(iy)| ≤ ‖f‖_{a,0}·∫|x|^k e^{−a|x|} dx;
   - the shift and conjugation formulas for derivatives hold.

   The single-function forms are general facts stated in place: the derivative rule and the
   (A + |z|)^k bound for f with e^{σx}f^{(l)} integrable, and |f̂(z)| ≤ ∫ e^{Re z·x}|f(x)| dx.
   Headline. T1.
4. **Limits and normal summability** (1.1(e); P1/Continuous.lean DecayLimit, DecaySeries). For
   complete V and a ≥ 0, a normally summable family (u_i) in 𝓔_a has its sum bounded in 𝓔_a, with
   ‖Σ u_i‖_{a,k} ≤ Σ ‖u_i‖_{a,k}, and the finite partial sums converge to it in 𝓔_a. Telescoping
   sequences converge. For scalar families and a > 0, f̂^{(k)}(iy) is continuous for convergence in
   𝓔_a and commutes with normally summable sums. Headline. T1 (see G3).
5. **Sparse data** (1.2; A0 Definition 6.2 and (6.1); P1/Sparse.lean LogSparse, ZeroGap,
   sum_kernel, finite, exists_zeroGap). Let m be logarithmically sparse with constant D:
   Σ_{y∈s} m(y) ≤ D·log W(u) for every finite s ⊆ [u, u + 1]. Then:
   - every bounded interval holds finitely many nodes, and m has a gap from zero;
   - κ = 16·Σ_{n∈ℤ} log W(n)/W(n)² is finite and positive;
   - Σ_y m(y)/W(t − y)² converges, with sum ≤ κ·D·log W(t), for every real t.

   The weighted amalgam convolution estimate on ℝ^d, of which the kernel bound is an instance, is
   a general statement. Headline. T1.
6. **Corkscrews on large scales** (1.3; A0 Definition 6.3 and (6.2); P1/Room.lean Room, bank,
   room_bank).
   - The definition: for every L ≥ 1 there is u with |u − T| ≤ C·L and [u − L/2, u + L/2] ⊆ E.
   - For C ≥ 0 it is equivalent to the ball form: for every R ≥ C + 1/2, E ∩ [T − R, T + R] contains
     a closed interval of radius R/(2C + 1).
   - It holds for half-lines at T, is monotone in E and C, and moves under translation.
   - Every bank of (T, i, side) with n ≥ 1 satisfies it at T with constant 2·16^{3n}, and points of
     banks with different i are at distance ≥ 1.

   Headline: banks. T1.
7. **Matching of transform derivatives** (1.4; P1/Interpolation/Match.lean SameJet, JetMatch,
   jets, clusters).
   - Matching along m is an equivalence relation on real families, stable under real multiples.
   - For families bounded in 𝓔_a with a > 0 it passes to sums, finite sums, translates and limits
     along a nontrivial filter.
   - Offsets (§4(c)): for a > 0 and f, g bounded in 𝓔_a with f matching g along m, there are real
     c_0, c_1, … such that (f̂_j − ĝ_j)^{(k)}(iy) is c_k at y = 0 and 0 at y ≠ 0, for k < m(y) and
     every j.
   - Sums over clusters (§4(d)), as filed, for even m.

   Headlines: (c), (d). T1.
8. **Smooth majorization** (2.5; P1/InterpolationUpper.lean smoothHull and the lemmas after it).
   - (a), a general statement. Let f be locally bounded on ℝ^d, s > 0, S_s f(x) = sup over the open
     ball B(x, s), and ρ ≥ 0 smooth, of unit mass, supported in the closed s-ball. Then
     h = ρ ∗ S_s f is smooth, f ≤ h ≤ sup_{B(x,2s)} f, and
     ‖D^α h(x)‖ ≤ ‖D^α ρ‖₁·sup_{B(x,2s)} |f|.
   - (b), the instance. For f : ℝ → ℝ bounded and r > 0, the filed h built from
     `ContDiffBump.normed` is the case s = r/4 of (a). If a, N ≥ 0 and e^{a|x|}|f_j(x)| ≤ N for all
     j and x, the family h is bounded in 𝓔_a with ‖h‖_{a,k} ≤ c_k·max(1, 1/r)^k·e^{ar}·N.

   Headlines: (a), (b). T1 for (b).
9. **The strip of absolute convergence** (3.6(d), placed as C2 requires; P1/Laplace.lean
   HolomorphicIntegralAt, LaplaceAt). z lies in it when x ↦ e^{wx}f(x) is integrable for all w
   near z. Equivalently, f is a.e. strongly measurable and Re z is in the interior of
   `ProbabilityTheory.integrableExpSet` for the density ‖f‖, an interval by
   `ProbabilityTheory.convex_integrableExpSet`. Definition; T1.

General forms. These are final targets beside the filed ones (C6). Each filed form is an instance.

- **G1, offsets with no decay hypothesis.** Let f, g be any real families on J and m any
  multiplicity function, with f matching g along m. Then there are real c_k such that, for all real
  y, k < m(y) and j, f̂_j^{(k)}(iy) − ĝ_j^{(k)}(iy) is c_k at y = 0 and 0 at y ≠ 0.
  - Route. For real f, f̂(conj z) = conj f̂(z) for every z with no integrability hypothesis (Mathlib
    `integral_conj`; Tau Ceti `TauCeti.integral_laplace_conj`). Mathlib's `deriv_conj_conj`, which
    also has no hypothesis, gives by induction f̂^{(k)}(conj z) = conj f̂^{(k)}(z) for all z and k.
    So f̂_j^{(k)}(0) is real. j-independence and vanishing off zero are read off the definition.
  - The filed form (c) follows for families bounded in 𝓔_a, a > 0: there f̂_j and ĝ_j are holomorphic
    at iy, so the derivative of the difference is the difference of derivatives (Mathlib
    `iteratedDeriv_sub`).
  - In the same way, the sum and translate rules of (b) hold for real families whose transforms
    converge absolutely on a neighbourhood of every node iy.
- **G2, corkscrews in a metric space.** For a pseudometric space X, a set E ⊆ X, a point T and real
  C: for every L ≥ 1 there is u with dist(u, T) ≤ C·L and the closed ball of radius L/2 about u
  inside E. Then:
  - for C ≥ 0 this is equivalent to the ball form (every closed ball about T of radius R ≥ C + 1/2
    contains a closed ball of radius R/(2C + 1) inside E);
  - it is monotone in E and C;
  - in a seminormed additive group it moves under translation.

  ℝ with its intervals is the instance of 1.3(a)–(b). Banks stay on ℝ. The filed routes prove G2
  word for word (the triangle inequality in place of interval arithmetic).
- **G3, 𝓔_a is a Fréchet space for every real a.** For complete V and every real a, the space 𝓔_a
  with the seminorms ‖·‖_{a,k} is complete, metrizable and locally convex. A family is bounded in 𝓔_a
  iff its members form a von Neumann bounded set (`WithSeminorms.isVonNBounded_iff_seminorm_bounded`).
  Normal summability (1.1(e)) holds for every real a, not only a ≥ 0, and it is then the instance in
  𝓔_a of AutomorphicSpectralTheory §0.12. That section is stated for quasi-complete spaces, so G3 is
  what makes the filing's "instance" true.
  - Route. A Cauchy sequence converges with all derivatives locally uniformly, because the weights
    are bounded below on compact sets. The limit is smooth, and the weighted bounds pass to it.
  - The filed restriction a ≥ 0 comes from `contDiff_tsum`, which wants global bounds. For a < 0,
    apply it to the cutoffs χ_T u_i, which have global bounds because e^{−a|x|} is bounded on
    [−T − 1, T + 1]; their sum is smooth and equals Σ u_i on (−T, T).
- **G4 (recommended form of 2.5(a)).** State (a) on a finite-dimensional real normed space E with
  an additive Haar measure, with `iteratedFDeriv` in place of D^α:
  ‖D^n h(x)‖ ≤ (∫‖D^n ρ‖)·sup_{B(x,2s)}|f|. ℝ^d with the Euclidean norm is its instance. The filed
  route (superlevel sets of S_s f open, then `HasCompactSupport.contDiff_convolution_left` and
  differentiation under the integral) needs no inner product.

## Suppliers

Roadmaps, all on main and so earlier in the merge order. Each section was read on main (report,
"Suppliers"):

- **ProbabilisticAndMetricNumberTheoryPartII §2.5** (two-sided Laplace and Mellin adapters). It
  gives:
  - the two-sided transform as `TauCeti.HasLaplace f s z volume` (this roadmap's f̂(z) is the
    transform at s = −z);
  - splitting and zero extension;
  - holomorphy on strips under a local sup-integrability hypothesis;
  - the Mellin adapter u = e^t;
  - translation: t ↦ f(t − c) has transform e^{−sc}z.

  It builds on ArithmeticDirichletSeriesPartII §0.1.
- **MellinTransformOnWeightedSpaces §1.2** (holomorphy, the logarithm rule and decay on vertical
  lines). The logarithm rule, through the Mellin adapter, gives the k-th derivative
  ∫ x^k e^{zx} f(x) dx on the strip. Its space X_(a,b) corresponds to the strip of 3.6 under
  t = e^x.
- **AutomorphicSpectralTheory §0.12** (quasi-complete vector integration and summation). It gives
  unordered sums of absolutely seminorm-summable families, commuting with continuous linear maps.
  It applies to 𝓔_a once G3 is proved.
- Comparison only:
  - AnalyticNumberTheoryPartIII §7.3 (pointwise two-sided inversion);
  - LaplaceTransformConditionalConvergenceAndAbscissae (one-sided abscissae; it cites §2.5 above
    for the two-sided transform);
  - TimeFrequencyAnalysis §5.5 (the unweighted amalgam norm Σ_k sup_{Q+k}|u| on the Feichtinger
    algebra). The weighted estimate of 1.2 for a measure with μ(x + Q) ≤ D·v(x) is not stated
    there; with v = w = 1 its right side is that norm of r ↦ K(−r).

Pinned libraries, by declaration. Every name below was found at the pin (report, "Library check"):

- **Filed list, all present.** Tau Ceti:
  - `TauCeti.HasLaplace`, `Seminorm.weightedSup`;
  - `TauCeti.hasDerivAt_integral_of_dominated_of_differentiableOn`,
    `TauCeti.analyticOnNhd_integral_of_dominated`;
  - comparison: `TauCeti.exists_contDiff_plateau`,
    `HasCompactSupport.norm_iteratedFDeriv_convolution_left_le`.

  Mathlib:
  - seminorms: `WithSeminorms.isVonNBounded_iff_seminorm_bounded`, `WithSeminorms.tendsto_nhds`;
  - derivatives: `iteratedDeriv`, `iteratedDeriv_comp_const_mul`,
    `ContinuousLinearMap.norm_iteratedFDeriv_le_of_bilinear`, `norm_iteratedFDeriv_mul_le`,
    `norm_iteratedFDeriv_smul_le`;
  - measure and integrals: `MeasureTheory.eLpNorm_smul_le_mul_eLpNorm`,
    `MeasureTheory.Measure.finite_const_le_meas_of_disjoint_iUnion`,
    `MeasureTheory.norm_integral_le_integral_norm`,
    `MeasureTheory.integral_mul_deriv_eq_deriv_mul_of_integrable`;
  - exponential moments: `ProbabilityTheory.integrableExpSet`,
    `ProbabilityTheory.convex_integrableExpSet`;
  - transitions, bumps and convolution: `Real.smoothTransition`, `ContDiffBump.normed`,
    `ContDiffBump.integral_normed`, `ContDiffBump.support_normed_eq`,
    `HasCompactSupport.contDiff_convolution_left`, `HasCompactSupport.hasDerivAt_convolution_left`;
  - series: `contDiff_tsum`, `iteratedFDeriv_tsum_apply`, `Real.summable_abs_int_rpow`;
  - Fourier: `Real.zero_at_infty_fourier`, `MeasureTheory.Integrable.fourierInv_fourier_eq`;
  - other: `Complex.norm_exp`, `IsOpen.mul_left`.
- **Found by this triage** (C4 and G1): the Tau Ceti Laplace and transition lemmas listed in C4,
  and Mathlib `deriv_conj_conj`, `integral_conj` and `iteratedDeriv_sub`.

The filing asks no supplier for an addition, and none is needed. Missing at the pins, and written
here as this roadmap's own (searched; report): a type of smooth functions with exponential weight,
and its completeness (G3); a local-supremum majorant (flat dilation); the corkscrew condition on
large scales.

## Consumers

- **PositiveHermiteInterpolationPartII** (#50372, board target, triaged in parallel). It uses:
  - 1.1(a)–(e): the seminorms, translates, transform bounds, inversion, cutoffs and series;
  - 1.2(b): the kernel bound and the gap;
  - 1.3(b): translation of corkscrews;
  - 1.4(b)–(d): the matching rules, offsets and clusters.

  It cites nothing from 2.5 or 3.6.
- **Family parts named only in the filing.** The filing counts 15 family parts that use this one.
  It names eight of them:
  - ContactAndRecoveryOnCharts;
  - WidthsOfTwistsAndNumericalRiemannRochPartIII and PartIV;
  - DisplacementAndTestsForFramesAndSharpPairsPartII;
  - SwitchesAndEquationsPreservingIntersectionLengthsPartIII;
  - SectionTestsAndAssemblyOfRigidOperatorPresentationsPartVI;
  - SystemsOfRelationsAndRecoveryFromShortEdgesPartIII;
  - DepthCutoffsAndFaceCohomologyPartIII.

  None has a board target, package, open pull request or roadmap yet (checked). Part I of
  SwitchesAndEquationsPreservingIntersectionLengths (#50374) is on the board, but its filing does
  not cite this part. These parts are the likely users of 2.5 and 3.6, because Part II uses
  neither.
- **The end goal**, LeadingTermsOfLFunctionsOfAbelianVarieties, exists nowhere yet and is named
  only.

## Sources

Both are recorded in `packages/PositiveHermiteInterpolation/sources.toml` (licence class
author-page, certified). Both are read from the authors' repository openai/math at commit a2bbc6f
(Apache-2.0).

- **OAI26AHPI.** OpenAI, *Artin holomorphy and positive interpolation*, OpenAI Math Release
  preprint (December 25, 2026 edition; the filing's A0). Section 6.1, p. 22:
  - Definition 6.1 (exponential decay);
  - Definition 6.2 (Hermite data) with (6.1);
  - Definition 6.3 (room at a point) with (6.2).

  Theorem 6.4 (positive Hermite interpolation), p. 23, is Part II's and is compared only. Printed
  pages equal the page positions (running heads on pp. 22 and 23). The manuscript is more
  restrictive than the filing, and the filing's generality is safe (report, "Manuscript"):
  - J is a nonempty finite set and a > 0 in Definition 6.1;
  - Γ is discrete with positive multiplicities in Definition 6.2;
  - E is closed and C ≥ 1 in Definition 6.3.
- **OAI26AHPIlib.** The collection's formal library, folder
  lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD, keyed by P1/Decay.lean. It includes:
  - P1/DecayBasic, P1/DecayExp, P1/Laplace, P1/Inversion, P1/Window, P1/Continuous;
  - CommonStep;
  - P1/Interpolation/Match, P1/Sparse, P1/Room, P1/InterpolationUpper;
  - P1/InterpolationMain, consulted for the boundary with Part II.

  It is read as text and not built. None of the thirteen files contains `sorry`, `axiom` or `admit`.
  The filed line ranges match the declarations (report, "Locator check").
- Mathlib and Tau Ceti are cited by declaration. The general statements of 1.2 (amalgam estimate)
  and 2.5(a) (majorization) have elementary routes written in the filing; a standard text may be
  cited for background but is not needed. No text is missing.

## Risks

- **A new function space.** 𝓔_a is not in Mathlib or Tau Ceti. G3 and the von Neumann description
  need it as a type with a `SeminormFamily`, and completeness is a real proof (about a section's
  work). Without G3, the citation of AutomorphicSpectralTheory §0.12 as an "instance" is not
  justified; the filed direct route for 1.1(e) then stands, and §0.12 becomes a comparison.
- **Volume of 1.1.** Section 1 carries about forty rules and bounds. Most are one-line consequences
  of the product rule, the chain rule and `Seminorm.weightedSup`. The design should keep them as
  clauses of few statements, with the general p_{w,k} rules stated once and the 𝓔_a instances
  derived.
- **Total conventions.** Several filed rules hold only because a failed integral or derivative is
  0 (C5). Stated carelessly, they would be true for junk reasons and useless to consumers. G1 shows
  the convention can be an asset: there the symmetry holds everywhere for a genuine reason
  (`deriv_conj_conj` and `integral_conj` both have no hypothesis).
- **Organisation.** As filed, Layer 3 is a "conventions" layer: it duplicates 1.1 and defines a
  notion that 1.1 uses (C2, C3). Left as filed, the README would fail the single-direction rule
  inside the roadmap.
- **Machine-written, unrefereed sources.** The filing gives a T1 route for every statement, and the
  library proves the filed forms without `sorry`. I rechecked by hand (report, "Mathematics"):
  - the bilinear and affine seminorm rules;
  - κ_k and the tail bound of the cutoffs;
  - the transform bounds;
  - the kernel instance with C = 4 and the factor 16;
  - the corkscrew ball form;
  - the majorization bounds of 2.5.
- **Homonyms.** The collection's "room at a point" and "decay a" are the filing's corkscrew condition
  and "bounded in 𝓔_a". "Corkscrew" in Tau Ceti is a small-scale frontier condition. W(t) = 2 + |t|
  is unrelated to any W of the suppliers.
- **Sources.** Both are readable (author page, Apache-2.0). The filing's file:line Source lines are
  positions in library files; the README uses file and declaration names (C8).
