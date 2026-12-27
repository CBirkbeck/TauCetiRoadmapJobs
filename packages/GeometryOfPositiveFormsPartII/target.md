Verdict: part-ii
Name: GeometryOfPositiveFormsPartII
Base: GeometryOfPositiveForms
Owner: none

## Scope

This is Part II of the two-part roadmap GeometryOfPositiveForms, and it closes that roadmap. The
base, Part I, is the board design `DESIGN-GeometryOfPositiveForms` (#47315). Its triage
(`packages/GeometryOfPositiveForms/target.md`) chose verdict `design`, froze the filed section
ids (its C1), and names this target as the Part II that continues it. Part II goes in the same
direction. It takes from Part I the conventions on the cone P(n) with (N1), the binary forms
h(a, b, θ) of §3(c), and the product V(n) of §6, and it builds on them. It plans nothing that
Part I plans. The filed text (`packages/GeometryOfPositiveFormsPartII/filed.md`) is the
specification. The report (`reports/TARGET-GeometryOfPositiveFormsPartII.md`) records the
searches and the hand checks.

The roadmap owns general mathematics in two halves. Neither half uses the other.

- **Layer 1, the four-parameter space (§§1–5).** This layer covers the following:
  - the space M = ℝ⁴ of quadruples p = (a, b, θ, c), each a form h_p = h(a, b, θ) in two
    variables with a scale c;
  - the squared distances σ_r(p, q) = d(h_p, h_q)² + (r/2)(c_q − c_p)², their roots ρ_r and
    the geodesics c_t;
  - the functions J_r and L_r, the shears p^k and the vertical steps s_t (§1);
  - the vertical test and the horizontal minimum (§2);
  - flats φ_g (§3);
  - rigidity of contracting shear-invariant pseudodistances with the quadrilateral inequality
    (§4, first headline);
  - shear-invariant profiles and the small-shear bounds (§5).

  §§2 and 3 are independent, §§4 and 5 use only §§1 and 3, and no later section uses §2.
- **Layer 2, the configuration and the local step (§§6–7).** This layer covers the following:
  - the explicit weighted configuration of 2|K| + 7 atoms with its Gram table, and its finite
    identities (§6);
  - rooted brackets br_y;
  - supports, which are lower bounds for a Moreau envelope;
  - the two-sided barycentre inequality as a hypothesis;
  - local frames, and the one local step (§7).
- **Layer 3, priced spaces and charts (§§8–10).** This layer covers the following:
  - priced spaces (the filing's "markets"; see C5): a pseudometric space with a segment map
    satisfying the CN inequality and joint convexity, closed convex price epigraphs, a proximal
    restore and the barycentre field;
  - the parity law and the extension of infimal prices along a cheap direction (§8);
  - priced charts (§9);
  - velocities, loads and tariffs along rays (§10).
- **Layer 4, the lower bound (§§11–12).** This layer covers the following:
  - the second headline (§11): for a family of priced charts with a common centre, a lower bound
    for the Moreau envelope of the price of standard(K), for every finite set K of marks, proved
    by induction over K;
  - charts given by a formula for the distance, which supply the tangency field (§12).

  §13 (what the proofs apply) has no status. It becomes the README's section on downstream
  consumers.

The dependencies force this order, and the design keeps it. The layers are named by their
mathematics. No layer follows the arrangement of a source.

### Corrections and conventions (binding on the design)

- **C1, ids.** Section ids are the filed § numbers (§1–§12) and the filed clause letters.
  Consumers on the board already cite them, as listed below. Freeze them. New clauses take the
  next free letter of their section.
  - CalibrationOfShiftedHeight (#46787) cites the following:
    - §1(a), (b), (c), (d), and the Remark of §1;
    - §2(a), (b);
    - §4 with conditions (i)–(vii), and §4(a), (b);
    - the three laws of a profile in §5, and §5(b).
  - CalibrationOfShiftedHeightPartII (#47029) cites §1: M, J_r, L_r, λ_r, p^k, s_t and y_v.
- **C2, §1 for every real r.** The filed Notation says "r > 0 throughout", but the consumer
  reads §1 at **every** real r. It writes ρ_r with the total square root (Mathlib `Real.sqrt`,
  which is 0 on negatives), and it uses §1(a), (d) and §5(b) at r = 1 to cover r ≤ 0. The
  formal library states §1 the same way (Assembly/Param).
  - So the design states §1(a), (b) and (d) for every real r, except σ_r ≥ 0.
  - It states the last two laws of §1(c) for every real r.
  - It assumes r > 0 only for σ_r ≥ 0, ρ_r² = σ_r, J_r > 0, L_r ≥ 0, σ_r(p, s_t p) = λ_r t² and
    σ_r(x_{m,v}, y_v) = λ_r(r/m)².
  - §§2, 4, 5 keep r > 0 where the filing writes it.
- **C3, the Remark of §1 is cited, so it gets a status.** The Remark says that for r = |n|,
  p ↦ (h_p, e^c·I) is an isometry of (M, ρ_r) into Part I's V(n). CalibrationOfShiftedHeight
  §2(b) cites it, for n = ∅ as well. The design states it as §1(e), "the Remark", with status T1.
  Its Needs are Part I §6 (the distance D on V(n)) and Part I's conventions, using
  d(e^c·I, e^{c′}·I)² = |n|(c′ − c)².
- **C4, the defect bounds are owned here.** Let n be any finite type and P, Q ∈ P(n). Then:

  d(P, Q)² ≤ tr(P⁻¹Q) + tr(Q⁻¹P) − 2|n| ≤ e^{d(P,Q)}·d(P, Q)².

  - The route of §5(c) uses the upper bound at n = 2. The route of §12(a) uses the lower bound
    for every n.
  - The formal library proves both in SPD/Metric (`dsq_le_defect`, `defect_le`), a file the
    filing does not restate.
  - Neither library states them, and no roadmap does (searched: Tau Ceti
    Analysis/Matrix/AffineInvariantDistance.lean; OperatorMonotoneFunctionsAndMatrixMeans
    §§7.1–7.4; Part I's filed text, which has only the n = 2 trace formula §3(c)(iii) and the
    related bound (K3)).
  - The design states them once, as §5(d), for every finite n. §§5(c) and 12(a) then cite §5(d).
    The route is the filed one: by (N1), the middle term is Σ_k (e^{ξ_k} + e^{−ξ_k} − 2) with
    |ξ| = d.
- **C5, names.** The names Shadow, Profile, Setup, Market, Post, Patch, Wheel and Geometry come
  from the formal library. The design names its declarations by their mathematics:
  - contracting shear-invariant pseudodistance;
  - shear-invariant profile;
  - local frame;
  - priced space;
  - quadratic post;
  - priced chart;
  - chart family with a common centre;
  - formula charts.

  "Market" is a homonym. GlobalAndLocalRegistersPartII (board design #42960, its §4) uses it for
  a price on admissible guards subject to ten laws, a different object. The filing itself glosses
  the object as "priced spaces, here called markets". Use "priced space" in prose and in Lean
  names.
- **C6, letter clashes.** The filing reuses letters, and the design must disambiguate them in its
  Conventions:
  - d is the cone distance, D the pseudodistance of §4, and D ≥ 0 a real number in §§2, 6(f) and
    7.
  - c is the scale coordinate, c_t the geodesic, c(u) the chart centre, and c_i a kind of §6.
  - s is a sign, a point in §4 Step 1, a cell in §§9–12, and s_t the vertical step.
  - t is a time and a point in §4 Step 1.
  - κ is |K|.
  - G is the Gram table, not a group.
  - n is a mark in §§6–12, and the index type of Part I in the Remark.
- **C7, the Moreau–Yosida reading in Tau Ceti terms.** §7(a) reads "P is supported with value k
  at parameter τ from y at s", for τ > 0, as a lower bound on a Moreau–Yosida value. Put
  φ(x) = inf{h : (x, h) ∈ P} in `EReal` (⊤ when x has no price). The reading is then
  k + d(y, s)²/(2τ) ≤ `TauCeti.moreauYosida φ τ s`, with τ in ℝ≥0. A pseudometric space has
  finite `edist`, so the restriction to finite distance in the Tau Ceti definition is vacuous.
  `TauCeti.le_moreauYosida_iff` turns the reading into the filed inequality. Final target 4 is
  stated this way.
- **C8, comparisons are not suppliers.** §4 assumes the quadrilateral inequality, and §8 assumes
  the CN inequality along seg and joint convexity. CATZeroSpaces §§1.1, 1.3 and 2.1 are
  therefore Known and Compare lines, never Needs lines. The Known lines also cite the Tau Ceti
  names `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, `TauCeti.IsGeodesicSegment.dist_sq_le`
  and `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`.
  - The design may add a bridge clause: in a CAT(0) pseudometric space with chosen geodesic
    segments, seg satisfies both metric fields of a priced space. CATZeroSpaces is then a supplier
    of that clause only.
  - The Manuscript lines of §§7, 8 and 11 are comparisons with OAI26BSD and never route inputs.
- **C9, non-vacuity checks.**
  - The design adds a Check that D = ρ_r satisfies every hypothesis of final targets 1 and 2,
    which makes the theorems true rigidity statements:
    - (iv): ρ_r is a product metric, by (K1) of Part I.
    - (vii): (M, ρ_r) is the product of the real cone P(2), a closed geodesically convex subset of
      the complex cone (CATZeroSpaces §§6.1, 6.3), with a line. It is CAT(0), and Reshetnyak's
      inequality with 2xy ≤ x² + y² gives (vii).
    - The cone condition: (K3) of Part I gives |log h_p(e_0) − log h_q(e_0)| ≤ d(h_p, h_q). With
      Cauchy–Schwarz, |log J_r(p) − log J_r(q)| ≤ √λ_r·ρ_r(p, q).
  - For final target 3, the case ι = ∅ is a trivial model: X = ℝ², Y the identity, no poles.
    The filing builds no family with a nonempty ι. The formal library obtains one from further
    hypotheses (MW/Wheel/Ring, not restated), and the consumer must supply it. The design says
    so in Doubts.
- **C10, statuses.** The filing claims T1 for every section with a status.
  - This triage checked by hand: §4 Steps 1–4; §1(c); §2(b); §5(c) with its trace computation;
    §6(a), (c) and the first identity of (d); §12(a) and the tangency bound of §12(c); the base
    case and the second form of §11; the step of §2(a) that uses Part I §3(c)(v).
  - The design must check the rest line by line: §2(a); §3; §7(b) (the six side conditions); §8;
    §9(c); §10; and lemmas (i)–(v) of §11 with the induction step.

## Final targets

Notation as filed:

- **The space M and its distances.** M = ℝ⁴ with points p = (a, b, θ, c), and
  h_p = h(a, b, θ) is the real 2 × 2 matrix with entries e^a + e^bθ², e^bθ, e^bθ, e^b.
  - d(P, Q) is `Matrix.riemDist P Q`, the affine-invariant distance.
  - c_t(P, Q) is `TauCeti.wgm t P Q`.
  - σ_r(p, q) = d(h_p, h_q)² + (r/2)(c_q − c_p)².
  - c_t(p, q) is the point with form c_t(h_p, h_q) and scale (1 − t)c_p + t·c_q.
- **Functions and moves on M.**
  - J_r(p) = r(e^{a+c} + θ²e^{b+c}).
  - λ_r = 1 + 2/r.
  - The shear is p^k = (a, b, θ + k, c).
- **Brackets and supports.** In a pseudometric space (X, d),
  br_y(x, z) = (d(y, x)² + d(y, z)² − d(x, z)²)/2. A relation P ⊆ X × ℝ is supported with
  value k at parameter τ from y at s if br_y(s, x) − d(y, x)²/2 ≤ τ(h − k) for every (x, h) ∈ P.

1. **Rigidity under the cone condition** (filed §4(b), first headline; formal library
   Assembly/Exhaust `Shadow.exhaust_cone`). Let r > 0, and let D : M × M → ℝ satisfy the
   following conditions for all p, q, s, t ∈ M and k ∈ ℝ:
   - (ii) D ≥ 0;
   - (iii) D is symmetric;
   - (iv) the triangle inequality;
   - (v) D(p, q)² ≤ σ_r(p, q);
   - (vi) D(p^k, q^k) = D(p, q);
   - (vii) D(p, q)² + D(s, t)² ≤ D(p, s)² + D(p, t)² + D(q, s)² + D(q, t)².

   Assume further that J_r(p)·exp(−√λ_r·D(p, q)) ≤ J_r(q) for all p, q, and that
   D(p, q)² = σ_r(p, q) whenever θ_p = θ_q. Then D(p, q)² = σ_r(p, q) for all p, q.
2. **Exactness along lines of constant J** (filed §4(a); `Shadow.exhaust_null`). Let r > 0 and D
   be as in target 1. Assume D(p, q)² = σ_r(p, q) for every pair with J_r(c_t(p, q)) = J_r(p)
   for all real t. Then D(p, q)² = σ_r(p, q) for all p, q. CalibrationOfShiftedHeight §3(d)
   applies this target.
3. **The lower bound by induction over marks** (filed §11, second headline; MW/Tango/Tango
   `Wheel.tango`). Fix the following data:
   - a pseudometric space X;
   - a finite type ι with decidable equality;
   - a priced space on X, with all the fields of filed §8, and through them the two-sided
     barycentre inequality of filed §7;
   - a family Y of priced charts (filed §9) with a common centre Y_0(u) and one constant B ≥ 0,
     satisfying the tangency and energy fields of filed §11.

   Then for every finite K ⊆ ι, u ∈ ℝ and t > 0, the price relation of standard(K) is supported
   with value |K| at parameter t from Y_0(u) at s_t = Y(straight, fl(u, K, t)). Equivalently,
   h + d(s_t, x)²/(2t) ≥ |K| + t·|K|(|K| + 2)/2 for every x ∈ X and every price h of standard(K)
   at x. This uses d(Y_0(u), s_t)² = t²|K|(|K| + 2), from filed §10(a).
4. **The Moreau–Yosida form, two-sided** (filed §11 with its Remark on the centre and §7(a);
   the formal library states only the lower bound). Under the hypotheses of target 3, let
   φ_K(x) = inf{h : h a price of standard(K) at x} in `EReal`. Then for every u and t > 0:

   |K| + t·|K|(|K| + 2)/2 ≤ `TauCeti.moreauYosida φ_K t s_t` ≤ |K| + t·|K|(|K| + 2)/2 + B·|ι|·e^u.

   - The lower bound is target 3, read through `TauCeti.le_moreauYosida_iff`.
   - The upper bound takes the competitor x = Y_0(u). There h = |K| + B|ι|e^u is a price of
     standard(K) by filed §§9(c), 10(b) and 10(c), using rent_B(c(u)) = B|ι|e^u.
   - So the envelope equals |K| + t·|K|(|K| + 2)/2 exactly when B = 0, and up to a term that
     tends to 0 as u → −∞ in general. This is the sense in which the constant is best.
5. **General form of the comparisons on the cone** (principle 3; the general statements behind
   filed §§5(c) and 12(a)). Let n be any finite type and P, Q ∈ P(n), with ‖·‖ the Frobenius
   norm.
   - (a) d(P, Q)² ≤ tr(P⁻¹Q) + tr(Q⁻¹P) − 2|n| ≤ e^{d(P,Q)}·d(P, Q)². This is C4, at §5(d).
   - (b) Let 0 ≤ t ≤ 1/16, and suppose every eigenvalue of P and of Q lies in [e^{−4t}, e^{4t}].
     Then d(P, Q)² ≤ (1 + 20t)·‖log P − log Q‖², with log the matrix logarithm.

   Filed §12(a) is the special case of (b) for the marker forms m_p(x) = F(O_p, x) of two chart
   indices. It stays a target as filed. The filed route proves (b) unchanged: write
   P = Oᵀ E(x) O and Q = O′ᵀ E(y) O′ with O, O′ orthogonal (Mathlib
   `Matrix.IsHermitian.spectral_theorem`), and put N = O O′ᵀ. The route uses only Σ_j N_ij² = 1
   and the termwise bound.

   OperatorMonotoneFunctionsAndMatrixMeans 7.2 gives ‖log P − log Q‖ ≤ d(P, Q). So (b) makes the
   affine-invariant and log-Euclidean distances agree to first order near I, a Check line. The
   design may also state (a) and (b) over `RCLike 𝕜` with unitary frames and |N_ij|²; the
   consumers need only ℝ.

`Suggested.lean` states targets 1–5, each with `sorry`. It needs only simple definitions with
bodies:
- the explicit 2 × 2 form;
- σ_r, J_r and the shear;
- the hypotheses of target 1, as a structure in `Prop`;
- for targets 3 and 4: brackets, supports, the barycentre inequality (quantified over
  `I : Type` with `[Fintype I]`, as the formal library does), poles and markings, the priced
  space (a structure whose data fields are given, not `sorry`), quadratic posts, cells, chart
  indices, priced charts, kinds and the Gram table, steps, and the chart family.

It imports the Mathlib matrix and analysis modules it uses, together with Tau Ceti's
Analysis/Matrix/AffineInvariantDistance, Analysis/SpecialFunctions/ContinuousFunctionalCalculus/OperatorMean
and Analysis/GradientFlow/MoreauYosida/Basic. It cannot import Part I, which is not in the
repository, so it restates h(a, b, θ) directly. The design may add named statements for the
theorems that consumers cite: §2(a) (the vertical test), §2(b) (the horizontal minimum) and
§5(b) (profiles).

## Suppliers

The filing asks no supplier for an addition. Each item it cites was found where the filing says
(report, "Suppliers").

**Board, earlier in the family.**
- **GeometryOfPositiveForms** (Part I; board design #47315, not yet a roadmap pull request). It
  supplies the following:
  - its conventions: P(n), the pull-back p∘g, E(a), F(g, a), the distance d, the geodesics c_t
    for all real t with their laws, and invariance under pull-backs;
  - (N1) and (K1), (K3);
  - §3(c)(i), (ii), (iii), (v), the binary forms with their coordinates, shear law, trace formula
    and distance bounds;
  - §6, V(n) and its distance D, for the Remark of §1 (C3).

  Its triage froze these ids (its C1). While Part I is a board package only, the design cites it
  in the board-only form the section check accepts. On Needs lines, name the roadmap without a
  sign and put the ids in the Dependencies paragraphs, or use bare ids throughout. Do not mix
  the two forms.

**On main.**
- **OperatorMonotoneFunctionsAndMatrixMeans** §§7.1–7.2: the distance δ, restricted to real
  matrices as Part I's (K1) does. It is cited through Part I. Clause 7.2 (exponential metric
  increasing) is a Check for target 5(b). The Tau Ceti carriers are `Matrix.riemDist` and
  `TauCeti.wgm` (Part I's C2).
- **OptimalTransport** §10.4: the Moreau–Yosida functional, `TauCeti.moreauYosida` and
  `TauCeti.le_moreauYosida_iff` (Tau Ceti Analysis/GradientFlow/MoreauYosida/Basic.lean). These
  serve §7(a) and target 4.
- **CATZeroSpaces** §§1.1, 1.3, 2.1: comparison only (C8). §§6.1 and 6.3 are used for the
  non-vacuity Check of C9. The four open pull requests that change CATZeroSpaces (#8408, #8409,
  #9380, #9486) keep §§1.1, 1.3 and 2.1. #8408 adds §5.3, which assumes "the CN inequality at
  every fraction", the same field as the CN field of a priced space. That is a Compare line.

**Mathlib (pinned).** Every name the filing gives was found:
- `Real.tendsto_exp_neg_atTop_nhds_zero` (Analysis/SpecialFunctions/Exp.lean);
- `Real.abs_exp_sub_one_sub_id_le` (Analysis/Complex/Exponential.lean);
- `Real.self_le_sinh_iff` (Analysis/SpecialFunctions/Trigonometric/DerivHyp.lean).

The routes also use `Real.add_one_le_exp`, `Matrix.IsHermitian.spectral_theorem`, `Real.sqrt`
and `Finset.induction_on`.

**Tau Ceti (pinned).** Every name the filing gives was found:
- `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Reshetnyak's inequality; the quadrilateral
  inequality follows with 2xy ≤ x² + y²) and `TauCeti.IsGeodesicSegment.dist_sq_le` (the CN
  inequality at every t ∈ [0, 1]), both in Topology/MetricSpace/CATZero.lean;
- `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (Topology/MetricSpace/CATZero/Geodesic.lean);
- `TauCeti.moreauYosida` and `TauCeti.le_moreauYosida_iff`.

Neither library has the following, all searched: the defect bounds of C4; the four-parameter
space; pseudodistances with the quadrilateral inequality as a structure; priced spaces; or any
parity law for infimal prices.

## Consumers

On the board (statements cite this entry by section):
- **CalibrationOfShiftedHeight** (#46787) applies the following:
  - §§1(a)–(d) and the Remark of §1, its §2;
  - §§4(i)–(vii), 4(a) and 4(b), its §3: the standard part of a pseudodistance on its arena is a
    pseudodistance as in §4;
  - §§1(a), 1(d), the profile laws of §5 and §5(b), its §4;
  - §§1(c), 2(a) and 2(b), its §6;
  - §1(b), its §8.
- **CalibrationOfShiftedHeightPartII** (#47029) uses §1 (M, J_r, L_r, λ_r, p^k, s_t, y_v), its
  §§10–11.
- **The later part of the calibration roadmap.** Per filed §13 it applies §§6–12. Its scope
  ("palettes with a family of isometric charts", named in #46787 and #47029) is not yet filed as
  a target. The formal library's MW/Wheel/Ring builds the chart family there.

Through these, the open roadmaps ZerosOfEllipticLFunctions and RankAndOrderOfVanishing consume
it. QuadraticDistanceLattices (#47316) names this part as a comparison only.

## Sources

- **OAI26BSD**: OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition. Repository openai/math at commit
  25d68c0, Apache-2.0, author-page, certified; the same key and file as Part I. It is a
  comparison only, never a route input. Locators were checked against the PDF, with printed page
  numbers read from the running heads:
  - §7.5.1, p. 452: Theorem 7.29 "Point insertion" with the barycenter inequality (7.7), compared
    in §7; Example 7.30 "Two opposite insertions", compared in §8; Definition 7.31 "Moreau
    envelope and calibration" and Corollary 7.32 "Calibration of shifted height", compared in
    §11.
  - §7.5.13, pp. 475–477: the proof of Corollary 7.32, with (7.10) (p. 476) and the induction
    "Adding one column" (p. 477), compared in §11.

  The filing's line numbers refer to the LaTeX source and are not used in the roadmap. The filed
  comparisons agree with the printed statements.
- **OAI26lib**: the formal library of the same repository, lean/OAI/NumberTheory/RankCircuits
  (author-page, certified). Sixteen files were read at commit 25d68c0. The twelve restated files
  are Assembly/Param, Cone, Flats, Exhaust, Angular and MW/Tango/Chip, Burst, Market, Panel,
  Step, Tango, Camera. Located and not restated: SPD/Metric, SPD/Binary, SPD/Chord and
  MW/Wheel/Ring.
  - The roadmap cites the library by path and declaration name, never by line.
  - About twenty of the filed line locators were checked against the files, including both
    headlines and every structure, and all agree.
- No other work is cited. No text is requested, and there is no `needs-references.toml`. The
  filing cites no book or paper. The facts it uses from the literature are library declarations
  or roadmap sections on main.

## Risks

- **R1, the base is not designed yet, and its family may be re-planned.** Part I's design job
  (#47315) is held on the board. The operator's comment says the family is being re-planned to
  follow a later (December 25) edition of the source collection.
  - This Part's mathematics is general and does not depend on the manuscript, which is a
    comparison only.
  - Its citations of Part I's ids (conventions, (N1), (K1), (K3), §3(c), §6) and its
    OAI26BSD comparison locators could move if the re-plan changes them.
  - The design waits for Part I, or cites Part I's filed ids in the board-only form. It should
    check them against Part I's README when that exists.
- **R2, the size of the second half.** Final target 3 needs many simple definitions before it
  can be stated: the priced space with eight fields, the barycentre inequality quantified over
  finite index types, posts, cells, chart indices, priced charts, kinds, the Gram table, steps
  and the chart family. `Suggested.lean` will be long. The definitions must stay exact, with
  data fields given and never `sorry`.
- **R3, hypotheses are structures with no instance here.** For §4, C9 shows that ρ_r is an
  instance. For §11, only the empty case is a model in this roadmap. A wrong field, for
  instance a misplaced sign in the barycentre inequality, could make target 3 vacuous without
  anyone noticing. The design should state each field exactly as filed and compare it with
  MW/Tango/Burst and MW/Tango/Market by declaration.
- **R4, the second half is abstract metric theory.** §§6–11 never mention positive forms. Only
  §12 uses P(ι). A reviewer may ask why priced spaces live in a roadmap on positive forms. No
  roadmap or library owns them (report, "Ownership"), and their consumer is in this family, so
  they stay here. The README should say that the halves are independent.
- **R5, consumer-facing generality.** If §1 is stated only for r > 0 (C2), or the Remark gets no
  status (C3), CalibrationOfShiftedHeight's citations break.
- **R6, unchecked routes.** The routes of §§7(b), 8 and 11 are long chains of inequalities with
  explicit constants: C⁴δ, 4E, 5R² and the choice of δ = 1/N in R. The filing claims each is
  complete, and the formal library is machine-written and unrefereed. The design must re-derive
  each constant (C10).
