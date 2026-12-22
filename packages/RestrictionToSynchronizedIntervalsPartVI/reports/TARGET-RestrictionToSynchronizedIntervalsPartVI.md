# Triage report: TARGET-RestrictionToSynchronizedIntervalsPartVI (board issue #42332)

**Verdict:** `part-ii`, with the name RestrictionToSynchronizedIntervalsPartVI and the base
RestrictionToSynchronizedIntervals (Part I of the family, triaged `design`). It merges with
nothing and duplicates nothing.

The brief is `packages/RestrictionToSynchronizedIntervalsPartVI/target.md`. It has:
- conventions C1–C8;
- two general targets: G1 (every air with AirPage, in place of the Lean's chosen air) and G2
  (sums of two units in semilocal rings with no residue field of two elements);
- the standard forms for `Suggested.lean` (C8);
- the consumer census and risks R1–R6.

## What I read

- **The filing.** The whole filed text, `packages/RestrictionToSynchronizedIntervalsPartVI/filed.md`:
  §§1–18, "Why it matters", "Known sources", the licence.
- **The family.**
  - Part I's brief and report (`packages/RestrictionToSynchronizedIntervals/`, on board main).
  - The triage briefs of Parts II and III, read from the heads of board PRs #43234 and #43235.
  - The full filed text of Parts IV, V, VII and VIII (#42330, #42331, #42333, #42334), read from
    the board issues. I took the census of their citations of this part from that text.
- **Suppliers, at the cited sections.** I read the filed text of:
  - HLC I §5; HLC II §§6, 7(d), 8(e), 13(e), 14; HLC III §§6–9, 12–14;
  - RSS I §§8–11, 17–18, and its §9 with the addition A3 ("classical half");
  - RSS II's page sections §§8–15 and 19, with their clause numbers;
  - RSS III §§2–4, 6, 10, 12, with Rooted's clauses (1)–(10);
  - PL III §6 with (c);
  - Part V §§4, 6–10 and Part IV §7, from the issue texts.

  Every section and every page clause that the filing cites exists and holds what the filing
  says. Some details:
  - The highest clause numbers cited are within range: HotPage has 23 clauses, TrayPage 14,
    FlightPage 12, LensPage 12, DigitPage 13, AirPage 9, ColdPage 13 and SectionPage 9.
  - HLC II §13(e) is the monotone legal family on [0, n] that §§6(b) and 7(a) use.
  - HLC II §8(e) is the maximum that §8(c) uses.
  - RSS I §18(c) is the product rule for reductions that §1(d) uses.
  - RSS III §12(b)(2) is the existence of an air with AirPage.
- **Board briefs that name this part.** The consumer lists of RSS I, RSS II, RSS III, RSS IV, HLC
  I, HLC II and HLC III, and Part I's brief. Each names this part as a consumer or leaves it a
  file (HLC III leaves `BarSaturation` to it).

## Searches

**Consolidation (step 0).** I compared the target by object and by library file with every open
target and design on the board.
- *Library files.* I listed every `.lean` name in the filed text of Parts IV, V, VII and VIII and
  compared them with this part's 21 files. They are disjoint:
  - Part IV has 11 names, among them `Dense/{Echo, Ribbon, Harp, Bench, Rig, Sleeve, Trim}` and
    `Rebase/{MM, Peer}`.
  - Part V restates 23 other `Rebase` files and `VF/{Spiral, ArcSlot}`.
  - Part VII restates thirty other `Rebase` files. Its `Suffix.lean` (its §10) descends powers
    along rebasing and cites this part's §12(b); it is not suffix saturation.
  - Part VIII restates `Shuttle`, `Desk`, `Arrow`, `Ambient/Pool` and `Production`.
- *The rest of the board.* I searched every board `filed.md` and `target.md` for this part's
  files and objects. The patterns were the file names, `two_units`, `tree_zero`, `winddown`,
  `wind₂`, `knot₂`, `count₂`, `glaze(`, `spread_b`, `liftBill`, `peelCost` and "suffix
  saturation". The only hits were this family's scope paragraphs.
  - The RSS designs restate `RC/HX/{Roll, RollOps, Bar, BarDepth, BarExact}`, the pages and the
    gap calculus, but not `Rectangle/Fly`.
  - HLC III's brief assigns `BarSaturation` to this part.
- *Number-field neighbours.* I read the issue texts of EllipticCurveTorsorPoints I–II (#42643,
  #42644) and LocalDifferentsThroughEmbeddings I–II (#42586, #42587).
  - ETP II rounds in number fields with an adelic cost (`A/Round.lean`), a different statement
    from §4(b)'s lift modulo N with a kit bound.
  - All four cite PL III §6(c) for integral weak approximation, as §9(c) does.
  - None states §4(a), §4(b) or anything of §§1–3 and 5–17.
- *Other homonyms* are listed in the brief's C6: spread in Part III and Part IV, shadow(a) in Part
  VIII, table(A) in IARP III, rows in Part III.
- So there is no merge.

**Planned already (step 1).** I ran `roadmaps grep` over main and every open roadmap pull request.
- These found nothing: "suffix saturation", "free of bar", "slot binding", "lens binding",
  `glaze`, `knot₂`, "winding down", "interpolation tree", `liftBill|sepBill|gapBill`.
- "tree bound" found only unrelated tree bounds (SpectralPointsOfPlacedTensors, metric trees).
- `peelCost|Peels` found only the English verb "peels".
- "sum of two units" and "two units" found one use inside a route on main
  (HodgeTateLatticesAndLubinTateLogarithms README, for one ring) and otherwise only unrelated
  "two units" (unit maps, units of quadratic fields).
- "semilocal" found semilocal rings in other contexts, with no statement about sums of units.
- The name RestrictionToSynchronizedIntervalsPartVI is not in `open-pull-requests.md`, `roadmaps
  list`, main or the board.
- *Libraries.* I searched the pinned Mathlib and Tau Ceti:
  - for sums of two units (`two units`, `sum of two units`, `isUnit_add…`): only
    `Int.isUnit_add_isUnit_eq_isUnit_add_isUnit`, about ℤ;
  - for interpolation trees, suffix saturation and winding down: nothing.

  Neither library has the hyperfinite framework.

**Additions (step 5).** The filing asks no supplier for an addition.
- It cites PL III §6(c) for §9(c). I read that clause: its second sentence is exactly the
  integral weak approximation the route specialises.
- §12's Classification names "RSS §9's classical half". That is RSS I's addition A3 to
  ClassicalArithmeticCompletion after §3.41. I read A3's clauses (i)–(iv): lengths of modules of
  type (B^m), Nakayama, the criterion, exactness. They do not contain the kernel statement (a
  map between modules of type (B^k) whose image contains π^c·Y has kernel in π^(B−c)·X).
- That statement stays a comparison, with an optional standard form (brief C8, item 7). No
  addition is recorded, because the filing does not ask for one.

**Mathlib names used by the brief** (found at the pin):
- `Ideal.finiteQuotientOfFreeOfNeBot` (`Mathlib/LinearAlgebra/FreeModule/IdealQuotient.lean`, in
  namespace `Ideal`);
- `NumberField.Embeddings.card` (`Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean`);
- `exists_max_ideal_of_mem_nonunits` (`Mathlib/RingTheory/Ideal/Nonunits.lean`);
- `Ideal.quotientInfRingEquivPiQuotient` (`Mathlib/RingTheory/Ideal/Quotient/Operations.lean`);
- the instance `Finite (MaximalSpectrum R)` for Artinian rings
  (`Mathlib/RingTheory/Artinian/Module.lean`);
- `NumberField.house` (`Mathlib/NumberTheory/NumberField/House.lean`), which is the maximum,
  not its logarithm (C6).

## Sources and locators

- **OAI26TSF (M2)** and **OAI26BSD (M1)**: fetched through the service from the authors'
  repository at commit 25d68c0. Licence class author-page, certified. Printed pages equal page
  positions; I read the running heads.

  | Item | Extraction line | Printed page (running head line) |
  | --- | --- | --- |
  | M2 Theorem 16.13 "Slicing" | OAI26TSF line 22096 | p. 443 (line 22088) |
  | M2 §16.4 "Intersection lengths on invariant subquotients" | OAI26TSF line 22502 | p. 451 (line 22494) |
  | M2 §16.4.2 "Induced maps and bundles" | OAI26TSF line 22523 | p. 451 |
  | M2 §16.4.2, inverses of twists preserve the cut | OAI26TSF lines 22560–22561 | p. 452 (line 22543) |
  | M2 §16.4.3 "Restricting the local diagrams to invariant subobjects" | OAI26TSF line 22567 | p. 452 |
  | M2 §16.4.3, lifting basis matrices and local vertical matrices at an unramified prime | OAI26TSF lines 22605–22611 | p. 453 (line 22592) |
  | M2 §16.4.4 "Lengths of products and common quotients" | OAI26TSF line 22629 | p. 453 |
  | M2 §16.4.5, cokernel of a power on a station subband | OAI26TSF lines 22712, 22725–22729 | p. 455 (line 22699) |
  | M2 §17.3.2 and Theorem 17.15 "Matrix invariance, Dense" | OAI26TSF lines 23331–23332 | p. 467 (line 23295) |
  | M2, the factor (q + 1)/q per replaced variable | OAI26TSF lines 23379–23383, 23439 | pp. 468–469 (line 23393) |
  | M2 §18 "Simultaneous degree bounds by minimax" | OAI26TSF line 23772 | p. 476 (line 23752) |
  | M1 §3.7 "Uniform degree bounds on a common interval" | OAI26BSD line 4246 | p. 86 (line 4212) |
  | M1 Theorem 3.80 "Final restriction theorem" | OAI26BSD line 5046 | p. 102 (line 5018) |
  | M1 §3.7.5 and the proof of Theorem 3.80 | OAI26BSD lines 5068–5069 | p. 103 (line 5067) |

  Every filed title matches the PDF. The filed comparisons (1)–(5) of §18 describe the text
  correctly:
  - (1) the lifting paragraph of §16.4.3 assumes an unramified prime;
  - (2) §16.4.2 says that inverses of twists preserve the cut by equality of fine lengths;
  - (3) the title of §16.4.4;
  - (4) the cokernel of a power on a station subband, in §16.4.5;
  - (5) the (q + 1)/q factor in the proof of Theorem 17.15.
- **OAI26lib.** The package manifest keys it by `ER/Rebase/Global.lean`. The other 20 files were
  fetched one per scratch manifest (not committed), and none was refused. File line = extraction
  line − 4. Every filed Source range contains its declarations, and no file contains `sorry` or
  an axiom. The declaration lines:

  | File (lines) | Declarations at their file lines |
  | --- | --- |
  | `ER/Rebase/Toll` (133) | codim_ker 18, toll 24, toll_ker 26, toll_image 30, row 52, row_ker 54, air 62, breeze 63, row₂ 66, Sync.row 77, row_sync 87, fly₂_branch 127 |
  | `ER/Rebase/Shadow` (65) | shadow 17, MM_push 27, shadow_push 43 |
  | `ER/Rebase/Wind` (98) | wind₂ 17, flies_cleared 24, air_vertical 32, air_power 36, wind₂_zero 40, wind₂_add 44, wind₂_deep 50, exists_stop 77 |
  | `ER/Rebase/SplitKit` (105) | trunc_entry 18, fieldCost 35, peelCost 37, liftPow 40, ok_liftPow 43, Peels 50, peel_step 54, peel_chain 83, cheap_peel 97 |
  | `ER/Rebase/Global` (126) | leak_pad 23, winddown 29, branch₂ 69, Sync.branch₂ 79, Sync.ver₂ 119 |
  | `ER/Rebase/Count` (104) | flies_mask 20, count₂ 30, flies_nat 34, count₂_one 41, count₂_add 45, count₂_stable 53, count₂_inj 70, count₂_sub_inj 85 |
  | `ER/Rebase/Arbor` (147) | Card 20, table 25, grow 35, Leaf 85, level 87, size_leaf 91, OKs 106, OKs.okLocal 108, Params.grow 113 |
  | `ER/Rebase/TreeZero` (121) | tree_zero 18, depth 41, degree 42, Nodes 43, Fork 44, degree_pos 46, room 76, modest 87, small 91, level_bounds 95, Arbor.zero 101 |
  | `ER/Rebase/Worlds` (103) | cleared 38, cleared_line 46, cleared_branch 62, cleared_worlds 72 |
  | `ER/Rebase/Approx` (61) | approximate_digit 14, approximate 30, cleared 49 |
  | `ER/Rebase/Sky` (101) | liftBill 17, seat_liftBill 19, Sky 31, sky_cleared 39, sky_pow 43, sky_res 48, climb 54, fly_sky 75, twist_pow 80, fly 88 |
  | `ER/Rebase/Spread` (117) | spread_anti 18, spread_roll 28, restrict_bot 42, mass_bottom 47, empty_sync 50, spread 65, amount_nonneg 70, split_spread 74, exact_if_spread 97 |
  | `ER/Rebase/Joint` (141) | free_projected 21, sub_saturation 32, ratioBands 54, bands 60, half_joint 71, arc_free 92, joint 106 |
  | `ER/Rebase/Layer` (117) | res_lo_ker 20, res_lo 34, layer 58, free_layer 68, angle 87, layer_gap 96 |
  | `ER/Rebase/Slope` (91) | slope_interval 14, low_slope 45 |
  | `ER/Rebase/Glaze` (99) | angle_bound 19, glaze 65, glaze_mono 69, hi 80, dim_glaze 89 |
  | `ER/Rebase/Ratio` (129) | tilt 22, pow_half 46, res_pow 52, change_half 59, ratio_bound 74, pow_cost 112 |
  | `ER/Rebase/CropGap` (73) | crop_gap 19, wind_gap 59 |
  | `RC/SQ/Units` (97) | two_units 18, Trunc 47, finite_trunc 51, trunc_lift 60, Agrees 85, agrees_quo 89 |
  | `RC/Rectangle/Fly` (183) | changeY_self 25 … dim_powY 174 (29 declarations, the filed list) |
  | `RC/HX/BarSaturation` (109) | suffix_index 20, ker_suffix 30, proj_rollIm 35, preimage_suffix 41, saturation 62, saturated_preimage 85, tiling 94 |

  I read these statements in full and compared them with the filing:
  - `two_units`: `[CommRing R] [Finite R]`, `IsUnit (2 : R)`;
  - `winddown`;
  - `tree_zero` and `Arbor.zero`;
  - the seven declarations of BarSaturation;
  - `air`, `breeze` and `row₂`.

  Each matches the filed statement.
- **The chosen air.** `air` (Toll.lean line 62) is defined as `(Rooted.has_air).choose`, and
  `breeze` is its `choose_spec`. These are the only choice-based definitions among the 21 files;
  the other `choose`s are tactic steps inside proofs (SplitKit, Approx). This is the ground for
  G1 and C3.
- No `needs-references.toml` was written: every text needed was read legally.

## Consumer census

From the filed text of each target:
- **Part VII** (#42333): §§1, 1(c), 1(d), 2, 6, 10, 10(d), 11, 11(d), 12(b), 13, 13(b), 14,
  14(c), 15, 15(e), 16, 16(b), 16(d), 17(b). Every one exists in the filed text here.
  - It uses the air of z that Rooted provides ("the chosen air") and descends its maps to the
    rebased plates (its §§12(b), 13). This is an instance of G1.
- **Part VIII** (#42334): no citation. It names this part in the family's Scope only.
- **Parts I–V**: no citation. Part V's Scope describes this part in prose; its routes do not
  cite it.
- **Outside the family**: none. InternalWeakCurves I–II (#42777, #42778) cite Part I only. The
  supplier briefs list this part as a consumer.

The filed "Why it matters" says "Part VII uses §§1–3, 6 and 10–17". Part VII's text cites §§1–2,
6 and 10–17 directly; §3 reaches it through §17(b) (wind₂). §§4, 5, 7, 8 and 9 are used only
inside this part, and §4(a) is used nowhere (R3).

The supplier briefs' consumer lists for this part match the filing with two small gaps, which I
recorded in Suppliers:
- RSS II's list lacks §14 (DigitPage (3), (6));
- RSS III's lacks §6(c), and PL III's brief does not list this part.

## Checks of the filed mathematics

Done by hand. No error was found.
- **§4(a)** (also the Lean). Finite R gives n < m with (a − 1)^n = (a − 1)^m. With
  u = 2(a − 1)^(m−n) − 1, a maximal ideal I containing u(a − u) leads to a contradiction:
  - if a ≡ 1, the product is ≡ −2 ≠ 0, since 2 is a unit;
  - otherwise (a − 1)^(m−n) ≡ 1, so u ≡ 1 and a − u ≡ a − 1 ≢ 0.
- **G2.** Residue fields with at least three elements allow u_i ∉ {0, ā} in each. The Chinese
  remainder theorem gives u, and u, a − u lie in no maximal ideal. In 𝔽₂, 1 is not a sum of two
  units, so the hypothesis is needed. A finite ring with 2 a unit satisfies it.
- **§4(c).** Apply (b) with N = p^(n+d). The house bound becomes log[K:ℚ] + cost(k) + (n + d)·log p.
- **§6(b)** (also the Lean).
  - First, p(i)(V) ≤ V for moderate i, by HLC II §13(e) applied to D(p(i)V, V).
  - Then p(i)f(i)(x) = p(i)t(x) + p(i + 1)f(i + 1)(x) with p(i)t(x) ∈ V. So §6(a) gives a
    non-increasing leakage, which ends at D(⊥, V) = 0 since p(n) = 0.
- **§7(b).** count₂(i) − count₂(j) = count₂(i − j) for i > j, by additivity, and that map is
  injective.
- **§8(c)** (also the Lean `tree_zero`). Take i maximising w·f and suppose f(i) > 0. Then
  (w(i) + 1)(N − 1)f(i) ≤ (w(i) + 1)Σ_t f(c t) = Σ_t w(c t)f(c t) ≤ N·w(i)f(i). So N ≤ w(i) + 1,
  against the hypothesis. The finite form of C8, item 5, has the same proof.
- **§12(b), tiling.** D(V, f Q) = D(V, range f) + D(V ⊓ range f, f Q), and
  V ⊓ range f = f(f⁻¹V). Also D(f f⁻¹V, f Q) = D(f⁻¹V, Q) because ker f ≤ Q, and
  f⁻¹V ⊔ Q = U ⊔ Q.
- **§13(a).** For T ≤ V, T ⊓ Q ≤ R gives D(T, Q) − D(T, R) = D(T ⊓ R, Q). This is monotone in T,
  so subtracting the cases T = V and T = U gives the claim. For the roll form,
  min(d⁺, B)·(v − u) ≥ d·(v − u) when d ≤ B.
- **§16(a), tilt.** Apply tiling to g with Q = range a, and to a with Q = range f. Then
  g(range a) = a(range f) gives D(V, range g) = D(U, range f). The three half-bar hypotheses are
  exactly the ones tiling needs.
- **§3(d).** With bar³ ≤ k ≤ bar³ + 1: fare(p, k·n) = k·log p ≥ bar³/2 ≥ bar², using
  log p ≥ 1/2 and bar ≥ 2.
- **§1(d)** (the dimension count) and **§9(b)** (the tree applied to the pencils
  A + count₂(t)∘M with z = fly₂(mask σ), n = 0). I followed both against Part III §2(d) as Part
  III's brief states it, and against §§7–8 here.

## Why `part-ii`, and the bindings

- **No duplicate and no merge.** Nothing on main, in an open roadmap pull request, on the board
  or in the pinned libraries states this part's objects. Its library files are disjoint from
  every other filing's. The overlaps found are citations (Part VII), supplier boundaries that the
  suppliers' briefs already settle (HLC III, RSS I–III), homonyms (C6) and neighbours (ETP II's
  rounding).
- **Part II.** The part continues the family whose Part I was triaged `design`. Following the
  family's other triages (Parts II and III), the Base is Part I.
- **G1.** The Lean's air is a choice, and the gate refuses choice in definitions. Every route
  uses only AirPage of that air, so every statement holds for every air with AirPage. The filed
  forms, and Part VII's citations, are the instance.
- **G2.** §4(a) is the finite case of a classical fact with a two-line proof from Mathlib's
  Chinese remainder theorem. It is statable at the pins, and the library has it nowhere.
- **C8.** No headline is statable at the pins. `Suggested.lean` gets G2 and standard forms of
  §§4(a), 4(b), 6(a), 8(a), 8(c), 13(a) and, optionally, the classical half of §12(a).

## Suspicious text

None. No fetched page, filing, brief or library file contained an instruction to run commands,
contact services or change how the job works.
