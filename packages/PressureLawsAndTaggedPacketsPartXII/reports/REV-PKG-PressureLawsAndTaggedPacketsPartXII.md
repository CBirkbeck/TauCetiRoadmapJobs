<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43939#issuecomment-7994821802 -->
Review (claude) of 2308123

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (Lemma 3.130, Theorem 3.24, the headings of 3.6.9–3.6.17, and the docstrings of `Exchange`, `Hard`, `Soft`, `Studio`, `Cut`, `Mask`, `Payload`, `propagate` against the README's and the Lean file's prose), none shared beyond a statement's data (longest run 7 words, N02); largest share OAI26lib, 29 of 51 locators; contents compared with OAI26lib (a flat folder of files, whose import order is the dependency order) and with OAI26RHE §3.6 (3.6.9–3.6.17 run widths, high orders, zeros, minimisation, successive orders, encoding, specialisation, height, common system; the layers run calculus, plans, steps and coarse step, cut and packets, propagation): independent.

**Research link:** the headline targets are the last stage of the packet estimates (Theorem 3.24, Lemma 3.130) of OpenAI's machine-written preprint of 2026 on the Riemann hypothesis for elliptic curves over `ℚ`, in the form its formal library proves; rests on the README (Summary, 4.16) and on OAI26RHE and OAI26lib as read. No refereed publication states them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), which carries the coarse step, the cut, the programme and propagation (read at commit 25d68c0). Field: number theory. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted: I found no false, vacuous or unowned statement, no departure from the filed text, and `Suggested.lean` elaborates with `sorry` as its only warning. Every sampled section agrees with the formal library OAI26lib in hypotheses, quantifiers and constants, every manuscript locator opens at the printed page given, and the two Lean theorems are the two clauses of the library's `Solution` word for word in content. There are two small corrections (files cited outside the folder the README declares, and the width lemma whose file is unnamed and whose outline is labelled complete) and two format notes, none blocking.

## C01 — The consumer files named at the end of 4.15 are not under the folder the Conventions give for OAI26lib, and the manifest does not record them

A reader who follows the Conventions ("OAI26lib by path and declaration under `lean/OAI/NumberTheory/RankCircuits`") looks for `EllipticRank/Ambient/Fees.lean`, `Score.lean`, `EllipticRank/Ambient/Toll.lean` and `BSD/RADCOM/C02/Market/Sources.lean` (README, paragraph "Where the inputs are proved" of 4.15, lines 1447–1452) inside `RankCircuits` and finds nothing: they live under `lean/OAI/NumberTheory/EllipticRank` and `lean/OAI/NumberTheory/BSD`. I opened all four at commit 25d68c0 and the sentences about them are true (`Fees.lean` obtains `D` from `Protocols.propagate` and takes `max (D * 100000000) (10^12)`; `Score.lean` asks `Packets P (K0 / 100000000)`; `Toll.lean` is the monotonicity `toll`; `Sources.lean` applies `h.cut.payload` with the constant `paint (Studio.cutRate C hC) + 1`). The locator of OAI26lib in `sources.toml` and the References entry both list only files of `RankCircuits`.

Smallest change: write these four paths from `lean/OAI/NumberTheory/` (or say in the sentence that they are outside `RankCircuits`), and add them, with `Frost/Swatch.lean`, to the OAI26lib locator of `sources.toml` and to the References entry.

## C02 — The width lemma of 0.12(c) is held by a library file the README does not name, and its three-line route is labelled complete

The route of 0.12 is marked "(c) (T1)", and the Conventions define T1 as "complete from Mathlib, the cited sections and earlier sections". For the exchange inequality that is now so (I recomputed it, table below). For the width lemma the route is three lines (line 611–614: a dyadic grid of scales `s_i = z²2^(i−N)`, points `u_j = z·s_0·j`, a sum of margins that "decreases from scale to scale"), which does not give the choice of `N`, the pointwise bounds on `B` that close the telescoped sum, how one grid point is selected, or the passage from a bound on `B_H(z²)` to a member with `h.x ≤ Y` and `h.d ≤ Y/z²`. An implementer has an outline, which by the README's own definition is T2.

The source line of 0.12 (lines 624–626) and the manifest name `Sharp/LP.lean` and `Sharp/LP/{Exchange, Reach, Coarse, Iterate, Solution}.lean`. None of these declares the lemma: `Sharp/LP/Coarse.lean` imports `Sharp.LP.Seed` (its line 7) and uses `seed.integrate hk hx 2` (its line 84) to get `Reach R (101*C*t) (404*C*t)`, which agrees with the README's `Reach(101Ct, 404Ct)` at `n = 2`; the declaration itself is in `Sharp/LP/Seed.lean`, which I could not read (see Not verifiable).

