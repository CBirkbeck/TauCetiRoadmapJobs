<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46749#issuecomment-8102114374 -->
Red team round 2 pass a (claude) of 84988c2

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: mathematics. Headlines 5.16(c), 5.17 and the central notions are carried by openai/math (Second.lean, Main.lean, Play/, Launch/; unrefereed, read), which the maintainers' decision 1 covers. Headline 2.5(f), for every integer S ≥ 1 and monotone 1-Lipschitz c over ℝ, is wider than Launch/Step.lean (`Notch.pay`: c = chop, S = skips); neither development carries it and no refereed source is cited. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its first page, concerns replacement, not rounding. No cited author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 13 passages compared with 3 sources, none shared beyond two section titles of at most six words; largest share OAI26lib, 17 of 34 locators; contents compared with the folders Play/ and Launch/ of OAI26lib and with OAI26TSF §§13.2.1–13.2.9: independent.

**Research link:** The extraction theorem (5.17) is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), an input of that collection's route to zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups (README Summary; OAI26TSF §13, read). Layer 4 is a Lindeberg replacement with conditional moments as in Chatterjee (2006), Theorem 1.1 (read).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The needs lines write supplier sections without a section sign, so the repository's tools read none of the 112 supplier citations, and for two suppliers that now have open pull requests the citations would resolve if signed.

   A reader of the dependency graph, and the merge order built from these lines, loses every edge from a section of this roadmap to a section of a supplier: nothing holds this roadmap behind the roadmaps whose sections it uses, and the section check's "0 findings" says nothing about them.

   How I know. The Conventions bullet "Citation form" (line 31) fixes the form "the roadmap's full name followed by the section id", and the sixteen needs lines (lines 99–524) and the Dependencies of the five layers follow it: `ExtractionOfGaussianFlags 2.6`, `ExtractionOfGaussianFlagsPartIV 6.20`, `HyperfiniteLengthCategoriesPartVI 2.5`. Nine of the cited ids (2.4–2.7, 3.8, 3.10, 3.11, 4.12, 4.13) are also ids of this roadmap's own sections. On the README as it stands the section check prints one line, "0 finding(s)", and names no supplier. On a copy of the README in which only a section sign is inserted after each supplier's name, the same check reads all of them: it reports that citations of roadmaps not on main are read against the head of the open pull request that adds each, naming ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV, resolves the 17 needs citations of those two roadmaps, and prints 95 lines for the others (52 for ExtractionOfGaussianFlagsPartV, 28 for HyperfiniteLengthCategoriesPartII, 8 for HyperfiniteLengthCategoriesPartVI, 7 for HyperfiniteLengthCategories: "no roadmap has that name"). So the unsigned form is not read as a citation at all. Round 1 left this as a note to apply "once those roadmaps are in the content repository"; ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV now are, each in an open pull request that adds its folder, and I read the cited sections there: §§1.2, 2.4–2.8 of the first and §§1.1 and 6.20 of the second exist and state what is used (table below).

   The smallest repair, tested: write the 34 citations of these two roadmaps (17 on needs lines, 17 in the Dependencies) with a sign, `ExtractionOfGaussianFlags §2.6`, `ExtractionOfGaussianFlagsPartIV §6.20`, and say in the "Citation form" bullet that the two roadmaps that have a folder are cited with a section sign. On a copy with exactly this change the section check gives "0 finding(s)" and reads both suppliers at their open heads, and the dependency check gives "162 roadmaps, 857 edges, 0 problem(s)" where the README as it stands gives "161 roadmaps, 845 edges": one supplier and twelve edges that are missing today. The citations of the HyperfiniteLengthCategories family and of ExtractionOfGaussianFlagsPartV cannot be signed yet (the check then refuses them, those roadmaps having no folder); they take the same form when their roadmaps do, and until then the bullet should say that they are written unsigned for that reason.

**Summary.** Possibly out of scope: headline 2.5(f) states the rounding estimate for every integer S ≥ 1 and every monotone 1-Lipschitz c, which no cited development or refereed source carries. One finding (S01, P2): the needs lines write their supplier sections without a section sign, the repository's tools read none of them, and two of the suppliers now have open pull requests against which 34 of these citations resolve once signed. One small correction, not blocking. Every repair of round 1 is in place and none introduced an error. No mathematical error was found: the statements of all 17 sections were compared with the declarations of the formal development in 55 of its 56 files, every Check and constant comparison was recomputed, and the Lean theorem is true as typed. The supplier ExtractionOfGaussianFlagsPartV still has only a filed text; that was settled in round 1 as not actionable in this package and is not raised again.

## Round 1 findings at this head

