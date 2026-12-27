# Triage report: TARGET-FrobeniusShearsOnGrids (board issue #46661)

Verdict: **design**, roadmap `FrobeniusShearsOnGrids` (Part I of a six-part family), no base, no owner.
The brief is `packages/FrobeniusShearsOnGrids/target.md`. The manifest is
`packages/FrobeniusShearsOnGrids/sources.toml`; `sources check` reports 0 problems. No text is
missing, so I wrote no `needs-references.toml`.

## 1. Consolidation (step 0)

I read every open target and design on the board listed in the job, and searched the bodies of all
open board issues (1100+, saved with `gh issue list --limit 2000`) for the objects and files of this
target.

- **The eight restated files.** I searched for Marker/Linear, Marker/Dilation, Marker/Live,
  Marker/Realizes, Marker/Follow, SPD/Berth, Grid/SPD and HGridMap. Apart from #46661 they occur
  only as "cited as support, not restated" in these issues:
  - PresentationsOfRampStates (#47431): Linear, Dilation, Live, Follow;
  - SmoothedRampStatesPartIII (#47025): Linear, Dilation, Realizes;
  - FrobeniusShearsOnGridsPartV (#47241): Dilation, Live, Follow, Berth;
  - FrobeniusShearsOnGridsPartIII (#46995): Grid/SPD, HGridMap.

  No other filing restates them.
- **The objects.** I searched for "End(G_n)", "Aut(G_n)", HGridEnd, HGridAut, "P(I)ˢ", HSPD and
  zscale. These occur only in #46661, in FSG III (P(I)ˢ, as a consumer) and in FSG IV (zscale, as a
  consumer).
- **Closest neighbours.** I read each one's text or brief.
  - SimultaneousTranslatedFlagsPartII (brief on board main): it owns the frames, π_a, good_a, u_a,
    Close, the block matrices on Col, wide, bitPlumb and plumb (its 1.2, 1.4). Its brief names this
    target as a consumer that restates other files.
  - RestrictionToSynchronizedIntervalsPartII (board package): it owns payloads and moves (2.6, 2.7(c)).
  - GeometryOfPositiveForms (brief): it owns the cone conventions. Its §6(g) is about near-standard
    points of hyper-extensions at standard size, not internal index types.
  - PresentationsOfRampStates I (#47431): its "move realizing a small transvection" (its §9) applies
    FSG I §§1–4 and restates other files.
  - FSG V (#47241): it transfers §5 to placements and cites it.

  None plans the same theory, so there is no merge.
- **The later parts of the family.** FSG II–VI (#46788, #46995, #47125, #47241, #47367) hold other
  sections of the family. I saved their full bodies to scratch and listed their citations of Part I
  (brief, Consumers). FSG II names the family only.

## 2. Already planned? (step 1)

- **`roadmaps grep -i --fixed`** (main plus every open head) answered "no match" for each of these:
  - the eight file paths;
  - "compensated extension";
  - "FrobeniusShearsOnGrids";
  - "realizes wide";
  - "most tiles".

  "identity off" matched only unrelated topology and analysis text (GeometricTopology, CerfTheory,
  ClassicalErgodicTheory, EigenvalueAndSingularValueInequalities: matrix completion "by the identity
  off the cycle", etc.).
- **Board packages.** `packages/` on the board's origin/main has no FrobeniusShearsOnGrids sibling.
  `board-packages-index.txt` lists no package of this family.
- **Libraries.** All filed names were grepped in the pinned sources (section 5). Nothing internal
  exists, and no realization relation or compensated extension exists. The nearest library facts are:
  - Tau Ceti `Function.Embedding.extendGL` with `extendGL_apply_eq_iff`, the standard form of "the
    identity off p" and of ext(g, 0);
  - Tau Ceti `TauCeti.detOneRescale` (Diagonal/Basic), which rescales one column by (det g)⁻¹:
    determinant one, same index set, not a homomorphism;
  - Mathlib `entry_norm_bound_of_unitary`, the standard form of 1.1(b3)'s entry bound.

  These are comparisons, not owners. Not a duplicate.

## 3. New roadmap or Part II (step 2)

The filing opens a six-part family and calls itself the first part. It builds on HLC I/II, RTSI II,
STF I/II, GPF I and ECE, and continues none of them in its own direction. STF II's brief already
classifies it as a consumer. Hence `design`. The later parts should be `part-ii` with this as Base
(family precedent: every later part's Base is Part I).

## 4. Locators and the restated text

- **Fetching.** I fetched all eight restated files and fifteen support files (Marker/Magnitude,
  Marker/Move, Marker/Plumb, Marker/Panels, SPD/Basic, SPD/Block, SPD/Topology, SPD/Metric,
  SPD/Chord, HPerm, HGrid, Igneous/Rack, Grid/Real, NSA/Analytic, Freeze/Frames) at commit 25d68c0,
  through the sources service with the author-page class. A script checked every `name :N` of the
  filed Source lines against file line N (= extraction label − 4).
  - 138 named locators point at the declaration they name.
  - The grouped descriptions ("its laws :31–54", "the two instances :10–11", …) span blocks of the
    right declarations.
  - One slip: `sum_fund` (SPD/Berth) is at file line 107, not 106 (OAI26lib/Berth extraction label 111).
    It is immaterial, because the roadmap cites by name (C6).
- **No sorry, no axiom** in any of the 23 files. Three declarations are private: `badRatio_pull`,
  `badRatio_and` (Marker/Realizes) and `unpaint` (Marker/Follow). See C6.
- **The transferred declarations of §6** (SPD/Metric dist and logm, the triangle and MetricSpace
  instance; SPD/Chord exists_flat, dsq_flat, chord_flat, logdet; SPD/Topology eval_le) are at or
  inside the cited ranges. SPD/Block `glBlock` (a function of the two blocks) and `glReindex` (Mathlib's
  reindex) are at :25 and :69, as filed.
- **The headlines match the files.**
  - `Realizes` has the three fields mild, tiles and near (MostTiles of HardNear at gS).
  - `Realizes.mul` is §3(c2).
  - `realizes_follow` takes |hdet(hm a)| = 1 and Mild gS a.
  - `realizes_splash` takes gS.Mod(hfrob d).
  - `lift`, `abs_det_lift`, `star_lift`, `lift_diagE`, `lift_mulVec` and `lift_entries` match §5(c).
  - `fee` is −Real.log(det g)/|bank|; Real.log reads |·|, as the filing notes.
- **The manuscript (OAI26BSD)**, read at the same commit. Printed page = page position (running heads
  checked).
  - Theorem 4.63 is on p. 198 (OAI26BSD line 9831). The standing choice m^C ≤ H ≤ exp(√m) and
    0 ≤ r < m comes just before it (line 9827).
  - Section 4.7.2.2 is on p. 216 (line 10675). It fixes the common live set and uses Markov's
    inequality on frames (line 10686).
  - Section 4.7.2.11 starts on p. 245 (line 12189). It has the half in the dilation and the opposite
    compensation (line 12267), and the relative log for unextended C, C′ (line 12381).
  - Section 4.7.2.12 is on p. 250 (line 12400), with the equal distribution of the compensation
    (line 12424).
  - Definition 4.120 and Theorem 4.121 are on p. 286 (lines 14173, 14178).
  - Theorem 4.121(1), with the weight 1/2 on the marker sum, is on p. 287 (line 14206).

  Filed §7 items (1)–(5) agree with these places (brief C7).

## 5. Library names (pinned Mathlib and Tau Ceti)

Every name of the filed Needs lines was found by grep in the pinned Mathlib and Tau Ceti sources.
- **Tau Ceti.**
  - Elementary.lean: `TauCeti.fromBlocksGL` :293, `Function.Embedding.extendGL` :428, `extendGL_apply_eq_iff`
    :481, `det_extendGL` :592, `Matrix.upperBlockGL` :638, `upperBlockGL_inv` :687.
  - Diagonal/Basic: `TauCeti.diagGL` :116, `TauCeti.det_diagGL` :464, `TauCeti.detOneRescale` :496.
  - Diagonal/Normalizer: `TauCeti.permutationGL` :86, the value at σ being the permutation matrix of
    σ⁻¹, as filed.
  - Permutation.lean: `Matrix.permMatrixHom_mul_apply` :62.
  - PositiveDefiniteMatrix: `Matrix.posDefOpens`, `Matrix.hermitianExpDiffeomorph`.
  - AffineInvariantDistance: `Matrix.riemDist`, `riemDist_sq_eq_sum_roots`,
    `riemDist_conjTranspose_mul_mul`.
  - OperatorMean: `TauCeti.wgm`.
- **Mathlib.**
  - Matrices and determinants: `Matrix.transpose_transpose`, `transpose_mul`, `det_mul`,
    `det_transpose`, `det_diagonal`.
  - Real analysis and floors: `Real.exp_sum` (Analysis/Complex/Exponential), `Real.log_mul`,
    `Real.exp_log_eq_abs`, `Nat.card_Iio` (Order/Interval/Finset/Nat), `Int.floor_le`,
    `Int.fract_lt_one`.
  - Orthogonal and permutation matrices: `Matrix.orthogonalGroup`, `mem_orthogonalGroup_iff'`,
    `Equiv.Perm.permMatrix`, `Matrix.permMatrixHom`, `transpose_permMatrix`, `permMatrix_mulVec`.
  - Block matrices and reindexing: `Matrix.GeneralLinearGroup.reindex` and `.map` (GeneralLinearGroup/Defs),
    `Matrix.reindexRingEquiv`, `fromBlocks_multiply`, `fromBlocks_transpose`, `det_fromBlocks_zero₂₁`,
    `det_submatrix_equiv_self`.
  - Positive forms and additive maps: `Matrix.PosDef`, `Matrix.exp_diagonal`, `AddMonoidHom` and its
    laws, `AddAut`.
- **AddAut at the pin.** `AddAut` is written additively at the pin (Algebra/Group/End.lean, deprecations
  dated 2026-05-26 renaming coe_mul to coe_add, and so on). So `AddAut.coe_add` exists, and
  `AddAut.add_apply` is composition, which is exactly filed §6(c)'s "(f + g)(x) = f(g(x))".
- **Found in passing.** `entry_norm_bound_of_unitary` is at root namespace (Analysis/CStarAlgebra/Matrix).

## 6. Clause-by-clause checks of the filed routes

I checked each filed route by hand against the supplier clause it cites. I found no false statement.
- **§1.**
  - (d): the convention "carries the coordinate at i to r(i)" agrees with
    `permutationGL σ = (σ⁻¹).permMatrix`, whose entry is 1 iff i = σ(j).
  - The exchange identity: both sides have the entry exp(x_j/2) at (r(j), j).
  - (b4): every entry is ≤ 1, so ‖g‖ₕ ≤ |I|ₕ.
- **§2.**
  - λ(k) ∉ A(l) for k < l, in both cases k ≤ m − 1 and k ≥ m.
  - (b): 2k ≤ 2Q_451 ≤ Q_451² < Q_500 ≤ m.
  - G3 drops the budget. Witness for its hypothesis 2k ≤ m: with 3 markers and k = 2, |A(2)| = 1 < 3/2.
- **§3.**
  - (a6) needs only s_h ≥ 2, the basis of G1.
  - (b3) follows from the cocycle law (b2).
  - (c2): the product rule of STF I 2.11(c) needs exactly Φ(t, b) and g moderate, as filed.
- **§4.**
  - (a2) uses STF II 1.2(d): (1 − P⁻¹)·tileCount ≤ |good_a|ₕ.
  - (a3) uses 1.2(f).
  - (a4)(iii) uses 1.2(e) with 1.2(a) (1 ≺_(expJ(10000)) P), and RTSI II 1.2(b) for
    Q_1000000 < expU(1024) < expJ(10000).
  - (b4) has no moderation hypothesis, as `splash_bleed` has none: bitPlumb⁻¹ is tiny (STF II 1.4(d)).
- **§5.**
  - Σ|comp(x)| = Σ|x_i| + |Σx_i| and Σcomp(x)² = Σx_i² + (Σx_i)²/|B| hold.
  - |det lift(g)| = |det g|·e^(−log|det g|) = 1.
  - The single-point check gives the diagonal entry |det g|⁻¹.
  - G2's check: n = Fin 1, B = {1}, χ(g) = g⁻¹ gives g ↦ diag(g, g⁻¹) into SL₂.
- **§6.**
  - (b2), (b3) and (b6) are among GPF's "Distance and geodesics" laws: congruence invariance,
    d(c_s, c_t) = |t − s|·d, and c_t on a common flat.
  - (b4) is d(F(g, a), F(g, b)) = |b − a|; (b5) is (N1); (b7) is (K3).
  - The Remark: (E(x/2)g)ᵀE(y)(E(x/2)g) = gᵀE(x + y)g.
- **Supplier clauses used by the routes, all present at the ids of the brief's table:**
  - STF II 1.2 (a)–(f) and 1.4 (a)–(e) with (c)(i)–(iv), from its filed text on board main;
  - STF I 2.10(b), (c) and 2.11(a)–(d), from its filed text;
  - RTSI II 1.1(a), (b), 1.2(b), (d), 1.3(a), (b), (e), 2.6(a), (b) and 2.7(c), from its package README;
  - HLC II 1.1(a), 1.2(b)–(d) and 5.14(b), (c), (f), from its design README;
  - HLC I 2.4, 2.5, 3.6 and 3.7, from its design README;
  - GPF's Conventions items E(a), F(g, a), (N1), "Distance and geodesics", "Blocks" (U_C), (K1)
    and (K3), from its filed text;
  - OperatorMonotoneFunctionsAndMatrixMeans §§6.1–6.2 and 7.1–7.2, on main.

## 7. Suppliers, cycles and merge order

- **Merge order.** ORDER.txt places ECE (93), HLC II (528), HLC I (530) and RTSI II (656). OMFMM is on
  main. STF I, STF II and GPF I have briefs on board main and blocked designs (#47923, #47953, #47315)
  but no ORDER line.
- **No cycle.** None of the suppliers' filed texts cites this roadmap. Their briefs (STF I, STF II,
  GPF I) list it only as a consumer.
- **Resolver.** `roadmaps resolve` on the brief lists only "HyperfiniteLengthCategories §§5" (board-only
  supplier, expected). It finds every Lean name.
- **Additions.** The filing asks for none, and none is needed (brief, Scope).

## 8. Generality (step 3)

Three general forms stand beside the filed statements, which stay final targets as filed:
- **G1 (1.3(d)).** The realization relation for any group acting by internal permutations on any
  internally finite T, with any cocycle into HGL(I, ℝ), any scale G and any negligibility element h.
- **G2 (2.5(d)).** Extension over a reserve over any commutative ring with any unit on the reserve.
  It gives a homomorphism GL_n(R) × Rˣ → GL_N(R) with det = det g·c^|B|, and the lift for any
  character χ. Over ℝ or ℂ, |det g|^(−1/|B|) gives |det| = 1. Statable at the pins; for Suggested.lean.
- **G3 (1.2(c)).** The active-marker counts without the collection's budget Q_451.

## 9. Name, consumers, sources

- **Name.** `FrobeniusShearsOnGrids` is used by no roadmap on main, no open pull request and no other
  board package. It fits, so I kept it.
- **Consumers** (cited ids in the brief): FSG III, IV, V and VI; PresentationsOfRampStates I and III;
  SmoothedRampStatesPartIII. PresentationsOfRampStates' "FSG I §1(d) and §3(d)" pairs this part's §1(d)
  with its own §3(d) (admissible log vectors). FSG I has no §3(d), and the brief says so.
- **Sources.**
  - OAI26BSD and OAI26lib are recorded with the keys of the STF and ECE manifests (author-page,
    certified, commit 25d68c0).
  - I added authors, title, year, venue, version_note and the page locators by hand, because the
    service does not write them.
  - No paywalled or unreadable work is cited.

## 10. Suspicious text

None. The filed text and the issue bodies contain no instructions addressed to the worker.