Smallest change: mark the width lemma's route (T2) and add `Sharp/LP/Seed.lean` to the source line of 0.12 and to the OAI26lib locator; or keep T1 and write the four missing steps.

## N01 — The `*Needs:*` lines of 3.11 and 3.13 name no section of PressureLawsAndTaggedPackets although their statements use its notions

3.11(c′) is stated with `Calibrated(ι)` (PressureLawsAndTaggedPackets §2.11) and 3.13(b)–(d) with `Tagged` and WAPI (its §§1.10 and 2.1); the lines at 1238 and 1313 cite only sections of this roadmap. Nothing is mis-scheduled, since 2.10 and 0.1 already need those sections; adding `PressureLawsAndTaggedPackets §2.11` to 3.11 and `PressureLawsAndTaggedPackets §§1.10 and 2.1` to 3.13 would make each line list what its own statement uses.

## N02 — The restatement of Lemma 3.130 in the comparison of 2.10 runs through the manuscript's sentence clause by clause

The sentence at lines 1172–1176 gives the lemma's data in the manuscript's order and shares the run "every basis box of positive integral side" (7 words; OAI26RHE line 13466). Almost all of it is formulae that can be written in one way, so I do not count it as copied; a version in the roadmap's own notation ("for large `t` and dyadic `m` between `t³` and `2e^(t/2)`, on one band `e^t·I` with `I` wider than `(1, 1.5)` by some `θ < e^(−5t)`, the manuscript gives at every integral width a ready packet in a box of an integral basis with …") would remove the question.

## Verified sound

**What I read.** The whole README (1623 lines, 5 layers, 30 sections), `Suggested.lean` (2 theorems, 8 definitions), `metadata.toml`, `sources.toml`, `additions.json`, the filed text, the package's own report, and PressureLawsAndTaggedPackets and RankAndOrderOfVanishing at the heads of the open pull requests that add them.

**Principles.** No route-specific shortcut found in the stated results; no computational algorithm; no `set_option`; no sorry'd data (the only `sorry`s are the bodies of the two theorems); no machine path, pull-request number or job id in the README, the Lean file or the manifest; supply runs one way (below). Layer 0 restates, under this roadmap's ownership, the calculus that the board package PressureLawsAndTaggedPacketsPartXI also states; this is what the accepted plan decided (its three planned statements all name this roadmap as supplier), the README says where the material belongs (opening of Layer 0 and Scope and ownership), and the question of the single owner is put to the human reviewers below.

**Sources: the seeded sample against OAI26lib at commit 25d68c0.** I opened each file and compared every clause of the section with the declaration.

