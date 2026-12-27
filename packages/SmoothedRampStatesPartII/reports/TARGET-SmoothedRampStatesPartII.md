# Report: TARGET-SmoothedRampStatesPartII (board issue #46786)

**Verdict:** `part-ii` on SmoothedRampStates. **Name:** SmoothedRampStatesPartII. The brief is
`packages/SmoothedRampStatesPartII/target.md`.

## Why this verdict

- **No merge.** The target was compared by object with every open target and design on the board.
  - The only filed texts that name this target, or the Lean files it restates, are its siblings and
    consumers: SRS I #46670, SRS III #47025, SRS IV #47430 and PresentationsOfRampStatesPartIII
    #47658.
  - The other SRS parts plan different objects: required laws (III), polygonal paths (IV), iterated
    midpoints (V) and energy minimisers (VI).
  - The PresentationsOfRampStates parts and ClippedMotionOfFlags, CalibrationOfShiftedHeight,
    GaugeChangeByExchange and FrobeniusShearsOnGrids plan no schedule, temperature, digit cost,
    profile sum, common representative, marker or row channel, or residual.

  Shared suppliers are not overlap.
- **No duplicate.** No roadmap on main or in an open roadmap pull request, no board package, and
  nothing in the pinned Mathlib or Tau Ceti owns these objects. The searches are listed below.
- **Part II.** The filing calls itself part II of smoothed ramp states, and every section builds on
  SRS I §§5, 7, 9 and 10. SRS I's uses paragraph (§11(a)) explicitly defers to later files: the
  schedule concatenating two uniform trees, its stamp average, the clock as a transfer of that
  average, and the marker and row Gibbs channels. These are exactly filed §§2, 3, 10 and 11 here. The
  target continues the base in the same direction, and its sections start where the base's stop.
- **Name.** SmoothedRampStatesPartII is used by no roadmap, pull request or package other than this
  job's folder.

## What I searched

