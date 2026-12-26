# Review of ExtractionOfGaussianFlagsPartVI (pull request #9390 at fe954ad)
**Verdict:** needs changes

**Summary.** Possibly out of scope: headline 2.5(f), for every S ≥ 1 and every monotone 1-Lipschitz c, is wider than the collection's lemma and has no refereed source. One blocking finding: the needs lines of all five layers cite 52 sections of ExtractionOfGaussianFlagsPartV, a roadmap that exists nowhere (no design, no README, no place in the merge order), so the routes rest on prerequisites nobody owns; it re-raises a finding an earlier repair set aside, and its resolution (designing and placing Part V first) is a decision for a person. The mathematics I recomputed holds: the Checks, the routes of the sampled sections, the Lean headline and the supplier addition to PolyaUrnsAndExchangeableSequences. There are two small corrections (the description calls the unlisted suppliers consumers; the carry route of 3.10(e) drops the samples from the index) and three format notes, none blocking.

## R01 (P1) — Every layer from 1.3 on rests on ExtractionOfGaussianFlagsPartV, which exists nowhere: 52 needs citations name sections that no roadmap defines

Re-raised: the P1 finding of the second pass of the first red-team round, which the repair after that round marked not actionable in this package (that Part V has no design and no place in the merge order).

Anyone implementing a section from 1.3 to 5.16 is sent to ExtractionOfGaussianFlagsPartV for the calculus of rays (ensembles, nearness, calibrated systems, waves, rooms and pullbacks, cables, glasses, ladders, trays, projectors, keyed families), for the scripts theorem, tilts and codecs, and for the Taylor and heat estimates of 4.13(a). There is no statement there to work against. The Conventions cite these ids "by the numbering that its own specification fixes", and no README fixes that numbering. The direction of supply is not enforced either, because the dependency check ignores a roadmap that has no line in the merge order.

How I know: ExtractionOfGaussianFlagsPartV is not on main and has no open pull request. It has no line in the merge order, where ExtractionOfGaussianFlagsPartIV is followed directly by this roadmap. On the board it has only its filed target and the triage of that target: no design and no README. The filed target's §§1–24 are the numbering cited here, and the triage names Part VI as its only consumer. The needs lines carry 112 section citations of other roadmaps, and 52 of them are citations of Part V. They appear in 1.3, 2.4–2.7, 3.8–3.10, 4.12–4.14 and 5.16, for example 1.3 → §§1.4, 3.10, 3.11, 3.17, 3.23 and 4.13 → §§3.14, 4.24. 3.11, 5.15 and 5.17 reach Part V through these sections.

The earlier repair set this aside because the package could neither design Part V nor place it, and because stating these sections here "would plan it a second time". The first half of that reason is true, and it is why a person has to decide this. It does not make the citations valid in a pull request, though. This roadmap may consume only roadmaps on main, roadmaps earlier in the merge order, or roadmaps added by an open pull request, and Part V is none of these. The second half fails: no design or README plans these sections a first time, and a filed target is only a request.

Smallest change: none is possible inside this folder. Either ExtractionOfGaussianFlagsPartV is designed and placed before this roadmap in the merge order, with the ids and clause letters cited here, or the maintainers decide otherwise and the cited statements move into this roadmap as sections of its own. The sentence of the classification of 4.13 that Part V "plans" an addition to RandomMatrices rests on the same gap.

## C01 — The description says that every roadmap the README names, apart from those on main and those in the merge-order paragraph, is a consumer, but six of them are suppliers

The Dependencies paragraph of the description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The needs lines of every layer cite HyperfiniteLengthCategories and its Parts II, III, IV and VI, and from 1.3 on ExtractionOfGaussianFlagsPartV as well. None of these six is on main or in the merge-order paragraph. A maintainer reading the description would conclude that this pull request can merge right after ExtractionOfGaussianFlagsPartIV. Text that would be right: "The README also cites as suppliers HyperfiniteLengthCategories and its Parts II, III, IV and VI (designs on the board, earlier in the merge order, with no pull request yet) and ExtractionOfGaussianFlagsPartV (no roadmap yet); this pull request merges after them."

## C02 — The route of 3.10(e) applies Carries on the index Bits × Tok × Tok, but the tokens are rays, so the family carried is indexed by (Bits × Tok × Tok) × Ω