| Section | Declarations opened (file, line of the extraction) | Result |
|---|---|---|
| 0.2 | `Sharp/Protocols/Desk.lean` Reveal (24), merge_pair (45), e_pair (54), H_fst (57), liquid_pair (63), ht_pi (92), e_pi (95); `Holds.lean` Holds (32), refl, comp, gone (47), of_dom (53), fst, snd, entails (82), e_zero (92) | match |
| 0.4 | `Chest.lean` H_cap (34), H_support (42), Cubic (55), chest (70), chest_exp (78), comp, mono, neg, add (102), joined (108), cap (114), full (127), full_cube (138) | match; the box bounds of (b) recomputed by hand (table) |
| 0.6 | `Parcel.lean` Receipt (29), Receipt.cap (39), Refundable (50), comp (63), zero (73), assemble (85); `Ticketed.lean` full_signal (30), equip (42), cold_cap (64) | match |
| 0.12 | `Sharp/LP.lean` Pair (17), Region (24), Exchange (27), AtWidth (35), Seed (43), Reach (47), Hard (51), Soft (58), Solution (71–87); `LP/Solution.lean` solution (17), `D := 16 + 20*C*A` (22), `G := A * (2*log (3/p))` (30); `LP/Coarse.lean` factor (66), run (68–93), main (95) | match |
| 0.14 | `Wings.lean` Kite (108), drift (127), gap (174), increase (189), bounds (200); `Fold.lean` entropy_bound (30), ell (45, bound `4r`), fold (61); `Seeder.lean` Gap (30), delay (41), Seeder (90); `Seed.lean` lag (37), widening (49), budget (56), seed (68); `Single.lean` single (31), low_cost (75), low_deficit (93), starting (122); `Sink.lean` Narrow (35), make (42) | match |
| 1.2 | `Address.lean` depth, rate (33–34), ticket (39), postage_eq (45), parcels (50), addresses (59), refund (67), cue_cost (93); `Padded.lean` room (34), wall (37), Fits (42), Noise (46), Comfortable (73), eventually_comfortable (77), marked (123), plain (126), cap (134) | match |
| 1.3 | `Raw.lean` Raw (40), period (47), Available (52), available (56), marked (81), inj_reading (90), bound (98), noise (103); `Tally.lean` sensor_fee (32), cap (50), entropy (65, `9 * p.error i`), liquid (77) | match |
| 2.7 | `Tune.lean` Tune (31), tiny (43), soft_fee (47), crude_fee (59), hard_fee (71); `Update.lean` Safe (29), safe (34), hard (49), soft_step (71) | match |
| 2.8 | `MarginSharp.lean` distance (34), rent (43), sharp (60), with `c 1 (min (a/C) (1/B)) (C*a) δ` (69) | match |
| 2.9 | `Perturb.lean` plans (38), hard (68), soft (84) | match |
| 2.10 | `CoarseShape.lean` Shape (30), shape (42), scale (58), ends (61), excess (73), lag_bound (85), Kite.starting_bound (94); `Sink.lean` recover_e (57), Kite.sink (71); `Coarse.lean` Studio (33), reach_coarse (42), coarse (60), calibrate (79) | match |
| 3.11 | `Cut.lean` Cut (32), stretch (45), cutRate (48), cutRate_pos (51), sharp (57), cut (69) | match |
| 3.12 | `Load.lean` load (30), load_slack (33), disc (45), dyad (48), paint (59), height_cost (65), pricing (73), pay (78), Mask (112), Cut.mask (119); `Sharp/Target.lean` discFactor (22) | match |
| 3.13 | `Dye.lean` Small (29), Uses (32), Small.cubic (36), Mask.copy (49), Mask.dye (57); `Payload.lean` Payload (30), Cut.payload (38) | match |
| 3.14 | `Recode.lean` digit_tag (32), digits (44), dig_small (47), recode (55); `Spin.lean` lint (29), lint_bound (32), absorb (43), packets (58); `Sharp/Target.lean` Packets (26–48) | match |
| beyond the sample: 4.15 | `IField.lean` tc_of_i (18), common_field (27); `Propagate.lean` propagate (32–46); `Sharp/Flowering.lean` Propagate (54–60), GateStep (47); `Dock.lean` joint_cap, dock, land (0.7) | match |

No `sorry` and no `axiom` occurs in `Sharp/LP.lean`, `Sharp/LP/{Solution, Coarse, Exchange, Reach, Iterate}.lean`, `Sharp/Protocols/{Propagate, Coarse, Cut, Perturb, MarginSharp}.lean` as text. No locator was flagged by the author as unverified.

**Sources: OAI26RHE.** Printed page numbers equal page positions (running heads read at pp. 264, 284–288). Opened: Theorem 3.24 (OAI26RHE line 6194, p. 122; the bound `l ≤ .61` at line 6197), §3.6 (line 12384, p. 242), 3.6.9 (13320, p. 261), "Removing a lowest digit" (13324, p. 261), Definition 3.127 (13360, p. 261), Definition 3.128 (13389, p. 262), 3.6.10 and Lemma 3.130 (13459, 13464, p. 264: `t³ ≤ m ≤ 2e^(t/2)`, `ma = e^t`, `θ < e^(−5t)`, `aX ≤ Cmt`, deficit `≤ e^(−t)`, the three applications "fixed large g, √t, 3t" at 13482–13486), 3.6.11 (13590, p. 266), 3.6.12 (13981, p. 273), Definition 3.137 (14004, p. 274), 3.6.13 and Lemma 3.138 (14092, 14097, p. 276), 3.6.14 (14181, p. 278), Definitions 3.139 and 3.140 (14213, p. 278; 14235, p. 279), 3.6.15 (14304, p. 280), 3.6.16 (14374, p. 282), 3.6.17 (14515, p. 284), §3.8 (14648, p. 287). All agree with the README and the manifest.

