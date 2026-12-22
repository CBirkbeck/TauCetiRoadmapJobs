Verdict: part-ii
Name: EllipticCurveEnvironmentsPartIII
Base: EllipticCurveEnvironments
Owner: none

# Elliptic curve environments, Part III: the local parameter and torsion at a place, sampling, a Schwarz lemma and coefficient bounds for theta sections, coins and seed heights, fields of coefficients and fields fixed by subgroups of finite index, Mathlib's Weierstrass points with reduction and local factors, and environments for every elliptic curve over ℚ given the existence statement

Filed as board issue #42589. The filed text (`packages/EllipticCurveEnvironmentsPartIII/filed.md`)
is the specification and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C9 and the general targets G1–G4 below. The report
(`reports/TARGET-EllipticCurveEnvironmentsPartIII.md`) records the searches, the checks of the filed
mathematics against the formal library and the manuscripts, and the consumer census.

## Scope

**The family.** EllipticCurveEnvironments has three parts, each filed as its own target. As in the
sibling families of the same source (ObstructionToMixing, GlobalAndLocalRegisters,
InterpolationAtRetainedPlaces), a later part is a `part-ii` of Part I.

| Part | Roadmap | Board | Subject (filed) |
| --- | --- | --- | --- |
| I | EllipticCurveEnvironments | #41709, DESIGN #43078 (triage `packages/EllipticCurveEnvironments/target.md`) | the torus, theta data and theta sections, the theta model of a short integral curve, places, metrized theta models, bases, environments and jobs, the existence statement (its §14(d), T3) |
| II | EllipticCurveEnvironmentsPartII | #42588 (claimed, no triage file yet) | the addition law, regular and elliptic functions, the Weierstrass basis, the disc function ρ_w and good primes, quadratic functions, the metric at every place and its existence (its §13), estimates and weights |
| III | this roadmap | #42589 | below |

This part needs Part I and Part II, and no part of the family needs it. It continues the family in
its own direction: it adds the estimates that the collection's arguments draw from a metrized theta
model at each place, the constants and fields of a job, and the passage from the existence statement
for admissible short equations to every elliptic curve over ℚ. It owns, in the filed order, which the
dependencies force (each layer uses only earlier ones):

1. **Layer 1, local analysis at a place (filed §§1–4).**
   - The local parameter t = x/y at a place over a prime: |t| = ρ_w below radius 1, the additivity
     defect ≤ r⁵, the exact scaling ρ_w(nP) = |n|_w·ρ_w(P) when ρ_w(P)⁴ < |n|_w, separation of
     torsion prime to p, the bound p^(−1/4) ≤ ρ_w on nonzero torsion, and n·ρ_w ≥ 1 on G_n ∖ 0 at
     every place (§1).
   - Sampling: avoidance, the sampling bound R·(s_w³L)^(d⁺), packing, and flat sections that fill
     (§2).
   - Values of |·|_w between two bounds, the rim filter, a Schwarz lemma for functions regular on a
     disc, and its form for elliptic functions (§3).
   - Coefficients: a polynomial bounded on a circle at any place of ℂ has its monomials bounded
     (§4(a)); coefficient bounds in the Weierstrass basis of S(d, 0) (§4(b)).
2. **Layer 2, jobs, heights and fields (filed §§5–9).** Relief, allowances and clear numbers (§5);
   coins and the bounds of a job on its full grid (§6); the height of seed points and a seed of small
   height (§7); the field of coefficients of a job and the ratio law of monomial sections (§8);
   stable subfields of ℂ whose fixer has finite index, and killing a multiplicative map or radicals
   on a subgroup of controlled index (§9).
3. **Layer 3, Weierstrass curves in Mathlib's sense (filed §§10–14).** A thin layer: the short curve
   W_(a,b) as a curve of type (a, b) (§10); changes of variables on points (§11); points and chords
   (§12); transport along field maps and changes of variables (§13); reduction of minimal models and
   point counts (§14). Most of it is already in the libraries (C3): these sections state the
   collection's forms as corollaries of the cited declarations, and plan no theory of their own.
4. **Layer 4, local factors and the existence of environments (filed §§15–17).** The local
   polynomial, the point rank and the local factor, by citation (§15, C4); nonvanishing and
   analyticity of local factors, and "nice at p with angle θ" (§16); short integral models of every
   elliptic curve over ℚ, the local polynomial at almost all primes, and the headline §17(c):
   given the existence statement of Part I §14(d), every elliptic curve over ℚ and every r ≤ its
   point rank have an environment, untwisted of rank r when r > 0, at whose angles the curve is nice
   at almost all primes.
5. A closing subsection (filed §18) on what the manuscripts M1 and M2 state for these objects.

**Boundaries.**

- *Not here: the proof of the existence statement.* §17(c) takes Part I §14(d) as a hypothesis and
  is the only statement of this part that does. Its proof is the collection's (Part I triage, Risks)
  and no part of this family plans it.
