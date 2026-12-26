Verdict: part-ii
Name: ArcsAndDiscsOnAmbientAbelianVarietiesPartIV
Base: ArcsAndDiscsOnAmbientAbelianVarieties
Owner: none

# Arcs and discs on ambient abelian varieties, Part IV: admissible power series over a number field and their closure laws, admissible formal arcs and their group law, divided increments of the formal chart at the identity, and changes of probe

Filed as board issue #45499. The filed text (`packages/ArcsAndDiscsOnAmbientAbelianVarietiesPartIV/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C9 and the general statements G1–G2 below. The report
(`reports/TARGET-ArcsAndDiscsOnAmbientAbelianVarietiesPartIV.md`) records the searches. It also
records the check of the filed statements against the 22 restated files of the formal library, the
manuscript and the pinned libraries, and the consumer census.

The most important items:
- **The headline holds as filed.** Under SmoothKit and DiscKit, PathKit holds. Both class arguments
  are closed in the family (Part II §19, Part III §14), so PathKit holds with no hypothesis. The
  22 files contain no `sorry`, no `admit` and no axiom (checked at commit 25d68c0).
- **Four open targets cite this part by filed id.** These are TorsionGridTransferMatrices Parts II–V
  (#45535–#45538). So every filed § number and every clause label stays (C1).
- **G1.** The formal chart can be divided by every nonzero integer m, not only by 2. The route is
  the filed one, with scalar differential m. This is the formal counterpart of the manuscript's
  lift through [d] (Lemma 24.5). It becomes new clause 3.5(e). The filed division by 2^l stays as its
  case m = 2.
- **G2.** The seven closure laws of AdmKit hold over every K ∈ Amb that is algebraic over ℚ, not
  only over number fields. The Lean's proofs of fields (1) and (5) use only K ⊆ alg. This becomes
  new clause 3.3(i).
- **C4, the addition (A1).** It is requested from DiophantineApproximationAndTranscendencePartII
  as its next free Layer 0 id. It is not stated anywhere. No route here needs it: the instance of
  AdmKit is proved at worlds, as the Lean proves it. Only the dictionary clause, new 3.3(h), names
  it.

## Scope

This is Part IV of a four-part family. Parts I–III are open designs on the board.

| Part | Roadmap | Board | Subject (filed) |
| --- | --- | --- | --- |
| I | ArcsAndDiscsOnAmbientAbelianVarieties | DESIGN #43380 (target #42717) | power series in several variables at every world, truncated series rings by weight, adelic scaling |
| II | ArcsAndDiscsOnAmbientAbelianVarietiesPartII | DESIGN #43381 (target #42718) | points in augmented algebras, tangent tests, square systems, formal reversion, formal arcs, the instance of SmoothKit |
| III | ArcsAndDiscsOnAmbientAbelianVarietiesPartIII | DESIGN #43382 (target #42719) | sup bounds at every world, effective reversion, budgets, coordinate discs, the instance of DiscKit |
| IV | this roadmap | target #45499 | admissible series and arcs, divided increments, changes of probe, the instance of PathKit |

**Why `part-ii`.** The filing is Part IV of the family. It continues Parts II and III in the same
direction: it computes with their formal arcs, group law, conjugation, formal reversion, velocities
(Part II) and with their sup bounds, substitution, inverses, effective reversion and the DiscKit
instance (Part III). Nothing in Parts I–III uses it. Part I is the family's base by name, as in the
three earlier triages. Part I is not a direct supplier here; it reaches this part through Part III.

The part restates the collection's Lean development, lean/OAI/NumberTheory/ShaAV (OAI26lib), in 22
files: Analytic/Complex, Disc/Ultra, Inf/ActGroup, Inf/ActStandard, Smooth/VelocityGroup and 17 files
of MX/Path. It keeps the filed sections:

- **Layer 1, conjugation, rationality and velocities of formal arcs, with two analytic complements**
  (filed §1; id 1.1). The layer covers:
  - world-analyticity at the identity world gives complex analyticity, (a);
  - Gauss bounds for the recentred chart at an ultrametric world, (b);
  - conjugation by g ∈ AutC against push-forward, pairs and the group law of arcs, with rationality
    over K, (c);
  - conjugation and rationality of the scalar factors ν_n and π, (d);
  - additivity of directions and velocities at the identity, (e).
  The later sections use (c) and (e). Parts (a), (b) and (d) complete Parts I–III; the formal proof
  of the end goal does not import their three files (C8).
- **Layer 2, substitution, renaming and currying of series and arcs** (filed §2; id 2.2). It covers:
  - substitution ξ∘a and renaming ren_f ξ of formal arcs, and their compatibilities, (a);
  - both as group homomorphisms, (b), and their rationality, (c);
  - currying ℂ⟦σ ⊔ τ⟧ ≅ ℂ⟦σ⟧⟦τ⟧, (d);
  - ring maps out of R⟦σ⟧ (σ finite) into a ring that is Hausdorff for an ideal, with the currying
    rules, (e);
  - operators that track a relation on exponents, (f).
- **Layer 3, admissible series, admissible arcs and divided increments** (filed §§3–5; ids
  3.3–3.5). It covers:
  - admissible series over K ∈ Amb and the class AdmKit with its instance (§3);
  - the group of admissible arcs, increments, axes, centred arcs and the formal group law in the
    parameters (§4);
  - the class PathKit with its instance (headline), and changes of probe (§5).
- **The record (filed §6)** of what the manuscript M2 states, kept as a closing section.

**The part owns:**
- the predicate "admissible over K" for series in any set of variables and for arcs;
- AdmKit with its instance, the iterated-substitution bound (§3(f)) and scalar-differential inversion
  (§3(d));
- the group of admissible arcs;
- inc_p(l), axis_p(i), the formal group law Φ_p of §4(e)(7) and PathKit with its instance;
- changes of probe;
- G1, G2 and the addition (A1), which it writes into its supplier.

**Owned elsewhere and cited, never restated** (ids per C3):
- **Worlds.** EllipticCurveEnvironments 4.11(a) defines worlds. |·|_w, the finite worlds and loss_w are
  LocalDifferentsThroughEmbeddings 4.10. Amb, AutC, alg, "g fixes K", the fixed-field criterion and
  number fields are its 1.1(d) and 1.2.
- **Projective sets and ambient abelian varieties.** AmbientAbelianVarieties 1.2 (regular functions and maps), 1.3(a)
  (Segre product), 2.6(a)–(c) (act_g, stability, "defined over", rationality, Algebraic) and 2.8(b)
  (den, g(X), linear parameters).
- **Law data.** AmbientAbelianVarietiesPartII 5.4(b): Standard, ν_n and π with their conjugation rules.
- **Slacks.** AmbientAbelianVarietiesPartIII 1.1 (slacks, arch(r), majorants of algebraic numbers),
  1.2 (sup_w), 1.3 (peaks), 1.4 (aff_i), 2.6(e) (the term of MetricKit).
- **The analytic vocabulary, arcs and the two classes.** AmbientAbelianVarietiesPartIV 1.1 (disc_w,
  sums, Gauss_w, analyticity, seriesAt_w, at every index set by its G2), 1.2 (augmented algebras,
  R-points, eval, form, formal arcs), 1.3 (parameters, evalInf, arc_p, SmoothKit) and 1.4 (disc_(p,w),
  Disc, DiscKit).
- **The family's calculus.**
  - Part II 1.1, 1.4–1.6, 1.8–1.9, 2.11, 3.14, 4.16, 4.19–4.20 and 5.21. These are evaluation,
    push-forward and factors, pairs, the group of R-points, ν_n and π on arcs, conjugation and
    rationality of arcs, ℂ[ε_σ] with trunc, dirs and velocities, points determined by their
    parameters, revert, the SmoothKit instance, velocities and rationality of arc_p(x), and Taylor
    series in a translated disc.
  - Part III 1.1–1.6, 2.8 and 2.14. These are sup bounds, the Schwarz bounds, substitution,
    inverses, translation, series at a point, effective reversion and the DiscKit instance.
- **General power series.**
  - Mathlib: `MvPowerSeries.subst`, `MvPowerSeries.HasSubst`, `MvPowerSeries.rename`,
    `MvPowerSeries.killCompl`, `Filter.TendstoCofinite`, `Ring.inverse` and `TrivSqZeroExt.map`.
  - Tau Ceti `MvPowerSeries.sumAlgEquiv`, the splitting of variables.
  - Tau Ceti `MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X`, the formal inverse at
    identity linear part.
  - FormalLagrangeInversion 3.2, the inverse function theorem at an invertible Jacobian.
  - Tau Ceti `TauCeti.FormalLieGroup`, commutative formal group laws in several variables.

**Consolidation.** I compared the target by object with every open target and design on the board
(report). No merge:
- *ArcsAndDiscs I–III* are the base and the suppliers. Their filed texts and triage files plan none
  of filed §§1–5. Part II's §16 owns revert, which §3(b)(7) and §3(d) use and do not restate.
- *AmbientAbelianVarietiesPartIV* (DESIGN #43368) defines Gauss_w, arcs, arc_p, SmoothKit and DiscKit.
  It plans no admissible series, no PathKit and no increments.
- *TorsionGridTransferMatrices II–V* (#45535–#45538) consume this part. They take PathKit, AdmKit,
  inc_p, axis_p, changes of probe and the formal calculus "as taken". Part V restates other
  MX/Path files (Chain, Key, Block, Side, Shear, Forward, Space, Rank, Translate, Compare, Overlap,
  WalkProof) and none of the 22 here.
- *EllipticJetMatrixKits I* (#45532) has "K-arcs", pairs of K-based charts on an elliptic curve, with
  M2 Definition 24.6 as a comparison. That is another object. *LiftedTorsionGridInterpolation II*
  (#46057) has "lifted paths" at a test prime, also another object.
- *DiophantineApproximationAndTranscendencePartII* (main) has one-variable denominator lattices (0.1),
  Eisenstein denominators (0.4) and the normalised inverse coordinate (0.5). These are special cases
  of the addition (A1), at the finite places in one variable, and they are cited by it (C4).

**Not duplicates.** No roadmap on main or in an open pull request, and no board package, has
power series in several variables bounded at every place of a number field or at every world. None
has PathKit, AdmKit, divided increments of a formal chart, the formal group law of an ambient
abelian variety in its parameters, or changes of probe. The searches are in the report.

## Corrections and conventions (binding on the design)

- **C1, section ids.** Use the filed § number as the minor id, as the family does.
  - Layer 1 is 1.1, Layer 2 is 2.2 and Layer 3 is 3.3–3.5. The record keeps the number 6, as a
    closing section "Relation to the manuscript".
  - Clause letters and the numbered items stay as filed: §1(c)(1)–(4), §1(d)(1)–(4), §1(e)(1)–(3),
    the seven fields of §3(b), §3(g)(1)–(5), §4(e)(1)–(7) and the five fields of §5(a).
  - The Conventions say once that "§n(x)" in a consumer's text is clause (x) of the section with
    minor id n.
  - New clauses take the next free letter: 3.3(h) (the dictionary, C4), 3.3(i) (G2), 3.5(e) (G1).
  - Consumers cite these filed ids, and no id may move:
    - TorsionGridTransferMatrices II: §§1(c)(4), 2(a)–(e), 3(a), 3(g), 4(c), 4(d), 5(a), 5(a)(1),
      (4), (5), 5(b), 5(c);
    - TorsionGridTransferMatrices III: §§3(a), 5(a), 5(a)(3);
    - TorsionGridTransferMatrices IV: §§3(a)–(c), 3(g)(2), (5), 4(b)–(d), 5(a)(3)–(5), 5(b), 5(c);
    - TorsionGridTransferMatrices V: §§2(a), 2(b), 2(e), 2(f), 3(a)–(c), 3(g)(2), (4), (5),
      4(a)–(d), 4(e)(1)–(6), 5(a)(1)–(4), 5(b)–(d).
- **C2, locators.**
  - OAI26lib is cited by file path under lean/OAI/NumberTheory/ShaAV and by declaration name, never
    by line. The filed line ranges are lines of the files at commit 25d68c0; every filed
    declaration is at its filed line (report). Write declaration names unbackticked, as the family
    does. The filed ranges become:
    - 1.1: Analytic/Complex.lean (World.AnalyticAt.analyticAt_complex, World.AnalyticAt.differentiableAt);
      Disc/Ultra.lean (Disc.gaussAt, Disc.add_gaussAt); Inf/ActGroup.lean (push_act, pair_act,
      Rat.pair, zero_act, add_act, Stable.arcAct, neg_act, sub_act, nsmul_act, zsmul_act, rat_zero,
      Rat.add, Rat.neg, Rat.sub, Rat.nsmul, Rat.zsmul); Inf/ActStandard.lean (constantCoeff_normer,
      constantCoeff_para, act_factor, act_normer, act_para, Rat.normer, Rat.para);
      Smooth/VelocityGroup.lean (dmap, snd_coord_dmap, dirs_dmap_add, add_dmap, dmap_dmap, dmap_id,
      dmap_zero, dirs_add, velocity_add, velocity_lift, velocity_zero, velocity_neg, velocity_nsmul,
      velocity_zsmul).
    - 2.2: MX/Path/Arc.lean (substHom, subst, subst_coord, subst_aff, subst_subst, subst_X,
      subst_zero, rename, rename_rename, rename_eq_subst, subst_rename, rename_subst);
      MX/Path/ArcGroup.lean (subst_eval, subst_form, rename_eval, rename_form, and the zero, add,
      neg, sub, nsmul and sum rules for subst and rename); MX/Path/Rat.lean (coeff_subst_mem,
      Rat.subst, Rat.rename); MX/Path/Curry.lean (curry, coeff_coeff_curry, curry_X_inl,
      curry_X_inr, exists_sum_X, ext_ringHom_of_cc, ext_curry_ringHom_of_cc, curry_rename_inl,
      curry_rename_inr, extendInl, cc_extendInl, curry_subst_extendInl, subst_zero_inl,
      coeff_subst_zero_inl); MX/Path/Tracks.lean (Tracks, Tracks.monomial, Tracks.comp,
      Tracks.mulLeft, Tracks.subst).
    - 3.3: MX/Path/Adm.lean (Adm, PV.Inf.Adm); MX/Path/Kit.lean (Adm.uniform); MX/Path/AdmKit.lean
      (AdmKit, series_inv_eq, Adm.ring and the closure lemmas); MX/Path/Scalar.lean (ScalarJet,
      scalarInverse, ScalarJet.subst_inverse, ScalarJet.inverse_subst, ScalarJet.adm_inverse);
      MX/Path/AdmProof.lean (gauss_sequence, admKit); MX/Path/AdmArc.lean (Adm.rat, Adm.base,
      Adm.eval_of_rat, Adm.form_of_rat, adm_lift, Adm.aff, Adm.pair, Adm.subst, Adm.rename).
    - 3.4: MX/Path/Add.lean (Adm.eval, Adm.form, Adm.push_of_rat, adm_zero, Adm.add, Adm.neg,
      admGroup); MX/Path/Inc.lean (inc, inc_base, nsmul_inc_of_exists); MX/Path/Axis.lean (axis);
      MX/Path/Center.lean (cc_center, ext_center, evalInf_subst, evalInf_rename, arc_center,
      adm_evalInf, lin_center_add, lin_center_zero).
    - 3.5: MX/Path/Kit.lean (PathKit, inc_zero, double_inc, adm_axis, gauss_axis);
      MX/Path/Proof.lean (pathKit); MX/Path/Change.lean (Change, extVar, subst_symm_extVar,
      subst_subst_extVar, tracks, extVar_adm, exists_change).
  - M2 (OAI26TSF) is cited by printed number and page. The filed "l." numbers are lines of the LaTeX
    source and are not used. The pages are:
    - Lemma 24.5 with its proof: p. 539;
    - the opening of §24.3, Definition 24.6, the paragraph after it, and Lemma 24.7 with its proof:
      p. 540.
- **C3, supplier ids.** Cite each family supplier by the ids its triage gives. The family's rule is
  filed § = minor id. Where a design renumbers, follow it.

  | Supplier (state) | filed § cited | id |
  | --- | --- | --- |
  | LocalDifferentsThroughEmbeddings (DESIGN #43302) | §1(d), §2, §2(b), §6, §10 | 1.1(d), 1.2, 1.2(b), 3.6, 4.10 |
  | EllipticCurveEnvironments (design and package accepted, in the merge order) | definition of a world | 4.11(a) |
  | AmbientAbelianVarieties (DESIGN #43359) | §2, §3(a), §6, §6(a)–(c), §8(b) | 1.2, 1.3(a), 2.6, 2.6(a)–(c), 2.8(b) |
  | AmbientAbelianVarietiesPartII (DESIGN #43358) | §4(b) | 5.4(b) |
  | AmbientAbelianVarietiesPartIII (DESIGN #43370) | §1, §1(a), (b), (d), §2, §3, §4, §6(e) | 1.1, 1.1(a), (b), (d), 1.2, 1.3, 1.4, 2.6(e) |
  | AmbientAbelianVarietiesPartIV (DESIGN #43368) | §§1–4, §2(b), §2(c), §3(d), §4(b), §4(d) | 1.1–1.4, 1.2(b), 1.2(c), 1.3(d), 1.4(b), 1.4(d) |
  | ArcsAndDiscs Part II (DESIGN #43381) | §§1, 1(b)–(e), 2(b), 4, 4(a), 4(c), 5, 6, 6(a)–(b), 8, 8(a), 9, 9(b)–(d), 11, 11(b), 14(c)–(d), 16, 16(a), 16(c), 19, 20, 20(a), 20(d), 21, 21(a)–(b) | 1.1, 1.1(b)–(e), 1.2(b), 1.4, 1.4(a), 1.4(c), 1.5, 1.6, 1.6(a)–(b), 1.8, 1.8(a), 1.9, 1.9(b)–(d), 2.11, 2.11(b), 3.14(c)–(d), 4.16, 4.16(a), 4.16(c), 4.19, 4.20, 4.20(a), 4.20(d), 5.21, 5.21(a)–(b) |
  | ArcsAndDiscs Part III (DESIGN #43382) | §1(b), §2(a), §2(e), §3(e), §4(d), §5(a)–(b), §6, §6(a), §8, §14 | 1.1(b), 1.2(a), 1.2(e), 1.3(e), 1.4(d), 1.5(a)–(b), 1.6, 1.6(a), 2.8, 2.14 |

  LocalDifferentsThroughEmbeddings §5(d) is named only on the route of the filed (A1). It leaves
  that route by C4.
- **C4, the addition (A1).** Keep it as filed in content. It goes to
  DiophantineApproximationAndTranscendencePartII as a section of its own: power series over a
  number field bounded at every place, in several variables.
  - *Id.* It takes the next free id of that roadmap's Layer 0, 0.6, and not a place "after §0.4".
    An insertion would move 0.5, which is cited.
  - *Search findings* (report). No clause of (A1)(i) or (A1)(ii) is stated in the pinned libraries
    or in any roadmap. Only one-variable, finite-place, denominator-only cases are stated:
    - DiophantineApproximationAndTranscendencePartII 0.1 (the lattice at scale M and the tangent
      lattice) and 0.4–0.5;
    - Tau Ceti `TauCeti.scaledIntegralSeries` (a subring at each scale);
    - Tau Ceti `TauCeti.TangentIntegralSeries.subst` and
      `TauCeti.TangentIntegralSeries.substInvOfIsUnit` (composition and inversion);
    - Tau Ceti `TauCeti.exists_pos_nat_smul_mem_scaledIntegralSeries` (Eisenstein).
    The addition cites these as its finite-place, one-variable case and records the whole of (A1)
    as new.
  - *Route repairs.*
    - The integrality step cites Mathlib `IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one`,
      not LocalDifferentsThroughEmbeddings §5(d). That design is on the board, and a roadmap on
      main cannot consume it.
    - The archimedean coefficient bound cites LinearFormsInLogarithms 1.4 (Cauchy's inequalities at
      a constant radius, on main).
    - The finite-place sup formula and the reversion bound are the additions of Parts I and III to
      RestrictedPowerSeries 7.1 and LinearFormsInLogarithms 1.4. Cite them by layer and title until
      they are applied (Risks).
  - *Not on a Needs line here, except 3.3(h).*
    - The instance of AdmKit (3.3(e)) is proved at worlds, by the Lean's route. That route is the
      second half of the filed route of (e): Part III 1.1, 1.3(e), 1.4(d) and 2.8, the tools
      "combine" and "shrink", and the slacks arch(2)·A, A², A²·B, arch(2)·A²·B and arch(8)·A³.
      It is T1 without (A1).
    - The filed sentence "It is (A1)(ii) below, read at worlds", with the dictionary between slacks
      and bound systems, becomes new clause 3.3(h). Its statement: for K a number field and
      σ = {1, …, n}, F is admissible over K exactly when F ∈ 𝒜_n(K). It is the one statement whose
      Needs names the addition. The filed status of (e) becomes "instance, T1; (h) T1 given (A1)".
- **C5, cite, do not restate.**
  - *§2(d).* curry_(σ,τ) is Tau Ceti `MvPowerSeries.sumAlgEquiv` for τ ⊔ σ, composed with
    the exchange of summands. Mathlib `MvPowerSeries.rename` along `Equiv.sumComm` does the
    exchange. Its coefficient rule is `MvPowerSeries.coeff_coeff_sumAlgEquiv`. Define no second
    splitting. RestrictedPowerSeries 1.3 (`TauCeti.MvPowerSeries.restrictedSumEquiv`) is a
    comparison.
  - *§2(e).*
    - The one-variable case of the extension lemma is Tau Ceti `PowerSeries.ringHom_ext_of_mem`.
      The form for finitely many variables and a Hausdorff target is in neither library (searched:
      Mathlib and Tau Ceti have ext lemmas for MvPowerSeries only under continuity), so it is stated
      here, as filed.
    - The last clause, setting the first family to 0, holds for all σ and τ. It is Tau Ceti
      `MvPowerSeries.subst_sumElim_zero_X` with Mathlib `MvPowerSeries.coeff_killCompl`. State it
      without finiteness and cite them. The filed finite form follows.
  - *§3(a).* Gauss_w in infinitely many variables is AmbientAbelianVarietiesPartIV 1.1 at every index
    set (that triage's G2). The filed parenthesis "which writes it for finite index sets" is then
    void: drop it.
  - *§3(b)(7), §3(d).* revert is Part II 4.16. Its existence and two-sidedness are Tau Ceti
    `MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X` and
    `MvPowerSeries.subst_eq_X_of_subst_eq_X`. The inverse at a scalar Jacobian is the case J = c·1 of
    FormalLagrangeInversion 3.2. Write that as a Compare line, since 3.2 is a roadmap target and not
    yet a library declaration.
  - *§1(d)(1)* stays a recall of Part II 1.8(a), as filed. *§1(e)(1)* uses Mathlib
    `TrivSqZeroExt.map`. *§1(a)* uses Mathlib `AnalyticAt.differentiableAt`.
  - *§4(e)(7).* The target structure is Tau Ceti `TauCeti.FormalLieGroup ℂ` with dimension g. Its three
    axioms (law_zero_left, law_assoc, law_comm) are the laws of the filed route. Write the route
    against those axioms.
- **C6, statuses and classes.**
  - Statuses as filed: §1(a) is an instance of Mathlib; §1(b)–(e) are T1; §2 has definitions and
    T1; §3(a), (b), (d) are definitions; §3(e) is the instance, T1 (C4); the other parts of §3 are
    T1; §4(c), (d) are definitions; §4(e)(7) is T1, argued here; §5(a), (d) are definitions;
    the rest of §5 is T1; §6 is a record.
  - The Lean's admKit and pathKit are theorems whose types are the classes (AdmProof.lean,
    Proof.lean). They are not global instances: Proof.lean installs admKit as a local instance, and
    pathKit takes SmoothKit and DiscKit as section instance arguments. Say "the term of the
    class", or define "instance" once in the Conventions in this sense.
  - Class arguments are exactly as filed. Closing them: SmoothKit by Part II 4.19 (no class
    argument), and DiscKit by Part III 2.14. The latter's arguments are SmoothKit and MetricKit, and
    AmbientAbelianVarietiesPartIII 2.6(e) closes MetricKit.
  - "Ultrametric" in §1(b), Standard and Algebraic are instance arguments in the Lean and hypotheses
    in the README.
  - Universes as filed. Variable sets have any universe in §§1–2 and §3(a). The fields of AdmKit
    and PathKit quantify over the lowest universe (σ : Type, Finite σ).
- **C7, one meaning per letter.** The filing uses:
  - X for the projective set and for the variables X_i, and for the one variable of §4(d) and
    §5(d);
  - g for an automorphism in AutC and for the dimension g(X);
  - T for the chart's variables and for an operator in §2(f);
  - U for a family of variables (§4(e)(7)) and for an operator in §2(f);
  - S for a family of variables and for a ring in §2(e);
  - D for the doubling series of §5(c) and for the slack of §3(f);
  - a for a family of series and for the index of evalInf_p(y)_a.
  Fix one meaning each. Follow Part II's C7 where it has chosen (R-points ξ, η; parameters p;
  g(X) for the dimension). Give the variables of series a letter not used for a projective set.
  - *Name clash in the family.* Part II §7 defines a predicate Tracks(p, q, a, φ, d, s) on
    push-forward data. This part's §2(f) "T tracks ρ" is another notion. Give §2(f) a distinct name
    in prose and in Lean (for example "T is supported along ρ"), and keep Part II's name for Part
    II's notion.
  - Homonyms elsewhere: "admissible" in AssemblyMapsAndNovikovConjecture 4.4,
    LubinTateFormalModulesAndQuasiCanonicalLifts and HabiroNahmSeries; "path" in
    EllipticJetMatrixKits; "Change" for the structure of §5(d). Name the Lean declarations so that
    they do not collide.
- **C8, Layer 1.** Name it by its mathematics, as in Scope, not "complements". Keep (a), (b) and (d)
  here, with the filed remark that later sections do not use them. Their files are outside the import
  closure of the end goal. Moving them into Parts I–III would move filed text into other open
  designs, and the filing places them here. No consumer cites them.
- **C9, merge order.** This part comes after all of these:
  - LocalDifferentsThroughEmbeddings and EllipticCurveEnvironments;
  - AmbientAbelianVarieties Parts I–IV;
  - ArcsAndDiscs Parts I–III.
  It comes before TorsionGridTransferMatrices II–V. Of these suppliers only
  EllipticCurveEnvironments is in `merge-order/ORDER.txt` so far. DiophantineApproximationAndTranscendencePartII,
  RestrictedPowerSeries, LinearFormsInLogarithms and FormalLagrangeInversion are on main.

## General targets (binding)

**G1. Division of the formal chart by every nonzero integer** (new clause 3.5(e)).
- *Statement.* Let X be an ambient abelian variety, p parameters and m a nonzero integer. Put
  D_m = evalInf_p(m·arc_p(0)) ∈ ℂ⟦T⟧^g and H_m = sinv_m(D_m) (§3(d)). Then:
  - (1) D_m has scalar differential m at 0. H_m is its two-sided compositional inverse.
  - (2) For every finite σ, every l and all arcs y, z in σ with base 0, m^l·y = m^l·z implies
    y = z.
  - (3) The arcs z_0 = arc_p(0) and z_(l+1) = z_l∘H_m have base 0 and satisfy m^l·z_l = arc_p(0).
    So z_l is the unique arc with base 0 and m^l·z_l = arc_p(0). Call it inc_(p,m)(l). Then
    inc_(p,2)(l) = inc_p(l) (§4(c)).
  - (4) If K is a number field and X and p are defined over K, every inc_(p,m)(l) is admissible
    over K. One slack C_m gives Gauss_w(C_m(w)^(−(l+1)), coordinate i of inc_(p,m)(l), C_m(w)) for
    all l, w and i.
  (1)–(3) hold under SmoothKit, and (4) also needs DiscKit. Both are closed, so G1 holds with no
  hypothesis. In the formal group law of §4(e)(7), D_m is multiplication by m, and
  inc_(p,m)(l) = arc_p(0)∘H_m∘…∘H_m with l factors.
- *Why.* The filed statement is the case m = 2. The manuscript lifts increments through [d] for
  every d (Lemma 24.5 and its proof, p. 539). The route uses nothing of 2 except 2 ≠ 0 and 2 ∈ K.
- *Route* (T1), the filed route of §5(c) with 2 replaced by m:
  - the linear coefficients of evalInf_p(m·y) are m times those of evalInf_p(y) for base y = 0
    (§4(e)(6) with §1(e)(3) for integer multiples, Lean velocity_zsmul);
  - y ↦ y∘a commutes with integer multiples (§2(b), a group homomorphism);
  - m·arc_p(0) is admissible (§4(b), Lean Adm.zsmul), so D_m is too (§4(e)(5));
  - m ∈ K, so H_m is admissible (§3(d));
  - §3(f) with a = H_m gives the slack.
- Written here, not in the collection's Lean. The filed §5 stays as filed.

**G2. The closure laws over every algebraic field** (new clause 3.3(i)).
- *Statement.* Let K ∈ Amb with K ⊆ alg. The seven closure laws of §3(b) hold over K for every
  finite σ, with the same slacks. The consequences §3(c) and §3(d) follow as filed. Laws (2), (3),
  (4), (6) and (7) hold for every K ∈ Amb (filed in §3(e)).
- *Why.* The class AdmKit quantifies over number fields, as the Lean does. The Lean's proofs of
  fields (1) and (5) use the number field only through K ⊆ alg: the majorant of an algebraic number
  (AmbientAbelianVarietiesPartIII 1.1(d)), applied to c and to F(0)⁻¹. The coefficient clauses
  use the fixed-field criterion, which holds for every K ∈ Amb. Series admissible over alg need not
  be admissible over any number field.
- *Not extended.* PathKit's fields (3)–(5) stay over number fields. DiscKit needs X Algebraic, which
  AmbientAbelianVarieties 2.6(a) defines as "defined over some number field".
- *Route* (T1): the filed route of (e), with K ⊆ alg in place of "number field".

**Generality not taken.**
- *The base field and the coordinate model.* Projective sets over ℂ and worlds are the family's
  model. A change is a decision for the whole family.
- *Infinitely many variables in the closure laws.* §§1–2 and §3(a) hold at every index set. The
  Schwarz step ("shrink") behind multiplication, substitution, inversion and reversion uses
  finitely many variables (Part III 1.2(e)). The Lean's fields are for finite σ, and so are the
  laws here.

## Final targets

Notation per C7; ids per C1; class names as filed.

1. **The instance of PathKit** (headline, 3.5(c); OAI26lib MX/Path/Proof.lean, pathKit). Assume
   SmoothKit and DiscKit. Then PathKit holds, that is AdmKit and, for every ambient abelian variety X
   and all parameters p:
   - (1) 2^l·inc_p(l) = arc_p(0) for every l ∈ ℕ;
   - (2) for every finite σ, every l and all arcs y, z in σ with base 0, 2^l·y = 2^l·z implies y = z;
   - (3) let K be a number field with X and p defined over K, x rational over K and p regular at x;
     then arc_p(x) is admissible over K;
   - (4) under the hypotheses of (3) on X and p, every inc_p(l) is admissible over K;
   - (5) under the same hypotheses, some slack C gives Gauss_w(C(w)^(−(l+1)), coordinate i of
     inc_p(l), C(w)) for all l ∈ ℕ, all worlds w and all i.
   Moreover inc_p(l + 1) = inc_p(l)∘H, where H = sinv_2(evalInf_p(2·arc_p(0))). With Part II 4.19
   and Part III 2.14, PathKit holds with no hypothesis. T1.
2. **The instance of AdmKit** (3.3(e); MX/Path/AdmProof.lean, admKit). AdmKit holds with no class
   argument and no hypothesis. For every number field K ∈ Amb and every finite σ, the series in σ
   admissible over K contain the constants of K and the variables. They are closed under sums,
   products and Ring.inverse. They are closed under substitution of a substitutable family of
   admissible series in finitely many variables, and under revert of a unipotent family of admissible
   series. The proofs of laws (2), (3), (4), (6) and (7) need no hypothesis on K, and those of (1)–(3)
   none on σ. T1 at worlds (C4). Beside it: 3.3(h), the dictionary with 𝒜_n(K), T1 given (A1); and
   G2 (3.3(i)).
3. **Iterated substitution** (3.3(f); gauss_sequence). Let σ, ι be finite and a ∈ ℂ⟦σ⟧^σ have
   admissible members with constant coefficient 0. Let F_(0,i) be admissible and
   F_(n+1,i) = F_(n,i)(a). Then one slack D gives Gauss_w(D(w)^(−(n+1)), F_(n,i), D(w)) for all n,
   w and i. T1.
4. **Scalar-differential inversion** (3.3(d); Scalar.lean). For σ finite and f with scalar
   differential c ≠ 0 at 0, sinv_c(f) is the two-sided compositional inverse of f. Under AdmKit, for
   K a number field and c ∈ K, it is admissible when every f_i is. T1.
5. **Admissible arcs and their group** (3.3(g), 3.4(a)–(b); AdmArc.lean, Add.lean). An admissible
   arc is rational over K with K-rational base. Under AdmKit, for K a number field and σ finite:
   - eval_ξ(f) and form_(ξ,n)(f) are admissible as soon as their coefficients lie in K, with no
     bound on a presentation of f;
   - for X an ambient abelian variety defined over K, the arcs admissible over K form a subgroup of
     the group of formal arcs.
   T1.
6. **Centred arcs and the formal group law** (3.4(e); Center.lean).
   - For base y = 0, evalInf_p(y) is substitutable, and it determines y.
   - Under SmoothKit, y = arc_p(0)∘evalInf_p(y).
   - (7) Under SmoothKit, Φ_p = evalInf_p(y_S + y_U) is a commutative formal group law of dimension
     g, a `TauCeti.FormalLieGroup ℂ`. evalInf_p carries the group of arcs with base 0 in σ onto
     the g-tuples of series of constant coefficient 0, added by Φ_p.
   T1; (7) is argued here.
7. **Changes of probe** (3.5(d); Change.lean). Let (u, v) be a change of probe over K. For σ finite:
   - substituting ext_σ(u) and then ext_σ(v) is the identity;
   - F ↦ F(ext_σ u) tracks ≤ (named per C7);
   - under AdmKit, for K a number field, every F ∈ ℂ⟦X⟧ admissible over K with F(0) = 0 and nonzero
     linear coefficient is the u of a change of probe over K.
   T1.
8. **The formal calculus** (2.2(a)–(f); MX/Path/Arc, ArcGroup, Rat, Curry, Tracks). It has:
   - substitution and renaming of arcs, with their compatibilities;
   - both as group homomorphisms, with rationality;
   - currying (C5);
   - the extension lemma: for σ finite, two ring maps out of R⟦σ⟧ into a commutative ring that is
     Hausdorff for an ideal I are equal when they agree on constants and variables and send every
     variable into I; no continuity is assumed;
   - its currying consequences, and the tracking calculus.
   T1.
9. **Conjugation, rationality and velocities** (1.1(a)–(e)).
   - act_g commutes with push-forward, pairs and the group law of arcs. The arcs rational over K are
     closed under the group law.
   - ν_n and π commute with conjugation and are rational for rational arcs.
   - Velocities at the identity are additive.
   - World-analyticity at w∞ gives complex analyticity.
   - At an ultrametric world, Disc(p, w, r) bounds the recentred chart on the same radius r at every
     centre of the disc.
   (a) is an instance of Mathlib; (b)–(e) are T1.
10. **G1** (3.5(e)) and **G2** (3.3(i)), as stated above.
11. **Relation to the manuscript** (filed §6), the closing section, with C2's page locators.

## Suppliers

On the board (not on main), cited by the ids of C3:
- **LocalDifferentsThroughEmbeddings** (DESIGN #43302): Amb, AutC, alg, "g fixes K" and the
  fixed-field criterion (1.1(d)), used for every coefficient clause. Number fields in ℂ (1.2,
  1.2(b)). The places and worlds of a number field (3.6, 4.10), for the dictionary 3.3(h). Through
  it, **EllipticCurveEnvironments** 4.11(a) (worlds).
- **AmbientAbelianVarieties** (DESIGN #43359): 1.2, 1.3(a), 2.6(a)–(c), 2.8(b).
- **AmbientAbelianVarietiesPartII** (DESIGN #43358): 5.4(b), for §1(d)(3).
- **AmbientAbelianVarietiesPartIII** (DESIGN #43370): slacks with products, maxima, common upper
  bounds, arch(r) and majorants of algebraic numbers (1.1). Also sup_w, peaks and aff_i (1.2–1.4) and
  the term of MetricKit (2.6(e)).
- **AmbientAbelianVarietiesPartIV** (DESIGN #43368): 1.1 (Gauss_w at every index set, seriesAt_w,
  analyticity), 1.2 (R-points, aff, eval, form, formal arcs, the unit criterion), 1.3 (parameters,
  evalInf, arc_p, SmoothKit) and 1.4 (disc_(p,w), Disc, DiscKit).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartII** (DESIGN #43381): the ids of C3. The heaviest uses
  are the group of R-points (1.6), conjugation and rationality (1.9), velocities (2.11), points
  determined by their parameters (3.14(c)–(d)), revert (4.16), the SmoothKit instance (4.19) and
  rationality of arc_p(x) (4.20(d)).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartIII** (DESIGN #43382): sup bounds (1.1(b)), the Schwarz
  bounds (1.2(a), (e)), substitution (1.3(e)), inverses (1.4(d)), translation (1.5(a)–(b)), series at
  a point (1.6), effective reversion (2.8) and the DiscKit instance (2.14).

On main:
- **DiophantineApproximationAndTranscendencePartII** 0.1, 0.4 and 0.5: the one-variable
  denominator statements cited in the addition. It is also the home of the addition (A1), as 0.6
  (C4).
- **FormalLagrangeInversion** 3.2: comparison for §3(d) (C5).
- **LinearFormsInLogarithms** 1.3 and 1.4, and **RestrictedPowerSeries** 1.3 and 7.1: cited in the
  route of (A1). RestrictedPowerSeries 1.3 is also a comparison for §2(d).
- **DiophantineApproximationAndTranscendence** 5.2: G-functions, the comparison of (A1) (Σ x^k/k is a
  G-function and is not in 𝒜_1(ℚ)).

Mathlib (pinned): `MvPowerSeries.subst`, `MvPowerSeries.HasSubst`,
`MvPowerSeries.hasSubst_of_constantCoeff_zero`, `MvPowerSeries.coeff_subst`,
`MvPowerSeries.subst_comp_subst_apply`, `MvPowerSeries.map_subst`, `MvPowerSeries.rename`,
`MvPowerSeries.rename_eq_subst`, `MvPowerSeries.killCompl`, `MvPowerSeries.coeff_killCompl`,
`Filter.TendstoCofinite`, `Ring.inverse`, `MvPowerSeries.inv_eq_zero`, `TrivSqZeroExt.map`,
`AnalyticAt.differentiableAt`, `Equiv.sumComm`,
`IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one` (for (A1)).

Tau Ceti (pinned): `MvPowerSeries.sumAlgEquiv`, `MvPowerSeries.coeff_coeff_sumAlgEquiv`,
`PowerSeries.ringHom_ext_of_mem`, `MvPowerSeries.subst_sumElim_zero_X`,
`MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X`, `MvPowerSeries.subst_eq_X_of_subst_eq_X`,
`TauCeti.FormalLieGroup`. For (A1): `TauCeti.scaledIntegralSeries`, `TauCeti.TangentIntegralSeries`,
`TauCeti.TangentIntegralSeries.subst`, `TauCeti.TangentIntegralSeries.substInvOfIsUnit`,
`TauCeti.exists_pos_nat_smul_mem_scaledIntegralSeries`.

**Additions requested: one, (A1), to DiophantineApproximationAndTranscendencePartII 0.6.** The statement
is as filed: 𝒜_n(K), bound systems, (i) the coefficient characterisation with its integral form, and
(ii) the closure laws, including the compositional inverse at an invertible Jacobian. Searched and
cited as above (C4); nothing of it is stated anywhere. The route carries C4's repairs. If the
supplier does not take it, drop 3.3(h); nothing else here waits on it.

## Consumers

These cite this part by filed id. I read their issue texts (data), and the ids are in C1:
- **TorsionGridTransferMatrices II** (#45535): the increments, axes, admissibility, renaming and
  currying, and the facts (Q1)–(Q4) from §5(a)(1), (4), (5), §5(b), §3(a) and §3(g).
- **TorsionGridTransferMatrices III** (#45536): §5(a)(3) at x = 0 through PathKit, and admissibility.
- **TorsionGridTransferMatrices IV** (#45537): admissible series and arcs, the group of admissible
  arcs, increments and axes under PathKit.
- **TorsionGridTransferMatrices V** (#45538): the whole formal calculus, AdmKit, PathKit, changes of
  probe, and the instance (§5(c)) in its assembly of the nine kits.
- **TateShafarevichFiniteness** (main): the family's end goal. It cites no id of this part, so it is a
  consumer in prose only.

No other open target or board package mentions PathKit, AdmKit or this part (census in the report).

## Sources

| key | work | locators | where | status |
|---|---|---|---|---|
| OAI26lib | OpenAI, formal library accompanying the OpenAI Math Release preprints, openai/math at commit 25d68c0, lean/OAI/NumberTheory/ShaAV | the 22 files of C2, by file and declaration | the authors' repository (author-page) | certified |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | Lemma 24.5 and its proof (p. 539); §24.3, Definition 24.6 and the paragraph after it, Lemma 24.7 and its proof (p. 540) | the authors' repository (author-page) | certified |

Both are recorded in `packages/ArcsAndDiscsOnAmbientAbelianVarietiesPartIV/sources.toml` under the
family's keys. All 22 restated files and the manuscript were read through the sources service at
commit 25d68c0. The filing cites no book or paper; every route of §§1–5, G1 and G2 is written from
the suppliers, Mathlib and Tau Ceti. Nothing is missing, and no references request was written.

## Risks

- **A long supplier chain outside the merge order.** The chain is LocalDifferentsThroughEmbeddings,
  EllipticCurveEnvironments, AmbientAbelianVarieties I–IV and ArcsAndDiscs I–III. All but
  EllipticCurveEnvironments are board design jobs not yet done. The ids of C3 assume the family's rule. If a design renumbers, the
  Needs lines follow its table. The heaviest dependence is on Part II and on
  AmbientAbelianVarietiesPartIV 1.2–1.4, whose definitions the statements here are about.
- **The three earlier triages describe a three-part family.** Their Scope tables predate this
  target. Nothing in them is cited here, and they need no change for this part to be designed.
- **(A1) is real work in a supplier, after three other pending additions.** Its route uses the
  additions of Parts I and III to RestrictedPowerSeries 7.1 and LinearFormsInLogarithms 1.4. C4
  keeps (A1) off every Needs line except 3.3(h), so the headline does not wait on it.
- **The acceptance test.** The headline speaks of other roadmaps' carriers: ambient abelian varieties,
  parameters, arcs, worlds, slacks, Gauss_w, SmoothKit and DiscKit. `Suggested.lean` can sign 3.5(c)
  only if those acceptance files declare the carriers and come earlier. Otherwise it signs in
  library terms only, with no sorry'd data:
  - the extension lemma of §2(e) and the currying rules;
  - the tracking calculus of §2(f);
  - scalar-differential inversion (§3(d), formal part);
  - the change-of-probe identities of §5(d).
  It then states the headline in the README with its route.
- **Notation.** The collisions of C7 run through every layer of the filed text. A design that keeps
  them will state §§2–5 ambiguously.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. Every route of
  the filing, G1 and G2 is written from the suppliers, Mathlib and Tau Ceti. So the risk is confined
  to the faithfulness of the restatement.
- **No missing foundations.** The mathematics is formal power series over ℂ and the family's
  bounds at worlds. Nothing needed lies far above the pinned libraries.
