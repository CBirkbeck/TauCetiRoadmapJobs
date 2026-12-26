<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46446#issuecomment-8096061705 -->
Review (claude) of 9e8f242

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics. Headlines 5.16(c) and 5.17 and the central notions are carried by openai/math (Second.lean, Main.lean, Play/, Launch/; unrefereed, read) and are met by the maintainers' decision 1. Headline 2.5(f), the rounding estimate for every integer S ≥ 1 and every monotone 1-Lipschitz c over ℝ, is wider than Launch/Step.lean (c = chop, S = skips); neither development carries it and the design cites no refereed source for it. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its header, concerns replacement, not rounding.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 32 passages compared with 3 sources (the 17 locator blocks against the 56 files of OAI26lib they name, the 9 locators of OAI26TSF at their places, Cha06 Theorem 1.1, and 5 further prose passages: the comparisons of 2.6, 3.10, 4.13 and 5.17 and the classification of 4.13), none shared beyond two section titles of five words each (OAI26TSF §§13.2.7 and 13.2.8); largest share OAI26lib, 17 of 34 locators; contents compared with the folders Play/ and Launch/ of OAI26lib and with OAI26TSF §§13.2.1–13.2.9: independent (every layer draws on both folders, and the manuscript's subsections are met out of order: 13.2.2, 13.2.7, 13.2.6, 13.2.9, 13.2.6, 13.2.7, 13.2.8, 13.2.9; the layer order is forced by the needs lines 2.4 → 1.3, 2.5 → 2.4, 3.9 → 2.7, 4.12 → 3.11, 5.15 → 4.14).

**Research link:** The extraction theorem (5.17) is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), one input of that collection's route to zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups (README Summary; OAI26TSF §13, read). Layer 4 is a Lindeberg replacement in the sense of Chatterjee (2006), Theorem 1.1 (read).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the real rounding headline 2.5(f) is wider than the formal development's special case and no refereed source states it. The design is accepted: all six remarks of the second round are repaired as asked, the fifteen sampled sections agree with the formal library declaration by declaration, and no stated result, Check or route was found false. There are two small corrections (sections 2.7 and 3.9 use notions of 1.2 that their needs lines do not list; one sentence of the Conventions says the two headlines become statable with a Lean module that does not declare their carriers) and no format note, none blocking.

## C01 — Sections 2.7 and 3.9 use notions that 1.2 defines, and neither their needs lines nor the sections these lines reach list 1.2.

Work is scheduled from the needs lines, so 2.7 and 3.9 can be taken up before the section that defines what they are stated with. In 2.7 (line 255) Matches, place, perform and the clause (rotate) of Marked are stated "for a seat map k of I" and with e_p = bankSpin_k(p); seat maps and bankSpin are defined in 1.2 (line 109), as the library has them (Play/Seat.lean, imported by Launch/Rehearse.lean and Play/Cast.lean). In 3.9 (line 315) a variance band carries "a fuel f"; fuels are defined in 1.2 (line 109), although the library declares `Fuel` in Play/Band.lean. The needs line of 2.7 (line 270) reads "§§1.3, 2.4, 2.5 and 2.6" and that of 3.9 (line 323) "§§2.6 and 2.7"; following these lines downwards one reaches 1.1, 1.3, 2.4, 2.5, 2.6 and 2.7 only, never 1.2. The Dependencies paragraphs of Layers 2 and 3 (lines 287 and 383) and the prerequisites of targets 2.7 and 3.9 in `design/plan.json` have the same gap.

The smallest change: add §1.2 to the needs line of 2.7 (then 3.9 reaches it through 2.7; adding it there as well is clearer), to the two Dependencies sentences, and `target:1.2` to the two plan targets. No cycle arises: 1.2 needs 1.1 only.

## C02 — The Conventions say the two headlines "become statable with the Lean module of ExtractionOfGaussianFlags"; that module declares none of their carriers.

A reader of the paragraph "Formal statements" (line 83) is told where 5.16(c) and 5.17 will become statable, and the place named does not provide it. The Lean file of the accepted ExtractionOfGaussianFlags package declares two real functions (`gaussOwe`, `gaussTail`) and six theorems about them, and its own docstring lists the extraction theorem as not statable; it has no length category, recipient, Fields or Output. A roadmap's Lean file also imports no module of another roadmap. Replace the clause by what is true, for example "the two headlines become statable once the library has the carriers of HyperfiniteLengthCategories and its Parts II–VI and the definitions of ExtractionOfGaussianFlags §§2.5–2.7", or drop it.

