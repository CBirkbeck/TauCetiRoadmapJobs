<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46749#issuecomment-8100492978 -->
Red team round 1 pass a (claude) of ca55bcb

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: mathematics. Headlines 5.16(c), 5.17 and the central notions are carried by openai/math (Second.lean, Main.lean, Play/, Launch/; unrefereed, read), which the maintainers' decision 1 covers. Headline 2.5(f), for every integer S ≥ 1 and monotone 1-Lipschitz c over ℝ, is wider than Launch/Step.lean (`Notch.pay`: c = chop, S = skips); neither development carries it and no refereed source is cited. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its first page, concerns replacement, not rounding. No cited author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 15 passages compared with 3 sources, none shared beyond two section titles of at most seven words; largest share OAI26lib, 17 of 34 locators; contents compared with the folders Play/ and Launch/ of OAI26lib and with OAI26TSF §§13.2.1–13.2.9: independent.

**Research link:** The extraction theorem (5.17) is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), one input of that collection's route to zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups (README Summary; OAI26TSF §13, read). Layer 4 is a Lindeberg replacement in the sense of Chatterjee (2006), Theorem 1.1 (read).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The docstring of `ramp` describes it as "the floor on the first 1 − 1/S of each unit interval, then rising with slope S", which is false for S = 0, a value the definition admits.

   A reader of `Suggested.lean` takes the docstring as the meaning of the definition for every `S : ℕ`, and an implementer may try to prove the description as an API lemma. In the docstring of `ramp` (`packages/ExtractionOfGaussianFlagsPartVI/Suggested.lean`, the declaration after the Layer 2 comment), the definition is `max ⌊x⌋ (⌊x⌋ + 1 + S * (x - ⌊x⌋ - 1))` with no hypothesis on `S`. At `S = 0` this is `max ⌊x⌋ (⌊x⌋ + 1) = ⌊x⌋ + 1` for every real x: it equals the floor nowhere, has slope 0, and "1 − 1/S" is `1 − 1/0 = 1` in Lean, so the sentence would say the function is the floor on the whole unit interval. The README knows this: its Check "S ≥ 1 is needed" in 2.5 computes the same value ramp_0(a) = ⌊a⌋ + 1. The theorem `mean_sq_floor_sub_ramp_le` carries `1 ≤ S` and is unaffected. The smallest repair is three words in the docstring: "For `S ≥ 1` it equals the floor …"; at S = 1 the repaired sentence gives the identity (the floor on an interval of length 0, then slope 1), which the docstring already says, and at S = 0 it now asserts nothing.

**Summary.** Possibly out of scope: headline 2.5(f) generalises the formal development's rounding lemma to all monotone 1-Lipschitz c and integers S ≥ 1, with no refereed source. One finding, a docstring of `Suggested.lean` that is false at S = 0; five small corrections and two format notes, none blocking. Every statement, Check and constant comparison of the README was recomputed and holds; all 56 files of the formal development were read at the cited commit and every one of the 410 declaration names in the locators is declared in the file named. The supplier ExtractionOfGaussianFlagsPartV still has no text beyond its filed target (settled earlier as not actionable here, and not raised again).

## C01 — The Summary places the rays in the HyperfiniteLengthCategories family, while the README's own Conventions take them from ExtractionOfGaussianFlagsPartV.

The second paragraph of the Summary (line 5) says the roadmap works "with the residue field R_G and the flags and rays of the HyperfiniteLengthCategories family". Flags are those of HyperfiniteLengthCategoriesPartIV, but ensembles and their rays are listed in "The family's objects" (line 33) under ExtractionOfGaussianFlagsPartV §3.10, and no HyperfiniteLengthCategories part defines a ray. A reader looking for rays in that family finds nothing. Writing "the flags of the HyperfiniteLengthCategories family and the rays of ExtractionOfGaussianFlagsPartV" makes the sentence agree with line 33.

## C02 — Six sections invoke the comparison (C1) of the constants in their routes without listing its source on their needs lines.

The routes of 2.4 (line 183, "(C1) gives ρ_A ≤ h/(2·pearl)"), 2.7 (line 270), 3.10 (line 349, "|effect(c, s, x)| ≤ atomRad … by (C1)"), 4.13 (line 427), 4.14 (line 457) and 5.16 (line 507) each use (C1), which the Conventions define as HyperfiniteLengthCategoriesPartII §5.14(b)–(c); their `*Needs:*` lines do not name that section, while those of 1.1, 1.2, 1.3, 2.5, 3.8, 3.9 and 4.12 do. The edge exists transitively through 1.1 in every case, so no order changes; adding `HyperfiniteLengthCategoriesPartII 5.14` to the six lines and to the matching Dependencies entries would make each route's inputs readable from its own line.

