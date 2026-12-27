# Review of ExtractionOfGaussianFlagsPartVI (pull request #9390 at c12214a)
**Verdict:** needs changes

**Summary.** Possibly out of scope: headline 2.5(f), for every S ≥ 1 and every monotone 1-Lipschitz c, is wider than the collection's lemma and has no refereed source. Changes are needed for one finding: the README still cites PolyaUrnsAndExchangeableSequences §1.6 in four places and says that roadmap states the general prediction identity, but this head removed that section, so the identity filed with this roadmap is now stated nowhere. Both small corrections of the previous review are repaired, and the mathematics I recomputed holds (the Checks, the sampled routes, the Lean headline). There is one small correction and one format note, neither blocking. The dependence on ExtractionOfGaussianFlagsPartV, which has no roadmap text, stays on the board's record as deferred and is for a person to sequence.

## R01 (P2) — The README cites PolyaUrnsAndExchangeableSequences §1.6 and says that roadmap states the general prediction identity, but no such section exists, and the identity filed with this roadmap is stated nowhere

A reader who follows the Classification of 4.12 to the "general prediction identity for finitely exchangeable families" finds nothing: Layer 1 of PolyaUrnsAndExchangeableSequences ends at 1.5, on main and at this head, whose commit before last took the section out of that folder again (the folder is now identical to main). Four passages still point to it. The Summary, line 11: "PolyaUrnsAndExchangeableSequences states the general prediction identity for finitely exchangeable families". The Classification of 4.12, line 416: "the proof of the general prediction identity for finitely exchangeable families, PolyaUrnsAndExchangeableSequences §1.6". Scope and ownership, line 552: "is PolyaUrnsAndExchangeableSequences §1.6, at the end of that roadmap's Layer 1, written for this roadmap". And the whole block `### From TauCetiRoadmap.PolyaUrnsAndExchangeableSequences` of the supplier contracts, line 637. Each asserts something that is false at this head. I also searched the roadmaps on main, the completed Exchangeability roadmap and the open roadmap pull requests for the identity (conditioning on the events invariant under the permutations of the coordinates k, …, n − 1): none states it. The pinned Tau Ceti has only the case k = 0 conditioned on the sample mean (`TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean`).

It is also a departure from the filed text. The addition filed with §12 (board issue 42168) states this identity with its route, and the filed "Why it matters" says it "is proved in §12, beside the corresponding residue-ray argument". With the section gone from the urn roadmap and not written here, that filed statement is carried by no roadmap.

The smallest change keeps it in this folder, since its subject (finite exchangeability) belongs to a completed roadmap and not to the urn roadmap. Add a section of its own at the end of Layer 4, under the next free id, with the statement the contract entry at line 637 already gives, the filed route (the exchange of the coordinates k and i fixes every invariant B, so h(X_k) and h(X_i) have the same integral over every event of ℐ; the block mean is ℐ-measurable), a needs line naming `TauCeti.Probability.ExchangeableAt` and `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq`, and one sentence saying that it belongs with finite exchangeability in the completed Exchangeability roadmap. Then let lines 11, 416 and 552 cite that section, replace the PolyaUrnsAndExchangeableSequences block of the contracts by the two Tau Ceti declarations under a `### From Tau Ceti` heading, and note in the Numbering bullet of the Conventions that the new section, like 2.5(f), has no counterpart in the family's numbering. No route changes: 4.12 still only compares its ray argument with the identity.

## C01 — The list of downstream consumers includes ExtractionOfGaussianFlagsPartV, which is a supplier

Under `## Downstream consumers`, line 544 reads "ExtractionOfGaussianFlagsPartV supplies, for the second half (5.16(c)) and the theorem (5.17), the calculus of rays used in every layer above". The sentence itself says "supplies", and every needs line from 1.3 on cites that roadmap, so it uses nothing from this one. A reader of the list would count it among the roadmaps that depend on this one. The line would be right in the opening paragraph on suppliers (line 11 already says it), or under Scope and ownership, where its sections are listed.

## N01 — The comparison of 2.7 gives p. 365 for the additivity over disjoint and complementary blocks, which OAI26TSF treats on p. 366

Page 365 is where §13.2.6 begins; the paragraphs on additivity for disjoint blocks and on cuts from complementary blocks are on the next page. "OAI26TSF §13.2.6 (pp. 365–366)" would send a reader to the right page.