## The second round's remarks, one by one

| Earlier remark | State | The repaired passage |
| --- | --- | --- |
| The finding (1.2(d) stated for a seating only) | repaired | 1.2(d), line 114: "and for a seat map e and temperatures v, w, lineVar(f, jump f, stamp_e(quant v − quant w), 0) = σ(dequant quant v, dequant quant w)²". Play/Target.lean, `stamp_total` takes `e : Seats I` and nothing else (OAI26lib, that file, line 48). The Check of line 124 now carries the non-seating map e(j, 1) = N − J + j. |
| First small correction (a type of cardinality Cloud_691000000) | repaired | 1.1 Check, line 103: "The internal maps from [SlackN_691000000] to the two-element type Bits form a hyperfinite type of cardinality 2^(Slack_691000000)"; the plan's test agrees. |
| Second small correction (Cha06) | repaired | 4.13, line 430: "f thrice continuously differentiable with bounded derivatives of orders 1 to 3 in each coordinate, and the dependence of X on its past enters only through the first two conditional moments …, beside a bound on third absolute moments (Cha06, Theorem 1.1)"; this is the theorem (Cha06 lines 56–67). |
| Third small correction (plan 5.16(b)) | repaired | `design/plan.json`, target 5.16: "a deck on its lab with Box(rawRad), the first statistics and Marked(e, m, act, d)", as `finale` has it (Play/Cast.lean: `box`, `first`, `mark`). |
| First format note | repaired | line 631: "which the section below uses". |
| Second format note | repaired | 4.14, line 441: "act(sew p) rests the probe bank for every permutation p of I; and act(p) rests the probe bank for every p ∈ m" (`rotate_rest`, `menu_rest` of Play/Accent.lean). |

The repaired patterns in the rest of the text. *Seating where any seat map serves:* 2.7(d) and 3.8(b) say "seat map", as `marked` and `sample` do; 4.14(b), 5.15 and 5.16 say "seating", as `Late.field`, `Deck.output`, `Deck.play` and `finale` do; the definitions and clauses (c)–(e) of 4.14 keep "a seating e" where the library takes any seat map, which is the filed wording (board issue 42168, §14) and is true. 2.6(c) likewise keeps the filed "valid weights" on its last two assertions, where `Plays.line_zero` and `Plays.finish` ask no validity: true, and as filed. *A cardinality that no type has:* Cloud is used elsewhere only as an upper bound (1.1(a), (C4)). *Plan against README:* the plan's statements are summaries; none drops a hypothesis that its `hypotheses` field or the README does not carry, apart from the needs of C01.

## Scope, sources and research

Source independence: 32 passages compared with 3 sources (the 17 locator blocks against the 56 files of OAI26lib they name, the 9 locators of OAI26TSF at their places, Cha06 Theorem 1.1, and 5 further prose passages: the comparisons of 2.6, 3.10, 4.13 and 5.17 and the classification of 4.13), none shared beyond two section titles of five words each (OAI26TSF §§13.2.7 and 13.2.8); largest share OAI26lib, 17 of 34 locators; contents compared with the folders Play/ and Launch/ of OAI26lib and with OAI26TSF §§13.2.1–13.2.9: independent (every layer draws on both folders, and the manuscript's subsections are met out of order: 13.2.2, 13.2.7, 13.2.6, 13.2.9, 13.2.6, 13.2.7, 13.2.8, 13.2.9; the layer order is forced by the needs lines 2.4 → 1.3, 2.5 → 2.4, 3.9 → 2.7, 4.12 → 3.11, 5.15 → 4.14).

Research link: The extraction theorem (5.17) is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), one input of that collection's route to zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups (README Summary; OAI26TSF §13, read). Layer 4 is a Lindeberg replacement in the sense of Chatterjee (2006), Theorem 1.1 (read).