**Library declarations at the pin (README and Lean file).** `Polynomial.SplittingField.instNormal` (FieldTheory/Normal/Basic.lean), `Polynomial.SplittingField.splits`, `.lift` (FieldTheory/SplittingField/Construction.lean), `isGalois_iff` (FieldTheory/Galois/Basic.lean), `Algebra.IsSeparable.of_integral` (FieldTheory/Separable.lean), `NumberField.IsTotallyComplex`, `NumberField.isTotallyComplex_of_algebra` (NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean; it gives total complexity of the larger field from the smaller, as 4.15(b′) uses it), `NumberField.InfinitePlace.embedding_of_isReal`, `.not_isReal_iff_isComplex` (…/InfinitePlace/Basic.lean), `RingHom.toRatAlgHom` (Algebra/Algebra/Hom/Rat.lean), `AlgHom.bijective` (LinearAlgebra/FiniteDimensional/Basic.lean), `NumberField.RingOfIntegers.rank` (NumberTheory/NumberField/Basic.lean), `exists_nat_pow_near` (Algebra/Order/Archimedean/Basic.lean), `MeasureTheory.measure_biUnion_finset` (MeasureTheory/Measure/Basic.lean), `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean), `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos` (Analysis/SpecialFunctions/Log/Basic.lean), `Chebyshev.tendsto_theta_div_atTop` (NumberTheory/LSeries/WeakPNT.lean): all exist under these names. The pinned Tau Ceti declares no setup or desk structure, so the docstring's reason for the unstated headlines holds.

**Adversarial pass.**

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `exists_reach_coarse`, `exists_reach_sharp` against `Solution.coarse`, `.sharp` | binder by binder | same order `C, D, t (eventually), M, R, X, Θ` resp. `C, D, M, p, R, X, Θ, g`; same bounds `e^(t/10) ≤ M`, `X ≤ Ct`, `1 ≤ Θ ≤ Ct`, charge `C(t+g)`, conclusion `(Dt, e^(−10t))` resp. `(X + D(p log(3/p) + g⁶/M), e^(−g))` | equal | none |
| the same, vacuity | constant region `{(0,0)}`; empty region | constant: high member `(0,0)` with `D = 0`; exchange at `t = 0`: cost `0 ≤ v − u`, slack `Θ log(8/(v−u)) ≥ Θ log 4 > 0`; Hard: `0 ≤ e^(−g)`, `0 ≤ Cg⁴(e^(−g) + 1/M) + c(g)`; Soft: `0 ≤ Cg`, `0 ≤ Cpg`; Reach fails for `d < 0`. Empty region: Seed fails (no high member), so nothing is proved from nothing | hypotheses consistent, conclusion not trivial | none |
| junk values in the Lean | `M = 0`; `v = u`; `p → 0` | `M⁻¹` only under `M ≥ e^(t/10)` or `M ≥ 1`; `log(8/(v−u))` only for `v ∈ (u, 2]`; `p log(3/p)` with `0 < p` | excluded | none |
| 0.12(c) exchange inequality | the five clauses summed with weights `1, s, s, (1−z)s` | `t`-terms: `zst − st + (1−z)st = 0`; constants `2s + (1−z)s = (3−z)s = s + (2−z)s`; slack `(3−z)sk ≤ 3sk`; `wd(2s) − wd(s) = 3ΘsL + 3Θs(4 − 2 log 2) = 3ΘsL + 7.84Θs ≥ 3ΘsL + zs`; `(1−z)(2−z)s + z(1−z)s = 2(1−z)s` | holds | none |
| 0.12(b) coarse route | `z = 1/2` | `Y = X + 50(X + Θ) ≤ 101Ct`, `Y/z² ≤ 404Ct`; library `r0 : Reach R (101*C*t) (404*C*t)`; steps at `g = C`, `t^(1/4)`, `10t` as in `run` | agrees | none |
| 0.4(b) boxes and chest | `c = 0`, `s = e^w`, widths `w ± 4r/e^w` | upper: `e^w(1 + 4r/e^w) = e^w + 4r ≥ e^w + 2r`; lower: `(e^w − 2r)(1 + 4r/e^w) − e^w = 2r − 8r²/e^w ≥ 0` iff `4r ≤ e^w`; covolume at `ℚ(i)`: lattice `{(a+b, a−b)}` has determinant `2 = abs(−4)^(1/2)`; Check: `101` integers, `log 1.01 = 0.00995 ≤ 0.04` | holds | none |
| 0.14(a) kite | `a = 1`, `b_b = 3/2`, `r = 1/30000`, `u = 1` | fit: `1.5 + 1/15000 ≤ 1.7(1 − 1/15000)`; `p(wing(1)) = 1.0000333 − 0.6666519 = 0.3333815 ≤ p + 8r = 0.3336`; fold: `log(1/(1−r)) + log(1+r) ≤ 3r ≤ 4r` (library bound `4r`) | holds | none |
| 0.14(e) seed pairs | `g = 10 log(3/p)`, `p ≤ 1/3` | cost `≤ (p+16r)(R/2 + 4 log(3/p)) + 210(p/3)^10 ≤ starting(K)`; deficit `≤ g + 2 ≤ 12 log(3/p) ≤ lag` (library `affordable`) | holds | none |
| 1.2(b), (d) | postage; caps with `m = 0, 1` | `2·wt_F·[F:K]·d₀ = 2d₀/n_K = ρ₀`; `Σ_σ room = n_K w_i + 2·error_i`, `Σ_σ Te^(−room) ≤ error_i`, total `vol_K(w_i) + 3·error_i ≤ shelf_i + ℓ` | holds | none |
| 1.1(d) feeG identity | symbolic; `ℚ(i)`, `(1, 3/2)`, `w = 0` | `μ((R − log 2π − γ)/2 + wt·ℓ) + edge + wt·μ(vol − ℓ) = μ(w + (1−γ)/2) + edge`; `0.070464 + 0.318257 = 0.388721 = 0.098844 + 0.289878` | holds | none |
| 2.7(a) | soft and hard mode | soft: `100C + 2 + 10(C+10) = 110C + 102`, `Δ`-terms `ε + 3ε = 4ε`, `30ε²`; `110C + 132 ≤ 242C`; hard: `(100 + 110 + 100τ²)Cε + 2ε ≤ 312Cτ²ε`, `(11 + 10τ²)CΔ ≤ 21Cτ²Δ`, `1500Cτ³ ≤ Aτ⁴`; `log 20 = 2.9957` | holds | none |
| 2.8 | steps (1)–(4) | `1 + n_K(R/2 + B + 6) ≤ n_K(R + B + 20)`; `uₕ = a·n_K·uₑ`; `Σ(ref_i − r_i) = #I·ε/B ≤ ε` with `#I ≤ B`; Calibrated at `m = 1` gives `m² = 1` | holds | none |
| 2.10(a), (b) | `t = 10`; `t = 22` | `r = e^(−40) = 4.25·10⁻¹⁸ ≤ 1/30000`; `L·drift ≤ e^(−30) ≤ e^(−20)`; `log(3L/r) ≤ 51.1 ≤ 60`; `6(3D + R + 20) ≤ 100(D + R + 20)`; `3n_K L e^(−10t) ≤ 3e^(−8t) ≤ e^(−t)`; `e^(8.8) = 6634 ≤ 16384 ≤ 119748`, `22³ = 10648`, `8192 < 10648` | holds; the statement is `Coarse(κ)` of PressureLawsAndTaggedPackets §2.11 clause for clause | none |
| 3.11(c), (c′) | choice of `r`; `p = 1/3`, `ℚ(i)` | `start + 16r(w+1) = pR/2 + r(8R + 16(w+1)) + 10p log(3/p) ≤ pR/2 + p + 10p log(3/p)`; deficit `3e^(−g) + 4r ≤ 4e^(−g)`; `(1/3)log 9 = 0.7324 ≥ 1/3`; `3/e = 1.1036`; `(log 2)/6 = 0.1155` | holds | none |
| 3.12 | `m = 3, 8`; `g = 1` | `16 ≤ 36`, `64 ≤ 64`; `4r_K ≤ e^(w+4g)` from `r_K ≤ e^w`, `4 ≤ e⁴`; `8me^(−8g) ≤ me^(−g)/10` iff `80 ≤ e^(7g)`; `load(ℚ, 1, log 2, 1, 0, 1) = 1.059660 + 1.442695`; `8⁶·64 + 13 = 16777229` | holds | none |
| 3.13 | `c = 1 + i`; loss | `har ∈ {2, 0}`, `abs σ(c) = √2`, `2 ≤ 2.83`, `2 ≤ 5.22`; `e^(2−12g) ≤ e^(−g)/20`; loss `n_K(me^(−g)/10 + e^(−g)/10) ≤ n_K m e^(−g)/4`; two masks: `m(ℓ_l + ℓ_r) + n_K m e^(−g)/2 ≤ mℓ_b + n_K m e^(−g)` | holds | none |
| 3.14(d), (e) | `ℚ`, `r = 1`; `n_K = 2` | `discFactor·R/2 + λ ≤ 2λ ≤ 8λ·(1/2) ≤ 8λ log(2/ℓ)`; `1 + 32 + 4096 = 4129`; `2e^(−4) = 0.0366`, `2e^(−6) = 0.0050 ≤ e^(−1)`; output matches both clauses of `Packets(P, D)` of PressureLawsAndTaggedPackets §2.12 (`w ≥ 0` in the second) | holds | none |
| 4.15(a), (b), (b′), (c′) | `ℚ(i)`, `ℚ(√−2)`, `ℚ(√2)`, `ℚ` | `ℚ(i)`: `n = 2`, `d = −4`, `R = log 2`; `ℚ(√−2)` totally complex without `√−1`: covered by (b′), not by (b); `ℚ(√2)`, `ℚ` excluded by both (and over `ℚ` no design exists: one embedding, fibres of two impossible, so no studio); Engines quantifies over Galois totally complex `K`, which gives the studios for `ι` and every `j : F → F` | holds | none |
| 0.11 register | `n = 10`, `f = (3, 4)` | `roll = (0, 3, 34)`, digits `0, 0`; tail sum `Σ_(t≥1) n^(−t)·e^w/2 = e^w/(2(n−1)) = 0.556`; `0.4`, `0.34` within | holds | none |

