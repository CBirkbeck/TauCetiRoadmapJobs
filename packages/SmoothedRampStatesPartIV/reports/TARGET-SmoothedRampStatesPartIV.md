# Report: TARGET-SmoothedRampStatesPartIV (board issue #47430)

Verdict: **part-ii** on SmoothedRampStates, name SmoothedRampStatesPartIV. Brief:
`packages/SmoothedRampStatesPartIV/target.md`.

## What was read

- The whole filed text (`packages/SmoothedRampStatesPartIV/filed.md`, §§1–11 with Why and Known
  sources).
- The triage briefs of SRS I, SRS II and SRS III (`packages/SmoothedRampStates*/target.md`) and of
  STF V (`packages/SimultaneousTranslatedFlagsPartV/target.md`).
- The board designs of HLC I, HLC II and HLC VI (`packages/*/design/README.md`).
- The board packages of RSI I, RSI II, RSI III, SFE, SEN II and EGF V (`packages/*/README.md`).
- ValuationsOfOrderedFields (PR #8690), ContinuousRankLatticesAndFiltrationsPartII (PR #7002) and
  ArakelovDegreesOnArithmeticGaussianGeometriesPartII §7.2 (PR #7271), through `roadmaps show`.
- CATZeroSpaces on main.
- The bodies of all 260 open `[Target]` and `[Design]` issues of the board, read with
  `gh issue list` (read only).

## Consolidation (open targets and designs)

- **Search.** I grepped the 260 issue bodies for:
  - the roadmap's name and its short form "SRS IV";
  - the objects: opposite pair, width 0, midpoint defect, midpoint-convex, chord inequality,
    uniformly small tails, calibrated sample;
  - each of the twelve library files (Parallel, Barrier, Defect, Polygon/, Grid, Calibrating, Bill,
    March, Scalar, Echo, Poles, Ramp/Geometry);
  - Reshetnyak, Busemann, CN inequality.
- **Citers of this part.** Only SRS V (#47528) and SRS VI (#47626) name it:
  - SRS V cites "SmoothedRampStatesPartIV §2 (Definitions) and §4(f)", and uses "SRS IV §2,
    Definitions" for translated leaves under an opposite pair;
  - SRS VI cites §10, §10(a) and §10(c), for its approximate parallelogram law P_g ("the agreements
    of SRS IV §10").
- **The library files.** None of the twelve is named by another issue. Grid.lean, Bill.lean and
  Scalar.lean hits in other issues are different files of the same name in other folders: Bill.lean
  in STF III–V and FSG VI; Scalar.lean in HeckeWeil, Tensor and other folders.
- **Opposite pairs elsewhere.** These are different objects:
  - PrimePowerFiltrationSystems (#39298, #37162) has opposite filtrations, via ContinuousRankLatticesAndFiltrationsPartII §19(b);
  - SEN II and EGF V cite filed §2's objects as their owners (they are its suppliers).
- **Chord inequality elsewhere.**
  - GaugeChangeByExchangePartII (#47576) and TensorizationAndEdgeCollisions (#45786) use the
    phrase. The first means the library's real chord inequality, compared; the second means the
    CAT(0) inequality, a word clash (brief C5).
- **"Uniformly small tails" elsewhere.**
  - In CMF II and CMF IV (#47379, #47705), STF V (#47996) and SRS III (#48055) it is always
    STF V's ∼ (B_1 here). No issue has a sized version like B_c.
- **PresentationsOfRampStates** (#47431) §1 states, for two points and an automorphism:
  - midpoint, quadrilateral and displacement inequalities;
  - a tail bound for displacements, §1(f).

  These are read off HLC VI 2.5–2.7, the same supplier as filed §§1 and 4. The statements differ:
  displacement under an automorphism against translation by a point, and two midpoints against the
  defect of a triple. No merge.
- **CalibrationOfShiftedHeight** (#48012, #48056): its "calibrate" concerns families of points over
  forms, not samples. A word clash only.
- **SRS V and SRS VI** are consumers, not overlaps.

So no open target or design plans the same theory; no merge.

## Ownership (duplicate search)

- **Roadmaps.** `roadmaps grep -i --readme-only` over main and every open PR head, for "opposite
  pair", "midpoint defect", "width 0", "midpoint-convex", "approximate midpoint" and "polygon":
  - "midpoint defect" appears only in OneStepMethodsForODEs: h³/12, a quadrature error, on main and
    PR #8087;
  - "approximate midpoint" appears only in ArakelovDegreesOnArithmeticGaussianGeometriesPartII §7.2
    (PR #7271), approximate midpoint concavity of a degree functional on filtrations;
  - "polygon" appears only in PlanarTopology's polygonal chains;
  - "opposite pair" and "width 0" hits are unrelated (homothets, hyperbolic groups, tensor prices);
  - "midpoint-convex" hits are LatticeSystemsWithRealScalingAndPlaces and ArithmeticTensorProductFormula,
    unrelated.
- **ContinuousRankLatticesAndFiltrationsPartII** (PR #7002, ORDER 572) was found through SEN II
  1.2's and EGF V 3.13's comparisons. I read its 1.1 and 4.1–4.6:
  - 4.5 opposite pairs x ⊞ x′ = 0 and cancellation sets E(x, x′), in a real CAT(0) metric space with
    a cone structure; 4.4 flat sets, with ⊞ associative on them; 4.6 flat sets through compatible
    pairs;
  - 1.1(b), (c) geodesic points p_t, characterised by distances to the ends.

  Filed §2's Setting is strictly more general. K is any ordered field; there is no metric space, no
  scaling and no CAT(0). Its instances include arenas over R_g and rays modulo ≈, which are not
  real metric cones (SEN II 1.2 says so for flags). A cone of CRLF II satisfies the Setting with
  K = ℝ (its 4.2(a), (b), (d)), so CRLF II 4.5 is the special case. It is not a duplicate, and the
  filing omits it; the brief adds it to the Check (C3).
- **CATZeroSpaces** (main) has §§1.1–6.3: CN, comparison triangles, Reshetnyak, Busemann,
  contractibility, convex sets, minimisers, projections, barycentres, circumcentres, flats and
  examples. It has no chain of approximate midpoints, polygon or defect bound.
- **Tau Ceti** (pinned). I searched for "midpoint defect", "approximate midpoint", "almost
  midpoint" and "ε-midpoint":
  - the only hit is CurvatureDimension/Basic.lean, approximate midpoints under CD(K, ∞), which is
    unrelated;
  - DiscreteEnergy/Basic.lean has `TauCeti.dist_le_sum_adjacent_dist` and
    `TauCeti.sq_sum_dist_le_discreteEnergy`, the real form of filed §5(d) (cited in C3);
  - Length.lean has `TauCeti.IsGeodesicSegment.comp_lineMap`, which with uniqueness gives the real
    form of filed §4(f);
  - Analysis/Convex/Sequence/*.lean has the chord inequality only with ε = 0
    (`TauCeti.natCast_mul_le_of_two_mul_le_add`, `TauCeti.IsConvexSeq.chord_inequality`).
- **Mathlib** has `le_geom` and no defect form.

Verdict: no owner; the filed theory is new.

## Why part-ii

The filing continues the SmoothedRampStates family as its Part IV and is cited as such by SRS V and
SRS VI. It uses SRS II (§§1, 8: mesh, span, profiles) and SRS III (§2: ≈_g), the same direction as
the base. SRS II and SRS III were triaged `part-ii` on SmoothedRampStates; this part follows them.

## Supplier ids

Each cited id was read where it stands:

| Filed citation | Id | What is there (checked) |
| --- | --- | --- |
| HLC I §§5, 6, 7, 8, 9–11, 12(a) | 2.5, 3.6, 3.7, 3.8, 4.9–4.11, 4.12(a) | transfer; internal maps; hyper arithmetic; testable types; legality; packing (4.12(a) T1, 4.12(b) an outline, not used) |
| HLC II §1(a), (b) | 1.1(a), (b) | ≼, ≺, ≤ₐ, =ₐ; "x ≺_g y gives y ≠ 0" |
| HLC II §2(a), (b), (d) | 1.2(a), (b), (d) | horizon H, 1 ≺ H; scales; moderate and tiny |
| HLC II §6(a)–(c) | 2.6(a)–(c) | R_G, val; res; √ |
| HLC II §7(b)–(d) | 2.7(b)–(d) | lifts; legal maps of R_G; small types |
| HLC II §12(a) | 4.12(a) | small types and light sets |
| HLC II §13(e) | 4.13(e) | telescoping; monotone descent for moderate n (read: lines 1409–1411 of that README) |
| HLC II §14(b), (c) | 5.14(b), (c) | Q_i and QS_i both in (b); (c) is the horizon |
| HLC VI §§1, 2 | 1.1, 1.2 | arenas; derived operations (tr, shift, seg, d, norm, tail) |
| HLC VI §5(a)–(d) | 2.5(a)–(d) | identities; (c) tr additive, π(X, a•Y); (d) tail² identity |
| HLC VI §6(a)–(d) | 2.6(a)–(d) | shift distance, superadditivity, norm of a sum; four-point (second form = Reshetnyak); triangle and Lipschitz bounds; CAT(0), Busemann, distances on a segment |
| HLC VI §7(a), (c) | 2.7(a), (c) | tails of sums, scalings, segments, triangle; tail ≤ d, Lipschitz |
| HLC VI §10(a), (b) | 3.10(a), (b) | fine points commute with +, keep 0 and the pairing |
| RSI I §2(a)–(c) | 1.2(a)–(c) | segment point by distances; embeddings keep d, tail; isomorphisms |
| RSI II §2 | 1.2 | U = Q_0, W = U^1024, topS = QS_1260000 |
| RSI III §7(a), (c) | 1.7(a), (c) | telescoping at two scales; maximum on [0, n] and internal lift for n ≼_H 1 |
| STF V §2, §2(g) | 1.2, 1.2(g) | T, ∼; rules of ∼ (read in its filed.md) |
| SFE §1, §10(a) | 1.1, 2.10(a) | clocks; descent and geometric decay up to errors |
| SEN II §2(b), (d) | 1.2(b), (d) | (m, p) opposite, ‖p‖ = ‖m‖; 0 ≤ energy ≤ 2·width |
| EGF V §§10, 11(a), (b), (d), 13(a) | 3.10, 3.11, 3.13(a) | rays, d2, pair, energy, ≈, mild; opposed pairs and splitting |
| VOF "§5(a)" | §2.1(d) (and §2.3) | no section 5 exists; the ordered residue field of a convex ring is §2.1(d) |
| SRS II §1(a), §8(b) | 1.1(a), 3.8(b) (brief ids) | δ > 0; the projected profile with γ − 1/2 ≺ 1 |
| SRS III §2(c) | 1.2(c) (brief ids) | tiny-difference statements for d², tail |
| CATZeroSpaces §§1.1, 1.3, 2.1 | same, on main | CN, Reshetnyak, Busemann |

Merge order (`merge-order/ORDER.txt`): VOF 527, HLC II 528, HLC I 530, HLC VI 534, CRLF II 572,
SFE 622, EGF V 632, RSI I 644, SEN II 650, RSI II 656 and RSI III 658. STF V, SRS I, SRS II and
SRS III are not in it, because their designs are held.

## Library checks

- **Tau Ceti.**
  - `TauCeti.natCast_mul_le_of_two_mul_le_add` is at Analysis/Convex/Sequence/Basic.lean:486, the
    filed line. It states k·d(j) ≤ (k − j)·d(0) + j·d(k) under 2d(j) ≤ d(j − 1) + d(j + 1) for
    0 < j < k, over ℝ.
  - `TauCeti.IsCATZeroSpace` (CATZero.lean:70): a geodesic space with the CN inequality at every
    midpoint.
  - `TauCeti.IsGeodesicSegment.dist_sq_le` (:101) and
    `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (:134, Reshetnyak).
  - `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (CATZero/Geodesic.lean:62, Busemann).
  - Also read, for the brief's general targets: `TauCeti.IsGeodesicSegment.dist_eq_zero_of_isCATZeroSpace`
    (pseudometric) and `...eqOn_of_isCATZeroSpace` (metric only), `TauCeti.IsGeodesicSegment.comp_lineMap`
    (Length.lean), and `TauCeti.dist_le_sum_adjacent_dist` and
    `TauCeti.sq_sum_dist_le_discreteEnergy` (DiscreteEnergy/Basic.lean), all in namespace TauCeti.
- **Mathlib.**
  - `le_geom` is at Analysis/SpecificLimits/Basic.lean:249: u(n) ≤ cⁿ·u(0) for c ≥ 0.
  - `Finset.exists_max_image` (Data/Finset/Max.lean:386), `Finset.abs_sum_le_sum_abs`
    (Algebra/Order/BigOperators/Group/Finset.lean:374), `Finset.prod_le_prod` (same file, :121) and
    `Finset.prod_range_div` (Algebra/BigOperators/Group/Finset/Basic.lean:934).
  - `AddZeroClass` and `AddCommMagma` both extend `Add`, so G1 carries its two laws as fields rather
    than combining the two classes.

## The library files (OAI26lib)

All twelve were fetched through the sources service at commit 25d68c0, Path.lean with `--manifest`
under key OAI26lib and the others without it.

- **Blob identity.** `gh api repos/openai/math/contents/<path>?ref=<sha> --jq .sha` gives the same
  blob at 25d68c0 and at the head 0364b3e for every file. For example, Polygon/Path.lean is
  a4c17f67 and Body/Poles.lean is a5a970fd.
- **No escape hatches.** No file contains `sorry`, `admit`, `axiom` or `native_decide`.
- **Locators.** A file line N is extraction line N + 4. The filed locators match the declarations:
  - Parallel: tail_translation_le at 21, tail_translation at 27, parallel at 38.
  - Poles: Poles 16, Poles.symm 24, Poles.left 32, Split.add 46, Split.undo 53, Split.assoc 69,
    Split.grid 93, Split.d_offset 110, Split.tail_offset 119. All are stated for points `V.Pt` of an
    arena, which confirms "§2 is proved there for points of an arena".
  - Barrier: idx 19, max_exists 54, step 66, barrier 87.
  - Defect: defect 16, near_mid 23, against 30, against_edge 41, of_mid 50.
  - Path: private mid_transfer 18 (the case s = 1/2 of §4(f)), deviation 89 with its aux at 75,
    lower_aux 94, chord_sq_upper 140.
  - Geometry: discount 15, attenuation_bound 27, private extend_mid 53, two_step 81.
  - Grid: tick 18, count 29, fault 69, Sample 73–80 with fields big (Q_1000 moderate), start and
    local_bound.
  - Calibrating: jump 25, unit 30, Calibrating 42–47 with fields stationary, pick and far, matching
    filed (i)–(iii); normalized 102, bound 108.
  - Bill: Bill 17–19 (c ≺ val a, both tails ≺ c), chord 58.
  - March: march_approx 39, march_bill 66.
  - Scalar: Calibrating.profile 22, Calibrating.bill 56.
  - Echo: Echo 23–26 (dsq, tail, flip), offset 57.
- Witnesses: OAI26lib line 20 of the Poles extraction (the definition of an opposite pair), line 21 of the Bill
  extraction, lines 77–84 of the Grid extraction, lines 46–51 of the Calibrating extraction.

## The manuscript (OAI26BSD)

The paper is cached; it was recorded with `--manifest`. Printed page = page position: the head of
page 172 reads "172".

The filed "l." numbers are offset from the worker's extraction by about 360 lines. Filed l.8530
(Definition 4.51) is OAI26BSD line 8890. So they are not locators. Pages:

- Theorem 4.45: OAI26BSD line 8476, p. 171. Its part 2 (smoothed ramp states) starts at line 8496,
  p. 171; the paragraph "Displacement" is at line 8513, p. 172, with h(x) = c|x| + O(W^(−1.999)|x|³)
  at line 8519.
- §4.6.2.2 and Definition 4.51: lines 8887 and 8890, p. 179.
- Definition 4.52: line 8917, p. 180. The common translation of perpendicular states: line 8940,
  p. 180.
- §4.6.2.8: line 9579, p. 193. The estimate 0 ≤ c² − E(t) ≤ O(a²t²) and the superadditivity of
  D(v) = v(c² − E(v)): lines 9749–9760, p. 196.
- §4.6.2.9: line 9770, p. 197, with t = W^.61 at line 9774.

## Check of the filed text

Every statement was checked as written. Points carried into the brief:

- **§2 routes.** They use only additive ordered-group facts: 3N(0) = 0 gives N(0) = 0, 2π(x, 0) = 0
  gives π(x, 0) = 0, translations contract by (i) in both arguments, and two nonpositive terms with
  sum 0 vanish. Hence G1 over a linearly ordered abelian group.
- **§2(g).** The segment claim applies (f) to (1 − a)•x and a•y with the scaled pairs. The width
  conditions scale by (1 − a)², a(1 − a) and a², all from π(a•X, Y) = max(a, 0)·π(X, Y). The tail
  claim is §1(b) with D(x + u, x + r) = D(u, r). Both correct.
- **§2, Check.** The claim that mild rays modulo ≈ satisfy the Setting needs three facts from EGF V
  3.11(a), (d): + descends, pairs of near mild rays agree up to p-tiny errors, and mild rays are
  closed under +. The residue field is VOF §2.1(d), not "§5(a)" (brief C4).
- **§3(a), Check.** For g(i) = i(n − i), g(i + 1) − (g(i) + g(i + 2))/2 = 1, so the hypotheses and
  the conclusion are equalities, as filed. G2 is the ordinary form, by the same subtraction.
- **§5.** (b) is φ(i + 1) ≤ ε + (φ(i) + φ(i + 2))/2 plus §3(a). (c) uses j(n − j) ≤ n² and n ≥ 1:
  4n²ε² + 2ε² ≤ 6n²ε². (d) is the step rule. All correct.
- **§6(c).** U^800/δ = Q_800/U^224 ≤ Q_1000. Correct.
- **§7.**
  - 6·40² = 9600, and n²·6n²·fault² = 9600·τ⁴/L². Correct.
  - (b): 9600·ρ²/L² ≤ 9600·U^1600/U^1888 is infinitesimal.
  - (c): unit·δ·2U^800 = O(U^1824/Q_800) is tiny at Q_790.
- **§8.** B_0 fails, since 0 ≺ val 1 and x ≺ 0 is impossible. (h): the increasing function
  κ·w(i) − t(i) and HLC II 4.13(e) give the contradiction as filed.
- **§9(b).** n(count − n)·fault = 40τ(reach − τ)/L ≤ 40τ/U^144. Correct.
- **§10.** The routes are as filed. SRS III §2(c) gives (b) with the moderateness hypothesis.

## Consumers

- SRS V (#47528): §2 (Definitions), §4(f).
- SRS VI (#47626): §§10, 10(a), (c).
- Filed §11(a) names later uses in parts not yet filed: smoothing on a fixed schedule, pairs
  translated along an opposite pair, and responses summed over markers.

## Sources and requests

- `sources.toml` records OAI26BSD and OAI26lib (the family's keys). `sources check` reports
  0 problems.
- No text is missing, so no `needs-references.toml` was written.

## Untrusted text

No issue, file or page read for this job asked for any action. Nothing suspicious to report.