| round 1 remark | state | witness at this head |
| --- | --- | --- |
| pass a, F01 (P2): docstring of `ramp` false at S = 0 | repaired | `Suggested.lean`, docstring of `ramp`: "For `S ≥ 1` it equals the floor `⌊x⌋` on the first `1 - 1/S` of each unit interval … for `S = 1` it is the identity. The formula also accepts `S = 0`, where it gives `⌊x⌋ + 1` everywhere; the theorem below assumes `1 ≤ S`." Recomputed: at S = 0 the body is max(⌊x⌋, ⌊x⌋ + 1) = ⌊x⌋ + 1; at S = 2, ramp(0.3) = max(0, −0.4) = 0 and ramp(0.75) = 0.5. |
| pass b, F01 (P1): 52 needs cite ExtractionOfGaussianFlagsPartV, which has no roadmap text | answered "not actionable in this package"; the reason holds | That roadmap still has only its filed text and triage on the board, no design, no merge-order line, no open pull request. The two sentences the finding named were changed: Conventions, line 30, "by the numbering that its own specification fixes"; 4.13 Classification, line 439, "a section that ExtractionOfGaussianFlagsPartV plans as an addition to RandomMatrices, beside its §2.5". Not re-raised; see the last section. |
| pass a, C01 | repaired | Line 5: "the flags of the HyperfiniteLengthCategories family, and the rays of ExtractionOfGaussianFlagsPartV". |
| pass a, C02 | repaired | `HyperfiniteLengthCategoriesPartII 5.14` is on the needs lines of 2.4, 2.7, 3.10, 4.13, 4.14 and 5.16 (lines 186, 273, 352, 430, 460, 510) and in the six Dependencies entries. |
| pass a, C03 and pass b, C01 | repaired | Line 155, "For a read set a and its complement ā in Pairing, (a, full, ā, ∅) is a rectangle of read sets …". Recomputed against Rect of HyperfiniteLengthCategoriesPartVI §4.13(d): u ∈ a gives (T, T, F, F), first alternative; u ∈ ā gives (F, T, T, F), second; a dot outside block 0 gives (F, F, F, F). The new negative control is true: a dot v of block 1 gives (T, F, F, F) if v ∈ S and (F, F, T, F) if not, and both alternatives fail in both cases. |
| pass a, C04 | repaired | Lines 342 and 366 name ≈_peak on both sides, each at the peak of its own room's scale, as `Mirror` (Play/Move.lean) and `Shadow` (Play/Connect.lean) have it. |
| pass a, C05 | repaired | Line 3 and line 544 give the extraction theorem to VerticalFluxReductionPartIII as one of two inputs. |
| pass b, C02 | repaired | Line 69: the row "the map u ↦ u/δ on integer weights (1.2) / dequant / point"; `point v i = v i / δ` in Play/Round.lean. |
| pass b, C03 | repaired | `mean_sq_floor_sub_ramp_le` states the first bound alone; 2.5(f), line 206, keeps "which is at most 1/S by the Lipschitz bound". |
| pass a, N01 | repaired | "(M2)" no longer occurs in the README. |
| pass b, N01 | repaired | The unit's needs line opens "1.2 (for the urn of the Checks);". |
| pass a, N02 | not applied; its condition now holds for two suppliers | S01 below. |

## C01 — Three needs lines omit sections whose notions the statement itself uses.

4.13(a) is stated with peel_clip, defined in 2.7; 4.14(d) with Safe, defined in 3.10; and 5.15 with seatings (1.2), free families and Box (2.6), Safe (3.10) and Late (3.11). Their needs lines (430, 460, 493) list none of these, so a reader of one line cannot tell where the hypotheses of the statement are defined. Every one is reached through a listed section (3.11 needs 2.7 and 3.10; 4.14 needs 1.2, 2.6 and 3.11), so no order changes. Adding 2.7 to the line of 4.13, 3.10 to that of 4.14, and 1.2, 2.6, 3.10 and 3.11 to that of 5.15, with the matching Dependencies entries, would make each line complete, as round 1 did for §5.14.

## Verified sound

