Verdict: part-ii
Name: ArcsAndDiscsOnAmbientAbelianVarietiesPartIII
Base: ArcsAndDiscsOnAmbientAbelianVarieties
Owner: none

# Arcs and discs on ambient abelian varieties, Part III: sup bounds for power series at every world, effective reversion, budgets, and coordinate discs with the instance of the class on discs

Filed as board issue #42719. The filed text (`packages/ArcsAndDiscsOnAmbientAbelianVarietiesPartIII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the conventions C1–C9 and the general statements G1–G2 below. The report
(`reports/TARGET-ArcsAndDiscsOnAmbientAbelianVarietiesPartIII.md`) records the searches. It also
records the checks of the filed statements against the formal library, the manuscript and the
pinned libraries, and the consumer census.

The most important items:
- **The headline holds as filed.** Under a budget C at a world w, the coordinate disc has radius
  C^(−20). With the classes on smooth points and the metric class, this gives the instance of the
  class on discs (filed §14). Both class arguments are closed in the family, so DiscKit holds with
  no hypothesis. The routes are T1 throughout. The budget arithmetic of filed §§8, 10 and 12–14 was
  checked step by step (report).
- **The addition (A1) is new everywhere.** It is an inverse function theorem with an explicit
  radius computed from a sup bound, over ℂ and over ultrametric fields. Its nearest relatives are
  Tau Ceti `TauCeti.exists_bounded_analytic_inverse_chart` (radius not explicit) and Tau Ceti
  `TauCeti.exists_twistedLog_inverse_norm_coeff_le` (one family of series only).
- **G1.** Write (A1)(i) for every complex Banach space. The filed ℂ^ι form is its case E = ℂ^ι
  with the sup norm, and it stays stated.
- **C3.** The suppliers inside the family are open targets and designs that renumber their
  sections. The design cites them by the ids of their triage files (table in C3), not by the filed
  § numbers.

## Scope

This is Part III of a three-part family. Parts I and II are the open targets #42717 and #42718,
claimed for triage. They become the base roadmap and its Part II.

| Part | Roadmap | Board issue | Subject (filed) |
| --- | --- | --- | --- |
| I | ArcsAndDiscsOnAmbientAbelianVarieties | #42717 | power series in several variables at every world, truncated series rings by weight, adelic scaling |
| II | ArcsAndDiscsOnAmbientAbelianVarietiesPartII | #42718 | points with values in augmented algebras, tangent tests, square systems, formal reversion, formal arcs, the instance of the class on smooth points |
| III | this roadmap | #42719 | sup bounds at every world, effective reversion, budgets, coordinate discs, the instance of the class on discs |