## C03 — The Check "A rectangle of complements" of 1.3 mixes read sets and sets of dots.

The Check (line 154) says "(a, full, ā, ∅) is a rectangle for every set a of dots" and concludes "pool(a) + pool(ā) ≈_rich pool(full)". But full is defined two paragraphs earlier as the read set Pairing, pool takes internal subsets of Dot, and the complement of a set of dots in Dot is not its complement in ink(full) = block 0. The computation is right in either reading (for u in a the first alternative of Rect holds, for u in the complement the second, for u outside both all four memberships are false), and the use in 2.4(b) is for read sets through Ξ_z. Stating it for a read set a, with Ξ_z(a) + Ξ_z(ā) ≈_rich Ξ_z(full), or for a set of dots with Dot in place of full, removes the ambiguity.

## C04 — Mirror (3.10) and Shadow (3.11) do not say at which precision their conclusions hold.

Mirror(d, e, g, g′) is stated as "d.tok t∘g ≈_peak d.tok u implies e.tok t∘g′ ≈ e.tok u" (line 341), and Shadow likewise (line 365), with the hypothesis' precision in Shadow also unnamed. The two rooms may lie over length categories at different scales (3.10(e) carries from G to H), so an implementer cannot tell which residue field the second ≈ lives in. In the formal development both are at peak, of the first room's scale in the hypothesis and of the second room's in the conclusion (OAI26lib, Play/Move.lean, `Mirror`; Play/Connect.lean, `Shadow`). Writing "≈_peak, at the scale of the room of e" in both definitions settles it.

## C05 — The consumer notes attribute to VerticalFluxReduction, and to section ids, what its design and the sibling designs say differently.

The Summary (line 3) says VerticalFluxReduction "takes the extraction theorem for Gaussian flags as one input of its refinement step", and Downstream consumers (line 543) that VerticalFluxReduction and its Parts II and III "take the extraction theorem (5.17)". The design of VerticalFluxReduction on the board says that its Part III derives the flux theorem of Part II from two inputs, the strictification theorem proved in Part I and "the extraction theorem of ExtractionOfGaussianFlags §2.8"; Part I itself takes only powers and matrices of maps from ExtractionOfGaussianFlags, and none of the three names 5.17. Line 542 says Parts II and III of this family "name 5.16(c) and 5.17"; their designs name this roadmap without a section. Saying "VerticalFluxReductionPartIII takes the extraction theorem, as ExtractionOfGaussianFlags §2.8 states it and 5.17 proves it" and "name this roadmap as the place where …" would match those texts.

## N01 — The label "(M2)" after OAI26TSF in the Conventions bullet on statuses (line 81) is explained nowhere in the README; drop it or say that it is the collection's second manuscript.

## N02 — The needs lines cite the board-only suppliers as `Name 2.5` with no section sign, which the Conventions bullet "Citation form" explains; once those roadmaps are in the content repository the usual signed form (`Name §2.5`) should replace it, so that an id shared with this roadmap (2.4–2.7, 3.8–3.11, 4.12–4.14 all occur on both sides) can never be read as its own.

## Verified sound

