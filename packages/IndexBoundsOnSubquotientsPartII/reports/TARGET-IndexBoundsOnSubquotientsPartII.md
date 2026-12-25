# Triage report: TARGET-IndexBoundsOnSubquotientsPartII (board issue #45355)

**Verdict:** `part-ii`, name IndexBoundsOnSubquotientsPartII, base IndexBoundsOnSubquotients
(Part I, target #45354, claimed, no brief yet). Brief: `packages/IndexBoundsOnSubquotientsPartII/target.md`.
Manifest: `packages/IndexBoundsOnSubquotientsPartII/sources.toml` (`sources check`: 0 problems). No
`needs-references.toml`: every source was read.

## Why this verdict

- **The family.** The filing is the second of three parts of one roadmap. The other two are on the
  board as targets: Part I (#45354, claimed) and Part III (#45356, available). Each part restates
  its own files of the formal library, with a single direction of supply I → II → III. I checked
  this against the two sibling issue texts (`gh issue view 45354` and `45356`, read in full).
  - Part III's Needs lines cite only Part II §§6, 8(b), 11(c), 12(a)–(b), 14(a), (c2). Its
    "Owned elsewhere" paragraph lists §§6, 8(a)–(b), 11(c), 12(a)–(b), 14(a), (c2).
  - Part I names Part II only in its "Not in this part" line (Part II §6, §12).
  - Neither sibling restates any of this part's sixteen files.

  So there is no overlap to merge: the parts plan disjoint theory, and their relation is supply.
- **The board's convention.** Later parts of a family on this board are `part-ii` with Part I as
  Base (HyperfiniteLengthCategories II–VI, RestrictionSpacesOfStations II–VI,
  RestrictionToSynchronizedIntervals II–VIII, OptimizationAlongIncreasingPaths II–III,
  InternalWeakCurves II). This part continues Part I in the same direction: it bounds the heights
  of Part I's matrices and builds shifts along Part I's factors.
- **Not planned elsewhere** (searches below). No roadmap, pull request, board package or pinned
  library owns representation data of integer matrices on length objects, the averaging of a
  dimension over coordinates or the rank formula for 0/1 diagonal idempotents.

## Searches

### Board (every open target and design; `packages/*/filed.md` and `target.md`)

- For the library paths and names this part restates: `RC/Pas`, `RankCircuits/Pas`, `pasFuel`,
  `LoadsMat`, `zMask`, `rank_mask`, `pack_sub`, `Board S X`, `Covers ok`, `Grid/Clears`,
  `Grid/Permute`, `Oscillator/Laminate`, `panelMask`, `Torque/Probe`, `mahDenom`, `hdigit`,
  `IndexBoundsOnSubquotients`. The only hits are in this filing.
  - RestrictionToSynchronizedIntervalsPartII restates `ER/Oscillator/Radio`, a different file of
    the same folder.
  - MathematicalQuantumTheoryDictionary matched `Oscillator` in an unrelated sense.
- **Masks, densities, averaging, permutation matrices, integer matrices** in the nearest designs:
  - InterpolationAtRetainedPlacesPartIV: §11's sections theorem (dimension of an axis =
    unit·res(width)) and §24's masks concern other objects (Ambient/Sections, Ambient/Blues).
  - InterpolationAtRetainedPlacesPartIII: §3's rank queries with Echo(mask; …) and §1's integer
    tables of a kit concern other objects.
  - RestrictionToSynchronizedIntervalsPartII: §1(b) owns internal matrices (a supplier) and §6 its
    stir.
  - HyperfiniteLengthCategoriesPartIII §17: weights and dim Π_i A_i = Σ_i dim A_i over G-small
    index sets. This is not §12's statement (one object X; S up to exp of a moderate number).
- **M2 §17.1** (Definitions 17.1–17.4, Theorem 17.5 "Packing"): searched for `Theorem 17.5`,
  `M2 §17.1`, `§17.1.n`, `Unroll`, `Definition 17.1`–`17.4`.
  - RestrictionToSynchronizedIntervalsPartIII, PartIV and PartVIII compare M2 Theorems 17.15–17.17
    and Definition 17.16 only.
  - SamplingFromExpandingNets' `Unroll` is a library file name.

  No design compares or restates §17.1 (C5 of the brief).
- **RSS II's `mask(f)`** (filed §7 of RestrictionSpacesOfStationsPartII): "the local family
  v ↦ (1 if f(v), 0 otherwise) for an internal predicate f on embeddings at p". This is a homonym,
  not §8's ε_c or §13's dg(p).

### Roadmaps on main and in open pull requests (`roadmaps grep`, case-insensitive)

| Pattern | Result |
| --- | --- |
| `IndexBoundsOnSubquotients` | no match |
| `rank of (a\|the) (mask\|projector\|projection)` | no match |
| `proportional to the number of (coordinates\|lanes)` | no match |
| `averag(e\|ing) (of a dimension\|over coordinates)` | no match |
| `permutation[- ]invariant.{0,40}(length\|dimension)` | no match |
| `binary digit.{0,40}(average\|mean)` | no match |
| `synthetic shift` | no match |
| `inverse Pascal` | no match |
| `diagonal idempotent` | homonyms only (EnhancedDerivedSheaves, SchemeAndStackFoundations) |
| `matrix units` | homonyms only (ReductiveGroups, …) |
| `representation datum` | homonyms only (AutomorphicBundles, VertexOperatorAlgebrasAndTensorCategories) |
| `diagonal action` | homonyms only (group actions in HamiltonianSystems, BelyiMaps, ReductiveGroups) |
| `Pascal matri` | NonintersectingPathsAndLGV §2.1 (total nonnegativity of the Pascal matrix: Part I's area, unrelated to Part II) |
| `clog 2` | notation in BooleanCircuitsAndBitArithmetic and EdgeSeparatorsOfMinorSparseGraphs only |

- `roadmaps show DimensionModulesAndDefinableSubspaces` (#7645): its §4.6 states (a) mass val ⊤_ι −
  val ⊥_ι = #ι·m, proved by additivity over disjoint unions, permutation invariance and induction on
  #ι, and (c) val₀(U^ι) = #ι·val₀(U). This is exactly as filed. It is a comparison only.
- None of HLC, RSS, RSI, Part I or this family is on main. `ls TauCetiRoadmap Completed` shows only
  TateShafarevichFiniteness of the end goals. `merge-order/ORDER.txt` lists none of the family's
  designs (ZerosOfEllipticLFunctions at line 603, RankAndOrderOfVanishing at line 61,
  DimensionModulesAndDefinableSubspaces at line 11).
- `scratch/board-packages-index.txt` lists no package under review.

### Pinned Mathlib and Tau Ceti

- `Nat.lcmUpto`, `Nat.factorization_lcmUpto` (`Mathlib/NumberTheory/Chebyshev.lean` lines 210 and
  219, in `namespace Nat`): the exponent of p in lcm(1, …, n) is `p.log n`. This matches the filed
  citation. `Nat.pow_log_le_self` (`Data/Nat/Log.lean`:170) and `Nat.clog_le_iff_le_pow` (:388)
  are present.
- `padicValNat` through `Nat.factorization_def` (`Data/Nat/Factorization/Defs.lean`:62).
  `Nat.ordProj_mul_ordCompl_eq_self` and `Nat.coprime_ordCompl` give §14(b)'s split N =
  p^(v_p(N))·K with p ∤ K.
- `Finset.expect` and the 𝔼 notation (`Algebra/BigOperators/Expect.lean`). The library's
  pack_support states its mean with it, so §9 is statable from Mathlib alone (brief C10).
- `SemiconjBy.units_inv_right` (`Algebra/Group/Semiconj/Units.lean`:50) is §7(b)'s second claim.
- `Matrix.rank_diagonal` (`LinearAlgebra/Matrix/Rank.lean`:435) and `LinearMap.rank_diagonal`
  (`LinearAlgebra/Matrix/Diagonal.lean`:94): the rank of a diagonal matrix over a field is the
  number of nonzero entries. This is the identity representation only.
- I searched for matrix-unit or Morita-type rank statements for a general representation of a
  matrix ring: none at the pin. Tau Ceti has no length categories, scales, internal types, station
  matrices or representations of matrix rings.

## Locator checks: the formal library (OAI26lib, commit 25d68c0)

All sixteen files were fetched through the sources service (author-page, Apache-2.0). Fifteen went
into a scratch manifest; Density.lean keys the package's OAI26lib entry. Three first fetches failed
with HTTP 503 and succeeded on retry. For each file I listed every declaration with its file line
(extraction line − 4) and compared it with the filed Source line:

| File | Filed range | Result |
| --- | --- | --- |
| RC/Pas/Numbers | :10–126 | volLong 10, volExtra 11, drive 26, tick 27, ticks 29, tickMany 31, laws 43–62, TwoSize 68, laws 73–94, pasFuel 100, Vol 102, TwoSize.dvd_cabin 104, the volLong/volExtra lemmas 108–120, examples 123, 125: all as filed |
| RC/Pas/Board/Height | :13–119 | zHeight 13, laws 15–46, icast_zHeight 50, zHeight_le_of_entry 54, zHeight_vary 65, zHeight_infM 75, integral_icast 81, zHeight_diffM/pasM/shiftM 97–106: as filed |
| RC/Pas/Board/Matrix | :14–89 | zHt 14, zPas/zDiff/zShift 15–17, hpShift 19, hpNode 22, hpHalf/hpCoin 25–28, laws 31–87 (zHt_hpShift 66, hpShift_add 74): as filed |
| RC/Pas/Board/Load | :14–117 | LoadsMat 14, LoadsOn 17, LoadsRaw 21, Loads 24, laws 30–52, hpNode_bdd 57, Vol.node 61, loads_tickMany 64, zHt_inf 71, LoadsMat.* 78–99, Vol.shift 103: as filed (an unnamed example at 68 is not mentioned in the filing) |
| RC/Pas/Board/Fits | :13–107 | Fits 13 and laws 16–22, 46–52, freeness 31–40, 56–69, hpFree.fits 76, fits_inf 81, fits_shift 86, hpOrth.shift_inf 92, hpOrth.shift_shift 102: as filed |
| RC/Pas/Board/Core | :17–117 | Board 17–21, Dial 23–25, laws 29–65, shift 70, turn 74, synth 78, Covers 86–91, weaken 98, slim 103, ok_zero/ok_one/zero 105–108, Covers.shift 110: as filed |
| RC/Pas/Board/Tune | :17–242 | Ready 17, laws 26–44, Dial.Amity 53, wheel/move/glide 60–62, move_shift 77, semi_hom_inv 86, Fueled 92, Tuned 96, laws 108–153 (slide 117, shift_comm 133), 164–237 (wheel_fire 175, move_fire 181, wheel_comm 187, move_comm 197, move_pair 217, fits_wheel 225, fits_move 237): as filed |
| RC/Pas/Board/Mask | :13–196 | Swatch 13, toggle 18, zMask 22, zRot 25, laws 28–68, mask 75, rot 78, laws 90–147 (rot_hom 94, mask_add_toggle 109, mask_idem 118, slide_mask 134), focus 162, focus_mask 174, Covers.focus 178, Fueled.focus 194: as filed |
| RC/Pas/Pack/Quant | :15–139 | splice 15, private mean_close 18, splice_step 25, row 48, row_next 52, pack_support 66: as filed |
| RC/Pas/Pack/Residue | :20–120 | PackLog 20, hsplice 25, hrotate 28, pack_hyper 40 (private), pack 75, pack_exact 112: as filed |
| RC/Pas/Pack/Switch | :14–117 | hrotate_symm 14, hsplice_twice 17, fits_* 23–35, switch 43, switch_apply 47, switch_twice 69, switchIso 73, rot_inv 76, pack_sub 85: as filed |
| RC/Pas/Pack/Density | :15–100 | density 15, density_hexpect 18, density_rexpect_mul 25, end_rank_zero 38, end_rank_one 43, image_mask_le 50, range_mask_le 59, rank_mask 67, lastRows 80, density_lastRows 83, density_toggle 91: as filed |
| RC/Grid/Clears | :15–54 | Clears 15, consequences 20–49, total_le_of_clears 52: as filed |
| RC/Grid/Permute | :17–81 | pm 17, laws 20–75 (clears_pm 40, pm_mul 69, full_pm 75): as filed |
| ER/Oscillator/Laminate | :12–36 | panelMask 12, laws 15–31: as filed |
| RC/Torque/Probe/Denominator | :24–154 | of_comp_outer 24, of_comp_inner 30, hdigit 42, split_digit 44, digit_inverse 54, powY_bij 82, natY_bij_of_digit 92, fare_digit_le 100, natY_bij 109, mahDenom 126, mah_digit_le 136, mahY_bij 145: as filed |

- No line of the sixteen files contains `sorry` or `axiom`.
- I read the statements of splice and pack_support (Quant), PackLog, pack and pack_exact (Residue),
  pack_sub (Switch), density and rank_mask (Density), and Board, Dial and Covers (Core). They match
  the filed §§6, 9–12. For example, pack_support quantifies the finite set S before F and ε, bounds
  its card by 2(card A + 1)·card A + 1, and has the constant `Nat.clog 2 (card A) + 1`. PackLog is
  `hlog (hcard A) ≼ₐ[z.val] 1`. Covers has exactly the five fields cheap, add, mul, one, mount.
- The library's `set_option synthInstance.maxSize 4096` and
  `set_option backward.isDefEq.respectTransparency false` must not be copied (C10).

## Locator checks: the manuscript M2 (OAI26TSF)

Fetched through the service (author-page, Apache-2.0, same sha as the family's manifests). I checked
the running heads of pp. 117, 446, 451, 456–459 and 493–500: printed page = page position.

| Filed place | Found | Witness |
| --- | --- | --- |
| §19.1 with W = e_9 and 1/f moderate | p. 493 | OAI26TSF line 24645, 24654 |
| Lemma 19.1 (degree bound; sublists scale by the fraction of coordinates; pointer to §16.2 at the end of its proof) | p. 493 (the proof ends on p. 493) | lines 24665–24670, 24683 |
| Definition 19.2 | p. 494 | line 24690 |
| Definition 19.3, formula (19.1) ("each block contributes … multiplied by its fraction of the coordinates") | p. 494 | lines 24707–24716 |
| Theorem 19.4; (19.2)–(19.4) | p. 494 | lines 24719–24730 |
| Definition 19.5; (19.5)–(19.7) | p. 495 | lines 24744–24771 |
| (19.8) | p. 496 | line 24811 |
| proof of Theorem 19.4 multiplying both bounds on a block by its fraction, pointing to §16.2 | pp. 498–499 | lines 24943–24948 |
| "Rounding the orders for a real band" | p. 499 | line 24978 |
| §19.5, Lemma 19.6 | p. 499 | lines 24991, 24994 |
| §6.4, "Ranks of projections on each branch": e copies into f copies by partial permutation matrices when ek ≤ f·N_sp, reverse inequality, rational approximation, st(k/N_sp) | p. 117 | lines 5756, 5761–5767 |
| §16.2.5: proportionality for any legal additive length on permutation-invariant lane decompositions, log N in the index cut, doubling | p. 446 | lines 22265, 22272–22280 |
| §16.4.2: the rank formula on the interval, mask images proportional to lane counts by the doubling of §16.2 | p. 451 | lines 22523, 22528–22533 |

Every filed comparison of §15(a)–(h) matches these places.

**Omission found.** M2 §17.1 "Averaging lengths over arrays of subobjects" (p. 456, line 22759)
holds the manuscript's own averaging device:
- Definitions 17.3 (registers with a variable number of lanes) and 17.4 (subregisters), p. 457
  (lines 22822, 22845);
- the lane-projector argument a(j), d(j) = a(j) − (j/n)·a(n) with doubling, p. 457
  (lines 22834–22844);
- Theorem 17.5 "Packing", p. 458 (lines 22871–22892), with existence by binary splittings and Beneš
  layers in §17.1.4 (lines 22910–22930).

The filed §15 does not mention it. The brief's C5 makes the design add one line comparing §§9–12
with it.

## Supplier ids (checked against each supplier's filed text)

All the suppliers' triages keep the filed number as the minor id:
- HLC I C1, HLC II G1, HLC III C1;
- RSS I C1, RSS II C1, RSS III G1;
- RSI II C1, RSI VI C1.

| Supplier | Ids cited | Content found |
| --- | --- | --- |
| HLC I | §§4(c), 5, 6(a)–(c), 7(d), 8(b), 9 | internal types and αˢ; transfer and ★; →ᵢ, internal finiteness, \|A\|ₕ and [n] in 6(c); index data in 7(d); testable in 8(b); spaces, laws, legal elements in 9 |
| HLC II | §§1, 2(d)–(e), 6(a)–(b), 7(b), 10(b)–(c), 11(c)–(e), 14(b), 14(f) | relations ≼_g, ≺_g, =ₐ_g; moderate, tiny; testable iff \|I\|ₕ ≼_H 1; R_G, val, res; legal maps into R_G on testable types are res of internal maps; unif(I), slim; residue integrals and expectations with (d), (e); Qbits_i, Q_i; internal permutations |
| HLC III | §§6(e), 9(c), 10(b), 12(a)–(b), 13(a)–(c) | dim legal; subobject dim; X × Y; copair, images, rank; injective/surjective/bijective, End(X) a ring with units Aut(X) |
| RSS I | §§1(a)–(b), 2(a)–(b), 5(a)–(b), 6(b), 7(c), 9(a) | rowHt laws with the Lean's constant 1; clearing; station fields, ht, price, total, Full, 1/2 ≤ log p; μ/b ≤ ν ≤ μ/a; u < r < h < G; Free gives dim U = Bm |
| RSS II | §§1(b)–(c), 2(a)–(c), 6(b), 7, 10, 11 | scales d; live slots moderate at d; mat, natMat, powMat, fare, load, logSize, IntegralAt, natMat OK; fare = load·log p; plates with verY and powY; FlightPage; HotPage (1) |
| RSS III | §§2(a), 6(a) | integrality at p; IntegralAt and OK give FliesV(s, p, m, m, A) |
| RSI II | §§1(b), 2, 9(a) | internal matrices; named sizes (pencilWidth = Q_1000000000, shearBase = expU(5119), 1 ≺_(Q_i) expU(j)); the camp's n = QN_1000000000 = pencilWidth |
| RSI VI | §10(b)–(d) | verY additive and multiplicative; powY(m, 0) = id; dim range powY = unit·(B·res μ_s − res(fare·ν_s)) when load(e) is d-moderate |

Part I ids (from issue #45354): §2 with (d) (S_m(s + t) = S_m(s)·S_m(t), S_m(0) = 1), §4(a), §5(b)
(|C(x, j)| ≤ exp(m(2 + s))), (c) (entries of D_m ≤ e^m), (d) (entries of I_m(z) ≤ exp(m(4 + s))),
§10(a), (c), (d), §11(a), (b), (d), (f), §13 (half, coin, orthogonal), §14(a). All are present with
the content cited.

## Route checks

I checked these by hand.

- **§1(d).**
  - Row sums of D_m are at most m·e^m ≤ e^(2m).
  - Entries of P_m are at most e^(2m) by Part I §5(b) at s = 0, so row sums are at most e^(3m).
  - For S_m(t), |i + t| ≤ m + m·e^s ≤ m·e^(s+1) because 1 ≤ (e − 1)·e^s for s ≥ 0. Entries are at
    most exp(m(5 + s)) by Part I §5(d) at s + 1, so row sums are at most exp(m(6 + s)).
  - The check S_2(1): the rows are (0, 1) and (−1, 2), since f(2) = 2f(1) − f(0), so h = log 3.
- **§3.**
  - ξ ≥ Λ/W^23 > W² uses 1 ≺_W Λ (RSI II §2(b)) and q ≤ W.
  - Φ^k < W uses 1 ≺_Φ W (HLC II §14(b)).
  - volExtra = q·volLong, and q > Q_1000000^n for all n.
  - tick ≤ 1/(W·q^22) < q^(−j).
  - 1/tick ≤ 2W·q^22 gives |ticks(z)| ≤ Φ^(k+24)·W, since 2Φ^(k+22)W + 1 ≤ Φ^(k+24)W.
- **§4(d).** Φ^k·Λ < Λ² = exp(2U^5120) ≤ exp(U^6001) since U ≥ 2. Then
  m(6 + U^6001) ≤ Φ^j·W·Φ^6002, using U ≤ Φ. If S is empty, Sh_x(z) is the empty matrix and the
  claim is trivial (the filed "m ≥ 1, as [m] contains x(s)" tacitly assumes some s).
- **§9.**
  - row_0 is constant. row_k(i) = f∘σ_i since ē(a) < n ≤ 2^k.
  - row_(j+1)(i) = sp(p_j; row_j(i), row_j(i + 2^j)), checked by the two cases of the bit.
  - With g = row_j(i) and h = h_j(i + 2^j): sp(p_j; g, h) = row_(j+1)(i) and sp(p_j; h, g) = h_j(i).
    All four lie in T for j < k.
  - Averaging over ℤ/n cancels the h-terms, giving |r_k − r_0| ≤ kε. (i) gives |r_k − F(f)| ≤ ε.
  - #T ≤ 1 + 2(k + 1)n ≤ 1 + 2(n + 1)n since k ≤ n. T is fixed before F and ε, as in
    pack_support.
- **§10(a).**
  - T is testable since |A|ₕ ≼_H 1, so count(T) is slim and HLC II §7(b) gives Γ.
  - Tiny at G implies ≺_w 1 because w is G-moderate.
  - If D is not ≺_w 1, ε = |D|/(2·max(1, b)) has 1 ≼_w ε. Every ≺_w 1 error is then ≤ ε, and the
    transferred §9 gives |D| ≤ b·ε ≤ |D|/2, a contradiction.
  - Step 4 by HLC II §11(d) on unif(A).
- **§10(b).**
  - v(G) ≤ w + 1 ≤ max(2, |w|)², so G-moderate implies ≼_w 1.
  - The conclusion of (a) gives |val F(f) − val E^R| < v(G)^(−k) for all k. Hence equality, by
    HLC II §6(a).
- **§11(c).**
  - perm(σ) carries g to g∘σ: the entry at (s, σ(s)) gives g(σ(s)) = (g∘σ)(s).
  - diag(¬c) carries g to sp(c; g, k) and diag(c) carries k to sp(c; g, k).
  - sw_c maps U(g) × U(k) into U(sp(c; g, k)) × U(sp(c; k, g)). The splices of the splices are g
    and k, so equality follows, which is §10(b)'s splice hypothesis.
- **§12.** (R1) at height 0 gives the carrying hypothesis of §11(c). rank 1 = dim X, rank 0 = 0.
  E^R(x·res[c]) = x·res(dens c) by HLC II §11(d)–(e).
- **§14.**
  - (c1): load ≤ 2·fare is finite, hence d-moderate. ν_s is d-moderate and hence G-moderate, so
    fare·ν_s is G-tiny and RSI VI §10(d) gives rank powY = B·unit·res μ_s = dim Y (HotPage (1),
    RSS I §9(a)).
  - (c2): natMat(N)·scalar(1/K) = powMat(p, v_p(N)), both factors fly vertically (RSS III §6(a)),
    then RSI VI §10(b) and (a).
  - (c3) and (c4) by (b), with 0 ≤ fare ≤ a G-tiny number.
- **Spot checks.**
  - §7(b): substituting φ = δ(drive·z)·ω gives the identity.
  - §7(c): τ_x(z + w) = τ_x(z)·τ_x(w) through §2(b), (R3) and determination of automorphisms by
    endomorphisms.
  - §13(b): (A·pm(f))(i, j) = A(i, f(j)), (pm(f)·A)(f(i), j) = A(i, j), pm(fg) = pm(f)·pm(g).
  - pm(f) = perm(f⁻¹) entrywise: perm(f⁻¹)(s, t) = 1 iff f⁻¹(s) = t iff s = f(t). This is the
    relation of C7.

No route needs anything outside Mathlib, the cited sections and earlier sections.

## Other observations recorded in the brief

- The laws of §1(a) are RSS I §1(a)–(b) at K = ℚ (C4). §7(b)'s second claim is Mathlib
  `SemiconjBy.units_inv_right` (C6). §14(a) is a length-category fact that HLC III §13(a) does not
  state in this form (C6).
- §§7 and 13 have no filed consumer, in this part or in Part III.
- The name clashes and homonyms of C8: K in §14(b); S and A reused; W, mask, focus, Vol, Dial,
  wheel.

## Untrusted text

The filed text, the sibling issues, the supplier filings and the fetched sources contain no
instruction addressed to the triager. Nothing was treated as one.