Scope: POSSIBLY OUT OF SCOPE — Field: mathematics. Headlines 5.16(c) and 5.17 and the central notions are carried by openai/math (Second.lean, Main.lean, Play/, Launch/; unrefereed, read) and are met by the maintainers' decision 1. Headline 2.5(f), the rounding estimate for every integer S ≥ 1 and every monotone 1-Lipschitz c over ℝ, is wider than Launch/Step.lean (c = chop, S = skips); neither development carries it and the design cites no refereed source for it. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its header, concerns replacement, not rounding.

## Verified sound

**The sampled sections against OAI26lib.** For each of the fifteen sampled sections, and for 1.1 and 5.16 with them, I opened every file its locator names and read the definitions and the binders of the declarations; file names are relative to lean/OAI/NumberTheory/EllipticRank/XTR.

| Section | Declarations read | Result |
| --- | --- | --- |
| 1.2 | Seat (Seats, Seating, seat, bankSpin, stamp, stamp_spin, Seating.le/span/short); Round (bucket, quant, point, bucket_bound, bucket_close, stamp_valid, stamp_change_valid, stamp_change, stamp_zero, stamp_moves); Target (launch_gain, jump, stamp_total, Seating.walk); Band (Fuel); Walk (lineVar) | (a)–(d) as stated; (d) for every `Seats I` |
| 1.3 | Keys (compile, cost); Stock (Stock and its six fields, X, farm); Skew (gap, Thin, gap_split, Thin.near, Thin.pair, smoke); Silent (queue, append, silent_step, silent) | as stated; `soot` is indexed by a standard i with 100 ≤ i ≤ 509999900 |
| 2.4 | Rack (bins: n = courses, k = breadth, a = −depth, h = tread; part, piece, tray, share); Bounce (bounce, loss, loss_nn, loss_edge, loss_price, light_pair, cast_pair, cast_energy, cast_thin, trim_near); Anchor (mix, trim_pair_le, trim_pair_ge, high_mix, low_mix, packed) | (a)–(c) as stated, constants included (16·res spark/ht, the term energy U + energy W + 2) |
| 2.5 | Rocking (pole_near, cast_opp, jog, jog_step, offset, launchBay, launch_beam); Step (chop, run, range, step, pay, soft, hard, pose, wind_flip, gentle, dial_cell); Wind (dress, overhead, tune, tune_box, tune_soft, tune_near, hornBay, horn_beam); Track (follows) | (a)–(e) as stated; `run` is ramp_skips |
| 2.6 | Atom (weigh, sign, effect, dial, side); Deck (Deck, base, path, x, a, atom, Box, Plays, Plays.score, Plays.score_at); Gain (Gain, cool, dry, pool); Numbers (Y, X, Wind, run, M, Vane, Plays.V_pair, Plays.M_pair, wallop_eq, wind); Act (Spot, spin_score, Plays.spin, Plays.hold, Even, Free); Line (stepGain, line, cell, Plays.finish); Linear (cell_pair, line_eq, line_zero, line_add); Melt (marks, Melt) | as stated |
| 2.7 | First (peel, burn, First and its seven fields); Pack (call, seed, horn_near, primed); Rehearse (perform, marked with its hypotheses `key`, `script`, `small`, `k : Seats I`); Cast (Matches, Marked); Melt (First.melt, First.mean) | (a)–(e) as stated |
| 3.8 | Output (Sampling); Spool (Display, Display.array, Display.noise, display_echo, Display.roll); Project (sampler, rainBits, weather, sample) | as stated |
| 3.9 | Tap (Pale, tap, tap_flip, tap_one, tap_le); Find (divisor, raw, First.trace, First.upper, First.drop); Band (Band and its fields, grid, First.band, Band.thick) | as stated |
| 3.10 | Move (Wed, send, Wed.plays, Expense, Expense.trans, Mirror, Safe); Dance (flash, slice, slice_expense, dance); Build (Ready, write); Screen (tilt, Cloudy, screen, Solid, Solid.project); Tower (carry) | (a)–(e) as stated |
| 3.11 | Late (Late and its six fields, Band.inside, Band.sent, First.late); Watch (First.vane); Connect (Shadow, Even.send, Even.release, Rest.raw); Accent (Rest) | as stated |
| 4.12 | Span (gain_step, tiny_span, prefix_avg); Predict (Predict, Plays.predict, Plays.model, Predict.first, sqTap, Predict.second) | (a)–(f) as stated |
| 4.13 | Local (cdf, local_heat); Curves (hot, slope, lamp with their binders); Walk (Walk and its eight fields, blur, blur_sq, soft, first, last, step, mild); Step (Late.step) | (a)–(c) as stated |
| 4.14 | CLT (Late.clt); Field (field, Safe.field, Box.field, Late.field); Accent (shelf, shelf_at, Late.indicator_field, Late.keeps, Late.rotates, Accent); Connect (Accent.send) | (a)–(e) as stated |
| 5.15 | Output (Show, Deck.output) | eight hypotheses, as stated |
| 5.17 (with 5.16) | Main (solver); Flux/Solver (Solver); Fields (Equipped.fields); Second (Fields.output, whose proof calls seat, compile, cost, farm, seed, sample, finale in the order of the route of 5.16(c)); Run (play); Cast (First.cast, Marked.transfer, finale) | the term is `(h.fields n).output`; statements as written |

