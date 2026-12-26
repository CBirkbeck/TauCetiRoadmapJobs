<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46446#issuecomment-8095157101 -->
Review (claude) of 52f7026

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: mathematics. Headlines 5.16(c), 5.17 and the central notions are carried by openai/math (Second.lean, Main.lean, Play/, Launch/; unrefereed) and are met by maintainers' decision 1. Headline 2.5(f), the rounding estimate for every S ≥ 1 and every monotone 1-Lipschitz c over ℝ, is wider than Launch/Step.lean's case (c = chop, S = skips); no refereed source for it in the design's three sources. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its reprint header, concerns replacement, not rounding.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 32 passages compared with 3 sources (the 17 locator blocks against the 56 files of OAI26lib, the 9 distinct locators of OAI26TSF, Cha06 Theorem 1.1, and 5 further prose passages: the Summary's account of the build and the opening of Layer 4 against the outline of OAI26TSF §13.2, the comparisons of 2.4 and 3.9 against the openings of §§13.2.7 and 13.2.6, the differences of 5.17 against Theorem 13.5), none shared beyond two section titles of five words each (OAI26TSF §§13.2.7, 13.2.8); largest share OAI26lib, 17 of 34 locators; contents compared with the file layout of OAI26lib (Play/, Launch/) and with OAI26TSF §§13.2.1–13.2.9: independent, each layer draws on both folders and on several manuscript subsections out of their order.