Carries (ExtractionOfGaussianFlags §2.7(e)) transports a family of flags of a stack W, and a token of a deck on room(Ω, V) is a ray, one flag for each sample. The collection's proof (Play/Tower.lean, `vertical`, used by `carry`) applies Carries to the product of the index with Ω, and uses that the product fits. This is the reason 3.10(e) assumes that Ω fits. As written, an implementer would apply Carries to a family it cannot take. Repair, in the route of 3.10(e) (line 350): "Carries on the index (Bits × Tok × Tok) × Ω, which fits by 1.1(a) since Ω fits, with the flags tok t(ω) and tok t(ω) + tok u(ω)".

## N01 — The citations of the HyperfiniteLengthCategories family and of ExtractionOfGaussianFlagsPartV carry no section sign (`HyperfiniteLengthCategoriesPartII 5.14`), as the "Citation form" bullet of the Conventions prescribes

The content repository's reader takes these ids as sections of the named roadmaps (I checked all 112 needs citations), so no edge is lost. The section check, however, reads only signed citations, so its pass says nothing about these. Sign them (`HyperfiniteLengthCategoriesPartII §5.14`) once those roadmaps have folders.

## N02 — In the added PolyaUrnsAndExchangeableSequences §1.6, three Tau Ceti declarations are named without their namespaces

`ExchangeableAt` is `TauCeti.Probability.ExchangeableAt`, `condExp_comp_ae_eq_of_pair_law_eq` is `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq`, and the `ExchangeableFamily.isRelativeCondExp_sampleMean` of the last Check is in `TauCeti.Probability`.

## N03 — The needs paragraph of the added §1.6 ends with a remark ("No separate source: derived from the exchangeability of the draws."), which the tools read as a need

Moving that sentence out of the paragraph would fix it, for example onto a line of its own after the route.

## Verified sound

Adversarial pass (one row per sampled target, per headline and for the addition; R01 touches every row from 1.3 on, through its route):