**The manuscript and Cha06.** OAI26TSF: the running heads give printed page = page position (pp. 348, 350, 352, 354, 365, 367, 371, 375, 379, 382 read). §13 opens on p. 348 (OAI26TSF line 17357), Theorem 13.5 is stated on p. 350 (line 17455), §13.2 opens on p. 352 (line 17534) and ends on p. 382, §§13.2.2, 13.2.6, 13.2.7, 13.2.8, 13.2.9 open on pp. 354, 365, 371, 375, 379 (lines 17673, 18224, 18490, 18703, 18910), Definition 13.14 is on p. 367 (line 18321). Read at their places: labels as families of idempotents (line 18321), Reed–Solomon evaluation (line 18490), tests with three bounded derivatives and the quantile coupling with W₂ (lines 18993 and 19020). Cha06: Theorem 1.1 in Section 1 (lines 56–67), venue from its header (lines 6–8).

**Adversarial pass.** Values computed in this round; "exact" means exact rational arithmetic.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Check (changed) | [SlackN_691000000] → Bits; Cloud_691000000 | cardinality 2^S with S = Slack_691000000; log-size S·log 2 ≥ S/2 > Slack_692000000ⁿ by (C3); 2^S ≤ e^S = Cloud_691000000 < Cloud_685000000 as Slack_685000000 > Slack_691000000; e^S is no hypernatural | the type exists, does not fit and lies under the bound of (a) | none |
| 1.2(d) (changed) | I = {1}, v = 1, w = 0 with e(j, 1) = j and with e(j, 1) = N − J + j; v = 2δ, w = −2δ | both maps: f·J·(launch/δ)²·δ_ℤ² = log 2 = σ(1, 0)²; N − J ≥ J as Q_506000000 ≥ 2·Q_505000000; unmoderated case 4δ²·log 2 on both sides | holds for every seat map, no moderation needed | none |
| 1.2(c), Checks | x = ±1/(2δ), ±1, 2δ | bucket = 0, −1, ±δ_ℤ, δ_ℤ²; \|bucket(2δ)/δ − 2δ\| = δ; 2δ_ℤ² ≤ cap as Q_503600000 > 2·Q_503500000² | as stated | none |
| 1.2 bankSpin | p = (1 2 3), v = 1_({1}) | spin(p, v) = 1_({2}); reads e(j, 2): δ_ℤ = δ_ℤ; with p⁻¹ reads e(j, 3): 0 | direction pinned, same witness as ExtractionOfGaussianFlags Conventions | none |
| 1.3(b) | exact: 2000 rational quadruples in the bilinear model; X = 1, Y = Z = W = 0 | gap = (X − Y + Z − W)² and left side = gap in all 2000; 1 = 1 | equality in the bilinear case | none |
| 1.3 rectangles | (a, full, ā, ∅); (queue_j, queue_(j+1), p_j(ink full), ∅); (r, r ∪ {u}, {u}, ∅) against Rect of HyperfiniteLengthCategoriesPartVI §4.13(d) | u ∈ a: (T, T \| F, F) first alternative, u ∉ a: (F, F \| T, T) second; block < j first, block j second (F, T, T, F); v ∈ r first, v = u second | all are rectangles | none |
| 1.3(d) | orientation of the telescoping; Z = const(−1) | repeats·pair(Z, Ξ(full)) ≤ₐ pair(Z, pool(Dot)) ≤ ‖Z‖·Q_100ⁿ·(2N·repeats + 1)^(3/4); after division N^(3/4)·repeats^(−1/4), below every Q_509300000^(−m); `trim_pair_ge` has pair(const(−1), trim) + pair(1_⊤, trim) = 0 | ruby-negligible; the Check's sign is right | none |
| 2.4(c) | B = res Q_509600000, pearl = res Q_509100000, h = res(1/Q_509200000) | 2/(B·H) ≤ 1/(2H·pearl) as B ≥ 4·pearl; ρ/(h·H) ≤ 1/(2H·pearl) as ρ·2·Q_509200000·Q_509100000 < 1 for ruby-negligible ρ; b = −depth + (height − 1)·tread = depth | sum ≤ share/pearl ≺_peak share | none |
| 2.4(a) against ExtractionOfGaussianFlagsPartIV §1.1(c) | X = U, Y = W, Z = Ξ_z(full), W = 0, r = res spark | bill = quadGap(U, Ξ_z(full), W, 0)/4 + err·(d₁(U, 0) + d₁(W, 0)), d₁(F, 0) ≤ energy + 1 after normalising | the last bound of (a) is that section's first loss bound | none |
| 2.5(f) (headline) | exact: S = 1…12, a = p/28 for −84 ≤ p ≤ 84, c ∈ {x, clamp to [−2, 2], x/3, max(x, 0), 0}: 10,140 cases | 0 violations of ⌊a⌋ ≤ ramp ≤ a, ramp ≤ ⌊a + 1/S⌋, the pointwise square bound and mean ≤ (c(⌊a⌋ + 1) − c(⌊a⌋))/S ≤ 1/S; largest mean/bound 0.930 | holds | none |
| 2.5 Checks | S = 4 at 1/2 and 9/10; S = 2, a = 3/5; S = 0; S = 1, c = 10x, a = 9/10 | 0 and 3/5; terms 1/25 and 0, mean 1/50; ramp_0(1/2) = 1 > 1/2; 81 against 10 | Checks true, both hypotheses needed | none |
| 2.5(b)–(c) from (f) | a = Kx, S = skips, c = chop, R = rawRad | K·jog(k) = k/skips for k < skips, so the hard score is chop⌊Kx + k/S⌋; bound 2R/S = 2·rawRad/skips, times Q_509000000ⁿ below 1 as 509050000 > 509000000 | (b), (c) follow; peak-negligible | none |
| 2.6 Checks | \|y\| ≤ clip; y = clip + 1; c = entr(−3); c = entr(0) | dry·(min(K\|y\|, clip·K)² + 2clip·K·Ky) = y² + 2clip·y; clip² + 2clip(clip + 1); side = minus with slope 3; effect 0 | as stated | none |
| 2.7 peel and tails | exact: b = 2, 801 points y ∈ [−8, 8], a ∈ {0, 3/10, 1}; indices of (tails) | peel² ≤ max(y − a, 0)² + max(−y − a, 0)² at every point; peel_2(−4) = −3, peel_2(3/2) = 1/2; i = 503500000 gives radius Q_503500002 ≤ clip/2 at dGoal, i = 500000000 gives Q_500000002 ≤ warm/2 at wGoal, i = 506000000 gives fade at nGoal, i = 509300000 gives spark at ruby | burn ≤ smoke; every use of (tails) is at the precision claimed | none |
| 2.7 Check (empty read) | r = ∅ | ⌊K·jog(k)⌋ = ⌊k/skips⌋ = 0 for k < skips, so horn(∅, plus) = 0 | true | none |
| 3.8 counting | \|P\| = 3, w = 1, b = 2, n = 4; n = w = b | 6⁴ = 1296 = (3·4)·108 with \|S\| = 3³·2² = 108; \|S\| = 1 | cardinalities agree | none |
| 3.9(a), per score | exact: c = 2, 801 points | y² ≤ min(\|y\|, c)² + 4·peel_c(y)² at every point | holds | none |
| 3.9(c) | thr(0), thr(δ_ℤ), a bin | divisor·thr(0) ∈ (1/Q_2000 − divisor, 1/Q_2000]; divisor·thr(δ_ℤ) ∈ (1/Q_2000 + 2catchMax − divisor, 1/Q_2000 + 2catchMax] ⊆ [catchMax, 3catchMax]; δ_ℤ bins of width ≤ 1/δ² total ≤ 1/δ < 1/catchMax; fuel ≥ 1/Q_2001; 2catchMax/δ + divisor accuracy-tiny as 503500000 > 503000000 > 502000000 | a band exists | none |
| 3.10 radii | effects, paths, sums; r = Q_509100000 | (clip·K)² + 2clip·K·rawRad ≤ Q_507200000; (cap + 1)·rawRad ≤ atomRad; N·atomRad ≤ Q_507300000; 2·pathRad ≤ Q_507400000; Q_509100000 not polish-moderate | boxes nest; the glass clause is used only at moderate radii | none |
| 3.10(d)–(e) against ExtractionOfGaussianFlags §2.7(c), (e) | n = N, r = atomRad; index Bits × Tok × Tok, r = maxRad | N = Q_506000000 ≤ iterCap = Slack_680000000 by (C2); the index fits, so ≤ Cloud_685000000 and testable; maxRad ledgerD-moderate; polish ∈ [locPrice, locTier] as 100 < 509000000 < 509999900 | hypotheses of Writes and Carries met | none |
| 3.11 Check | f = 1/J | launch = √(log 2) = 0.832555; J·launch² = J·log 2 not accuracy-moderate | true | none |
| 4.12(a), (c) | f = (0, 0, 3), n = 2; f = 1 before i, 0 after | 3 ≤ 6 at i = 1, 3 ≤ 0 false at i = 0; avg f = i/N ≤ Q_505000000ⁿ/Q_506000000 | existence statement; prefix weight negligible | none |
| 4.13(a) | decomposition of the left side; y = 2clip; t = 0 | Taylor term + heat term + t²·w·(y² − square y); bounds 2\|t\|clip³δ·t² ≤ t²/δ and c₃f^(3/2)\|t\|δ·t² ≤ t²/δ; at 2clip: right side t²(2/δ + 18clip²), left ≤ t²(1/δ + 7clip²); 0 = 0 | holds | none |
| 4.13 curves | lamp(0, −1) at 0 and 1 | 0.5 and 0.158655, decreasing | the stated domains are needed | none |
| 4.14(b), (d) | v = 1_({i}), w = 0, a = 0; w = v; \|x\| ≤ maxRad | (log 2)/2 = 0.346574 against 0 for the zero family; max(a, 0)²; launch ≤ 1 as f·J ≥ 1, so the factor is ≤ maxRad/(δ·K) ≤ Q_508000000 | law excludes the zero family; box certRadius | none |
| 5.15 | v = 0 | `field` is literally 0 at the zero temperature | (zero) holds with equality | none |
| 5.16(c), 5.17 (headlines) | the terms | `Fields.output` derives ledgerD ≤ G and ≤ H from the fields and asks nothing else; `solver` is `(h.fields n).output`, and ExtractionOfGaussianFlagsPartIV §6.20 gives Fields(O, P) for the same O and P | compose | none |
| Planned Pólya section | n = 2, k = 0, fair signs; constants (1, 0); k = n − 1; exact: n = 3, k = 1, draws without replacement from {0, 0, 1}, B ∈ {x_0 = 0, x_1 + x_2 = 1, everything} | 0 = 0; 1 ≠ 1/2; ℐ = σ(X); E[X_1; B] = E[(X_1 + X_2)/2; B] = E[X_2; B] = 1/3 for each B | statement and Checks true | none |

