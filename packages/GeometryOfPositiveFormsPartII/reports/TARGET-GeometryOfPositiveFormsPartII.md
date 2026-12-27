# Triage report: TARGET-GeometryOfPositiveFormsPartII (#45758)

**Verdict: `part-ii`**
- Name: GeometryOfPositiveFormsPartII.
- Base: GeometryOfPositiveForms.

The target continues the roadmap that its Part I opens. Part I is the board design #47315, and
its triage already named this target as its Part II. Part II takes Part I's conventions, (N1),
§3(c) and §6, and plans nothing that Part I plans. Two conditions rule out a merge:

- no open target or design plans the same objects;
- no roadmap or library owns them.

The four headline statements are not in either library or in any roadmap.

## 1. Consolidation (step 0)

I read the whole filed text and Part I's triage (`packages/GeometryOfPositiveForms/target.md`).
I fetched the full issue bodies of 37 open targets that share vocabulary, read-only with
`gh issue view`:

- CalibrationOfShiftedHeight I and II;
- PointInsertionForFlags I–VI;
- PresentationsOfRampStates I–III;
- FrobeniusShearsOnGrids I–VI;
- SmoothedRampStates I–VI;
- HeightBoundedTensorPrices I–IV;
- GaugeChangeByExchange I–III;
- SimultaneousTranslatedFlags I–VI;
- InterpolationByReferenceFlagsPartIII.

I compared them by object. I also read the board designs' target files where they exist:
MinimalCostLifts, QuadraticDistanceLattices, GlobalAndLocalRegistersPartII and
GlobalAndLocalRegistersPartIV.

