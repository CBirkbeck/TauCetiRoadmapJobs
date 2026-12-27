# Triage report: TARGET-CalibrationOfShiftedHeight (board issue #46787)

Verdict **design**, name **CalibrationOfShiftedHeight**, no base, no owner. The brief is
`packages/CalibrationOfShiftedHeight/target.md`.

## Why this verdict

- The target opens a roadmap: Part I of CalibrationOfShiftedHeight. Part II is the open target #47029,
  and a later part on palettes and isometric charts is named in both filed scopes but not filed. It
  continues no roadmap in that roadmap's own direction.
- Its suppliers are imported by section and are planned elsewhere:
  - GeometryOfPositiveFormsPartII: M, rigidity, profiles;
  - HyperfiniteLengthCategoriesPartVI: arenas and tails;
  - SimultaneousTranslatedFlagsPartV: T, ∼ and the segment point;
  - AnalyticRankFromPrimeSums: clips, rails, tracks.
- GeometryOfPositiveFormsPartII's own filed §13 says that the calibration roadmap *applies* its
  §§1–5, which makes this roadmap a consumer of that one, not a Part II of it.
- No other filing, roadmap or library declaration owns any object of this part (below), so it is
  neither a duplicate nor a merge.

## Consolidation (step 0)

I compared the target, by mathematical object, with every open target and design in the brief's list.
I also read the full filed texts of the ones that cite it.
- **CalibrationOfShiftedHeightPartII (#47029).** I read its issue body with a read-only
  `gh issue view`. Its scope covers:
  - integral representations at a slot (§§1–2), the count of the standard index set (§3);
  - tuned diagonal actions (§§4–5);
  - the truncated hinge, the truncated L¹ distance and the clamp (§6);
  - flag height and graph transport (§§7–8), output families (§9);
  - translates and the transport condition (§10), the recovery condition (§11), the existence
    condition (§12).

  None of this is in #46787. It cites Part I at Notation, §§1, 2, 2(b), 2(c), 2(c)(iii), 5, 6, 12(a),
  13 and 13(2). These are the two parts of one roadmap, not an overlap, and Part II was filed later.
- **SimultaneousTranslatedFlagsPartV (#46648).** I read its filed text and triage brief from the board
  commit 72f661da2d. Its 3.8 (filed §8) defines families indexed by W(n) that are "isometric in
  standard parts" and "calibrated for (x, J)" through a loss J and support inequalities. It is
  another object, and the filed §§3 and 6 here only *compare* with it. Its triage lists this target
  among neighbours ("has its own calibration hypotheses (six fields, a gauge)").
- **MinimalCostLifts (#47009), MinimalCostLiftsPartII, QuadraticDistanceLattices (#47316).** Their
  briefs (`packages/MinimalCostLifts/target.md`, `packages/MinimalCostLiftsPartII/target.md`) name
  this target as sharing an area ("Moreau envelopes … only as comparisons"; "approximation in an
  arena"), not a theory. I checked §5 here: it takes no infimum, builds no resolvent and asserts no
  attainment. The envelope of MinimalCostLifts §2 is not used.
- **AnalyticRankFromPrimeSums (#47314)** has its own "layout" (data (n, s, x, m, σ) with masses) and
  "layout bound" LB (its filed §4). These differ from the layouts of strips here. Its triage brief
  lists our "layout" as a homonym. We use only its Conventions, 2.1, 2.2, 3.1 and 3.6.
- **ClippedMotionOfFlags I–IV (#47030, #47379, #47492, #47705).** I read the issue bodies with
  read-only `gh issue view` and a `gh search issues "CalibrationOfShiftedHeight"`. They cite this part:
  - #47030: §§7, 10, 10(a);
  - #47379: §§1, 1(a)–(d), 7, 10, 11;
  - #47492: Notation, §§1, 1(a), 7, 10, 10(a), 11, 11(a), 11(c);
  - #47705: §§1, 7, 10, 10(a).

  None restates a clause. They are consumers.
- The other open targets and designs (Frobenius shears, functors on rank ultraproducts, ramp states,
  gauge change, stability criterion, the abelian-variety families and the rest) share at most the
  hyperfinite vocabulary.

## Ownership (step 1): what I searched and found

- **Roadmaps on main and the open pull requests** (`roadmaps grep -i --readme-only`, over main and the
  182 open heads):
  - No match: "calibration hypothes", "penali[sz]ed lower bound", "budget requirement", "layout
    bound", "equality in standard part", "log-frequency", "horizontal minimum".
  - Unrelated objects:
    - "approximated within" (conformal maps, tensor prices);
    - "recovered at" (unrelated, including GraphConnectivityAndFlows);
    - "four-parameter" (the KPZ field, Miller's group);
    - "vertical test" (LocalVariationalFieldTheory);
    - "shift(ed) height" (HeightsRationalPointsAndObstructionsPartII);
    - "shear invariant" (ShortGRH/SiegelWeilAndRallisFormulasOnUnitaryGroups, partial means of
      adelic automorphic functions).
  - "Moreau envelope" and "allowance" hit only ConvexAnalysisAndDuality and OptimalTransport (#5447,
    #6810, main) and analytic-number-theory budgets. The first two are the comparisons the filing
    names.
- **Board packages.** `grep -l CalibrationOfShiftedHeight packages/*/{filed,target}.md
  packages/*/design/README.md packages/*/README.md` found 22 files. Each mentions this target or
  Part II as a consumer, a neighbour or a homonym. None restates it.
- **Libraries.**
  - Tau Ceti has the Moreau–Yosida value and resolvent (`TauCeti.moreauYosida`,
    `TauCeti.moreauYosidaResolvent`, `TauCeti.le_moreauYosida_iff` in
    Analysis/GradientFlow/MoreauYosida/Basic.lean), infimal convolution (`TauCeti.infConv` in
    Analysis/Convex/InfimalConvolution.lean), Reshetnyak's inequality
    (`TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` in Topology/MetricSpace/CATZero.lean) and the
    affine-invariant distance (`Matrix.riemDist` in Analysis/Matrix/AffineInvariantDistance.lean).
    All have real or extended-real values.
  - Mathlib has standard parts (`ArchimedeanClass.stdPart` and its lemmas in
    Algebra/Order/Ring/StandardPart.lean).
  - Neither library has test data, allowances, penalized lower bounds, the calibration hypotheses,
    the parameter space M, gears, strips or layouts.

## Supplier ids (step 5): every citation checked where it stands

- **HyperfiniteLengthCategoriesPartVI**, board design README, Conventions table: §k ↦ L.k.
  - 1.1 is arenas.
  - 1.2(b) is the joint calculus. tail(Z, U, a)² is the integral of max(f − k + a, 0)², which is
    what 2.4(b), (e) use.
  - 2.5(a): d is symmetric.
  - 2.5(d): tail(X, Y, a)² + tail(Y, X, −a)² = d(shift(X, a), Y)². At a = 0 this is the identity of
    2.4(c).
  - 2.6(b), second form: d(X, W)² + d(Y, Z)² ≤ d(X, Z)² + d(Y, W)² + 2d(X, Y)d(Z, W). At
    (X, Y, Z, W) = (Ψp, Ψs, Ψt, Ψq) this is exactly the inequality in 2.3(c)(vii)'s route.
  - 2.6(c): the triangle inequality.
  - 2.7(a): owe(X, Z, a + b) ≤ owe(X, Y, a) + owe(Y, Z, b), "likewise tail". Applied twice, this is
    2.4(a)'s split at −a = −a/2 + 0 − a/2.
  - 2.7(c): tail(X, Y, 0) ≤ d(X, Y), and |tail(X, Y, a) − tail(Z, W, a)| ≤ d(X, Z) + d(Y, W).
  - Its Scope also records the CATZeroSpaces addition *Metrics with values in an ordered field*. Item
    (ii) concludes Reshetnyak's inequality for K-valued pseudometrics, and G1 uses it.
- **HyperfiniteLengthCategoriesPartII**, board design README, Conventions:
  - 1.1(a) recalls ValuationsOfOrderedFields §2.3 (the four relations in every ordered field);
  - 1.1(b) is the laws: ≤ₐ is a preorder, it is additive, and it is multiplicative by c ≥ 0 with
    c ≼ 1;
  - 1.2(d) is the closure of moderate elements under products, and std r is moderate at every scale;
  - 2.6 is R_G with ofReal.
- **HyperfiniteLengthCategories**, board design README: 2.5(c)–(e) are the transfer rules and ★;
  3.6(a) is internal maps; 3.7(a), (c) are hyper arithmetic with the internal exp and log.
  RestrictionSpacesOfStations cites the same ids.
- **ValuationsOfOrderedFields** (#8690 head, board copy of its README):
  - §1.2(b): st on O_fin is a monotone ring homomorphism onto ℝ for an embedding ℝ →+*o K;
  - §2.3(d): x ≤ₐ_g y iff max(x − y, 0) ∈ m_g, which for x, y ∈ P_g says π(x) ≤ π(y).

  The filing's "§2(b)" and "§5(d)" are these. The STF V and NSET II triages make the same two
  translations.
- **AnalyticRankFromPrimeSums**, filed text and brief (ids: filed letter n is minor id n).
  - Conventions: e ∈ {1, 2}, s(q) = e·log p, w(q) = log p·e^(−s(q)/2) and θ_q = eθ_p.
  - 2.1, clip_a(x) = (|a + x| − |a − x|)/2: odd, homogeneous, bounded by min(|x|, |a|), continuous.
  - 2.2: γ is symmetric.
  - 3.1: rot, rails, and the strip of a rail over s.
  - 3.6: colourings, the clear colouring, hues (−1)^e, tracks.
- **SimultaneousTranslatedFlagsPartV**, filed text and brief at board commit 72f661da2d (ids filed §k
  ↦ L.k):
  - 1.2 = filed §2. T(X, Y) holds when tail(X, Y, −a) ≺ 1 for every a ≥ 0 with 1 ≺ a; ∼ is T in
    both orders.
  - 2.7(c) = filed §7(c). If st d(X, Y)² = w, st d(X, Z)² = t²w and st d(Y, Z)² = (1 − t)²w with
    0 ≤ t ≤ 1, then d(Z, seg(X, Y, t)) ≺ 1.
  - 3.8 Definitions (1), (4) = filed §8(1), (4).
- **RestrictionSpacesOfStations** §1.6(a) (#9131 head, board copy). Stamps have b ≤ 2a; for a slot,
  ℓ = hlog(b/a), μ = tℓ, ν = t(1/a − 1/b), self = tν·hlog(2/ℓ), apartness b ≤ a′ or b′ ≤ a, Mod_g
  and Good_g. These match 3.12(b)–(d) term by term.
- **PressureLawsAndTaggedPackets** (#7656 head, board copy), Conventions, *Bands*: c·b = (ca, cb) for
  c > 0. Its "inside" is strict, unlike 3.12(a)'s "lies in" (C4).
- **NonstandardExtensionsAndTransfer** §1.14(d) at the head of #8484 (`roadmaps show`): an elementary
  substructure containing e(𝔉) is a nonstandard extension. GeometryOfPositiveForms' brief (C5)
  routes its §1 into HyperfiniteLengthCategories' universe through it.
- **GeometryOfPositiveForms / GeometryOfPositiveFormsPartII**, filed texts and briefs, ids frozen.
  - GPF I: (K1) d is a metric; (K2) the topology; (K3) q(x) ≤ e^{d(p,q)}p(x).
  - GPF II §1(a)–(d): σ_r, ρ_r, c_t, J_r, L_r, shears, s_t, x_{m,v}, y_v, at every real r by that
    brief's C2. §1(e) is the Remark, by its C3.
  - GPF II §2(a), (b): vertical test, horizontal minimum, r > 0. §4 (i)–(vii), (a), (b): rigidity.
    §5: profile laws and (b).
- **Merge order** (`merge-order/ORDER.txt`):
  - PressureLawsAndTaggedPackets 62;
  - ValuationsOfOrderedFields 527, HyperfiniteLengthCategoriesPartII 528,
    NonstandardExtensionsAndTransfer 529, HyperfiniteLengthCategories 530,
    HyperfiniteLengthCategoriesPartVI 534;
  - RestrictionSpacesOfStations 625.

  GeometryOfPositiveForms, GeometryOfPositiveFormsPartII, AnalyticRankFromPrimeSums and
  SimultaneousTranslatedFlagsPartV are not in it yet.

**Additions.** The filing asks no supplier for a new statement. The two conditions it places on
GeometryOfPositiveFormsPartII (§1 at every real r; the Remark with a status) are already that brief's
C2 and C3.

## Checks of the filed mathematics

I recomputed these routes by hand. All hold as written.

- **1.1.**
  - (c): x ≤ ι(a) + δ with δ ≺ 1 and y ≥ 0 finite give yx ≤ yι(a) + yδ, and yι(a) =ₐ ι(ba).
  - (d) and the division case at b = 0.
- **2.3.**
  - (a): standard part ⇒ ⊴, and invariance of ρ_r under shears.
  - (b): finiteness from 0 ≤ d_Ψ ≤ₐ ι(ρ_r).
  - (c)(i)–(vii): for (vii), the four-point estimate followed by 2xy ≤ x² + y², matched with the
    exact form of GPF II §4(vii).
  - (d), (e): translation of hypotheses through (b).
- **2.4.**
  - (a): the subadditive split, and θ_{s^k} = θ_q for k = θ_q − θ_p.
  - (b): max(x − y + u, 0)² ≤ 2((x − y)² + u²), integrated with m(V) the integral of 1.
  - (c): (x − y)² ≤ |x² − y²| for x, y ≥ 0.
  - (d): ρ_r(p, c_t) = tρ and ρ_r(q, c_t) = (1 − t)ρ, from GPF II §1(a), and STF V 2.7(c).
  - (e): the pointwise identity tail(X, seg(X, Y, τ), τa) = τ·tail(X, Y, a), and c_τ(p, c_t(p, q)) = q
    for τ = 1/t.
  - (f): the reduction of r ≤ 0 to r = 1 through σ_r ≤ σ_1 and equal c under shears.
- **The r < 0 consequence (C5).** At p = (0, 0, 0, 0), p′ = (0, 0, 0, 1) and q = (1, 0, 0, 1):
  ρ_r(p′, q) = 1 while ρ_r(p′, p) + ρ_r(p, q) = 0 + √max(1 + r/2, 0) < 1 for r < 0. So equality in
  standard part (st d_Ψ is a pseudometric) holds for no Ψ when r < 0, and 2.4(d)–(f) are vacuous
  there. This is not an error, but the design must say it.
- **2.5.**
  - (a)–(c) step by step, including the finiteness argument in (c) from the floor and w > 0.
  - The Comparison: the set of allowance pairs is closed and upward closed in [0, ∞)², with H ≥ 0
    by the floor. That gives G3.
- **2.6.**
  - (a): the vertical test gives p, t with D + R < √λ_r t. Then (R6) twice and (R3) give
    approximation of Ψ_{θ_p}(s_t p) within (D + R, H), and (R4) with 2.5(b) gives
    L_r(p)(1 + λ_r t/2) ≤ H + L_r(p)λ_r t/2. So L_r(p) ≤ H < L_r(p).
  - (b), (c): through 2.3(e) and the transport of 2.5(a).
  - (d): through 2.5(c), the horizontal minimum and σ_r(x_{m,v}, y_v) = λ_r(r/m)².
- **The real model (G2).** I checked (R4) in the model X = (M, ρ_r), Ψ = id, c = J_r:
  - J_r(f) ≥ J_r(s_t p)e^{−√λ_r D} ≥ L_r(p)e^{λ_r t − √λ_r D} ≥ L_r(p)(1 + λ_r t − √λ_r D);
  - D²/(2t) − √λ_r D ≥ −λ_r t/2.

  The cone inequality comes from GPF I (K3) and Cauchy–Schwarz, as in GPF II's brief C9.
- **3.8.**
  - (a): the cancellation of scale terms; the exchange of variables giving h(a − z, z, ke^{−z}) with
    e^z = e^a + k²; the exponent z − v/2 in the upper bound; z − a ≥ κ = k²/(e^a + k²) from
    e^{a−z} = 1 − κ.
  - (b).
  - (c): g = (3r + max(c, 0))/4, 4g − 2c ≥ 3r − c > 2r, and charge ≤ 2r·e^{2/m}.
  - The numerical gear of C9 at r = 1, c = 0, m = 6, v = 8: 2e^{1/3} ≈ 2.791 < 3,
    0.75e^{1/6} ≈ 0.886, 6e^{−4} ≈ 0.110 < 0.114, charge ≈ 2.374. The gain coefficient at k → 0 is
    0.890/1.181 ≈ 0.754 > 0.75.
- **3.10.**
  - (b): δ_q e^{(x−z)/2} = e^{−z/2}/N, clip homogeneity.
  - (d): P₀ = D_qD_{q′} + P₁Q₁ + P₂Q₂/3, and Φe^{−z/2}e^{−y/2} = w(𝔭)f_q(z)f_{q′}(y) exactly when
    w(𝔭) = log p·e^{−s(𝔭)/2} and y = z + s(𝔭). AnalyticRankFromPrimeSums' Conventions give this w.
- **3.11.**
  - (a)–(e) identity by identity, in particular buy·store = ℓmb√s = vol/8 and
    buy·loss = 8N·diag + lin.
  - The fourth bound of (c) through N·b·δ_q = store.
- **3.12(b).** e^ℓ ≤ 2 from ℓ ≤ 1/10 ≤ 1/2 ≤ log 2, using `Real.one_sub_inv_le_log_of_pos` at 2.
  μ = ε·vol, ν = ε·hor and self = ε²·blemish from RestrictionSpacesOfStations 1.6's definitions.
- **Library names.** The brief allows no Lean command, so I checked every Mathlib and Tau Ceti name in
  target.md in the pinned sources by declaration and namespace: Mathlib StandardPart.lean, Topology/Order.lean,
  Complex/Exponential.lean, Log/Basic.lean, Integrals/Basic.lean (root `integral_exp`),
  Gaussian/Real.lean (`ProbabilityTheory`), L1Space/Integrable.lean, Real/Sqrt.lean,
  QuadraticForm/Basic.lean, UniformIntegrable.lean; Tau Ceti files as above (`TauCeti` namespace;
  `Matrix.riemDist`).

## Sources

- **OAI26BSD** (paper.pdf at commit 25d68c0, fetched through the service into `sources.toml`,
  author-page, certified).
  - Definition 2.5 at OAI26BSD line 686 (page 15); Definition 2.6 with (2.3) at lines 709 and 712,
    and Definition 2.7 with (2.4) at lines 724 and 753 (page 16).
  - Definition 7.8 and Proposition 7.9 at lines 21436–21440 (page 430); Definition 7.31 and
    Corollary 7.32 at lines 22540–22548 (page 452).
  - Printed page numbers equal page positions (running heads at lines 699, 21413 and 22512).
  - The filed "log length a₀^{1/20}" in §13(2) agrees with the manuscript's later statement at line
    21633. The PDF extraction of Proposition 7.9 merges the subscript (line 21447).
  - R = L^{1/200}, B = 10⁴R and the range of η in Definition 2.6 are at line 710.
- **OAI26lib** (Assembly/Reach.lean in the manifest; the other nine Assembly files fetched into a
  scratch manifest only, to check locators). Extraction line N + 4 is file line N.
  - Every filed locator names the declaration claimed, for example Reach.lean Bench 20, Reach 37,
    Moreau 45, Rig 114, Rig.cone 129, Rig.moreau 156; Sheet.lean Short 28, Sheet 32, Slip 36, null 79,
    cone 86; Gain.lean gain 16, Gear 64, charge 76, choose 81; Layout.lean Legal 94–106, Budget 131,
    Budgets 138; Paint.lean polar_paint 153; Realize.lean stamps_apart 138.
  - The Rig fields (hr, floor, short, ray, recover, link) are (R1)–(R6) in that order, with b r
    for λ_r.
  - The Legal fields (prime, pairs, rank, separate, span, edges, injective, route) are (L1)–(L8).
  - No file contains `sorry`, an axiom or `native_decide`.
- Nothing else is cited, and no `needs-references.toml` was written.

## Suspicious passages

None. The filed text and the issue bodies read contain no instruction addressed to the worker.
