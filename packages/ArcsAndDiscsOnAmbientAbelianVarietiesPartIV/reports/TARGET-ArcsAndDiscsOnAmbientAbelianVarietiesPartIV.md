# Triage report: TARGET-ArcsAndDiscsOnAmbientAbelianVarietiesPartIV (board issue #45499)

## Verdict

`part-ii`, name ArcsAndDiscsOnAmbientAbelianVarietiesPartIV, base ArcsAndDiscsOnAmbientAbelianVarieties.

- **Part IV of the family.** The filing continues Parts II and III in the same direction. It
  computes with Part II's arcs, group law, conjugation, revert and velocities, and with Part III's
  bounds and DiscKit instance. Nothing in Parts I–III uses it.
- **No owner exists.** Admissible series and arcs, AdmKit, PathKit, divided increments of a formal
  chart, the formal group law of an ambient abelian variety in its parameters, and changes of probe
  are planned nowhere else. The searches below found this on main, in the open pull requests, on the
  board and in the pinned libraries.
- **Not a merge.** The open targets that share objects (TorsionGridTransferMatrices II–V) are
  consumers that take this part's statements "as taken". The family designs are suppliers.
  EllipticJetMatrixKits I and LiftedTorsionGridInterpolation II have different objects under similar
  names.

## What was searched

### The board

