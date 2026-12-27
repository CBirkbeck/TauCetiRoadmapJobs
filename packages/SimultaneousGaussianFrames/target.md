Verdict: design
Name: SimultaneousGaussianFrames
Base: none
Owner: none

## Scope

SimultaneousGaussianFrames is a new roadmap. It is Part I of a three-part family whose other parts are
filed as TARGET-SimultaneousGaussianFramesPartII (#45868) and TARGET-SimultaneousGaussianFramesPartIII (#45869).
Those two are siblings, not overlaps: each cites this part by its section numbers and plans different
theory. No roadmap on main, no open roadmap pull request, no board package and no pinned library owns any
of the objects below (searches in the report).

The subject is general mathematics: optimization problems on abstract metric cones, with tests that
are quadratic in a pair of vectors, and their Gaussian averages. This part owns:

- **Cones with a pairing (§1.1, §2).** A metric space F with a base point 0, a finite-dimensional real
  inner product space Z of central directions, and five maps: a pairing, scalings σ_t (t ≥ 0), a
  projection π : F → Z, an embedding ι : Z → F and shifts τ_w. They satisfy the nine laws (R1)–(R9) of
  the filing. (R1)–(R3) say that the pairing is the inner product at 0, (R4) is Reshetnyak's quadruple
  inequality, and (R5) follows from the others (Remark (v); the route checks out, see the report).
  §2 holds the elementary geometry: bounds for the pairing, dilations, the distance off(a) to the
  centre, continuity, refinements, and the comparison map.
- **Arenas (§1.3–§1.9).** Data for two reals κ = (κ_0, κ_1): a test space with a cone of good tests,
  two quadratic test maps, the form e, the bilinear vector c, the envelope ω, the moments μ_j, and the
  gradings h with their cones, degrees, central maps g_h, comparison points p_h, forms b_h and
  optimizers with three charges. On top of these come refinements (§1.5), the 23 laws of validity
  (§1.6), the error, K, B and the central point (§1.7), the hypotheses (I1)–(I6) of an input along an
  ultrafilter (§1.8), the conclusions (O1)–(O7) of an output (§1.9), and **the proposition of the frame
  theorem (§1.10), stated as a definition**.
- **Optimizers and their stability (§3).** Nonexpansion in the charge, the support inequality, and the
  behaviour under refinement.
- **Simultaneous refinement with charges (§4).** This ends in 4.10–4.11.
- **Gaussian plans and their averages (§5).** Shapes λ × ρ, plans, the averages S, Q₄, M_j, Ω, D, B,
  Γ_i, γ_i, the slope, Cal_i, Res_i and Cmp_i, and their inequalities. Integrability (5.4) uses only
  continuity and homogeneity.
- **Calibration along an ultrafilter (§6).** Balanced, strong and central sequences of plans, and
  Cal_i → 0 (6.9).
- **Traces on the two halves, rescaling and ready sequences (§7).** This ends in 7.14 and 7.17.
- **§8.** The application and the comparison with the manuscript, as remarks.

**Ids.** The design should keep the filed ids 1.1–1.10, 2.1–2.11, 3.1–3.14, 4.1–4.11, 5.1–5.16,
6.1–6.20, 7.1–7.17, 8(a) and 8(b). Parts II and III cite this part by exactly these numbers (Part II through its
items (P1)–(P8), Part III throughout), so renumbering would break both. The filed layers are the
dependency order: Layer 1 is §§1–2, Layer 2 is §§3–4, Layer 3 is §§5–6 and Layer 4 is §7.

**Boundaries (owned elsewhere, cited and not restated).**

- Euclidean cones, recognition from dilations and k-symmetric spaces: LengthSpacesAndPointedLimitsDictionary
  3.1–3.3. They are needed only for Remarks (i) and (iii) of §1.1. 2.1 and 2.2 follow directly from
  (R1)–(R3) and (R6), so the routes need no supplier.
- Reshetnyak's inequality, L² products of CAT(0) spaces and minimizers: CATZeroSpaces 1.3, 3.2, 6.1
  and Tau Ceti. Proximal maps: FirstOrderOptimization 3.2. These enter only remarks.
- Means of quadratic forms and the covariance of two quadratic forms of a Gaussian vector:
  GaussianLinearModels 2.2 and QuadraticFormsAndMultivariateTests 2.4. They are the inputs of 5.1.
  The vector-valued form of 5.1 (mean Σ_a Q(e_a) and E‖Q(z, z′)‖² = (E‖Q(z)‖² − ‖E Q(z)‖²)/2) is
  stated nowhere and is proved here from them; no addition to those roadmaps is needed.
- Germs along an ultrafilter: Mathlib `Filter.Germ`, and NonstandardExtensionsAndTransfer 1.2(e) (the
  filed "§2(e)"; that roadmap's ids are k.n with n the filed section), in prose only. No statement
  needs the field of germs, so the design states everything with `Filter.Tendsto` and `∀ᶠ` along the
  ultrafilter.
- Not here: central sequences (§7(l) of Part II), and the rigidity, covariance and proof of the frame
  theorem (Part III, which proves §1.10 in its §6). Also not here: the cones of flags and the arena
  built from a ranked lattice in the application (§8(a)), which belong to the applications' roadmaps,
  none of which is filed yet.
- ArithmeticSystemsOnShiftedLattices (§§3, 14–16, cited in the remarks of §§1.1 and 1.6) is not filed
  anywhere: not on main, in no open pull request, in no board package and in no issue. It may appear only
  in prose comparisons and on no line of needs. Each such comparison has an owner that exists:
  - the minimiser on a CAT(0) cone: Tau Ceti `TauCeti.GeodesicallyConvex.existsUnique_mem_moreauYosidaResolvent`;
  - the variance inequality: CATZeroSpaces 3.2 `IsMinOn.add_mul_dist_sq_le`;
  - nonexpansion of the proximal map: FirstOrderOptimization 3.2;
  - a CAT(0) Euclidean cone as an example: CATZeroSpaces 6.1 with LengthSpacesAndPointedLimitsDictionary 3.2.

## Final targets

Notation as filed: 𝓤 is an ultrafilter on ℕ containing every cofinite set (`(𝓤 : Filter ℕ) ≤
Filter.atTop`, equivalently ≤ `Filter.cofinite` by `Nat.cofinite_eq_atTop`). "For most n" means
∀ᶠ along 𝓤, limits are along 𝓤, and E is the integral against the standard Gaussian law. Every
arena below is valid (§1.6) unless said otherwise.

1. **The frame proposition (§1.10, a definition; Part III §6 proves it).** It is the proposition
   that, for every 𝓤 as above, every κ = (κ_0, κ_1), every sequence (A_n) of valid arenas for κ and all
   gradings h_n such that (A_n, h_n) is an input along 𝓤 ((I1)–(I6) of §1.8), there are α > 0 and
   reals (M_j^*)_(j∈ℕ) with the following property. For every m ≥ 2 and every family of dense sets
   S_n ⊆ (ℝ^(r_n))^m × (ℝ^(r_n))^m, there are gradings h′_n of A_n and frames W_n ∈ S_n of m columns
   for which (O1)–(O7) of §1.9 hold along the same 𝓤 with α, (M_j^*), (h′_n), (W_n). α and (M_j^*)
   are chosen before m and (S_n). The proposition does not assert that h′_n refines h_n.
   Locators: OAI26lib Frames/Defs.lean `Claim`, with `Input`, `Output`, `Arena`, `Arena.Valid` and
   `Room`; OAI26RHE Definitions 7.35, 7.36 and Theorem 7.37 (pp. 746–747). The differences from the
   manuscript are listed in filed §8(b).
2. **Calibration (§6.9).** Let (p_n) be a balanced sequence of plans (§6.1): A_n is sound for most n
   (5.12), Ω → 0, the slope ‖G_h(K)‖ → 0, and Q₄ is bounded. The plans are of valid arenas A_n for one
   κ, on ℝ^(m_n) × ℝ^(m_n) with arbitrary m_n. Then for i = 0, 1,
   Cal_i = E d(G_h(q_i(Lz)), p_h(c(Lz)))² → 0. Locator: OAI26lib Frames/Calibration.lean `cal`;
   OAI26RHE (7.31) (p. 749).
3. **Simultaneous refinement with charges (§4.11).** Data: valid arenas A_n for one κ, gradings h_n,
   good tests X_n and a finite set I. Let a_n, b_n^i, x_n^i ∈ F_(h_n) and t_n > 0, with t_n → 0,
   ‖x_n^i‖ bounded for each i, and d(b_n^i, a_n) ≤ t_n‖x_n^i‖. Then there are gradings h′_n and
   refinements h_n → h′_n such that:
   - ‖G_(h′_n)(X_n)‖ ≤ d(Y_(h_n)(X_n, a_n), a_n) + o(1);
   - off(tr x_n^i)² ≤ 2·drop_(t_n)(a_n, b_n^i; x_n^i) + o(1) for each i.

   Locator: OAI26lib Frames/Refine.lean `simul_charge`; OAI26RHE, proof of Theorem 7.37, paragraph
   "Simultaneous refinement for finitely many flags" (p. 748).
4. **Ready sequences (§7.14).** Every central sequence of plans (§6.3) becomes ready (§7.13) when
   suitable refined gradings replace the given ones. State this stronger form, which the filed route
   proves (4.10, 6.15, 7.12); the Lean states only that some ready sequence exists. Locator: OAI26lib
   Frames/Trace.lean `Central.ready`.
5. **Residuals after rescaling (§7.17).** For a ready sequence and fixed a, b ∈ ℝ, Res_i^(a,b) → 0 for
   the rescaled plans L^(a,b)(z) = (a(Lz)₁, b(Lz)₂). Locator: OAI26lib Frames/Resize.lean
   `resize_residual`; OAI26RHE, paragraph "Arbitrary parameters" (p. 757).
6. **Inputs give strong plans (§6.4), and nonexpansion in the charge (§3.4).** Part III's proof of
   §1.10 uses both, and Part II uses 3.4 through 4.2–4.6:
   - if (A_n, h_n) is an input along 𝓤, the identity plans are strong;
   - d(P_h(X; a, b, c), P_h(X; a, b, c′)) ≤ d(c, c′) for good X.

   Locators: Frames/Calibration.lean `Input.strong`; Frames/Optimize.lean `dist_opt`.

**The general statement (generality, beside the filed one).** The filed arenas have exactly two
families of tests, indexed by {0, 1}. The manuscript's Definition 7.35 and Theorem 7.37 allow any
fixed number of blocks, and filed §8(b) records the restriction. The general final target:

- for a finite type ι of blocks and κ : ι → ℝ, with κ_ij = κ_i if i = j and 0 otherwise, an
  ι-arena has quadratic test maps q_i for i ∈ ι;
- K = Σ_i E q_i(z), and the laws (V1), (V5), (V10), (V14)–(V16) and the clauses of §§1.7–1.9 range over
  i, j ∈ ι;
- the frame proposition (target 1) is stated for ι-arenas, and the filed one is its case ι = {0, 1};
- targets 2–6 hold for ι-arenas, with axes ι × {1, 2} in §7.

The routes generalize where they use two indices:
- 5.13 becomes ‖G(T_i)‖² + Σ_(j≠i) e(T_i, T_j) ≤ slope·‖G(T_i)‖, by the same (V13) + 3.5 + 3.6
  argument;
- 6.6 needs |e(T_i, T_j)| → 0 for the finitely many j ≠ i;
- 7.1, 7.3 and the principle (†) of 7.11 are finite sums.

The filed two-family statements stay final targets with their ids. If the design adopts ι, it states
the filed forms as the case ι = {0, 1}, so that consumers citing the filed ids are served (see Risks).

## Suppliers

On main:
- **CATZeroSpaces**:
  - 1.3: Reshetnyak's inequality, also Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`;
    used for Remark (ii) of §1.1;
  - 3.2: the variance inequality, used for the remark to §1.6;
  - 6.1: `isCATZeroSpace_withLp_prod`, planned there and not yet in Tau Ceti; used for Remark (iv).
  - Remarks only.
- **FirstOrderOptimization** 3.2: the proximal map, its nonexpansion, `moreauYosidaResolvent_eq_prox`.
  Remark to §1.6 only.
- **GaussianLinearModels** 2.2: `integral_inner_apply_add`, the mean of a quadratic form. Used in the
  route of 5.1.
- **QuadraticFormsAndMultivariateTests** 2.4: `covariance_inner_multivariateGaussian`, giving
  covariance 2 tr(ACBC) + 4⟨μ, ACBμ⟩. Used in the route of 5.1, with μ = 0 and C = 1.

Open pull requests, earlier in the merge order:
- **LengthSpacesAndPointedLimitsDictionary** (#6314, ORDER line 522): 3.2 (recognition from dilations,
  `exists_crossSection_iff`) and 3.3 (k-symmetric spaces). Used for Remarks (i) and (iii) of §1.1, in
  prose or on remark lines only.
- **NonstandardExtensionsAndTransfer** (#8484, ORDER line 529): 1.2(e) (germs of ℝ along an
  ultrafilter are Mathlib's `Filter.Germ`). Notation remark only. Part III also cites its 5.10(c).

Not filed: ArithmeticSystemsOnShiftedLattices. Prose only; see Scope.

Pinned libraries, by exact declaration (each checked in the pinned sources):
- Mathlib:
  - `QuadraticMap.associated` (the symmetric form Q(z, z′));
  - `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.map_pi_eq_stdGaussian`;
  - `ProbabilityTheory.IsGaussian.memLp_id` (moments for 5.4);
  - `Filter.Germ`, `Ultrafilter`, `Nat.cofinite_eq_atTop`, `Dense`, `WithLp`.
- Tau Ceti:
  - `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`;
  - `TauCeti.GeodesicallyConvex.existsUnique_mem_moreauYosidaResolvent`;
  - `TauCeti.integral_inner_toEuclideanLin_sub_integral_eq_trace_mul_covMatrix` (mean of a quadratic
    form);
  - `TauCeti.Probability.integral_mul_mul_mul_multivariateGaussian` (Isserlis' fourth moments, an
    alternative route to the second formula of 5.1).

The filing asks no supplier for an addition. Searches for the vector-valued Gaussian formula of 5.1,
the integrability lemma 5.4 and an abstract cone with a pairing found no statement in the pinned
libraries or in the roadmaps (report). These are stated and proved here.

## Consumers

- **SimultaneousGaussianFramesPartII** (#45868, target claimed). Its items (P1)–(P8) cite:
  - §1.1 (with Remark (v)), §1.2, §§1.3, 1.5, 1.6;
  - §§2.1–2.5, 2.8, 2.10, 2.11;
  - §§3.5, 3.6, 3.8, 3.10, 3.12, 3.13 and (V15);
  - §§4.2–4.6, 4.11;
  - §5 (opening), §§5.1, 5.3, 5.5–5.7, 5.12, 5.14;
  - §§6.1–6.3, 6.5, 6.7–6.10, 6.13.
- **SimultaneousGaussianFramesPartIII** (#45869, target available). It cites:
  - §§1.1–1.10 and §2 (with 2.6);
  - §§5.1–5.6, 5.11, 5.12;
  - §§6.1–6.5, 6.7, 6.8, 6.18;
  - §7 (opening) and §§7.1, 7.3–7.5, 7.9, 7.10, 7.13–7.17;
  - §8(a), (b).

  It proves §1.10 (its §6). Its Lean route: input ⇒ strong (6.4) ⇒ central (Part II §7(l)) ⇒ ready
  (7.14) ⇒ selection (Part III).
- Later, not filed yet:
  - the roadmap on limit laws for degree functions on ranked lattices, which takes the proposition of
    §1.10 as a hypothesis (OAI26lib C05/FrameBridge/Extraction.lean) and applies it with S_n the full
    set (C05/Law/Assemble.lean);
  - a second application with m = 2 that uses the membership W_n ∈ S_n (C11/Cal/Planes/Sequence.lean).

  The programme's end goal, rank equal to order of vanishing for elliptic curves over ℚ, is
  RankAndOrderOfVanishing (#7620), which names no frame statement; it is motivation, not a consumer.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*,
  preprint, December 19, 2026 edition, openai/math at commit 25d68c0 (Apache-2.0; authors' repository,
  licence class author-page; certified in `packages/SimultaneousGaussianFrames/sources.toml`). Locators,
  checked in the text (printed page = page position):
  - Lemma 7.8 with (7.2), p. 716;
  - Lemma 7.32 with (7.17)–(7.19), p. 739;
  - Section 7.3, p. 745;
  - Definitions 7.35, 7.36 with (7.26)–(7.28), p. 746;
  - Theorem 7.37 with (7.29), p. 747;
  - proof paragraphs "Refining at an optimum" (p. 747), "Simultaneous refinement for finitely many
    flags" (p. 748), "The Gaussian upper bound is attained" with (7.30), (7.31) (p. 749),
    "Computation of the covariance" (p. 756) and "Arbitrary parameters" (p. 757).

  Machine-written and not refereed: compared, never relied on.
- **OAI26lib.** The formal library of the same repository and commit (lean/; Apache-2.0; author-page;
  certified). Files:
  - C05/Frames: Defs, Room, Optimize, RefineCharge, Refine, Plan, Stats, Calibration, Axes, Trace,
    Resize, Theorem, Line, LineCore;
  - C05/Gauss: Defs, Quadratic;
  - C05/FrameBridge: Input, Extraction;
  - C05/Law/Assemble and C11/Cal/Planes/Sequence.

  All were read. The filed declaration names and line locators agree with the text (spot checks in the
  report). The roadmap should cite by file and declaration, not by line.
- Standard background enters through the suppliers' own sources: Sturm for Reshetnyak's inequality and
  L² products in CATZeroSpaces; Ketterer, Burago–Burago–Ivanov and BPS for Euclidean cones in
  LengthSpacesAndPointedLimitsDictionary; Shalizi in GaussianLinearModels; Ogawa–Olkin in
  QuadraticFormsAndMultivariateTests. The filing cites no book or paper, and none is needed.
- No text is missing: nothing was written to needs-references.toml.

## Risks

- **An unfiled supplier in the remarks.** ArithmeticSystemsOnShiftedLattices exists nowhere. The
  remarks to §1.1 (Hadamard cones, axial spaces) and §1.6 (solar maps, cone costs, minimisers) must
  cite it in prose at most, and use the existing owners named under Scope for each comparison. No route
  depends on it.
- **Means and law (V16).** Mathlib's Bochner integral is 0 on non-integrable functions, while the
  source's mean is a linear functional on all functions. (V16) is the only law containing a mean.
  Integrability (5.4) follows from (V6), (V8), (V11), (V12), (V15), (V19), (V20), (V22), (V23), never
  from (V16). The design should order and state this so that (V16) visibly means what it says in a
  valid arena.
- **Carrier of ℝ^r × ℝ^r.** Mathlib's `stdGaussian` needs an inner product space, but `Fin r → ℝ` and
  products carry sup norms. The design must choose a Euclidean carrier (`EuclideanSpace`, or `WithLp 2`
  of the product) or the product of `gaussianReal 0 1` (linked by `ProbabilityTheory.map_pi_eq_stdGaussian`).
  Density in §1.10 and continuity in (V15), (V20) are topological, so the choice does not change the
  statements.
- **Universes.** Cones and gradings live in arbitrary universes, while T and U are in `Type`. The frame
  proposition quantifies over sequences of arenas, so `Suggested.lean` must fix universe variables
  explicitly.
- **Suggested.lean size.** The headlines (6.9, 4.11, 7.14, 7.17) need the cone structure with nine
  laws, the arena structure, refinements, the 23-law validity class, plans and their averages, and
  balanced, central and ready sequences. These are all definitions without sorry'd data, but there are
  many. §1.10 is a `def … : Prop`, not a theorem.
- **Generality.** If the design adopts ι-indexed blocks, Parts II and III must carry them; Part II's
  triage, now claimed, is written with i ∈ {0, 1}. The two-family statements keep their ids as the case
  ι = {0, 1}. Whether Part III's rigidity and covariance argument goes through for more blocks is Part
  III's question. The manuscript claims it, but Part I states the general proposition only as a
  definition.
- **Homonyms.** Other families use "arena" (HyperfiniteLengthCategories and its users:
  RestrictionToSynchronizedIntervals, PressureLawsAndTaggedPackets, ActivationOfProjectedProducts),
  "frame" (GeometryOfPositiveForms, SimultaneousTranslatedFlags, a "frame theorem" in
  CrystallineRepresentationsAndKisinModules), "plan" and "calibration" (CalibrationOfShiftedHeight) for
  other notions. RestrictionToSynchronizedIntervals Layer 0 also has "pair-law cones" with best points:
  an order-theoretic cone over an ordered field, which is a different structure and is compared only.
  Conventions should say that these words are this roadmap's own.
- **Long limiting routes.** In the source, the steps of 4.9–4.11 and 7.11–7.17 are closed by a tactic
  that displays no inequality. The filed routes write the inequalities out. I checked Remark (v),
  Remarks (iii)–(iv), 3.4, 5.1, 5.12, 5.13, 6.6 and 6.8–6.9; the design must check the rest.
- **Source status.** The manuscript and the Lean development are machine-written and unrefereed. The
  Lean is not pinned here, and nothing is built from it.
