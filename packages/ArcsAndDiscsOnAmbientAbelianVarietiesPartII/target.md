Verdict: part-ii
Name: ArcsAndDiscsOnAmbientAbelianVarietiesPartII
Base: ArcsAndDiscsOnAmbientAbelianVarieties
Owner: none

# Arcs and discs on ambient abelian varieties, Part II: points with values in augmented algebras, tangent tests by dual numbers, square systems, formal arcs and the instance of the class on smooth points

Filed as board issue #42718. The design reads the whole filed text in
`packages/ArcsAndDiscsOnAmbientAbelianVarietiesPartII/filed.md`. This brief records the verdict
and binds the design to the conventions C1–C8 and the general targets G1–G2 below. The most
important:
- **C1.** Three open targets cite this part by filed id (§§1, 2(b), 2(d), 2(e), 10(a), 11(a)–(b),
  13, 13(b), 14(c)–(d), 15(c), 16(a)–(c), 19, 20(a)–(d)). Keep the filed numbers as minor ids.
- **C3.** Do not restate what a supplier or the libraries already state: the conjugation rules of
  filed §9(b) are AmbientAbelianVarieties §6(c); the derivation eulerPD_i of §10(c) is Mathlib's
  `MvPowerSeries.pderiv`; existence, uniqueness and two-sidedness of the formal inverse in §16(c) are
  in Tau Ceti.
- **C7.** The filing gives p two meanings (an R-point in §§4–8, parameters in §§13–21) and A two
  meanings (the law data A_(i,j) in §8, the numbers A_(i,a) of a system in §§13–19). Fix both.
- **G1.** Tangent dimension is invariant under regular isomorphisms of projective sets. The filed
  §12(a)–(b) is the case of a translation. New §12(d).
- **G2.** The filed (A1)(ii), uniqueness of solutions in an ideal inside the Jacobson radical, is
  stated here in its general form as new §14(e), with §14(b) its case. Only (A1)(i) stays an
  addition requested from FormalLagrangeInversion, and no route here uses it.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | ArcsAndDiscsOnAmbientAbelianVarieties | target #42717, claimed; no triage file yet |
| II | this roadmap | target #42718 |
| III | ArcsAndDiscsOnAmbientAbelianVarietiesPartIII | target #42719, available |