## Deferred findings

- D01 — stands
- D02 — stands
- D03 — resolved: this head removed §1.6 from PolyaUrnsAndExchangeableSequences, so the three names it concerned are no longer in the text.
- D04 — resolved: this head removed §1.6 from PolyaUrnsAndExchangeableSequences, so its needs paragraph no longer exists.

## Verified sound

Previous review's remarks at this head:

- R01 — not repaired: deferred (D01)
- C01 — repaired. The description now reads "The README also cites as suppliers six roadmaps that have no pull request: HyperfiniteLengthCategories and its Parts II, III, IV and VI … and ExtractionOfGaussianFlagsPartV … this pull request merges after all six."
- C02 — repaired. The route of 3.10(e) now reads "Carries is applied on the index (Bits × Tok × Tok) × Ω, which fits by 1.1(a), Bits and Tok fitting by 1.1(b) and Ω by hypothesis"; it agrees with `vertical` and `carry` of Play/Tower.lean (hypotheses `Fits I`, `Fits Ω`, boxes pathRad → maxRad, factor Q_0).
- N01 — not repaired: deferred (D02)
- N02 — not repaired: deferred (D03)
- N03 — not repaired: deferred (D04)

Adversarial pass (sampled targets, headlines, and the target R01 touches):

| statement | instances tried | values computed (this README / the other side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 entr, fits | x = 0, cap, cap + 1, −cap − 5; maps [SlackN_691000000] → Bits | entr = cap, 2cap, 2cap, 0; val = 0, cap, cap, −cap; log-size ≥ Slack_691000000/2, above every power of Slack_692000000 | holds | none |
| 1.2 seats, bucket, variance identity | ±1/(2δ); 3-cycle; I = {1}, v = 1, w = 0; v = 2δ | bucket = 0 and −1; reads e(j, 2): δ_ℤ; f·J·(launch/δ)²·δ_ℤ² = log 2 = σ(1, 0)²; 2δ_ℤ² ≤ cap | holds; = Play/Seat, Round, Target `stamp_total` | none |
| 1.3 gap, stock, invariant test | inner-product model; X = 1, Y = Z = W = 0; route of (b) and (d) | gap = abs(X − Y + Z − W)², both sides 1; gap − left side = 2(p(X+Z, Y+W) − p(X+Z, Y) − p(W, X) − p(W, Z)) ≥ 0; N^(3/4)·repeats^(−1/4) | holds; = Launch/Skew `gap_split`, Stock `Stock`, Silent `silent` | none |
| 2.4 bins, packing | a = −depth, h = tread; bound of (c) | b = −depth + 2·depth = depth; mix − dim A ≤ 2/(B·H) + ρ/(h·H) ≤ 1/(H·pearl) = share/pearl; bill at W = 0 gives energy U + energy W + 2 | holds; = Launch/Anchor `high_mix`, `low_mix`, `packed` | none |
| 2.5(f) headline (Lean) | exact rationals, 20000 random (S ≤ 7, four c); S = 2, a = 3/5; S = 4; S = 0; c = 10x | all three clauses hold; ramp₂(3/5) = 1/5, ramp₂(11/10) = 1, mean 1/50 ≤ 1/2; ramp₄(9/10) = 3/5; ramp₀ = ⌊a⌋ + 1 > a; 81 > 10 | holds; five one-tactic probes fail | none |
| 2.5(b) | against Launch/Step.lean `Notch.pay` | hypothesis K·y = K·x + 1/skips, conclusion (chop⌊Kx⌋ − chop run(Kx))² ≤ chop⌊Ky⌋ − chop⌊Kx⌋; soft gentle at pearl, slope skips·K | same | none |
| 2.6 decks | score y, y = clip + 1; c = entr(−3), entr(0) | dry·(min(K·abs(y), clip·K)² + 2clip·K·Ky) = min(abs(y), clip)² + 2clip·y; clip² + 2clip(clip + 1); side = minus; zero atom | holds; = Play/Deck `Plays`, Linear `line_eq`, `line_zero`, `line_add` | none |
| 2.7 first statistics | peel at abs(x) ≤ abs(b)/2 and beyond | peel² = max(abs(x) − abs(b)/2, 0)² ≤ excess at a ≤ abs(b)/2; seven clauses = Play/First `First` (add, zero, low, high, short, tail, warm_tail) | holds | none |
| 3.8 samplings | counts; identity action | (2·abs(P))ⁿ = abs(P)^w·2^b·abs(S); n = w = b gives abs(S) = 1; = Launch/Spool `Display.roll`, Project `sample` (every Col twice) | holds | none |
| 3.9 variance band | thr(0), thr(δ_ℤ); bins; (a) per score | divisor·thr(0) ∈ (1/Q_2000 − divisor, 1/Q_2000] ≥ 1/Q_2001; thr(δ_ℤ) within [catchMax, 3catchMax]; δ_ℤ/δ² = 1/δ < 1/catchMax; y² ≤ min(abs(y), clip)² + 4·peel² | holds; fields = Play/Band `Band`; `First.band` | none |
| 3.10 moves | radii; index of Carries; hypotheses of Writes | (clip·K)² + 2clip·K·rawRad ≤ atomRad; N·atomRad ≤ pathRad; 2·pathRad ≤ maxRad; products of testable types testable (abs ≤ Hⁿ); = Play/Tower `carry`, Build `write`, Screen `screen` | holds | none |
| 3.11 late families | f = 1/J | launch = √(log 2) ≈ 0.832555; J·launch² = J·log 2 not accuracy-moderate; = Play/Late `Late` (six fields), `First.late` | holds | none |
| 4.12 predictions | f = (0, 0, 3); prefix indicator | 3 ≤ 6 at i = 1, 3 ≤ 0 fails at i = 0; avg = res(i/N); = Play/Span `gain_step`, `tiny_span`, `prefix_avg`; Predict `first`, `second` | holds; Classification cites a missing section | R01 |
| 4.13 replacement step | t = 0; y = 2clip; s = −1 | 0 = 0; peel = 3clip/2, right side t²(2/δ + 18clip²), left ≤ t²(1/δ + 7clip²); w(−1, 0) = 1/2, w(−1, 1) ≈ 0.158655; = Play/Local `local_heat`, Step `Late.step` | holds | none |
| 4.14 Gaussian law | w = v; v = 1_{i}, w = 0, a = 0; radius | max(a, 0)²; (log 2)/2 ≈ 0.34657; launch ≤ 1, maxRad/(δ·K) ≤ Q_508000000; = Play/CLT `Late.clt`, Field `Late.field`, `Box.field` | holds | none |
| 5.15 one family | v = 0 | cert(0) = 0 exactly; hypotheses = Play/Output `Deck.output` (Late, Free, Box maxRad, P V ok, Safe, Seating, Accent, Sampling) | holds | none |
| 5.16(c) second half (headline) | against Second.lean `Fields.output`; separation of the tilt | any G, H, signatures; Fields ⊢ Output; res(height)/res(b*) peak-negligible, ratio 1 at b = height; (b) = Play/Cast `finale` | holds; route through D01 | none |
| 5.17 extraction theorem (headline) | hypotheses against ExtractionOfGaussianFlags §2.8 at its open head; Main.lean | no port and equipped give Output(P), same quantifiers; `solver` = `(h.fields n).output` | holds; route through D01 | none |
| the prediction identity (contract entry, line 637) | where it is stated | PolyaUrnsAndExchangeableSequences Layer 1: 1.1–1.5 only; Tau Ceti: k = 0 given the sample mean only | unowned | R01 |

Supplier citations of the needs lines (every section is new; ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV read at their open heads, the HyperfiniteLengthCategories family in its accepted designs on the board):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.1 | HyperfiniteLengthCategories 3.6 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.1 | HyperfiniteLengthCategories 3.8 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.1 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.2 | ExtractionOfGaussianFlags §2.6 | yes | yes | open head 33b19a5 |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.5 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.6 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.13 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 1.3 | ExtractionOfGaussianFlags §2.7 | yes | yes | open head 33b19a5 |
| 1.3 | ExtractionOfGaussianFlagsPartV 1.4 | no | — | no roadmap text: filed target only (D01) |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.10 | no | — | no roadmap text: filed target only (D01) |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap text: filed target only (D01) |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.17 | no | — | no roadmap text: filed target only (D01) |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.23 | no | — | no roadmap text: filed target only (D01) |
| 2.4 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 2.4 | HyperfiniteLengthCategoriesPartVI 4.15 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 2.4 | HyperfiniteLengthCategoriesPartVI 4.16 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 2.4 | ExtractionOfGaussianFlagsPartIV §1.1 | yes | yes | open head 82f4fb3 |
| 2.4 | ExtractionOfGaussianFlagsPartV 3.21 | no | — | no roadmap text: filed target only (D01) |
| 2.4 | ExtractionOfGaussianFlagsPartV 3.22 | no | — | no roadmap text: filed target only (D01) |
| 2.5 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.12 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.15 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.16 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap text: filed target only (D01) |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.12 | no | — | no roadmap text: filed target only (D01) |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.13 | no | — | no roadmap text: filed target only (D01) |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.14 | no | — | no roadmap text: filed target only (D01) |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.21 | no | — | no roadmap text: filed target only (D01) |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.22 | no | — | no roadmap text: filed target only (D01) |
| 2.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap text: filed target only (D01) |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.13 | no | — | no roadmap text: filed target only (D01) |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.14 | no | — | no roadmap text: filed target only (D01) |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.16 | no | — | no roadmap text: filed target only (D01) |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.17 | no | — | no roadmap text: filed target only (D01) |
| 2.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 2.7 | ExtractionOfGaussianFlagsPartV 1.4 | no | — | no roadmap text: filed target only (D01) |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap text: filed target only (D01) |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.13 | no | — | no roadmap text: filed target only (D01) |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.17 | no | — | no roadmap text: filed target only (D01) |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.22 | no | — | no roadmap text: filed target only (D01) |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.23 | no | — | no roadmap text: filed target only (D01) |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 3.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 3.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 3.8 | ExtractionOfGaussianFlags §2.6 | yes | yes | open head 33b19a5 |
| 3.8 | ExtractionOfGaussianFlagsPartV 1.4 | no | — | no roadmap text: filed target only (D01) |
| 3.8 | ExtractionOfGaussianFlagsPartV 2.5 | no | — | no roadmap text: filed target only (D01) |
| 3.8 | ExtractionOfGaussianFlagsPartV 3.22 | no | — | no roadmap text: filed target only (D01) |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 3.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap text: filed target only (D01) |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.13 | no | — | no roadmap text: filed target only (D01) |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.14 | no | — | no roadmap text: filed target only (D01) |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.21 | no | — | no roadmap text: filed target only (D01) |
| 3.10 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 3.10 | ExtractionOfGaussianFlags §2.4 | yes | yes | open head 33b19a5 |
| 3.10 | ExtractionOfGaussianFlags §2.5 | yes | yes | open head 33b19a5 |
| 3.10 | ExtractionOfGaussianFlags §2.7 | yes | yes | open head 33b19a5 |
| 3.10 | ExtractionOfGaussianFlagsPartV 2.5 | no | — | no roadmap text: filed target only (D01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 2.9 | no | — | no roadmap text: filed target only (D01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.16 | no | — | no roadmap text: filed target only (D01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.17 | no | — | no roadmap text: filed target only (D01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.18 | no | — | no roadmap text: filed target only (D01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.19 | no | — | no roadmap text: filed target only (D01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.20 | no | — | no roadmap text: filed target only (D01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.21 | no | — | no roadmap text: filed target only (D01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.22 | no | — | no roadmap text: filed target only (D01) |
| 4.12 | HyperfiniteLengthCategoriesPartII 3.8 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 4.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 4.12 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 4.12 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap text: filed target only (D01) |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.13 | no | — | no roadmap text: filed target only (D01) |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.14 | no | — | no roadmap text: filed target only (D01) |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.17 | no | — | no roadmap text: filed target only (D01) |
| 4.13 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 4.13 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 4.13 | ExtractionOfGaussianFlags §1.2 | yes | yes | open head 33b19a5 |
| 4.13 | ExtractionOfGaussianFlagsPartV 3.14 | no | — | no roadmap text: filed target only (D01) |
| 4.13 | ExtractionOfGaussianFlagsPartV 4.24 | no | — | no roadmap text: filed target only (D01) |
| 4.14 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 4.14 | ExtractionOfGaussianFlags §1.2 | yes | yes | open head 33b19a5 |
| 4.14 | ExtractionOfGaussianFlags §2.6 | yes | yes | open head 33b19a5 |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap text: filed target only (D01) |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.14 | no | — | no roadmap text: filed target only (D01) |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.17 | no | — | no roadmap text: filed target only (D01) |
| 5.15 | ExtractionOfGaussianFlags §2.6 | yes | yes | open head 33b19a5 |
| 5.16 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the merge order; unsigned (D02) |
| 5.16 | ExtractionOfGaussianFlags §2.6 | yes | yes | open head 33b19a5 |
| 5.16 | ExtractionOfGaussianFlags §2.7 | yes | yes | open head 33b19a5 |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.18 | no | — | no roadmap text: filed target only (D01) |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.19 | no | — | no roadmap text: filed target only (D01) |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.22 | no | — | no roadmap text: filed target only (D01) |
| 5.17 | ExtractionOfGaussianFlags §2.5 | yes | yes | open head 33b19a5 |
| 5.17 | ExtractionOfGaussianFlags §2.6 | yes | yes | open head 33b19a5 |
| 5.17 | ExtractionOfGaussianFlags §2.8 | yes | yes | open head 33b19a5 |
| 5.17 | ExtractionOfGaussianFlagsPartIV §6.20 | yes | yes | open head 82f4fb3 |
| 4.12 (classification), Summary, Scope, contracts | PolyaUrnsAndExchangeableSequences §1.6 | no | — | Layer 1 ends at 1.5 on main and at this head (R01) |

Downstream use: the extraction theorem 5.17, 7 clauses: scales G, H → HyperfiniteLengthCategoriesPartII §1.2; length categories with any signatures → HyperfiniteLengthCategoriesPartIII §2.4; object O → HyperfiniteLengthCategoriesPartIII §3.9; recipient → ExtractionOfGaussianFlags §2.5(a); no port → §2.5(c); equipped → §2.5(b); Output(P) → §2.6(b); proof → ExtractionOfGaussianFlagsPartIV §6.20 and 5.16(c).
Downstream use: the second half 5.16(c), 3 clauses: Fields(O, P) → ExtractionOfGaussianFlags §2.7(f) with (b), (c), (e); Output(P) → §2.6(b); the route's calculus of rays → ExtractionOfGaussianFlagsPartV, no roadmap text (D01).
Downstream use: rounding averaged over shifted grids 2.5(f), 5 clauses: S with 1 ≤ S → binder `hS`; c monotone → Mathlib `Monotone`; 1-Lipschitz for x ≤ y → binder `hlip`; floor → Mathlib `Int.floor`; ramp_S → `ramp` (real body); written in `Suggested.lean`, statable and stated.

- Source locators: the 17 locator blocks name 425 declarations in 56 files of OAI26lib at 25d68c0; a script found every one in its file, and no file has a sorry or an axiom. I read the statements behind all 15 sampled sections and 5.15 and 5.17 (listed in the table). OAI26TSF: all 10 page locators agree with the printed pages (§13 p. 348, Theorem 13.5 p. 350, §13.2 pp. 352–382, §§13.2.2, 13.2.6, 13.2.7, 13.2.8, 13.2.9 on pp. 354, 365, 371, 375, 379, Definition 13.14 p. 367). Cha06 Theorem 1.1 supports the Classification of 4.13.
- Library declarations opened at the pins: Mathlib `Equiv.Perm.viaEmbedding`, `viaEmbedding_apply`, `viaEmbedding_apply_of_notMem` (GroupTheory/Perm/ViaEmbedding.lean); Tau Ceti `TauCeti.Probability.ExchangeableAt` (Probability/Exchangeability/Basic.lean), `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq` (MeasureTheory/Function/ConditionalExpectation.lean), `isRelativeCondExp_sampleMean` (MeasureTheory/Function/ConditionalExpectation/IdentDistrib.lean). Neither library has a statement matching `ramp` or `mean_sq_floor_sub_ramp_le`.
- Cross-roadmap citations: of the 112 needs citations, 60 resolve and state what is used (ExtractionOfGaussianFlags 15, ExtractionOfGaussianFlagsPartIV 2, the HyperfiniteLengthCategories family 43); 52 name ExtractionOfGaussianFlagsPartV (D01). RandomMatrices §2.5 and the section "Beyond this roadmap" of FloatingPointArithmetic on main say what the comparisons say. PolyaUrnsAndExchangeableSequences §1.6 does not resolve (R01).
- Automatic checks: the worker's checks all passed. My runs: the dependency check printed "depcheck: 168 roadmaps, 951 edges, 0 problem(s)", with no UPWARD or CYCLE line (it does not see ExtractionOfGaussianFlagsPartV, which has no line in the merge order); the section check printed "sections: 0 finding(s)" with ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV read at their open heads.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning. Both elaborated types carry every binder of 2.5(f) (`ramp : ℕ → ℝ → ℝ`; the theorem has `1 ≤ S`, `Monotone c`, the Lipschitz hypothesis and `a`). One-tactic probe with `simp`, `rfl`, `positivity`, `nlinarith`, `exact?`: none closes the theorem, so it is no padding. No `set_option`, no sorry'd data.
- Pull request text: title and description read against the head; they describe an added roadmap of three files and no change outside the folder, which is what the diff shows. The description does not mention the PolyaUrnsAndExchangeableSequences citation that R01 is about.
- Filed text: 17 sections compared; departures: R01 (the prediction identity filed with §12). §10(a) and §13 are carried as corrected by findings F07 and F03 of the first design round. The citations of ExtractionOfGaussianFlagsPartV are carried as filed (D01).
- Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartIII, ExtractionOfGaussianFlagsPartIV and SamplingFromExpandingNetsPartII (open; no roadmap on main is close); the extraction theorem is stated by ExtractionOfGaussianFlags (§2.8) and proved here (5.17), each citing the other for its part; nothing else shared.

Source independence: 27 passages compared with 3 sources (the statements of 17 sections against the Lean declarations of OAI26lib, 8 comparison sentences against OAI26TSF §§13.2.2–13.2.9 and Definition 13.14, the Classification of 4.13 against Cha06 Theorem 1.1, the docstring of `mean_sq_floor_sub_ramp_le` against Launch/Step.lean), and a search of the whole README and Lean file for runs of seven words: four runs of exactly seven words with OAI26TSF pp. 348–382, each in a comparison sentence that describes the manuscript (for example at Definition 13.14), none with Cha06, formulas only with the Lean files; largest share OAI26lib, 17 of 34 locators; contents compared with the folders Play/ and Launch/ of OAI26lib and with OAI26TSF §§13.2.1–13.2.9: independent, since each layer draws on both folders and meets the manuscript's subsections out of order, the layer order being forced by the needs lines 2.4 → 1.3, 3.9 → 2.7, 4.12 → 3.11 and 5.15 → 4.14.

Research link: 5.17 is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), one input of that collection's route to finiteness of Tate–Shafarevich groups and to zeros and ranks of elliptic L-functions (README Summary; OAI26TSF §13, read); 4.13 is a Lindeberg replacement with conditional moments as in Chatterjee (2006), Theorem 1.1 (read).

Scope: POSSIBLY OUT OF SCOPE — Field: mathematics. Headlines 5.16(c) and 5.17 and the central notions are carried by github.com/openai/math at 25d68c0 (Second.lean, Main.lean, Play/, Launch/; unrefereed, read), which the maintainers' decision 1 covers. Headline 2.5(f), for every S ≥ 1 and every monotone 1-Lipschitz c over ℝ, is wider than Launch/Step.lean (Notch.pay: c = chop, S = skips); neither development states it and no refereed source does. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its header, concerns replacement only. No cited author matches the pull request's author. A maintainer has ruled this pull request in scope.

## Not verifiable

- ExtractionOfGaussianFlagsPartV §§1.4, 2.5, 2.9, 3.10–3.14, 3.16–3.23 and 4.24 (52 citations): no roadmap text exists, on main, in an open pull request or as a design on the board (D01).
- The HyperfiniteLengthCategories family (43 citations) was read in accepted designs on the board, since none has a folder in the content repository; its sections may change before they arrive there.

## Source issues

- none

## For the human reviewers

- Scope: headline 2.5(f) (`Suggested.lean`), for every S ≥ 1 and monotone 1-Lipschitz c, generalises the collection's Launch/Step.lean `Notch.pay` (c = chop, S = skips); no refereed source states it. Decision 1 covers the other headlines.
- Sequencing (D01, D02): six suppliers have no pull request: HyperfiniteLengthCategories and its Parts II, III, IV and VI (accepted board designs, in the merge order) and ExtractionOfGaussianFlagsPartV (filed target only, no merge-order line).
