# Triage report: TARGET-AmbientAbelianVarietiesPartIV (board issue #42680)

Verdict: **part-ii**, name AmbientAbelianVarietiesPartIV, base AmbientAbelianVarieties. The brief is
`packages/AmbientAbelianVarietiesPartIV/target.md`; this report records what I searched, what I found
and why.

## 1. What was read

- The whole filed text, `packages/AmbientAbelianVarietiesPartIV/filed.md` (§§1–8, the addition (A4),
  the sources and licence fields).
- The issue texts, as data, of every target of the family and of its neighbours:
  - AmbientAbelianVarieties I–III (#42677–#42679);
  - ArcsAndDiscsOnAmbientAbelianVarieties I–III (#42717–#42719);
  - SmallSectionsOnAmbientAbelianVarieties I–III (#42739–#42741);
  - EllipticCurveTorsorPoints II, IV, V (#42644, #42646, #42647);
  - EllipticCurveEnvironments II, III (#42588, #42589).
- The triage files on the board of LocalDifferentsThroughEmbeddings, EllipticCurveEnvironments and
  EllipticCurveTorsorPointsPartIII (for conventions and ids).
- On main:
  - AbelianSchemesAndArithmeticModuli (Layer A5, A5.1);
  - ComplexComparisonPartII (§C-1.1);
  - ReductiveGroups (§3A.5c);
  - TateShafarevichFiniteness (Conventions, Not planned here).
- The formal library OAI26lib at commit 25d68c0 (18 files, list in §4), and M2 (OAI26TSF) around
  Lemma 2.13.

No fetched or filed text contained an instruction to me; nothing suspicious to quote.

## 2. Consolidation (step 0)

I compared the target by object with every open target and design listed on the board.

| Open item | Objects | Relation |
| --- | --- | --- |
| AmbientAbelianVarieties I–III (#42677–#42679, claimed) | projective sets, ambient abelian varieties, tangent spaces, linear parameters; lines, cube law, standard; slacks, sup, chord, aff, MetricKit | suppliers. Each names Part IV only in the list of headlines ("the two torus classes hold given the class on discs (Part IV §7)"), and nowhere else (searched "Part IV §", TorusKit, DiscKit, SmoothKit in the three texts) |
| ArcsAndDiscsOnAmbientAbelianVarieties I (#42717) | power series at every world, truncated rings, scaling | consumer: its Owned-elsewhere line takes "AmbientAbelianVarietiesPartIV §1" for every definition of §1, read at every index set |
| ArcsAndDiscs II (#42718) | points over augmented algebras with a group law, dual numbers, square systems, formal arcs, the SmoothKit instance | consumer: cites §§1–4, §2(a), (c), §3(b), (d), (e), §4(b), (d), (f); its §19 "supplies the instance that AmbientAbelianVarietiesPartIV §3(e) names" |
| ArcsAndDiscs III (#42719) | sup bounds, reversion, budgets, coordinate discs, the DiscKit instance | consumer: cites §§1–4, 6–7, §2(b), §3(d), §4(b)–(d), (f), §7; its §14 "supplies the instance that §4(f) names", and it remarks that TorusKit and ArchTorusKit then hold with no open class argument |
| SmallSections I, II (#42739, #42740) | forms of high degree, Hilbert data, weighted jets | consumers: cite §§2–3, §3(b)–(d), SmoothKit field (1) |
| SmallSections III (#42741) | ramification tools | cites only Parts I–III of this family; not a consumer |
| EllipticCurveEnvironments (design #43078) | T² = (ℝ/ℤ)², grids G_n ≅ (ℤ/n)², division (its 1.1) | the case d = 2 of §5. A Compare line here, not a merge: one section in common, different theories. It is earlier (worlds, its 4.11(a), reach this part through LocalDifferentsThroughEmbeddings §10) |
| LocalDifferentsThroughEmbeddings (design #43302) | AutC, alg, number fields in ℂ, worlds, loss | supplier (its 4.10) |
| every other open target and design | none of these objects | no overlap |

So there is no real overlap: the consumers prove the two instances and use the definitions owned
here. The filer split the material where the dependencies split it. No merge.

## 3. Ownership search (step 1)

- `roadmaps grep` over main and the heads of the open pull requests (index of 2026-12-22):
  - "TorusKit|DiscKit|SmoothKit|ambient abelian|augmented (ℂ-)?algebra|infinitesimal point|formal
    arc" found only unrelated uses. AbelianSchemesAndArithmeticModuli has infinitesimal points of
    group schemes over K[ε]; FunctionFieldArithmeticPartII and DiophantineApproximationAndTranscendence
    have nothing of this kind.
  - "chordal" found only ManifoldOptimization (the sphere), BlochLandauAndSchottky (the Riemann
    sphere), EigenvalueAndSingularValueInequalities, CocliquesColouringsAndTheta and
    NoncompactQuantumSymmetry. None has a chordal distance on ℙ^N compared with a torus.
  - "projective distance|Fubini.Study distance|bi-?lipschitz|uniformi[sz]ation.*lipschitz": nothing
    on abelian varieties.
  - Density of torsion: HeightsRationalPointsAndObstructions (I, II) and NonordinaryCMSpecialValues
    use it for abelian varieties in the scheme sense, not for the collection's model.
- TateShafarevichFiniteness (main), "Not planned here": the collection's formulation on "ambient"
  complex abelian varieties "is a second model of complex projective abelian varieties beside Tau
  Ceti's". No roadmap owns it.
- Board packages index: no package under review for this family.
- Pinned libraries: Mathlib and Tau Ceti have no augmented algebras with R-points of projective sets,
  no analytic functions defined by polynomial approximation at an absolute value of ℂ, and none of
  the classes. They have general tools, cited in the brief (§5 below).

Not a duplicate.

## 4. Checks of the filed statements against the formal library

All files at commit 25d68c0, read through the sources service. Extraction line = file line + 4.
- Torus/Instance.lean (the manifest key): `SAV.Torus.baseUniform [DiscKit] : BaseUniform` is
  `uniform AV.params_nonempty (fun _ _ h => h.isClosed_range)` (OAI26lib line 64; file line 60).
  So the route needs the existence of parameters (§3(b)) and closed ranges (Part I §5(d)). The
  filed Needs of §7 lists the second and not the first; the brief adds §3(b) (C4). The two
  instances TorusKit and ArchTorusKit take DiscKit only (OAI26lib lines 67, 69).
- Torus/Transport.lean: `BaseUniform` is "∀ X, ∃ t : X ≃+ Torus X.g, t⁻¹ continuous into the Zariski
  topology ∧ ∃ C > 0, dist ≤ C·chord (.inf 1) ∧ chord ≤ C·dist". This matches filed §7(a).
- Torus/API.lean: `TorusKit` has one field, as filed. The consequences `nsmul_surjective`,
  `g_pos_iff` (Nontrivial X), `torsionEquiv`, `torsion_card`, `torsion_finite`, `dense_torsion` and
  `dense_torsion'` match §6(b). The last says that f ∈ forms d vanishing at every point of finite
  order is the zero function, through 2-power torsion; the brief writes "the zero function on X".
- Torus/Arch.lean: `ArchTorusKit` is "∃ C > 0, ∀ e, ∃ t, the two inequalities at the world .inf e",
  with `torConst` and `torus e` chosen. This matches §6(c).
- Torus/Basic.lean: `Torus g := Fin (2 * g) → AddCircle 1`, which is Mathlib's
  `UnitAddTorus (Fin (2g))`. `small_root`, `dense_torsion`, `nsmul_surjective`, `pos_iff` and
  `torsionEquiv` match §5. Every argument works for any finite index type (G3).
- Disc/Defs.lean: the structure `Disc` has exactly 24 fields. Fourteen are unconditional (pos, le,
  mat, zero, reg, eval, lip, antilip, surj, analytic, aff_bound, seriesAt, gauss, act). Ten carry
  `[X.Standard] [X.Algebraic]` (add_lip, add_antilip, add_surj, add_ne, add_peak with ultrametric w,
  add_analytic, add_seriesAt_eval, add_gauss_eval with bound loss 2, add_form_analytic,
  add_form_seriesAt_eval). `discSlack` is an epsilon-choice. `DiscKit` has three fields (local_disc,
  global_disc, arc_gauss). All match §4(a)–(d).
- Disc/Basic.lean: `ne`, `inj`, `lip_zero`, `antilip_zero`, `eval_lt`, `disc_eval`, `reg_of_lt`,
  `add_lip_zero`, `add_antilip_zero`, `chord_eq`, `chord_zero`, `add_chord_eq`, `add_chord_zero` and
  `shrink` match §4(e). I checked the filed shrinking route for surjectivity: sup t ≤ chord/r <
  r′²/r ≤ r′. It is right.
- Smooth/Arc.lean: `evalInf`, `IsArc`, `arc` (if no arc, the lift), `SmoothKit` with two fields
  (finrank of tangent = g where coord ≠ 0; existence of an arc where p is regular), `evalInf_arc` and
  `evalInf_arc_zero`. This matches §3(c)–(d).
- Smooth/ParamsLinear.lean: `SAV.AV.params_nonempty`, `reg_iff_injective`, `reg_iff_surjective`
  and `reg_iff_exists` match §3(b).
- Smooth/Discharge.lean: the instance `smoothKit` at file line 51 (OAI26lib extraction line 55), with
  no class argument, as filed.
- Inf/Aug.lean: `Aug` (res, unit), the instance on ℂ, `isUnit_iff`, `apply_eq_res`, `res_map`,
  `isUnit_map_iff` (an iff), `map_inverse` and `res_inverse`. This matches §2(a); the brief asks for
  the iff (C7).
- Inf/Basic.lean: `Inf` (base, coord, reduce, norm, vanish), `ext`, `aff`, `unit_coord`, `map` with
  its laws, `IsFraction` (P, Q homogeneous of one degree, Q(b) ≠ 0, Q·f = P on all of X), `eval`,
  `form` and `lift`. This matches §2(b)–(c).
- Inf/Arc.lean: the instance on `MvPowerSeries σ ℂ` and the constant coefficient of an arc's
  coordinate. This matches §2(a), (d).
- Analytic/Defs.lean: every definition has `{ι : Type*}`, arbitrary. The docstring says the
  definitions are intended for a finite index set. The filed §1 restricts to finite κ, and
  ArcsAndDiscs Part I reads it at every index set. Hence G2.
- Disc/Proof.lean was read only to confirm the location of the DiscKit instance and its class
  arguments (SmoothKit, MetricKit). Disc/Eval.lean holds the polynomial bounds of Part III §5.
  Torus/Uniform.lean (`uniform`) and Torus/Conj.lean (conjugate projective sets) agree with the
  filed route of §7(a)–(c).

I found no error in the filed statements. Two small corrections are in the brief: the §3(b) Needs
edge (C4), and the iff for units under augmented maps (C7).

## 5. Library search for the routes

- **Tau Ceti, chart exponential.** Topology/Algebra/Group/ChartExponential.lean and its folder:
  - `TauCeti.chartExp`, `tendsto_nsmul_chartExp`, `continuous_chartExp`, `isBigO_φ_chartExp_sub`
    and `hasStrictFDerivAt_φ_chartExp`;
  - Lattice.lean: `finiteDimensional_of_chart`, `isOpenMap_chartExp`, `range_chartExp`,
    `finiteIndex_range_chartExp`, `discreteTopology_ker_chartExp`,
    `compactSpace_quotient_ker_chartExp`, `span_ker_chartExp_eq_top`, `chartExpLattice` and
    `isZLattice_chartExpLattice`;
  - Analytic.lean (`analyticAt_φ_chartExp`) and Factorization.lean (`eq_chartExp_of_hasFDerivAt`).
  - The hypotheses: G compact commutative, φ(0) = 0, ψ∘φ = id near 0, φ continuous near 0, ψ
    continuous at 0, and ‖φ(ψp + ψq) − p − q‖ ≤ C‖p‖‖q‖ near 0. This is the filed route's steps 4–6
    (exp as an ultralimit of n·ψ(v/n), open, discrete kernel, full lattice, finite-index image) in
    general form. The filed step 3 states only o(|y|). The bilinear bound follows from the
    analyticity of addition in the chart, and the brief asks the design to state it so (C7).
- **Tau Ceti, lattice quotients.** `Module.Basis.quotientLatticeEquiv : (E ⧸ L) ≃ₜ+ UnitAddTorus ι`
  (Algebra/Module/ZLattice/Quotient.lean).
- **Tau Ceti, abelian varieties.** `TauCeti.AlgebraicGeometry.AbelianVariety K` (proper,
  geometrically integral group object) and `AbelianVariety.smooth`.
- **Mathlib.**
  - For §5: `UnitAddTorus`, `AddCircle.eq_coe_Ico`, `AddCircle.nsmul_eq_zero_iff`,
    `ZMod.toAddCircle`, `ZMod.toAddCircle_injective` and the `DivisibleBy (AddCircle p) ℤ` instance.
  - For §2: `MvPowerSeries.isUnit_iff_constantCoeff`, `IsLocalRing.of_nonunits_add` and
    `IsLocalRing.residue`.
  - For 2.7(d): `closure_closedPoints` and `AlgebraicGeometry.pointEquivClosedPoint`.
  - Mathlib has no lemma that the n-torsion of `UnitAddTorus d` is (ℤ/n)^d, and none that ℓ-power
    torsion is dense; §5 proves both from the AddCircle lemmas.
- **ReductiveGroups §3A.5c** (main) is the classical topology on X(ℂ) for X locally of finite type
  over ℂ. The points of a principal open are open in it, and a proper ℂ-scheme has compact Hausdorff
  points. **ComplexComparisonPartII §C-1.1** identifies the underlying space of the analytification
  with it.

## 6. The addition (A4) to AbelianSchemesAndArithmeticModuli A5.1

A5.1 (main, `### A5.1 Lattice uniformization`) states, for A over ℂ:
- AbelianLattice: V = T₀(A^an), Λ = ker exp with `IsZLattice ℝ Λ` of rank 2g;
- the analytic isomorphism V/Λ ≅ A^an, and the torsion and Tate-module identifications.

It states no metric comparison and nothing about conjugates. The open pull requests that change that
roadmap (#5447 pin bump, #6719 definitions, #7682 Tate module prerequisites) all keep
`### A5.1 Lattice uniformization` (at README line 2419 on #7682's head), and `roadmaps overlaps`
reports no dropped ids. The clause-by-clause search is the table in the brief:
- the homeomorphism t and the passage to the Zariski topology are stated (A5.1 with Tau Ceti
  `Module.Basis.quotientLatticeEquiv`; ReductiveGroups §3A.5c with ComplexComparisonPartII §C-1.1);
- the chordal comparison and the uniformity over conjugates are stated nowhere. Searched: "chordal",
  "bi-Lipschitz", "projective distance", "Fubini–Study distance" over every roadmap; no Mathlib or
  Tau Ceti declaration compares a chordal metric with a torus metric.

I checked the filed route of (A4):
- the immersion gives local comparability near the diagonal;
- compactness of {dist ≥ ε}, on which both distances are continuous and positive (chord > 0 off the
  diagonal because the embedding is injective), gives the global constant;
- σ(A) depends only on σ restricted to F, so there are at most [F : ℚ] conjugates, and one takes the
  largest constant.

It is right. One coordination point: AmbientAbelianVarietiesPartIII's addition (A2) puts chord_v
into HeightsRationalPointsAndObstructions §0.14a. That roadmap is later than
AbelianSchemesAndArithmeticModuli in the merge order (positions 169 and 55), so (A4) must define its
own chordal distance on ℙ^N(ℂ) and note that it agrees with that chord_v at archimedean places.

## 7. Why the general statements

- **G1 (2.7(d), 2.7(e)).** The filed headline is conditional on DiscKit. In the order of supply the
  instance of DiscKit comes later (ArcsAndDiscs III §14). So this roadmap alone would never state
  that ambient abelian varieties are tori. The general statement holds by the classical route:
  - complex uniformisation (A5.1) plus (A4), applied to the abelian variety A_X ⊆ ℙ^ι_ℂ cut out by
    I(X);
  - this needs the bridge 2.7(d), which is the converse of Part I §10(d). Part I's (A1) gives the
    forward direction, and no roadmap states the converse (searched "classical variet",
    "complete group variety", "points determine morphisms");
  - its ingredients are all in the tree or the libraries: Part I's cut condition and (A1), Mathlib's
    density of closed points, Tau Ceti's `AbelianVariety` with smoothness, and the Jacobian tangent
    space.
  - 2.7(e) also gives the consequences of §6(b) with no class argument. ArcsAndDiscs III's remark
    reaches the same statement by the Lean's route; ownership stays here, earlier in the order.
- **G2.** The Lean's §1 definitions take any index type, and ArcsAndDiscs I depends on that reading.
- **G3.** §5's arguments never use the number 2g. (ℝ/ℤ)^d with d finite is Mathlib's `UnitAddTorus d`,
  and the EllipticCurveEnvironments 1.1 comparison is its case d = 2.
- **G4.** An augmented ℂ-algebra in the sense of §2(a) is exactly a local ℂ-algebra with residue field
  ℂ. The proof is short (brief), and it puts §2 in Mathlib's language.

## 8. Sources

- `packages/AmbientAbelianVarietiesPartIV/sources.toml`, two entries, `sources check`: 0 problems.
  - OAI26lib: author-page, certified, keyed by ShaAV/Torus/Instance.lean. The other 17 files were
    fetched into a scratch manifest only, to read them.
  - OAI26TSF: author-page, certified, the family's file (same sha256 as the other manifests).
    Lemma 2.13 "An origin of small height" is at OAI26TSF line 1381, on printed p. 28 (running head
    at line 1344). The paragraph "Bounding the different of the field of definition" (lines
    1501–1514) is on printed p. 31 (running head at line 1498). It applies Cauchy's estimate on a
    uniformising polydisk at infinity and translates a formal disk at the identity over S. This is
    the manuscript's counterpart of the discs of §4 and of the compactness argument of §7, and the
    one comparison line of the closing subsection (C2).
- No book or paper is needed for the routes. No `needs-references.toml` was written: every text the
  brief cites was read legally.

## 9. Notes for other triages and designs (coordination, not edges)

- **AmbientAbelianVarieties (Part I) triage/design.** 2.7(d) is the converse of your §10(d). If you
  state it next to (A1), this part cites it.
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartIII triage.** The unconditional TorusKit and
  ArchTorusKit are owned by this part (2.7(e)). Your §14 remark is a second route and should cite
  2.7(e).
- **ArcsAndDiscsOnAmbientAbelianVarieties (Part I) triage.** §1 is stated at every index set here
  (G2), as your Owned-elsewhere line reads it.
- **EllipticCurveEnvironments design.** 1.1's grids and division are the case d = 2 of this part's
  2.5. If your 1.1 states them for (ℝ/ℤ)^d, this part can cite it instead of proving §5 (your
  roadmap is earlier).
- **Package lane for AbelianSchemesAndArithmeticModuli.** (A4) as in the brief's table, with its own
  chordal distance (§6 above).

## 10. Worker notes

- `roadmaps resolve` was not run: there is no README yet. The library names in the brief were
  checked by reading the pinned sources (namespaces confirmed: `TauCeti.*`, `Module.Basis.*`,
  `IsLocalRing.*`, `AlgebraicGeometry.pointEquivClosedPoint`, `SAV.AV.params_nonempty`,
  `SAV.AV.Params.*`, `SAV.PV.Inf.*`). No Lean command was run.
- Merge order: AbelianSchemesAndArithmeticModuli is at position 55 and ComplexComparisonPartII at 53.
  The AmbientAbelianVarieties family, LocalDifferentsThroughEmbeddings and EllipticCurveEnvironments
  are not yet placed (Risk R4).