The part restates the collection's Lean development, lean/OAI/NumberTheory/ShaAV (OAI26lib), files
Analytic/* and Disc/*. It keeps the filed sections and their order:

- **Layer 1, the analytic engine** (filed §§1–6). Power series on open polydiscs at a world, with
  explicit loss factors ℓ = loss_w that serve archimedean and finite worlds at once. The layer
  covers:
  - ring operations and their sup bounds (§1);
  - Schwarz bounds: coefficient bounds give sup bounds, the power trick, transfer between radii,
    and the Schwarz lemma of order n (§2);
  - composition and substitution (§3), and inverses near a dominant constant term (§4);
  - Lipschitz bounds and translation (§5), and series at a point with their algebra and local
    composition (§6).
- **Layer 2, discs** (filed §§7–14). It covers:
  - transport of sums by isometries (§7);
  - the effective reversion bound at every world, with the addition (A1) (§8);
  - the displacement series, budgets and the radii C^(−5) and C^(−20) (§9);
  - solving the square system at a budget (§10);
  - realising the formal chart as points, and Taylor arcs (§11);
  - the affine and chordal estimates (§12), and translation by a point with a peak (§13);
  - the headline (§14): Disc(p, w, C^(−20)), the adelic budget, and the instance of DiscKit.
- A closing record (filed §15) of what the manuscript M2 states for the same objects.

Boundaries:

- **Not here: the objects that the class on discs speaks of.** AmbientAbelianVarietiesPartIV
  (#42680) defines them. These are disc_w, cdisc_w, analyticity, sums, sum_w, convergence,
  Gauss_w, representation, series_w and seriesAt_w (its §1). They also include R-points, formal
  arcs, parameters, arc_p and SmoothKit (its §§2–3), and disc_(p,w), Disc, discSlack and DiscKit
  (its §4). Its §4(f) leaves the proof of the DiscKit instance to the collection; this part
  supplies it.
- **Not here: the calculus of the base.** Part I owns these objects:
  - coefficient bounds and convergence (its §3);
  - Cauchy's estimate at every world (its §4) and uniqueness of the series (its §5);
  - coefficientwise limits (its §6), and analytic iff represented by one series (its §7);
  - the ultrametric Lipschitz bound on closed polydiscs (its §9).
- **Not here: formal reversion and square systems.** Part II owns:
  - unipotent families, the Picard iterates and revert(f) (its §16);
  - square systems (its §§13, 15(c)) and equations at R-points (its §14);
  - the instance of SmoothKit (its §19);
  - Taylor series in a translated disc from Disc(p, w, r) (its §21). Its §21 takes Disc as a
    hypothesis; this part proves Disc. Same objects, opposite direction, no overlap.
- **Not here: the metric side.** AmbientAbelianVarietiesPartIII (#42679) owns slacks, sup_w,
  sizes, peaks, chord_w, aff_i, polynomial bounds, MetricKit with its term, and the group
  operations against chord.
- **Not here: worlds.** A world is a place of ℂ, as defined in EllipticCurveEnvironments 4.11(a).
  Its absolute values, the loss factor and the sum bounds are LocalDifferentsThroughEmbeddings
  4.10 (filed §10 there).
- **Not here: the general theories.** These are cited and never planned again:
  - analytic functions over ℂ: Mathlib, and LinearFormsInLogarithms Layers 0–1;
  - restricted and open-disc series over ultrametric fields: RestrictedPowerSeries Layers 1–3
    and 7;
  - the formal inverse: FormalLagrangeInversion 3.2, Tau Ceti
    `MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X`.

**Consolidation.** Every open target and design on the board was compared with this one by object
(report). No merge:
- *ArcsAndDiscsOnAmbientAbelianVarieties* (#42717) and *…PartII* (#42718) are the base and Part II.
  They plan none of filed §§1–14. Their Scope lines name "Part III §14" as the family's headline.
- *AmbientAbelianVarietiesPartIV* (#42680) states the classes and the torus instances given
  DiscKit (its §7). It does not prove the DiscKit instance. This part does, as a consumer of its
  definitions.
- *EllipticCurveEnvironmentsPartIII* (#43328) has a Schwarz lemma for theta sections at a prime
  place with s_w = 1 (its 1.3(b)). It also has a one-variable Cauchy estimate on a circle at every
  place (its 1.4(a)). Both are other statements, and neither is a polydisc bound for power series.
- *EllipticCurveTorsorPointsPartII* (#43349) flags "budget" as a homonym of this part's Budget.
- *EntireCurvesAndGeneralType* (#38246) owns a polydisc sub-mean inequality over ℂ, another
  statement.
- *TorsorPointsAndPairingIncrementsForTateShafarevichClasses* (in the merge order) says its route
  needs neither the torus class nor the metric class. It is not a consumer.
- No roadmap on main or in an open pull request has an inverse function theorem with an explicit
  radius computed from a sup bound. None has coordinate discs, budgets or Taylor arcs (searches in
  the report).

## Corrections and conventions (binding on the design)

- **C1, section ids.** Use the filed § number as the minor id, as the family's other triages do.
  - Layer 1 is 1.1–1.6. Layer 2 is 2.7–2.14. The closing record keeps the number 15, as 2.15 or
    as a closing section 15.
  - Clause letters, the numbered fields (1)–(3) of §14(c) and the thirteen statements of §9(b)
    stay as filed.
  - The Conventions say once that "§n(x)" is clause (x) of the section with minor id n.
  - Parts I and II cite "Part III §14", which is 2.14.
- **C2, locators.**
  - OAI26lib is cited by file path under lean/OAI/NumberTheory/ShaAV and by declaration name,
    never by line. Declaration names are written unbackticked, for example "Disc/Proof.lean
    (isDisc, adelic_budget)". The filed line ranges were checked and are lines of the files at
    commit 25d68c0 (report).
  - M2 (OAI26TSF) is cited by printed number and page. The filed "l." numbers are lines of the
    manuscript's source text and are not used. The pages are:
    - the opening of §2 before Definition 2.2: p. 17;
    - Lemma 2.13: p. 28, with the estimates of its proof on p. 31;
    - Definition 2.15 and Lemma 2.16: p. 34;
    - §2.7: p. 35;
    - Lemma 24.5 with its proof: p. 539;
    - Lemma 24.7 with its proof: p. 540;
    - display (25.5) with its proof: pp. 549–550.
- **C3, supplier ids.** Cite each family supplier by the ids its triage gives. The family's rule
  is filed § = minor id.

  | Supplier (state) | filed § cited | id |
  | --- | --- | --- |
  | LocalDifferentsThroughEmbeddings (design #43302) | §10 (worlds, absolute values, loss) | 4.10 |
  | EllipticCurveEnvironments (design #43078) | definition of a world | 4.11(a) |
  | AmbientAbelianVarieties (triage merged) | §1(a), §2, §2(a), §6, §6(a), §8, §8(b) | 1.1(a), 1.2, 1.2(a), 2.6, 2.6(a), 2.8, 2.8(b) |
  | AmbientAbelianVarietiesPartII (triage merged) | §4, §4(b) | 5.4, 5.4(b) |
  | AmbientAbelianVarietiesPartIII (claimed) | §§1–5, §6, §7 | 1.1–1.5, 2.6, 2.7 if its triage keeps the rule |
  | AmbientAbelianVarietiesPartIV (claimed) | §§1–4, §7 | 1.1–1.4, 2.7 if its triage keeps the rule |
  | ArcsAndDiscs Part I (claimed) | §§3(f)–(g), 4(c), 5, 6(c)–(d), 7 | 1.3, 1.4, 1.5, 1.6, 1.7 if its triage keeps the rule |
  | ArcsAndDiscs Part II (claimed) | §§1, 2, 13, 14, 15(c), 16, 19, 20 | 1.1, 1.2, 3.13–3.15, 4.16, 4.19, 4.20 if its triage keeps the rule |

  Read the triage files of the four claimed targets when they land. Where one renumbers, follow
  it.
- **C4, the addition (A1).** Keep it as filed, in two parts: (i) to LinearFormsInLogarithms §1.4
  (or a new §1.7 in its Layer 1) and (ii) to RestrictedPowerSeries §7.1. Search findings:
  - No clause of it is stated anywhere (report). Record the whole of (A1) as the addition, in the
    generality of G1–G2.
  - The route of (ii) cites Tau Ceti instead of arguing coefficient by coefficient:
    - the weighted substitution bound
      `MvPowerSeries.norm_coeff_subst_mul_prod_le_of_constantCoeff_eq_zero`;
    - the formal inverse with identity linear part
      `MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X`.
  - The route of (i) cites Mathlib `Complex.dist_le_mul_div_pow_of_mapsTo_ball_of_isLittleO` (n = 1).
    It also cites the first clause of LinearFormsInLogarithms §1.4: homogeneous terms are bounded
    on any complex normed space.
  - Inside the addition, the convergence clauses cite RestrictedPowerSeries §7.1 and
    LinearFormsInLogarithms §§0.3, 1.4 as Part I's additions amend them. They never cite
    ArcsAndDiscs Part I itself. The supplier precedes the family, so such a citation would be a
    cycle.
  - The HodgeTateLatticesAndLubinTateLogarithms 3.1 case (open pull request #3027, Tau Ceti
    `TauCeti.exists_twistedLog_inverse_norm_coeff_le`) stays a prose comparison. It is not a Need.
  - Part I also files additions named (A1) and (A2). Give this one a distinct id in the package's
    additions record.
- **C5, the general forms of Layer 1.** The filed "Known:" lines of §§2–4 and 6 name the general
  statements. Keep them, and add the missing ones:
  - §1: Mathlib `HasFPowerSeriesOnBall.add`, `HasFPowerSeriesOnBall.sub`,
    `HasFPowerSeriesOnBall.neg`, `AnalyticAt.mul`, `AnalyticAt.pow` over ℂ. In the ultrametric
    case, the submultiplicative Gauss norm of RestrictedPowerSeries 1.1 and Tau Ceti
    `MvPowerSeries.norm_coeff_mul_mul_prod_le`.
  - §5: Tau Ceti `MvPowerSeries.norm_restrictedEval₂_sub_le` and Part I §9 at a finite world. Over
    ℂ, the Cauchy inequalities of LinearFormsInLogarithms 1.4.
  - The difference clause of §1(a) is Part I §5(b): cite it, do not restate it.
  - The first clause of §5(a) is the coordinate form of AmbientAbelianVarietiesPartIII §2(b).
- **C6, the carrier.** Layer 1 uses Part I's carrier for a world: K_w with loc_w (Part I §1(a)) or
  ℂ with |·|_w, whichever Part I's design fixes. If Part I states its calculus over a general
  complete field with the worlds as instances, Layer 1 follows it. Its world forms then stay under
  the filed names, because Layer 2 and AmbientAbelianVarietiesPartIV §4 use them. §7 (isometries)
  is the transport between these forms.
- **C7, statuses as filed.** §§1–8 and 10–13 are T1. In §9, (b) and (d) are definitions with T1
  facts and (a) and (c) are T1. §14 is T1 given §§1–13, and §15 is a record. The class arguments
  are exactly SmoothKit and MetricKit (Disc/Proof.lean, the instance after adelic_budget).
  MetricKit enters only the ten statements that assume X Standard and Algebraic.
- **C8, closing the classes.** State in 2.14 that DiscKit holds with no hypothesis, from:
  - the instance with its two class arguments;
  - Part II §19, which closes SmoothKit with no class argument;
  - the term of AmbientAbelianVarietiesPartIII §6(e), which closes MetricKit.
  Then state, as a corollary that cites AmbientAbelianVarietiesPartIV §7, that TorusKit and
  ArchTorusKit hold with no class argument. That part is a supplier, so the direction of supply is
  kept.
- **C9, merge order.** This part comes after all of these:
  - LocalDifferentsThroughEmbeddings and EllipticCurveEnvironments;
  - AmbientAbelianVarieties Parts I–IV;
  - ArcsAndDiscs Parts I–II.
  None of them is in `merge-order/ORDER.txt` yet. RestrictedPowerSeries, LinearFormsInLogarithms
  and FormalLagrangeInversion are on main.

## Final targets

Notation as filed: ι finite where a product, composition or Taylor arc is formed; ℓ(n) = loss_w(n);
Gauss_w, CoeffBound_w, disc_w as owned above.

1. **Disc at a budget (headline, 2.14(a); OAI26lib Disc/Proof.lean, isDisc).** Let X be an
   ambient abelian variety, p parameters, w a world and S a square system at 0 (Part II §13). Let
   Budget(S, w, C) hold (2.9(b)). Then under SmoothKit and MetricKit, Disc(p, w, C^(−20)) holds:
   all twenty-four statements of AmbientAbelianVarietiesPartIV §4(b). MetricKit is used only for
   the ten that assume X Standard and Algebraic. Moreover, for sup_w t < C^(−20), arc_p(disc t) is
   the Taylor arc of disc_(p,w) at t (2.11(c)–(d)). For X Standard and Algebraic and x with a peak
   at i, seriesAt_w of t′ ↦ aff_i(x + disc t′)_j at t is the evaluation at arc_p(disc t) of
   y ↦ aff_i(x + y)_j.
2. **The adelic budget (2.14(b); Disc/Proof.lean, adelic_budget; Disc/Budget.lean,
   exists_adelic_budget).** Let X be Algebraic, p defined over alg, x rational over alg, and p
   regular at x. Let S_x be the system of Part II §15(c) chosen at x. Then some slack C (so
   C(w) = 1 at every world over all but finitely many primes) has Budget(S_x, w, C(w)) at every
   world w.
3. **The instance of the class on discs (2.14(c); Disc/Proof.lean, the DiscKit instance).** Under
   SmoothKit and MetricKit, DiscKit holds (AmbientAbelianVarietiesPartIV §4(d)), field by field as
   filed §14(c)(1)–(3):
   - (1) Disc(p, w, C^(−20)) for a budget C at w of the chosen system at 0;
   - (2) for X Algebraic and p over alg, Disc(p, w, (C(w)^20)⁻¹) at every w for the slack C^20;
   - (3) for x rational over alg with p regular at x, Gauss_w(C(w)^(−20), coord_j(arc_p(x)), C(w)^20)
     at every w and j (2.10(d)).
   With C8: DiscKit holds with no hypothesis, and so do TorusKit and ArchTorusKit.
4. **Effective reversion at every world (2.8; Disc/Reversion.lean, gauss_revert).** Let f be a
   unipotent family of power series over ℂ in the finite variables ι (Part II §16(a)). Let
   0 < r ≤ B, with Gauss_w(r, f_i, B) for every i at constant radius r. Then
   Gauss_w(s, revert(f)_i, ℓ(2)·s) for every i and every 0 < s ≤ r²/(ℓ(8)·B).
5. **Solving at a budget (2.10(b)–(d); Disc/Solve.lean, gauss_disp, sum_aff, gauss_coord).** Under
   Budget(S, w, C) and SmoothKit, these hold:
   - Gauss_w(C^(−5), Δ_j, 1) and Gauss_w(C^(−5), aff_den(arc_p(x))_j, C²);
   - the arc sums to aff_den(y) at eval_p(y) − eval_p(x) for y near x in the stated sense;
   - Gauss_w(C^(−20), coord_j(arc_p(x)), C^20).
6. **The analytic engine at every world (Layer 1, as filed).** The layer's main statements are:
   - the Schwarz bound 1.2(e): Gauss_w(r, F, B), no coefficient of degree < n and 0 < a ≤ 1 give
     Gauss_w(a·r, F, a^n·B), with its pointwise and strict forms;
   - composition 1.3(d)–(e);
   - inverses 1.4(c)–(e);
   - the Lipschitz bounds 1.5(c)–(d);
   - local composition of series at a point, 1.6(d).
   Files: Analytic/{Schwarz, Composition, Gauss, Lipschitz, At}.lean.
7. **G1, (A1)(i) in every complex Banach space** (the addition to LinearFormsInLogarithms
   Layer 1). Let E be a complex Banach space, 0 < r ≤ B, and f analytic on the open ball B(0, r)
   with ‖f‖ ≤ B there, f(0) = 0 and Df(0) = id. Let h be the formal inverse of the power series of
   f at 0 (Mathlib `FormalMultilinearSeries.rightInv`). For 0 < s ≤ r²/(8B), h converges on
   B(0, s), its sum g has ‖g‖ ≤ 2s there, and f(g(y)) = y on B(0, s). Route: the filed route (i)
   works verbatim.
   - The Schwarz lemma of order 2 (Mathlib's lemma holds between complex normed spaces) gives
     ‖f(z) − z‖ ≤ 2B(‖z‖/r)² ≤ s for ‖z‖ ≤ 2s.
   - By induction, the Picard iterates are bounded by 2s on B(0, s). Their homogeneous terms of
     degree ≤ n are those of h.
   - The homogeneous-term bound of LinearFormsInLogarithms 1.4 gives convergence and the bound in
     the limit.
   The filed form on ℂ^ι with the sup norm and constant radius is the case E = ℂ^ι, and it stays
   stated. This makes the radius of Tau Ceti `TauCeti.exists_bounded_analytic_inverse_chart`
   explicit.
8. **G2, (A1)(ii) at the generality of Tau Ceti's weighted bounds** (the addition to
   RestrictedPowerSeries). Take any commutative ring R with an ultrametric seminorm and ‖1‖ ≤ 1
   (Tau Ceti RingTheory/MvPowerSeries/GaussNorm.lean). Let f = X + N with every N_i of order ≥ 2,
   0 < r ≤ B, and ‖coeff_d f_i‖·r^|d| ≤ B for all i and d. Then for 0 < s ≤ r²/B the formal
   inverse h has ‖coeff_d h_i‖·s^|d| ≤ s for all i and d. Over a complete nontrivially normed field,
   h_i converges on the open polydisc of radius s and is bounded there by s. The filed form over a
   valued field is a case of this.

## Suppliers

On main:
- **RestrictedPowerSeries** 1.1, 2.2, 2.3, 3.2, 7.1: comparisons in the Known lines of 1.1–1.4 and
  1.6, and the home of (A1)(ii).
- **LinearFormsInLogarithms** 0.4, 1.3, 1.4: comparisons in the Known lines of 1.2 and 1.6, and the
  home of (A1)(i) and of G1. 1.4's first clause bounds homogeneous terms in any complex normed
  space, which G1's route uses.
- **FormalLagrangeInversion** 3.2: the formal inverse, reached through Part II §16.
- **Mathlib:**
  - `Complex.dist_le_mul_div_pow_of_mapsTo_ball_of_isLittleO`, `HasFPowerSeriesAt.comp` and
    `AnalyticAt.inv`;
  - `HasFPowerSeriesOnBall.add`, `.sub`, `.neg`, `AnalyticAt.mul` and `AnalyticAt.pow`;
  - `FormalMultilinearSeries.rightInv` and `FormalMultilinearSeries.radius_rightInv_pos_of_radius_pos`;
  - `ApproximatesLinearOn.surjOn_closedBall_of_nonlinearRightInverse` (comparison).
- **Tau Ceti:**
  - comparisons: `TauCeti.exists_bounded_analytic_inverse_chart` and
    `ApproximatesLinearOn.image_closedBall_eq_of_isUltrametricDist`;
  - route of (A1)(ii): `MvPowerSeries.norm_coeff_subst_mul_prod_le_of_constantCoeff_eq_zero`,
    `MvPowerSeries.hasGaussNorm_subst`, `MvPowerSeries.norm_coeff_mul_mul_prod_le` and
    `MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X`;
  - `TauCeti.exists_twistedLog_inverse_norm_coeff_le` (comparison) and
    `MvPowerSeries.norm_restrictedEval₂_sub_le` (comparison for 1.5).

Open pull request:
- **HodgeTateLatticesAndLubinTateLogarithms** 3.1 (#3027): the twisted-logarithm case of (A1)(ii).
  Comparison only, never a Need.

Board designs and targets (ids per C3):
- **LocalDifferentsThroughEmbeddings** 4.10: |·|_w, finite worlds, ℓ and the sum bounds (1.1, 1.5,
  and every bound).
- **EllipticCurveEnvironments** 4.11(a): worlds.
- **AmbientAbelianVarieties** 1.1(a), 1.2, 1.2(a), 2.6, 2.6(a), 2.8(b). These cover the cut
  statement, regular functions and maps, stability and Algebraic, and parameters regular at 0
  (2.11, 2.12, 2.14).
- **AmbientAbelianVarietiesPartII** 5.4(b): Standard and the law data π, A_(i,j) (2.13, 2.14).
- **AmbientAbelianVarietiesPartIII**, filed §§1–7: slacks, sup_w, sizes, peaks, chord_w, aff_i,
  polynomial bounds, MetricKit and its term, and translation against chord (2.9–2.14).
- **AmbientAbelianVarietiesPartIV**, filed §§1–4 and 7: the analytic definitions, R-points and
  formal arcs, parameters and SmoothKit, disc_(p,w), Disc, discSlack, DiscKit, and the torus
  instances given DiscKit (C8).
- **ArcsAndDiscsOnAmbientAbelianVarieties** (Part I), filed §§3(f)–(g), 4(c), 5, 6(c)–(d), 7, and
  its additions to RestrictedPowerSeries 7.1 and LinearFormsInLogarithms 0.3, 1.4. Layer 1 rests
  on them.
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartII**, filed §§1, 2(b), 2(d)–(e), 13, 14(c)–(d), 15(c),
  16, 19, 20(a), 20(c): evaluation at R-points, square systems, revert, the SmoothKit instance and
  arcs (2.8–2.14).

## Consumers

- **Inside the family.** Parts I and II name "Part III §14" as the family's headline. That is
  prose in their Scope and not a Need. AmbientAbelianVarietiesPartIV §4(f) leaves the DiscKit
  instance to the collection, and its §7 instances take DiscKit. This part closes both. Those are
  forward pointers in a supplier, not citations, so the direction is kept.
- **End goal.** TateShafarevichFiniteness (on main) is the family's stated end goal. The
  collection's proof of finite Ш imports these files, and no section of that roadmap cites them.
- **Census.** Every open target body and every board package was searched for
  ArcsAndDiscs Part III, DiscKit, TorusKit, the class on discs, budgets, coordinate discs and
  Taylor arcs (report). No other target or design cites a section of this part. These are not
  consumers:
  - SmallSections I–III, which use the class on smooth points only;
  - EllipticCurveTorsorPoints I–V and EllipticCurveEnvironments I–III;
  - TorsorPointsAndPairingIncrementsForTateShafarevichClasses, whose route avoids the torus and
    metric classes.
- **Library use.** G1 and G2 are general tools: explicit inverse charts in Banach spaces, and
  ultrametric reversion bounds. Every roadmap that now uses `TauCeti.exists_bounded_analytic_inverse_chart`
  could use G1 instead (Tau Ceti's stationary-phase file is one).

## Sources

| key | work | locators | where | status |
|---|---|---|---|---|
| OAI26lib | OpenAI, formal library accompanying the OpenAI Math Release preprints, openai/math at commit 25d68c0, lean/OAI/NumberTheory/ShaAV | Analytic/{Algebra, Schwarz, Composition, Gauss, Lipschitz, At}, Disc/{Isometry, Reversion, Formal, Budget, Solve, Realize, Taylor, Recenter, Ready, Estimates, Translate, Proof}; files and declarations per section | the authors' repository (author-page) | certified |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | as in C2 | the authors' repository (author-page) | certified |

Both are recorded in `packages/ArcsAndDiscsOnAmbientAbelianVarietiesPartIII/sources.toml`, with
the same keys as the family's other manifests. All 18 restated files were read through the
sources service at commit 25d68c0. The filed Source lines name declarations that are where the
filing says (report). The filing cites no book or paper. The classical comparisons are to roadmaps
and library declarations, which carry their own sources. No text is missing, and no references
request was written.

## Risks

- **Four suppliers are not yet triaged.** These are AmbientAbelianVarietiesPartIII and PartIV and
  ArcsAndDiscs Parts I and II, all claimed. The ids in C3 for them assume the family's rule. If a
  triage renumbers, or Part I fixes another carrier for worlds (C6), the citations of Layer 1 and
  of 2.9–2.14 must follow.
- **A long supplier chain, outside the merge order.** The chain is LocalDifferentsThroughEmbeddings,
  EllipticCurveEnvironments, AmbientAbelianVarieties I–IV and ArcsAndDiscs I–II. All are board
  designs or targets, none in `merge-order/ORDER.txt`. This part must come last of them (C9).
- **The acceptance test.** The headline speaks of Disc (24 statements), SmoothKit, MetricKit,
  worlds and projective sets. These are other roadmaps' definitions. Roadmaps on main do import
  other roadmaps' `Suggested.lean`. So `Suggested.lean` can sign 2.14 only if those
  acceptance files declare the carriers and come earlier. Otherwise it would have to restate a
  large tower of definitions, which the principles forbid as sorry'd data. In that case, sign
  in library terms only:
  - G1, G2 and 2.8, for families of power series over ℂ and over an ultrametric field;
  - the Layer 1 bounds over a general complete field (C6);
  and state 2.14 in the README, with its route.
- **(A1) is real work in two supplier roadmaps.** It must be applied after Part I's additions to
  the same sections (RestrictedPowerSeries 7.1; LinearFormsInLogarithms 0.3, 1.4), whose
  convergence clauses its route uses. Until both are applied, the Needs of 2.8 point at unapplied
  additions.
- **Homonyms.** "budget" in EllipticCurveTorsorPointsPartII; "disc" for the disc function ρ_w of
  EllipticCurveEnvironmentsPartII; "place" in EllipticCurveEnvironments for this family's "world".
  Name the Lean declarations so that they do not collide.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built; it uses a
  custom tactic (mist) for its arithmetic. The routes are T1 and self-contained from the cited
  suppliers. The constants of filed §§8, 10 and 12–14 were checked by hand (report), so nothing
  rests on the collection's tactic.