| statement | instances tried | values computed (this README / the other side) | result |
| --- | --- | --- | --- |
| 1.1 fits, entr | x = 0, cap + 1, −cap − 5; maps [SlackN_691000000] → Bits | entr = cap, 2cap, 0; val(entr(cap+1)) = cap; log-size ≥ Slack_691000000/2 ≫ Slack_692000000ⁿ: no fit; size < Cloud_685000000 | holds |
| 1.2 seats, bucket | 3-cycle on {1, 2, 3}; ±1/(2δ); I = {1}, v = 2δ | bankSpin(p) reads e(j,2): δ_ℤ, matching e(j,1); p⁻¹ reads e(j,3): 0; bucket = 0, −1; difference 2δ_ℤ² ≤ cap | holds |
| 1.3 gap, stock, invariant test | bilinear ℝ; X = 1, Y = Z = W = 0; rectangles | gap = abs(X−Y+Z−W)² (terms match); both sides 1; (a, full, ā, ∅) is a rectangle; (S, ink full, Dot∖S, ∅) fails at block 1 | holds |
| 2.4 bins, packing | a = −depth, h = tread | b = depth; share = 1/res(height); last bound is ExtractionOfGaussianFlagsPartIV §1.1(c) at W = 0, quadGap = gap; abs(x) ≤ x²+1 | holds |
| 2.5(f) headline (Lean) | S = 2, a = 3/5, c = id; S = 4; S = 1; S = 0; c = 10x | ramp₂(3/5) = 1/5, ramp₂(11/10) = 1, mean 1/50 ≤ 1/2; ramp₄(9/10) = 3/5 (Lean-checked); ramp₀(a) > a; 81 > 10 | holds; one-tactic probe fails |
| 2.6 decks | c = entr(−3), entr(0); y = clip + 1 | side(plus) = minus, atom pairs as −3·X; zero atom; Wind score clip² + 2clip(clip + 1), square clipped and linear term not | holds |
| 2.7 first statistics | peel at abs(x) ≤ abs(b)/2; (tails) at i = 503500000, 500000000 | peel = 0; Q_503500002 ≤ clip/2, Q_500000002 ≤ warm/2; ≺_dGoal, ≺_wGoal; horn(∅, plus) = 0 since ⌊k/skips⌋ = 0 for k < skips | holds |
| 3.8 samplings | counts; n = w = b; act = relay | (2·abs(P))ⁿ = abs(P)^w·2^b·abs(P)^(n−w)·2^(n−b); abs(S) = 1; roll = id keeps averages | holds |
| 3.9 variance band | thr(0), thr(δ_ℤ); bins | divisor·thr(0) ∈ (1/Q_2000 − divisor, 1/Q_2000]; δ_ℤ bins ≤ 1/δ² total 1/δ < 1/catchMax; f ≥ 1/Q_2000 − 1/Q_2001 ≥ 1/Q_2001; fields = Play/Band.lean `Band` | holds |
| 3.10 moves | radii; glass radius Q_509100000 | (clip·K)² + 2clip·K·rawRad ≤ Q_507200000; N·atomRad ≤ Q_507300000; 2·pathRad ≤ Q_507400000; Q_509100000 not polish-moderate; carry index (Bit × Tok × Tok) × Ω in Play/Tower.lean | holds; C02 |
| 3.11 late families | f = 1/J | launch = √(log 2) ≈ 0.832555, moderate; J·launch² = J·log 2 not accuracy-moderate; Late fields = Play/Late.lean (plays, melt, mild, tail, mean, vane) | holds |
| 4.12 predictions | f = (0, 0, 3), n = 2, 1, 0; prefix indicator | 3 ≤ 6 at i=1, 3 ≤ 0 fails at i=0; avg = res(i/N), jGoal-negligible; = Play/Span.lean gain_step, tiny_span, prefix_avg | holds |
| 4.13 replacement step | t = 0; y = 2clip; s = −1, s = 0 | both sides 0; left ≤ t²(1/δ+7clip²) ≤ right t²(2/δ+18clip²); w(−1,0) = 1/2, w(−1,1) ≈ 0.158655, decreasing | holds |
| 4.14 Gaussian law | v = w; v = 1_{i}, w = 0, a = 0; radius | max(a, 0)²; htail(√(log 2), 0)² = (log 2)/2 ≈ 0.34657 (ExtractionOfGaussianFlags §1.2(d)); zero family fails; maxRad/(δK) ≤ Q_508000000 | holds |
| 5.15 one family | v = 0 | cert(0) = 0 exactly; hypotheses = Play/Output.lean `Deck.output` (Late, Free, Box maxRad, P V ok, Safe, Seating, Accent, Sampling) | holds |
| 5.16(c) second half (headline) | separation of the tilt | = Second.lean `Fields.output` for any G, H and signatures; res(height)/res(b*) ≺_peak 1; ratio 1 at b = height | holds; route R01 |
| 5.17 extraction theorem (headline) | hypotheses against ExtractionOfGaussianFlags §2.8 | no port and equipped give Output(P); Main.lean `solver` applies `Fields.output` to `Equipped.fields`; first half = ExtractionOfGaussianFlagsPartIV §6.20 | holds; route R01 |
| PolyaUrnsAndExchangeableSequences §1.6 (addition) | two fair signs; constant (1, 0); k = n − 1 | {X0 ≠ X1}: 0 = 0; {X0 = X1 = 1}: 1/4 = 1/4; constant (1,0): 1 ≠ 1/2; k = n−1: ℐ = σ(X) | holds |