**Lean form.** Elaborated from the content checkout: two warnings, both "declaration uses `sorry`" (lines 125 and 137), nothing else. One-tactic probe on both theorems, on copies: `simp`, `rfl`, `infer_instance`, `exact?`, `aesop`, `trivial` each fail on each; neither is padding. The file has no `variable`, so no binder can be lost; the elaborated types are the README's 0.12(b). All ten names the README gives in code font as this roadmap's (`Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft`, `exists_reach_coarse`, `exists_reach_sharp`) are declared.

**Headline theorems.** From the Summary: the coarse step (2.10(b), with 2.10(c)), the cut (3.11(c)), propagation (4.15(b)), the two-objective programme (0.12(b)). The programme is stated in both clauses. The other three are named in the module docstring as not statable, with the missing carriers (setups, desks, batches, the interfaces of PressureLawsAndTaggedPackets), which neither pinned library has.

**Duplication.** Searched the open roadmaps and main by object for the two-objective programme, perturbation plans, the radix register, lattice points in Hartley boxes, a Ruzsa inequality for flow entropy, and "a field with a square root of −1 is totally complex": no roadmap on main or earlier in the merge order states any of them; Mathlib has `isTotallyComplex_of_algebra` and cyclotomic total complexity, not the claim of 4.15(a). What PressureLawsAndTaggedPackets and RankAndOrderOfVanishing state is cited, not restated.