**Counts.** Declarations read: 3 (`ramp`, `mean_sq_floor_sub_ramp_le`, and the addition's `exchangeableAt_condExp_ae_eq_blockMean`). README targets read: 17 sections with their lettered clauses, every line of the 643, and the whole of `Suggested.lean` (73 lines), the unit and its Lean file, and the filed text. Locators verified: 10 of 10 places of OAI26TSF by position (Section 13 on p. 348; Theorem 13.5 on p. 350; §13.2 from p. 352 to the end of the proof on p. 382; §13.2.2 on p. 354, OAI26TSF line 17673; §13.2.6 on p. 365, line 18224; Definition 13.14 on p. 367, line 18321; §13.2.7 on p. 371, line 18490; §13.2.8 on p. 375, line 18703; §13.2.9 on p. 379, line 18910); Cha06 Theorem 1.1 (Cha06 lines 56–67); and the 17 locators of OAI26lib, for which I opened 55 of the 56 files (all but Play/Pay.lean) and found every declaration name the README lists for them. Checks tested: 39 in the README, each read against its section and recomputed where it computes a value (the identity-cable Check of 3.10 rests on definitions of ExtractionOfGaussianFlagsPartV and was only read), and 4 of 5 in the unit. Sibling citations checked: 112 on needs lines (table below), and the prose citations of the Conventions and of the contracts.

**Declarations and targets.**

| Declaration or target | Context | README side | Lean side | Agree |
| --- | --- | --- | --- | --- |
| `ramp` (def) | no `variable`; namespace only | 2.5: ramp_S(x) = max(⌊x⌋, ⌊x⌋ + 1 + S(x − ⌊x⌋ − 1)), S ≥ 1 | `ℕ → ℝ → ℝ`, the same body; S = 0 admitted and described in the docstring | yes |
| `mean_sq_floor_sub_ramp_le` (theorem) | no `variable`; binders S, 1 ≤ S, c, `Monotone c`, the one-sided Lipschitz bound, a | 2.5(f), third statement, first bound | `(↑S)⁻¹ * ∑ k ∈ range S, (c ↑⌊a + ↑k/↑S⌋ − c (ramp S (a + ↑k/↑S)))^2 ≤ (c (↑⌊a⌋ + 1) − c ↑⌊a⌋)/↑S`; real division, S ≥ 1, no junk value reached | yes |
| `exchangeableAt_condExp_ae_eq_blockMean` (addition) | after the supplier's namespace, under its file-level `open MeasureTheory`; all binders its own | unit 1.6 | probability measure; X i measurable for i < n; `ExchangeableAt μ X n`; k < n; h measurable, h ∘ X k integrable; σ-algebra the pullback of the infimum of `MeasurableSpace.invariants (· ∘ p)` over the p fixing every index below k | yes |
| Headline 5.17 | — | as ExtractionOfGaussianFlags §2.8 | not statable; named in the module docstring with its carriers | yes |
| Headline 5.16(c) | — | Fields(O, P) gives Output(P) | not statable; named in the module docstring | yes |
| Headline 2.5(f) | — | stated | stated | yes |
| Sections 1.1–5.17 | standing hypothesis ledgerD ≤ G | read whole | none: the carriers are absent at the pins | — |

One definition and one theorem: nothing is padding. No sorry'd data, no `set_option`, `theorem` only; both Lean names occur in the README and the README has no other backticked name of its own. I ran no Lean (the pass is read-only); the elaborated types recorded for the two declarations are the ones above. The pinned Tau Ceti has no internal types, scales or length categories (a search for hyperfinite and Hyperreal finds one file, on the trace functional of a commuting square), so the two headlines are rightly named as not statable.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.5(f), three statements, and the Lean theorem | φ = a − ⌊a⌋ below and above 1 − 1/S; S = 1; S = 2, a = 3/5, c = id; S = 4 at 1/2 and 9/10; c = 10x; S = 0 | second branch ⌊a⌋ + 1 − S(1 − φ) ≤ a since (S − 1)(1 − φ) ≥ 0; below 1 − 1/S it is < ⌊a⌋ and ⌊a + 1/S⌋ = ⌊a⌋; above, ⌊a + 1/S⌋ = ⌊a⌋ + 1; ramp_2(3/5) = 1/5, ramp_2(11/10) = 1, mean (1/25 + 0)/2 = 1/50 ≤ 1/2; ramp_4(9/10) = 3/5; 81 against 10; ramp_0 = ⌊a⌋ + 1 | true for S ≥ 1; both hypotheses needed | none |
| 2.5(b)–(c) against the library | `Notch.run`, `range`, `step`, `pay`, `overhead`; K·jog(k) | run is ramp_skips; pay is the second statement of (f) at a = Kx, c = chop; K·jog(k) = k/skips for k ≤ skips; overhead ≤ 2·res(rawRad)/res(skips)·dim V | same statements | none |
| 1.1 | entr at 0, cap, cap + 1, −cap − 5; the maps [SlackN_691000000] → Bits | cap, 2cap, 2cap, 0; `entr x = min (x + cap).toNat (cap + cap)` is the README's clamp; log-size ≥ Slack_691000000/2 above every power of Slack_692000000, cardinality below Cloud_685000000 | true; `Fits.arr` and `fits_finset` ask hyperfinite A, as (a) does | none |
| 1.2 | bucket at ±1, ±1/(2δ), ±2δ; three-cycle; I = {1}, v = 1, w = 0 | ±δ_ℤ; 0 and −1; ±δ_ℤ²; reading e(j, 2) gives δ_ℤ and e(j, 3) gives 0; f·J·(launch/δ)²·δ² = log 2 = σ(1, 0)² | true; `stamp_total` asks only a seat map, as (d) does | none |
| 1.3 rectangles | (a, full, ā, ∅); (queue_j, queue_(j+1), block j, ∅) at j = 0 and j > 0; (r, r ∪ {u}, {u}, ∅); (a, b, ā, b̄); (S, ink full, Dot ∖ S, ∅) | first or second alternative of Rect at every element in the first four; both fail at a dot of block 1 in the fifth | routes and the repaired Check true | none |
| 1.3(d) | sizes | (2N·repeats)^(3/4)/repeats = (2N)^(3/4)·repeats^(−1/4); with ‖Z‖ ≼ Q_506000000ᵏ and Q_100ⁿ, below every inverse power of Q_509300000 since Q_509700000^(1/4) exceeds them | ruby-negligible | none |
| 2.4 | bins; `loss_price`, `mix_error`, `high_mix`, `low_mix` | b = −depth + (height − 1)·tread = depth; Level = [height]; mix(A) − dim A ≤ 2/(BH) + ρ_A/(hH), each term ≤ 1/(2H·pearl) from B = Q_509600000 ≥ 4·Q_509100000 and ρ_A ≤ 1/(2·Q_509200000·Q_509100000) | (a) and (c) are the library's statements with the same constants | none |
| 2.4(a) against ExtractionOfGaussianFlagsPartIV §1.1 | argument order | bill_g(U, W, Ξ(full), 0) = quadGap(U, Ξ(full), W, 0)/4 + err·(d₁(U, 0) + d₁(W, 0)); edge bound with (X, Y, Z, W) := (U, W, X, Y) | same | none |
| uses of (tails) | i = 509300000, 506000000, 503500000, 500000000 | thresholds Q_(i+2) = spark, fade, Q_503500002 ≤ clip/2, Q_500000002 ≤ warm/2; precisions ruby, nGoal, dGoal, wGoal; the nGoal-error of `soot_bound` is wGoal- and dGoal-negligible | true | none |
| 2.6 | variance cell at both signs; c = entr(−3), entr(0); y = clip + 1 | −weigh(x) + 2clip·K·x has derivative ≥ 0 on \|x\| ≤ clip·K and is linear beyond; side = minus with slope 3; effect 0; clip² + 2clip(clip + 1) | true; `Plays.line_add` asks validity of v, w and v + w, as (c) says | none |
| 2.7 | (b) per score; (short); `Marked`, `First` | fade = Q_506000002 ≤ Q_507100000/Q_507000000; N⁻²·Q_100ⁿ(2N + 1)^(3/2) of order N^(−1/2); the seven clauses of `First` and the four of `Marked` are those of the README | true | none |
| 3.8 | counting; `Display.roll`, `sample` | \|S\| = \|P\|^(n − w)·2^(n − b); equivalence (Fin n → P × Bool) ≃ Ω × S | true | none |
| 3.9 | thr(0), thr(δ_ℤ); pigeonhole; one score at \|y\| ≤ clip and y = −2clip; pale Z | divisor·thr(0) ∈ (1/Q_2000 − divisor, 1/Q_2000]; divisor·thr(δ_ℤ) ∈ (catchMax, 3catchMax]; δ bins of width ≤ 1/δ² total 1/δ < 1/catchMax; y² ≤ min(\|y\|, clip)² + 4·peel_clip(y)², peel_clip(−2clip) = −3clip/2; min(\|y\|, clip)² ≤ warm² + 4·peel_warm(y)² | true; `Band` has the three clauses of the README | none |
| 3.10 | radii; `flash`, `dance`, `write`, `carry`, `Expense` | (clip·K)² + 2clip·K·rawRad ≤ atomRad; N·atomRad ≤ pathRad; 2·pathRad ≤ maxRad; `flash` asks 0 ≤ r and r polish-moderate | (a)–(e) are the library's statements | none |
| 3.11 | f = 1/J; `Late`, `First.late`, `First.vane` | launch = √(log 2) ≈ 0.832555; J·launch² = J·log 2 | true | none |
| 4.12 | f = (0, 0, 3); the indicator of a prefix; `prefix_avg`, `Predict.first`, `Predict.second` | 3 ≤ 6 at i = 1, 3 ≤ 0 false at i = 0; avg = i/N; `sqTap` is sign(s)·tap | true | none |
| 4.13(a) | t = 0; \|y\| ≤ clip; y = 2clip; `local_heat` | 0 = 0; Taylor ≤ 2\|t\|·clip³·δ·t² ≤ t²/δ and heat ≤ t²/δ; t²(1/δ + 7clip²) ≤ t²(2/δ + 18clip²); the library's left side is htail(s, x + ty)² − htail(r, x)² − 2t·y·howe(s, x) − t²(square(y) − f)·cdf(s, x) | true, same statement | none |
| 4.13 curves and walk | s = −1; s = 0 with a not moderate; `Walk`, `blur_sq`, `first`, `last`, `step` | P(ξ ≥ 0) = 1/2, P(ξ ≥ 1) ≈ 0.158655; max(x + a, 0); the eight fields of `Walk` | true | none |
| 4.14 | w = v; v = 1_({i}), w = 0, a = 0; (d) | max(a, 0)²; (log 2)/2 ≈ 0.34657; f·J ≥ 1 so launch ≤ 1 and maxRad/(δK) ≤ certRadius; `field` is 0 at the zero temperature by definition | true | none |
| 5.15 against ExtractionOfGaussianFlags §2.6(a) | the six clauses | (zero) from cert(0) = 0 exactly; (cov): F(spin(g, v), relay(sew g) l) = (cert(spin(g, v))∘act(sew g))(roll l), near cert(v)(roll l) by 4.14(c) and (rotate); (keep±) from (plus), (minus) | same clauses and direction | none |
| 5.16, 5.17 | `play`, `finale`, `Fields.output`, `solver`; the tilt | hypotheses of (a) and (b) are those of `play` and `finale`; \|Dot\| = 2·Q_509700000·Q_506000000 ≤ Q_509999900; height/b* peak-negligible; `solver` applies the output to the fields of the first half | true | none |
| the Pólya unit | two fair signs; constant draws (1, 0); k = n − 1; the transposition of k and i | 0 = 0 and 1/4 = 1/4; 1 ≠ 1/2; only the identity fixes the indices below n − 1; the transposition fixes the indices below k, so it fixes B and exchanges the two integrals | true; exchangeability needed | none |
| order of the precisions; (C1)–(C4) | the ten indices; clauses (a)–(b) of HyperfiniteLengthCategoriesPartII §5.14 | 100 < 500000000 < 503000000 < 503500000 < 505000000 < 506000000 < 509000000 < 509100000 < 509300000 < 509999900; 1/2 ≤ log 2 ≤ 1 and 1 ≺_(Q_i) Q_j there | consistent | none |

**Statements against the formal development.** Read at the cited commit, declaration heads and structure fields compared with the README: Play/Dials, Page, Fits (1.1); Play/Seat, Round, Target (1.2); Launch/Keys, Stock, Skew, Silent (1.3); Launch/Rack, Bounce, Anchor (2.4); Launch/Rocking, Step, Wind, Track (2.5); Play/Atom, Deck, Gain, Numbers, Act, Line, Linear, Melt (2.6); Play/First, Cast, Launch/Pack, Rehearse (2.7); Play/Output, Launch/Spool, Project (3.8); Play/Tap, Find, Band (3.9); Play/Move, Dance, Build, Screen, Tower (3.10); Play/Late, Watch, Connect (3.11); Play/Span, Predict (4.12); Play/Local, Curves, Walk, Step (4.13); Play/CLT, Field, Accent (4.14); Play/Run, Second.lean, Main.lean (5.15–5.17). All agree with the README, including the precisions of every ≈ and =ₐ.

**The addition to PolyaUrnsAndExchangeableSequences.** Layer 1 of that roadmap on main ends with §1.5 and the id 1.6 occurs nowhere in its README; the unit has the form of §1.5 (a heading of the same level, statement, "(Proved here.)" route, needs line with "No separate source", Checks), no record line and no source. Its inputs exist at the pins: `MeasurableSpace.invariants` (a set is measurable for it when it is measurable and equal to its preimage), `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`, `MeasureTheory.condExp_condExp_of_le`, `TauCeti.Probability.ExchangeableAt` (for every permutation of `Fin n` the permuted block law equals the prefix law), and `condExp_comp_ae_eq_of_pair_law_eq` (equal pair laws give equal conditional expectations given the second coordinate), which is used as the route says. The statement is general and is stated nowhere else: the pinned Tau Ceti has the sample-mean case given the mean alone, and for contractable processes the equality of conditional expectations of two coordinates given the future or the tail, not the mean given the block-symmetric σ-algebra; no roadmap on main or open states it. The contract in the README (line 637) says what the unit says.

**Supplier citations of the needs lines.** ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV were read at the heads of their open pull requests, the HyperfiniteLengthCategories parts in their accepted designs on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 1.1 | HyperfiniteLengthCategories 3.6 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 1.1 | HyperfiniteLengthCategories 3.8 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 1.2 | ExtractionOfGaussianFlags 2.6 | yes, at the head of its open pull request | yes: σ, the six clauses of a ray certificate (a), Output (b), comparison of σ (c), testable lanes (d) | resolves there once written with a section sign (S01) |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.13 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.5 | yes, in its accepted design on the board | yes: d² = norm² + norm² − 2π (a) |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.6 | yes, in its accepted design on the board | yes: norm of a sum and superadditivity of π (a) |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, in its accepted design on the board | yes: Rect and flatness (d) |  |
| 1.3 | ExtractionOfGaussianFlags 2.7 | yes, at the head of its open pull request | yes: located cubes (a), Produces (b), Writes (c), flag transfer (d), Carries (e), Fields (f) | resolves there once written with a section sign (S01) |
| 1.3 | ExtractionOfGaussianFlagsPartV 1.4 | no roadmap text; its filed text (board issue 42167) has §4 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.10 | no roadmap text; its filed text (board issue 42167) has §10 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text (board issue 42167) has §11 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.17 | no roadmap text; its filed text (board issue 42167) has §17 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.23 | no roadmap text; its filed text (board issue 42167) has §23 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.4 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 2.4 | HyperfiniteLengthCategoriesPartVI 4.15 | yes, in its accepted design on the board | yes: Σ dim obj = dim V (a), contraction (b), loss and edge bound (c) |  |
| 2.4 | HyperfiniteLengthCategoriesPartVI 4.16 | yes, in its accepted design on the board | yes: trim on a slice (a), incidences and leakage (d) |  |
| 2.4 | ExtractionOfGaussianFlagsPartIV 1.1 | yes, at the head of its open pull request | yes: bill_g (b); loss_g ≥ 0, the bound by 16r·bill_g/ht and the edge bound (c) | resolves there once written with a section sign (S01) |
| 2.4 | ExtractionOfGaussianFlagsPartV 3.21 | no roadmap text; its filed text (board issue 42167) has §21 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.4 | ExtractionOfGaussianFlagsPartV 3.22 | no roadmap text; its filed text (board issue 42167) has §22 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.5 | HyperfiniteLengthCategories 2.5 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.13 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.12 | yes, in its accepted design on the board | yes: d² in a frame (d) |  |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.15 | yes, in its accepted design on the board | yes: Σ dim obj = dim V (a), contraction (b), loss and edge bound (c) |  |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.16 | yes, in its accepted design on the board | yes: trim on a slice (a), incidences and leakage (d) |  |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text (board issue 42167) has §11 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.12 | no roadmap text; its filed text (board issue 42167) has §12 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.13 | no roadmap text; its filed text (board issue 42167) has §13 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.14 | no roadmap text; its filed text (board issue 42167) has §14 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.21 | no roadmap text; its filed text (board issue 42167) has §21 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.22 | no roadmap text; its filed text (board issue 42167) has §22 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text (board issue 42167) has §11 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.13 | no roadmap text; its filed text (board issue 42167) has §13 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.14 | no roadmap text; its filed text (board issue 42167) has §14 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.16 | no roadmap text; its filed text (board issue 42167) has §16 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.17 | no roadmap text; its filed text (board issue 42167) has §17 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 2.7 | ExtractionOfGaussianFlagsPartV 1.4 | no roadmap text; its filed text (board issue 42167) has §4 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text (board issue 42167) has §11 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.13 | no roadmap text; its filed text (board issue 42167) has §13 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.17 | no roadmap text; its filed text (board issue 42167) has §17 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.22 | no roadmap text; its filed text (board issue 42167) has §22 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.23 | no roadmap text; its filed text (board issue 42167) has §23 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 3.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 3.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 3.8 | ExtractionOfGaussianFlags 2.6 | yes, at the head of its open pull request | yes: σ, the six clauses of a ray certificate (a), Output (b), comparison of σ (c), testable lanes (d) | resolves there once written with a section sign (S01) |
| 3.8 | ExtractionOfGaussianFlagsPartV 1.4 | no roadmap text; its filed text (board issue 42167) has §4 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.8 | ExtractionOfGaussianFlagsPartV 2.5 | no roadmap text; its filed text (board issue 42167) has §5 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.8 | ExtractionOfGaussianFlagsPartV 3.22 | no roadmap text; its filed text (board issue 42167) has §22 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.13 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 3.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text (board issue 42167) has §11 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.13 | no roadmap text; its filed text (board issue 42167) has §13 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.14 | no roadmap text; its filed text (board issue 42167) has §14 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.21 | no roadmap text; its filed text (board issue 42167) has §21 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.10 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 3.10 | ExtractionOfGaussianFlags 2.4 | yes, at the head of its open pull request | yes: stacks and their closure (b) | resolves there once written with a section sign (S01) |
| 3.10 | ExtractionOfGaussianFlags 2.5 | yes, at the head of its open pull request | yes: recipients (a), equipment (b), no port (c) | resolves there once written with a section sign (S01) |
| 3.10 | ExtractionOfGaussianFlags 2.7 | yes, at the head of its open pull request | yes: located cubes (a), Produces (b), Writes (c), flag transfer (d), Carries (e), Fields (f) | resolves there once written with a section sign (S01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 2.5 | no roadmap text; its filed text (board issue 42167) has §5 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.10 | ExtractionOfGaussianFlagsPartV 2.9 | no roadmap text; its filed text (board issue 42167) has §9 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.16 | no roadmap text; its filed text (board issue 42167) has §16 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.17 | no roadmap text; its filed text (board issue 42167) has §17 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.18 | no roadmap text; its filed text (board issue 42167) has §18 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.19 | no roadmap text; its filed text (board issue 42167) has §19 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.20 | no roadmap text; its filed text (board issue 42167) has §20 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.21 | no roadmap text; its filed text (board issue 42167) has §21 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.22 | no roadmap text; its filed text (board issue 42167) has §22 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 4.12 | HyperfiniteLengthCategoriesPartII 3.8 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 4.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 4.12 | HyperfiniteLengthCategoriesPartII 4.13 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 4.12 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text (board issue 42167) has §11 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.13 | no roadmap text; its filed text (board issue 42167) has §13 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.14 | no roadmap text; its filed text (board issue 42167) has §14 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.17 | no roadmap text; its filed text (board issue 42167) has §17 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 4.13 | HyperfiniteLengthCategories 2.5 | yes, in its accepted design on the board | section present under that id; clause not reread this round |  |
| 4.13 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 4.13 | ExtractionOfGaussianFlags 1.2 | yes, at the head of its open pull request | yes: bounds, Lipschitz and homogeneity (a); tail(σ, 0)² = σ²/2 (d) | resolves there once written with a section sign (S01) |
| 4.13 | ExtractionOfGaussianFlagsPartV 3.14 | no roadmap text; its filed text (board issue 42167) has §14 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 4.13 | ExtractionOfGaussianFlagsPartV 4.24 | no roadmap text; its filed text (board issue 42167) has §24 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 4.14 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 4.14 | ExtractionOfGaussianFlags 1.2 | yes, at the head of its open pull request | yes: bounds, Lipschitz and homogeneity (a); tail(σ, 0)² = σ²/2 (d) | resolves there once written with a section sign (S01) |
| 4.14 | ExtractionOfGaussianFlags 2.6 | yes, at the head of its open pull request | yes: σ, the six clauses of a ray certificate (a), Output (b), comparison of σ (c), testable lanes (d) | resolves there once written with a section sign (S01) |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text (board issue 42167) has §11 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.14 | no roadmap text; its filed text (board issue 42167) has §14 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.17 | no roadmap text; its filed text (board issue 42167) has §17 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 5.15 | ExtractionOfGaussianFlags 2.6 | yes, at the head of its open pull request | yes: σ, the six clauses of a ray certificate (a), Output (b), comparison of σ (c), testable lanes (d) | resolves there once written with a section sign (S01) |
| 5.16 | HyperfiniteLengthCategoriesPartII 5.14 | yes, in its accepted design on the board | yes: 1/2 ≤ log 2 ≤ 1 (a); powers of 2 and 1 ≺_(Q_i) Q_j (b); (c)–(d) by heading |  |
| 5.16 | ExtractionOfGaussianFlags 2.6 | yes, at the head of its open pull request | yes: σ, the six clauses of a ray certificate (a), Output (b), comparison of σ (c), testable lanes (d) | resolves there once written with a section sign (S01) |
| 5.16 | ExtractionOfGaussianFlags 2.7 | yes, at the head of its open pull request | yes: located cubes (a), Produces (b), Writes (c), flag transfer (d), Carries (e), Fields (f) | resolves there once written with a section sign (S01) |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.18 | no roadmap text; its filed text (board issue 42167) has §18 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.19 | no roadmap text; its filed text (board issue 42167) has §19 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.22 | no roadmap text; its filed text (board issue 42167) has §22 | in the filed text only, as round 1 read it | settled in round 1 as not actionable here; for the human reviewers |
| 5.17 | ExtractionOfGaussianFlags 2.5 | yes, at the head of its open pull request | yes: recipients (a), equipment (b), no port (c) | resolves there once written with a section sign (S01) |
| 5.17 | ExtractionOfGaussianFlags 2.6 | yes, at the head of its open pull request | yes: σ, the six clauses of a ray certificate (a), Output (b), comparison of σ (c), testable lanes (d) | resolves there once written with a section sign (S01) |
| 5.17 | ExtractionOfGaussianFlags 2.8 | yes, at the head of its open pull request | yes: the statement, which names 5.16(c) and 5.17 here as its proof | resolves there once written with a section sign (S01) |
| 5.17 | ExtractionOfGaussianFlagsPartIV 6.20 | yes, at the head of its open pull request | yes: equipped and no port give Fields(O, P) | resolves there once written with a section sign (S01) |

Beyond the needs lines: the layer tables of the Conventions (line 30) agree with the section ids of the five HyperfiniteLengthCategories designs, with ExtractionOfGaussianFlags (Layer 1 its §§1–2, Layer 2 §§3–9, Layer 3 §§10–14) and with ExtractionOfGaussianFlagsPartIV (1.1 and 6.20) at their open heads. ExtractionOfGaussianFlags §2.8 and ExtractionOfGaussianFlagsPartIV §§1.1 and 6.20 name 2.4, 5.16(c) and 5.17 of this roadmap as the README's Downstream consumers say. RandomMatrices §2.5 on main states a finite Lindeberg replacement inequality for independent coordinates, and FloatingPointArithmetic on main lists stochastic rounding in its section "Beyond this roadmap".

**Dependency check.**

```text
depcheck: 161 roadmaps, 845 edges, 0 problem(s)
```

**Section check.**

```text
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither reads a supplier section of this README as it stands (S01).

**What the pull request changes.** Only the package folder: the README, `Suggested.lean`, `metadata.toml`, `additions.json`, the two files of the addition and two reports. No pull-request number, date, machine path or process narrative in the README, the docstrings or the unit; every section has a status, a locator and a needs line.

**Ownership.** The rounding estimate and the prediction identity have no other owner on main, at the open heads or in the pinned libraries; no declaration of `Suggested.lean` has the qualified name of a declaration of another roadmap. The open roadmaps closest in vocabulary (ExtractionOfGaussianFlags and its Part II, SamplingFromExpandingNets and its Part II, ObstructionToMixingPartIII) own other objects, and the Conventions separate the shared words. Ownership against the board's other packages was checked for the packages of the two families only.

**Sources.** Wording: 13 passages compared (ten definitions and remarks of the README against the comments beside the corresponding declarations of Play/Dials, Page, Deck, Line, Walk, Output, Act, Accent, Predict and Launch/Step; the Classification of 4.13 against Cha06 Theorem 1.1; the comparison lines of 2.6 and 3.10 against OAI26TSF Definition 13.14 and the heading of §13.2.7). The longest shared runs are two section titles of OAI26TSF used as descriptions, of six and five words. Arrangement: the five layers do not map onto OAI26TSF §§13.2.1–13.2.9 (its §13.2.7 is compared in 1.3, 2.4, 3.9 and 3.10, its §13.2.9 in 3.8 and in all of Layer 4, its §13.2.6 in 2.5, 2.7 and 3.9), and OAI26lib is a folder of files with no contents of its own, each of Layers 1, 2, 3 and 5 drawing on both of its subfolders; the order of the layers is forced by the needs lines (2.4 needs 1.3; 2.7 needs 2.4–2.6; 3.9–3.11 need 2.6 and 2.7; 4.12–4.14 need 3.11; 5.15 needs 3.8 and 4.14). Reuse: none; `ramp` and `mean_sq_floor_sub_ramp_le` share neither name nor binders with `Notch.run` and `Notch.pay`.

Source independence: 13 passages compared with 3 sources, none shared beyond two section titles of at most six words; largest share OAI26lib, 17 of 34 locators; contents compared with the folders Play/ and Launch/ of OAI26lib and with OAI26TSF §§13.2.1–13.2.9: independent.

Research link: The extraction theorem (5.17) is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), an input of that collection's route to zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups (README Summary; OAI26TSF §13, read). Layer 4 is a Lindeberg replacement with conditional moments as in Chatterjee (2006), Theorem 1.1 (read).

Scope: POSSIBLY OUT OF SCOPE — Field: mathematics. Headlines 5.16(c), 5.17 and the central notions are carried by openai/math (Second.lean, Main.lean, Play/, Launch/; unrefereed, read), which the maintainers' decision 1 covers. Headline 2.5(f), for every integer S ≥ 1 and monotone 1-Lipschitz c over ℝ, is wider than Launch/Step.lean (`Notch.pay`: c = chop, S = skips); neither development carries it and no refereed source is cited. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its first page, concerns replacement, not rounding. No cited author matches the pull request's author.

Filed text: 24 sections compared (the scope, the statuses, the notation, the conventions, §§1–17, the addition of §12, the end goal, the sources); departures: none. The rows `corrected: F07` (3.10(a), the glass clause with 0 ≤ r polish-moderate) and `corrected: F03` (4.13, lamp for s > 0 and accuracy-moderate parameters) of the package's report agree with `flash` and with `hot`, `slope` and `lamp` of the formal development. The addition filed for PolyaUrnsAndExchangeableSequences §1.2 is carried as that roadmap's new §1.6, the next free id at the end of its layer. Beyond the filed text the README has 2.5(f), the Checks, the constant comparisons through (C1)–(C4), polish in the table of constants, and the citation of Cha06; each was checked above.

## Not verifiable

- ExtractionOfGaussianFlagsPartV has only a filed text and a triage on the board. Its 52 citations on the needs lines were not checked against a roadmap, because there is none; round 1 checked them against that filed text (board issue 42167), and I reread there only the layer layout and the planned addition to RandomMatrices.
- The sections of the HyperfiniteLengthCategories family were read in their accepted designs on the board, not at the heads of their packages; for 22 of the 43 citations I confirmed the section id and heading and did not reread the clause.
- VerticalFluxReductionPartII and VerticalFluxReductionPartIII, named as consumers, have filed texts only; I did not reread them this round.
- Play/Pay.lean was not opened this round; in the 55 files I opened I compared statements and definitions and did not follow the proofs. Nothing was elaborated or built.
- The two-colour urn Check of the unit (weights 1 and 2, n ≤ 4) was not recomputed case by case; it is an instance of the statement.
- The ExtractionOfGaussianFlags text at its open head says that VerticalFluxReduction and both its later parts take the extraction theorem, where this README names Part III alone; which is right depends on roadmaps that have no text yet.

## Source issues

- none

## For the human reviewers

- Scope: headline 2.5(f) (README line 206) generalises OAI26lib Launch/Step.lean `Notch.pay` from c = chop, S = skips to every monotone 1-Lipschitz c and integer S ≥ 1; the README cites no refereed source for it.
- Order of admission: ExtractionOfGaussianFlagsPartV, cited on 52 needs-line items, has only a filed text on the board and no merge-order line; the round 1 repair answered that this is not actionable here. Whether this package waits for it is yours.
- The HyperfiniteLengthCategories family (43 needs-line items) has designs on the board and no folder in the roadmap repository, so its citations cannot be written in the form the tools read until it does.
- Licence: `sources.toml` records openai/math at commit 25d68c0 as Apache-2.0, machine-written and unrefereed; the licence file itself was not read in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "84988c245372756817b13520ad75819df5a99692", "job": "RT-ExtractionOfGaussianFlagsPartVI~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x75"} -->