| Candidate | What it plans | Relation |
|---|---|---|
| DESIGN-GeometryOfPositiveForms (#47315) | Part I: the cone, near-standard points, §5(c), frames | Base (supplier). Its triage chose not to merge and named this Part II. |
| CalibrationOfShiftedHeight (#46787) | Arenas with an allowance; standard parts of pseudodistances | **Consumer.** It cites GPF II §§1(a)–(d), the Remark of §1, 2(a), 2(b), 4 (conditions (i)–(vii), (a), (b)), the laws of §5 and 5(b). It restates none of them. |
| CalibrationOfShiftedHeightPartII (#47029) | Integer matrix actions at a slot, recovery | **Consumer** of §1 (M, J_r, L_r, λ_r, p^k, s_t, y_v), in its §§10, 11. |
| PointInsertionForFlags I–VI | Degrees of labelled subobjects; (7.7) for flags | Compares the manuscript's Theorem 7.29 with its flag calculus. Here (7.7) is an abstract hypothesis on a pseudometric space. Same comparison source, different theory. |
| GlobalAndLocalRegistersPartII (#42960) | "Markets": a price on admissible guards with ten laws | **Homonym only** (target C5). |
| HeightBoundedTensorPrices, ArithmeticTensorPrices and the ATPF family | Prices of tensors, sites, joint convexity of local prices | Different objects (tensor prices). The shared words are "price" and "joint convexity". |
| MinimalCostLifts (#47009) | Envelopes of tariffs on arena objects (Moreau–Yosida value) | Different carrier (arena objects of length categories). It lists CalibrationOfShiftedHeight and QuadraticDistanceLattices as sharing an area, not a theory. |
| QuadraticDistanceLattices (#47316) | Lattices with a squared distance, CAT(0) | Its triage names "GeometryOfPositiveForms Part II treats pseudodistances on a family of forms" as a comparison only. |
| PresentationsOfRampStates, SmoothedRampStates | Quadrilateral and midpoint inequalities for points of arena objects (HLC VI) | Different carrier. The quadrilateral inequality is cited from CATZeroSpaces §1.3 as a comparison there too. |
| InterpolationByReferenceFlagsPartIII | Huber loss as the Moreau envelope of r·|·| | Different object (one infimal convolution on normed spaces). |
| FrobeniusShearsOnGrids I–VI, SimultaneousTranslatedFlags I–VI | Binary forms, frames | These cite Part I, not this part. The `gh` search hit "GPF II" only through separate tokens. A context search found no citation of this part. |

No candidate plans the four-parameter space, the rigidity theorem, priced spaces, posts, charts
or the induction over marks. So the verdict is not `merge-into`.

## 2. Ownership searches (step 1)

I ran `roadmaps grep -i --readme-only` over main and the 555 open roadmap pull requests. Each
pattern below is listed with the roadmaps it hit.

- `four-parameter`: KPZUniversalityClassDictionary (four-parameter random field) and
  SpecialFunctionsAffineHeisenbergGroups (Miller's group). Neither is related.
- `shear-invariant|shear invariant`: ShortGRH and #7725 (theta lifts). Not related.
- `quadrilateral inequality`: CATZeroSpaces (main and #8408, #8409, #9380, #9486),
  ContinuousRankLatticesAndFiltrationsPartII (#7002), ExtractionOfGaussianFlagsPartII,
  NonpositiveCurvatureAndDiscreteGroupsDictionary. All of these concern the CAT(0) inequality
  itself. None states the rigidity of pseudodistances below a model distance.
- `CN inequality`: CATZeroSpaces and its revising pull requests, the ATPF family,
  ContinuousRankLatticesAndFiltrationsPartII, MetricPoincareInequalities,
  SamplingFromExpandingNets. These are CAT(0) facts.
  ContinuousRankLatticesAndFiltrationsPartII Layer 1 proves uniqueness of "geodesic points"
  satisfying the CN inequality. That is a comparison for §8(a)'s "between" clause, not an owner.
- `Moreau envelope`: VariationalAnalysisAndMetricRegularity, ConvexAnalysisAndDuality,
  DescentSplittingAndPathFollowingMethods and the ATPF/SFP pull requests. These are envelopes of
  convex functions. None has supports from a point, prices or induction over marks.
- `barycent(re|er) inequality`: no match anywhere.
- `priced space|price epigraph|infimal price`: no match. Plain `priced` hits only the tensor-price
  family (SimultaneousFeasibilityOfPrices, ArithmeticTensorPrices, PlanarPricesInPositiveCharacteristic).
- `joint convexity|jointly convex`: TraceInequalitiesAndQuantumEntropy, PACBayesBounds,
  f-divergences and tensor prices. These are joint convexity of functionals, not of squared
  distance along a segment map.
- `Shadow|Profile`: generic words in unrelated roadmaps.

`roadmaps overlaps CATZeroSpaces` reported:

- four open pull requests change CATZeroSpaces;
- no id is dropped;
- the closest roadmaps are ContinuousRankLatticesAndFiltrationsPartII and CATZeroSpacesPartII
  (#7160).

CATZeroSpacesPartII covers comparison triangles, angles, CAT(κ), cones, Cartan–Hadamard and
complexes. Its README has no Moreau envelope, price or barycentre inequality.

**The libraries.** Here is what I searched.

- **Tau Ceti.** Analysis/Matrix/AffineInvariantDistance.lean lists only `riemDist` with its
  invariances, `riemDist_sq_eq_sum_roots` and the infinitesimal bound. It has no trace or defect
  inequality.
- **The roadmaps.** I grepped main for `tr(A⁻¹B)`, `tr(P⁻¹Q)` and symmetrized-divergence or
  LogDet phrases. The hits are trace identities in SL₂ (SurfaceGroupCharacterVarieties), which
  are unrelated.
- **OperatorMonotoneFunctionsAndMatrixMeans §§7.1–7.4**, read. They have the metric,
  geodesics, exponential metric increasing, semiparallelogram law and completeness. They have no
  defect bound.
- **Part I's filed text.** It has the n = 2 trace formula §3(c)(iii) and (K3), but not the
  general defect bounds.

So the defect bounds d² ≤ tr(P⁻¹Q) + tr(Q⁻¹P) − 2|n| ≤ e^d·d² are owned here (target C4).

## 3. Suppliers (step 5): what was read where

- **CATZeroSpaces (main).** I read the following sections.
  - §1.1: the CN inequality at midpoints, `isCATZeroSpace_tfae`.
  - §1.3: Reshetnyak's inequality, `IsCATZeroSpace.dist_sq_add_dist_sq_le`. Also the
    quadrilateral characterization: the ⇒ direction is Reshetnyak's inequality with
    2ab ≤ a² + b², at (w, x, y, z), and filed (vii) is its instance (p, s, q, t).
  - §2.1: Busemann convexity, `IsGeodesicSegment.dist_le_of_isCATZeroSpace`.

  `roadmaps show CATZeroSpaces --pr N` for #8408, #8409, #9380 and #9486 keeps the headings 1.1,
  1.3 and 2.1. #8408 adds §5.3, whose hypothesis is "the CN inequality at every fraction". That
  is the same field as the priced space's CN field, so it is a comparison.
- **OptimalTransport §10.4 (main).** I read it. It plans the Moreau–Yosida functional, and Tau
  Ceti declares `TauCeti.moreauYosida` (Analysis/GradientFlow/MoreauYosida/Basic.lean). The
  definition is an infimum over points at finite `edist` of φ y + edist² / (2τ), with
  φ : X → EReal and τ : ℝ≥0, on a `PseudoEMetricSpace`. I checked the filed reading of §7(a)
  algebraically:
  - br_y(s, x) − d(y, x)²/2 = (d(y, s)² − d(s, x)²)/2;
  - so the support is k + d(y, s)²/(2τ) ≤ h + d(s, x)²/(2τ);
  - `TauCeti.le_moreauYosida_iff` then gives the envelope form.
- **OperatorMonotoneFunctionsAndMatrixMeans §§7.1–7.2 (main).** I read them: δ, its
  invariances, length, the exponential metric increasing inequality, the triangle inequality and
  geodesics. They are used through Part I's restriction to real matrices (K1).
- **Tau Ceti names in the filing.** All are found with matching statements:
  - `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (CATZero.lean, Reshetnyak's inequality);
  - `TauCeti.IsGeodesicSegment.dist_sq_le` (CATZero.lean, the CN inequality for every
    t ∈ [0, 1]);
  - `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (CATZero/Geodesic.lean);
  - `TauCeti.moreauYosida` and `TauCeti.le_moreauYosida_iff`.

  The names cited in target.md also exist: `TauCeti.wgm` (OperatorMean.lean) and
  `Matrix.riemDist`.
- **Mathlib names in the filing.** All are found, each in namespace `Real`:
  - `Real.tendsto_exp_neg_atTop_nhds_zero` (Analysis/SpecialFunctions/Exp.lean);
  - `Real.abs_exp_sub_one_sub_id_le` (Analysis/Complex/Exponential.lean, for |x| ≤ 1);
  - `Real.self_le_sinh_iff` (Analysis/SpecialFunctions/Trigonometric/DerivHyp.lean).

  Also checked: `Real.add_one_le_exp`, `Matrix.IsHermitian.spectral_theorem`
  (Analysis/Matrix/Spectrum.lean) and `Finset.induction_on` (Data/Finset/Insert.lean).
- **Part I (board).** Its filed conventions and §3(c)(i)–(vi) state what Part II's §§1–5 cite.
  - (ii) gives the shear law and the distance for equal θ.
  - (iii) gives the trace formula.
  - (v) gives 0 ≤ d² − ((c − a)² + (d − b)²) ≤ 2e^{(b−a+d−c)/2}(φ − θ)².
  - (K3) gives q(x) ≤ e^{d(p,q)}·p(x).
  - §6 gives V(n) with D² = d(ρ, ρ′)² + d(c, c′)²/2.

  Part I's triage froze its ids (its C1).

No addition is requested of any supplier. The filing asks none, and every cited item exists.

**Board status of the base.** Issue #47315 is `state:blocked`. Its last comment, from the
operator, says the family is being re-planned to follow a later (December 25) edition of the
source collection, and that the job waits for the revised plan. I treat this as data. It is
recorded as Risk R1 and does not change the verdict: Part II's mathematics is general, and the
manuscript is a comparison only.

## 4. Consumers: the citation table

I built this from the issue bodies of #46787 and #47029. The script read the § headings before
each "GPF II" occurrence.

| Consumer section | Cites |
|---|---|
| #46787 §2 | §1 (every real r, total square root) and the Remark of §1 (also n = ∅) |
| #46787 §3 | §§1(a), 1(c), 4: conditions (i)–(vii); §4(a), (b) applied to the standard part d°_Ψ |
| #46787 §4 | §§1(a), 1(d) (for every real r), the three profile laws of §5, and §5(b), also "at 1" for r ≤ 0 |
| #46787 §6 | §§1(c), 2(a), 2(b) |
| #46787 §8 | §1(b) |
| #47029 §§10, 11 | §1 |

This table forces three decisions in target.md:

- C1: freeze the ids;
- C2: state §1 for every real r, as the formal library does (Assembly/Param: `dsq_shear`,
  `dsq_chord`, `dsq_theta`, `dsq_shear_le`, `detour` and `exists_cheap` carry no positivity
  hypothesis, while `J_pos`, `L_nonneg`, `dsq_nonneg`, `sq_ρ`, `dsq_step` and `dsq_xy` sit under
  `hr`);
- C3: give the Remark of §1 a status.

Filed §13 names a later part of the calibration roadmap as the consumer of §§6–12. Its scope
("palettes with a family of isometric charts") appears in the scope lines of #46787 and #47029,
but no such target is filed yet.

## 5. Hand checks of the filed mathematics

| Item | What I checked |
|---|---|
| §1(c) | σ_r(p, s_t p) = t² + (r/2)(2t/r)² = λ_r t²; σ_r(x_{m,v}, y_v) = (r/m)² + 2r/m² = λ_r(r/m)²; L_r(s_t p) = L_r(p)e^{λ_r t}. |
| §1(b) | The shear bound. tr(X⁻¹Y) = 2 + e^{b−a}k² with det = 1, so the eigenvalues are λ, 1/λ. Then d² = 2(log λ)² ≤ 2(λ + 1/λ − 2) = 2e^{b−a}k², since y² ≤ 4sinh²(y/2). |
| §2(b) | J_r(x_{m,v}) = r·e^{λ_r r/m}. Right side minus left side ≥ (m/2)(D − √λ_r·r/m)² ≥ 0. |
| §2(a), Step 2 | After the shear and the exchange, the pair is h(a′, b′, θ′) and h(a′ + u, b′, 0). Part I §3(c)(v) gives d² ≤ u² + 2e^{(2b′−2a′−u)/2}θ′². |
| §4, Step 1 | The four points give σ(p,s) = σ(q,t) = N(v − w) and σ(p,t) = σ(q,s) = N(v + w). With the parallelogram law and (vii), (v), every inequality is an equality. |
| §4, Step 3 | The decomposition w′ = ((0, w_1 + w_z), 0) and w − w′ = ((w_0, −w_z), w_z) satisfies w′_0 + w′_z = 0 and (w − w′)_1 + (w − w′)_z = 0. |
| §4, Step 4 | N(w) = λ_r w_i² for w_j = 0, w_z = (2/r)w_i. The cone condition in both orders gives D² ≥ N(w). The decompositions keep the required shapes under doubling. |
| §4, Step 2 | Checked as written, using Part I §3(c)(v) for the lower bound. |
| §5(c) | Σ_i(e^{x_i} + e^{−x_i} − 2) = 2(λ + 1/λ − 2) = 2e^{b−a}k² ≤ e^d d²; then 1 − ρ ≤ e^{−ρ}; and at y_0, 2k² − 2√2|k|³ ≥ 2k² − 4|k|³. |
| §6(a) | Σβ = 4 + 2κ + 6δ. |
| §6(c) | Both identities, row by row. |
| §6(d) | First identity: 4δκ − 12δ + 0 − 8δκ + 4δ(κ + 3) = 0. |
| §10(a) | G(v, v) = vr² + |vc|²/2 for all four kinds. |
| §11, second form | sep(c(u), fl(u, K, t)) = t²κ² + 2t²κ. |
| §11, base case | Checked. |
| §11, Remark | It gives the upper bound of target 4. |
| §12(a) | The product identity −(e^w − 1)(e^{−w} − 1) = e^{−w}(e^w − 1)²; the bound by (1 + 8t)²w² via `Real.abs_exp_sub_one_sub_id_le`; and (1 + 8t)² ≤ 1 + 20t for t ≤ 1/16. The route never uses the special form of O_p beyond orthogonality, which is why target 5(b) holds for all P, Q with small logarithms. |
| §12(c) | br ≥ ss′τ²G(v,w) − 5R²τ³, from d² ≤ t²G(v,v) + t′²G(w,w) − 2tt′G(v,w) + 10τ‖tV_v − t′V_w‖² and ‖tV_v − t′V_w‖ ≤ Rτ. |
| Non-vacuity of targets 1, 2 (target C9) | D = ρ_r satisfies all hypotheses. The cone condition follows from (K3) applied at e_0 and from Cauchy–Schwarz: \|Δc\| + d ≤ √(1 + 2/r)·√(d² + (r/2)Δc²). |

I did not re-derive §2(a) Steps 1 and 3, §3, §7(b), §8, §9(c), §10(b)–(c), or lemmas (i)–(v) of
§11 with the induction step. target.md C10 hands these to the design.

## 6. Generality (step 3)

The filed statements are already general: every r > 0, every pseudometric space, every finite
ι, every subring R with the fineness condition. Four points follow, recorded in target.md:

- **§1 at every real r** (C2). The consumer needs it, and the formal library states it.
- **The Moreau–Yosida form** (target 4). The filed reading, stated with `TauCeti.moreauYosida`
  and made two-sided by the filed Remark on the centre: exact when B = 0.
- **The defect bounds for every n** (target 5(a), C4). Filed §5(c) uses only n = 2.
- **The near-identity comparison of d with the log-Euclidean distance** (target 5(b)), for
  every P, Q with small logarithms. Filed §12(a) is the case of the marker forms. The general
  case has the same route.

## 7. Sources (step 6)

Both were fetched through the sources service into `packages/GeometryOfPositiveFormsPartII/sources.toml`.
Both are author-page and certified. `sources check` reports 0 problems.

- **OAI26BSD (paper.pdf at 25d68c0, the same file as Part I's key).** The locators were checked
  as follows.
  - OAI26BSD line 22513: Theorem 7.29 "Point insertion", on printed page 452 (running head at
    line 22512).
  - Line 22526: (7.7). Line 22529 calls it the barycenter inequality.
  - Line 22530: Example 7.30 "Two opposite insertions".
  - Line 22540: Definition 7.31 "Moreau envelope and calibration".
  - Line 22548: Corollary 7.32 "Calibration of shifted height", continuing onto p. 453.
  - All of the above are in §7.5.1 (line 22444).
  - Line 23698: §7.5.13, p. 475 (running head at line 23664).
  - Line 23754: (7.10), p. 476.
  - Line 23773: "Adding one column", p. 477.

  The filing's comparisons agree with the printed statements:
  - (7.7) is a theorem about flags with a unique minimiser;
  - Example 7.30 is the second-difference identity;
  - Definition 7.31 is the Moreau envelope;
  - Corollary 7.32 gives the quadratic part v·Tr(PCPᵀ) and calibration.
- **OAI26lib.** Keyed by MW/Tango/Tango.lean. Fifteen more files were fetched into a scratch
  manifest, so the package keeps one key: Assembly/Param, Cone, Flats, Exhaust, Angular;
  MW/Tango/Chip, Burst, Market, Panel, Step, Camera; SPD/Metric, Binary, Chord; MW/Wheel/Ring.
  - Extraction line = file line + 4. With that offset, the filed locators agree with the
    following declarations:
    - Exhaust: `Shadow` at :17, `Shadow.exhaust_null` at :83, `Shadow.exhaust_cone` at :108;
    - Tango: `Wheel` at :91, `Wheel.tango` at :221;
    - Angular: `Profile` at :21, `Profile.angular` at :75, `parallel` at :51;
    - Burst: `Doublet` at :51, `Setup` at :86, `burst` at :227;
    - Market: `Market` at :110, `Post.parity` at :234, `slope_blend` at :306, `extend` at :329;
    - Panel: `Patch` at :147, `bid` at :264;
    - Camera: `marker_dsq` at :114, `Geometry` at :240, `tangent` at :259;
    - Cone: `shoot` at :99, `horizontal` at :129;
    - Chip: `sum_force` at :237;
    - Step: `velocity_sq` at :129;
    - Flats: `exists_flat_generic` at :67;
    - SPD/Metric: `defect` at :57, `defect_trace` at :65, `dsq_le_defect` at :104, `defect_le`
      at :109, `overlap` at :162, `logm` at :195.
  - The field lists of `Shadow` (Exhaust.lean extraction lines 21–28) and `Market` (Market.lean
    extraction lines 114–131) match filed §4 (i)–(vii) and filed §8. In particular, restore
    requires a regular y, and the fineness field asks 1/N < ε.
  - `Doublet` quantifies over `I : Type` with `[Fintype I]` (Burst.lean extraction lines 55–64).
    `Supports` (line 67) is the filed support.
- No text is missing. No `needs-references.toml` was written, and the service wrote no
  `[[missing]]` entry.

## 8. Untrusted text

Nothing I read asked me to run a command, change files outside the job or contact a service. The
operator's comment on #47315 is a status note about that job. I used it only as a risk.

## 9. Files written

- `packages/GeometryOfPositiveFormsPartII/target.md`
- `packages/GeometryOfPositiveFormsPartII/sources.toml` (OAI26BSD, OAI26lib)
- this report