Overlap check: read PressureLawsAndTaggedPackets (open), ArithmeticTensorProductFormulaPartVII and PartVIII (open, by scope only; no roadmap on main is close); nothing shared with them. The board package PressureLawsAndTaggedPacketsPartXI states the calculus of Layer 0 (its sections 1.1–5.14 against 0.1–0.14 here): owner by the merge order is this roadmap (it is earlier), and that package must cite Layer 0.

**Supplier order.** Dependency check: `depcheck: 94 roadmaps, 400 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED), with PressureLawsAndTaggedPackets and RankAndOrderOfVanishing read at the heads of the pull requests that add them. No `gap:` and no "must provide" in the README; `additions.json` holds 17 records, all sections of this roadmap, no unit file; each of the three planned statements is written (0.1–0.14; 0.2(e) and 0.4(b); 0.8(a)).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.9, 1.10, 2.1 | yes | yes | cuts and products, `branch(v, 0)^n` in Tag, PowerTag, batches, the tag rule for Galois `K` |
| 0.2 | PressureLawsAndTaggedPackets §§1.3–1.9, 2.2, 2.3, 2.9 | yes | yes | flow laws with `ent ≤ rangeLog`; Grading's merge, kernel (with the stamped budget and the subgradient) and block; Upgrade |
| 0.3 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5, 2.6 | yes | yes | harvest's clause for a Galois field mapped into the field of the setup |
| 0.4 | PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5, 2.12 | yes | yes | the tiling: fundamental domain of volume `abs(d_F)^(1/2)` in the sup-ball of radius `r_F` |
| 0.5 | PressureLawsAndTaggedPackets §§1.8, 2.3 | yes | yes | |
| 0.6 | PressureLawsAndTaggedPackets §§2.3, 2.9 | yes | yes | |
| 0.7 | PressureLawsAndTaggedPackets §§2.1, 2.5 | yes | yes | sensor clause, loss `e_x − e_y ≤ ℓ_b` |
| 0.8 | PressureLawsAndTaggedPackets §§1.7, 2.3, 2.9 | yes | yes | contexts, Dom with a spectator, Free |
| 0.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Free |
| 0.10 | PressureLawsAndTaggedPackets §§1.10, 2.6, 2.9 | yes | yes | Scale, Fit (`a/2 ≤ a_b`, `b_b ≤ 2a`, `b_b ≤ 1.7a_b`), `rate` |
| 0.11 | PressureLawsAndTaggedPackets §2.12 | yes | yes | `r_K ≥ 1` |
| 0.13 | PressureLawsAndTaggedPackets §§1.11, 2.3, 2.6, 2.8, 2.11 | yes | yes | edge, target, Gaussian (`g ≥ 10`, `B + g ≤ w`), the cube clause of Caps |
| 0.14 | PressureLawsAndTaggedPackets §§2.8, 2.9, 2.11 | yes | yes | SeedGate(D) with inner band `b`, outer band `c`, cube `Lw + LD log(2L/ε)` |
| 1.1 | PressureLawsAndTaggedPackets §§1.9, 1.10, 1.11, 2.8, 2.10 | yes | yes | designs, Good in both modes |
| 1.2 | PressureLawsAndTaggedPackets §§2.3, 2.5, 2.11 | yes | yes | both clauses of Caps; destruction's caps for every `m` |
| 1.3 | PressureLawsAndTaggedPackets §§1.9, 2.8, 2.10 | yes | yes | alphabets, the coupon desk |
| 1.4 | PressureLawsAndTaggedPackets §2.10 | yes | yes | Works |
| 1.5 | PressureLawsAndTaggedPackets §§2.3, 2.6, 2.10 | yes | yes | `#I ≤ DL(g + log L)` in hard mode |
| 2.7 | PressureLawsAndTaggedPackets §§2.10, 2.11 | yes | yes | fee bounds of Good; caps |
| 2.8 | PressureLawsAndTaggedPackets §2.11 | yes | yes | Calibrated with `δ ≤ a ≤ B`, `b ≤ 2a`, `b − a ≥ δ` |
| 2.9 | PressureLawsAndTaggedPackets §§2.10, 2.11 | yes | yes | the perturbation clause of Gates |
| 2.10 | PressureLawsAndTaggedPackets §§1.10, 2.10, 2.11 | yes | yes | Coarse; destruction's elimination clause for Galois totally complex `K` |
| 2.10 | RankAndOrderOfVanishing §4.1 | yes | yes | `P(σ)`: one `C > 0` on `y ≥ 1` |
| 3.12 | PressureLawsAndTaggedPackets §2.12 | yes | yes | `discFactor` |
| 3.14 | PressureLawsAndTaggedPackets §2.12 | yes | yes | both clauses of Packets |
| 4.15 | PressureLawsAndTaggedPackets §§2.10, 2.11, 2.12 | yes | yes | Engines: every Galois totally complex `K` and `κ : K → F` |
| 4.15 | RankAndOrderOfVanishing §4.1 | yes | yes | |
| 4.16 | PressureLawsAndTaggedPackets §2.12 | yes | yes | |