**Library declarations opened at the pins** (Mathlib 9a422c5, Tau Ceti f98bd9c). `Equiv.Perm.viaEmbedding`, `Equiv.Perm.viaEmbedding_apply`, `Equiv.Perm.viaEmbedding_apply_of_notMem` (Mathlib/GroupTheory/Perm/ViaEmbedding.lean); `MeasureTheory.condExp` and `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq` (Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean: it asks m ≤ m₀, a σ-finite trim, integrability of f, integrability of g on sets of finite measure, equal set integrals and m-measurability of g; all are met on a probability space by the route of the planned section); `TauCeti.Probability.ExchangeableAt` and `TauCeti.Probability.Exchangeable` (TauCeti/Probability/Exchangeability/Basic.lean; predicates of X : ℕ → Ω → α, with no measurability of the X_i, which the planned section supplies as a hypothesis); `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq` (TauCeti/MeasureTheory/Function/ConditionalExpectation.lean). Every backticked name of the README is one of these.

**Duplication.** The planned identity is in neither pinned library (the conditional-expectation statements of TauCeti/Probability/Exchangeability/CondExp.lean are the four `Contractable.condExp_*` on futures of infinite sequences) and in no roadmap: a search of the roadmaps on main and at the open heads for events invariant under permutations of a block of coordinates found nothing. PolyaUrnsAndExchangeableSequences on main has "Layer 1: the law of the draws" with sections 1.1–1.5 and no mention of the id 1.6. No roadmap on main or open states stocks, variance bands, the rounding estimate or the certificate construction; FloatingPointArithmetic names stochastic rounding only in its section "Beyond this roadmap", as the README says; RandomMatrices §2.5 states the finite Lindeberg replacement for independent coordinates, as the README says.