Supplier citations of the needs lines (all sections are new; the HyperfiniteLengthCategories family was read in its accepted designs on the board, ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV at their open heads):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | ExtractionOfGaussianFlags §2.6 | yes | yes | open head 33b19a5 |
| 1.3 | ExtractionOfGaussianFlags §2.7 | yes | yes | open head 33b19a5 |
| 2.4 | ExtractionOfGaussianFlagsPartIV §1.1 | yes | yes | open head 82f4fb3 |
| 3.8 | ExtractionOfGaussianFlags §2.6 | yes | yes | open head 33b19a5 |
| 3.10 | ExtractionOfGaussianFlags §2.4 | yes | yes | open head 33b19a5 |
| 3.10 | ExtractionOfGaussianFlags §2.5 | yes | yes | open head 33b19a5 |
| 3.10 | ExtractionOfGaussianFlags §2.7 | yes | yes | open head 33b19a5 |
| 4.13 | ExtractionOfGaussianFlags §1.2 | yes | yes | open head 33b19a5 |
| 4.14 | ExtractionOfGaussianFlags §1.2 | yes | yes | open head 33b19a5 |
| 4.14 | ExtractionOfGaussianFlags §2.6 | yes | yes | open head 33b19a5 |
| 5.15 | ExtractionOfGaussianFlags §2.6 | yes | yes | open head 33b19a5 |
| 5.16 | ExtractionOfGaussianFlags §2.6 | yes | yes | open head 33b19a5 |
| 5.16 | ExtractionOfGaussianFlags §2.7 | yes | yes | open head 33b19a5 |
| 5.17 | ExtractionOfGaussianFlags §2.5 | yes | yes | open head 33b19a5 |
| 5.17 | ExtractionOfGaussianFlags §2.6 | yes | yes | open head 33b19a5 |
| 5.17 | ExtractionOfGaussianFlags §2.8 | yes | yes | open head 33b19a5 |
| 5.17 | ExtractionOfGaussianFlagsPartIV §6.20 | yes | yes | open head 82f4fb3 |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.1 | HyperfiniteLengthCategories 3.6 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.1 | HyperfiniteLengthCategories 3.8 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.1 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.5 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.6 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.13 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 1.3 | ExtractionOfGaussianFlagsPartV 1.4 | no | — | no roadmap: filed target only (R01) |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.10 | no | — | no roadmap: filed target only (R01) |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap: filed target only (R01) |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.17 | no | — | no roadmap: filed target only (R01) |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.23 | no | — | no roadmap: filed target only (R01) |
| 2.4 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 2.4 | HyperfiniteLengthCategoriesPartVI 4.15 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 2.4 | HyperfiniteLengthCategoriesPartVI 4.16 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 2.4 | ExtractionOfGaussianFlagsPartV 3.21 | no | — | no roadmap: filed target only (R01) |
| 2.4 | ExtractionOfGaussianFlagsPartV 3.22 | no | — | no roadmap: filed target only (R01) |
| 2.5 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.12 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.15 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.16 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap: filed target only (R01) |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.12 | no | — | no roadmap: filed target only (R01) |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.13 | no | — | no roadmap: filed target only (R01) |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.14 | no | — | no roadmap: filed target only (R01) |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.21 | no | — | no roadmap: filed target only (R01) |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.22 | no | — | no roadmap: filed target only (R01) |
| 2.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap: filed target only (R01) |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.13 | no | — | no roadmap: filed target only (R01) |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.14 | no | — | no roadmap: filed target only (R01) |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.16 | no | — | no roadmap: filed target only (R01) |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.17 | no | — | no roadmap: filed target only (R01) |
| 2.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 2.7 | ExtractionOfGaussianFlagsPartV 1.4 | no | — | no roadmap: filed target only (R01) |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap: filed target only (R01) |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.13 | no | — | no roadmap: filed target only (R01) |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.17 | no | — | no roadmap: filed target only (R01) |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.22 | no | — | no roadmap: filed target only (R01) |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.23 | no | — | no roadmap: filed target only (R01) |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 3.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 3.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 3.8 | ExtractionOfGaussianFlagsPartV 1.4 | no | — | no roadmap: filed target only (R01) |
| 3.8 | ExtractionOfGaussianFlagsPartV 2.5 | no | — | no roadmap: filed target only (R01) |
| 3.8 | ExtractionOfGaussianFlagsPartV 3.22 | no | — | no roadmap: filed target only (R01) |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 3.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap: filed target only (R01) |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.13 | no | — | no roadmap: filed target only (R01) |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.14 | no | — | no roadmap: filed target only (R01) |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.21 | no | — | no roadmap: filed target only (R01) |
| 3.10 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 2.5 | no | — | no roadmap: filed target only (R01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 2.9 | no | — | no roadmap: filed target only (R01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.16 | no | — | no roadmap: filed target only (R01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.17 | no | — | no roadmap: filed target only (R01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.18 | no | — | no roadmap: filed target only (R01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.19 | no | — | no roadmap: filed target only (R01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.20 | no | — | no roadmap: filed target only (R01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.21 | no | — | no roadmap: filed target only (R01) |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.22 | no | — | no roadmap: filed target only (R01) |
| 4.12 | HyperfiniteLengthCategoriesPartII 3.8 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 4.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 4.12 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 4.12 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap: filed target only (R01) |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.13 | no | — | no roadmap: filed target only (R01) |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.14 | no | — | no roadmap: filed target only (R01) |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.17 | no | — | no roadmap: filed target only (R01) |
| 4.13 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 4.13 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 4.13 | ExtractionOfGaussianFlagsPartV 3.14 | no | — | no roadmap: filed target only (R01) |
| 4.13 | ExtractionOfGaussianFlagsPartV 4.24 | no | — | no roadmap: filed target only (R01) |
| 4.14 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.11 | no | — | no roadmap: filed target only (R01) |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.14 | no | — | no roadmap: filed target only (R01) |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.17 | no | — | no roadmap: filed target only (R01) |
| 5.16 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | accepted design on the board, earlier in the order; cited unsigned (N01) |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.18 | no | — | no roadmap: filed target only (R01) |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.19 | no | — | no roadmap: filed target only (R01) |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.22 | no | — | no roadmap: filed target only (R01) |
| 4.12 (classification) | PolyaUrnsAndExchangeableSequences §1.6 | yes | yes | added by this pull request; compared, on no route |

Downstream use: the extraction theorem 5.17, 7 clauses: scales G, H → HyperfiniteLengthCategoriesPartII §1.2; length categories with any signatures → HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; object O → HyperfiniteLengthCategoriesPartIII §3.9; recipient → ExtractionOfGaussianFlags §2.5(a); no port → §2.5(c); equipped → §2.5(b); Output(P) → §2.6(b); its proof → ExtractionOfGaussianFlagsPartIV §6.20 and 5.16(c).
Downstream use: the second half 5.16(c), 3 clauses: Fields(O, P) → ExtractionOfGaussianFlags §2.7(f) (Produces, Writes, Carries §2.7(b), (c), (e)); Output(P) → §2.6(b); the route's calculus of rays, scripts theorem, tilts, codecs and expansions → ExtractionOfGaussianFlagsPartV, no roadmap (R01).
Downstream use: rounding averaged over shifted grids 2.5(f), 5 clauses: S ∈ ℕ with 1 ≤ S → binder `hS`; c monotone → Mathlib `Monotone`; c 1-Lipschitz on x ≤ y → binder `hlip`; floor → Mathlib `Int.floor`; ramp_S → `ramp` (real body); written in `Suggested.lean`.

- Source locators: the 17 locator blocks name 56 files of OAI26lib at 25d68c0. Every declaration named in them was found in its file, and none of the 56 files contains a sorry or an axiom. Key statements were read for all 15 sampled sections and for 5.17 (for example `silent`, `packed`, `Band`, `First.band`, `gain_step`, `tiny_span`, `prefix_avg`, `Late`, `First.late`, `Late.clt`, `Late.field`, `Deck.output`, `Fields.output`, `solver`, `Notch.pay`). OAI26TSF: 10 page locators verified, with printed page = page marker (§13 p. 348, Theorem 13.5 p. 350, §13.2 pp. 352–382, §§13.2.2, 13.2.6, 13.2.7, 13.2.8, 13.2.9 pp. 354, 365, 371, 375, 379, Definition 13.14 p. 367). Cha06 Theorem 1.1 (p. 2 of the reprint) supports the classification of 4.13.
- Library declarations opened at the pins: Mathlib `Equiv.Perm.viaEmbedding_apply` and `Equiv.Perm.viaEmbedding_apply_of_notMem` (GroupTheory/Perm/ViaEmbedding.lean), `MeasurableSpace.invariants` (MeasureTheory/MeasurableSpace/Invariants.lean), `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq` and `MeasureTheory.condExp_condExp_of_le` (MeasureTheory/Function/ConditionalExpectation/Basic.lean); Tau Ceti `TauCeti.Probability.ExchangeableAt` (Probability/Exchangeability/Basic.lean), `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq` and `TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean` (conditioning on σ(M) only, so §1.6 duplicates neither). No carrier of the hyperfinite family is at the pins (only Mathlib's `Hyperreal`).
- Cross-roadmap citations: of the 112 needs citations, 60 resolve and state what is used (ExtractionOfGaussianFlags 15, ExtractionOfGaussianFlagsPartIV 2, the HyperfiniteLengthCategories family 43). The other 52, to ExtractionOfGaussianFlagsPartV, resolve to nothing. RandomMatrices §2.5 and the "Beyond this roadmap" section of FloatingPointArithmetic on main say what the comparisons say.
- Automatic checks: the worker's gate passed every check. My own runs: dependency check "168 roadmaps, 951 edges, 0 problem(s)" (it does not see ExtractionOfGaussianFlagsPartV); section check "0 finding(s)", with the unsigned citations unread; `signs` 0 problems.
- Elaboration: `Suggested.lean` gives `sorry` only (3 s). PolyaUrnsAndExchangeableSequences `Suggested.lean` with the added theorem gives `sorry` only. `#check @ramp` is `ℕ → ℝ → ℝ`, and the elaborated type of `mean_sq_floor_sub_ramp_le` carries every hypothesis of 2.5(f), so no binder was lost. The one-tactic probe (`simp`, `positivity`, `nlinarith`, `rfl`) fails, so the theorem is no padding.
- Filed text: 17 sections compared; departures: none. §10(a) and §13 are carried as corrected by findings F07 and F03 of the first design round, and both corrections hold: the glass clause needs r ≥ 0 polish-moderate, and the curves need the parameters the 4.13 Check shows. The addition's id §1.2 → §1.6 is a slip in the section number; the Part V citations are carried as filed (R01).
- Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartIII, ExtractionOfGaussianFlagsPartIV and SamplingFromExpandingNetsPartII (open; none on main is close). The extraction theorem is stated by ExtractionOfGaussianFlags §2.8 and proved here (5.17), with each side citing the other; nothing else is shared.

Source independence: 37 passages compared with 3 sources (the 17 locator blocks against OAI26lib, 10 locators of OAI26TSF, Cha06 Theorem 1.1, and 9 further prose passages: the comparisons of 1.3, 2.4, 2.5, 2.6, 3.9, 3.10 and 5.17, the classification of 4.13, and the docstrings of `Suggested.lean`), with a search for common runs of seven words. It found four runs of seven or eight words with OAI26TSF pp. 348–382, in comparison sentences describing a construction (for example "indexed by a moderate set of outcomes", Definition 13.14), formulas only with the Lean files, and none with Cha06. Largest share OAI26lib, 17 of 34 locators. Contents compared with the folders Play/ and Launch/ of OAI26lib and with OAI26TSF §§13.2.1–13.2.9: independent, since every layer draws on both folders and meets the manuscript's subsections out of order, and the layer order is forced by the needs lines 2.4 → 1.3, 3.9 → 2.7, 4.12 → 3.11, 5.15 → 4.14.

Research link: 5.17 is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), one input of that collection's route to finiteness of Tate–Shafarevich groups and to zeros and ranks of elliptic L-functions (README Summary; OAI26TSF §13, read); 4.13 is a Lindeberg replacement with conditional moments as in Chatterjee (2006), Theorem 1.1 (read).

Scope: POSSIBLY OUT OF SCOPE — Field: mathematics. Headlines 5.16(c) and 5.17 and the central notions are carried by github.com/openai/math at 25d68c0 (XTR/Second.lean Fields.output, XTR/Main.lean solver, Play/, Launch/; unrefereed, read), which the maintainers' decision 1 covers. Headline 2.5(f), for every integer S ≥ 1 and every monotone 1-Lipschitz c over ℝ, is wider than Launch/Step.lean (Notch.pay: c = chop, S = skips); neither development carries it and no refereed source states it. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its reprint header, concerns replacement. No cited author matches the pull request's author.

## Not verifiable

- ExtractionOfGaussianFlagsPartV §§1.4, 2.5, 2.9, 3.10–3.14, 3.16–3.23 and 4.24 (52 citations): no roadmap text exists. I read only the headings of the filed target's §§1–24, which carry these subjects.
- The HyperfiniteLengthCategories family (43 citations) was read in accepted designs on the board, since none has a pull request. Its sections may change before they reach the content repository.

## Source issues

- none

## For the human reviewers

- Scope: headline 2.5(f) (`Suggested.lean`), for every S ≥ 1 and monotone 1-Lipschitz c, generalises the collection's Launch/Step.lean `Notch.pay` (c = chop, S = skips); no refereed source states it. Decision 1 covers the rest.
- Sequencing (R01): six suppliers have no pull request: HyperfiniteLengthCategories and its Parts II, III, IV and VI (accepted board designs, earlier in the merge order) and ExtractionOfGaussianFlagsPartV (filed target only, no merge-order line).