Named in prose only: PressureLawsAndTaggedPackets §2.13 (caps from the pressure laws and rebates, `K` Galois) and §5.8 (destruction under WAPI from the pressure laws, harvest and rebates): both read, both say what the README says of them.

**Downstream use.**

Downstream use: propagation 4.15(b) (the filed end goal; consumer SimultaneousArithmeticRealization), 9 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; `F` Galois with `√−1` → Mathlib and 4.15(a); setup over `(F, S)` → §1.9 there; pressure laws → §2.5; harvest → §2.6; Gaussian coupons → §2.8; destruction → §2.11; `Engines(P, C)` → §2.10; conclusion `Packets(P, D)` → §2.12, and `P(1/2)` → RankAndOrderOfVanishing §4.1; `D` from `C` alone → 3.11(b), 3.12(a), 3.14(d).

Downstream use: the coarse step 2.10(b) (the coarse input of PressureLawsAndTaggedPackets §2.11), 5 clauses: `K` Galois, `κ : K → F` → Mathlib; the five interfaces → as above; `Studio(P, κ, C)` → 2.10(b) with Gates of §2.10; `Coarse(κ)` → §2.11; route → 0.12(b), 0.14(e), 2.9(b), 2.10(a).

Downstream use: the cut 3.11(c), 5 clauses: narrow wing → 0.14(a); flies, cost, deficit → 0.10(a); `r_K` → §2.12; `c(C)` → 3.11(b) with 0.12(b); calibration → 2.10(c).

