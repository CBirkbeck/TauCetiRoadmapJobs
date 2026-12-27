Verdict: part-ii
Name: SmoothedRampStatesPartII
Base: SmoothedRampStates
Owner: none

# Smoothed ramp states, Part II: the averaging schedule of the ramp and its temperature, digit costs, sums of nearly quadratic profiles, the marker and row channels, and residuals under repainting and registry shifts

## Scope

This is Part II of SmoothedRampStates (SRS I, board target #46670, claimed; no brief or design on the
board yet). SRS I plans description budgets, averages over weighted binary trees (its §5), internal
trees (§7) and internal Gibbs channels (§§9–10). Its own uses paragraph (§11(a)) says that the
schedule, its stamp average, the clock and the marker and row channels come later. This part
supplies them and starts where SRS I stops. Parts III–VI of the family are separate filed targets
(#47025, #47430, #47528, #47626) and plan other objects: required laws, polygonal paths, iterated
midpoints and energy minimisers. None of them restates anything planned here.

**What it owns** (filed §§1–14):

- §1, the constants of the ramp: κ = Qbits_800, the mesh δ = W/Q_800, the gain g = U^512, the span
  L = U^944, β = δ/L, the cutoff C = U^952, N = ⌊C/δ⌋, and the attenuation (1 − β)^(N ∸ 1) ≺_(Q_1000) 1.
- §2, an ordinary averaging schedule on the naturals: taps, offsets, depth, delay and stamp on the
  tree uniform(D)·uniform(k), the counting function count(n, x), and the distribution function H of
  the stamp with its increment bounds.
- §3, the internal schedule of the ramp, the scaled stamp st and the temperature Θ(x) = g·H(x/δ).
- §§4–7, digit costs:
  - digits, prefix lengths and the weighted digit sums ⟨f⟩_n with their window bounds (§4);
  - stroke, lever and draw (§5);
  - the invoice I(p, n) (§6);
  - the mask parameter P(t), the trial parameter P′(t) and the demand A(t) of a row (§7).
- §8, profiles (nearly quadratic squared profiles) and their sums over internal types with index data.
- §9, "x represents z": membership of (z, x) in the least subring of ℤ/n × ℝ, its closure
  properties, the recovery of the symmetric lift, and the internal center and unwind.
- §§10–11, the marker channel and the beacon (with σ(s), shapes and marker costs), row coordinates,
  arms and the row channel (with ρ(t, s)).
- §12, marker residuals under repainting (ordinary (a), internal (b)).
- §13, row residuals under a registry shift on one axis (ordinary (a), (b), internal (c)).
- §14, schemas (internal sections of arms over rows), chart and drift.

**What it does not own.** It owns nothing in the filed "Owned elsewhere" paragraph. That covers the
Mathlib and Tau Ceti declarations listed under Suppliers and the framework of the family: transfer,
★, internal maps, index data, legality, packing and sections (HLC I); scales and the sizes Q_i
(HLC II); the rack, packets, registries, signal, chop, advance, payloads, stir, paints and moves
(RSI II); laws, channels, Gibbs laws, additive noise and symmetric lifts (QEP I); real casts and
Euclidean norms of internal arrays (STF I); slot scales and the rates of rows (STF II); grids,
environments and the auxiliary prime (ECE I); trees, tree averages and internal channels (SRS I).
Filed §15 (uses, and the comparison with the manuscript) carries no status. It becomes the README's
"Downstream consumers" and "Relation to the manuscript".

**Notes for the design** (each checked; report, "Check of the filed text"):

- **C1, ids.** The consumers cite this part by filed §N(x): SRS III cites §§1, 3, 7, 7(b), 7(d), 8,
  8(c), 10(b), 13(c) and 14; SRS IV cites §§1, 1(a), 8 and 8(b); PresentationsOfRampStatesPartIII
  cites §§8, 8(c) and 8(d). So the minor id of each section is its filed number and every clause
  letter is kept: section N is k.N(x), with k its layer. The filed order is consistent with the
  dependencies: each section needs only earlier ones, and §8 needs only §1. Here is a layering by the
  mathematics that keeps it:
  - Layer 1, the ramp scale and the temperature: 1.1–1.3. 1.2 is ordinary.
  - Layer 2, digit costs: 2.4–2.7.
  - Layer 3, nearly quadratic profiles: 3.8.
  - Layer 4, common integer representatives and the two Gibbs channels: 4.9–4.11.
  - Layer 5, residuals under repainting and registry shifts, and schemas: 5.12–5.14.

  No layer is named after a chapter of a source.
- **C2, supplier ids.** The filed text cites its suppliers in the family's §k numbering. Translate
  each citation once, to the ids in the Suppliers table below. Every translated id was checked to
  exist with the content the filing cites. One exception: QEP I and SRS I have no fixed ids yet, so
  cite them by filed § until their designs number them.
- **C3, words that clash.**
  - *stroke* (§5, a squared change) is not the stroke of RestrictionToSynchronizedIntervalsPartII
    2.7(d) (a map Tile → Registry). The filing does not flag this clash; say it where stroke is
    defined.
  - The filing already separates *radius* (§11) from RSI II 1.3(e) radius(d), and separates val and
    coord from SRS I's.
  - *beacon* is unrelated to the Beacon structure of SimultaneousTranslatedFlagsPartVI (filed §6
    there). *invoice* is unrelated to the invoice of InterpolationByReferenceFlagsPartVIII.
- **C4, what `Suggested.lean` can state.** The internal statements are transfers along HLC I's
  stage-system ultrapower, which the pinned Mathlib and Tau Ceti do not have. These include the
  headlines §§3(d), (e), 5(c), 7(c)–(g), 8(d)–(f), 12(b) and 13(c). The ordinary statements beneath
  them can be stated against the pins, with simple definitions:
  - G1 and G2 below;
  - §2(b)–(e), with the tree average written as the uniform mean 2^(−n)·Σ_(i<2^n), which is
    SRS I §5(d);
  - the finite window bound behind §4(d), for n ∈ ℕ, real μ > 0, 0 ≤ a ≤ b ≤ n·μ, v ≥ 0 and
    f : ℕ → ℝ;
  - §9(a)–(c): `Subring.mem_bot`, `ZMod.valMinAbs`, `TauCeti.ZMod.valMinAbs_intCast_of_two_mul_natAbs_lt`,
    and `Matrix.map` with `Matrix.mulVec` for stir on vectors;
  - the shear identification of §13(b) (`Equiv.prodShear` with `Equiv.addRight`).

  §12(a) and §13(a), (b) use RSI II's rack, packets and repaint, so they wait for that roadmap's
  Lean. No sorry'd data and no `set_option`.
- **C5, statuses.** The filing marks every section T1 and keeps "written here" for:
  - §2(f) and §10(d);
  - the last sentence of §11(b);
  - the identifications with the Euclidean weight (§§9–11), with `Set.projIcc` (§8(b)), with the
    least subring (§9) and with `Equiv.prodShear` (§13(b));
  - the remarks after §§3(e), 12(b) and 13(c).

  Keep those marks. The restated declarations exist, without sorry or axiom, at the Source lines the
  filing gives (report, table). Cite them by file and declaration name, not by line.
- **C6, HLC I versus HLC II Layer 0.** HyperfiniteLengthCategoriesPartII's accepted design restates
  HLC I's universe (transfer, internal maps, arithmetic, legality, packing) in its Layer 0 (0.5–0.12).
  It did so because HLC I had no design then. HLC I now has an accepted design owning these at 2.5,
  3.6, 3.7, 4.11 and 4.12. Cite HLC I, the owner the filing names, unless the merge order says
  otherwise at design time.

## Final targets

The ids are those of C1. Each filed headline stays a final target as filed. Definitions are those
of the filed sections.

1. **The temperature** (filed §3(c)–(e); 1.3(c)–(e); RC/Ramp/Clock.lean, temp_bounds, temp_zero,
   temp_full, temp_mono, temp_upper, temp_lower):
   - Θ is nondecreasing, with values in [0, g]. It is 0 below 0 and g from W + C on.
   - For x ≤ y, Θ(y) − Θ(x) ≤ (y − x + δ)/g.
   - For C ≤ x and y ≤ W, with no order between x and y, (y − x − δ)/g ≤ Θ(y) − Θ(x).
2. **The distribution function of a stamp** (filed §2(c)–(e); 1.2(c)–(e); RC/Ramp/Distribution.lean,
   cdf_eq, cdf_upper, cdf_lower, cdf_mono, cdf_bounds, cdf_zero, cdf_one). These are ordinary
   statements, for every schedule and all naturals k and c:
   - H(x) = avg_(uniform(D))(i ↦ count(2^k, x − delay(i))/2^k);
   - H(y) − H(x) ≤ (y − x + 1)/2^k for x ≤ y;
   - H(y) − H(x) ≥ (y − x − 1)/2^k for c ≤ x and y ≤ 2^k.
3. **Squared change and capped change** (filed §5(c); 2.5(c); RC/Ramp/Stroke.lean, stroke_upper,
   draw_lower). Let 3W ≤ p ≤ n·μ, q ≤ p and u = p − q ≤ 4T. Then
   stroke(p, q, n) ≤ u² + u²/U^65 + 1 and draw(p, q, n) ≥ u² − u²/U^65 − 1.
4. **Invoice and demand** (filed §6(b), (c) and §7(c)–(g); 2.6(b), (c) and 2.7(c)–(g);
   RC/Ramp/Invoice.lean and RC/Ramp/Mask.lean, invoice_estimate, invoice_debit, demand_estimate,
   demand_zero_price, mask_draw, trial_debit, trial_stroke):
   - For 2W ≤ p ≤ n·μ, |I(p, n) − W·(n·μ − p)| ≤ 4W².
   - For 3W ≤ p ≤ n·μ, q ≤ p and p − q ≤ 4·noiseCut, I(q, n) ≤ I(p, n) + U^1040.
   - For a row r of level i, n = height(i) and |t| ≤ clockCap:
     - |A(t) + W·log λ(t)| ≤ 10W² and |A(t) + W·log λ(0)| ≤ 10W² + W·|t|;
     - draw(P(t), P(t − u), n) ≥ u² − u²/U^65 − 1 for 0 ≤ u ≤ 4T;
     - I(P′(t), n) ≤ A(t) + U^1040;
     - |stroke(P′(t), P′(t − u), n) − u²| ≤ u²/U^65 + 1 for 0 ≤ u ≤ 4T.
5. **Sums of nearly quadratic profiles** (filed §8(c)–(f); 3.8(c)–(f); RC/Ramp/Sum.lean, sum_upper,
   sum_lower, sum_quartic, sum_le_sq). Take a profile with coefficient γ, γ − 1/2 ≺ 1, and an
   internal type I with index data. Then:
   - S(x) ≤ γ·|x|ₕ² ≤ |x|ₕ²;
   - (γ − 10000·m²/L²)·|x|ₕ² ≤ S(x) whenever |x_i| ≤ m for every i;
   - γ·|x|ₕ² − 10000·|x|ₕ⁴/L² ≤ S(x);
   - the additivity, symmetry and single-entry clauses of (c).
6. **Common integer representatives** (filed §9; 4.9; RC/Ramp/Wrap.lean, Covers and its closure
   lemmas, small, covers_stir, Wrap.small, unwind):
   - x represents z if and only if (z, x) = (i mod n, i) for an integer i;
   - the relation is closed under the ring operations, finite sums and integer matrices;
   - lift(z) = x whenever x represents z and |x| < n/2, and internally unwind(z) = x once |x|ₕ < n/2.

   The filed form is already at full generality: every n ∈ ℕ including 0, rows indexed by any type,
   and any finite column type.
7. **The marker and row channels** (filed §§10(a)–(c), 11(a), (b); 4.10, 4.11; RC/Ramp/Beacon.lean and
   RC/Ramp/Arm.lean):
   - σ(s) lies in [expU(1023), expU(1024)] for −W ≤ s ≤ 2W.
   - The marker cost is nonnegative and vanishes at z = marks(x). The marker channel and the beacon
     K_C ⊗ δ_(pack(glow_s)) are defined.
   - log ρ(t, s) = log side(i) − (P′(t) − s)/2 and ρ²·λ = σ²·expU(9).
   - For |t| ≤ clockCap and −W ≤ s ≤ 2W: expJ(5) ≤ ρ(t, s) and ρ(t, s)·expJ(5) ≤ side(i).
   - The row cost is nonnegative and vanishes at y = glimpse(x). The row channel is defined.
8. **Marker residuals under repainting** (filed §12(b); 5.12(b); RC/Ramp/Rewrap.lean, rewrap). For
   every marker k, (B·unwind(z) + haze)_k represents z′_k, and (B⁻¹·(unwind(z′) − haze))_k represents
   z_k.
9. **Row residuals under a registry shift on one axis** (filed §13(c); 5.13(c); RC/Ramp/Errand.lean,
   errand). slip(x, y₁)·center(l_ι) represents v′_ι − v_ι for ι = 1, 2.
10. **Schemas** (filed §14; 5.14; EllipticRank/Oscillator/Clay/Armory.lean, Schema, chartArm, drift).
    Schemas are the internal sections of r ↦ Arm(level of r). chart(a, r) is the evaluation of the
    section at r.

**General final targets**, stated beside the filed ones:

- **G1, smoothing a bounded law by an independent discrete uniform shift** (the general form of filed
  §2(c)–(e)). Let μ be a probability measure on ℝ with μ([0, c]) = 1, where c ≥ 0 is real, and let
  M ≥ 1 be a natural. Let ν_M be the real cast of the uniform law on {0, …, M − 1}, and put
  F = cdf(μ ∗ ν_M), the convolution being Mathlib's `MeasureTheory.Measure.conv`. Then:
  - F(x) = ∫ count(M, x − y)/M dμ(y);
  - F(y) − F(x) ≤ (y − x + 1)/M for x ≤ y;
  - F(y) − F(x) ≥ (y − x − 1)/M for c ≤ x and y ≤ M, with no order between x and y;
  - F is 0 on (−∞, 0) and 1 on [c + M − 1, ∞).

  The filing's own Check observes that (a)–(e) use only the depth and the bound delay ≤ c. Filed
  §2(c)–(e) is the case M = 2^k with μ the law of delay(i) under the uniform law on D-bit words
  (filed (e) uses the weaker threshold c + 2^k). The proof is the filed route with real delays:
  Tau Ceti's `MeasureTheory.Measure.cdf_conv` and `TauCeti.Probability.cdf_map_intCast_uniformOn_Icc`,
  then the three count bounds of filed §2(b), which hold at real arguments. No library or roadmap
  states it (report).
- **G2, nearly quadratic sums, ordinary form** (the statement whose transfer is filed §8(c)–(f)). Take
  a finite type ι, reals γ, K ≥ 0 and L > 0, and f : ℝ → ℝ even with 0 ≤ f(z) ≤ γ·z² and
  f(z) ≥ γ·z² − K·z⁴/L² for every z. Then γ ≥ 0, and for x : ι → ℝ with ‖x‖² = Σ_i x_i²
  (`EuclideanSpace ℝ ι`), S(x) = Σ_i f(x_i) satisfies:
  - S ≥ 0, S(0) = 0, S(−x) = S(x), S(Pi.single i z) = f(z), and S is additive on vectors with
    disjoint supports;
  - S(x) ≤ γ·‖x‖², and S(x) ≤ ‖x‖² when γ ≤ 1;
  - (γ − K·m²/L²)·‖x‖² ≤ S(x) when |x_i| ≤ m for every i;
  - γ·‖x‖² − K·‖x‖⁴/L² ≤ S(x).

  The filed constants K = 10000, L = U^944 and γ − 1/2 ≺ 1 are a special case.

## Suppliers

None of these is on main. The ids are those of each supplier's current README, design or brief.

| Supplier | Status | Filed citation → id |
| --- | --- | --- |
| SmoothedRampStates (SRS I, base) | board target #46670, claimed; no brief yet; not in ORDER | §5(a)–(d) trees, avg_t, t·s, uniform(n); §7(a), (b) internal weights and trees; §9(c) and §10(a), (c), (e) Gibbs channels, Chan, δ_X, ⊗, tagged form. Cite by filed § until its design fixes ids ("SmoothedRampStates plans"). |
| HyperfiniteLengthCategories (HLC I) | accepted board design; ORDER 530 | §5 → 2.5 (transfer, ★); §6(a), (c) → 3.6(a), (c); §7, §7(d) → 3.7, 3.7(d) (index data, ★ᵢ sums); §11(a) → 4.11(a); §12(a), (c) → 4.12(a), (c) |
| HyperfiniteLengthCategoriesPartII (HLC II) | accepted board design; ORDER 528 | §1(a) → 1.1(a) (≼, ≺); §14(b), (f) → 5.14(b), (f) (Qbits_i, Q_i; Perm) |
| RestrictionToSynchronizedIntervalsPartII (RSI II) | board package (#47588); ORDER 656 | §1(a), (b) → 1.1(a), (b); §2 → 1.2; §3(a)–(e) → 1.3(a)–(e); §4(a), (c), (d) → 1.4(a), (c), (d); §6(b) → 2.6(b); §7(a)–(c) → 2.7(a)–(c) (stir; paints, repaint, paintPacket; moveBend, moveDelta, movePacket) |
| QuantitativeEquipartition (QEP I) | triage brief; DESIGN #47070 held by the operator | §1(a), (e); §2(a), (e), (f). The brief lists this part as the consumer of exactly these. Ids follow its design. |
| SimultaneousTranslatedFlags (STF I) | triage brief; DESIGN #47923 held | §10(b), (c) → 2.10(b), (c) (real casts of internal integer matrices; the internal Euclidean norm) |
| SimultaneousTranslatedFlagsPartII (STF II) | triage brief; DESIGN #47953 held | §3(a), (c)–(f) → 1.3(a), (c)–(f) (τ, slotScale, boost, depthRate, rowRate, visibleRate, unitRate) |
| EllipticCurveEnvironments (ECE I) | open roadmap PR #9292 (accepted review); ORDER 93 | §1(b) → 1.1(b) (grids); §12 → 4.12 (auxiliary prime); §13(c) → 4.13(c) (environments) |

**Mathlib** (each checked at the pin, with the file and line the filing gives):
- `Nat.floor_le` and `Nat.lt_floor_add_one`; `Nat.clog` and `Nat.clog_le_iff_le_pow`.
- `Real.exp_natCast_mul`, `Real.exp_neg`, `Real.exp_pos`, `Real.exp_le_exp` and `Real.add_one_le_exp`;
  `pow_le_pow_left₀`.
- `ProbabilityTheory.iIndepFun_pi`; `ProbabilityTheory.cdf` and `ProbabilityTheory.cdf_eq_real`.
- `Nat.divModEquiv` and `finProdFinEquiv`.
- `Nat.card_Ico`; `Finset.sum_const`, `Finset.sum_le_sum`, `Finset.sum_le_sum_of_subset_of_nonneg`,
  `Finset.sum_range_add_sum_Ico`, `Finset.sum_eq_single` and `Finset.sum_ite_eq'`.
- `Real.log_exp`, `Real.log_mul`, `Real.log_div`, `Real.log_inv`, `Real.log_le_log_iff` and
  `Real.log_pow`.
- `Set.projIcc`; `Subring.mem_bot` and `Subring.sum_mem`; `Matrix.map`.
- `ZMod.valMinAbs`, `ZMod.valMinAbs_def_zero`, `ZMod.coe_valMinAbs`, `ZMod.valMinAbs_spec` and
  `ZMod.valMinAbs_zero`; `ZMod.castHom`.
- `AddEquiv`, `Prod.norm_def`, `Pi.single`, `Pi.single_eq_same` and `Pi.single_eq_of_ne`.
- `Equiv.prodShear` and `Equiv.addRight`.

For G1, also `MeasureTheory.Measure.conv`.

**Tau Ceti** (each checked at the pin):
- `TauCeti.Probability.cdf_map_intCast_uniformOn_Icc`, `Equiv.map_uniformOn_univ`,
  `TauCeti.Probability.uniformOn_univ_pi` and `TauCeti.Probability.cdf_map_uniformOn_univ`;
- `TauCeti.ZMod.valMinAbs_intCast_of_two_mul_natAbs_lt`;
- `TauCeti.euclideanWeight` and `TauCeti.natCast_euclideanWeight`;
- for G1, `MeasureTheory.Measure.cdf_conv` (Probability/Cdf.lean).

**Additions.** The filing asks no supplier for an addition. Every object it lists as owned elsewhere
was found where it says (report, table).

## Consumers

- **SmoothedRampStatesPartIII** (#47025, target): §§1, 3, 7, 7(b), 7(d), 8, 8(c), 10(b), 13(c), 14. It
  takes the temperature, the demand, the profile sums, shapes, the registry shift and schemas.
- **SmoothedRampStatesPartIV** (#47430, target): §§1, 1(a), 8, 8(b). It takes the mesh, the span and
  profiles built by the clip of §8(b).
- **PresentationsOfRampStatesPartIII** (#47658, target): §§8, 8(c), 8(d).
- Filed §15(a) also names later uses, whose parts are not filed yet or do not cite this part by name:
  - smoothing on the fixed schedule;
  - the estimates and shifts of channels (§§9, 10, 12–14);
  - trial coordinates and times (§§7, 14);
  - presentations on registers (§§8, 13);
  - masks and translated flags (§§7, 8).

  SRS I §11(a) describes the same uses from the base's side.
- End goals, through the family: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, stated given
  named inputs.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition. Repository openai/math, commit 25d68c0,
  file paper.pdf. Licence: Apache-2.0, author-page, certified; recorded in `sources.toml`. Printed
  pages equal page positions. Used for the comparison only:
  - Definitions 4.43 and 4.44 and Theorem 4.45(2), p. 171;
  - Definition 4.55, p. 181; Definition 4.58, p. 188;
  - Definition 4.61, p. 194; Definition 4.67, p. 205.
- **OAI26lib.** The formal library in the same repository, folder lean/OAI, commit 25d68c0;
  Apache-2.0, author-page, certified, keyed by RankCircuits/Ramp/Clock.lean. The seventeen restated
  files are RankCircuits/Ramp/{Scale, Design, Distribution, Clock, Digits, Stroke, Invoice, Mask,
  Profile, Sum, Wrap, Beacon, Arm, Rewrap, Inset, Errand} and EllipticRank/Oscillator/Clay/Armory.
  All were read through the sources service, none contains sorry or an axiom, and all are unchanged
  at the repository's head 0364b3e (December 25 update). Cite them by path and declaration name.
- No book or paper is needed beyond these. Every text is readable, so no reference is requested.

## Risks

- **The base has no brief yet.** SmoothedRampStates is a claimed target with no file on the board
  and is not in ORDER. Its ids for §§5, 7, 9 and 10 may change when it is designed. The design must
  translate them then and write "SmoothedRampStates plans" until there is text to cite.
- **The operator's hold on the family.** The designs of three suppliers (QEP I #47070, STF I #47923,
  STF II #47953) are held. The family is being re-planned to follow the source collection's
  December 25 proof for abelian varieties over number fields. This part follows the December 19
  manuscript. Its restated Lean files are unchanged at the December 25 head, but its design job may
  be held in the same way, and the supplier ids of QEP I, STF I and STF II are those of their triage
  briefs only.
- **Internal headlines are not statable against the pins.** The pins do not have the ultrapower of
  HLC I. `Suggested.lean` is therefore limited to the ordinary statements of C4 (G1, G2, §2, the
  finite form of §4(d), §9(a)–(c) and the shear of §13(b)). This is a limit of the acceptance test,
  not of the plan.
- **Many suppliers are board designs, not main.** RSI II, HLC I and HLC II are board designs or
  packages, and HLC II's Layer 0 restates HLC I (C6). Citations must follow whichever ids are current
  in the merge order when the design is written.
- **Name clashes** with RSI II's strokes and radius, and with SRS I's val and coord (C3). A reader
  will confuse them unless each is flagged where it is defined.
- No foundation lies far above the library. The ordinary content needs only finite sums, floors,
  distribution functions and `ZMod`. The internal content is transfer along the family's framework.