**Why `part-ii`.** The filing is Part II of a three-part roadmap. Part I holds power series at
every world and rings truncated by weight; Part II holds points with values in augmented algebras,
tangent tests, square systems and the instance of the class on smooth points; Part III holds sup
bounds, effective reversion and coordinate discs with the instance of the class on discs. Part III
consumes both earlier parts (it cites this part's §§1–2, 13–16, 19–20). This part uses no file
of Part I, and Part I uses nothing of it. So Parts I and II are independent upstream siblings, and
the family has one direction of supply: I, II → III. Part I is the base by the family's naming, as
in the other families of this collection (EllipticCurveTorsorPointsPartIV and the triage of
LocalDifferentsThroughEmbeddings). The verdict is not merge-into: no open target or design plans
this calculus (below), and the filer split the family where the dependencies split it.

**Not a duplicate, no merge.** I compared the target object by object with every open target and
design on the board, with main and the open roadmap pull requests, and with pinned Mathlib and
Tau Ceti. The report has the detail.
- *AmbientAbelianVarietiesPartIV* (#42680, claimed) defines what this part computes with: augmented
  algebras, R-points, eval_ξ, form_(ξ,d), formal arcs (its §2), parameters, evalInf_p, formal arcs
  at x for p, arc_p(x) and the class SmoothKit (its §3). It says that the instance of SmoothKit is
  proved in the collection's Lean and that its proof is not given there (its §3(e)). This part gives
  that proof (§19) with the calculus beneath it, and defines none of AmbientAbelianVarietiesPartIV's
  objects again. Complementary, not overlapping.
- *AmbientAbelianVarieties* Parts I–III (#42677–#42679) own projective sets, regularity,
  presentations, Segre products, conjugation, tangent spaces T(x, i) and linear parameters (Part I
  §§1–3, 6, 8), law data and standard varieties (Part II §4), sup_w, peaks and aff_i (Part III
  §§2–4). Only §9(b)'s first two clauses repeat one of them (C3).
- *ArcsAndDiscsOnAmbientAbelianVarieties* Parts I and III are siblings (scope above). Part III
  states effective reversion at a world from this part's §16 and does not restate §16.
- *SmallSectionsOnAmbientAbelianVarieties* Parts I–II (#42739, #42740) cite this part as a
  supplier (Consumers). They are consumers.
- *FunctorOfPoints* (main) owns functors of points, closed subfunctors (3.2), tangent spaces by
  dual numbers (5.1) and projective space with its local points (7.3). This part works in the
  collection's normalised coordinates on a projective set over ℂ; filed §3(b) is the dictionary
  between the two. *JetSchemesAndArcSpaces* (main) owns jet and arc schemes in one variable; the
  formal arcs here are ℂ⟦σ⟧-points in any set of variables, in coordinates. Neither is a second owner.
- *FormalLagrangeInversion* (main) owns the formal inverse function theorem (3.2) and the implicit
  function theorem in one dependent variable (3.3). This part's §16 is the unipotent case of 3.2
  with the Picard iterates, which Part III needs (C3).
- No roadmap on main or in an open pull request, and no board package, mentions augmented
  algebras in this sense, infinitesimal points of a projective set, SmoothKit, square systems with
  identity Jacobian, residual equations or the collection's ShaAV Inf/ and Smooth/ files.

## Scope

**What this part owns.** Five layers. Throughout, X, Y, Z are projective sets over ℂ
(AmbientAbelianVarieties, Notation) and R, S are augmented ℂ-algebras (AmbientAbelianVarietiesPartIV
§2(a)).

1. *Infinitesimal points* (filed §§1–9):
   - fractions and evaluation, with the rules for eval and form_d (§1);
   - germs, affine charts, points determined by a chart, construction from affine data (§2);
   - the classical reading of infinitesimal points, with the dictionary to functors of points (§3);
   - push-forward along regular maps and the scalar factor of a presentation (§4);
   - pairs, products and (X × Y)(R) = X(R) × Y(R) (§5);
   - the group law on X(R) for an ambient abelian variety (§6);
   - the predicate Tracks and its calculus (§7);
   - the scalar factors ν_n and π of the law data on R-points, with their identities (§8);
   - conjugation and rationality of formal arcs (§9).
2. *Tangent tests* (filed §§10–12):
   - differentials of polynomials, the tangent test by generators and in a chart, partial
     derivatives of power series (§10);
   - dual numbers in a set of variables, directions, velocities, families of tangent vectors and
     the test of independence (§11);
   - constancy of the tangent dimension on an ambient abelian variety (§12, with G1).
3. *Square systems* (filed §§13–15):
   - systems with identity Jacobian at a point where the parameters are regular, and their
     existence (§13);
   - divided differences, uniqueness over every augmented algebra, residual polynomials, and points
     determined by their parameters (§14, with G2);
   - one system defined over every field of definition at once (§15).
4. *The instance of the class on smooth points* (filed §§16–20):
   - unipotent families, the Picard iterates and the formal inverse revert(f) (§16);
   - residual equations and the vector fields D_a of a system (§17);
   - solutions of a system kill the residual equations and give formal arcs (§18);
   - the instance of SmoothKit (§19, headline);
   - consequences for formal arcs: velocities, regularity, conjugation, rationality (§20).
5. *Taylor series in translated discs* (filed §21).
6. *Relation to the manuscript* (filed §22), a closing subsection.

**Boundaries.**
- *AmbientAbelianVarieties I–IV* own every object listed under "Owned elsewhere" in the filing.
  This part defines push_φ, factor, the pair p ⊗ q, fst, snd, the group law of X(R), Tracks, ν_n and
  π on R-points, act_g on formal arcs, dP(z)v, ℂ[ε_σ], dirs, dirsAff, velocity, velocityAff,
  shift_c, systems and rows, residual polynomials, Unipotent, revert, J, D_a and solutions; it
  defines nothing those parts define.
- *LocalDifferentsThroughEmbeddings* owns Amb, AutC, "g fixes K" and the fixed-field criterion
  (its 1.1(d), filed §1(d); Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`), and
  absolute values at worlds with loss_w (its 4.10, filed §10). The definition of a world is
  EllipticCurveEnvironments 4.11(a).
- *Not here.* The proof of the instance of DiscKit (AmbientAbelianVarietiesPartIV §4(f); the
  collection's Disc/Proof.lean) and everything at a world beyond §21: Part III. Scheme-theoretic
  smoothness of abelian varieties and completed local rings at smooth points: comparisons only
  (GroupSchemesOverABase 4.5, LogicAndDefinabilityInNumberTheoryPartII 0.5).

## Conventions and corrections (binding on the design)

**C1. Ids.** Keep the filed numbering, with the filed § number as the minor id, as the family does:
- Layer 1: 1.1–1.9; Layer 2: 2.10–2.12; Layer 3: 3.13–3.15; Layer 4: 4.16–4.20; Layer 5: 5.21
  ("Taylor series in translated discs"; the filing's layer list stops at §20, and §21 needs its own
  layer, named by its mathematics).
- Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the section
  whose minor id is n.
- Consumers cite: ArcsAndDiscsOnAmbientAbelianVarietiesPartIII §§1, 2(b), 2(d), 2(e), 13, 13(b),
  14(c), 14(d), 15(c), 16, 16(a)–(c), 19, 20(a), 20(c); SmallSectionsOnAmbientAbelianVarieties
  §§1(e), 10(a), 11(a)–(b), 19, 20(b); SmallSectionsOnAmbientAbelianVarietiesPartII §§1–2, 1(e),
  10(a), 14(d), 19, 20(d). No filed id may move.
- New clauses take the next free letter: §12(d) (G1), §14(e) (G2).
- Filed §22 is a closing subsection, "Relation to the manuscript", not a `### k.n` target.
- The suppliers of the AmbientAbelianVarieties family have no triage yet. Cite them by their filed
  ids; if their triages renumber, follow the tables those triages give.

**C2. Locators.**
- The manuscript is OAI26TSF (the family's key). Cite it by printed number and printed page (the
  triage checked that printed pages equal page positions). The filed "l.N" are lines of the LaTeX
  source and are replaced:
  - "the opening of §2" (l.785–793): §2, the paragraph before Definition 2.2 (p. 17);
  - the proof of Lemma 2.13 (l.1442–1463): Lemma 2.13 (p. 28); the cited steps of its proof
    (translation of a formal disc at the identity, lifting by smoothness, the divided-difference
    matrix, parameters distinguishing lifts) are on p. 31;
  - Definition 2.15 (p. 34);
  - §24.3, Definition 24.6 and the paragraph after it (p. 540);
  - Theorem 24.12 (p. 543), the unique lift in its proof (p. 544); Lemma 24.14 and its proof
    (p. 545); Definition 25.3 (pp. 546–547, clause (ii) on p. 547).
- The formal library is OAI26lib (the family's key; files under lean/OAI/NumberTheory/ShaAV, read at
  commit 25d68c0). Cite it by file and declaration name, never by line. The filed "File.lean:a–b"
  ranges become (paths relative to ShaAV):
  - §1: Inf/Fraction.lean `regAt_iff_exists_fraction`, `mul_eval_eq`, `eval_eq`,
    `eval_of_not_regAt`, `res_eval`, `unit_eval`, `map_eval`, `lift_eval`, `eval_add`, `eval_mul`,
    `eval_polynomial_ratio`, `form_ev`, `eval_ratio`, `formLinear`, `form_mul`, `form_pow`, `form_var`.
  - §2: Inf/Eval.lean `aeval_homogeneous_smul`, `eval_eq_zero`, `eval_congr`, `eval_poly`, `res_aff`,
    `eval_aff`, `eval_poly_aff`, `aeval_aff`, `form_ratio`, `form_congr`, `form_local`,
    `coord_via_aff`, `ext_aff`, `exists_inf_aff`.
  - §4: Inf/Push.lean `push`, `push_eval`, `push_aff`, `push_push`, `push_id`, `push_const`,
    `push_congr`, `map_push`, `lift_push`, `factor`, `res_factor`, `form_pull`, `form_presents`.
  - §5: Inf/Pair.lean `vanish_sum`, `transfer`, `pair`, `pair_map`, `pair_lift`, `prod_coord_mul`;
    Inf/Product.lean `fst`, `snd`, `pair_fst`, `pair_snd`, `fst_pair_snd`, `ext_prod`, `push_pair`.
  - §6: Inf/Group.lean, the commutative group instance on R-points with `add_eq`, `neg_eq`,
    `SAV.AV.infBase`, `SAV.AV.infLift`, `SAV.AV.infMap`, `push_add`, `push_neg`, `push_nsmul`,
    `push_zsmul`, `lift_add_eval`, `add_lift_eval`, `add_eval`.
  - §7: Inf/Tracks.lean `Tracks` and its lemmas `eq`, `form`, `pull`, `id`, `const`, `comp`, `pair`,
    `prod`; `pair_eval_fst`, `pair_eval_snd`, `form_prod`.
  - §8: Inf/Standard.lean `normer` (ν_n), `para` (π), `sub_eq`, `unit_normer`, `unit_para`,
    `tracks_normer`, `tracks_para`, `form_normer`, `form_para`, `normer_zero`, `normer_mul`,
    `para_zero_right`, `para_zero_left`, `para_self`, `para_zsmul`.
  - §9: Inf/Action.lean `Rat`, `act`, `act_spec`, `act_base`, `lift_act`, `coeff_mem_iff_fixed`,
    `rat_lift`, `rat_iff`, `Rat.aff`; Inf/ActEval.lean `transferFraction`, `act_eval`, `act_form`,
    `Rat.eval`, `Rat.form`.
  - §10: Smooth/DPol.lean `dPol_vanish_of_mem_span`, `mem_tangent_of_generators`; Smooth/Affine.lean
    `mem_tangent_aff`; Smooth/PDeriv.lean `euler`, `eulerPDeriv`, `coeff_eulerPDeriv`.
  - §11: Smooth/MultiDual.lean `MultiDual`, `trunc`; Smooth/Velocity.lean `dirs`, `velocity`,
    `dirs_map_trunc`; Smooth/DirsAff.lean `dirsAff`, `ext_dirsAff`, `exists_dirsAff`, `testDir`,
    `linearIndependent_dirsAff_iff`, `linearIndependent_dirs_iff`.
  - §12: Smooth/Dimension.lean `linearIndependent_dirs_translate`, `finrank_tangent_le`,
    `tangent_dimension`.
  - §13: Smooth/System.lean `shiftPol`, `System`, `linPol`, `Row`, `row_separates`, `nonempty_system`.
  - §14: Smooth/SystemUniq.lean `exists_divided_row`, `implicit_unique`; Smooth/SystemInf.lean
    `Residual`, `regAt_eval`, `System.eqn_inf`, `ext_inf`, `IsArc.eq_arc`.
  - §15: Smooth/SystemArith.lean `exists_stable_affine`, `exists_stable_row`, `exists_defined_system`,
    `system`, `system_defined`.
  - §16: MX/Path/Formal.lean `Unipotent`, `revertIter`, `revert`, `coeff_revertIter`,
    `subst_revert_left`, `subst_revert_right`, `revert_revert`, `revert_unique`, `map_revert`.
  - §17: Smooth/Residual.lean `Residual.dPol_eq_zero`, `J`, `reg_of_det`, `exists_tangentLift`, `D`,
    `residual_D`, `A_injective`.
  - §18: Smooth/ImplicitResidual.lean `derivation_aeval_poly`, `family_eq_zero`, `Solution`,
    `vanish`, `exists_arc`.
  - §19: Smooth/Discharge.lean, the instance `SAV.smoothKit`.
  - §20: Smooth/VelocityArc.lean `velocityAff`, `IsArc.reg`, `exists_regular_arc`; Smooth/Arith.lean
    `IsArc.act`, `Stable.act_arc`, `Defined.rat_arc`, `Defined.rat_arc_zero`.
  - §21: Disc/Add.lean `add_aff`, `add_seriesAt`, `add_gauss`, `add_form_seriesAt`.
- The filed "Source:" lines for §3 name Inf/Aug.lean and Inf/Basic.lean: these define
  AmbientAbelianVarietiesPartIV §2's objects. Say "context" there, as filed.

**C3. Cite, do not restate.**
- *§9(b).* "lead(act_g x) = lead x" and "P(act_g x) = g(P^(g⁻¹)(x))" are AmbientAbelianVarieties
  §6(c) (lead(act_g x) = lead(x); (P(coord x))^g = P^g(g∘coord x)). Cite them; §9(b) states only what
  is new (act_g of formal arcs and of lifts, aff, inv on series).
- *§1(b).* AmbientAbelianVarieties §2(a) defines regularity by a form g with g(x) ≠ 0 and g·f a
  form. §1(b) is its reformulation by homogeneous polynomials; state it as that equivalence.
- *§10(c).* eulerPD_i is Mathlib's `MvPowerSeries.pderiv` (`MvPowerSeries.coeff_pderiv` has the same
  coefficient formula). Use `pderiv`, define no second partial derivative, and keep the filed
  identities as properties of `pderiv`. The weighted Euler derivation euler_w is in neither library
  (searched); keep it only if a statement needs it (in the Lean it only builds eulerPD_i).
- *§16(c).* For f with zero constant terms and identity linear part over a commutative ring, Tau Ceti
  has: exactly one family g with zero constant terms and f_i(g) = q_i for every right side q with
  zero constant terms (`MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X`), and that such a
  right inverse is two-sided (`MvPowerSeries.subst_eq_X_of_subst_eq_X`). Unipotence is their
  hypothesis 2 ≤ order(f_i − X_i). Cite them for "f_i(revert f) = X_i", "two-sided" and "every g with
  f_i(g) = X_i equals revert(f)". New here: the Picard iterates, their stabilisation, revert∘revert,
  and compatibility with ring maps. Part III uses the iterates (its effective reversion), so they
  stay.
- *§19 route.* The substitution step is Tau Ceti's first theorem above for the right side
  Σ_a A_(i,a)T_a; cite it beside the filed route through revert.

**C4. Statuses and classes.**
- All filed statuses are T1, except §3(a) and §22 (records). Keep "proved in the collection's Lean
  development" on §§12, 19. The triage read all 28 files at commit 25d68c0: none contains `sorry`,
  `admit` or an axiom. The filed "Deep terms: none" refers to these 28 files; their imports (Inf/Aug,
  Inf/Basic, Inf/Arc, Smooth/Tangent, Smooth/Basic, Smooth/Arc, Smooth/ParamsLinear, the PV/ and AV/
  files) are AmbientAbelianVarieties' and were not read here.
- Standard and Algebraic are instance arguments of the Lean (`[X.Standard]`, `[X.Algebraic]` in
  Inf/Standard.lean and Disc/Add.lean); Disc(p, w, r) is an explicit hypothesis of §21. Say so, as
  filed. §20(b)–(d) take `[SmoothKit]`; §19 closes it.
- The instance §19 has no argument (Discharge.lean: `instance smoothKit : SmoothKit`). Its first
  field is §12(c), its second the route of §19.

**C5. One direction of supply.**
- AmbientAbelianVarietiesPartIV §3(e) names the instance that §19 proves. That sentence is prose
  there: no Needs line of AmbientAbelianVarietiesPartIV may name this part. (The triage read
  AmbientAbelianVarieties I–IV: none mentions this family.)
- Nothing here uses Part I; no Needs line names it. Part III's citations of §§2, 13–16, 19–20 make
  this part its supplier.
- The filed (A1)(i) appears on the Needs line of §19, but the route of §19 does not use it. Remove
  it from that Needs line and keep the sentence "also follows from (A1)(i)" as a remark (C8, Suppliers).

**C6. Needs lines.** Run a mechanical scan of every section against its route. Found:
- §2, §4, §10(b), §13, §14, §17 use aff_i (AmbientAbelianVarietiesPartIII §4) without naming it;
  §21 also uses peaks (AmbientAbelianVarietiesPartIII §3).
- §12 uses den and g (AmbientAbelianVarieties §8(b)); add it.
- §13(c) uses Mathlib `Submodule.span_eq_top_of_ne_zero` (in the route, not on the Needs line).
- §16 needs the Tau Ceti declarations of C3.
- §18(c) uses the unit criterion (AmbientAbelianVarietiesPartIV §2(a)).
- §14 lists "(A1)": after G2 it reads §14(e).
- §§3, 12, 15, 19 name comparison roadmaps (FunctorOfPoints, GroupSchemesOverABase,
  ArithmeticGaloisRepresentations 7.7, LogicAndDefinabilityInNumberTheoryPartII 0.5): comparisons
  go in a Remark, not on a Needs line. §3(b)'s route does use FunctorOfPoints 3.2 and 7.3, which stay.
- Each layer's Dependencies paragraph must agree with its Needs lines.

**C7. One meaning per letter.** The filing's Notation makes ξ, p, q R-points, and AmbientAbelianVarietiesPartIV,
which owns parameters, calls them p. Fix:
- R-points: ξ, η, ζ (with bases b, b′, …); parameters: p, as in AmbientAbelianVarietiesPartIV. Rewrite
  §§4–8 and 11–12 accordingly (the pair becomes ξ ⊗ η).
- A: the law data A_(i,j) of AmbientAbelianVarietiesPartII §4(b) (in §8) against the numbers A_(i,a)
  of a system (§§13–19). Give the system's matrix another letter (or write A^S), and keep A_(i,j) for
  the law data.
- g: the dimension g(X) against an automorphism g ∈ AutC (§§9, 15, 20). Use σ or τ for
  automorphisms where both occur, or write g(X) for the dimension; σ is already the set of variables,
  so pick a letter free in the family.
- T: the variables T_a against the tangent space T(x, i): write tangent(x, i), as
  AmbientAbelianVarietiesPartIV does.
- Smaller: d (degree, and dP); L_j (divided differences, §14(a)) against L_p; r_n (iterates, §16)
  against the radius r (§21); w (a weight, §10(c)) against a world w; S (a system, §§13–19) against
  the algebra S.
- Dictionary line: ν_n and π are the Lean's `normer` and `para`.

**C8. Small corrections.**
- §3(b): state the dictionary as a theorem (Final target 6), natural in R: the R-points of X (the
  Lean's) correspond to the R-points of the closed subfunctor of FunctorOfPoints 7.3's projective
  space cut out by the homogeneous elements of I(X), for every local ℂ-algebra R with residue field
  ℂ. Add the converse that makes the hypothesis match: a ℂ-algebra R is augmented (in
  AmbientAbelianVarietiesPartIV §2(a)'s sense) exactly when it is local with residue map R → ℂ;
  the filed §3(a) says one direction.
- §12: G1 supplies the general form; keep (a)–(c) as filed.
- §14(b): it is the case of §14(e) (G2) with R = ℂ, A = R, I = ker res and J = 1. Keep it as
  filed, with route "(e)".
- §15(a): the triage checked the filed route (minimal support, the combination with
  t = (val y)_i/((val y)_i − (val x)_i) vanishes at i). The two "Known" items stay as prose.
- §19's "Classical counterpart" and §12's are comparisons: write them as Remarks.

## General targets (binding)

**G1. Tangent dimension is invariant under regular isomorphisms** (new §12(d)).
- *Statement.* Let φ : X → Y and ψ : Y → X be regular maps of projective sets with ψ∘φ = id and
  φ∘ψ = id. For x ∈ X, i with x_i ≠ 0 and j with φ(x)_j ≠ 0: dim tangent(x, i) =
  dim tangent(φ(x), j). In particular (φ = id) dim tangent(x, i) does not depend on the chart i with
  x_i ≠ 0.
- The filed §12(b) is the case Y = X, φ translation by y − x, ψ translation by x − y; it stays as
  filed, with route "(d)", and §12(c) follows as filed.
- *Why.* Invariance under isomorphism is the general fact; the route of §12 uses nothing of the
  group law except that translations are regular isomorphisms.
- *Route* (T1). Let k = dim tangent(x, i), and ξ the ℂ[ε_k]-point with base x whose dirsAff_i are a
  basis (§11(c)). For c ∈ ℂ^k, test_c commutes with push-forward (§4(b): push commutes with algebra
  maps). If test_c(push_φ ξ) = test_0(push_φ ξ), apply push_ψ: push_ψ∘push_φ = push_(ψ∘φ) = push_id
  (§4(b), push depends only on the map), so test_c(ξ) = test_0(ξ) and c = 0 (§11(d)). So the
  dirsAff_j of push_φ ξ are k independent vectors of tangent(φ(x), j) (§11(b), (d)). Symmetry with ψ
  gives equality.
- Written here, not in the collection's Lean.

**G2. Uniqueness in an ideal inside the Jacobson radical** (new §14(e); the filed (A1)(ii)).
- *Statement.* Let R be a commutative ring, A a commutative R-algebra, I an ideal of A contained in
  its Jacobson radical, m ∈ ℕ and F = (F_1, …, F_m) ∈ R[y_1, …, y_m]^m such that the image in A/I of
  the matrix J = (∂F_i/∂y_j(0)) is invertible. If v, w ∈ I^m and F(v) = F(w), then v = w. With it,
  the divided differences of §14(a) in the same generality: for P ∈ R[y] and v, w ∈ I^m there are
  L_j ∈ A with L_j ≡ ∂_jP(0) modulo I and P(v) − P(w) = Σ_j L_j(v_j − w_j).
- *Why here.* The filing asks FormalLagrangeInversion 3.3 to take it. It is not a statement about
  formal power series, its only uses are §14 here and, through §14(d), the consumers, and its route
  (§14(a)) is written here. So it is this roadmap's general form of §14(b), which stays as filed.
- *Searched.* Tau Ceti `TauCeti.Algebra.FormallyUnramified.ext_of_quotient_eq` gives the abstract
  form (algebra maps out of an essentially finite type, formally unramified algebra that agree modulo
  an ideal inside the Jacobson radical are equal); applying it needs the formal unramifiedness of
  R[y][δ⁻¹] over R[z] (z_i ↦ F_i, δ = det(∂F_i/∂y_j)), which the triage did not find stated. Cite it
  as a second route in a Remark.
- *Route* (T1): the filed route of (A1)(ii): divided differences by induction on P; det L ≡ det J
  modulo I is a unit modulo I, hence a unit; L(v − w) = 0.

**Generality not taken.**
- *The base field.* §§1–7, 10–11, 13–14 and 16 hold over any field, §18(b) over any ℚ-algebra. The
  projective sets, regularity and R-points are AmbientAbelianVarieties' objects over ℂ. A change of
  base field is a decision for the whole family, not for this part.
- *Parameters beyond linear ones.* SmoothKit and arc_p are AmbientAbelianVarietiesPartIV's, for
  linear parameters. A formal arc for every regular system of parameters at a smooth point is the
  classical statement (LogicAndDefinabilityInNumberTheoryPartII 0.5); it stays a comparison.
- *The multivariable implicit function theorem* (the filed (A1)(i)): an addition requested from
  FormalLagrangeInversion 3.3 (Suppliers). No route here uses it.

## Final targets

Notation fixed by C7: R-points ξ, η; parameters p; tangent(x, i); the system's matrix A^S.

1. **The instance of the class on smooth points** (filed §19; 4.19, headline). The class SmoothKit
   (AmbientAbelianVarietiesPartIV §3(d)) holds, by a term with no class argument and no hypothesis:
   (1) for every ambient abelian variety X, x ∈ X and i with x_i ≠ 0, dim tangent(x, i) = g(X);
   (2) for all parameters p of X and x ∈ X with p regular at x there is a ℂ⟦T_1, …, T_g⟧-point ξ with
   base x and evalInf_p(ξ) = eval_p(x) + T. (OAI26lib Smooth/Discharge.lean `SAV.smoothKit`.) T1.
2. **Uniqueness of formal arcs** (filed §14(d); 3.14). If p is regular at x, two R-points with
   base x and equal evalInf_p are equal; a formal arc at x for p equals arc_p(x). T1.
3. **Uniqueness for square systems** (filed §14(b) as filed; G2's §14(e) in general).
4. **Constant tangent dimension** (filed §12(c); 2.12): x_i ≠ 0 implies dim tangent(x, i) = g(X), for
   every ambient abelian variety; and G1's §12(d).
5. **The group of infinitesimal points** (filed §6(a)–(b); 1.6): for X an ambient abelian variety
   and R augmented, X(R) with 0 = lift 0, −ξ = push along negation and ξ + η = push of ξ ⊗ η along
   addition is a commutative group, and base, lift and the maps along R → S are homomorphisms.
6. **Products and the dictionary** (filed §5(c), §3(b); 1.5, 1.3): (X × Y)(R) = X(R) × Y(R) through
   ⊗, fst and snd; and, for every local ℂ-algebra R with residue field ℂ, the R-points of X correspond,
   naturally in R, to the R-points of the closed subfunctor of projective space cut out by I(X)
   (FunctorOfPoints 3.2, 7.3), with C8's converse on augmentations.
7. **One system for every field of definition** (filed §15(c); 3.15): if p is regular at x, some
   system S for (p, x) is defined over every F ∈ Amb over which X and p are defined and x is rational.
8. **Formal reversion** (filed §16(c); 4.16), with the Picard iterates (§16(b)) and C3's citations.
9. **Solutions give formal arcs** (filed §18(c)–(d); 4.18): a solution of a system kills every
   residual polynomial and gives a formal arc at x for p.
10. **Consequences with SmoothKit** (filed §20(b)–(d); 4.20): independent velocities of arc_p(x) and
    of its translates; act_g(arc_p(x)) = arc_p(act_g x) for X, p stable under g; arc_p(x) rational
    over K when X, p are defined over K and x is rational over K.
11. **The scalar factors on R-points** (filed §8(b)–(d); 1.8): under Standard, ν_n(ξ) and π(ξ, η) are
    units, Tracks holds for [n] and for (x, y) ↦ (x + y, x − y), and the law-data identities of (d)
    hold on R-points.
12. **Taylor series in a translated disc** (filed §21; 5.21), under Standard, Algebraic and
    Disc(p, w, r), for x with a peak at i at w.
13. **Relation to the manuscript** (filed §22), the closing subsection, with C2's page locators.

## Suppliers

On the board (not yet on main), cited by filed id (C1):
- **AmbientAbelianVarieties** (target #42677, submitted): Notation and conventions; §1 (forms,
  I(X), topology); §2(a)–(b) (regularity, regular maps, presentations); §3(a) (Segre product);
  §6(a)–(d) (ambient abelian varieties, act_g, stability, fields of definition, rationality; regular
  maps into X form a group); §8 (tangent(x, i), den, g, linear parameters).
- **AmbientAbelianVarietiesPartII** (target #42678, submitted): §4(b) (standard varieties, law data
  ν_n, π, M_(n,i), A_(i,j)), §4(c) (the term standard).
- **AmbientAbelianVarietiesPartIII** (target #42679, claimed): Notation (loss2), §2 (sup_w), §3
  (peaks), §4 (aff_i).
- **AmbientAbelianVarietiesPartIV** (target #42680, claimed): §1 (seriesAt_w, Gauss_w), §2
  (augmented algebras with the unit criterion, R-points, lift, eval, form, formal arcs), §3
  (parameters, regularity and its tangent criterion §3(b), evalInf_p, formal arcs at x, arc_p,
  SmoothKit), §4 (disc_(p,w), Disc(p, w, r), DiscKit).
- **LocalDifferentsThroughEmbeddings** (DESIGN #43302): Notation (Amb, AutC, "g fixes K"); 1.1(d)
  (filed §1(d)); 4.10 (filed §10: |·|_w, loss_w). Through it, EllipticCurveEnvironments 4.11(a)
  (worlds).

On main:
- **FunctorOfPoints** 3.2 (closed subfunctors) and 7.3 (projective space, its local points as
  unimodular vectors up to units, charts), on the route of §3(b); 5.1 as a comparison for §11.
- **FormalLagrangeInversion** 3.1–3.2 (Jacobian at 0, inverse function theorem), comparison for §16.
- **GroupSchemesOverABase** 4.5, **LogicAndDefinabilityInNumberTheoryPartII** 0.5,
  **ArithmeticGaloisRepresentations** 7.7 (Galois descent of subspaces), and
  **ReducibilityIdealsAndUltrafilterPatching** 4.8 (a graded formal implicit function theorem; on main
  under RiemannHypothesisForDirichletLFunctions/): comparisons only.

Mathlib (pinned): `MvPowerSeries.pderiv`, `MvPowerSeries.coeff_pderiv`, `MvPowerSeries.subst`,
`MvPowerSeries.HasSubst`, `MvPowerSeries.hasSubst_of_constantCoeff_zero`,
`MvPowerSeries.subst_comp_subst_apply`, `TrivSqZeroExt`, `DualNumber`,
`Submodule.span_eq_top_of_ne_zero`, `Matrix.adjugate_mul`, `Module.Free.chooseBasis`.

Tau Ceti (pinned): `MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X`,
`MvPowerSeries.subst_eq_X_of_subst_eq_X`,
`MvPowerSeries.existsUnique_subst_sumElim_X_eq_zero_of_killCompl_eq_X`,
`MvPowerSeries.pderiv_subst` (chain rule for substitution, for §18(c)),
`TauCeti.Algebra.FormallyUnramified.ext_of_quotient_eq`, `LinearMap.exists_basis_forall_apply_eq`,
`TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`.

**Additions requested: one, (A1)(i) to FormalLagrangeInversion 3.3, on no route here.**
- *Statement* (filed (A1)(i)): over a commutative ring R, for F ∈ R⟦x, y⟧^m with F(0, 0) = 0 and
  J = (∂F_i/∂y_j(0, 0)) invertible, exactly one f ∈ R⟦x⟧^m with f(0) = 0 and F(x, f(x)) = 0; f
  commutes with ring maps; its coefficients lie in the subring generated by those of F and det J⁻¹.
- *Already stated, to cite in the addition's text:* FormalLagrangeInversion 3.3 (one dependent
  variable, `existsUnique_subst_eq_zero`); 3.2 (the inverse function theorem for any invertible J(0),
  `existsUnique_subst_inverse_iff`), from which (i) follows through G(x, y) = (x, F(x, y)); Tau Ceti
  `MvPowerSeries.existsUnique_subst_sumElim_X_eq_zero_of_killCompl_eq_X` (the case F(0, y) = y exactly,
  which is stronger than J = 1) and `MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X`, from
  which the filed reduction (the family (x, J⁻¹F − ℓ(x)) with right side (x, −ℓ(x))) gives (i); the
  triage checked that reduction.
- *Not stated anywhere searched:* (i) for general invertible J with several dependent variables, and
  its two coefficient clauses. The whole of (i) is the addition.
- *Fallback.* If FormalLagrangeInversion does not take it, drop the remark from §19. Nothing here
  waits on it.
- (A1)(ii) is not requested: it is G2 here.

## Consumers

Every consumer below cites this part by filed id (C1). I read their issue texts (data):
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartIII** (#42719): §§1, 2(b), 2(d), 2(e), 13, 13(b), 14(c),
  14(d), 15(c), 16, 16(a)–(c), 19, 20(a), 20(c) (effective reversion, discs, the instance of DiscKit).
- **SmallSectionsOnAmbientAbelianVarieties** (#42739): §§1(e), 10(a), 11(a)–(b), 19, 20(b).
- **SmallSectionsOnAmbientAbelianVarietiesPartII** (#42740): §§1–2, 1(e), 10(a), 14(d), 19, 20(d)
  (detection of forms by formal arcs).
- **TateShafarevichFiniteness** (main), the end goal named by the filing. Its "Not planned here"
  excludes the collection's formulation on ambient complex abelian varieties and the manuscript's
  objects; it cites none of this part's ids, so it is a consumer of the family only in prose.
- AmbientAbelianVarietiesPartIV §3(e) names the instance §19 proves, in prose (C5).

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, file paper.pdf in the authors'
  repository openai/math at commit 25d68c0; Apache-2.0; machine-written and not refereed. Licence
  class author-page (the publisher's own repository), certified, same key and file as the rest of the
  family. Locators: C2. Used only by §22.
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/ShaAV, at commit
  25d68c0; Apache-2.0; consulted as text, not built. Author-page, certified; the manifest entry is
  keyed by Smooth/Discharge.lean, and the triage read all 28 restated files through the sources
  service. Cited by file and declaration name (C2).
- **Roadmaps of the tree** (on main): FormalLagrangeInversion, FunctorOfPoints, GroupSchemesOverABase,
  LogicAndDefinabilityInNumberTheoryPartII, ArithmeticGaloisRepresentations,
  ReducibilityIdealsAndUltrafilterPatching, TateShafarevichFiniteness. These carry their own sources.
- No book or paper is cited: every route of §§1–21, G1 and G2 is written from the suppliers, Mathlib and
  Tau Ceti. Nothing is missing; `needs-references.toml` is not written.

## Risks

- **Suppliers not on main.** AmbientAbelianVarieties I–IV are targets without a triage file, and
  LocalDifferentsThroughEmbeddings is a design. This part comes after all five. If their triages
  renumber, §§1–21's Needs lines follow their tables (C1). The heaviest dependence is on
  AmbientAbelianVarietiesPartIV §§2–3, whose definitions (eval by a chosen fraction, arc_p by choice)
  this part's statements are about.
- **Ordering inside the family.** Part II does not need Part I. The merge order may place it before
  Part I; Part III needs both.
- **§3(b) rests on FunctorOfPoints 7.3 and 3.2**, roadmap targets not yet in Tau Ceti
  (`projectiveSpace_local_equiv` was not found in the pinned library). Final target 6's dictionary is
  T1 on those targets; the rest of the roadmap does not use §3(b).
- **A second model.** TateShafarevichFiniteness ("Not planned here") calls the collection's ambient
  abelian varieties a second model of complex projective abelian varieties beside Tau Ceti's. That is
  a question for the whole AmbientAbelianVarieties family, whose bridge to abelian varieties over a
  field is AmbientAbelianVarieties §§9–10; this part inherits the answer. Its own bridge is §3(b), to
  functors of points (Final target 6), which a design must not drop.
- **Notation.** The collisions of C7 are in the filed text of every layer; a design that keeps them
  will state §§8 and 13–20 ambiguously.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. That its proofs
  close rests on the repository. Every route of the filing and of G1–G2 is written from the suppliers,
  Mathlib and Tau Ceti, so the risk is confined to the faithfulness of the restatement.
- **No missing foundations.** The calculus is elementary commutative algebra over ℂ; nothing needed
  lies far above the pinned libraries.