**Counts.** Declarations read: 3 (`ramp`, `mean_sq_floor_sub_ramp_le`, and the supplier addition's `exchangeableAt_condExp_ae_eq_blockMean`). README targets read: 17 sections with 59 lettered clauses, every line. Locators verified: 9 of 9 places of OAI26TSF, Cha06 Theorem 1.1, and 410 declaration names of OAI26lib in the 54 files of Play/ and Launch/ named with parenthesised lists (script: each name is declared in the file the README names), plus Launch/Step.lean, Second.lean and Main.lean read directly; none of the 56 files contains `sorry` or `axiom`. Checks tested: 39 of 39 in the README (each recomputed, or checked against the definitions where it computes nothing) and 4 of 5 in the addition (the urn Check is under Not verifiable). Sibling citations checked: 106 on needs lines (table below) and the prose citations of the Conventions and the contracts.

**Lean against README.** `ramp : ℕ → ℝ → ℝ` has the body of 2.5. `mean_sq_floor_sub_ramp_le` has every hypothesis of 2.5(f) as a binder (S, 1 ≤ S, c, Monotone c, the one-sided Lipschitz bound, a) and no section variable; its statement is the third clause of 2.5(f) with its bound by 1/S. It is true as typed: with φ = a − ⌊a⌋, the second branch of ramp is ⌊a⌋ + 1 − S(1 − φ) ≤ a because (S − 1)(1 − φ) ≥ 0, and it is ≤ ⌊a⌋ exactly when φ ≤ 1 − 1/S, where ⌊a + 1/S⌋ = ⌊a⌋ for φ < 1 − 1/S; so 0 ≤ c(ramp) − c(⌊a⌋) ≤ φ < 1, its square is at most itself and at most c(⌊a + 1/S⌋) − c(⌊a⌋), and the S terms telescope to c(⌊a⌋ + 1) − c(⌊a⌋) ≤ 1. Neither hypothesis is redundant (the one-sided bound gives no lower bound on increments; the README's Check with c = 10x shows the bound is needed). Nothing in the file is padding: one definition, one theorem. The module docstring names 5.16(c) and 5.17 as not statable with their missing carriers; the pinned Tau Ceti has no internal types, scales or length categories (searched for hyperfinite and Hyperreal: one unrelated hit, in the trace functional of a commuting square). Imports are two Mathlib modules that exist at the pin.

**Headlines.** 5.17 (extraction theorem) and 5.16(c) (second half): not statable, named in the docstring. 2.5(f): stated. No statable headline is absent.

**The addition to PolyaUrnsAndExchangeableSequences.** Layer 1 of that roadmap on main ends with §1.5, the id 1.6 occurs nowhere in its README, the unit has the form of §1.5 (a `###` heading, statement, "(Proved here.)" route, needs line, Checks), no record line and no source. Its declarations exist at the pins: Mathlib `MeasurableSpace.invariants`, `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`, `MeasureTheory.condExp_condExp_of_le`; Tau Ceti `TauCeti.Probability.ExchangeableAt` (Probability/Exchangeability/Basic.lean) and `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq` (MeasureTheory/Function/ConditionalExpectation.lean), whose hypothesis is equality of the two pair laws, as the route uses it. The Lean statement is the unit's: the σ-algebra is the pullback of the infimum, over the permutations of `Fin n` fixing every index below k, of the invariant σ-algebras; measurability of the first n draws makes it a sub-σ-algebra, and k < n makes n − k ≠ 0. The statement is general (any measurable space, no urn) and is stated nowhere else: the pinned Tau Ceti has the sample-mean case only (`ExchangeableFamily.isRelativeCondExp_sampleMean`), and no roadmap on main or open states it (searched for "prediction identity" and "finitely exchangeable"; FiniteSamplingDiscrepancy, LindleyRecursionAndQueueRuinDuality and Completed/Exchangeability, which mention finite exchangeability, have no such conditional expectation). The file that will receive the declaration opens `MeasureTheory` at file level before its namespace, so the unqualified `Measure`, `Integrable` and the conditional-expectation notation resolve after the namespace's `end`. The contract in the README (line 636) says what the unit says.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.5(f) and `mean_sq_floor_sub_ramp_le` | S = 2, a = 3/5, c = id; S = 4 at 1/2 and 9/10; S = 1; S = 0; c = 10x | ramp_2(3/5) = 1/5, ramp_2(11/10) = 1, mean 1/50 ≤ 1/2; ramp_4(1/2) = 0, ramp_4(9/10) = 3/5; ramp_1 = id; ramp_0(a) = ⌊a⌋ + 1 > a; 81 against 10 | true for S ≥ 1; hypotheses needed | R01 (docstring only) |
| 1.1 clamp and fitting | entr at 0, cap, cap + 1, −cap − 5; maps [SlackN_691000000] → Bits | cap, 2cap, 2cap, 0; log-size ≥ Slack_691000000/2, above every power of Slack_692000000, cardinality ≤ Cloud_691000000 < Cloud_685000000 | Checks true; the bound of (a) does not characterise fitting | none |
| 1.2 bucket, bankSpin, variance identity | x = ±1, ±1/(2δ), ±2δ; three-cycle on {1, 2, 3}; I = {1}, v = 1, w = 0; e(j, 1) = N − J + j | ±δ, 0 and −1, ±δ²; spin(p, 1_{1}) = 1_{2}, reading e(j, 2) gives δ, p⁻¹ reads e(j, 3) gives 0; lineVar = f·J·launch² = log 2 = σ(1, 0)²; no seating yet same value | true; direction pinned | none |
| 1.3(b) four-ray gap | inner product space; X = 1, Y = Z = W = 0 | gap = ‖X − Y + Z − W‖², both sides 1; in general gap − left side = 2(pair(X+Z, Y+W) − pair(X+Z, Y) − pair(W, X) − pair(W, Z)) ≥ 0 | true | none |
| 1.3 rectangles used in (d), 2.4(b), 2.7(c) | (a, full, ā, ∅); (queue_j, queue_(j+1), block j, ∅); (r, r ∪ {u}, {u}, ∅) against Rect of HyperfiniteLengthCategoriesPartVI §4.13(d) | each element satisfies the first or the second alternative | rectangles | C03 (wording) |
| 1.3(d) bound | exponents | N^(3/4)·repeats^(−1/4) with repeats = Q_509700000 against ruby = res Q_509300000 | ruby-negligible by (C1) | none |
| order of precisions and constants | all ten precisions, the four radii, δ, cap, J, N, K | 100 < 500000000 < 503000000 < 503500000 < 505000000 < 506000000 < 509000000 < 509100000 < 509300000 < 509999900; 2δ² ≤ cap; (clip·K)² + 2clip·K·rawRad ≤ atomRad; N·atomRad ≤ pathRad; 2pathRad ≤ maxRad; maxRad/(δK) ≤ certRadius | consistent | none |
| 2.4 bins and packing | a, b; the two terms of ε | b = −depth + (height − 1)·tread = depth; 2/(B·H) ≤ 1/(2H·pearl) from B ≥ 4·pearl; ρ_A/(h·H) ≤ 1/(2H·pearl) | ε = share/pearl ≺_peak share | none |
| 2.4(a) against ExtractionOfGaussianFlagsPartIV §1.1 | argument order of bill_g and the edge bound | bill_g(U, W, Ξ(full), 0) = quadGap(U, Ξ(full), W, 0)/4 + err·(d₁ + d₁); edge bound with (X, Y, Z, W) := (U, W, X, Y) | same | none |
| 2.5(c) and offsets | k < skips; both signs | K·jog(k) = k/skips; offsets sum to −center(j); telescoped sum ≤ 1 ≤ 2rawRad | true (constant loose, as filed) | none |
| 2.6 variance atom, side | y = clip + 1; c = entr(−3), entr(0) | clip² + 2clip(clip + 1); side = minus with slope 3; effect 0; −weigh + 2clip·K·x is nondecreasing | true | none |
| 2.7(b) and tails | i = 506000000, 503500000, 500000000 | fade = Q_506000002, Q_503500002 ≤ clip/2, Q_500000002 ≤ warm/2; horn(∅, plus) = 0 from ⌊k/skips⌋ = 0 | true | none |
| 3.8 displays | counting; echo; identity action | (2|P|)ⁿ = |P|^w·2^b·|S|; echo has b = |U| − n|I| ≤ |U|; roll = id | true | none |
| 3.9 band search | thr(0), thr(δ_ℤ); pigeonhole; one score | divisor·thr(0) ≤ 1/Q_2000, divisor·thr(δ_ℤ) ∈ [catchMax, 3catchMax]; δ·δ⁻² = 1/δ < 1/catchMax; y² ≤ min(|y|, clip)² + 4peel_clip(y)², peel_clip(−2clip) = −3clip/2 | true | none |
| 3.11 fuel | f = 1/J | launch = √(log 2) ≈ 0.832555, J·launch² = J·log 2 not accuracy-moderate | true | none |
| 4.12(a), (c) | f = (0, 0, 3); n = 1; n = 0; indicator of a prefix | 3 ≤ 6 at i = 1, 3 ≤ 0 fails at i = 0; avg = i/N | existence statement; hypothesis on i needed | none |
| 4.13(a) | second-order expansion of x ↦ E max(sξ + x, 0)²; t = 0; y = 2clip; s = −1, s = 0 | derivatives 2howe and 2w; d/d(s²) = w; error ≤ t²/δ + t²/δ for |y| ≤ clip and ≤ 8t²peel² + t²/δ beyond; 0 = 0; 18clip² against 7clip²; P(ξ ≥ 1) ≈ 0.158655 | true; matches `local_heat` of Play/Local.lean | none |
| 4.14 | w = v; v = 1_{i}, w = 0, a = 0; indicator certificates | max(a, 0)²; (log 2)/2 ≈ 0.34657; jump(f)·δ_ℤ = launch(f) | true; the zero family is excluded | none |
| 5.15 against ExtractionOfGaussianFlags §2.6(a) | the six clauses of a ray certificate | (zero) from cert(0) = 0 exactly; (box) certRadius; (law) at accuracy; (cov) pairs spin(g, v) with relay(sew g) | same clauses, same direction | none |
| 5.16(c), 5.17 against the suppliers | Fields, Produces, Carries, the first half | ledgerD ≤ G ≤ H; |Dot| = 2·repeats·N and |Γ| ≤ hlength + 1 locTier-moderate; index of Carries ≤ Cloud_685000000; r = maxRad ledgerD-moderate; factor Q_0 | hypotheses cover the uses | none |
| the Polya unit | two fair signs; constant draws 1, 0; k = n − 1; k = 0 | 0 = 0 and 1/4 = 1/4; 1 ≠ 1/2; only the identity fixes the first n − 1 coordinates; tower to σ(M) | true; exchangeability needed | none |

**Statements against the formal development.** Read at the cited commit and compared with the README: `Notch.run`, `range`, `step`, `pay`, `soft`, `hard` (Launch/Step.lean; 2.5); `Stock` (Launch/Stock.lean; 1.3, all six clauses with their precisions); `bucket`, `quant` (Play/Round.lean); `weigh`, `sign`, `effect` (Play/Atom.lean); `tap` (Play/Tap.lean); `Fuel`, `Band`, `grid` (Play/Band.lean; 3.9); `Expense`, `Mirror`, `Safe` (Play/Move.lean); `flash` (Play/Dance.lean; the corrected 3.10(a), with 0 ≤ r and r polish-moderate); `write`, `carry` (Play/Build.lean, Play/Tower.lean; 3.10(d)–(e)); `Late` (Play/Late.lean); `Shadow`, `Even.release`, `Rest.raw` (Play/Connect.lean); `lineVar`, `Walk`, `blur` (Play/Walk.lean); `hot`, `slope`, `lamp` (Play/Curves.lean; the corrected 4.13, lamp for s > 0); `local_heat` (Play/Local.lean; 4.13(a)); `Late.clt` (Play/CLT.lean; 4.14(a)); `play`, `finale` (Play/Run.lean, Play/Cast.lean; 5.16(a)–(b)); `Fields.output` (Second.lean; 5.16(c), whose route in the README follows the term step by step); `solver` (Main.lean; 5.17). All agree with the README.

**Supplier citations of the needs lines.** ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV were read at the heads of their board packages, the HyperfiniteLengthCategories parts in their accepted designs on the board, ExtractionOfGaussianFlagsPartV in its filed text (it has no other text).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, design on the board | yes (heading and subject match the use) |  |
| 1.1 | HyperfiniteLengthCategories 3.6 | yes, design on the board | yes (heading and subject match the use) |  |
| 1.1 | HyperfiniteLengthCategories 3.8 | yes, design on the board | yes (heading and subject match the use) |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design on the board | yes (clauses read) |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, design on the board | yes (clauses read) |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | yes, design on the board | yes (clauses read) |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 5.14 | yes, design on the board | yes (clauses read) |  |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, design on the board | yes (heading and subject match the use) |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design on the board | yes (clauses read) |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, design on the board | yes (clauses read) |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | yes, design on the board | yes (clauses read) |  |
| 1.2 | ExtractionOfGaussianFlags 2.6 | yes, package head | yes (clauses read) |  |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.12 | yes, design on the board | yes (clauses read) |  |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.13 | yes, design on the board | yes (clauses read) |  |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | yes, design on the board | yes (clauses read) |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.5 | yes, design on the board | yes (clauses read) |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.6 | yes, design on the board | yes (clauses read) |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, design on the board | yes (clauses read) |  |
| 1.3 | ExtractionOfGaussianFlags 2.7 | yes, package head | yes (clauses read) |  |
| 1.3 | ExtractionOfGaussianFlagsPartV 1.4 | no text of that roadmap: its filed text has §4 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.10 | no text of that roadmap: its filed text has §10 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.11 | no text of that roadmap: its filed text has §11 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.17 | no text of that roadmap: its filed text has §17 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.23 | no text of that roadmap: its filed text has §23 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.4 | HyperfiniteLengthCategoriesPartVI 4.15 | yes, design on the board | yes (clauses read) |  |
| 2.4 | HyperfiniteLengthCategoriesPartVI 4.16 | yes, design on the board | yes (clauses read) |  |
| 2.4 | ExtractionOfGaussianFlagsPartIV 1.1 | yes, package head | yes (clauses read) |  |
| 2.4 | ExtractionOfGaussianFlagsPartV 3.21 | no text of that roadmap: its filed text has §21 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.4 | ExtractionOfGaussianFlagsPartV 3.22 | no text of that roadmap: its filed text has §22 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.5 | HyperfiniteLengthCategories 2.5 | yes, design on the board | yes (heading and subject match the use) |  |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.13 | yes, design on the board | yes (clauses read) |  |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes, design on the board | yes (clauses read) |  |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.12 | yes, design on the board | yes (clauses read) |  |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.15 | yes, design on the board | yes (clauses read) |  |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.16 | yes, design on the board | yes (clauses read) |  |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.11 | no text of that roadmap: its filed text has §11 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.12 | no text of that roadmap: its filed text has §12 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.13 | no text of that roadmap: its filed text has §13 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.14 | no text of that roadmap: its filed text has §14 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.21 | no text of that roadmap: its filed text has §21 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.22 | no text of that roadmap: its filed text has §22 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes, design on the board | yes (clauses read) |  |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.11 | no text of that roadmap: its filed text has §11 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.13 | no text of that roadmap: its filed text has §13 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.14 | no text of that roadmap: its filed text has §14 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.16 | no text of that roadmap: its filed text has §16 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.17 | no text of that roadmap: its filed text has §17 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 2.7 | ExtractionOfGaussianFlagsPartV 1.4 | no text of that roadmap: its filed text has §4 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.11 | no text of that roadmap: its filed text has §11 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.13 | no text of that roadmap: its filed text has §13 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.17 | no text of that roadmap: its filed text has §17 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.22 | no text of that roadmap: its filed text has §22 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.23 | no text of that roadmap: its filed text has §23 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes, design on the board | yes (heading and subject match the use) |  |
| 3.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, design on the board | yes (clauses read) |  |
| 3.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes, design on the board | yes (clauses read) |  |
| 3.8 | ExtractionOfGaussianFlags 2.6 | yes, package head | yes (clauses read) |  |
| 3.8 | ExtractionOfGaussianFlagsPartV 1.4 | no text of that roadmap: its filed text has §4 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 3.8 | ExtractionOfGaussianFlagsPartV 2.5 | no text of that roadmap: its filed text has §5 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 3.8 | ExtractionOfGaussianFlagsPartV 3.22 | no text of that roadmap: its filed text has §22 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, design on the board | yes (clauses read) |  |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.13 | yes, design on the board | yes (clauses read) |  |
| 3.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes, design on the board | yes (clauses read) |  |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.11 | no text of that roadmap: its filed text has §11 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.13 | no text of that roadmap: its filed text has §13 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.14 | no text of that roadmap: its filed text has §14 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.21 | no text of that roadmap: its filed text has §21 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 3.10 | ExtractionOfGaussianFlags 2.4 | yes, package head | yes (clauses read) |  |
| 3.10 | ExtractionOfGaussianFlags 2.5 | yes, package head | yes (clauses read) |  |
| 3.10 | ExtractionOfGaussianFlags 2.7 | yes, package head | yes (clauses read) |  |
| 3.10 | ExtractionOfGaussianFlagsPartV 2.5 | no text of that roadmap: its filed text has §5 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 2.9 | no text of that roadmap: its filed text has §9 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.16 | no text of that roadmap: its filed text has §16 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.17 | no text of that roadmap: its filed text has §17 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.18 | no text of that roadmap: its filed text has §18 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.19 | no text of that roadmap: its filed text has §19 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.20 | no text of that roadmap: its filed text has §20 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.21 | no text of that roadmap: its filed text has §21 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.22 | no text of that roadmap: its filed text has §22 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 4.12 | HyperfiniteLengthCategoriesPartII 3.8 | yes, design on the board | yes (clauses read) |  |
| 4.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes, design on the board | yes (clauses read) |  |
| 4.12 | HyperfiniteLengthCategoriesPartII 4.13 | yes, design on the board | yes (clauses read) |  |
| 4.12 | HyperfiniteLengthCategoriesPartII 5.14 | yes, design on the board | yes (clauses read) |  |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.11 | no text of that roadmap: its filed text has §11 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.13 | no text of that roadmap: its filed text has §13 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.14 | no text of that roadmap: its filed text has §14 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.17 | no text of that roadmap: its filed text has §17 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 4.13 | HyperfiniteLengthCategories 2.5 | yes, design on the board | yes (heading and subject match the use) |  |
| 4.13 | ExtractionOfGaussianFlags 1.2 | yes, package head | yes (clauses read) |  |
| 4.13 | ExtractionOfGaussianFlagsPartV 3.14 | no text of that roadmap: its filed text has §14 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 4.13 | ExtractionOfGaussianFlagsPartV 4.24 | no text of that roadmap: its filed text has §24 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 4.14 | ExtractionOfGaussianFlags 1.2 | yes, package head | yes (clauses read) |  |
| 4.14 | ExtractionOfGaussianFlags 2.6 | yes, package head | yes (clauses read) |  |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.11 | no text of that roadmap: its filed text has §11 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.14 | no text of that roadmap: its filed text has §14 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.17 | no text of that roadmap: its filed text has §17 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 5.15 | ExtractionOfGaussianFlags 2.6 | yes, package head | yes (clauses read) |  |
| 5.16 | ExtractionOfGaussianFlags 2.6 | yes, package head | yes (clauses read) |  |
| 5.16 | ExtractionOfGaussianFlags 2.7 | yes, package head | yes (clauses read) |  |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.18 | no text of that roadmap: its filed text has §18 | yes in the filed text (title and definitions) | id is the one its triage fixes; no design yet |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.19 | no text of that roadmap: its filed text has §19 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.22 | no text of that roadmap: its filed text has §22 | yes in the filed text (clauses read) | id is the one its triage fixes; no design yet |
| 5.17 | ExtractionOfGaussianFlags 2.5 | yes, package head | yes (clauses read) |  |
| 5.17 | ExtractionOfGaussianFlags 2.6 | yes, package head | yes (clauses read) |  |
| 5.17 | ExtractionOfGaussianFlags 2.8 | yes, package head | yes (clauses read) |  |
| 5.17 | ExtractionOfGaussianFlagsPartIV 6.20 | yes, package head | yes (clauses read) |  |

Beyond the needs lines: (C1)–(C4) are clauses (b)–(d) of HyperfiniteLengthCategoriesPartII §5.14 as the Conventions say (1 ≺_(Q_i) Q_j; 1 ≺_(Q_(K−1)) Slack_i; 1 ≺_(Slack_j) Slack_i; Cloud_i below the horizon for i > 0), and 1/2 ≤ log 2 ≤ 1 is in its clause (a). The layer table of the Conventions for ExtractionOfGaussianFlagsPartV (Layer 1 its §§1–4, Layer 2 §§5–9, Layer 3 §§10–23, Layer 4 §24) is the one that roadmap's filed text gives. RandomMatrices §2.5 on main states a finite Lindeberg replacement inequality for independent coordinates; FloatingPointArithmetic on main lists stochastic rounding in its section "Beyond this roadmap". Mathlib's `Equiv.Perm.viaEmbedding`, `viaEmbedding_apply` and `viaEmbedding_apply_of_notMem` are in Mathlib/GroupTheory/Perm/ViaEmbedding.lean.

**Dependency check.**

```text
depcheck: 158 roadmaps, 829 edges, 0 problem(s)
```

**Section check.**

```text
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**What the pull request changes.** Only the package folder: the README, `Suggested.lean`, `metadata.toml`, `additions.json`, the two files of the addition and the package's report. No pull-request number, date or process narrative in the README or the docstrings; `theorem` throughout; no `set_option`; every section has a locator and a needs line.

**Ownership.** The rounding estimate and the prediction identity have no other owner on main, at the open heads or in the pinned libraries; no declaration of `Suggested.lean` has the qualified name of a declaration of another roadmap. Ownership against the board's other packages was checked for the eleven packages of the two families only.

**Sources.** Wording: 15 passages compared (the nine comparison lines against OAI26TSF at their places; the classification of 4.13 against Cha06 Theorem 1.1; the definition of ramp in 2.5 and the docstring of `ramp` against Launch/Step.lean; the definition of blur against the docstring in Play/Walk.lean; the route of 5.16(c) against Second.lean; Safe in 3.10 against Play/Move.lean). The longest shared runs are section titles of OAI26TSF used as descriptions ("the pairing with an independent test", seven words; "from flux to actual length", five). Arrangement: the layers do not follow OAI26TSF §§13.2.1–13.2.9 (its §13.2.7 corresponds to 1.3(d), 2.4, 3.9 and 3.10 in three layers; its §13.2.9 to 3.8 and to Layer 4), and every layer draws on both folders Play/ and Launch/ of the formal library, which has no order of its own beyond its imports; the order of the layers is forced by the needs lines (2.4 needs 1.3, 2.7 needs 2.4–2.6, 3.9–3.11 need 2.6–2.7, 4.12–4.14 need 3.11, 5.15 needs 3.8 and 4.14). Reuse: none; `ramp` and `mean_sq_floor_sub_ramp_le` share neither name nor binders with `Notch.run` and `Notch.pay`.

Source independence: 15 passages compared with 3 sources, none shared beyond two section titles of at most seven words; largest share OAI26lib, 17 of 34 locators; contents compared with the folders Play/ and Launch/ of OAI26lib and with OAI26TSF §§13.2.1–13.2.9: independent.

Research link: The extraction theorem (5.17) is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), one input of that collection's route to zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups (README Summary; OAI26TSF §13, read). Layer 4 is a Lindeberg replacement in the sense of Chatterjee (2006), Theorem 1.1 (read).

Scope: POSSIBLY OUT OF SCOPE — Field: mathematics. Headlines 5.16(c), 5.17 and the central notions are carried by openai/math (Second.lean, Main.lean, Play/, Launch/; unrefereed, read), which the maintainers' decision 1 covers. Headline 2.5(f), for every integer S ≥ 1 and monotone 1-Lipschitz c over ℝ, is wider than Launch/Step.lean (`Notch.pay`: c = chop, S = skips); neither development carries it and no refereed source is cited. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its first page, concerns replacement, not rounding. No cited author matches the pull request's author.

Filed text: 24 sections compared (the scope, the statuses, the notation, the conventions, §§1–17, the addition of §12, the end goal, the sources); departures: none. The two rows `corrected: F07` (3.10(a)) and `corrected: F03` (4.13) of the package's report were checked against those findings of the first design review and against `flash` and `hot`, `slope`, `lamp` of the formal development: both corrections are what the development states. The filed addition "to PolyaUrnsAndExchangeableSequences §1.2" is carried as that roadmap's new §1.6, the next free id of the layer.

## Not verifiable

- ExtractionOfGaussianFlagsPartV has a filed text and a triage on the board, no design, and no line in the merge order. Its 52 citations on the needs lines were checked against its filed text (board issue 42167) only: the sections and the clause letters used here (§§4, 11(a), (b), (d), (e), (g), 13(a)–(b), 14(a), (c), 16(b), (d), 19(a)–(b), 20(b), (d), 21(b), 22(b)–(c), 23(b), 24(a), (c)) state what is used, and the layer ids are those its filed text and triage fix. Whether its design keeps them cannot be known yet. The first design review raised this as its first finding, the repair answered that it is not actionable in this package, and the reason (that roadmap's admission is its own design and intake) still holds; it is not raised again. The same applies to the sentence of 4.13 that the martingale-difference form of the Lindeberg inequality "is the section ExtractionOfGaussianFlagsPartV adds" to RandomMatrices: that addition is in the filed text of that roadmap and nowhere else yet.
- VerticalFluxReductionPartII and VerticalFluxReductionPartIII have filed texts only; their use of the extraction theorem was read there.
- The two-colour urn Check of the addition (weights 1 and 2, n ≤ 4) was not recomputed case by case; it is an instance of the statement for the exchangeable draws of §1.2 of that roadmap.
- The incidence estimate of 2.4(c) was compared with HyperfiniteLengthCategoriesPartVI §4.16(d) for its form (one estimate for lo, one for hi, error err·dim A each); the bookkeeping that turns the two into the stated inequality with ht·res(height) was not rederived and rests on `mix_error` of Launch/Anchor.lean, which was located and not read line by line.
- Nothing was elaborated in this pass (it is read-only); the elaborated types recorded for the two declarations were compared with the README, and the package's report says the addition elaborates when composed onto the supplier's file.

## Source issues

- none

## For the human reviewers

- Scope: headline 2.5(f) (README line 205) generalises OAI26lib Launch/Step.lean `Notch.pay` from c = chop, S = skips to every monotone 1-Lipschitz c and integer S ≥ 1; the README cites no refereed source for it.
- Order of admission: ExtractionOfGaussianFlagsPartV, cited on 52 needs-line items, has only a filed text and triage on the board and no merge-order line; whether this package may precede it is the intake's decision.
- Licence: `sources.toml` records openai/math at commit 25d68c0 as Apache-2.0 and both texts as machine-written and unrefereed; the licence file itself was not read in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ca55bcbb25eab8fac3bd292767cf39f770974168", "job": "RT-ExtractionOfGaussianFlagsPartVI~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