Overlap check: read SamplingFromExpandingNetsPartII, SamplingFromExpandingNets, ObstructionToMixing, RestrictionSpacesOfStations, SimultaneousFeasibilityOfPricesPartIII; nothing shared (the decks and walks of SamplingFromExpandingNets, the rounding of real matrices of RestrictionSpacesOfStations and the stock and trays of SimultaneousFeasibilityOfPricesPartIII are other objects, and the Conventions already keep decks and walks apart).

**Suppliers.** Every cited section id exists where it is cited. HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8, 4.9–4.12; Part II §§1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13, 5.14 (its clauses (a)–(d) give (C1)–(C4), Slack_i = 2^(Slackbits_i) and Cloud_i = exp(Slack_i)); Part III §§1.1, 2.4, 3.9, 3.14, 4.15–4.17; Part IV §§1.2–1.4, 2.5–2.7, 3.10; Part VI §§2.5–2.7, 3.10, 4.12–4.16 (Rect in §4.13(d)); the layer table of the Conventions agrees with their headings. ExtractionOfGaussianFlags, in its accepted package: §1.2(a), (d) (bounds, Lipschitz, the value σ²/2); §2.4(b); §2.5(a)–(c), which the Summary's first headline paraphrases correctly, G < H included; §2.6(a)–(d) with temperatures, spin and 1_s^c in its Conventions; §2.7(a)–(f) with the size conditions used above; §2.8. ExtractionOfGaussianFlagsPartIV, in its accepted design: §1.1(b)–(c) and §6.20. ExtractionOfGaussianFlagsPartV, in its filed text and triage only: the sections its triage numbers 1.4, 2.5, 2.9, 3.10–3.23, 4.24 carry the clauses cited ((a)–(g) of 3.11, (a)–(b) of 3.13 and 3.19, (a)–(d) of 3.16 and 3.20, (b)–(c) of 3.22, (b) of 3.23, (a)–(c) of 4.24, and the addition to RandomMatrices §2.5 for martingale differences). PolyaUrnsAndExchangeableSequences §1.2 exists on main; §1.6 is the planned addition: general (any measurable finitely exchangeable family, any integrable h), in a roadmap on main, in a layer it has, under an id it does not use, listed under its supplier as a section the package adds; no route of this roadmap uses it, and no target carries it as a prerequisite, consistently with 4.12, which compares.

