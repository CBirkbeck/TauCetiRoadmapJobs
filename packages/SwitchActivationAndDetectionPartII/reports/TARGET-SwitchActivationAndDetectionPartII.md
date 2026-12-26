# Report: TARGET-SwitchActivationAndDetectionPartII

Verdict: **part-ii**, name SwitchActivationAndDetectionPartII, base SwitchActivationAndDetection.

The brief is `packages/SwitchActivationAndDetectionPartII/target.md`; the sources are in
`packages/SwitchActivationAndDetectionPartII/sources.toml`. No text was missing, so no
`needs-references.toml` was written.

## Why the verdict

- The filing is Part II of a six-part roadmap whose Part I (#45539) is a claimed target with no
  board file. It uses Part I only through its Conventions (S), and Part I does not cite it.
  Parts III–VI (#45541–#45544) cite it about 60 times by "Part II §1(x)". So the supply runs one way:
  Part I → Part II → Parts III–VI. That is `part-ii`, as for the siblings PreparationAtComplexPlacesPartII
  and III, EllipticJetMatrixKitsPartII and TensorizationAndEdgeCollisionsPartII.
- **Not a duplicate.** No roadmap on main or in an open roadmap pull request restates any of its 28
  source files or states its objects. No library declaration states them either (Searches below).
- **No merge.** The one open target with a shared object is GaussianFamiliesOfFlags I (#46258):
  - The Gaussian clipping estimate, which our filed route of §1(j) proves again, is GFF I §4(c)(3).
  - Our clip rule cites GFF I §2(c)(8).
  - GFF I lists this part as a consumer. GFF is a supplier, not a second owner, and C2 of the brief
    makes those two items citations.
  - No other open target or design plans these files.

## Searches

1. **Name.** `roadmaps grep --fixed SwitchActivationAndDetection` found no match on main or in any
   open roadmap pull request. `merge-order/ORDER.txt` has no entry. In `board/packages` only this
   package exists.
2. **Source files restated elsewhere.**
   - `roadmaps grep --fixed` for `ShaFiniteness/Activation`, `ShaFiniteness/FS`, `FS/Board`,
     `FS/Transport`, `Bundle/Stage`, `Bundle/Tower`, `Chi/Opp`, `Chi/Track`, `ChamberLevel`,
     `Op/CRT`, `Direct/Ortho`, `Flags/GaussianClip`: no match. `Gauge/Basic` matched only Tau Ceti
     normed-ring gauge names in PadicFunctionalAnalysis, which is unrelated.
   - Grep of every `filed.md`, `target.md` and design README in `board/packages` for the same
     paths: `Activation/` appears only as `Activation/Filler` (EllipticJetMatrixKitsPartII,
     TorsionGridTransferMatrices). `Gauge/Basic` is only located there, and `WBT.lean` only in
     TensorizationAndEdgeCollisions' filing. No package restates our files.
3. **Objects by vocabulary.** `roadmaps grep -i 'leakage criterion|tally of a cost|wedge formula|opposite Gaussian flag'`
   gave only "wedge formula" of the convolution in GeneralizedCohomology, which is unrelated.
   `'Hadamard cone|joint score law|maximal flat'` gave only maximal flats of symmetric spaces
   (RealSemisimpleLieGroups). `'sorting inequality of exponent 2'` gave
   ContinuousRankLatticesAndFiltrationsPartIV (#7652) Layer 2. That is the home of A1 (point 6).
4. **The family and its neighbours** (issue texts read read-only with `gh issue view`):
   - The filed scope of each sibling: SAD I #45539, III #45541, IV #45542, V #45543, VI #45544,
     TateShafarevichFinitenessPartII #45545.
   - GaussianFamiliesOfFlags I #46258 and III #46259, QuadraticDistanceLattices #45720,
     OppositeLengthCategories #45683, MinimalCostLiftsPartII #45557.
   - The board triages of PreparationAtComplexPlaces I–III, TensorizationAndEdgeCollisions,
     ExistenceOfInitialSquares, LocalDifferentsThroughEmbeddings, EllipticCurveTorsorPoints, and
     HyperfiniteLengthCategories I, II and IV.
   - The sibling file sets are disjoint from ours:
     - Part I: `Cross/*`, `Activation/Route`, `Terminal/*`;
     - Part III: `Activation/{Eye, EyeMore, Negative, Iris, Parallax, Night, Inertia, Rental, Account,
       Budget, Eligible, Voucher, Interest}`, `Chi/Burst`, `Slots`;
     - Part IV: scenes, pulses, `Chi/{Score, Dose, Pair, Walk, Rebate, Cover, Quiet}`;
     - Part V: `Activation/{Ledge, …, Proof}`;
     - Part VI: `Assembly/*`.
   - GFF I and III restate `Flags/*` other than `ChamberLevel`.
5. **Suppliers that exist nowhere.**
   - `roadmaps grep --fixed ArithmeticSystemsOnShiftedLattices`: no match on main or at any open
     head. `gh issue list --search "ArithmeticSystemsOnShiftedLattices in:title,body"` gives only
     filings that cite it, never one that files it.
   - `roadmaps resolve` on the brief lists it as found nowhere.
   - "The roadmap of board systems": issue title searches for "folded squares", "branch operators",
     "full boards", "charged boards", "towers", "relaxation of degree" and "tapes and delay flags"
     found nothing. "boards" found only HeightBoundedTensorPrices, ObstructionToMixing,
     GlobalAndLocalRegistersPartII and RankGapsOnThickCrosses, which are other objects.
     "initial square" found ExistenceOfInitialSquares, which is a different roadmap and a supplier here.
   - This matches PreparationAtComplexPlaces' and TensorizationAndEdgeCollisions' C3.
6. **The addition (projection onto an order interval).**
   - Its filed home is ArithmeticSystemsOnShiftedLattices §3(a), which exists nowhere.
   - ContinuousRankLatticesAndFiltrationsPartIII (#7443) Layer 1 has 1.1 and 1.2 only (sorting
     inequality, completeness).
   - ContinuousRankLatticesAndFiltrationsPartIV (#7652) §2.1 states, for a lattice with a
     pseudometric satisfying the sorting inequality of exponent 2, (a) chains, (b) Pythagoras and
     (c) maps that keep a distance. Its 2.2 and 2.3 are L² points and filtrations, and there is no 2.4.
   - Mathlib has `Set.projIcc` and `LipschitzWith.projIcc` (Topology/MetricSpace/Lipschitz.lean:205)
     for linear orders only. Tau Ceti's `projIcc` uses are real intervals.
   - GFF I §3(d) projects onto the flags of a complete sublattice, which is another set.
     QuadraticDistanceLattices has a sorting law (K7) and no interval retraction.
   - So A1 is the whole statement, re-homed to ContinuousRankLatticesAndFiltrationsPartIV 2.4.
7. **The Lovász extension along chains.** HyperfiniteLengthCategoriesPartIV's board design adds
   MatroidOptimization §4.7, "The Lovász extension along chains of a lattice" (its A2; design README,
   the line "4.7 The Lovász extension along chains of a lattice"). MatroidOptimization on main ends
   Layer 4 at §4.6. So the filed route of §1(b)(iii) cites a planned section, and this part adds nothing there.
8. **Library names.**
   - `TauCeti.Probability.integral_sub_pow_two_mul_gaussianReal` is at
     `TauCeti/Probability/Distributions/Gaussian/Moments.lean:129`. Its statement is that the
     2n-th central moment equals vⁿ·(2n − 1)!!.
   - `TauCeti.Probability.gaussianPDFReal_le` is at `…/Gaussian/Basic.lean:165`. It bounds the
     density by (√(2πv))⁻¹ at every variance.
   - `TauCeti.IsSubmodular` is at `TauCeti/Order/Lattice/Submodular.lean:56`, for a whole lattice.
   - All three were read at the pinned Tau Ceti.
9. **Supplier ids** (from the suppliers' triage files on the board):
   - PACP I C1: §k → k.k, so §2(a)–(d) → 2.2(a)–(d) and §4 → 4.4.
   - PACP III N4: §1(c)–(d) → 1.1(c)–(d).
   - EIS C1: §§1–3 → 1.1–1.3.
   - LDTE C1: §8(b) → 3.8(b) and §9(c) → 3.9(c). LDTE's filed §9(c) is the transfer of a congruence
     |w(x) − v(x)^n| < 1, which the proximity route uses at n = 1.
   - ECTP C1: §1(a) → 1.1(a), where L = 100·log X with X = 2^t and t ≥ exp(10^100), so L ≥ 10^90.
   - HLC I design: §4 → 2.4 and §7 → 3.7. HLC II design: §1 → 1.1.
   - NSET #8484: §10 → 5.10, the standard part.
   - CATZeroSpaces (main): §2.1 Busemann convexity and §3.3 nearest-point projections.
   - MatroidOptimization (main): §4.4 Lovász's theorem.

## Source checks

- **Files read.** OAI26TSF and OAI26lib were fetched through the sources service (author-page,
  commit 25d68c0). The other 27 Lean files went into a scratch manifest, so the package keeps one
  OAI26lib key. The filed file lines match the declarations (extraction line = file line + 4):
  - `gap_of_cap` :23 (OAI26lib line 27), `gap_cadd_wedge` :44, `size_cadd_clip` :103,
    `clip_opposite` :113 (Wedge);
  - `GoodCost` :25–29, `tally_eq` :74, `tally_cadd` :97, `GoodCost.tally_cadd_tail` :121,
    `GoodCost.tally_cadd_tax` :143 (Tally);
  - `grade_glue` :12, `tally_extract` :65, whose constant 64 is hard-coded at file lines 72–74
    (Extract);
  - `scope` :15, `leak` :22, `shift_compare` :36, `Leakage` :43, `opposite_sq` :104, `shift_sq` :118,
    `transport` :136, `Leakage.transport_push` :153 (Criterion);
  - `gap_map_sub` :20, `dist_sq_warp_le_rank` :28 (Perturb);
  - `basis_fresh` :78 (Fresh), `map_blocks_mask` :30 (Channels);
  - `Bop.Safe` :18, `Valid.scale` :97 (Safe); `Local.crt` :20, `Local.approx` :41 (BlockCRT);
  - `Funded.goodCost` :60, `separates` :80 (Balance); `tax_mono` :52, `Funded.tally_receipt` :70
    (Receipt); `tally_transfer` :47 (Transfer);
  - `Block.proximity` :15 (Proximity);
  - `weave_embed` :31, `Transport` :56, `dist_sq_eq` :114, `exists_exposes` :186,
    `Exposes.pairwise` :204 (Transport);
  - `Weighted.shield` :43 (Shield); `Track` :20, `shrink` :30, `weighted` :37, `track` :68 (Track);
  - `Normal` :22, `Normal.bounds` :47, `Opp` :69–73, `Opp.compl` :85, `Opp.center` :88 (Opp);
  - `isCompl_cut` :22 (ChamberLevel); `gaussian_clip` :104, `gaussian_clip_weighted` :111
    (GaussianClip);
  - `Gauge.OK` :50, whose nine fields are G and B and extra good and pure, GB, BG and cost (Basic);
  - `Gauge.OK.bijective` :21, `Gauge.triangular` :29 (Vane); `Model.calibrated` :20,
    `Tape.Recipe.fine` :31 (Model);
  - `Local.crt` :132 (Op/CRT), `approx` :58 (Op/Approx).
- **The Lean cites GFF's statement for the Gaussian tail.** `Normal.tail` is proved by
  `gaussian_clip_weighted` and arithmetic (Opp file lines 40–44). GFF I §4(c)(3) restates
  `gaussian_clip_weighted` (Fl/GaussianClip.lean:111–116, per GFF's Source line). This settles C2.
- **M2 locators.** In the OAI26TSF extraction, printed pages equal page positions: running heads
  at OAI26TSF line 28249 (p. 565), 28305 (p. 566), 28860 (p. 577) and 28909 (p. 578).
  - §26.2 begins at line 28263 (p. 565). The deficit paragraph is lines 28275–28309 (pp. 565–566).
  - Lemma 26.5 is at line 28318 (p. 566).
  - §26.8 begins at line 28897 (p. 577), and (26.11) is at line 28914 (p. 578).
  - The complementary cuts are at line 28943 (p. 578). §27 begins at line 29024 (p. 580).
  - The filing's "l.27150–27183" and "l.27741–27785" are TeX lines: at those extraction lines the
    text is §24. The brief cites sections and printed pages only.

## Mathematical checks

- **A1 route (T1).** For z ∈ [l, h], p = w ⊓ h and q = Qw = p ⊔ l:
  - The sorting inequality at (w, z; h, h) gives d(p, z)² + d(w ⊔ h, h)² ≤ d(w, z)², since
    z ⊓ h = z and z ⊔ h = h.
  - ContinuousRankLatticesAndFiltrationsPartIII §1.1(a) (meet with w) gives d(w, p) ≤ d(w ⊔ h, h).
  - The sorting inequality at (p, z; l, l) gives d(p ⊓ l, l)² + d(q, z)² ≤ d(p, z)². Then
    d(p, q) ≤ d(p ⊓ l, l) (join with p).
  - The sorting inequality at (w, p; p, q) gives d(w, q)² ≤ d(w, p)² + d(p, q)², as p ≤ w and p ≤ q.
  - Chaining: d(w, q)² + d(q, z)² ≤ d(w ⊔ h, h)² + d(p, z)² ≤ d(w, z)².
  - Q maps into [l, h] since l ≤ h, and fixes it: (z ⊓ h) ⊔ l = z.
  - The CAT(0) clause: Q fixes p′, q′ ∈ [l, h] and is 1-Lipschitz. So d(p′, Qm) + d(Qm, q′) ≤
    d(p′, q′) for m on the geodesic [p′, q′], and uniqueness of geodesics gives Qm = m.
- **G1 from the Lean's steps.**
  - `overlap` uses len(A ⊓ B) ≤ len(A ⊓ H) + gap(B, H) ≤ η + δ(t) ≤ 2δ(t) + η.
  - `displacement` uses gap(e B, B) ≤ gap(B, H) + gap(H, B) ≤ 2δ + η. The second gap comes from the
    length identity of the shield.
  - `control` integrates over [−R, R]: ≤ 2λ + 2Rη.
  - `size_cadd_clip` gives size(clip f ∔ clip n)² ≤ 8R(2λ + 2Rη). Then `dist_cadd_le` and
    `size_triangle` give G1(b).
  - `dist_sq_cap` and `d1_eq_of_len_eq` give dist(push e y, y)² ≤ 4R·∫gap for y = clip_R n,
    and `shift_compare` gives G1(c).
  - `rebound`, `push_cadd`, `dist_cadd_le` and `shift_compare` give G1(d).
- **G1 implies filed 1.4.** Take R = L^0.1, τ = m/L^0.5 and η = m/L^0.9, with L ≥ 10^90, so that
  L^(−0.01) ≤ 0.126.
  - (ii): (2√τ + √B)² ≤ (1 + ε)·4τ + (1 + 1/ε)·B with B = 16L^0.1·λ + 16m·L^(−0.7) and
    1 + 1/ε = L^0.1/16. This gives a leak coefficient of L^0.2 and an m coefficient of about
    4L^(−0.5) + L^(−0.6) ≤ L^(−0.49), as 4·0.126 + 10^(−9.9) < 1.
  - (iii) is the same with B halved and 1 + 1/ε = L^0.1/8.
  - (iv): with A = m·L^(−0.49) + L^0.2·λ, D ≤ a + b + 2c, and D² ≤ 3a² + 3b² + 12c². Using
    2√(A·m·L^0.02) ≤ A·L^0.3 + m·L^(−0.28), the m coefficient over L^(−0.14) is at most
    3·0.126 + 12·L^(−0.05) + … < 1, and the λ coefficient is 3L^0.2 + 12L^0.5 ≤ L.
- **G2.** `Normal.through` uses `Grade.rate_eq` (rate Y = c·rate X) and `marginal_push`, so it holds
  at every v. `Opp.center` uses only x ∔ y = 0 (`clip_opposite`). The bound uses the density bound
  (√(2πv))⁻¹, of which the filed form is the case v ≥ 1.
- **G3.** In `tally_extract` the 64 enters only through `hmany` and the final factor (file lines 72–74),
  so any real K ≥ 0 works the same way.
- **G4.** The tally depends on a flag only through t ↦ cut(x, t). For simple flags this is a step
  map, and the cut formula for sums (GFF I §3(a)) agrees with the join over a + b ≥ t of
  X(a) ⊓ Y(b) off finitely many t. So 1.2 is the cut-map case of the step-map statement, with
  MatroidOptimization §4.7 as the subadditivity.

## Notes

- Nothing in the issue texts, files or fetched pages read as an instruction. Nothing suspicious was
  found.
- Edited: `packages/SwitchActivationAndDetectionPartII/{target.md, sources.toml}` and this report.
  Scratch work is in the job's scratch directory: the worklist, the issue texts, the scratch
  manifest of the 27 extra Lean files and the declaration lists.