**Research link:** The extraction theorem (5.17) is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), one input of that collection's route to zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups (README Summary; OAI26TSF §13, read). Layer 4 is a Lindeberg replacement in the sense of Chatterjee (2006), Theorem 1.1 (read).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The variance identity of 1.2(d) is stated for a seating, but the filed statement and the formal development give it for every seat map.

   An implementer who follows 1.2(d) will state the identity with two hypotheses it does not use (|I| accuracy-moderate, and e(j, i) < J·|I|), and the roadmap then carries a weaker statement than the one it was asked to carry. In 1.2(d), `packages/ExtractionOfGaussianFlagsPartVI/design/README.md` line 114, the identity lineVar(f, jump f, stamp_e(quant v − quant w), 0) = σ(dequant quant v, dequant quant w)² is introduced by "for a seating e". The filed text, board issue 42168 §2(d), has no such restriction: in that section a seating is named exactly where it is needed ("For a seating, J·|I| ≤ N, …" in (b)) and (d) is about the seat map e of the section. OAI26lib, Play/Target.lean, `stamp_total` (line 48 of the worker's text of that file) takes `e : Seats I` and any two integer vectors, with I hyperfinite and nothing else; `Seating` enters only in `Seating.walk` below it. The design's own route for (d) ("each i occupies the J positions e(j, i)") uses injectivity alone, and the plan's target 1.2 (`design/plan.json`, the statement at line 65) already states (d) without the restriction, so README and plan disagree.

   The smallest change: in 1.2(d) replace "for a seating e and temperatures v, w" by "for a seat map e and temperatures v, w". Tested on a seat map that is not a seating: I = {1} and e(j, 1) = N − J + j for j < J, an injection [J] × I → Bank as J ≤ N, with e(0, 1) = N − J ≥ J = J·|I| by (C1), so the second clause of a seating fails. For v = 1, w = 0 the stamp is δ_ℤ at the J positions N − J, …, N − 1 and 0 elsewhere, so lineVar(f, jump f, ·, 0) = f·J·(launch(f)/δ)²·δ_ℤ² = f·J·launch(f)² = log 2 = σ(1, 0)²: the identity holds, as the filed statement says. The uses in 4.14(b) are at seatings and are unaffected.

**Summary.** Possibly out of scope: the added real rounding headline 2.5(f) is wider than the formal development's special case and has no refereed source in the design. Changes are needed for one finding: 1.2(d) states the variance identity only for seatings, where the filed text and the formal development state it for every seat map (the pattern of the earlier finding on stamp validity, in a clause that repair did not touch). The seven applied repairs of the first round are all in place and correct, and the eighth (the three sibling suppliers) is settled for ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV, whose designs now exist; ExtractionOfGaussianFlagsPartV still has no design, which this design cannot repair. Every one of the fifteen sampled sections was read against the formal library, statement by statement, with no other discrepancy; there are three small corrections and two format notes, none blocking.

## C01 — The Check of 1.1 on a type that does not fit speaks of a type of cardinality Cloud_691000000, and no type has that cardinality.

Cloud_i = exp(Slack_i) (HyperfiniteLengthCategoriesPartII §5.14(d)) with Slack_i = 2^(Slackbits_i) a positive hypernatural, and eⁿ is irrational for every integer n ≥ 1, so by transfer Cloud_i is not a hypernatural and is the internal cardinality of nothing. The Check (line 103) therefore tests an object that does not exist. One that exists and makes the same point: a hyperfinite type of cardinality 2^(SlackN_691000000), for example the internal maps [SlackN_691000000] → Bits. Its log-size is Slack_691000000·log 2 ≥ Slack_691000000/2, which exceeds every standard power of Slack_692000000 by (C3), so it does not fit; and its cardinality is at most Cloud_691000000 < Cloud_685000000, so the bound of (a) alone does not characterise fitting.

## C02 — The classification of 4.13 attributes to Cha06, Theorem 1.1, a comparison "using only the first two conditional moments"; the theorem's bound also uses third absolute moments and three bounded derivatives.

Cha06, Theorem 1.1 (Cha06 lines 56–67) bounds |Ef(X) − Ef(Y)| by Σ_i (A_i·L₁(f) + B_i·L₂(f)/2) + n·L₃(f)·M₃/6, where A_i and B_i are the discrepancies of the first two conditional moments of X_i given X_1, …, X_(i−1) and M₃ bounds E|X_i|³ + E|Y_i|³. A reader of line 430 would take the dependence to enter through two moments and nothing more. The sentence is right about where the dependence of X on its past enters; say that, for example "through the first two conditional moments of each coordinate of X given the previous ones, with a bound on third absolute moments".

## C03 — The plan's target 5.16 states clause (b) for "a Marked deck" and drops Box(rawRad) and the first statistics that the README and the library require.

`design/plan.json`, target 5.16 (the statement after line 699), reads "(b) the same from a packed tray with 1/res(b*) ≺_peak share and a Marked deck on its lab, with a sampling for every(Col, every(Col, act p))". README 5.16(b) (line 493) and OAI26lib, Play/Cast.lean, `finale` (hypotheses `box : d.Box rawRad`, `first : d.First`) both require the deck to have Box(rawRad) and the first statistics; the zero deck on a packed tray is Marked and boxed and has no first statistics (its (low) clause fails). Add "with Box(rawRad) and the first statistics" to the plan's sentence, as the first round did for targets 1.2 and 1.3.

## N01 — "next to which the section below goes" (the entry for PolyaUrnsAndExchangeableSequences, line 631) reads as if the planned section stood beside §1.2; the same sentence places it at the end of Layer 1, after §1.5. Drop the clause or say "which the section below uses".

## N02 — The last clause of Accent in 4.14 (line 441), "act(sew p) and act(p), for p ∈ m, rest the probe bank", quantifies twice in one phrase: act(sew p) for every permutation p of I, and act(p) for p ∈ m (Accent's `rotate_rest` and `menu_rest`). Two short clauses would read unambiguously.

## The first round's findings, one by one

| Earlier finding | State | The repaired passage |
| --- | --- | --- |
| F01 (three suppliers without sections) | settled as the repair recorded it; the reason holds | ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV have accepted designs on the board's main branch; I opened §§1.2, 2.4, 2.5, 2.6, 2.7, 2.8 of the first and §§1.1, 6.20 of the second, and each states what is used (below). ExtractionOfGaussianFlagsPartV has only its filed text and triage: no design of it exists for this design to cite or to repair, and its sections cannot be planned here. Not raised again. |
| F02 (stamp validity narrowed) | repaired | 1.2(c): "stamp_e(quant v) and stamp_e(quant v − quant w) are valid weights for all temperatures v, w on I"; `stamp_valid`, `stamp_change_valid` have no hypothesis. The same pattern survives in 1.2(d): R01. |
| F03 (curve parameters) | repaired | 4.13: "for accuracy-moderate a, s ∈ ℝˢ, hot(a, s) and slope(a, s) are the curves …; and for a ∈ ℝˢ and s > 0, lamp(a, s) is the curve x ↦ w(s, x + a)"; these are the binders of `hot`, `slope`, `lamp` in Play/Curves.lean. |
| F04 (signed peel) | repaired | 3.9 Check: "\|peel_clip(y)\| = \|y\| − clip/2 ≥ \|y\|/2 (… at y = −2clip it is −3clip/2)"; 4.13 route: "the term 8t²·peel_clip(y)² of the bound is then not needed and only enlarges it". |
| F05 (tiny fuel) | repaired | 3.11 Check: "the condition bears on J·launch(f)², not on launch(f)". |
| F06 (empty read set) | repaired | 2.7 Check: "energy Y(r, plus) itself is not required to be small for every read set. At r = ∅ both energies are nGoal-negligible by (zero)". |
| F07 (radius of a glass move) | repaired | 3.10(a): "for r ∈ ℤˢ with 0 ≤ r and r moderate at polish, a glass at peak sends a deck with Box(r) to a wed deck with Box(r) and budget 1"; `Deck.flash` has exactly `0 ≤ r` and `polish.Mod r`. |
| F08 (plan hypotheses) | repaired | plan 1.2: "for the approximation x =ₐ bucket(x)/δ in (c): x accuracy-moderate"; plan 1.3: "for (a): I hyperfinite with \|I\| accuracy-moderate, and log(\|m\| + 1) accuracy-moderate". The same pattern in target 5.16: C03. |

## Scope, sources and research

Source independence: 32 passages compared with 3 sources (the 17 locator blocks against the 56 files of OAI26lib, the 9 distinct locators of OAI26TSF, Cha06 Theorem 1.1, and 5 further prose passages: the Summary's account of the build and the opening of Layer 4 against the outline of OAI26TSF §13.2, the comparisons of 2.4 and 3.9 against the openings of §§13.2.7 and 13.2.6, the differences of 5.17 against Theorem 13.5), none shared beyond two section titles of five words each (OAI26TSF §§13.2.7, 13.2.8); largest share OAI26lib, 17 of 34 locators; contents compared with the file layout of OAI26lib (Play/, Launch/) and with OAI26TSF §§13.2.1–13.2.9: independent, each layer draws on both folders and on several manuscript subsections out of their order.

Research link: The extraction theorem (5.17) is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), one input of that collection's route to zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups (README Summary; OAI26TSF §13, read). Layer 4 is a Lindeberg replacement in the sense of Chatterjee (2006), Theorem 1.1 (read).

Scope: POSSIBLY OUT OF SCOPE — Field: mathematics. Headlines 5.16(c), 5.17 and the central notions are carried by openai/math (Second.lean, Main.lean, Play/, Launch/; unrefereed) and are met by maintainers' decision 1. Headline 2.5(f), the rounding estimate for every S ≥ 1 and every monotone 1-Lipschitz c over ℝ, is wider than Launch/Step.lean's case (c = chop, S = skips); no refereed source for it in the design's three sources. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its reprint header, concerns replacement, not rounding.

## Verified sound

**The sampled sections against OAI26lib.** All fifteen sampled sections, and 2.4 and 3.9 with them, were compared with the cached texts of the 56 files named in the README (file names relative to lean/OAI/NumberTheory/EllipticRank/XTR). For each I read the definitions and the binders of the theorems named in the locator, not the proofs' tactics.

| Section | Declarations opened | Result |
| --- | --- | --- |
| 1.1 | Dials (Deep, constants, Bank, Pairing), Page (Cell, val, entr, val_entr, entr_ne, Row, Tok, readName, pathName), Fits (Fits, prod, arr, of, cloud, test, fits_finset) | definitions and (a), (b) as stated; constants of the Conventions table agree (16 checked) |
| 1.2 | Seat (Seating, seat, bankSpin, stamp_spin, Seating.le/span/short), Round (bucket, bucket_close, stamp_valid, stamp_change_valid), Target (launch_gain, stamp_total, Seating.walk), Band (Fuel) | (a)–(c) as stated; (d) narrower than `stamp_total`: R01 |
| 1.3 | Keys (compile, cost), Stock (Stock, farm), Skew (gap_split, Thin.near, Thin.pair, smoke), Silent (append, silent) | six clauses of a stock, (a)–(d) as stated |
| 2.5 | Rocking (pole_near, cast_opp, jog_step, offset, launchBay), Step (run, range, step, pay, gentle, dial_cell), Wind (overhead, tune_box, tune_soft, tune_near, hornBay), Track (follows) | (a)–(e) as stated; (f) proved independently (below) |
| 2.6 | Atom (effect, side), Deck (Deck, Plays, Box), Gain, Numbers (Y, X, Wind, M, Vane, wallop_eq), Act (Spot, spin, hold, Even, Free), Line, Linear (line_eq, line_zero, line_add), Melt | as stated |
| 2.7 | First (peel, burn, First), Pack (seed, horn_near, primed), Rehearse (perform, marked), Cast (Matches, Marked), Melt (First.melt, First.mean) | seven clauses, (a)–(e) as stated |
| 3.8 | Output (Sampling), Spool (Display, array, noise, display_echo, roll), Project (sample) | as stated |
| 3.10 | Move (Wed, send, Wed.plays, Expense, Expense.trans, Mirror, Safe), Dance (flash, slice_expense, dance), Build (write), Screen (screen, Solid.project), Tower (carry) | (a)–(e) as stated, with the repaired radius hypotheses |
| 3.11 | Late (Late, Band.inside, First.late), Watch (First.vane), Connect (Even.send, Even.release, Rest.raw) | as stated |
| 4.12 | Span (gain_step, tiny_span, prefix_avg), Predict (Predict, Plays.predict, Plays.model, first, second) | (a)–(f) as stated |
| 4.13 | Local (local_heat), Curves (hot, slope, lamp), Walk (Walk, blur_sq, first, last, step, mild), Step (Late.step) | (a)–(c) as stated, with the repaired domains |
| 4.14 | CLT (Late.clt), Field (field, Safe.field, Box.field, Late.field), Accent (shelf, indicator_field, keeps, rotates, Accent), Connect (Accent.send) | (a)–(e) as stated |
| 5.15 | Output (Show, Deck.output) | eight hypotheses, as stated |
| 5.16 | Run (Deck.play), Cast (First.cast, Marked.transfer, finale), Second (Fields.output) | (a)–(d) as stated |
| 5.17 | Main (solver), Fields (Equipped.fields), Output (Output) | the term is `(h.fields n).output`; statement as in ExtractionOfGaussianFlags §2.8 |

**The manuscript and Cha06.** OAI26TSF: §13 begins on p. 348, Theorem 13.5 is stated on p. 350, §13.2 runs pp. 352–382, §§13.2.2, 13.2.6, 13.2.7, 13.2.8, 13.2.9 begin on pp. 354, 365, 371, 375, 379, Definition 13.14 is on p. 367; the printed page numbers equal the page positions (running heads of pp. 348, 350, 354, 365, 371, 375, 379 read). Each comparison sentence was read at its place: probes and a prescribed variance (§13.2.6), additivity for disjoint and complementary blocks and boundaries shifted within half a mesh (§13.2.6), the pairing with an independent test and Reed–Solomon evaluation (§13.2.7), idempotent labels (Definition 13.14), tests with three derivatives, a quantile comparison and W₂ (§13.2.9). Cha06: Theorem 1.1 is in Section 1; see C02.

**Adversarial pass.** Values computed by me; "exact" means exact rational arithmetic.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 clamp | cap as a symbol; x = 0, cap, cap + 1, −cap − 5 | entr = cap, 2cap, 2cap, 0; val∘entr = 0, cap, cap, −cap; variance instruction 2cap + 1 never reached | (b) holds; needs \|x\| ≤ cap | none |
| 1.1 Check, a type that does not fit | cardinality Cloud_691000000; cardinality 2^(SlackN_691000000) | the first is exp of a positive hypernatural, not a hypernatural; the second has log-size ≥ Slack_691000000/2 and cardinality ≤ Cloud_691000000 | the Check's object does not exist | C01 |
| 1.2(c) | x = ±1/(2δ), ±1, 2δ; v = 2δ, w = −2δ | bucket = 0, −1, ±δ_ℤ, δ_ℤ²; stamped difference 2δ_ℤ² ≤ cap; error at 2δ is δ | validity unconditional, approximation needs moderation | none (repair holds) |
| 1.2 bankSpin | I = {1, 2, 3}, p = (1 2 3), v = 1_({1}) | reads e(j, 2): value δ_ℤ on both sides; with p⁻¹ reads e(j, 3): 0 | direction pinned | none |
| 1.2(d) | I = {1}, v = 1, w = 0; a seating; the seat map e(j, 1) = N − J + j (not a seating) | f·J·(launch/δ)²·δ_ℤ² = log 2 = σ(1, 0)² in both | holds beyond seatings | R01 |
| 1.3(b) | 1000 random real quadruples (bilinear model); X = 1, Y = Z = W = 0 | gap − \|X − Y + Z − W\|² and left side − gap both below 3·10⁻¹⁴; 1 = 1 | equality in the bilinear case | none |
| 1.3 rectangles | (a, full, ā, ∅), (queue_j, queue_(j+1), p_j(ink full), ∅), (r, r ∪ {u}, {u}, ∅), (a, b, ā, b̄) against Rect of HyperfiniteLengthCategoriesPartVI §4.13(d) | each element satisfies one of the two alternatives (first for u ∈ a, second for u ∉ a, and so on) | all four are rectangles | none |
| 2.4(c) (route of 2.5 uses it) | B = res Q_509600000, pearl = res Q_509100000, h = res(1/Q_509200000), ρ ruby-negligible | 2/(BH) ≤ 1/(2H·pearl) as B ≥ 4·pearl; ρ/(hH) ≤ 1/(2H·pearl) as ρ·Q_509200000·2Q_509100000 < 1 | sum ≤ share/pearl | none |
| 2.5(f) | exact: S = 1…15, a = p/30 for −90 ≤ p ≤ 90, c ∈ {identity, clip to [−1, 1], x/2, 0, max(x, 0)}: 13,575 cases | 0 violations of the three inequalities; largest ratio mean/bound 0.934; S = 2, a = 3/5, c = id gives 1/50 ≤ 1/2 | holds | none |
| 2.5(f) controls | S = 0, a = 1/2; S = 1, c = 10x, a = 9/10 | ramp_0 = 1 > 1/2; 81 against 10 | both hypotheses needed | none |
| 2.5(c) scale | rawRad = Q_507100000, skips = Q_509050000 | 2·rawRad/skips times any power of Q_509000000 is < 1 by (C1) | peak-negligible | none |
| 2.6 variance atom | y with \|y\| ≤ clip; y = clip + 1; c = entr(−3); c = entr(0) | y² + 2clip·y; clip² + 2clip(clip + 1); side = minus with slope 3; effect 0 | as in the Checks | none |
| 2.7 peel | b = 2, 8001 points y ∈ [−8, 8]; a ∈ {0, 0.3, 1} | peel = 0 on \|y\| ≤ 1; \|peel\| = \|y\| − 1 for \|y\| > 2; peel² ≤ max(y − a, 0)² + max(−y − a, 0)² throughout; peel(−4) = −3, peel(1.5) = 0.5 | burn ≤ smoke for a ≤ b/2 | none |
| 2.7 empty read | r = ∅ in the stock's family | ⌊K·jog(k)⌋ = ⌊k/skips⌋ = 0 for k < skips, so horn(∅, plus) = 0 and both energies 0 | repaired Check true | none |
| 3.8 counting | \|P\| = 2, w = b = 1, n = 3; n = w = b | 4³ = 64 = 4·16; \|S\| = 1 | cardinalities agree | none |
| 3.9(a), per score | c = 2, 8001 points | y² ≤ min(\|y\|, c)² + 4·peel_c(y)² at every point | holds with the absolute value | none |
| 3.9(c) | δ_ℤ bins of width ≤ 1/δ² | total ≤ 1/δ < 1/catchMax as 503500000 > 502000000; fuel in [1/Q_2001, 3catchMax] | a bin of width > 1/δ² exists | none |
| 3.10(a) | r = rawRad, pathRad, Q_509100000 | (0 ≤ r, polish-moderate) = (yes, yes), (yes, yes), (yes, no) | uses covered | none |
| 3.11 Check | f = 1/J | launch = √(log 2) = 0.832555; J·launch² = J·log 2, not accuracy-moderate | repaired Check true | none |
| 4.12(a), (c) | f = (0, 0, 3), n = 2; f = 1 before i and 0 after | 3 ≤ 6 at i = 1, 3 ≤ 0 fails at i = 0; avg f = i/N, jGoal-negligible for i ≤ Q_505000000ⁿ | existence and prefix weight | none |
| 4.13(a) | y = 3c/4, y = 2c (c = clip); t = 0 | peel = c/4, 3c/2; right side t²(2/δ + c²/2), t²(2/δ + 18c²); route's left bound t²(1/δ + 7c²) at 2c; 0 = 0 at t = 0 | bound holds without peel vanishing | none |
| 4.13 curves | lamp(0, −1) at 0, 1; hot(a, 0)(0) | 0.5, 0.158655 (decreasing); a | domains needed, now stated | none |
| 4.14(b), (d) | v = 1_({i}), w = 0, a = 0; w = v; \|x\| ≤ maxRad | (log 2)/2 = 0.346574 against 0 for the zero family; max(a, 0)²; maxRad/(δ·K) ≤ Q_508000000 | law excludes the zero family; box certRadius | none |
| 5.15 | v = 0 | cert = 0 exactly (the `if` of `field`), not merely ≈_peak 0 | (zero) asks equality | none |
| 5.16 | b* against height | res(height)/res(b*) peak-negligible as 509800000 > 509400000, 509000000; ratio 1 at b = height | hypothesis of (b) met by the tray of 2.4 | none |
| 5.17 | the term against the two halves | `Equipped.fields` gives Fields(V, P) with the same V and P; `Fields.output` needs no further premise (it derives ledgerD ≤ G and ≤ H from the fields) | composes | none |
| Planned Pólya section | n = 2, k = 0 fair signs; constants (1, 0); k = n − 1 | 0 = 0 on {X_0 ≠ X_1}; 1 ≠ 1/2 without exchangeability; ℐ = σ(X) and identity trivial | statement and Checks true | none |

**Library declarations opened at the pins** (Mathlib 9a422c5, Tau Ceti f98bd9c): `Equiv.Perm.viaEmbedding`, `viaEmbedding_apply`, `viaEmbedding_apply_of_notMem` (Mathlib/GroupTheory/Perm/ViaEmbedding.lean); `MeasureTheory.condExp`, `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq` (Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean; it asks m ≤ m₀, a σ-finite trim, integrability and m-measurability, all met on a probability space); `TauCeti.Probability.ExchangeableAt`, `TauCeti.Probability.Exchangeable` (TauCeti/Probability/Exchangeability/Basic.lean; a predicate of X : ℕ → Ω → α and n, with no measurability of the X_i, which the planned section adds); `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq` (TauCeti/MeasureTheory/Function/ConditionalExpectation.lean). All eight backticked library names of the README exist under those names.

**Duplication.** The planned identity is not in the pinned Tau Ceti: `ExchangeableFamily.isRelativeCondExp_sampleMean` (TauCeti/Probability/Exchangeability/SampleMean.lean) conditions on the sample mean alone, and the `Contractable.condExp_*` statements of CondExp.lean concern futures of infinite sequences. PolyaUrnsAndExchangeableSequences on main has Layer 1 "the law of the draws" ending at §1.5, with no §1.6 and no mention of that id; the completed Exchangeability roadmap states the exchangeable σ-algebra on path space, not the finite block-symmetric identity. No roadmap on main or open states stocks, the rounding estimate, variance bands or the certificate construction.

Overlap check: read SamplingFromExpandingNetsPartII, SamplingFromExpandingNets, ObstructionToMixing, RestrictionSpacesOfStations, SimultaneousFeasibilityOfPricesPartIII; nothing shared (their "stock", "deck", "tray" and "stage" are other objects, and the Conventions already separate decks and walks from those of SamplingFromExpandingNets).

**Suppliers.** Section ids resolved: HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8, 4.9–4.12; Part II §§1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13, 5.14 (clauses (a)–(d) give 1/2 ≤ log 2 ≤ 1 and (C1)–(C4)); Part III §§1.1, 2.4, 3.9, 3.14, 4.15–4.17; Part IV §§1.2–1.4, 2.5–2.7, 3.10; Part VI §§2.5–2.7, 3.10, 4.12–4.16 (Rect in §4.13(d), center(j) = a + min(j, n)h and the incidence estimate in §4.16). ExtractionOfGaussianFlags: §1.2(a), (d); §2.4(b); §2.5(a)–(c), which the Summary's first headline paraphrases correctly; §2.6(a)–(d) with temperatures, spin and 1_s^c in its Conventions; §2.7(a)–(f) (Writes and Carries with the size conditions the routes of 3.10(d)–(e) meet); §2.8. ExtractionOfGaussianFlagsPartIV: §1.1(b)–(c), where bill_g(X, Y, Z, W) = quadGap(X, Z, Y, W)/4 + err·(d₁(X, 0) + d₁(Y, 0)) agrees with the use in 2.4(a), and §6.20. ExtractionOfGaussianFlagsPartV: its filed text has every clause cited here (§4 the scripts theorem, §11(a), (b), (d), (e), (g), §13(a)–(b), §14(a), (c), §16(b), (d), §19(a)–(b), §20(b), (d), §21(b), §22(b)–(c), §23(b), §24(a), (c), and the addition to RandomMatrices §2.5 for martingale differences), at the ids 1.4, 2.5, 2.9, 3.10–3.23, 4.24 that its triage fixes. PolyaUrnsAndExchangeableSequences §1.2 exists on main; §1.6 is the planned addition: general (any measurable finitely exchangeable family), in a roadmap on main, in a layer it has, listed under its supplier as a section the package adds.

Dependency check:

```text
candidate: ExtractionOfGaussianFlagsPartVI is not in the merge order yet; checked as if placed after HyperfiniteLengthCategoriesPartVI (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 804 edges, 0 problem(s)
```

Section check:

```text
sections: 0 finding(s) against 7d94085116c3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Headlines.** The README names three: the extraction theorem (5.17), the second half (5.16(c)), rounding averaged over shifted grids (2.5(f)). The Conventions plan the Lean file to state 2.5(f) against Mathlib (floor, a finite sum, monotone and Lipschitz hypotheses: all native) and to name the other two as not statable, their carriers (scales, length categories, flags, recipients, Fields) being in neither pinned library; that is so at the pins. 2.5(f) is no padding: its proof needs the pointwise estimate and the telescoping.

Downstream use: the extraction theorem (5.17, the statement VerticalFluxReduction and its Parts II and III take), 6 clauses: scales and length categories → HyperfiniteLengthCategoriesPartII §1.2, PartIII §2.4; recipient → ExtractionOfGaussianFlags §2.5(a); no port → its §2.5(c); equipped → its §2.5(b); Output(P) → its §2.6(b); the implication → ExtractionOfGaussianFlagsPartIV §6.20 composed with 5.16(c).

Downstream use: the second half (5.16(c)), 7 clauses: Fields(O, P) → ExtractionOfGaussianFlags §2.7(f); index set and menu of the stated sizes → 1.2(a), 1.3(a); located cube and stock → its §2.7(a)–(b), 1.3(c); family with the first statistics and marks → 2.7(a), (c), (d); sampling → 3.8(b); packed tray → 2.4(c); Show(P, m) → 5.16(b) through 3.9–3.11, 4.14, 5.15.

Downstream use: rounding averaged over shifted grids (2.5(f)), 5 clauses: integer S ≥ 1 → 2.5(f); c nondecreasing and 1-Lipschitz → 2.5(f); ramp_S → its formula in 2.5; the three inequalities → the route of 2.5(f), checked above; the bound 2R/S for \|c\| ≤ R → the same telescoping.

**Form.** No machine path, pull-request number, LaTeX delimiter or process word in the README or the plan; every section has a *Needs:* line and every layer its Dependencies; cross-roadmap citations are signed.

Filed text: 17 sections compared; departures: R01.

## Beyond the filed text

Unchanged from the first round except for the Checks the repair added: 2.5(f), the facts (C1)–(C4), the Checks, the table of names, the Cha06 comparison, the plan for the Lean file, and the placement of the filed Pólya addition as §1.6 at the end of its Layer 1 (the filed text names §1.2; the section follows the text to the id the layer's numbering gives).

## Not verifiable

- Elaboration: not available (this lane does not elaborate). A design has no `Suggested.lean`; no probe was run.
- ExtractionOfGaussianFlagsPartV has no design, so its sections were read in its filed text only. The clause letters cited here exist there; whether its design keeps them is for the package stage to resolve again.
- The Check of 3.10 on the identity cable rests on the definition of a cable in ExtractionOfGaussianFlagsPartV §3.18, which I could read only in that filed text; Expense(d, d, 1) and Mirror(d, d, g, g) themselves hold by unfolding.
- OAI26lib was read as text; nothing was built, and "proved in the collection's Lean development" was checked as the presence of closed terms in files without `sorry` or `axiom`, not by the kernel.
- No search of the literature beyond the design's three sources was made for a refereed statement of 2.5(f).

Automatic checks set aside as false positives: the nine citation leads of the resolver (eight sibling roadmaps "on no branch", which are designs on the board, and PolyaUrnsAndExchangeableSequences §1.6, the planned addition).

## Source issues

- none

## For the human reviewers

- Scope: headline 2.5(f) (README line 203) generalises OAI26lib Launch/Step.lean `Notch.pay` from c = chop, S = skips to every monotone 1-Lipschitz c and S ≥ 1; the design cites no refereed source for it.
- Order of admission: ExtractionOfGaussianFlagsPartV, cited here for 17 of its sections, has a filed text and a triage on the board and no design; whether this design is admitted before it is for the intake to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "52f70267719243d45d826a114ea015de6b6ef568", "job": "REV-DESIGN-ExtractionOfGaussianFlagsPartVI~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x70"} -->
