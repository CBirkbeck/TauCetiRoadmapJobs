Verdict: design
Name: QuadraticDistanceLattices
Base: none
Owner: none

# Quadratic distance lattices: lattices with a squared distance, segments, shifts and a trace; flats, the law of a plane, squared tails, tilts and pushes, and clipped paths

Filed as board issue #45720. The whole filed text is in
`packages/QuadraticDistanceLattices/filed.md`, and the design reads all of it. This brief gives the
verdict and binds the design to the items G1–G10 below. The most important are these.

- G1: ClippedMotionOfFlags (board target #47030) cites this roadmap as "§§9–10". Keep the filed
  numbers readable.
- G3, G4: the filing states the law of a plane only for planes, and leaves it a chosen measure. The
  manuscript states the law for every finite-dimensional flat and proves it unique. Both forms
  become final targets beside the filed ones.
- G5: the existence of the law is the representation theorem on adapted spaces. That theorem
  belongs to MultivariateMomentProblemsAndPositivstellensatze §2.1 (main). It is applied here, not
  built a second time from Mathlib.

**Why `design`.** The roadmap is a new abstract theory. It takes a lattice P with a chosen point 0
and adds:

- a squared distance D;
- segments [x, y]_t;
- shifts x ⊕ c by real numbers;
- a trace tr.

These are subject to the seventeen laws (K1)–(K17) of the filed §1(a). They axiomatise L² of a
probability space with its pointwise order. The axioms include no linear structure, no
distributivity and no completeness.

- It is not a Part II of CATZeroSpaces. That roadmap is a supplier here. The theory here adds an
  order, shifts and a trace, and from them builds a probability law on each plane, which CAT(0)
  geometry does not do. The name CATZeroSpacesPartII is also taken (#7160, cube complexes and
  more).
- It is not a duplicate. No roadmap on main, no open roadmap pull request and no board package
  states this class or any of its headlines (see the report for the searches).
- It is not a merge. The board items whose objects come near it are listed below. None of them
  plans the same theory.
  - ClippedMotionOfFlags is a consumer.
  - HyperfiniteLengthCategoriesPartVI treats arenas over the residue field R_g, which come with
    their joint laws. Here the law is derived from the axioms.
  - SimultaneousGaussianFrames treats metric cones with a pairing and has no lattice order.
  - GeometryOfPositiveForms Part II treats pseudodistances on a family of forms.
  - SlopeLawsAndMaximisers treats stop-loss transforms of degree one.

## Scope

**What it owns.** The roadmap owns the filed §§1–10 and the comparisons of §11, with these layers
(the filed ones, each already named by its mathematics):

- **Layer 1, geometry (§§1–2).**
  - §1: the class of a lattice with a squared distance, and its first consequences:
    - the CAT(0) metric D^(1/2) of §1(b0), "written here";
    - the pairing ⟨x, y⟩ = (D(x, 0) + D(y, 0) − D(x, y))/2;
    - runs with a squared speed;
    - the theorem on parallel runs, §1(f).
  - §2: flats, meaning rigid maps F : V → P that scale. The section has their description by
    nonnegative quadratic forms ("written here"), the grid theorem §2(d), and the two extensions
    §2(e) (by shifts, and the folded band).
- **Layer 2, labels and laws (§§3–7).**
  - §3: frames, rays, good maps, cores, dense properties, and order decided by dense tests (§3(f)).
  - §4: planes; the class PL of piecewise linear labels on ℝ²; reading, and the rendering A⟦f⟧
    (§4(c)–(d)).
  - §5: the law λ_A of a plane (§5(b)–(c)).
  - §6: squared distances, squared hinges and pairings as λ_A-integrals (§6(b)).
  - §7: squared tail curves, determination of a law on ℝ by its squared tail curve (§7(b)), and
    the law of each label (§7(d)).
- **Layer 3, maps (§8).** Tilts (concave supermodular functionals) and the three criteria for a
  tilt to be active (§8(c)); order contractions (§8(e)); pushes, which are isometries on a plane
  where their tilt is linear (§8(g)).
- **Layer 4, clipped paths (§§9–10).**
  - §9: cards, stripes, directions, pulses and kicks; soft_t and the signs sgn_(s,t); the clipped
    path Π_t; strands; the one-step theorem §9(e).
  - §10: screens, ticks, processes, barriers, and the approximation theorem §10(e)–(f).
- **§11.** Applications and comparisons. They have no status and no *Needs* edge (G8).

**Boundaries: what other roadmaps or the libraries own, imported by name and section.**

- CAT(0) geometry: CATZeroSpaces.
- The sorting inequality in a lattice with a pseudometric: ContinuousRankLatticesAndFiltrationsPartIII
  §1.1.
- Representing a positive functional on an adapted space by a measure:
  MultivariateMomentProblemsAndPositivstellensatze §2.1.
- The clip clip_a(x) = (|a + x| − |a − x|)/2 and its facts: AnalyticRankFromPrimeSums Part I §2(a)
  (planned).
- The soft threshold: MathematicalStatisticsNonparametric §6.4, with Tau Ceti `TauCeti.softThreshold`.
- Submodularity on a lattice: GraphConnectivityAndFlows §4.1 and `TauCeti.IsSubmodular`. It is
  named in §8(a) only.

**What is out of scope.**

- Arenas, flags and the hyperfinite universe. The realization of the seventeen laws on the
  standard-part space of an arena (the filed §11(a)) needs HyperfiniteLengthCategoriesPartVI. It
  belongs to a consumer and is never a *Needs* edge here.
- Maximal flats and completeness. The manuscript's Proposition 6.39 (a maximal flat is isometric
  to L² of a probability space) needs both, and the filing does not restate it.
