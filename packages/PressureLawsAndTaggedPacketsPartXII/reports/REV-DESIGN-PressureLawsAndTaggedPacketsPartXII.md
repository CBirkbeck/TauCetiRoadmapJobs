<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43591#issuecomment-7992601199 -->
Review (claude) of bbf3729

Verdict: accepted

**Source independence:** 21 passages compared with 2 sources, none shared beyond lists of hypotheses (longest run 9 words); largest share OAI26lib, 96 of 97 locators; contents compared with OAI26lib (the files of `Sharp/Protocols`) and OAI26RHE §3.6: independent.

**Research link:** the headline targets are the last stage of the packet estimates (Theorem 3.24, Lemma 3.130) of OpenAI's machine-written preprint of 2026 on the Riemann hypothesis for elliptic curves over `ℚ`, in the form its formal library proves; this rests on the README (Summary, 4.16) and on OAI26RHE and OAI26lib as I read them. No refereed publication states them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), which carries the coarse step, the cut and the propagation theorem (read at commit 25d68c0); the field, number theory, passes on its own.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design states the coarse step, the cut and the propagation theorem as the formal library OAI26lib has them, and every statement I compared with the library agrees with it in hypotheses, quantifiers and constants. I found no false, vacuous or unowned statement and no departure from the filed text. Three small corrections (a wrong value in a Check, a citation that credits a supplier section with more than it states, a route that omits one step) and one format note are for the next change of the file. The library was read as text and not built; this lane does not elaborate.

## C01 — The Check of 3.14 computes `2e^(−8)` where the bound it tests gives `2e^(−4)`

In the Checks of 3.14 (README line 1346) the second case reads "at `n_K = 2`, `g = 1`: `2e^(−8) ≈ 0.00067`". The quantity tested is `n_K e^(−λ_K g)`, bounded in the route by `n_K e^(−2n_K g)`. At `n_K = 2`, `g = 1` that bound is `2e^(−4) ≈ 0.0366`; the exponent `8` would need `λ_K ≥ 8`, which nothing gives (`λ_K = 2(n_K + R_K + r_K) ≥ 6` for `n_K = 2`, and `≈ 7.39` for `ℚ(i)` if `r_K = 1`). The inequality `≤ e^(−1) ≈ 0.3679` is true either way, so no statement is affected. Write `2e^(−4) ≈ 0.0366 ≤ e^(−1)`.

## C02 — 4.15 credits PressureLawsAndTaggedPackets §5.8 with Gaussian coupons; that section states destruction only

In the paragraph "Where the inputs are proved" of 4.15 (README lines 1420–1422): "Gaussian coupons and destruction by PressureLawsAndTaggedPackets §5.8 from the pressure laws, harvest and rebates for `F` Galois". I read §5.8 of that roadmap at the head of the open pull request that adds it: it states that, under WAPI, every setup over a number field with the pressure laws, harvest and rebates has destruction, and nothing on Gaussian coupons; the same roadmap, under its downstream consumers, leaves the statement that such a setup over a Galois field has Gaussian coupons to a planned later part and says no roadmap it cites states it. The filed text, §15, board issue 40999, makes the same attribution to the first part's section on destruction, so the design followed it faithfully; the cited section, as it now stands, states less. The sentence is prose, is no prerequisite of any target, and the Exact supplier contracts name §5.8 correctly ("the derivation of destruction"). Write: "destruction by PressureLawsAndTaggedPackets §5.8 from the pressure laws, harvest and rebates; the instance of Gaussian coupons for `F` Galois is planned and no roadmap states it yet".

## C03 — The route of 0.12(c) is marked complete but omits the concavity of the lower envelope