- *Not here: the objects of Parts I and II.* Theta models, places, metrized theta models, bases,
  environments and jobs (Part I §§10–14); the addition law and X, Y (Part II §1); regular and
  elliptic functions (Part II §3); the Weierstrass basis (Part II §6); ρ_w and its ultrametric law
  (Part II §7); quadratic functions (Part II §8); the transport ratio (Part II §11); δ_w, N_w, the
  slack s_w and the estimates (Part II §14); the weight and the factorisation of |f|/W
  (Part II §15). They are cited by filed id.
- *Not here: worlds, loss_w and absolute values of integers* (LocalDifferentsThroughEmbeddings §10),
  *fixers and indices of number fields* (its §§1–2).
- *Not here: the arithmetic predicates on L-functions.* RankAndOrderOfVanishing (open PR #7620) owns
  the Euler product, L-functions, the rank bound, the zero-free statement, the radial bound and the
  arithmetic joint statement (its Conventions, §§2.1–2.2, 5.1–5.3); ZerosOfEllipticLFunctions (open
  PR #7622) owns completions, the elliptic Riemann hypothesis and completion existence (its
  §§2.1–2.2). §15 cites them (C4).
- *Not here: the general theory of Weierstrass points, transport and minimal models.* Tau Ceti has it
  (C3).
- *Comparisons, never inputs:* the formal group and the reduction filtration (EllipticCurves §§1.10,
  4.2), torsion specialisation (HeightsRationalPointsAndObstructions §§1.16, 1.18), the Gauss norm
  (RestrictedPowerSeries §§1.2, 2.4), Cauchy's inequalities (LinearFormsInLogarithms §1.4), the
  uniqueness of minimal models (EllipticCurves §4.1, HyperellipticCurves §3.3,
  EllipticCurveModularity Layer R29.4), and the local factors in the Euler product
  (EllipticCurvePeriodsAndModularParametrizations §3.2).

**Consolidation.** Every open target and design in the board list was compared by object (report).
None plans the local parameter of a theta model, sampling or a Schwarz lemma for theta sections,
coins, seed heights, fields of a job, or the passage from the existence statement to every curve over
ℚ. The targets that name these objects are consumers: EllipticCurveTorsorPoints I, III, IV and V
(#42643, #42645–#42647) and ArcsAndDiscsOnAmbientAbelianVarieties I (#42717). Part II (#42588) is a
supplier; its filed §16 names Part III ids in manuscript comparisons only, which its design must
drop (C6). No merge.

## Corrections and conventions (binding on the design)

- **C1, section ids.** Keep the filed numbering, with the filed § number as the minor id:
  - Layer 1: 1.1–1.4; Layer 2: 2.5–2.9; Layer 3: 3.10–3.14; Layer 4: 4.15–4.17.
  - Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the section
    whose minor id is n, as Part I's README does.
  - Consumers already cite §§1, 1(a), 1(d), 1(e), 1(g), 2, 2(a), 2(d), 3(a), 4(a), 4(b), 8, 9(d),
    10, 11, 13(b)–(c) and 17(a) (Consumers). No filed id may move.
  - New statements take a suffixed id or an appended clause letter, so no filed letter moves: 1.1a
    (G1), 3.14(f) (G2), 4.16(c) (G3), 4.17(d) (G4).
  - Filed §18 is a closing subsection, not a `### k.n` target.
- **C2, citations of the sources.**
  - M1 is OAI26BSD, M2 is OAI26TSF, cited by printed numbers and pages (checked, report): M1 §3.2
    (p. 24), Theorem 3.7 (p. 25), §3.2.2 (p. 26), §3.2.4 (p. 28); M2 §2.2 and Definition 2.7 (p. 20),
    Definition 2.9 (p. 22). Comparison only (§18), never a route input.
  - The formal library is OAI26lib, cited by file path and declaration name, never by line. The
    filed "File.lean:a–b" ranges become declaration names (all ranges were checked to lie inside
    their files):
    - §1 EC/Parameter: `param`, `v_param`, `param_add`, `param_nsmul`, `rho_exact`, `rho_unit`,
      `rho_grid_unit`, `rho_grid`, `rho_exact_deep`, `rho_tors`;
    - §2 EC/Sampling: `avoidance`, `sample_bound`, `grid_max`, `packing`, `avoid_points`,
      `vanish_bound`, `pair_unit`, `Flat`, `Fills`, `fills_add`, `fills`;
    - §3 EC/DiskMax: `World.exists_between`, `Model.exists_between`, `rim`, `rim_neBot`, `schwarz`,
      `ell_schwarz`, `ell_lipschitz`;
    - §4 EC/Coefficient: `cauchy`, `coeff_bound`, `mon_bound`;
    - §5 EC/Relief: `relief`, `allow`, `Clear`, `TwoWay` and the `allow_*` laws, `loss_le_allow`;
    - §6 EC/Coin: `coin` and `d_exp` through `sigma_twoWay`;
    - §7 EC/Height (`height_*`, `logN_inf`, `logN_fin`, `logN_level`) and EC/SmallSeed
      (`small_seed`, `zsmul_ne_of_height`, `infinite_of_seeds`);
    - §8 EC/CoeffField: `Model.mon_ratio`, `X_mem`, `Y_mem`, `mon_mem`, `coeff_mem`;
    - §9 EC/Fix: `fixes`, `Stable`, `arithmetic`, `stable_closure`, `fixes_closure`, `fixes_finite`,
      `kill`, `radicals`;
    - §10 EC/Standard: `standard`, `Points`, `shortCurve_delta`, `nonsingular`, `curve`,
      `Curve.finite`;
    - §11 Analytic/HW/Variable: `equation`, `ns`, `point`, `bij_point`, `point_add`, `equiv`;
    - §12 XL/Reef/Pt: `Pt`, `Chord` and its laws through `derivative`;
    - §13 XL/Reef/Transport: `map` through `spreadChange_act`;
    - §14 Analytic/HW/Reduction: `good_of_iso`, `iso_lift`, `reduction_card`, `point_card_congr`,
      `point_card_bound`;
    - §15 Arithmetic.lean: `pointRank`, `localFactor` (the other names of that file are owned by
      the roadmaps of C4);
    - §16 Analytic/HW/Local: `lp`, `den`, `den_ne`, `localFactor_reg`, `Nice`;
    - §17 Analytic/HW/Model: `exists_short`, `eventually_lp`, `exists_env`.
  - The collection's class `Mist.Ultra` (a tactic file's class, "the absolute value is
    nonarchimedean") is read as Mathlib's `IsNonarchimedean` of the absolute value. The tactic files
    RankCircuits/Mist and RankCircuits/Cash are never cited.
- **C3, the libraries own these statements; cite the declaration and keep the filed statement as
  its corollary.** Each was read in the pinned libraries (report).
  - §3(a), first statement: Mathlib `NormedField.exists_lt_norm_lt` for a `DenselyNormedField`, with
    Mathlib's instance for ℂ and Tau Ceti's `PadicComplex.denselyNormedField` for ℂ_p (from Tau Ceti
    `NormedField.exists_lt_norm_lt_of_isAlgClosed`), read through the automorphism or the isomorphism
    ℂ ≅ ℂ_p of the place. The filed root-of-unity argument may stay as the Check.
  - §10: the clause "W_(a,b)(F) is a curve of type (a, b) over F" is the integral case of Part I
    3.9e (that triage's G2, curves of type (a, b) for a, b in any field and Mathlib's point group).
    If Part I's README states that clause, §10 cites it; if it states only the isomorphism, §10 states
    the clause with the filed route and Part I's route cites nothing upward. It is stated once.
  - §11: Tau Ceti `WeierstrassCurve.Affine.Point.equivVariableChange` (bijection of nonsingular
    points over any commutative ring, no ellipticity), `equivVariableChange_some` (the coordinate
    formula) and `addEquivVariableChange` (additive over a field), with Tau Ceti
    `WeierstrassCurve.Affine.variableChange_equation` (Affine/Formula/VariableChange.lean) for
    solutions of the equation.
  - §12: Mathlib's point type and formulas where they state a clause (for example
    `WeierstrassCurve.Affine.Y_eq_of_X_eq`, `Y_eq_of_Y_ne`, `slope_of_X_ne`, `slope_of_Y_ne`,
    `equation_iff_nonsingular`, `Point.neg_some`, `Point.add_some`); finiteness is Tau Ceti
    `WeierstrassCurve.Affine.finite_point`. The chord predicate and what the collection derives from
    it are stated here. The design checks each clause against Mathlib before stating it.
  - §13: (a) is Tau Ceti `WeierstrassCurve.Affine.Point.mapAlong` with `mapAlongHom`,
    `mapAlongHom_injective`, `mapAlong_id`, `mapAlong_mapAlong`, `mapAlong_surjective`; (b)–(c) are
    Tau Ceti `WeierstrassCurve.pointEquivVariableChange` with `map_pointEquivVariableChange` and
    `map_pointEquivVariableChange_symm`.
  - §14(a)–(d): Tau Ceti TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/Basic.lean, namespace
    `WeierstrassCurve`: `isMinimal_baseChange_of_isUnit_Δ_or_isUnit_c₄`,
    `isMinimal_of_exp_neg_twelve_lt_valuation_Δ`, `valuation_Δ_eq_of_isMinimal_smul`,
    `VariableChange.exists_baseChange_eq_and_smul_integralModel_eq_of_isMinimal_smul`,
    `exists_smul_reduction_eq_of_isMinimal_smul`, `hasGoodReduction_minimal_smul_iff`; point counts
    by Tau Ceti `WeierstrassCurve.variableChange_pointCount` or `addEquivVariableChange`; (d) by Tau
    Ceti `WeierstrassCurve.Affine.Point.mapAlongAddEquiv`. (e) is in neither library (searched) and
    is stated here.
  - §16 and §17(b): Mathlib `WeierstrassCurve.localPolynomial`; Tau Ceti
    `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction`,
    `localPolynomial_eq_of_not_hasGoodReduction`, `HasGoodReductionAt`,
    `hasGoodReductionAt_smul`, `hasGoodReductionAt_baseChange_of_not_dvd`, `hasse_bound`,
    `frobeniusAngle`, `map_localPolynomial_eq_mul`, `frobeniusTrace_eq_card_point`.
  - §17(a): a special case of Tau Ceti `WeierstrassCurve.exists_minimalPairModel` (EllipticCurves
    Layer 8): a minimal-pair model is short, its base change is elliptic, and the inverse of its change
    of variables gives c·E = W_ℚ. The filed route through Mathlib `exists_variableChange_isShortNF`
    may stay.
  - §9: the fixed field of the automorphisms of ℂ over a subfield is Tau Ceti
    `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` (as in Part I's C3), with
    LocalDifferentsThroughEmbeddings §1(d)–(e) as the plan's owner; (d) is Mathlib
    `Subgroup.index_ker`, `Subgroup.relIndex_mul_index`, `Subgroup.card_subgroup_dvd_card`; the
    degree in (a), once S is known to be a number field, may also be read from
    LocalDifferentsThroughEmbeddings §2(c).
- **C4, §15 is citations, not definitions.** Part III uses only three of the filed notions:
  lp_E(p), Mathlib's local polynomial of E.baseChange ℚ_p over ℤ_p (RankAndOrderOfVanishing
  Conventions, P_p(E, T); defined by Mathlib for every Weierstrass curve); the point rank
  rk(E) = Module.rank ℤ E(ℚ) (the same Conventions); and the local factor L_p(s) = lp_E(p)(p^(−s))⁻¹
  with Mathlib's 0⁻¹ = 0 (stated here). The Euler function, L-functions, completions, RB, Rad,
  elliptic RH, the arithmetic statement and completion existence are named in one pointer paragraph
  with their owners (RankAndOrderOfVanishing §§2.2, 5.1–5.3; ZerosOfEllipticLFunctions §§2.1–2.2)
  and are not restated: no section of this part uses them, and their Lean names are those owners'.
  The filed reading "for every Weierstrass curve" is needed only for lp_E and rk, which Mathlib
  already defines for every curve.
- **C5, Part I's general targets apply here.**
  - G3 of Part I (choices as data): theta data carry a Hamel projection β; every statement of this
    part holds for every β; §17(c) reads "for every β, the existence statement at β implies the
    conclusion at β" (Part I's `EnvironmentsExist β`), and the library's term is the instance at its
    own β. No definition uses `.choose` or `.some`.
  - G2 of Part I (3.9e) identifies T² with W_(a,b)(ℂ) as groups preserving x and y; G1 below uses it
    to read §1 on Mathlib's points.
- **C6, direction of supply.**
  - Suppliers (earlier in the merge order): Part I, Part II, LocalDifferentsThroughEmbeddings Part I
    (§§1–2, 10), GlobalAndLocalRegisters Part I (§1, through Part I and
    LocalDifferentsThroughEmbeddings), RankAndOrderOfVanishing (#7620) and ZerosOfEllipticLFunctions
    (#7622), and the roadmaps on main named under Suppliers. ORDER.txt lists RankAndOrderOfVanishing
    (line 61) and ZerosOfEllipticLFunctions (its last line), and none of this family; the design job
    places this part after all of them. If ZerosOfEllipticLFunctions cannot precede it, the pointer
    of C4 drops its name (no statement here depends on it).
  - No Needs line names a consumer. Part II must not cite Part III (its filed §16 does, in
    comparisons; its design drops those ids, else depcheck reports an upward citation).
  - The comparisons of Boundaries stay in Remark or Compare lines, never in Needs.
- **C7, names.** The Conventions record each homonym once and keep the symbols apart inside a
  section:
  - W, the weight W_w(d, z, x) of Part II §15, and W, W_(a,b), Weierstrass curves (§§10–17);
  - ρ_w, the disc function, and ρ, the radicand of a base (Part I §12);
  - t, the local parameter x/y; t, a level in A_w(t); t, a coordinate of a change of variables
    (u, r, s, t);
  - r, a radius; r(u, u′), the transport ratio; r, a coordinate of a change of variables; r, a rank
    and r_e;
  - s, s_w the slack; s, a finite index set (§4(a)); s, the complex variable (§16); s, a coordinate of
    a change of variables;
  - N, the full level 32d^32, N_w the quadratic function, and the conductor N of the C4 owners;
  - m, the slope m(P, Q), and m_(d,i), a monomial section;
  - d, a degree, and d = ℓ^k of a job;
  - G, the automorphisms of ℂ (§9), and the grid G_n; K, a subgroup (§9(d)), a field (§13) and an
    index set (§2(a)); A, an allowance A_w, a bound (§4), a group (§9(d)) and a curve over ℚ (§13(c));
    S, the field S_k, the space S(d, z) and a stable subfield (§9);
  - "angle": α_p of a base (Part I §14(a)), Tau Ceti's Frobenius angle θ_p(E), and the θ of "nice
    at p with angle θ";
  - "local factor": L_p(s) here, and Mathlib's `localEulerFactor`, an arithmetic function;
  - "minimal": Mathlib's minimal model over a DVR, and Tau Ceti's minimal-pair model over ℤ;
  - "place" here is LocalDifferentsThroughEmbeddings' "world";
  - the collection's names coin, relief, allowance, clear, two-way, rim, flat, fill and nice, each
    defined at first use.
- **C8, statuses, as filed.**
  - §§1–9, 12 and 16 are T1; §§10, 11, 13 and 14(a)–(d) are T1 as corollaries of C3; §14(e) is T1;
    §15 is citations and one definition (C4); §17(a)–(b) are T1; §17(c) is T1 given the existence
    statement, which stays T3 in Part I.
  - G1–G4 are T1 (routes in Final targets).
- **C9, the acceptance test (`Suggested.lean`).**
  - Headlines, each with `sorry`: 4.17(c) with the hypothesis `EnvironmentsExist β`; G1 (1.1a); one
    of 1.2(b) and 1.3(b); 1.4(a); 2.9(a) and (e); 3.14(e); 4.16(a) with G3; 4.17(b) with G4.
  - Part I's and Part II's structures come from their `Suggested` modules
    (`import TauCetiRoadmap.EllipticCurveEnvironments.Suggested`, and Part II's), as other parts on
    main import their bases; nothing of theirs is defined again. Where a headline needs a definition
    that Part II's module lacks, choose another headline rather than define it twice.
  - §§11, 13, 14(a)–(d) and 17(a) are corollaries of library declarations and are not headlines.
  - No sorry'd data, no `set_option`, imports of the Mathlib and Tau Ceti modules used rather than
    all of Mathlib; nonarchimedean places through `IsNonarchimedean`.

## Final targets

Each target is as filed (whole statement in `filed.md`, filed §), at the library declarations named
in C2.

**Layer 1 (filed §§1–4).**

- **1.1.** At a place w over a prime, for a theta model: (a) |t(P)|_w = ρ_w(P) when ρ_w(P) < 1;
  (b) |t(P) + t(Q) − t(P + Q)|_w ≤ r⁵ when ρ_w(P), ρ_w(Q) ≤ r < 1; (c) |n·t(P) − t(nP)|_w ≤ ρ_w(P)⁵;
  (d) ρ_w(nP) = |n|_w·ρ_w(P) when ρ_w(P)⁴ < |n|_w, and ρ_w(nP) = ρ_w(P) when ρ_w(P) < 1 = |n|_w;
  (e) ρ_w = 1 on G_n ∖ 0 when |n|_w = 1; (f) over p, ρ(P)⁴ < 1/p gives ρ(nP) = |n|ρ(P) for all n,
  and 1/p ≤ ρ(P)⁴ for nonzero torsion. (g) At every place, n·ρ_w(P) ≥ 1 for P ∈ G_n ∖ 0. T1. The
  key identity was checked (report).
- **1.1a (G1), the local parameter over a nonarchimedean field.** Let K be a field with a
  nonarchimedean absolute value |·|, and a, b ∈ K with |a|, |b| ≤ 1. On Mathlib's points of W_(a,b)
  over K put ρ(0) = 0, ρ(P) = max(1, |x(P)|)^(−1/2) for P ≠ 0, and t = x/y. Then (o) ρ(P + Q) ≤
  max(ρ(P), ρ(Q)) and ρ(nP) ≤ ρ(P); (a)–(e) of 1.1 hold verbatim, with |n| = |n·1_K| and "nP = 0"
  for "P ∈ G_n"; and, if K has characteristic 0 and residue characteristic p > 0, (f) holds with |p|
  in place of 1/p. Route: the filed routes of 1.1 and of the ultrametric law (Part II §7(b)) use only
  the chord identities, the curve equation and the ultrametric inequality, and hold over K word for
  word. The filed 1.1(a)–(f) are its case K = ℂ, |·| = |·|_w, through Part I 3.9e (C5); the design
  derives them from 1.1a rather than prove them twice. If Part II's design states (o) over every
  such K, 1.1a cites it. This is the metric form, with explicit constants and no formal group, of the
  filtration statements of EllipticCurves §§1.10, 4.2 and HeightsRationalPointsAndObstructions
  §§1.16, 1.18 (comparison). T1.
- **1.2.** Sampling for f ∈ S(d, z) on a metrized theta model at a place: (a) avoidance; (b) the
  sampling bound B = R·(s_w³L)^(d⁺), with the factor ρ_w([x] − [y]) at a zero y; (c) the grid case
  at a place over a prime with s_w = 1 and |n|_w = 1; (d) packing, with loss_w(n + 1); (e) flat
  sections, filled families, sums, the pair lemma, and filling for d ≥ 2 at s_w = 1. T1.
- **1.3.** (a) Values of |·|_w strictly between 0 < a < b at every place, and values of ρ_w between
  a < b ≤ 1 at a place over a prime (C3); the rim filter, proper. (b) The Schwarz lemma for f regular
  for (d, z) on {ρ_w([x]) < r} with f(0) = 0, at a place over a prime with s_w = 1. (c) The forms for
  elliptic functions on a disc, with the Lipschitz bound. T1.
- **1.4.** (a) At every place w of ℂ, for an injective exponent map p: s → ℕ, coefficients c_i and x:
  if |Σ c_i z^(p_i)|_w ≤ A on |z|_w = |x|_w then |c_i x^(p_i)|_w ≤ A. (b) Coefficient bounds
  |c_i|_w ≤ s_w^(4d+2)·A in the Weierstrass basis of S(d, 0), and |m_(d,i)|_w ≤ s_w^(2d)·W_w(d, 0, ·).
  T1. Compare lines: RestrictedPowerSeries §§1.2, 2.4; LinearFormsInLogarithms §1.4; Tau Ceti
  `FormalMultilinearSeries.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_eq` (the same averaging
  over ℂ, several variables).

**Layer 2 (filed §§5–9).**

- **2.5.** Relief, allowances A_w(t) = exp(relief_w·t), clear and two-way clear numbers, and the
  laws of A_w including loss_w(r) ≤ A_w(t) for r ≤ e^t. T1.
- **2.6.** For a job (Part I §13(c)): coin_w = A_w(k³); d ≤ e^(k²), N ≤ e^(k³), coin_w^100 ≤ A_w(k⁴);
  the bounds by coin_w of s_w, loss_w(N), loss_w(d), |N|_w, ρ_w, δ_w, the slope, ζ, x, y and ψ_z on
  the full grid G_N; hence ζ(P), ψ_z(u) and σ(z) clear or two-way clear at level k⁴. T1.
- **2.7.** The height h = |ν|² of a base: quadratic laws, invariance under Aut(ℂ) on levels,
  N_w = h at archimedean places and 0 over primes on levels; a seed point with 0 < h ≤ (3C)²; Γ is
  infinite. T1.
- **2.8.** The field of coefficients of a job: X, Y and the monomial sections take values in S on the
  full group; coefficients of a sum with values in S lie in S; the ratio law
  g(m_(d,i)(u)) = r(u, u′)^d·m_(d,i)(u′) in every theta model. T1.
- **2.9.** For G = Aut(ℂ): (a) a stable subfield whose fixer has finite index is a number field,
  Galois over ℚ, of degree that index; (b) closures of sets with g(s) ⊆ closure(s) are stable; (c)
  a finite stable set is fixed by a subgroup of finite index; (d) a multiplicative map on H into a
  group A is trivial on some K ≤ H with [G : K] dividing [G : H]·#A; (e) the radical form with
  n^(#I). Infinite indices read as 0, as in Mathlib. T1.

**Layer 3 (filed §§10–14).**

- **3.10.** For a, b ∈ ℤ and a field F: Δ(W_(a,b)) = −16(4a³ + 27b²); when (a, b) is smooth over F,
  nonsingular points are the solutions, W_(a,b)(F) is a curve of type (a, b) over F (C3, Part I 3.9e),
  and it is finite when F is. T1.
- **3.11.** Changes of variables on points: solutions to solutions, nonsingular to nonsingular, and an
  additive bijection. T1 by Tau Ceti (C3).
- **3.12.** Points and chords on a Weierstrass curve over a field: determination by coordinates,
  negation, ∂_x and ∂_y, the chord predicate, uniqueness and symmetry of slopes, the formulas for
  P + Q, the identity (x(P) − x(Q))(x(P) − x(P + Q)) = ∂_x(P) − m∂_y(P), finiteness over a finite
  field. T1 (C3).
- **3.13.** Transport of points along a field map and along changes of variables, with naturality,
  and the action on A_F(F) for A over ℚ. T1 by Tau Ceti (C3).
- **3.14.** Over a DVR R with fraction field K and residue field k: (a) good reduction of a minimal E
  with c·E = W_K, W elliptic over R; (b) with 2, 3 units, a change of variables between elliptic V_K
  and W_K comes from one over R; (c) with 2, 3 units, the minimal model of E has good reduction and as
  many points over k as W_k; (d) isomorphic fields, equal point counts; (e) over a finite field K,
  0 < #W(K) ≤ 2#K + 1 for every Weierstrass curve W. (a)–(d) T1 by Tau Ceti (C3); (e) T1.
- **3.14(f) (G2), without 2 and 3.** (b) and (c) hold for every DVR R, in every residue
  characteristic: Tau Ceti `VariableChange.exists_baseChange_eq_and_smul_integralModel_eq_of_isMinimal_smul`
  and `exists_smul_reduction_eq_of_isMinimal_smul` (V_K and W_K are minimal by
  `isMinimal_baseChange_of_isUnit_Δ_or_isUnit_c₄`), with the point counts of (c) by
  `variableChange_pointCount`. The filed (b), (c) keep the Lean's hypothesis and stay as filed. T1.

**Layer 4 (filed §§15–17).**

- **4.15.** lp_E(p), rk(E) and the local factor L_p(s), by citation and one definition (C4).
- **4.16.** For E over ℚ and a prime p, den_E(p, s) = lp_E(p)(p^(−s)): (a) if Re s ≥ 1 then
  den_E(p, s) ≠ 0 and the local factor is analytic and nonzero at s (by 3.14(e)); (b) the predicate
  "E is nice at p with angle θ". T1.
- **4.16(c) (G3), the half-plane Re s > 1/2 and the Frobenius angle.** For every Weierstrass curve E
  over ℚ and every prime p, if Re s > 1/2 then den_E(p, s) ≠ 0 and the local factor is analytic and
  nonzero at s; and at every prime of good reduction of E (Tau Ceti `HasGoodReductionAt`), E is nice
  at p with angle θ_p(E), Tau Ceti's `frobeniusAngle`. Route: at good reduction
  `map_localPolynomial_eq_mul` factors lp_E(p) over ℂ as (1 − αX)(1 − ᾱX) with |α| = √p (from
  `hasse_bound`), and |p^(−s)| < p^(−1/2); at bad reduction lp_E(p) ∈ {1 − X, 1 + X, 1}
  (`localPolynomial_eq_of_not_hasGoodReduction`) and |p^(−s)| < 1. This is the step that
  EllipticCurvePeriodsAndModularParametrizations §3.2 uses inside the route of its Euler product
  without stating it (comparison). The filed (a) stays, with its elementary route through 3.14(e).
  T1.
- **4.17.** (a) Every elliptic E over ℚ has an admissible W over ℤ (Part I §14(c)) and c over ℚ with
  c·E = W_ℚ (C3). (b) If W over ℤ has Δ(W) ≠ 0 and c·E = W_ℚ, then lp_E(p) = 1 − tr_W(p)X + pX² for
  all but finitely many primes p (tr_W of Part I §11(b)). **(c) Existence of environments
  (headline).** Assume the existence statement of Part I §14(d) (at a Hamel projection β, C5). For
  every elliptic E over ℚ and r ∈ ℕ with r ≤ rk(E) as cardinals, there is an environment e with
  r = 0 or (r = r_e and e untwisted) such that, for all but finitely many primes p, E is nice at p
  with the angle α_p of e and 2√p·cos α_p ∈ ℤ. (a), (b) T1; (c) T1 given the hypothesis.
- **4.17(d) (G4), every prime not dividing Δ(W).** In (b), the identity holds for every prime
  p ∤ Δ(W), and E has good reduction at every such p. Route: W_ℚp has unit discriminant at p, so it
  is minimal with good reduction (`isMinimal_baseChange_of_isUnit_Δ_or_isUnit_c₄`,
  `hasGoodReductionAt_baseChange_of_not_dvd`, `hasGoodReductionAt_smul`); the minimal model of E
  over ℚ_p and W_ℚp are related by a change over ℚ_p, so their reductions are related over 𝔽_p
  (`exists_smul_reduction_eq_of_isMinimal_smul`, 3.14(d) for ℤ_p/p ≅ 𝔽_p) and have equally many
  points; `localPolynomial_eq_of_hasGoodReduction` then gives a = tr_W(p). So the exceptional set of
  (c) may be taken to be 𝔅 together with the primes dividing Δ(W), for the W of (a) used in the
  route (a remark, not a new clause of (c)). T1.

**Closing subsection (filed §18).** The manuscripts' counterparts, one line each, rewritten in the
design's own words with the locators of C2.

## Suppliers

On main (each section opened and its content checked at the content checkout):

- **EllipticCurves** §1.10 (the formal group) and §4.2 (the reduction filtration), comparison for
  1.1 and G1; §4.1 (reduction predicates, independence of the minimal discriminant) for 3.14;
  Layer 3 (the Hasse bound, Tau Ceti `hasse_bound`) for G3; Layer 8 (minimal-pair models, Tau Ceti
  `exists_minimalPairModel`) for 4.17(a).
- **HeightsRationalPointsAndObstructions** §§1.16, 1.18: comparison for 1.1(e)–(f).
- **RestrictedPowerSeries** §§1.2, 2.4 and **LinearFormsInLogarithms** §1.4: comparison for 1.4(a).
- **DeligneWeightsAndPurity** §0.5, with item (vii) of GlobalAndLocalRegisters Part I §1, through
  Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` (C3), for 2.9(a).
- **HyperellipticCurves** §3.3, **EllipticCurveModularity** Layer R29.4 and
  **EllipticCurvePeriodsAndModularParametrizations** §3.2: comparison only.

Open roadmap pull requests (earlier in ORDER.txt):

- **RankAndOrderOfVanishing** (#7620): Conventions (P_p(E, T), rk(E)); §§2.2, 5.1–5.3 named in the
  pointer of C4.
- **ZerosOfEllipticLFunctions** (#7622): §§2.1–2.2 named in the pointer of C4; §1.3 (the angle at
  good primes), comparison for G3.

On the board (must precede this part):

- **EllipticCurveEnvironments** (Part I; DESIGN #43078): §§1, 5–14 (the grids, regularity, theta
  sections and their factorisation, coordinates and chords, curves of type (a, b), theta models,
  places and traces, bases, jobs, angles, matching, admissibility and the existence statement), with
  3.9e (G2) and the β-data convention (G3) of its triage.
- **EllipticCurveEnvironmentsPartII** (#42588): §§1, 3, 6, 7, 8, 11, 14, 15 by filed id.
- **LocalDifferentsThroughEmbeddings** Part I (#42586): §10 (loss_w, |n|_w), §§1(d)–(e) and 2(c)
  (fixed fields, indices).
- **GlobalAndLocalRegisters** Part I (DESIGN #42955): §1 item (vii), through the two above.

Mathlib (pinned; every name below was found): `WeierstrassCurve` with `VariableChange`,
`variableChange_Δ`, `map_variableChange`, `IsMinimal`, `exists_isMinimal`, `minimal`,
`HasGoodReduction`, `reduction`, `integralModel`, `variableChange_integral_of_u_integral`,
`exists_variableChange_isShortNF`, `localPolynomial`; `Module.le_rank_iff`;
`Complex.isPrimitiveRoot_exp`, `Complex.card_rootsOfUnity`,
`Complex.norm_le_of_forall_mem_frontier_norm_le`; `FixedPoints.finrank_eq_card`,
`IsGalois.of_fixed_field`; `Subgroup.index_ker`, `Subgroup.relIndex_mul_index`,
`Subgroup.card_subgroup_dvd_card`; `NormedField.exists_lt_norm_lt`; `IsNonarchimedean`.

Tau Ceti (pinned): the declarations named in C3, G2–G4 and 1.4.

Additions requested of other roadmaps: none. The filing asks for none, and none is needed.

## Consumers

Each cites this part by filed id (C1); census from the full issue texts (report):

- **EllipticCurveTorsorPoints** Part I (#42643): §1(e), §9(d), §10, §§10–11, §13(b)–(c), §17(a).
- **EllipticCurveTorsorPoints** Part III (#42645): §§1, 1(a), 1(d), 1(e), 1(g), 2(a), 2(d), 4(b), 8.
- **EllipticCurveTorsorPoints** Part IV (#42646): §§1, 1(a), 1(d), 1(e), 2, 2(d).
- **EllipticCurveTorsorPoints** Part V (#42647): §§1, 1(e).
- **ArcsAndDiscsOnAmbientAbelianVarieties** Part I (#42717): §3(a) (values between two bounds) and
  §4(a) (the one-variable Cauchy estimate at every place, base of its several-variable §4(a)).
- The collection's arguments on ranks, zeros and Tate–Shafarevich groups (the filing's "Why it
  matters"), through the roadmaps that restate them; RankAndOrderOfVanishing §5.3 takes Part I
  §14(d) as a hypothesis on its own and does not cite this part.

## Sources

- **OAI26BSD** (M1): OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  ℚ*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed. Read from the
  authors' repository openai/math at commit 25d68c0, paper.pdf; Apache-2.0, author-page, certified.
  Locators (C2): §3.2 (p. 24), Theorem 3.7 (p. 25), §3.2.2 (p. 26), §3.2.4 (p. 28). For §18 only.
- **OAI26TSF** (M2): OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, same edition and repository, paper.pdf; Apache-2.0, author-page, certified. Locators: §2.2
  and Definition 2.7 (p. 20), Definition 2.9 (p. 22). For §18 only.
- **OAI26lib**: the formal library, lean/OAI/NumberTheory/RankCircuits at commit 25d68c0; Apache-2.0,
  author-page, certified; keyed by EC/Parameter.lean; the 17 further files read through the service
  (scratch manifest). Cited by path and declaration (C2).
- No other work is needed: the classical comparisons come from roadmaps that carry their own
  sources. No text was missing and no references request was written.

## Risks

- **The headline is conditional.** §17(c) is only as strong as the existence statement, which is T3
  in Part I and has no route in this family. C9 states it as a theorem with that hypothesis, so the
  acceptance test claims nothing unproved.
- **Part II is not yet triaged.** Part III cites Part II by filed id (§§1, 3, 6–8, 11, 14–15). If
  Part II's design renumbers, Part III's citations must follow; Part II's filed §16 cites Part III
  ids, which its design must drop (C6).
- **Part I is not yet designed.** §10 depends on how Part I 3.9e is stated (C3), and every statement
  on the β-data convention of Part I's G3 (C5).
- **Coordination of G1 with Part II.** The ultrametric law (o) is Part II §7(b) on theta models; over
  a general nonarchimedean field it is stated once, in Part II if its design takes that generality,
  else in 1.1a.
- **ArcsAndDiscsOnAmbientAbelianVarieties I requests additions (A1), (A2)** to RestrictedPowerSeries
  §7.1 and LinearFormsInLogarithms §§0.3, 1.4, several-variable Cauchy estimates of which 1.4(a) is a
  one-variable case. If they are applied before this design, 1.4(a) keeps its uniform statement at
  every place (two consumers cite it) and its route may cite them; it must not be restated there.
- **Merge order.** This part follows ZerosOfEllipticLFunctions, now last in ORDER.txt (C6).
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. Every route of
  the filing is self-contained from Mathlib, Tau Ceti and the cited roadmaps, and the key identity
  of §1 was checked independently (report).
- **Statement hygiene.** The collection's class `Mist.Ultra` and its tactic files are not citable
  (C2); the rim is a filter on ℝ² built from ρ_w and must be stated with Mathlib's filters; the local
  factor uses Mathlib's 0⁻¹ = 0, harmless where den_E ≠ 0.
