Verdict: part-ii
Name: SimultaneousGaussianFramesPartII
Base: SimultaneousGaussianFrames
Owner: none

# SimultaneousGaussianFrames, Part II: Gaussian matrix frames, noise laws and central sequences

## Scope

This is the second of the three parts of SimultaneousGaussianFrames. It goes on from where the base
stops. Part I (board target #45867, being triaged, not yet a design or a roadmap) holds the setting.
That setting is metric cones with a pairing, arenas for κ = (κ_0, κ_1) with their 23 laws of
validity, refinements, optimizers with charges, simultaneous refinement with charges, plans and
their statistics, calibration, and the definitions of balanced, strong and central sequences of
plans (Part I §§6.1–6.3). Part II proves that central sequences exist. Part III (board target
#45869) proves the frame theorem (Part I §1.10) from them. Every statement of Part II is about
valid arenas in general. None of them mentions the arithmetic application.

**What this roadmap owns** (the filed §§1–7, which stay its sections):

- Layer 1, one plan (filed §§1–4).
  - §1: Gaussian matrix frames Col(r, m) with their standard law. It has the evaluation ev(w, s),
    the laws of one and of two evaluations, the last column w⁺z, and designs C_(f,w) on Mat_m with
    the Frobenius norm. It shows that the design at a symmetric H is independent of the evaluation
    at a unit vector θ with Hθ = 0, and gives the second moment of a design. It defines noise laws
    (§1(j)).
  - §2: the excess ex(v, y) of the comparison map, the defect def(B, H) of a design, the
    raising-eigenvalues lemma, and the flat-frame bound flat(m, R) → 0 along balanced sequences.
  - §3: the coupling Z(ε, z) of a sign vector with a Gaussian pair, conditional energy, the sign
    statistics Ŝ, Ĉ, D̂, Ô and the gain Γ(p), and the gain inequality. Also: sign directions Π_ε,
    the loss of a linear map on Mat_m, the mean loss λ(m, R) of a design, splitting, and the bias
    bound.
  - §4: compression p_w of a plan to m columns, the exact means of its statistics over standard w
    with the chi-law factors ρ_k(m), and the slope bound slc(w).
- Layer 2, noise and the headline (filed §§5–7).
  - §5: the telescoping lemma, the budget, and the perturbation theorem.
  - §6: the translation bound, the support and mean cost of the clipped Gaussian matrix, and the
    existence of noise laws.
  - §7, which ends at the headline:
    - total loss, its means over w, and the slow growth of the sizes;
    - three selection lemmas along 𝓤: the diagonal-choice forms (e2) and (e3), choosing points
      (f), and choosing weights (g);
    - scoring rules sc, asc and tsc, the gain property and its theorem, and maximisation;
    - the theorem on central sequences.

The ids follow the family's convention, minor id = filed § number: Layer 1 has sections 1.1–1.4
(filed §§1–4) and Layer 2 has 2.5–2.7 (filed §§5–7). The clause letters stay as filed. Part III
cites "Part II §1(c)–(f), §7(e), §7(g), §7(l)", which become 1.1(c)–(f), 2.7(e), 2.7(g) and
2.7(l); those ids must not move. Filed §8 ("what applies this part") becomes the roadmap's
Downstream consumers. The filed comparison "Against the manuscript" (nine points, inside §7) goes
into a comparison section and is not planned.

**What it does not own** (cite only, never restate):

- Part I, at its section numbers. These are the items (P1)–(P8) of the filing:
  - §1.1 with (R1)–(R3), (R5), (R6), (R8), and §§2.1–2.5: cones, the pairing, the scalings, π, ι
    and off.
  - §§1.3, 1.5, 1.6 with (V1)–(V5), (V8), (V9), (V15), (V18)–(V23).
  - §§2.8, 2.10, 2.11, 3.5, 3.6, 3.8, 3.10, 3.12, 3.13; §§4.2–4.6 (Y(a) and the drop); §4.11.
  - §5 (its opening), §§5.1, 5.3, 5.5–5.7, 5.12, 5.14; §§6.1–6.3, 6.5, 6.7–6.10, 6.13.
  - The frames W and W(s) of §1.2. Part II adds only their standard law and evaluation laws.
- Part III §6: the proof of the frame theorem, whose statement is Part I §1.10.
- The Gaussian, sign, smoothing and ultrafilter facts listed under Suppliers.

## Final targets

Notation is Part I's. "Plan on ℝ^m" means a plan whose shape maps go from ℝ^m × ℝ^m (Part I §5).
𝓤 is a free ultrafilter on ℕ, and limits, o(1) and "for most n" are along 𝓤 (Part I Notation).
S, D, B, Q₄, M_j, Ω, γ_0 and slope are the statistics of Part I §§5.5–5.7, 5.14.

1. **Headline, central sequences (filed §7(l)).** Hypotheses:
   - 𝓤 is a free ultrafilter on ℕ.
   - (A_n) are arenas for one κ, each valid (Part I §§1.3, 1.6).
   - (p_n) is a strong sequence of plans, p_n on ℝ^(m′_n) for A_n (Part I §6.2).

   Conclusion: there are m_n ∈ ℕ and plans p*_n on ℝ^(m_n) for A_n such that (p*_n) is central
   (Part I §6.3), that is, strong with D(p*_n) − S(p*_n) → 0.
   - Lean: OAI26lib Frames/Gain.lean `Strong.central` and Frames/Score.lean `Gain.central`.
   - Manuscript: compare OAI26RHE, Theorem 7.37 (p. 747) and its proof, (7.31)–(7.36), pp. 749–755.
2. **The gain property (filed §7(j)).**
   - A scoring rule is weights γ > 0 and a_j > 0 (j ∈ ℕ) together with a number k of moments. With
     tax = Σ_(j<k) a_j M_j, put sc = γB − 2S + D − Q₄ − tax.
   - Arenas (A_n) for one κ have the gain property if the following holds for every balanced
     (p_n) and every scoring rule with sc(p_n) ≥ 1 − o(1). There is a balanced sequence (p′_n) of
     plans for the A_n, on spaces ℝ^(m_n), with
     sc(p_n) + c₀²(S(p_n) − γ_0(p_n)) ≤ sc(p′_n) + o(1). Here c₀ = 1/π.

   Theorem: every sequence of valid arenas for one κ has the gain property.
   - Lean: Frames/Gain.lean `gain`; the definition is Frames/Score.lean `Gain`.
3. **Noise laws exist (filed §6(d), with the definition of §1(j)).**
   - A noise law of size n > 0 and error δ is a Borel probability law on Mat_(n^16) with all moments
     finite, satisfying:
     - (N1) almost surely, A − 1 is positive semidefinite and ‖A‖² ≤ 16n^16;
     - (N2) |E f(A + H) − E f(A)| ≤ δM for every symmetric H with ‖H‖ ≤ n^(−14) and every
       continuous f with |f| ≤ M.
   - Theorem: there are δ_n ≥ 0 with δ_n → 0 and, for every n > 0, a noise law of size n and error
     δ_n. Concretely, δ_n = 4/n + 24/n⁴ works, with the law of the clipped Gaussian matrix A(Y′) of
     filed §6(d).
   - Lean: Frames/Noise.lean `hasNoise`; Frames/Mat.lean `Noise`, `HasNoise`.
4. **General form beside 3 (G1; written here, not in the Lean).** The filed sizes (dimension n^16,
   radius n^(−14), scale n^(−13)) are a tuning chosen for the route. The statement holds for all
   parameters.
   - Setup: let m ≥ 1, σ > 0 and s ≥ 0. Let G be an m × m matrix of independent standard Gaussian
     numbers, and Y = σG. Let Y′ = Y if ‖YᵀY‖ ≤ 1 and Y′ = 0 otherwise. Put
     A = 2·1 + (Y′ + Y′ᵀ)/2.
   - Conclusion (a): almost surely, A − 1 is positive semidefinite and ‖A‖ ≤ 3√m.
   - Conclusion (b): for every symmetric H with ‖H‖ ≤ s and every bounded measurable f on Mat_m
     with |f| ≤ M,

         |E f(A + H) − E f(A)| ≤ (√(2/π)·s/σ + 4σ⁴(2m³ + m²))·M.

   - Route: filed §6(a)–(c) with the parameters left free.
     - The translation step uses A(Y) + H = A(Y + H) for symmetric H, and the sharp bound of filed
       §6(a) on ℝ^(m²) with shift H/σ.
     - The clipping step uses Markov's inequality and E‖GᵀG‖² = 2m³ + m² (filed §6(c)). It costs
       2Mσ⁴(2m³ + m²) twice.
   - Instance: m = n^16, σ = n^(−13), s = n^(−14) gives
     √(2/π)/n + 8/n⁴ + 4/n^20 ≤ 4/n + 24/n⁴, which is target 3.
   - Corollary: with σ = (s/m³)^(1/5), for every m ≥ 1 and s > 0 there is a law with (a) and with
     (b) at error 13·s^(4/5)·m^(3/5).
   - Definition: the design should define a noise law on Mat_m of radius s and error δ in general.
     The filed "size n" law is the case m = n^16, s = n^(−14). The design should also state the
     perturbation theorem §5(c) for such a law, with the multiple λ = √(ms) of K in place of n.
     §7(d) then picks the filed tuning.

Statements exported to Part III, which keep their ids and their generality: 1.1(c), 1.1(d)
(evaluation laws), 1.1(e), 1.1(f) (the last column), 2.7(e) (diagonal choice along 𝓤) and 2.7(g)
(choice of weights).

## Suppliers

All the sections below were read where they stand: on main, or at the head named.

- **SimultaneousGaussianFrames** (Part I; board target #45867, claimed, triage in progress; no
  design, no PR, no ORDER line). It is cited at the filed section numbers listed under Scope. Part
  I's design fixes the final ids, and Part II's design must cite them. A Part I section that does
  not exist at design time is the open scheduling point (Risks).
- **StandardDistributions** (main). The same ids appear at the heads of its open PRs #7877 and
  #9330.
  - §5.3: affine maps `TauCeti.Probability.map_affine_multivariateGaussian`, independence
    `TauCeti.Probability.indepFun_matrix_multivariateGaussian_iff`, and orthogonal projections
    `Submodule.map_orthogonalProjectionOnto_stdGaussian`. Used for 1.1(c), (d), (h).
  - §6.4: the Gaussian-Gram law has mean νS and covariance ν(S_ik S_jl + S_il S_jk)
    (`TauCeti.Probability.integral_id_wishartGramMeasure`,
    `TauCeti.Probability.covariance_coe_apply_wishartGramMeasure`, both at the Tau Ceti pin). Used
    for the exact value 2m³ + m² of 2.6(c).
  - §10.4: chi moments `TauCeti.Probability.integral_pow_chiMeasure` and Gaussian radii
    `TauCeti.Probability.stdGaussian_map_norm`. Used for 1.4(b).
  - §12.1: direction and radius `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm`.
    Remark to 1.4 only.
- **Tau Ceti, at the pin.**
  - Probability/Distributions/Gaussian/OrthogonalSplitting.lean:
    `Submodule.map_orthogonalProjectionOnto_prod_stdGaussian` and `Submodule.map_add_prod_stdGaussian`
    (the replacement in 1.1(h)).
  - Gaussian/Symmetry.lean: `ProbabilityTheory.iIndepFun.hasLaw_pi_mul_gaussianReal_of_abs_eq_one`
    and `TauCeti.Probability.integral_eq_integral_expect_sign` (sign invariance of the standard
    Gaussian, for 1.3(a)).
  - Gaussian/ShiftInequality.lean:
    `TauCeti.Probability.integral_comp_add_right_le_cdf_gaussianReal_add_norm`, which gives the
    sharp 2.6(a) directly, with Φ being 1/√(2π)-Lipschitz.
  - Analysis/Normed/Module/RademacherSum/Signs.lean: `expect_units_apply_mul_apply`.
  - Probability/Moments/Covariance.lean:
    `TauCeti.integral_inner_toEuclideanLin_sub_integral_eq_trace_mul_covMatrix`. The mean of a
    quadratic form is the trace against the covariance matrix: the library form of
    GaussianLinearModels §2.2.
- **RandomSums §1.1** (main): `polar_law`, read over ℝ. A finite independent family of symmetric
  real variables has the law of its absolute values times independent uniform signs, independent
  of them. Used for 1.3(a). It is not in the Tau Ceti pin; the Symmetry.lean names above are the
  library route.
- **RandomizedSmoothing §1.3** (main): `lipschitzWith_smooth`. The smoothing of a [0, 1]-valued
  measurable function is (σ√(2π))⁻¹-Lipschitz. Its rescaling to [−M, M] is the sharp 2.6(a). Its §1.2
  is the shift inequality behind it.
- **GaussianLinearModels §2.2** (main): `integral_inner_apply_add`. The mean of a quadratic form
  in a centred vector with covariance S is tr(AS). Used for 1.3(a), (j).
- **BooleanFunctionAnalysis §1.1** (main): Walsh characters and their means over the cube, giving
  E ε_iε_j = δ_ij. Used for 1.3(g), (a).
- **MetricUltraproductsOfNormedRings §5.1** (open PR #7675, ORDER 523): the diagonal choice along
  a filter l with n → ∞, for decreasing sets P_m(i) that are nonempty for l-most i. 2.7(e1) is its
  case l = 𝓤, n = id.
  - The filing cites "§6(b)". That roadmap has no §6(b): its Layer 6 is on normed fields. The
    statement used is §5.1, which is also where the NonstandardExtensionsAndTransfer brief cites
    the same choice.
- **Mathlib**:
  - `Matrix.frobeniusNormedAddCommGroup` (Analysis/Matrix/Normed.lean; in statements use
    `open scoped Matrix.Norms.Frobenius`);
  - `Matrix.IsHermitian.eigenvectorBasis`, `Matrix.IsHermitian.mulVec_eigenvectorBasis`,
    `Matrix.IsHermitian.eigenvectorUnitary` (Analysis/Matrix/Spectrum.lean);
  - `Matrix.PosSemidef.eigenvalues_nonneg` (Analysis/Matrix/PosDef.lean).

  All are present at the pin.

No addition to a supplier is asked for. Everything this part needs from other roadmaps is already
stated there, as listed above. The sharp translation bound (2.6(a)) and the exact mean cost (2.6(c))
are one-line consequences, written in this roadmap.

Comparison only, not a supplier: NonstandardExtensionsAndTransfer (ORDER 529).
Its countable saturation along countably incomplete ultrafilters is the model-theoretic form of
2.7(e1).

## Consumers

- **SimultaneousGaussianFramesPartIII** (board target #45869):
  - its §2 uses 1.1(c), (d), (e), (f);
  - its §5 uses 1.1(c), 2.7(g) and, for the Lean's route, 2.7(e);
  - its §6 proves the frame theorem from 2.7(l).
- Through Part III and the frame theorem:
  - the roadmap on limit laws for degree functions on ranked lattices. In the collection's Lean
    (C05/FrameBridge, C05/Law/Assemble.lean, C11/Cal/Planes/Sequence.lean) it takes Part I §1.10 as
    a hypothesis. No roadmap, PR or board target under any name was found for it.
  - At the top: RankAndOrderOfVanishing (PR #7620, ORDER 61), which states its end goal from named
    inputs.

## Sources

- **OAI26lib**: OpenAI, formal library in the authors' repository openai/math, commit 25d68c0,
  Apache-2.0. Licence class author-page; certified; recorded in `packages/SimultaneousGaussianFramesPartII/sources.toml`.
  - All the cited files exist at that commit and were read through the sources service:
    - lean/OAI/NumberTheory/BSD/RADCOM/C05/Frames: Mat, Evaluation, MatrixFrame, Flat, SignFrame,
      Hat, Compass, Compress, Perturb, NoiseSupport, Noise, Money, Score, Gain, Diagonal, with Defs
      and Line;
    - lean/OAI/NumberTheory/BSD/RADCOM/C05/Gauss: Radial, Translate, Projection, Signs and Defs
      (`Pleasant` = tame, `Nice` = finite Borel law on a second-countable space with all moments).
  - Spot-checked filed locators, all agreeing:
    - Mat.lean, lines 25–37 (§1(a)) and 50–65 (`Noise`, `HasNoise`);
    - Noise.lean, `hasNoise` at line 139;
    - Gain.lean, `gain` at line 110, `Strong.central` at line 129, `Line.select_avg` at lines
      25–42 (§7(f));
    - Score.lean, `Gain.full` and `Gain.central` at lines 216–278.
- **OAI26RHE**: OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric
  powers*, December 19, 2026 edition, same repository and commit. Licence class author-page;
  certified. Printed pages equal page positions (running head checked at p. 746).
  - Cited for the comparison only: Definitions 7.35 and 7.36 (p. 746), Theorem 7.37 (p. 747), and
    in its proof (7.31) (p. 749), (7.32) (p. 750), (7.33) (p. 751), (7.34) (p. 752), (7.35)
    (p. 753) and (7.36) (p. 755).
- No book or paper is needed. The sharp form of 2.6(a), the exact value of 2.6(c), G1 and the
  Checks are written in the roadmap.

Nothing is behind a paywall. No text is missing, so there is no `needs-references.toml`.

## Risks

1. **The base is not designed yet.** Part I is a claimed board target, so Part II's citations
   cannot be signed. They go in the bare form until Part I has a design or a content PR. Part I's
   design may renumber the sections that (P1)–(P8) name: its filed §§5–7 may fall into a layer whose
   ids differ from the § numbers. Part II's design must take the ids from Part I's design, not from
   its filing, and must check every one of the roughly 40 Part I sections it uses. ORDER has to
   place Part I before Part II, and Part II before Part III.
2. **A filed citation is wrong.** "MetricUltraproductsOfNormedRings §6(b)" should be §5.1. Part
   III's filing repeats the error, which is a note for its triage. MUNR is still an open PR (#7675),
   so its ids could still move.
3. **Some supplier statements exist only as roadmap text.** RandomizedSmoothing §1.3
   (`lipschitzWith_smooth`), RandomSums §1.1 (`polar_law`), GaussianLinearModels §2.2
   (`integral_inner_apply_add`) and BooleanFunctionAnalysis §1.1 are not at the Tau Ceti pin. The
   library routes named under Suppliers cover each use, should the design prefer them:
   ShiftInequality, Symmetry, `expect_units_apply_mul_apply` and
   `TauCeti.integral_inner_toEuclideanLin_sub_integral_eq_trace_mul_covMatrix`.
4. **Integrability is hidden in the Lean.** The Lean's averages are a linear functional defined on
   all functions. The cones F_h may be nonseparable. Statements about E_w of plan statistics need
   the functions to be tame (strongly measurable on separable subsets, polynomial growth), and 2.7(f)
   needs a separable pseudometric space with a Borel law with all moments. The design must state
   these as hypotheses, together with the validity of the arenas, which the Lean passes as instance
   arguments.
5. **Homonyms the design should resolve.**
   - Γ: the gain Γ(p), Part I's Γ_i, and the gamma function of 1.4(b).
   - τ: Part I's shift τ_w (R9), τ_n = 1/(n + 1), and the budget parameter τ = n^15.
   - π: Part I's projection and the number π.
   - D: an energy, Part I's statistic, and the "D" of the sector law (written Δ in the filing).
   - "frame": Part I §1.2, not a frame of a Hilbert space.
   - "compression": precomposition with m columns, not the compression of an operator.
6. **Suggested.lean.** The headline and the gain property need Part I's valid arenas and plans,
   which no library declares at the pins. They are statable only after Part I's structures exist,
   or by restating them. Statable now against Mathlib alone: G1 and target 3 (matrices with the
   Frobenius norm, `Matrix.PosSemidef`, Gaussian measures), the evaluation laws 1.1(c), (d), the
   raising-eigenvalues lemma 1.2(b), the coupling 1.3(a) and the translation bound 2.6(a).
7. **Generality.** If the design copies the tuning n^16, n^(−14), n^15 into every statement, it
   encodes the route. G1 and the general form of §5 avoid this. Nothing deep is assumed: every step
   is elementary probability, linear algebra and the cone laws of Part I.