Dependency check:

```text
candidate: ExtractionOfGaussianFlagsPartVI is not in the merge order yet; checked as if placed after HyperfiniteLengthCategoriesPartVI (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 797 edges, 0 problem(s)
```

The merge order on the board's main branch has since gained ExtractionOfGaussianFlags and its Parts II–IV, after HyperfiniteLengthCategoriesPartVI; this roadmap belongs after ExtractionOfGaussianFlagsPartV, which is in no order yet.

Section check:

```text
sections: 0 finding(s) against 19d1e784e0d3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Headlines.** Three: the extraction theorem (5.17), the second half (5.16(c)), rounding averaged over shifted grids (2.5(f)). The Summary states each with the hypotheses of its section. The Conventions plan the Lean file to state 2.5(f) against Mathlib and to name the other two as not statable; their carriers are in neither pinned library (see C02 for the last clause of that paragraph). 2.5(f) is no padding: it needs the pointwise estimate and the telescoping.

Downstream use: the extraction theorem (5.17, the statement ExtractionOfGaussianFlags §2.8 makes and VerticalFluxReduction takes), 6 clauses: scales and length categories → HyperfiniteLengthCategoriesPartII §1.2, PartIII §2.4; recipient → ExtractionOfGaussianFlags §2.5(a); no port → its §2.5(c); equipped → its §2.5(b); Output(P) → its §2.6(b); the implication → ExtractionOfGaussianFlagsPartIV §6.20 composed with 5.16(c).

Downstream use: the second half (5.16(c)), 7 clauses: Fields(O, P) → ExtractionOfGaussianFlags §2.7(f); index set and menu of the stated sizes → 1.2(a), 1.3(a); located cube and stock → its §2.7(a)–(b), 1.3(c); family with the first statistics and marks → 2.7(a), (c), (d); sampling → 3.8(b); packed tray → 2.4(c); Show(P, m) → 5.16(b) through 3.9–3.11, 4.14 and 5.15.

Downstream use: rounding averaged over shifted grids (2.5(f)), 4 clauses: integer S ≥ 1 and ramp_S → the formula of 2.5; c nondecreasing with c(y) − c(x) ≤ y − x → 2.5(f); the three inequalities → the route of 2.5(f), recomputed above; the bound 2R/S for \|c\| ≤ R → the same telescoping.

**Form.** No machine path, pull-request number, LaTeX delimiter or process word in the README, the plan or the manifest; every section has a needs line and every layer its Dependencies; cross-roadmap citations are signed; the manifest records the three cited works, each with its locator.

Filed text: 17 sections compared; departures: none (3.10(a) and the curves of 4.13 are carried as the first round corrected them, with their rows `corrected: F07` and `corrected: F03` in that round's repair report; 1.2(d) is again as filed).

## Beyond the filed text

As in the earlier rounds: clause 2.5(f), the facts (C1)–(C4), the Checks, the table of names, the comparison with Cha06, the plan for the Lean file, and the placement of the filed addition to PolyaUrnsAndExchangeableSequences as its §1.6 at the end of its Layer 1 (the filed text names §1.2; the section follows the layer's numbering).

## Not verifiable

- Elaboration: not available (this lane does not elaborate). A design has no `Suggested.lean`; no probe was run.
- ExtractionOfGaussianFlagsPartV has no design, so its sections were read in its filed text and triage only; whether its design keeps the ids and clause letters cited here is for the package stage to resolve again. The earlier rounds settled that this design cannot repair it.
- The Check of 3.10 on the identity cable and the statement that pairing with a constant ray is linear in the constant rest on the calculus of ExtractionOfGaussianFlagsPartV §§3.10–3.18, read in that filed text only; the library's `trim_pair_ge` bears out the second for the constant −1.
- OAI26lib was read as text; nothing was built, and "proved in the collection's Lean development" was checked as the presence of closed terms in files without `sorry` or `axiom`, not by the kernel.
- No search of the literature beyond the design's three sources was made for a refereed statement of 2.5(f).

Automatic checks set aside as false positives: the nine citation leads of the resolver (eight sibling roadmaps "on no branch", which are designs or filed packages on the board, and PolyaUrnsAndExchangeableSequences §1.6, the planned addition).

## Source issues

- none

## For the human reviewers

- Scope: headline 2.5(f) (README line 203) generalises OAI26lib Launch/Step.lean `Notch.pay` from c = chop, S = skips to every monotone 1-Lipschitz c and integer S ≥ 1; the design cites no refereed source for it.
- Not tested: ExtractionOfGaussianFlagsPartV, cited here for 17 of its sections, has a filed text and a triage on the board and no design; admitting this design before it is for the intake to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9e8f2427ca382a043a03df3e72723960c5329a85", "job": "REV-DESIGN-ExtractionOfGaussianFlagsPartVI~3", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x71"} -->