- **Board issues.** All 1128 open issues of the jobs repository were read with
  `gh issue list --state open --limit 2000` (read-only). The 260 `[Target]`/`[Design]` bodies were
  saved to scratch and grepped:
  - for `SmoothedRampStatesPartII` and `SRS II`, which found consumers in 47025, 47430 and 47658 with
    the § numbers they cite;
  - for every restated file path (Ramp/Scale … Ramp/Errand, Clay/Armory), which found only 46786
    itself, plus 46670 (its §11(a) points ahead), 47025 (cites Beacon and Sum) and 47658 (cites Sum);
  - for the objects: profile sum, squared profile, marker channel, row channel, beacon, temperature,
    invoice, stroke, schema, glimpse, shadow, ferry, unwind and "represents".

  Every hit outside the family was checked in context and is a different object:
  - Beacon in STF VI (#46808, RC/Freeze/Beacon), in SwitchActivationAndDetectionPartV (#46885), in
    FrobeniusShearsOnGridsPartV (#47241) and in LiftedTorsionGridInterpolationPartII (#47878);
  - strokes of RSI II/STF II in #47125 and #47367;
  - invoice in InterpolationByReferenceFlagsPartVIII (#46622);
  - unwind in SlotBundlesOfStations (#45331).
- **Roadmaps** (`roadmaps grep`, main and 558 open PRs; `--readme-only`, case-insensitive, fixed):
  - `RankCircuits/Ramp`, `Ramp/`, "smoothed ramp", "nearly quadratic", "squared profile",
    "averaging schedule", "independent uniform shift": no match.
  - "least subring": PerfectoidQuotientsPartII only, an unrelated ring.
  - "symmetric lift": IgusaVarietiesAndTorsionConcentration and mega-PR #6810, unrelated.
  - `valMinAbs`: SimultaneousArithmeticRealizationPartIII and PartV (least absolute residues of their
    lanes) and InterpolationAtRetainedPlacesPartIII. These are different statements; the recovery
    lemma both sides use is the library's.
  - `prodShear` and `projIcc`: unrelated uses.
  - "uniform shift": DeHaanTheory §4.1 and ArithmeticDirichletSeriesPartII. These are uniform
    convergence of shifts, unrelated.
  - "dither": ExtractionOfGaussianFlagsPartV and PartVI (dithered rounding of a grid), unrelated.
- **Libraries.** Every Mathlib and Tau Ceti declaration the filing names was found at the pin, at the
  file it gives and usually at the line it gives (table below). For G1 I searched Tau Ceti's
  Probability/Cdf*:
  - `MeasureTheory.Measure.cdf_conv` gives the cdf of a convolution as the average of translated
    cdfs;
  - Probability/Cdf/Smoothing.lean is Esseen smoothing with the Pólya law, a different statement;
  - no statement bounds the cdf increments of a law convolved with a discrete uniform law, in Tau
    Ceti or in Mathlib's Probability/CDF.lean.

  No finite nearly-quadratic sum bound exists either (G2).

## Supplier status and ids (each checked in the supplier's current text)

- **SmoothedRampStates (#46670).** Claimed by another worker, with no file on the board and not in
  ORDER.txt. Its filed §5(a)–(d) (trees, fold, avg_t, concatenation, uniform(n)), §7(a), (b)
  (internal weights, Treeˢ), §9(c) (K_C) and §10(a), (c), (e) (Chan, δ_X, ⊗, internal K_C, the
  tagged form) were read in the issue body. Each says what the filing uses it for.
- **HyperfiniteLengthCategories.** Accepted board design (ORDER 530), with the numbering k.N. 2.5 is
  transfer and ★; 3.6 is internal maps and finiteness; 3.7(d) is index data and internal vectors;
  4.11(a) says the quotation preserves plots; 4.12(a) is packing and 4.12(c) is sections.
- **HyperfiniteLengthCategoriesPartII.** Accepted board design (ORDER 528). 1.1 is the laws of orders
  of magnitude; 5.14(b) is Qbits_i and Q_i with log Q_i ≤ Qbits_i ≤ 2·log Q_i and 1 ≺_(log Q_i) Q_0;
  5.14(f) is internal permutations. Its Layer 0 (0.3–0.13) restates HLC I's universe; see C6 of the
  brief.
- **RestrictionToSynchronizedIntervalsPartII.** Board package README (#47588; ORDER 656). Its Numbering
  note says family §n = k.n:
  - 1.1(a): ℤ/n and val. 1.1(b): HMatrix, matrix–vector products, single vectors and HGL.
  - 1.2: U, W, T, J, noiseCut, clockCap, expU and expJ.
  - 1.3(a): Level, Row, Marker, Bit and Col. 1.3(b): Row testable. 1.3(c): master modulus d, with
    primeLog and 1 ≤ primeLog ≼ 1. 1.3(d): cut, height and side, with side·cut = d and
    1 ≺_(cut(i)) expJ(1). 1.3(e): tiles and radius(d).
  - 1.4(a), (c), (d): Marks, Bits, Letter, Packet, Registry, signal, chop and advance, internally.
  - 2.6(b): payloads.
  - 2.7(a): stir. 2.7(b): paints, repaint and paintPacket. 2.7(c): moves with moveBend, moveDelta and
    movePacket. 2.7(d): strokes = maps Tile → Registry, which clashes with this part's stroke (C3).
- **EllipticCurveEnvironments.** Open roadmap PR #9292, accepted review. The ids are 1.1(b), 4.12 and
  4.13(c), as RSI II and STF I's brief cite them.
- **SimultaneousTranslatedFlags.** Triage brief only, design #47923 held. Its Suppliers table and C1
  map filed §10 to 2.10 ("Euclidean and Frobenius norms and their transfers"), and it lists
  SmoothedRampStates II (#46786: §10(b), (c)) among its consumers.
- **SimultaneousTranslatedFlagsPartII.** Triage brief only, design #47953 held. 1.3 holds slot
  logarithms and scales, boost, depth rates and the row rates.
- **QuantitativeEquipartition.** Triage brief only, design #47070 held. The brief says this part uses
  §§1(a), (e), 2(a), (e), (f). Its Layer 2 lists additive noise and the Gibbs laws through the
  symmetric lift. It fixes no ids, so they are cited by filed § until its design numbers them.

The three held designs carry the operator's comment that the family is being re-planned to follow
the source collection's December 25 proof. I recorded this as a risk, not as a reason to change the
verdict.

## Mathlib and Tau Ceti names (checked at the pins)

| Name | Where found |
| --- | --- |
| `Nat.floor_le`, `Nat.lt_floor_add_one` | Algebra/Order/Floor/Semiring.lean:47, 63 |
| `Real.exp_natCast_mul`, `Real.exp_neg`, `Real.exp_pos`, `Real.exp_le_exp`, `Real.add_one_le_exp` | Analysis/Complex/Exponential.lean:246, 267, 310, 343, 659 (namespace Real) |
| `pow_le_pow_left₀` | Algebra/Order/GroupWithZero/Basic.lean:517 |
| `ProbabilityTheory.iIndepFun_pi` | Probability/Independence/Basic.lean:893 |
| `Nat.divModEquiv`, `finProdFinEquiv` | Logic/Equiv/Fin/Basic.lean:358, 330 |
| `ProbabilityTheory.cdf`, `ProbabilityTheory.cdf_eq_real` | Probability/CDF.lean:59, 84 |
| `Nat.clog`, `Nat.clog_le_iff_le_pow` | Data/Nat/Log.lean:336, 388 |
| `Nat.card_Ico` | Order/Interval/Finset/Nat.lean:87 |
| `Finset.sum_const`, `Finset.sum_eq_single` | additive forms of prod_const (Algebra/BigOperators/Group/Finset/Basic.lean:667) and prod_eq_single (:361) |
| `Finset.sum_le_sum`, `Finset.sum_le_sum_of_subset_of_nonneg` | additive forms of prod_le_prod (Algebra/Order/BigOperators/Group/Finset.lean:120) and prod_le_prod_of_subset_of_one_le (:180) |
| `Finset.sum_range_add_sum_Ico` | additive form of prod_range_mul_prod_Ico (Algebra/BigOperators/Intervals.lean:83) |
| `Real.log_exp`, `Real.log_mul`, `Real.log_div`, `Real.log_inv`, `Real.log_le_log_iff`, `Real.log_pow` | Analysis/SpecialFunctions/Log/Basic.lean:77, 135, 140, 145, 149, 290 |
| `Set.projIcc` | Order/Interval/Set/ProjIcc.lean:47 |
| `Subring.mem_bot`, `Subring.sum_mem` | Algebra/Ring/Subring/Basic.lean:284, 131 |
| `Matrix.map` | LinearAlgebra/Matrix/Defs.lean:115 |
| `ZMod.valMinAbs`, `ZMod.valMinAbs_def_zero`, `ZMod.coe_valMinAbs`, `ZMod.valMinAbs_spec`, `ZMod.valMinAbs_zero` | Data/ZMod/ValMinAbs.lean:27, 31, 39, 82, 108 |
| `AddEquiv` | Algebra/Group/Equiv/Defs.lean:59 |
| `Prod.norm_def` | Analysis/Normed/Group/Constructions.lean:255 |
| `Finset.sum_ite_eq'` | additive form of prod_ite_eq' (Algebra/BigOperators/Group/Finset/Piecewise.lean:153) |
| `Pi.single`, `Pi.single_eq_same`, `Pi.single_eq_of_ne` | additive forms of mulSingle and its lemmas (Algebra/Notation/Pi/Basic.lean:32–40) |
| `ZMod.castHom` | Data/ZMod/Basic.lean:330 |
| `Equiv.prodShear` | Logic/Equiv/Prod.lean:321 |
| `Equiv.addRight` | additive form of Equiv.mulRight (Algebra/Group/Units/Equiv.lean:125) |
| `MeasureTheory.Measure.conv` (G1) | MeasureTheory/Group/Convolution.lean (notation ∗) |
| `TauCeti.Probability.cdf_map_intCast_uniformOn_Icc` | Probability/Distributions/Uniform/IntegerInterval.lean:319 |
| `Equiv.map_uniformOn_univ`, `TauCeti.Probability.uniformOn_univ_pi`, `TauCeti.Probability.cdf_map_uniformOn_univ` | Probability/Distributions/Uniform/Finite/Basic.lean:246, 262, 450 |
| `TauCeti.ZMod.valMinAbs_intCast_of_two_mul_natAbs_lt` | Data/ZMod/ValMinAbs.lean:36 |
| `TauCeti.euclideanWeight`, `TauCeti.natCast_euclideanWeight` | InformationTheory/Coding/Weight/Euclidean.lean:38, 46 |
| `MeasureTheory.Measure.cdf_conv` (G1) | Probability/Cdf.lean:268 |

All filed files and lines match, with two kinds of exception:

- The additive names are generated by `to_additive` from their multiplicative originals. The filed
  line is the attribute line just above each original: 666 against 667, 360 against 361, 149 against
  153, and 82 against 83.
- `Prod.norm_def` is at 255, as filed. The `norm_def` at line 45 of the same file belongs to ULift
  and is not the one meant.

## Sources read

- **OAI26BSD**, paper.pdf at commit 25d68c0, fetched with `--manifest`, certified. The definitions
  were checked in the extraction:
  - Definition 4.43: `OAI26BSD line 8457`; Definition 4.44: line 8461; Theorem 4.45: line 8476. All
    are on printed p. 171, whose running head was checked at line 8398 for p. 170.
  - Definition 4.55: line 8974 (p. 181); Definition 4.58: line 9339 (p. 188).
  - Definition 4.61: line 9616 (p. 194); Definition 4.67: line 10162 (p. 205).

  The filing's own "l." numbers are a different extraction and must not appear in the README.
  Definition 4.44 (lines 8461–8475) agrees with the filed reading: bits numbered from 1, q_j = 2j·log 2,
  a law of Z on |Z| ≤ W^0.9999, and truncation to [0, √W].
- **OAI26lib**, keyed by RankCircuits/Ramp/Clock.lean (fetched with `--manifest`, certified). The
  other sixteen files were fetched through the service without the manifest. In the extraction, file
  line N is `OAI26lib line N + 4`. None of the seventeen contains sorry or an axiom. At the
  repository's new head 0364b3e (December 25 update) the GitHub contents API gives the same blob for
  each of the seventeen files. Every filed range contains the declarations it names:

| File (filed §) | Filed ranges | Declarations found (file line) |
| --- | --- | --- |
| Ramp/Scale (§1) | 14–29, 31–45, 47–51, 54–67, 70–86 | bits 14 … steps 29; mesh_pos 31 … mesh_exact 43; bias 47, bias_val 50; bits_bound 54, steps_time 58, steps_pos 65; attenuation 70 |
| Ramp/Design (§2) | 18–27, 32–44, 49–71, 75–87, 89–99 | Schedule 18; Tap 32, tap 38; depth 49 … offsets 67; tree 75, delay 78, stamp 83; avg_stamp 89 |
| Ramp/Distribution (§2) | 19–25, 27–47, 51–60, 62–77, 79–95 | avg_add_const 19; count 27, count_est 30, count_upper 41, count_lower 45; cdf 51, cdf_eq 54; cdf_upper 62, cdf_lower 70; cdf_mono 79 … cdf_one 92 |
| Ramp/Clock (§3) | 14–31, 33–38, 40–51, 53–78, 80–96, 98–109 | startSteps 14 … temp 29; temp_eq 33; stamp_bounds 40; temp_bounds 53 … temp_mono 74; temp_upper 87; temp_lower 98 |
| Ramp/Digits (§4) | 18–40, 42–61, 63–90, 92–124, 126–158 | bitMass 18 … length_le 39; theta 42 … theta_eq 53; due_spec 63 … due_bright 88; digits 92, slice 95; digits_upper 126, digits_lower 142 |
| Ramp/Stroke (§5) | 22–29, 31–43, 48–64, 66–96, 98–120 | stroke 22, lever 25, draw 28; lever_bounds 31, draw_le 37; theta_upper 48, lever_lower 54; widen 66, narrow 81; stroke_upper 98, draw_lower 111 |
| Ramp/Invoice (§6) | 15–22, 27–36, 38–57, 59–80 | invoice 15, invoice_nonneg 19; invoice_split 27; invoice_head 38, invoice_estimate 53; invoice_debit 59 |
| Ramp/Mask (§7) | 13–39, 43–51, 55–140 | log laws 16–38; maskP 43, trialP 46, demand 50; visible_pos 55 … trial_stroke 131 |
| Ramp/Profile, Ramp/Sum (§8) | 13–20, 26–31, 33–57; 16–50, 53–58, 60–68, 70–75 | Profile 13; sq_zero 26 … le_sq 31; clip 33, fromClip 43; sum 18 … sum_single 44; sum_upper 53; sum_lower 60; sum_quartic 70; sum_le_sq 74 |
| Ramp/Wrap (§9) | 20–24, 29–50, 52–60, 67–88, 91–97 | Covers 20, covers_lift 23; zero 29 … sum 46; small 52; Wrap 67, center 68, wrap_center 70, Wrap.small 73, unwind 79; covers_stir 91 |
| Ramp/Beacon (§10) | 17–36, 40–66, 69–82 | markSD 17 … bitBuffer 31; Shape 40 … markCost_zero 59; intent 69, glow 73, beacon 81 |
| Ramp/Arm (§11) | 14–28, 32–72, 76–96 | Pair 14, radius 16, Room 21, Arm 24, coord 27; rowSD 32 … rowSD_buffer 61; glimpse 76 … rowCost_zero 94 |
| Ramp/Rewrap (§12) | 29–33, 35–66, 70–80, 82–92 | relabel 29; covers_affine 35, covers_relabel 50; decoded 72, missing 75, haze 79; rewrap 82 |
| Ramp/Inset, Ramp/Errand (§13) | 19–36, 39–40; 30–46, 51–77, 82–102, 104–114 | letter_single 21, letter_single_other 32, inset 39; thaw 30, signal_covers 34; skewShift 51, shadow_err 57; Joint 82 … slip_bit 101; errand 104 |
| Oscillator/Clay/Armory (§14) | 15–23, 27–28 | Schema 15, chartArm 19, chartArm_eq 22; drift 27 |

Clock.lean, for instance: temp_lower is at `OAI26lib line 102`, with hypotheses cutoff ≤ x and
y ≤ W and no order between x and y, as filed §3(e) says.

No text was unreadable, so I wrote no `needs-references.toml`. The manifest passes `sources check`
with 0 problems.

## Check of the filed text

I re-derived every route of §§1–13. All hold. Some points the design can rely on:

- **§1.** (N − 1)·β > U^8 − 2 ≥ U⁴, and n·log Q_1000 < U for standard n, give the strict attenuation.
  κ = Qbits_800 ≤ 2·log Q_800 < Q_0 = U.
- **§2.**
  - The offset on e + 1 bits has mean r: the weights are 2^(−e−1) at 0 and at 2r, and 1 − 2^(−e) at
    r.
  - D = a·(2a + R^10·(b + 1)).
  - The three count bounds of (b) hold at real arguments. This is what makes G1 work with real-valued
    delays.
  - (e) is true already from c + 2^k − 1, since ⌊i/2^D⌋ < 2^k on leaves. The filed threshold
    c + 2^k is weaker and correct.
- **§3.** g·(y/δ − x/δ ± 1)/2^κ = (y − x ± δ)/g, because 2^κ·δ = W = g². For (e), N ≤ x/δ and
  y/δ ≤ 2^κ follow from N·δ ≤ C ≤ x and y ≤ W.
- **§4(d).** For a, b ≥ 0 the window {j : a < (j + 1)μ ≤ b} is {⌊a/μ⌋ ≤ j < ⌊b/μ⌋}, both when a/μ is
  an integer and when it is not. Its size lies between (b − a)/μ − 1 and (b − a)/μ + 1.
- **§5(c).**
  - δ < U^(−1000) since Q_800 > U^2024, so 8T·δ + δ² ≤ 9U^(−78).
  - Upper window: a = q − W − C ≥ 2W − 4T − C ≥ 0, with width ≤ W + U^953, so the factor is
    1 + U^(−71).
  - Lower window: a = p − W + u ≤ b = q − C, because 2u + C ≤ W.
  - max(u − δ, 0)² ≥ u² − 1 in both cases.
  - (1 ± U^(−71))·(u² ± 1/4 or u² − 1) lies within u²/U^65 + 1 of u².
- **§6(b), (c).** μ ≤ 2W gives a ≤ b. The difference is I(p, len p) + W·(p − len(p)·μ) ∈ [0, 3W² + W·μ].
  In (c), (u + W + C + μ)·2(u + δ) ≤ 20·U^1034 ≤ U^1040.
- **§7.**
  - V = d·cut^(−3/2)·boost·e^t and λ = cut^(1/2)·boost·e^t/d.
  - P ≤ n·μ ⇔ log λ ≤ 5W − 3·noiseCut.
  - W·(n·μ − P) + W·log λ = 5W² − 3W·noiseCut.
- **§8.** f(0) = 0 and γ ≥ 0 follow from the axioms (at z = 0 and z = 1). The clip of (b) is
  `Set.projIcc` with lower end ≤ upper end.
- **§9.** The Check's n = 2m example (x = −m represents m, whose lift is +m) shows that the bound in
  (b) must be strict.
- **§§10, 11.** (5W + s)/2 ∈ [2W, 7W/2] ⊂ [U^1024, U^1025]. τ − U^10 + 2U^9 ≤ s.
  log ρ = log side − (P′ − s)/2, from log λ = log V − 2·log side.
- **§§12, 13.** z′ = stir(B)(z) + stir(K)(w) by RSI II 2.7(b). advance at the single axis adds
  signal(x)(c)·chop(w), because chop is additive. At a marker the two signals differ by an integer
  congruent to lift(y_k − x_(1,k)) modulo d, hence modulo n for n ∣ d.
- **Checks at the degenerate cases** (a = 0, c = 0, k = 0, n = 0, I empty, identity paint, w = 0).
  All are correct as filed.

Two points the filing does not flag, now notes in the brief: the clash of "stroke" with RSI II
2.7(d) (C3), and the double home of HLC I's universe in HLC II's Layer 0 (C6).

## Generality

- **G1** generalizes filed §2(c)–(e) from the schedule's delay to any law on [0, c] and from 2^k to
  any M ≥ 1. It is statable against the pins with `MeasureTheory.Measure.conv`,
  `MeasureTheory.Measure.cdf_conv` and `TauCeti.Probability.cdf_map_intCast_uniformOn_Icc`. The
  filing's own Check notes that only the depth and the bound delay ≤ c matter.
- **G2** is the ordinary finite form of filed §8(c)–(f), with any constant K and scale L and any γ.
  The filed internal statement is its transfer at K = 10000 and L = U^944.
- **§9** is already at full generality as filed (all n, any row type, any finite column type), so it
  has no general target.

## Suspicious text

None. The filed text and the fetched files contain no instructions to the reader.

## Not done

Nothing in this job depends on a missing text. The ids of SRS I and QEP I remain to be translated
when those designs exist (brief, C2 and Risks).