The route of 0.12(c) (README lines 598–601) sums the clauses of an exchange and concludes "taking infima gives the inequality". Taking infima gives `B_A(2s) + B_T((1 − z)s) ≤ B_A(s) + B_T((2 − z)s) + zs + 3sk`, hence `B_A(2s) − wd(2s) − B_A(s) + wd(s) ≤ B_T((2 − z)s) − B_T((1 − z)s)`, with `(2 − z)s` where the statement has `2(1 − z)s`. The stated inequality follows after one more step: `B_T` is concave (an infimum of affine functions, as the section's own Check remarks), and `2(1 − z)s = (1 − z)s + (1 − z)·s` lies between `(1 − z)s` and `(2 − z)s`, so `(1 − z)(B_T((2 − z)s) − B_T((1 − z)s)) ≤ B_T(2(1 − z)s) − B_T((1 − z)s)`. I checked the statement itself this way and it is true; only the route, which the Conventions call complete for T1, lacks the step. Add after "taking infima": "and the concavity of `B_T` between `(1 − z)s` and `(2 − z)s`".

## N01 — "filed §k" is the vocabulary of the project's process, not a place a reader can open

The Conventions (README lines 98–101, "the number of the filed section they state", "the filed working layer"), the opening of Layer 0 (lines 119–120), the routes of 3.13 (line 1291), 4.15 (lines 1417–1424) and 4.16 (lines 1468–1469, 1479), and Scope and ownership (lines 1514–1519) refer to "filed §9 of PressureLawsAndTaggedPacketsPartIII", "the filed §k of the eleventh part" and the like. A reader of the roadmap has no filed text to open: these are sections of roadmaps that are planned. Say "the planned PressureLawsAndTaggedPacketsPartIII (its statement that WAPI holds)" and describe the content, and explain the numbering of Layer 0 by what it is (the numbers of Layers 1–4 continue from 1 to 16; Layer 0 has its own 1 to 14).

## Verified sound

**Counts.** 5 layers, 30 sections, 97 targets (96 located in OAI26lib, 1 in OAI26RHE), 26 tests, 3 planned additions. I read the whole README (1599 lines), the plan, the filed text and the supplier README of PressureLawsAndTaggedPackets as it stands in its open pull request. Elaboration: not available (this lane does not elaborate; a design has no Lean file).

**Sources: the seeded sample (15 sections) and more, against OAI26lib at commit 25d68c0.** I opened each cited file under `lean/OAI/NumberTheory/RankCircuits` and compared every statement of the section with the declaration's signature. All agree.

| Section | Library declarations opened (file, line) | Result |
|---|---|---|
| 0.1 | `Sharp/Protocols/World.lean` Tag.add, Tag.sub, Tag.mul_const, Tag.map; `PowerTag.lean`; `Overlap.lean` Overlap, HalfBand, split_band | match |
| 0.3 | `Sharp/Protocols/Batches.lean` Out, Copy, spread, Tagged.harvest, Desk.image_batch; `Sealed.lean` Mark, Sealed, lane_excess | match |
| 0.4 | `Sharp/Protocols/Chest.lean` alphabet_cap, chest, cap, full; `Analytic/Box.lean` box_upper, box_lower, approx | match |
| 0.6, 0.7 | `Parcel.lean` Receipt, Refundable, assemble; `Ticketed.lean` cold_cap; `Dock.lean` joint_cap, dock, land | match |
| 0.8 | `Mixing.lean` combine, ruzsa; `Swap.lean` Rig, Standby, Swap, expense | match |
| 0.10 | `Wings.lean` Wing, Kite, Kite.bounds; `Flying.lean` Fly, lot, cost_eq, Fly.descend; `Flight.lean` gain, step, Slim, Wing.clip; `Staining.lean` stain | match |
| 1.1–1.5 | `Plan.lean`, `Address.lean`, `Padded.lean`, `Raw.lean`, `Tally.lean`, `Trial.lean`, `Slim.lean`, `Margin.lean`, `Finance.lean` | match |
| 2.6 | `Advance.lean` Ready, feeFor, shift, fit_clip, advance | match |
| 2.10 | `CoarseShape.lean` Shape, shape, scale, ends, excess, lag_bound; `Sink.lean` recover_e (line 57), Kite.sink (71); `Coarse.lean` Studio, coarse, calibrate; `Analytic/Calibration.lean` | match |
| 3.11 | `Cut.lean` Cut, stretch, cutRate, cut | match |
| not sampled: 0.2, 0.5 | `Flow/Motion.lean` Q_add_le (173), ent_pair_le (282), ent_prod (302), ent_triangular (307); `Sharp/Protocols/Desk.lean` Reveal (24), merge_pair (45), e_pi (95); `Holds.lean` Holds (32), of_dom (53); `DeskTheory/Vanish.lean` vanish_of_sep (256), Vanish.prod (294), vanish_pi (302); `Tariff.lean` cold (28), cold_add (38), cold_merge (59), stamp_budget (80); `Tape.lean` Shot (28), Tape (41), make (61) | match |
| 0.9, 0.11 | `Bid.lean` Bid (33–51), credit (58), Settled (61), payout (113), payout_settled (131); `Cashbox.lean` roll (36), mirror (51), digit (55), decode (58), close (76), last (90), smaller (97); `Shift.lean` radix (90), descend (115) | match |
| 0.12 | `Sharp/LP.lean` Exchange, AtWidth, Seed, Reach, Hard, Soft, Solution | match |
| 0.13, 0.14 | `Single.lean` single (31), low_cost (75), low_deficit (93), starting (122); `BandCost.lean` edge (29), ell_one (46), target (50), coarse_target (60), Wing.target (74); `Floor.lean` debit (31), floor (48), bounds (63), zero (70); `Sink.lean` Narrow (35), make (42); `Fold.lean` entropy_bound (30), fold (61); `Seeder.lean` Gap (30), delay (41), Seeder (90), Gap.seed (118); `SeedRig.lean` bid (70), income (95), recover (127); `SeedExchange.lean` exchange (96); `Seed.lean` lag (37), widening (49), budget (56), seed (68) | match |
| 2.7–2.9 | `Tune.lean` Tune (31), tiny (43), soft_fee (47), crude_fee (59), hard_fee (71); `Update.lean` Safe (29), safe (34), hard (49), soft_step (71); `MarginSharp.lean` distance (34), rent (43), sharp (60); `Perturb.lean` plans (38), hard (68), soft (84) | match |
| 3.12–3.14 | `Load.lean` load (30), load_slack (33), dyad (48), paint (59), height_cost (65), pricing (73), pay (78), Mask (112), Cut.mask (119); `Dye.lean` Small (29), Small.cubic (36), Mask.copy (49), Mask.dye (57); `Payload.lean` Payload (30), Cut.payload (38); `Recode.lean` digit_tag (32), dig_small (47), recode (55); `Spin.lean` lint, absorb, Payload.packets; `Sharp/Target.lean` discFactor (22), Packets (26) | match |
| 4.15 | `IField.lean` tc_of_i, common_field; `Propagate.lean` propagate (30–46); `Sharp/Flowering.lean` Propagate | match |

Where the library states less than the README (the fold's bound on `ℓ` is `4r` in `Fold.lean` line 45 and `3r` in the route of 0.14) I checked the README's value by hand: `log(1 + r) + log(1 + 2r) ≤ 3r`.

**Sources: OAI26RHE.** Opened at each locator of the References and of 2.10 and 4.16; printed pages agree: Theorem 3.24 (OAI26RHE line 6194, p. 122), §3.6 (line 12384, p. 242), 3.6.9 (line 13320, p. 261), Definition 3.127 (line 13360, p. 261), Definition 3.128 (line 13389, p. 262), Lemma 3.130 (line 13464, p. 264), 3.6.11 (line 13590, p. 266), 3.6.12 (line 13981, p. 273), Definition 3.137 (line 14004, p. 274), Lemma 3.138 (line 14097, p. 276), 3.6.14 (line 14181, p. 278), 3.6.16 (line 14374, p. 282), 3.6.17 (line 14515, p. 284), §3.8 (line 14648, p. 287). What 2.10 and 4.16 report of Lemma 3.130 (`t³ ≤ m ≤ 2e^(t/2)`, `ma = e^t`, `θ < e^(−5t)`), of Theorem 3.24 (band length at most `.61`, `m ≥ 1`, `0 < ε ≤ 1`, a common finite family with ordinary minimal heights, discriminant coefficient `m/2`) and of Lemma 3.138 (Soft and Hard, the two increments) is what the manuscript states.

**Mathlib names at the pin (18, all found by search of the pinned sources):** `Polynomial.SplittingField.instNormal`, `Polynomial.SplittingField.lift`, `Polynomial.SplittingField.splits`, `isGalois_iff`, `Algebra.IsSeparable.of_integral`, `NumberField.IsTotallyComplex`, `NumberField.isTotallyComplex_of_algebra`, `NumberField.InfinitePlace.embedding_of_isReal`, `NumberField.InfinitePlace.not_isReal_iff_isComplex`, `RingHom.toRatAlgHom`, `AlgHom.bijective`, `NumberField.RingOfIntegers.rank`, `exists_nat_pow_near`, `MeasureTheory.measure_biUnion_finset`, `Real.add_one_le_exp`, `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`, `Chebyshev.tendsto_theta_div_atTop`.

**Cross-roadmap citations resolved.** PressureLawsAndTaggedPackets §§1.3–1.11, 2.1–2.3, 2.5, 2.6, 2.8–2.12 exist at the head of its open pull request and state what each `*Needs:*` line takes from them (signal models and the product rule; `branch(v, 0)`; tags and carrying; flows, dominance and the flow laws; setups and power tags; batches, cubes and the excess; edge and target; WAPI with the tag rule; Probing; Grading; the pressure laws with the sensor clause; harvest for a Galois field mapped into the field of the setup; Gaussian coupons with `vol_K`, `feeG`, `span`; Upgrade, Free, Scale, Fit, rate, SeedGate; designs, Good, Works, Gates, Engines; Caps, Coarse with `e^(0.4t) ≤ m ≤ 2e^(t/2)`, Calibrated, destruction; `discFactor`, the tiling radius, Packets with both clauses). RankAndOrderOfVanishing §4.1 states `P(σ)` with the bound `C·y^σ·(1 + log y)²` for `y ≥ 1`, as the Conventions read it. §§5.3–5.4 and 5.8, named in prose, exist (see C02 for §5.8).

**Adversarial pass (values I computed).**

| Target | Test | Computed | Result |
|---|---|---|---|
| 0.1(d) | split of the band `(1, 2)` | `μ_l + μ_r → 1/3 + 1/6 = 1/2 = μ_b`; `ℓ_l + ℓ_r → log(3/2) + log(4/3) = log 2` | holds |
| 0.4(b) | chest of `ℚ` | 101 elements at `e^w = 100`: `log 1.01 = 0.00995`; `e^(−z) ≤ 1 − z/2` for `0 ≤ z ≤ 1` | holds |
| 0.8(a) | Ruzsa inequality against the classical entropy form `H(U − W) + H(V) ≤ H(U − V) + H(V − W)` | follows from the triangular law of 0.2(e) | holds |
| 0.10 | wing with band `(1, 3/2)`, `m = 3`, `L = 4` | `p = 1/3`, `q = 1/4`; `cost_t = a·excess(high, m)/L` | holds |
| 0.11(a) | fixed point of the closeness recursion; Check | `E = (E + e^w/2)/n` gives `E = e^w/(2(n − 1))`; `10/18 = 0.556 ≥ 0.4, 0.34` | holds |
| 0.11(b) | radix | `log n ≤ w − v + log(1 + 4r_K/e^v + 2e^(v−w))`, using `1/(1 − x) ≤ 1 + 2x` for `x ≤ 1/2`; `(w + 1)/k < e^(v−w)` | holds |
| 0.12(c) | exchange inequality; `wd(2s) − wd(s)` | coefficient of `t` cancels; `= 3Θs log(8/(zs)) + (12 − 6 log 2)Θs ≥ 3sk + zs` | holds (route: C03) |
| 0.12(b) | coarse constants | `101Ct`, `404Ct`, then `≈ (114.4C + 404C⁶)t ≤ (122C + 406C⁶)t` | holds |
| 0.13 Checks | `b = (1, 3/2)`, `K = ℚ(i)` | `edge = 0.318257 ≤ 0.349769`; `target = 0.098844 ≤ 1.580341`; `≤ log 2/2 + 10 = 10.3466` | holds |
| 0.14 | kite at `p = 1/3`, `r = 1/30000`; `starting`; budget | `p(wing(1)) = 0.3333815 ≤ 0.3336`; `10p log(3/p) = 7.3241`; `starting ≤ 0.167R_K + 7.33 ≤ R_K + 30`; `delay + R_K + 20 ≤ lag·log(8/(v − u))` since `log(3L/r) ≥ 11`, `log(8/(v − u)) ≥ log 4` | holds |
| 1.1(d) | `feeG` identity at `b = (1, 3/2)`, `ℚ(i)` | both sides `0.388721` (`0.504246` if the term `−R_K/2` is dropped) | holds |
| 1.2 | whether the hypotheses can hold over `ℚ` | no design over a field of odd degree (owners have fibres of two); statements there are empty but not misleading, and `ℚ(i)` is not excluded | noted |
| 2.7(a) | constants | `110C + 132 ≤ 1000C` for `C ≥ 1`; `1000C ≤ e^τ` for `τ ≥ 10000C`; `1500Cτ³ ≤ Aτ⁴` | holds |
| 2.8 | step (1) | `abs(shelf − n_K·wall) ≤ n_K(R_K/2 + B + 6)`; `(1 + log 2π)/2 = 1.418939` | holds |
| 2.10(b) | steps (1)–(3) | `lag ≤ 6t(3D + R_K + 20) ≤ At`; `prem·(2g + log L) ≤ A(t + g)`; `3n_K L e^(−10t) ≤ e^(−t)`; excess `≤ E L² e^(−t) t` | holds |
| 2.10 Checks | `t = 22` | `e^(8.8) = 6634`, `2e^(11) = 119748`, `22³ = 10648`; `8192` passes `e^(0.4t)` and fails `t³` | holds |
| 3.11(c) | step (3) | cost `≤ pR_K/2 + (s + 11)(p log(3/p) + g⁶/L)`; deficit `3e^(−g) + 4r ≤ 4e^(−g)` | holds |
| 3.12 | bound of (b); mask | `log(3/p) ≤ log 48 + log(2/ℓ) ≤ 6.6 log(2/ℓ)`; `8⁶·64 + 13 = 16777229 < 10⁸`; `80 ≤ e^(7g)`; `load(ℚ, 1, log 2, 1, 0, 1) = 2.502355` | holds |
| 3.13 | dye and payload | `20e² = 147.8 ≤ e^(11g)`; loss `≤ mℓ_b + n_K m e^(−g)(0.1 + 0.05 + 4e^(−11g)) ≤ mℓ_b + n_K m e^(−g)/4`; two dyes give `≤ mℓ_b + n_K m e^(−g)` | holds |
| 3.14(d) | absorption | `λ + m(discFactor·R_K/2 + C log(2/ℓ)) ≤ m(C + 4λ)log(2/ℓ)`, so `C + 8λ` suffices; `D ≥ 4129` at `C = 1`, `λ = 4` | holds |
| 3.14(e) | loss | `n e^(−2ng) ≤ e^(−g)` iff `log n ≤ (2n − 1)g` | holds (Check: C01) |
| 4.15 | hypotheses on `F` | `ℚ(i)`: `n = 2`, `d = −4`, `R = log 2`; `ℚ(√−2)` totally complex with no `√−1`; `ℚ(√2)` excluded | holds |
| 4.15(b′), (c′), 3.11(c′) | the general forms added to the filed ones | the library's proofs use only that the base field is Galois and totally complex with a ring map into `F` | holds |

**Duplication.** I searched the roadmaps of the tree and of the board for the objects of this one (perturbation plans, the scalarised programme, the Ruzsa inequality for flow entropy, lattice points in Hartley boxes, the radix register, the splitting field of `X² + 1`): none states them. The Ruzsa statement found elsewhere is the Bogolyubov–Ruzsa lemma of additive combinatorics, and the lattice-point counts found elsewhere count ideals; neither is 0.8(a) or 0.4(b). The interfaces are cited from PressureLawsAndTaggedPackets and not restated.

Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormula; nothing shared (the masks and payloads of the last two are other notions under the same words, as Scope and ownership says; the interfaces WAPI, the pressure laws, harvest, Gaussian coupons, Gates, Engines, Coarse, Calibrated, destruction and Packets are owned by PressureLawsAndTaggedPackets and cited here by section).

**Supplier order.** Dependency check: "candidate: PressureLawsAndTaggedPacketsPartXII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)"; "depcheck: 93 roadmaps, 389 edges, 0 problem(s)". Section check: "citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd); RankAndOrderOfVanishing (pull request 7620 at 12317da)"; "sections: 0 finding(s)". Every `*Needs:*` line read: no upward citation, no cycle, no prerequisite without an owner. The three planned additions of the plan (the working layer, the consequences of the flow laws with the lattice points, the Ruzsa inequality) are sections of this roadmap's own Layer 0, and Layer 0 and Scope and ownership say where each belongs.

**Completeness.** Every theorem has its hypotheses and a locator; every layer has its dependencies; the Checks I recomputed are true except the value in C01, and each tests something (the Check of 0.12 shows Reach is not vacuous; that of 3.12 shows the factor `4` is needed off the powers of `2`). The organisation is the roadmap's own: the order of the layers is forced by the dependency lines (0.14 needs 0.1–0.13; 2.10 needs 2.9; 3.11 needs 2.10; 4.15 needs 3.14).

Downstream use: the propagation theorem 4.15(b), 9 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; `F` Galois with a square root of `−1` → Mathlib and 4.15(a); pressure laws → §2.5; harvest → §2.6; Gaussian coupons → §2.8; destruction → §2.11; Engines → §2.10; Packets → §2.12; `P(1/2)` → RankAndOrderOfVanishing §4.1. The planned consumer SimultaneousArithmeticRealization needs the constant independent of `F`, which is the form stated.

Downstream use: the coarse step 2.10(b), 8 clauses: Studio → 2.10(b) with Gates of PressureLawsAndTaggedPackets §2.10; `K` Galois with `κ : K → F` → Mathlib; WAPI → §2.1; pressure laws → §2.5; harvest → §2.6; Gaussian coupons → §2.8; destruction → §2.11; the conclusion Coarse → §2.11. It is the form PressureLawsAndTaggedPackets §5.8 takes as hypothesis.

Downstream use: the cut 3.11(c), 5 clauses: studio → 2.10(b); `K` totally complex → Mathlib `NumberField.IsTotallyComplex`; narrow wings → 0.14(a); cost and deficit → 0.10(a); `Cut` → 3.11(a). It is the form 3.12(d) and 3.13(d) take.

**Copyright.** I set the README beside the library's declarations and docstrings in the 15 sampled sections and beside the manuscript at Theorem 3.24, Lemma 3.130, Lemma 3.138, 3.6.9, 3.6.12 and 3.6.17. The README's prose is its own; where it reports a statement of the manuscript for comparison (2.10, 4.16) it shares only the list of hypotheses, the longest common run being 9 words. The sections of Layers 1–4 each gather between one and nine library files in the order the dependencies force; they do not follow the file list of the library's folder nor the subsections 3.6.9–3.6.17 of the manuscript, whose route 4.16 shows to differ (no induction on the order, no oscillators).

Source independence: 21 passages compared with 2 sources, none shared beyond lists of hypotheses (longest run 9 words); largest share OAI26lib, 96 of 97 locators; contents compared with OAI26lib (the files of `Sharp/Protocols`) and OAI26RHE §3.6: independent.

Research link: the headline targets are the last stage of the packet estimates (Theorem 3.24, Lemma 3.130) of OpenAI's machine-written preprint of 2026 on the Riemann hypothesis for elliptic curves over `ℚ`, in the form its formal library proves; this rests on the README (Summary, 4.16) and on OAI26RHE and OAI26lib as I read them. No refereed publication states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), which carries the coarse step, the cut and the propagation theorem (read at commit 25d68c0); the field, number theory, passes on its own.

Filed text: 16 sections compared; departures: none. Sections 1–16 of the filed text, board issue 40999, are carried as 1.1–1.5, 2.6–2.10, 3.11–3.14 and 4.15–4.16 with their hypotheses, constants and statuses ("proved in the formal library" kept at 2.8, 2.9, 2.10(b), 3.11(c) and 4.15(b)); letters are renamed (the filed `u`, `h`, `θ`, `rate`, `ρ_i`, `x`, `Λ` become `uₑ`, `uₕ`, `ω`, `ρ₀`, `dep_i`, `η`, `Θ`) and nothing else. The filed citations of the eleventh part, which is not a roadmap one can cite yet, are recorded as planned additions and stated in Layer 0. The end goal of the filed text is named in the Summary. Beyond the filed text the design adds Layer 0, the general forms 3.11(c′), 4.15(b′) and 4.15(c′) beside the filed statements, and the Checks; I reviewed these like the rest.

## Not verifiable

- The proofs of the library. I compared statements with declarations as text; nothing was built, and "proved in the formal library" rests on the library's own claim that its terms are closed.
- The library's files outside `RankCircuits` that 4.15 names as consumers (the uniform fees and the files applying the packet estimates): not opened in this review. They carry no target.
- The constant `16 + 20CA` that the route of 0.12(b) gives for the sharp clause: the statement only asserts that some `D` exists, and I did not recompute the library's value.
- The line numbers of the manuscript's LaTeX source given in the filed text: I read the text of the PDF, where the printed numbers and pages agree.

## Source issues

- none

## For the human reviewers

- Layer 0 (14 sections, 44 targets) states the working layer filed for the planned PressureLawsAndTaggedPacketsPartXI, which has no design yet. When that part is designed the two will state the same objects; decide which roadmap owns them.
- Both sources are machine-written and unrefereed; the roadmap is in scope only by the maintainers' decision on the OpenAI collection. Statuses "proved in the formal library" were checked by reading statements, not by building.
- The second conclusion of the propagation theorem is `abs(θ(y) − y) ≤ C√y(1 + log y)²`, a bound of Riemann-hypothesis strength. It is conditional on destruction and the other interfaces, whose instances no roadmap states yet.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bbf37291057c826542d72a29bd6b4ae6b30971e3", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartXII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
