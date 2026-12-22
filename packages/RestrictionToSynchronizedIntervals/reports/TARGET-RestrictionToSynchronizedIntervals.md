# Triage report: TARGET-RestrictionToSynchronizedIntervals (board issue #42327)

**Verdict:** `design`, with the name RestrictionToSynchronizedIntervals and no base. It is Part I of
an eight-part family whose Parts II–VIII are separate board targets (#42328–#42334). It merges with
nothing and duplicates nothing.

The brief is `packages/RestrictionToSynchronizedIntervals/target.md`. It has:
- conventions C1–C9;
- one general target, G1 (Layer 2's geometry for every pair-law cone and every finite family of
  weights);
- two additions to roadmaps on main: A1 (CATZeroSpaces §3.4) and A2 (GraphConnectivityAndFlows
  §4.1);
- the consumer table, and risks R1–R5.

## What I read

- **The filing.** I read the whole filed text, `packages/RestrictionToSynchronizedIntervals/filed.md`
  (§§1–18, "Why it matters", "Known sources", licence).
- **The other RTSI parts.** I read the full filed text of Parts II–VIII (#42328–#42334), read-only
  from the board issues, and built the census of their citations of this part from it.
- **Other open targets with no board file.** I read the full filed text of each read-only from its
  issue, and searched it for citations of this part and for the same objects:
  - InternalWeakCurves I–II (#42777, #42778);
  - VerticalFluxReduction I–III (#42191–#42193);
  - ExtractionOfGaussianFlags V–VI (#42167, #42168);
  - LocalDifferentsThroughEmbeddings I–II and EllipticCurveEnvironments II–III (#42586–#42589);
  - EllipticCurveTorsorPoints I–V (#42643–#42647);
  - AmbientAbelianVarieties I–IV (#42677–#42680);
  - ArcsAndDiscsOnAmbientAbelianVarieties I–III (#42717–#42719);
  - SmallSectionsOnAmbientAbelianVarieties I–III (#42739–#42741).
- **Board triage files.** Every board triage file that names this roadmap: HLC I–VI, EGF I, III,
  IV, GLR I, V, RSS I–IV, VI, IARP I–V, OTM I, III, PL V, X, XI, SAR I, V, SNM, SFEN II and NoPatch X.
- **Supplier filings, at the cited sections.** I listed the heading of every supplier section this
  part cites, from each supplier's `filed.md` (Suppliers in the brief):
  - HLC I: §§4, 5, 8, 9, 13;
  - HLC II: §§1, 2, 6, 14;
  - HLC III: §§1, 4, 8–17;
  - HLC IV: §§1, 2, 4–7, 12;
  - HLC V: §§1, 5, 7, 8, 11–14, 16;
  - HLC VI: §§1–3, 5–7, 9;
  - EGF I: §§6, 9, 10;
  - RSS I: §§7–9;
  - RSS II: §§1, 4, 7, 13, 16, 19;
  - RSS III: §§7, 9–11;
  - GLR I: §12.

  Every cited section exists and holds the object named. Spot reads:
  - HLC I §13(b) makes [horizonN] testable, as §1(c)'s route needs.
  - HLC II §14 defines SlackS_i = of(Slack_i).
  - HLC V §1(c) defines low scales and thin x.
  - HLC V §13(a) defines token racks and mints.
  - HLC V §14(c) defines full stock.
  - RSS I §7(c)–(d) gives the station parameters with ⊥ < u < r < h < G ≤ sharp.

## Searches

**Consolidation (step 0).** I compared the target object by object with every open target and
design on the board.
- Parts II–VIII of this family cite this part and restate none of its objects. Their Lean files
  are disjoint from this part's.
- None of the other open targets or designs states a club or guard, a loss on an arena, a tariff,
  a best point or stable update, box stock, a minted tuple or flag family, a pocket scale, a
  solvent chassis, an anchorage or station, a tune or portal between two scales, a render, an
  ask or outcome, the rendering contract or an album.
- Words shared with other families name other objects (C5 in the brief):
  - IWC II §1's portal is a span inside one category, and IWC II says so itself.
  - IARP III's album and pocket are other objects.
  - IARP IV §23(b)'s club(p) is another object; the filing itself says so.
  - Part IV's `tune` and `Tuned` (D/Bench) are other objects.
  - render in GLR I/IV and RSS VI names other objects.
- VFR II's addition to GraphConnectivityAndFlows §4.1 (ε-maximisers) is a neighbour of A2, not the
  same statement.
- So there is no merge.

**Planned already (step 1).**
- `roadmaps grep` over main and the 452 open roadmap pull requests found nothing for any of these:
  - `box stock|BoxStock|BoxCompact`, `token mint|TokenMint`, `pocket scale|Pocket`;
  - `Anchorage|anchorage`, `stable update`, `guarded space|penalty club`;
  - `RankCircuits/Flags|RankCircuits/Rich`, `arena of flags|flag arena`;
  - `Low/Final|EllipticRank/Low|rendering contract|Desk/Premium`.
- For proximal objects I searched `proximal (map|point|operator)`, Moreau envelopes, `Hadamard
  space`, `penalised barycent`, and CAT(0) with prox, resolvent or penalty. The only proximal maps
  are in Hilbert spaces: FirstOrderOptimization §3.2, ConvexAnalysisAndDuality,
  DescentSplittingAndPathFollowingMethods and VariationalAnalysisAndMetricRegularity. There is
  nothing on arenas or on K-valued metrics.
- CATZeroSpacesPartII (#7160) has no proximal or ordered-field content; I read its headings and
  searched its text.
- Neither pinned library has any hyperfinite or arena object.

**Additions (step 5).**
- **A1.** I read CATZeroSpaces §§1.3, 3.2 and 3.4 on main.
  - §3.2 `IsMinOn.add_mul_dist_sq_le` is the real variance inequality for a midpoint strongly
    convex G.
  - §3.4 `sum_mul_dist_le_of_isMinOn` is the real CAT(0) Lipschitz bound with L = 0.
  - Tau Ceti `Analysis/GradientFlow/MoreauYosida/Convex.lean` has
    `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent`, the discrete variational
    inequality. It is A1(i) for one input, with real values. The same file has
    `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent`, uniqueness.
  - I searched Tau Ceti's CAT(0) and gradient-flow files for nonexpansiveness of the resolvent
    (`nonexpansive`, `LipschitzWith 1`, `dist_le_dist`) and found none.
  - FirstOrderOptimization §3.2 has firm nonexpansiveness in Hilbert spaces.
  - So A1 (ordered field, several inputs, a penalty L) is stated nowhere and is recorded whole. It
    needs HLC VI's addition to CATZeroSpaces §1.3 (ii), which HLC VI's triage files (its item 1).
- **A2.** I read GraphConnectivityAndFlows §4.1 on main and Tau Ceti
  `Order/Lattice/Submodular.lean`.
  - `TauCeti.IsSubmodular.isMinOn_sup_inf` is uncrossing for one function over two constraint
    sets.
  - `TauCeti.IsSubmodular.isSublattice_minimizers` is the one-point-Θ case.
  - I searched Mathlib, Tau Ceti and the roadmaps for `Topkis`, increasing differences,
    monotone comparative statics, Milgrom, Veinott, the strong set order and supermodularity.
    There is no parametrised statement. The hits are Veinott in total-unimodularity context
    only, and supermodular degrees and weights in unrelated files.
  - So A2 is recorded whole.
- **Mathlib names used by the brief.**
  - `le_of_forall_pos_le_add` is generated by `to_additive` from `le_of_forall_one_lt_le_mul` in
    `Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean`.
  - `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` is in
    `Mathlib/Analysis/Normed/Affine/MazurUlam.lean`.

## Sources and locators

- **OAI26BSD (M1).** Fetched through the service from the authors' repository at commit
  25d68c0: author-page, certified. Printed pages equal page positions; I read the running heads
  "74 On the Birch…", "92 …", "94 …", "96 …", "98 …", "100 …". Witnesses:

  | Item | Extraction line | Printed page |
  | --- | --- | --- |
  | Definition 3.58 | OAI26BSD line 3643 | p. 74 |
  | Definition 3.59 | OAI26BSD line 3649 | p. 74, ends p. 75 |
  | §3.6.2.5 | OAI26BSD line 3957 | p. 81 |
  | Definition 3.63 | OAI26BSD line 4263 | p. 87 |
  | Definition 3.64 | OAI26BSD line 4283 | p. 87 |
  | Definition 3.69 | OAI26BSD line 4510 | p. 91 |
  | Definition 3.71 | OAI26BSD line 4561 | p. 92 |
  | §3.7.3.2, with the scales F ≪ G ≪ T ≪ H ≪ R ≪ S | OAI26BSD line 4634 | p. 94 |
  | Definition 3.74 | OAI26BSD line 4698 | p. 95 |
  | Theorem 3.75 | OAI26BSD line 4740 | p. 96 |
  | Definition 3.76 | OAI26BSD line 4799 | p. 97 |
  | Definition 3.77 | OAI26BSD line 4826 | p. 98 |
  | Definition 3.78 | OAI26BSD line 4832 | p. 98 |
  | Definition 3.79 | OAI26BSD line 4937 | p. 100 |

  - Every filed title matches.
  - The filed descriptions of Definitions 3.58–3.59 match the text: a nonnegative combination of
    word costs, convex and translation-invariant, Lipschitz for L¹; uniqueness, the gap, boxes kept,
    the contraction under any coupling, and packing, mutuality and equivariance stated.
  - So does the description of Theorem 3.75(1)–(3).
- **OAI26lib.** The package manifest keys it by `ER/Desk/Luxury.lean`. The other 30 files were
  fetched into a scratch manifest, which is not committed. None was refused.
  - I listed their declarations (file line = extraction line − 4). Every filed Source locator
    matches its declaration. Examples: `Club` :11, `viaKernel` :46, `guard` :63, `penaltyClub` :87,
    `bounded_large` :17, `ptClub` :82, `gates` :16, `eq_seg` :17, `Embeds` :51, `Iso` :152,
    `space` :168, the group instance :294, `Weights` :63, `E` :92, `res_avg` :162, `Loss` :20,
    `pull` :144, `owe` :162, `le_by_small` :41, `Tariff` :53, `Best` :74, `gap` :83, `d` :106,
    `mono` :115, `Stable` :139, `BoxStock` :13, `minted_box` :20, `BoxCompact` :19,
    `exists_prox` :81, `prox` :87, `map_prox` :121, `zero_two` :135, `repair` :26,
    `On.repair` :39, `slotRepair` :26, `minted_on` :46, `min_on_stock` :70, `MassFloor` :29,
    `cut_le_over` :91, `Minted.tuples` :79, `view_stock` :59, `roll_pi` :60, `rollIm_pi` :74,
    `Free.prod` :28, `free_pi` :55, `Pocket` :12, `Chassis.Solvent` :15, `Anchorage` :18,
    `Station` :23, `Station.box` :31, `Tune` :14, `Span` :34, `film` :20, `Portal` :26, `Maps` :36,
    `prod` :72, `Matches.sup` :127, `Matches.maps` :165, `exists_left` :61, `exists_right` :100,
    `Matches.obj` :137, `Maps.subMap` :143, `Scope` :17, `KitParts` :32, `Portal.Gentle` :48,
    `Render` :55, `onDouble` :40, `Ask` :16, `Outcome` :39, `Outcome.factory` :70,
    `Outcome.meshSale` :75, `Luxury` :14, `luxury` :8, `Album` :16.
  - `Luxury` (OAI26lib line 18–20 of the Luxury extraction) quantifies over `Plates false`, a
    `Scope`, an `Ask` and `r.L.Pocket`, and gives an `Outcome` whose `factory p` has an
    `Anchorage` for every PricePage proof `p`. This is filed §17 clause by clause.
  - `Pocket` is `1 ≺ₐ[G.v] hlog horizonH`, filed §12(a).
  - `Chassis.Solvent` has the four fields of §12(b).
  - `Anchorage` is solvent plus pocket, and `Station` is a factory with an anchorage and a grid
    action, §12(c).
  - `Compact` is exactly `toFullStock` (C3).
  - `BoxCompact` extends `BoxStock` (C3).
  - `Ask` and `Outcome` have exactly the fields of §16(a)–(b). Thin and low are `Oracle.Thin` and
    `Oracle.Low`.
- **The contract's proof.** `luxury` is `Low.solve` from `ER/Low/Final.lean`. Final imports
  `Low/Curtain`, which imports `Low/Cast`, then `Low/Performance`, then `Low/Print` and
  `Low/Transfer`. I stopped there. No board filing, triage or roadmap names `Low/Final`,
  `Low.solve` or this chain (R1).
- No `needs-references.toml` was written: every text needed was read legally.

## Consumer census

The consumers are listed in the brief's table. Each was taken from the filed text of the citing
target:
- RTSI II: "Part I §12" (stations, anchorages, pockets, box stock of views), "Part I §15" (scopes,
  kit parts, renders), §17, §18.
- RTSI III: §12(a).
- RTSI IV: §§12, 12(a).
- RTSI VI: §§11, 11(b).
- RTSI VIII: §§12(a), 12(c), 13(c)–(d), 15(a), 15(c), 16(a), (b), (d), 17, 18.
- All seven parts name §17 in their common Scope paragraph.
- IWC I: §7(a). IWC II: §§7(a), 11(a), 11(b), 12(b), 12(c), and §13 as a homonym.

The supplier triages list matching ids for this part: HLC VI line "§§1–3, … 9(a)–(c)"; HLC V;
HLC IV; RSS I "§§7, 8, 8(b), 8(c), 8(e), 9"; RSS II; RSS III; EGF "§§6, 9(b), 10, 10(a)–(d)"; and
GLR I "§§12, 12(f)".

No filing cites §§1–6 or 8–10 from outside this part (R2). Within the part, §12(c) uses §§6(a),
7(a) and 10(c), and §10(c) uses §§6 and 9.

## Checks of the filed mathematics

Done by hand. No error was found.

- **§2(a).** The CAT(0) bound at Z with d(X, Z) ≤ tD and d(Y, Z) ≤ (1 − t)D is
  (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = t(1 − t)D²(t + 1 − t − 1) = 0. The joint law gives
  (x − max)² + (y − max)² = (x − y)².
- **§2(b), the right inverse.** If f∘r = id, then r is isometric and monotone, and r(c(a)) = c(a)
  by injectivity of f.
- **§4(b).** Clip: submodularity at (X, c(−a)), then at (X ⊔ c(−a), c(a)), with L ≥ 0 and
  L(c(·)) = 0. Shifted submodularity: shift is a lattice automorphism, so
  shift(shift(X, −a) ⊔ Y, a) = X ⊔ shift(Y, a).
- **§5, the small-t lemma.** With t = (a − b)/(a − b + |k| + 1) ∈ (0, 1),
  |k|t < a − b.
- **§5, gap.** Dividing by t gives c + F(Y) + (1 − t)D²/2 ≤ e + F(Z), so the lemma applies with
  k = D²/2.
- **§5, trace.** With F(shift(Y, a)) = F(Y) + a(tr Y − E tr X_p) + a²m/2 and
  d(Y, shift(Y, a))² = a²m, the a²m/2 terms cancel, leaving 0 ≤ a(tr Y − E tr X_p) at a = ±1.
- **§5, contraction.** The averaged four-point estimate, plus the two gap inequalities added,
  gives D² ≤ D·E d(X_p, X′_p).
- **§5, order.** Sorting at (Y, Z, X_p, X′_p) with X_p ≤ X′_p, plus the gap at Y ⊓ Z and
  bestness at Y ⊔ Z, forces d(Y, Y ⊓ Z) = 0.
- **§5(c), shift for a_p ≥ 0.** d(shift(PX, Ea), PX″)² = d(PX, PX″)² − (Ea)²m ≤ 0.
- **§6(c), zero loss.** fid(S) = τ(1 − τ)D²/2, and the CAT(0) inequality gives
  fid(S) + d(S, Y)²/2 ≤ fid(Y).
- **§16(d).** max(a − c, 0) ≤ max(a − b, 0) + max(b − c, 0), and Outcome's `ht_MM` field with
  `render.one` gives unit 1.
- **A1(i).** The hypothesis at z = x_i, weighted, plus the convexity of L, gives
  G(b) + (1 − t)W d²/2 ≤ G(y). Then the lemma applies.
- **A1(ii).** Add the two instances of (i). Reshetnyak's inequality at (b, b′, x′_i, x_i) bounds
  each bracket by 2d(b, b′)d(x_i, x′_i).
- **A2.** Chain u′ + v′ ≤ u + v′ ≤ u + v ≤ u′ + v′, then cancel. Uniqueness gives a ⊓ b = a.

## Why `design`, and the bindings

- **No duplicate and no Part II.** Nothing on main, in an open roadmap pull request, on the board
  or in the pinned libraries states this part's objects. It is the family's Part I and goes first,
  so it is a design, not a Part II.
- **No merge.** The overlaps found are citations (Parts II–VIII, IWC I–II), supplier boundaries
  that the suppliers' triages already settle, homonyms, and one neighbouring addition (VFR II).
- **G1 (principle 3).** The non-legal clauses of §§2(a)–(b), 4(b) and 5, and the two-point clause
  of §6(c), use only the pair-law-cone geometry that HLC VI's triage makes general. Stating them
  for every pair-law cone and every finite family of K-weights costs nothing, and it is the only
  thing `Suggested.lean` can state at the pins (R3).
- **C3 (one name per notion).** It follows from reading the library: `Compact` is `toFullStock`,
  and `BoxCompact` is `BoxStock` under a second name.
- **C6 (the contract).** It follows the filing: §17 is stated and not proved, and its proof chain
  is unowned (R1).

## Suspicious text

None. No fetched page, filing or triage file contained an instruction to run commands, contact
services or change how the job works.