- **Issue bodies**, read with `gh issue view` (read-only), as data:
  - this target (#45499);
  - TorsionGridTransferMatrices I–V (#45534–#45538);
  - EllipticJetMatrixKits I–II (#45532–#45533);
  - LiftedTorsionGridInterpolation I–II (#46056–#46057);
  - TateShafarevichFinitenessPartII (#45545).
  They were searched for PathKit, AdmKit, "admissible path/series/arc", the roadmap name, "divided
  increment", "change(s) of probe" and MX/Path. Counts:
  - TGTM II: PathKit 12, roadmap name 3;
  - TGTM III: PathKit 6, roadmap name 5;
  - TGTM IV: PathKit 7, AdmKit 2, roadmap name 5;
  - TGTM V: PathKit 13, AdmKit 15, change of probe 3, and twelve other MX/Path files;
  - EJMK I: "Admissible paths" 2, only as the M2 locator of its own K-arcs;
  - EJMK II, LTGI I–II, TSF II, TGTM I: none.
- **The consumer blocks, read in full.** TGTM II "(T-c)" with (Q1)–(Q4). TGTM III "Hypotheses in the
  form used". TGTM IV "Taken from ArcsAndDiscsOnAmbientAbelianVarietiesPartIV". TGTM V "(T-a)" and
  its §5 assembly. The ids they cite are listed in the brief's C1. TGTM V restates MX/Path/{Chain,
  Key, Block, Side, Shear, Forward, Space, Rank, Translate, Compare, Overlap, WalkProof}, none of
  this part's 22 files.
- **Family triage files**, read in full or in their id and boundary sections:
  - `packages/ArcsAndDiscsOnAmbientAbelianVarieties{,PartII,PartIII}/target.md`;
  - `packages/AmbientAbelianVarieties{,PartII,PartIII,PartIV,PartV}/target.md`;
  - `packages/LocalDifferentsThroughEmbeddings/target.md`;
  - `packages/EllipticCurveEnvironments/design/README.md` (accepted design: worlds at 4.11).
  They give the id rule filed § = minor id: LDTE Layers 1–4 = 1.1–1.2, 2.3–2.4, 3.5–3.9,
  4.10–4.12; AAV I = 1.1–1.5, 2.6–2.8, 3.9–3.10; AAV II = 4.1–4.2, 5.3–5.5; AAV III = 1.1–1.5,
  2.6–2.10, 3.11; AAV IV = 1.1–1.4, 2.5–2.7 (with G2: §1 at every index set); ArcsAndDiscs I =
  1.1–1.9, 2.10–2.16, 3.17–3.18; II = 1.1–1.9, 2.10–2.12, 3.13–3.15, 4.16–4.20, 5.21; III = 1.1–1.6,
  2.7–2.14. AAV I filed §6(a) defines "algebraic" as "defined over some number field", which limits G2.
- **Every `packages/*/target.md`, `filed.md` and `README.md`** was grepped:
  - for PathKit and AdmKit: only this filing matches;
  - for "admissible series/arc/path", "divided increment" and "change(s) of probe": matches only in
    ArcsAndDiscs II's filed record (M2 Definition 24.6 as a comparison) and in unrelated packages
    (HabiroNahmSeries, LubinTateFormalModules…, LengthSpaces…, MetricPoincare…, which use
    "admissible" in other senses).
- **Part II's filed §7**, read: Tracks(p, q, a, φ, d, s) is a predicate on push-forward data. It is
  not this part's §2(f), a name clash (brief C7).
- **Requests on DiophantineApproximationAndTranscendencePartII Layer 0** in other packages: none
  (grep of all packages). So 0.6 is free for (A1).
- **Merge order** (`merge-order/ORDER.txt`, 636 lines). EllipticCurveEnvironments is at position 93,
  and DiophantineApproximationAndTranscendencePartII at 333 (on main). No other supplier of the
  family is in it.

### Roadmaps (main and the open pull requests)

`roadmaps grep`, with the mega pull requests (#2450, #2772, #3027, #4629, #5447, #6810) filtered
out:
- `bound system|bounded at every place|globally bounded|adelically bounded|bounded at all places|admissible (power )?series`.
  Hits: AssemblyMapsAndNovikovConjecture 4.4 (admissible series of words, another notion),
  HabiroNahmSeries, LubinTateFormalModulesAndQuasiCanonicalLifts (admissible series for Lubin–Tate
  modules), NoncongruenceModularForms (bounded denominators of q-expansions), and
  ShortGRH/AbelianSchemesWithThetaStructures (a sentence on elements bounded at every place). None
  is a ring of series bounded at every place in several variables.
- `formal group (law )?of (an|the) abelian (variety|scheme)|formal completion of an abelian`: one
  hit, EllipticCurveModularityPartII (a Needs remark on the formal group of an abelian variety, by
  valuations). Nothing has the formal group law of an ambient abelian variety in linear parameters.
- `multiplication by 2.*(compositional|formal) inverse|halving.*formal|divided increment|unique division of the formal`:
  one irrelevant hit (DirichletPadicLFunctions, halving a congruence).
- `FormalLieGroup`: FiniteFlatGroupsAndIntegralPadicHodgeTheory and
  LubinTateFormalModulesAndQuasiCanonicalLifts use Tau Ceti's structure. Neither has abelian
  varieties in coordinates.
- `ringHom_ext_of_mem|no continuity is assumed|determined by (the )?constants and (the )?variables|without (extra )?continuity`:
  nothing on power series rings in several variables.
- `sumAlgEquiv`: DiophantineApproximationAndTranscendence and RestrictedPowerSeries 1.3 (comparisons).
- `DiophantineApproximationAndTranscendencePartII` (citers): ZerosOfOrthogonalPolynomials,
  AsymptoticsAndPotentialTheory…, CombinatorialDiscrepancy, Equidistribution, HadamardProducts…,
  ModularFormsPartII. None cites Layer 0's last id or claims 0.6.
- `roadmaps overlaps DiophantineApproximationAndTranscendencePartII`: the only open change is the
  mega pull request #6810. No id is dropped.
- The open-pull-request index (`scratch/open-pull-requests.md`) has no roadmap of the family and no
  ArcsAndDiscs name.
- Main: DiophantineApproximationAndTranscendence{,PartII}, FormalLagrangeInversion,
  LinearFormsInLogarithms and RestrictedPowerSeries are on main. Their headings were read: DAT II
  0.1–0.5, FLI 3.1–3.3, LFL 0.3, 0.4, 1.3, 1.4, RPS 1.3, 7.1 and DAT 5.2. DAT II 0.1 and 0.3–0.5
  and DAT 5.2 were read in full.

### Pinned libraries (names checked in the source)

- **Mathlib.**
  - Exist: `MvPowerSeries.HasSubst`; `MvPowerSeries.coeff_subst`
    (RingTheory/MvPowerSeries/Substitution.lean); `MvPowerSeries.subst_comp_subst_apply`;
    `MvPowerSeries.map_subst`; `MvPowerSeries.rename` and `rename_eq_subst` (Rename.lean);
    `MvPowerSeries.killCompl` and `coeff_killCompl`; `Filter.TendstoCofinite`
    (Order/Filter/TendstoCofinite.lean); `TrivSqZeroExt.map` (Algebra/TrivSqZeroExt/Basic.lean);
    `MvPowerSeries.inv_eq_zero`; `MvPowerSeries.mul_inv_cancel`;
    `IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one`
    (RingTheory/DedekindDomain/AdicValuation/Valuation.lean).
  - Ext lemmas for MvPowerSeries: only `ext`, `pderiv.ext` and the restricted `ext`. No ring
    hom ext into a Hausdorff target without continuity.
- **Tau Ceti.**
  - Exist: `MvPowerSeries.sumAlgEquiv` and `coeff_coeff_sumAlgEquiv` (RingTheory/MvPowerSeries/Equiv.lean;
    it maps σ ⊕ τ to σ-series over τ-series, so the filing's curry is it for τ ⊔ σ after the swap);
    `PowerSeries.ringHom_ext_of_mem` (RingTheory/PowerSeries/Evaluation.lean, one variable, needs
    IsHausdorff I S);
    `MvPowerSeries.subst_sumElim_zero_X` (RingTheory/MvPowerSeries/Rename.lean, no finiteness);
    `MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X` and `subst_eq_X_of_subst_eq_X`
    (ImplicitFunction.lean); `TauCeti.FormalLieGroup` (RingTheory/FormalGroup/Lie/Basic.lean, with
    fields dimension, law, law_zero_left, law_assoc and law_comm).
  - For (A1): `TauCeti.IntegralSeries`, `TauCeti.scaledIntegralSeries`,
    `TauCeti.TangentIntegralSeries` with `.subst`, `.substInvOfIsUnit` and `.of_subst_eq_X`
    (RingTheory/PowerSeries/ScaledIntegral.lean), and
    `TauCeti.exists_pos_nat_smul_mem_scaledIntegralSeries` (RingTheory/PowerSeries/Eisenstein.lean).
  - The MvPowerSeries evaluation files (Evaluation/Basic.lean) have `eval₂_surjective` and
    continuity-based uniqueness only.
  - `existsUnique_subst_inverse_iff` (named by FLI 3.2) is not in pinned Tau Ceti: FLI 3.2 is a
    roadmap target. Hence C5's "Compare line".
  - Searched for a ring of series bounded at every place or "globally bounded" series: no match
    (`Christol.lean` is automatic sequences over finite fields).
- `roadmaps resolve` was not run on a README (no README is written at triage).

## Check of the filed statements against the formal library

The 22 restated files were fetched through the sources service at commit 25d68c0. MX/Path/Proof.lean
is under the manifest key OAI26lib; the other 21 went to a scratch manifest, same commit, same
licence class. Extraction line = file line + 4, as for every .lean extraction. Each filed
"Source:" declaration is at its filed line. Witnesses below give the extraction line.

- **§1.**
  - Analytic/Complex.lean: analyticAt_complex at line 113, differentiableAt at 117. ι is
    `[Fintype ι]`.
  - Disc/Ultra.lean: gaussAt at 25, add_gaussAt at 32. Ultrametricity is the class
    `Mist.Ultra w.v`, and add_gaussAt takes `[X.Standard] [X.Algebraic]`.
  - Inf/ActGroup.lean: push_act at 28, pair_act at 39, add_act at 60, Stable.arcAct at 67, Rat.add
    at 89.
  - Inf/ActStandard.lean: act_factor at 31, act_normer at 42, act_para at 48, Rat.normer at 61,
    Rat.para at 65.
  - Smooth/VelocityGroup.lean: dmap at 27, dirs_add at 61, velocity_add at 81, plus velocity_zsmul
    at 105, used by G1.
- **§2.**
  - MX/Path/Arc.lean: substHom at 26, subst at 31, rename at 77 (with `[TendstoCofinite f]`).
  - MX/Path/Rat.lean: coeff_subst_mem at 22, Rat.subst at 30, Rat.rename at 37.
  - MX/Path/Curry.lean: curry at 69, ext_ringHom_of_cc at 153 (targets MvPowerSeries τ S, with
    hp: constant coefficient of G(X i) is 0), extendInl at 208, curry_subst_extendInl at 217,
    subst_zero_inl at 233. The file carries a `set_option`, which the roadmap does not reproduce.
  - MX/Path/Tracks.lean: Tracks at 31, comp at 43, mulLeft at 59, subst at 64.
  - MX/Path/ArcGroup.lean: the whole file is the filed range.
- **§3.**
  - Adm.lean: Adm at 33 (σ : Type*), PV.Inf.Adm at 50.
  - Kit.lean: Adm.uniform at 37.
  - AdmKit.lean: the class at 24–40 (σ : Type, [Finite σ], [NumberField K] in every field),
    series_inv_eq at 76, ring at 90.
  - Scalar.lean: ScalarJet at 23, scalarInverse at 29, adm_inverse at 69.
  - AdmProof.lean: gauss_smaller at 29, gauss_sequence at 109, admKit at 157.
    - The filed slacks are those of the code: adm_add combines A with arch 2·A; adm_mul gives A·A;
      adm_subst gives A²·B; adm_inverse gives A²·D with D = arch 2·B; adm_revert gives arch 8·A³.
    - The claims on hypotheses hold. adm_X, adm_add, adm_mul, adm_subst and adm_revert carry no
      `[NumberField K]`. adm_C, adm_X and adm_add come before `variable [Finite σ]`.
    - adm_C and adm_inverse use the number field only through `le_alg K` (G2).
  - AdmArc.lean: eval_of_rat at 89, with the K-linear functional of the filed route
    (`Module.Projective.exists_dual_eq_one`).
- **§4.**
  - Add.lean: eval at 27, push_of_rat at 37, add at 48, admGroup at 56.
  - Inc.lean: inc at 25, defined by choice, the zero arc otherwise.
  - Axis.lean: axis at 25.
  - Center.lean: ext_center at 34, arc_center at 46 (with `[SmoothKit]`), adm_evalInf at 52,
    lin_center_add at 57.
  - §4(e)(7) is not in the Lean, as filed ("argued here").
- **§5.**
  - Kit.lean: the class PathKit at 21–35, with five fields as filed and σ : Type in nsmul_inj;
    double_inc at 57, adm_axis at 64, gauss_axis at 74.
  - Proof.lean: double at 30, half at 32, jet at 36, inject at 66, divides at 79, inc_step at 86,
    arc_adm at 94, pathKit at 115.
    - pathKit is `theorem pathKit : PathKit`. The section variables `[SmoothKit]` (line 34) and
      `[DiscKit]` (line 92) make them its instance arguments. admKit is installed by
      `attribute [local instance]` (line 90).
    - Neither is a global instance (brief C6).
  - Change.lean: Change at 23 (left: inv(var) = X, right: var(inv) = X, as filed), extVar at 61,
    tracks at 92, exists_change at 113.
- **No sorry, admit or axiom.** A grep of the 22 extractions for `sorry`, `axiom` and `admit` finds
  nothing. "Deep terms: none" holds for these files.
- **Imports.** The filed claim that Analytic/Complex, Disc/Ultra and Inf/ActStandard are imported by
  none of the other nineteen agrees with the import lines of the 22 files.

## Mathematical checks

- **§2(e), filed route.** Take F = F(0) + Σ X_i·G_i (σ finite). If Φ and Ψ agree on constants and
  variables, then Φ F − Ψ F = Σ Ψ(X_i)(Φ G_i − Ψ G_i). Induction on n then gives Φ − Ψ ∈ I^n
  everywhere, and Hausdorff gives equality.
  - The two targets are Hausdorff, checked. In S⟦τ⟧ with I = (constant coefficient 0), a product
    of n members of I has order ≥ n.
  - In (S⟦τ⟧)⟦υ⟧ with I = (constant coefficient of the constant coefficient 0), the coefficient
    at b of a product of n members is a sum of products in which at least n − |b| factors are
    coefficients at exponent 0, each of order ≥ 1. So it has order ≥ n − |b|.
  - The last clause, setting the first family to 0, needs no finiteness. Its coefficient at b is
    coeff_(0,b) F, by `subst_sumElim_zero_X` and `coeff_killCompl`. This gives brief C5.
- **(A1), filed route, checked step by step.**
  - (i) Forward, at a finite place. The sup over the open polydisc is sup_d |a_d|ρ^|d|, so
    |a_d| ≤ c^(|d|+1). At an archimedean place, Cauchy gives the same.
  - (i) Converse. At an archimedean place, Σ_d C^(|d|+1)(2C)^(−|d|) = 2^n·C, since Σ over ℕ^n of
    2^(−|d|) is 2^n. So c_v = 2^n·C_v works, the polydisc of radius 1/(2^n C) lying inside the one
    of radius 1/(2C).
  - (i) Integral form. Choose q = M = Π p^(e_p) with p^(e_p) ≥ max_(v|p) C_v. Then
    |q M^|d| a_d|_v ≤ C_v^(−|d|−1)·C_v^(|d|+1) = 1 at every finite place. The converse takes
    C_v = max(|q|_v⁻¹, |M|_v⁻¹). The integrality step cites LDTE §5(d), a board design. A roadmap on
    main cannot consume it, so Mathlib `mem_integers_of_valuation_le_one` replaces it (brief C4).
  - (ii) Inverse. Take b_v = ℓ_v·max(1, |F(0)|_v⁻¹) and G = F − F(0). Schwarz at t = 1/(c·b) gives
    |G| ≤ 1/b on radius 1/(c² b).
    - At an archimedean place 1/b ≤ |F(0)|/2, so |F| ≥ |F(0)|/2 ≥ 1/b.
    - At a finite place |F| = |F(0)| ≥ 1/b.
    - b_v = 1 for almost all v.
  - (ii) Substitution. Take t = 1/c², so |G_i| ≤ 1/c on radius 1/c³.
  - (ii) Reversion. Part III's (A1) with r = 1/c and B = c gives radius r²/(ℓ(8)B) = 1/(ℓ(8)c³), and
    ℓ(8) = ℓ_v³ = 8 at archimedean places. The bound is ℓ(2)·s ≤ 1. For a general Jacobian J, use
    f = J·(J⁻¹f), whose inverse is h(J⁻¹x).
- **The dictionary of §3(e)**, which brief C4 moves to 3.3(h). AutC acts transitively on the
  archimedean worlds and on the worlds over each p. So a slack is one value at ∞ and one at each p,
  and the dictionary holds as filed.
- **§3(f)** with D = max(A², B). Shrink at (α, β) = (A, D^(n+1)) gives radius (A²D^(n+1))⁻¹ ≥
  D^(−(n+2)) and bound D^(−(n+1)). Part III's substitution then gives the step. Checked against
  gauss_sequence.
- **§5(c).** Scalar differential 2 is lin_center_add with y = z = arc_p(0) plus evalInf_arc_zero.
  The other steps match the private lemmas of Proof.lean in order.
- **§4(e)(7).** The three laws in the filed route match the three axioms of `TauCeti.FormalLieGroup`
  (zero on the left, associativity in three blocks, commutativity). The identity on the right
  follows from commutativity.
- **G1.** In the filed route, 2 enters only as a nonzero element of K with scalar differential 2.
  For m ∈ ℤ∖{0}:
  - velocity_zsmul gives linear part m;
  - §2(b) gives (m·arc_p(0))∘a = m·(arc_p(0)∘a);
  - Adm.zsmul gives admissibility of m·arc_p(0);
  - §3(d) with c = m gives H_m;
  - §3(f) gives the slack.
  The manuscript lifts through [d] for all d (Lemma 24.5, proof, p. 539).
- **G2.** adm_C and adm_inverse use `le_alg K` only. The coefficient clauses go through
  `coeff_mem_iff_fixed`, which holds for every K ∈ Amb.
  - PathKit's (3)–(5) are not extended. DiscKit's third field needs X Algebraic, defined over
    some number field (AAV I filed §6(a)), and "defined over an algebraic K" does not give that
    without a descent argument that no supplier states.
  - Example: F = Σ_n ζ_n X^n, with ζ_n roots of unity of unbounded order, is admissible over alg
    (slack 2 at ∞, 1 elsewhere) and over no number field.
- **The filed Checks.** For F = 1 − X, inv F = Σ X^n has slack 2 at archimedean worlds and 1 at finite
  ones. The constant 1 fails: the sum is 2 at x = 1/2, inside the unit disc. For σ empty the
  admissible series are the constants of K. For g = 0 every arc with base 0 is 0. All three hold.

## The manuscript

OAI26TSF (paper.pdf at commit 25d68c0), read through the sources service.
- The page markers agree with the running heads: "539" at extraction line 26928, "540" at line 26978.
- Lemma 24.5 is at line 26935, and its proof at lines 26944–26976, both on p. 539.
- The opening of §24.3 is at line 26979, Definition 24.6 and the paragraph after it at lines
  26982–26990, and Lemma 24.7 at line 26991 with its proof from line 27007. All are on p. 540, and
  p. 541 begins at line 27028.
- The filed §6 describes these correctly in its own words:
  - the analyticity and integrality conditions of the definition;
  - the three closure remarks after it;
  - the Cauchy-estimate proof of Lemma 24.7;
  - the lift through [d] in the proof of Lemma 24.5, by shrinking by |d|_v with the formal
    logarithm and exponential at exceptional finite places, and by division in a local logarithm
    at infinity.
- The filed "l." numbers are lines of the LaTeX source and are replaced by pages (brief C2).

## Consumer census

- TorsionGridTransferMatrices II–V (#45535–#45538) cite this part by filed id (brief C1).
- TateShafarevichFiniteness (main) is the family's end goal, in prose only.
- No other open target body read, and no board package, mentions PathKit, AdmKit or this part.

## Suspicious text

None. The filed text and the issue bodies read contain no instruction addressed to the worker.

## Sources

- **OAI26lib** (author-page, certified) and **OAI26TSF** (author-page, certified) use the family's keys.
- `sources check` on `packages/ArcsAndDiscsOnAmbientAbelianVarietiesPartIV/sources.toml` reports 0 problems.
- No book or paper is cited by the filing. Every route is written from roadmaps and libraries.
- No text is missing, and no `needs-references.toml` was written.