In Lean none of the three can be written at the pins (no carrier for setups, desks or batches in Mathlib or Tau Ceti), so no scratch statement was possible; the programme they rest on is stated and elaborates.

**Copyright, licences and scope.**

Source independence: 12 passages compared with 2 sources (Lemma 3.130, Theorem 3.24, the headings of 3.6.9–3.6.17, and the docstrings of `Exchange`, `Hard`, `Soft`, `Studio`, `Cut`, `Mask`, `Payload`, `propagate` against the README's and the Lean file's prose), none shared beyond a statement's data (longest run 7 words, N02); largest share OAI26lib, 29 of 51 locators; contents compared with OAI26lib (a flat folder of files, whose import order is the dependency order) and with OAI26RHE §3.6 (3.6.9–3.6.17 run widths, high orders, zeros, minimisation, successive orders, encoding, specialisation, height, common system; the layers run calculus, plans, steps and coarse step, cut and packets, propagation): independent.

Research link: the headline targets are the last stage of the packet estimates (Theorem 3.24, Lemma 3.130) of OpenAI's machine-written preprint of 2026 on the Riemann hypothesis for elliptic curves over `ℚ`, in the form its formal library proves; rests on the README (Summary, 4.16) and on OAI26RHE and OAI26lib as read. No refereed publication states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), which carries the coarse step, the cut, the programme and propagation (read at commit 25d68c0). Field: number theory. No cited author matches the pull request's author.

**Filed text.** Compared the five opening paragraphs (scope, the analytic input, statuses, owned elsewhere, notation), §§1–16 and "Why it matters" with the Summary, Conventions and sections 1.1–4.16: every numbered statement is carried with its hypotheses, quantifier order and constants (renamed letters only), every "proved in the collection's Lean development" status is carried (2.8, 2.9, 2.10(b), 3.11(c), 4.15(b)), and T1/T2 stand at each route. Citations of Part I follow that text to PressureLawsAndTaggedPackets under its present section numbers; the filed citations of Parts XI, IV and V, which the dependency and section checks refuse, are carried as Layer 0, as the plan records. Beyond the filed text: Layer 0, the general forms 3.11(c′), 4.15(b′), 4.15(c′), the Lean statement of 0.12(b), the Checks, and the consumers section; all checked above.

Filed text: 21 sections compared; departures: none

## Not verifiable

- `Sharp/LP/Seed.lean` of OAI26lib (the width lemma of 0.12(c)): the sources service returned the address as an unrecognised file, and the text is not among those held for the manifest. Its use in `Sharp/LP/Coarse.lean` agrees with the README at `n = 2`; the general constants `Y = X + 100z(X + Θ)` and `Y/z²` are consistent with that use (`101Ct`, `404Ct`) but were not read in the declaration.
- The statuses "proved in the formal library" were checked as text (no `sorry`, no `axiom` in the files listed); nothing of OAI26lib was built.
- Not opened declaration by declaration (outside the sample; the design review's table covers them): 0.1, 0.3, 0.5, 0.8–0.11, 0.13, 1.1, 1.4, 1.5, 2.6.
- The contents of the planned parts III, IV, V and X named in 4.15 and 4.16 exist on the board only as filed texts or designs; I checked one claim (Gaussian coupons from the sensor laws at a place with a ring map `𝒪_F → ℤ/p`, in the filed text of PressureLawsAndTaggedPacketsPartIV, its §9) and not the others.

## Source issues

- none

## For the human reviewers

- **Ownership.** Layer 0 (0.1–0.14) and the board package PressureLawsAndTaggedPacketsPartXI (its 1.1–5.14) state the same calculus; the merge order has this roadmap at 63 and Part XI at 64, and the filed text has Part XI as the supplier. One of the two must cite the other.
- **Licence.** The eight definitions of `Suggested.lean` agree in name, binder names and body with `lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean` of github.com/openai/math (field names `shiftH`, `shiftL` renamed); the manifest records Apache-2.0, which I did not open.
- **Licence.** Both sources are machine-written and unrefereed; the manifest classes the repository as an author's page.
- **Conditional conclusion.** The conclusion `P(1/2)` of 2.10(c) and 4.15(b) is a bound `θ(y) − y = O(√y log² y)`; it is reached only through the hypothesis destruction, whose second clause yields it from the coarse input (README Conventions, "The analytic input").

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2308123dfd8f6fa2d5709a61b047ba503ff63d26", "job": "REV-PKG-PressureLawsAndTaggedPacketsPartXII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