- Stop-loss determination in general degree. StochasticOrders owns it (G7).

## Final targets

Locators are the filed § numbers. The README writes filed §N(x) as section k.N(x), where k is the
layer and the clause letters are kept, and it states that conversion once in its Conventions (G1).
Status as filed: T1 throughout; "written here" marks statements that have no Lean declaration in
the source.

1. **§1(a), the class.** A lattice with a squared distance is a lattice P with a chosen element 0,
   together with D : P × P → ℝ, segments [x, y]_t, shifts x ⊕ c and a trace tr : P → ℝ. These
   satisfy (K1)–(K17) as filed: (K4) for unit t; (K5)–(K6) and (K11) for unit parameters;
   (K12)–(K17) for all real c. It is one class (the source's `Kit`). No statement of the roadmap
   takes any other class.
2. **§1(b0), written here.** d = D^(1/2) is a metric on P. Each t ↦ [x, y]_t is a geodesic segment,
   and [x, y]_(1/2) is the only midpoint. So (P, d) satisfies `TauCeti.IsCATZeroSpace`
   (CATZeroSpaces, Conventions). Recommended beside it, also written here: (P, d) satisfies the
   sorting inequality of exponent 2 of ContinuousRankLatticesAndFiltrationsPartIII §1.1. That is
   (K7) read for d. So §1.1(b)–(c) there make P a topological lattice with a closed order.
3. **§1(f), parallel runs.** Let f and g run with squared speeds k and k′, and let
   sup_t D(f(t), g(t)) be finite. Then:
   - D(f(a), g(a)) does not depend on a;
   - D(f(a + t), g(b + t)) = D(f(a), g(b)) for all real a, b, t.
4. **§2(c), written here.** F : V → P is a flat if and only if F(0) = 0 and D(F(x), F(y)) = q(x − y)
   for a nonnegative quadratic form q on V. **§2(d), grids.** Let F be a flat on V and G : V × ℝ → P
   extend F at t = 0. Suppose each t ↦ G(x, t) runs with one squared speed k, and that for each pair
   x, y the distance D(G(x, t), G(y, t)) is bounded in t. Then G is a flat. **§2(e).** Two maps are
   flats on V × ℝ: (v, c) ↦ F(v) ⊕ c, and the band B_v(x, t) = fold_t(F(x + tv), F(x − tv)).
5. **§3(f).** Let x and y lie in the core of a frame, and let the property ⟨x, z⟩ ≤ ⟨y, z⟩ of z be
   dense. Then x ≤ y.
6. **§4(c).** For a plane A : ℝ² → P, the point A(a, b) reads az₁ + bz₂, and every f ∈ PL is read by
   a point. Rendering is monotone. It carries max, min, (1 − t)f + tg for unit t, and f + c to ∨, ∧,
   [·, ·]_t and ⊕ c. **§4(d).** Pairings with core points, and the trace, are linear in f ∈ PL.
7. **§5(c).** λ_A is a Borel probability measure on ℝ². Every f ∈ PL is λ_A-integrable with
   ∫ f dλ_A = tr A⟦f⟧.
8. **§6(b).** For f, g ∈ PL, the following functions are λ_A-integrable with these integrals:
   - H(f − g) has integral D(A⟦f⟧ ∨ A⟦g⟧, A⟦g⟧);
   - (f − g)² has integral D(A⟦f⟧, A⟦g⟧);
   - f² has integral D(A⟦f⟧, 0);
   - fg has integral ⟨A⟦f⟧, A⟦g⟧⟩.
9. **§7(b).** Let μ and ν be Borel probability measures on ℝ with the same squared tail curve. That
   is, for every real c both make x ↦ ((x + c)₊)² integrable, with equal integrals. Then μ = ν. Only
   ∫ (x₊)² needs to be finite, not the full second moment (G7). **§7(d).** For f ∈ PL, the image of
   λ_A under f is the only probability measure on ℝ whose squared tail curve is
   c ↦ D((A⟦f⟧ ⊕ c) ∨ 0, 0).
10. **§8(c).** A tilt b is active on A (f ↦ b(A⟦f⟧) is linear on PL) under each of (c1), (c2) and
    (c3). (c3) is oddness on the two axes and on the shifts of 0. **§8(e).** An order contraction
    that preserves the distance of a pair x, y preserves their join, their meet and their segment.
    **§8(g).** Let T be a push with tilt function b and constant K, and let f ↦ b(A⟦f⟧) be linear on
    PL. Then:
    - D(T A⟦f⟧, A⟦g⟧) = D(A⟦f⟧, A⟦g⟧) + K + 2(b(A⟦f⟧) − b(A⟦g⟧));
    - T is an isometry on the rendered points;
    - T carries rendered max, min and segments to ∨, ∧ and segments.
11. **§9(e), one small step.** Clauses (e1) and (e2) as filed: for 0 ≤ t ≤ c, the sorting of
    pulses with margin h for all small h > 0, and the mean of the two kicks.
12. **§10(e), (f), approximation.** Given a screen, ticks at every (t, h) and a process (R_t), the
    following hold.
    - (e): for every finite V ⊂ ℝ and r > 0, some x ∈ R_c lies in every Band(c, v, r) with v ∈ V.
    - (f): for every y that reads Π_c at level ρ(c) and every ε > 0, some x ∈ R_c has D(x, y) < ε.

Generality: these final targets go beside the filed ones, and the filed ones stay as filed.

- **G3, flats of every finite dimension.** The manuscript states the law for every flat with a
  finite-dimensional parameter space (OAI26BSD Definition 6.43 and Corollary 6.44, p. 395). The
  plane is the case n = 2 of a flat A : (Fin n → ℝ) → P. For every n, state:
  - the reading of every PL label on ℝⁿ (the class generated by affine functions under max and min);
  - the law λ_A on ℝⁿ with the means of §5(c);
  - the integrals of §6(b);
  - the marginals of §7(d);
  - the criteria of §8(c), with oddness on the n axes and on the shifts of 0 in (c3);
  - §8(g).

  The routes are the filed ones, with n coordinates for at(u). The sup norm max_i |z_i| replaces
  ‖z‖ in the majorants of §5. In (c3), one midpoint step becomes an average over the n axes. The
  filed plane statements stay final targets as filed, at n = 2.
- **G4, uniqueness of the joint law.** The filing proves uniqueness only for the image of λ_A under
  each label. The manuscript claims uniqueness of the joint law (Corollary 6.44), and the
  collection proves the measure-theoretic step for ℝ² (OAI26lib, RankCircuits/Por/Determine.lean,
  determine). Final target: if ν is a Borel probability measure on ℝ² (on ℝⁿ under G3) under which
  every f ∈ C_c ∩ PL has mean tr A⟦f⟧, then ν = λ_A. So λ_A does not depend on the chosen
  functional of §5(b), and every f ∈ PL has ν-mean tr A⟦f⟧.

  Route: the PL tents max(0, 1 − k·dist_∞(z, B)) decrease to the indicator of a closed box B.
  Monotone convergence then gives agreement on closed boxes, a π-system that generates the Borel
  sets (Mathlib `MeasureTheory.ext_of_generate_finite`).

## Suppliers

All were checked at the pins and at the heads named. Merge order: every supplier on a *Needs* line
must come before this roadmap.

- **Mathlib** (names verified at the pin):
  - `riesz_extension` (Analysis/Convex/Cone/Extension.lean);
  - `RealRMK.rieszMeasure` and `RealRMK.integral_rieszMeasure`
    (MeasureTheory/Integral/RieszMarkovKakutani/Real.lean);
  - `MeasureTheory.lintegral_tendsto_of_tendsto_of_monotone`;
  - `MeasureTheory.tendsto_integral_of_dominated_convergence`;
  - `MeasureTheory.Measure.ext_of_Iic` (MeasureTheory/Constructions/BorelSpace/Order.lean);
  - `IsCompact.finite_cover_balls`, an alias of `finite_cover_balls_of_compact`;
  - `QuadraticForm` for §2(c), and `MeasureTheory.ext_of_generate_finite` for G4.
- **Tau Ceti** (lines verified at the pin):
  - `TauCeti.IsCATZeroSpace` (TauCeti/Topology/MetricSpace/CATZero.lean:70);
  - `TauCeti.IsGeodesicSegment.dist_sq_le` (:101) and `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`
    (:134);
  - `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` and
    `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` (CATZero/Geodesic.lean:62, 81);
  - `TauCeti.softThreshold`, `softThreshold_of_le`, `softThreshold_of_abs_le`, `softThreshold_neg`
    and `sub_softThreshold_eq_max_min` (TauCeti/Statistics/Nonparametric/GaussianSequence/SoftThreshold.lean:64,
    71, 88, 105, 159);
  - `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean:56).
- **CATZeroSpaces** (main), used in §1:
  - Conventions;
  - §1.3, the quadrilateral inequality;
  - §2.1, Busemann convexity and the uniqueness of segments;
  - §5.2, the flat strip theorem `flat_strip`.

  §5.2 is the roadmap's own target and is not yet in Tau Ceti (searched). Four open pull requests
  change the CATZeroSpaces README: #6810, #8408, #8409 and #9380. `roadmaps overlaps` finds that
  none of them drops an id cited here.
- **ContinuousRankLatticesAndFiltrationsPartIII** (#7443, line 7 of the merge order), §1.1. This is
  the sorting inequality of exponent p (`SatisfiesSortingInequality`), with (a)–(c). Recommended
  for §1(b0) (final target 2). (K7) is that inequality at p = 2 for d. §1(b4) stays this roadmap's
  own: it is the squared form, and §1.1(a) there does not give it.
- **MultivariateMomentProblemsAndPositivstellensatze** (main), §2.1 (`IsAdapted`,
  `nonneg_iff_exists_measure_of_isAdapted`; not yet in Tau Ceti, searched). It gives §5(b) (G5).
- **MathematicalStatisticsNonparametric** (main), §6.4. It is the soft threshold that §9(b)
  identifies, for t ≥ 0, with soft_t(v) = v − clip_t(v).
- **AnalyticRankFromPrimeSums** Part I §2(a), the clip and its facts: oddness in each argument, the
  value x for |x| ≤ a, 1-Lipschitz in a and in x, and |clip| ≤ |x|. That Part has a filed target
  only: board #45719, claimed, not in the merge order. Write "AnalyticRankFromPrimeSums plans the
  clip in its §2(a)". This roadmap goes after it in the merge order (G6).
- **Named only, prose, never on Needs:** GraphConnectivityAndFlows §4.1 (§8(a), the word
  "supermodular"); FirstOrderOptimization §3.2.
- **Additions.** None. The filing asks no supplier for an addition. The facts it marks "added here"
  in §9(b) are this roadmap's own lemmas on its soft_t, derived from the clip facts of
  AnalyticRankFromPrimeSums §2(a):
  - soft_t is odd for every real t;
  - monotonicity in (t, |v|);
  - the Lipschitz bounds in t and in v.

  Every library object the filing applies exists. The report lists the searches.
- **Comparisons, prose only, never on a Needs, Dependencies or contract line (G8):**
  - CATZeroSpaces §5.1, and §5.3, which ArithmeticTensorProductFormulaPartV adds at #8409;
  - CATZeroSpacesPartII §10.2 (#7160);
  - ContinuousRankLatticesAndFiltrations I, II and IV, the real-valued L² filtration models;
  - ReLUNetworkExpressivity §§1.2, 2.2 (PL = continuous piecewise linear);
  - MultivariateMomentProblemsAndPositivstellensatze §5.2;
  - StochasticOrders §4.1 (main) and §4.6, which ExtractionOfGaussianFlags adds at #9330 (G7);
  - MeansMajorizationAndDiscreteInequalities §6.1;
  - SlopeLawsAndMaximisers §2(b) (board design #47119);
  - HyperfiniteLengthCategoriesPartVI §§1–2, 9–10 (the space of §11(a)).

## Consumers

- **ClippedMotionOfFlags** (board target #47030; "planned"). It applies §§9–10 to the classes of
  flags that the allowed steps reach (its Scope, and its list of roadmaps cited). It plans to build
  the screen, the ticks and the process itself. Name it only under the README's downstream
  consumers, never in Scope (G8).
- **The realization of the laws.** The filed §11(a) cites, as an application, the space of classes
  of points of a weight-1 object of an arena (OAI26lib Torque/Velocity/Realize.lean and
  Tangent.lean). No filed target restates it. A family roadmap after HyperfiniteLengthCategoriesPartVI
  will have to own it. It is not this roadmap's.
- **End goals, named in prose only:** ZerosOfEllipticLFunctions and RankAndOrderOfVanishing.
- **The general library.** §7(b), and the CAT(0) and sorting bridges of §1(b0), apply to every model
  of the class, L²(Ω, μ) for a probability μ included (the filed Model).

## Sources

Both sources are in `packages/QuadraticDistanceLattices/sources.toml`, certified (author-page,
Apache-2.0), at commit 25d68c0 of openai/math.

- **OAI26lib**, the collection's Lean, read as text and not built.
  - The restated files are under lean/OAI/NumberTheory/RankCircuits/Torque:
    - Velocity/Kit.lean (the class `Kit`, `Runs.parallel`, `Runs.parallel_shift`);
    - Flat.lean (`Flat.grid`);
    - Branch.lean (`Core.le_of_dense`);
    - Labels.lean (`reads_dir`, `reads_pl`);
    - Law.lean (`law`);
    - Distance.lean (`mean_hinge`);
    - Marginal.lean (`TailTest.unique`, `marginal`);
    - Tilt.lean (`active_of_odd`, `active_of_aff`, `active_of_axes`);
    - Push.lean (`sharp`, `sup`, `inf`);
    - Sticky/Rank.lean, Soft.lean, Path.lean (`strand`, `leg`);
    - Machine.lean (`Screen`, `Machine`);
    - Finish.lean (`Machine.band`, `Machine.drive`).
  - I checked each filed line locator against the file: the declaration stands at the filed line,
    and none of the fourteen files has a sorry, an admit or an axiom.
  - Also read: Velocity/Realize.lean, and RankCircuits/Por/Determine.lean (`determine`, at the filed
    line 69).
  - In the README, cite files by file and declaration name (unbackticked, as the family does), not
    by line.
- **OAI26BSD**, the manuscript, used only in §11(d) and in G3/G4. Its printed pages agree with the
  running heads:
  - Section 6.4.1 (p. 392);
  - Definitions 6.35 (p. 392), 6.36, 6.37, Lemma 6.38, Proposition 6.39 (p. 393);
  - Definition 6.43 and Corollary 6.44 (p. 395);
  - Section 6.4.2 and Definition 6.51 (p. 399); 6.52 (p. 400); 6.53 (p. 401); Lemma 6.55 (p. 402);
  - Theorem 6.8 (p. 356) with (6.3).

  The filing's "l.NNNNN" locators are lines of a PDF extraction. In the README they become theorem
  numbers and printed pages, never lines (G9).
- **The roadmaps of the tree** listed under Suppliers and comparisons. No book or paper beyond
  these is needed: the standard results are Mathlib's. Nothing is missing:
  `needs-references.toml` was not written.

## Binding items for the design

- **G1. Numbering.** Keep the filed numbering: filed §N(x) = section k.N(x), where k is the layer
  (§1 → 1.1, §2 → 1.2, §§3–7 → 2.3–2.7, §8 → 3.8, §§9–10 → 4.9–4.10, §11 → its comparisons
  section). ClippedMotionOfFlags cites §§9–10.
- **G2. CAT(0) first.** Route §1(b1)–(b3), the first claim of (e) and (f) through the bridge
  (b0) and CATZeroSpaces §§1.3, 2.1, 5.2, as filed, and not through the collection's direct
  derivations from (K1)–(K4).
  - P carries no metric instance of its own. Build d on a type synonym, or by a definition used
    locally, so that no instance diamond arises.
- **G3, G4.** The final targets above.
- **G5.** In §5(b), apply MultivariateMomentProblemsAndPositivstellensatze §2.1 to
  E = C_c(ℝ²) ∩ PL. The functional f ↦ tr A⟦f⟧ on it is linear (§4(d)) and nonnegative. E is
  adapted:
  - f = max(f, 0) − max(−f, 0) splits each member into members of E₊;
  - a PL tent is positive at each point;
  - domination is void for compact supports.

  Name riesz_extension and RealRMK only as the source's route.
- **G6. The clip.** Cite AnalyticRankFromPrimeSums §2(a) in the "plans" wording, and follow its
  README ids once it has a design.
- **G7. §7(b).** Keep it as filed, with its route (second differences of the squared hinge, bounded
  by 1, and dominated convergence). Compare it in prose with StochasticOrders §4.1, with §4.6 at
  #9330 (degree n, finite two-sided n-th moments), and with SlopeLawsAndMaximisers §2(b) (degree
  one). Neither §4.6 at n = 2 nor §7(b) implies the other, because §7(b) needs only ∫ (x₊)² < ∞.
  - The form in every degree n ≥ 1 under ∫ (x₊)^n < ∞ would contain both. It belongs to
    StochasticOrders and is not planned here.
- **G8. Edges.**
  - §11, every comparison and every consumer stay out of *Needs* lines, *Dependencies* paragraphs
    and supplier contracts. HyperfiniteLengthCategoriesPartVI (line 533), ExtractionOfGaussianFlags
    (line 626), ArithmeticTensorProductFormulaPartV and CATZeroSpacesPartII may come later in the
    merge order.
  - ClippedMotionOfFlags is named only under downstream consumers.
  - Use "gives", not "supplies", in prose that names roadmaps.
- **G9. Locators.** Cite OAI26BSD by number and printed page, and OAI26lib by file and
  declaration name. Never cite a line of either.
- **G10. The acceptance test.** Suggested.lean must hold no sorry'd data.
  - λ_A, defined from a chosen functional, would be sorry'd data. State §5(c) with G4 as an
    existence-and-uniqueness theorem for the probability measure with the PL means.
  - The rendering A⟦f⟧ can be defined by classical choice on the reading predicate, with value 0
    otherwise.
  - Frames quantify over vector spaces in `Type` (universe 0), as filed. Write this down as a
    convention and not as a loss of generality, since "good for R" quantifies over all frames.
  - Import the Mathlib modules used, not all of Mathlib. Import the Tau Ceti CAT(0),
    soft-threshold and submodularity modules.

## Risks

- **The flat strip theorem is not in Tau Ceti.** §1(f) rests on CATZeroSpaces §5.2, and through it
  §2(d)–(e) and all of Layer 2. This is the dependency to watch. The CATZeroSpaces route is written
  out and uses no angles.
- **MultivariateMomentProblemsAndPositivstellensatze §2.1 is not in Tau Ceti.** G5 adds this
  roadmap target as a dependency of §5. Its route is the riesz_extension and RMK one, so the risk
  is low.
- **The clip has only a filed target.** AnalyticRankFromPrimeSums Part I is claimed and has no
  design, so its id §2(a) may move. Only Layer 4 depends on it.
- **The source is machine-written and unrefereed.** All fourteen restated files carry closed terms
  at 25d68c0. The "written here" items are §1(b0), §2(c), the Model and the Checks, and G3 and G4.
  Their routes are short, and I checked the key computations: the B-spline form of κ_d in §7(b),
  the quadratic-form route in §2(c), and the soft-threshold counterexample at t = −1.
- **Size.** Ten sections with long Layer 4 definitions (cards, kicks, screens). G3 adds
  n-dimensional statements. No foundation lies far above the libraries.
- **Out of scope.** Maximal flats and completeness (the manuscript's Proposition 6.39) are not
  restated anywhere. If a consumer needs them, a later Part would own them.
