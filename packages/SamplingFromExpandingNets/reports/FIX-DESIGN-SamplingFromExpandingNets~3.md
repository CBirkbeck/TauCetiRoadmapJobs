# FIX-DESIGN-SamplingFromExpandingNets~3: repair of the design, round 3

One review, REV-DESIGN-SamplingFromExpandingNets~2. It has three findings (F01–F03, all P2), no small
corrections and two format notes (N01, N02). I checked each one against the formal library at its
locators and against the roadmap's own definitions, and applied all five. Files edited:
`packages/SamplingFromExpandingNets/design/README.md` and
`packages/SamplingFromExpandingNets/design/plan.json`. `sources.toml` is unchanged: no source was
added or dropped. A design has no `Suggested.lean`, so there was nothing to elaborate and no
`#check` step.

## REV-DESIGN-SamplingFromExpandingNets~2/F01 (P2) — applied

Old (3.18(d)): "… h ≼ L and every W_i (i ≤ h) is testable, then net_h expands on V at d". New:
"… h ≼ L, every W_i (i ≤ h) is testable and the decks of length h(k + 1) over the dice are testable,
then net_h expands on V at d". The plan's 3.18 statement says the same.

Verification. The finding is right.
- The library's statement carries this hypothesis. In OAI26lib, SAM/Climb.lean, `expands` sits under
  the line `variable [Testable (Window U h)] [Testable (Book U J k h)]` (OAI26lib Climb.lean extraction
  line 85). `Book U J k h` is `Deck (h*(k+1)) (Dice U J k h)` (line 24). The proof of `expands` rewrites
  through `alarm`, which averages over Book (lines 88–91, 152–158).
- The route of (d) needs it too. The route bounds alarm(h), which is an average over those decks (3.18(c)).
- The statement of (d) does not mention the decks at all. So the Conventions' standing clause on
  averages does not supply the hypothesis.
- The hypothesis does not follow from the others. There are at least |W_h|ₕ^h decks, and for infinite
  h with |W_h|ₕ near a power of the horizon that is not ≼_H 1, although every W_i is testable.
- The route of (e) checks this hypothesis already ("dice are slim, and decks of length
  h(k + 1) ≼ q⁶ over them are testable"), so (e) now applies (d) exactly as written.

Pattern. I went through every statement that lists testability hypotheses: 1.2(b), 2.9, 2.15(a) and
(d), 3.17(a)–(b), 3.18(c)–(d). Only (d) has an average that is used in its route but absent from its
statement.
- 3.18(c) defines alarm as an average in the statement itself, so the Conventions ("averages are
  residue averages over testable nonempty internal types") cover it. It is unchanged.
- 3.17(b) writes its averages over decks and over the seeds of stroll_k in the statement. Smallness
  of [k] there follows from 32,000,000 ≤ res k, which forces k to be moderate.
- The trails of length k over the keys, which `expands` also assumes, are testable from k ≼ 1 and J
  testable. No change was needed for them.

## REV-DESIGN-SamplingFromExpandingNets~2/F02 (P2) — applied

Old (1.4 Check): "every laser has h ≥ 0, and the bound of 1.5(c) is nonnegative". New: "every laser
of a rig with a nonempty D has h ≥ 0, and the bound of 1.5(c) is then nonnegative when ε ≥ 0", plus a
negative control (empty D: a laser with h = −1). The 1.5 Check derives res(m)·h ≥ 0 directly.

Verification. The finding is right. In OAI26lib, SAM/Rig.lean:
- `Laser` (Rig.lean extraction lines 108–121) quantifies `reads` and `loss` over `d : D`.
- `Rig` (lines 70–95) asks nothing of D, so the empty type is allowed.
- `freq` is ★(card/card D) (line 104), which is ★(0/0) = 0 when D is empty.

The counterexample. Take D empty, X = Z = 0 with the beats 0 (the 1.3 Check), the screens constant at
⊤ = ⊥, momenta 0, the empty shift, θ the empty map, good = all and P = 1, p = 0. Then:
- every coordinate is 0 ≤ 1;
- dim X = 0 ≤ res 1;
- coverage reads 0 ≤ 0;
- (reads) and (loss) are vacuous.

So (1, 0, −1) is a laser. For a nonempty D, (loss) at a single e is a sum of two nonnegative terms, so
h ≥ 0. The bound res(m)·h + b·dim X + ε is −1 at m = 0 and ε = −1, which is why "when ε ≥ 0" is needed.

The repaired 1.5 Check. For m ≥ 1, a menu has a trial, hence a choir [m] →ᵢ ℕˢ →ᵢ plays. A choir
needs a play, so D is nonempty, and then h ≥ 0. For m = 0, res(0)·h = 0.

Pattern. "h ≥ 0" occurs only in these two Checks. In the plan, the tests of 1.4 ("loss nonnegative")
and 1.5 ("no columns") were updated to match.

## REV-DESIGN-SamplingFromExpandingNets~2/F03 (P2) — applied

Old (2.9, opening): "A trail of length n is a deck of length n over J × Bit, and trails of length n are
testable." New: "…over J × Bit; in (a), (b)(ii) and (b)(iv), which average over trails, the trails of
length n are assumed testable." The plan's hypothesis says the same.

Verification. The finding is right.
- The old sentence was false as a claim. For J = Bit and n = horizonN = H there are 4^H trails, which
  is more than H^k for every standard k, so the trails are not testable.
- In OAI26lib, SAM/Walk.lean, `[Testable (Trail n J)]` is a hypothesis of `walk_step` (Walk.lean
  extraction line 79), `Wind.compare` (line 117) and `Wind.range_gap` (line 167). These are (a), (ii)
  and (iv).
- It is not a hypothesis of `Wind.drop` (line 106) or `Wind.range_drop` (line 139), which are (i) and
  (iii). So I scoped the hypothesis to (a), (ii) and (iv), instead of the review's "(a) and (b)", to
  avoid hypotheses that (i) and (iii) do not use.
- Filed §9 has no such clause.

Pattern. I checked the other sentences that assert testability (1.1(b), 1.2(c), the Examples of
Layer 1, the route of 3.18(e)). Each one is proved where it stands, and each is true: for example, a
deck of length q over [N] has at most L⁴·q ≤ q² bits, so it is slim. 3.17(a) and 2.15(d) already state
trail testability as a hypothesis.

## REV-DESIGN-SamplingFromExpandingNets~2/N01 (format note) — applied

Old (1.6 Check *A negligible invariant subset*): "S the sum of d(F(i), F(i′))² over i, i′ ≠ 0", which
clashed with the clock size S = 2^(L·g). New: "Σ₀ the sum …", with every use in that Check renamed.

I recomputed the Check with M = 4 and values (0, 1, 0, 0). Then Σ₀ = 4D and edge = D/3 ≥ Σ₀/16 = D/4.
The variance is 3D/8 ≤ D/4 + 2D/4.

No other bare S names another object. The scores S_i of 2.15(d) carry an index and are the filed
letter, and they stay.

## REV-DESIGN-SamplingFromExpandingNets~2/N02 (format note) — applied

Old: the 1.5 *Needs* line read "HyperfiniteLengthCategoriesPartII §4.12". New: "HyperfiniteLengthCategoriesPartII §§2.7 and 4.12". The same change was made in the Dependencies paragraph of Layer 1, in the plan's 1.5 prerequisites, and in its HyperfiniteLengthCategoriesPartII supplier sections (now with "small types").

- 1.5 is where smallness is first used ("small [k]", "[m] small").
- HyperfiniteLengthCategoriesPartII §2.7(d) defines "small at G" (on the board's main, `packages/HyperfiniteLengthCategoriesPartII/design/README.md`). It is the section the filed notation paragraph names for small types (HLC-II §7(d)).

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.18(d) with the deck hypothesis | h = 0; the data of (e); J testable, k ≼ 1; |W_h|ₕ near H^(1/2) with infinite h | h = 0: one deck of length 0, W_0 a point, net_0 trivially expanding; (e): dice have (s + 2) + 25 + h₀ + h₀(2^h − 1) bits, slim, and h(k + 1) ≤ 5L·(2^25 + 1) ≼ q⁶, so the decks are testable by 1.2(c); trails over keys: at most (8·|J|ₕ)^k ≼_H 1; decks ≥ |W_h|ₕ^h, not ≼_H 1 | true; the hypothesis is independent of the others and is met in (e) | F01 |
| 3.18(c) (unchanged) | alarm at h = 0 | alarm(0) = 0 (W_0 a point: variance 0, edge 0); the average over decks is written in the statement | covered by the Conventions on averages | none |
| 1.4 Check, nonnegativity of h | D empty with X = Z = 0; D = {e}; ε = −1 | D empty: coordinates 0 ≤ 1, dim 0 ≤ res 1, coverage 0 ≤ ★(0/0) = 0, (reads) and (loss) vacuous, so (1, 0, −1) is a laser; D = {e}: h ≥ (dim X − dim σ_x(good)) + dim(…) ≥ 0; m = 0, ε = −1: bound = −1 | old claim false; repaired claim true | F02 |
| 1.5 Check, no columns | m = 0; m = 1 with D empty; m = 1 with D nonempty; ε = 0 | m = 0: res(0)·h = 0 for every h, bound = b·dim X + ε ≥ 0; m = 1, D empty: ℕˢ →ᵢ ∅ is empty, so there is no choir and no menu; m = 1, D nonempty: res(1)·h = h ≥ 0; dim ker run_0 = 0 ≤ bound | true | F02 |
| 2.9 opening clause | J = Bit, n = horizonN; n = 0; n standard with J testable | 4^H trails against H^k (fails for every standard k); 1 trail; (2|J|ₕ)^n ≼_H 1 | old claim false; the hypothesis is scoped to (a), (ii), (iv) as in Walk.lean | F03 |
| 2.9(i), (iii) without trail testability | identity seeds | edge(p, ·) averages over J only; both sides 0 | true without the hypothesis (`Wind.drop`, `Wind.range_drop`) | none |
| 2.9(a), (ii), (iv) | identity seeds; stroll_1 | both sides f(i); edge(stroll_1(p), ·) = 0 since the only stopping time is 0 | true | none |
| 1.6 Check (Σ₀) | M = 4, values (0, 1, 0, 0) | Σ₀ = 4D, edge = 4D/12 = D/3 ≥ D/4, variance = 6D/16 = 3D/8 ≤ D/4 + D/2 | true | N01 (letter only) |
| 1.5 *Needs*: HyperfiniteLengthCategoriesPartII §2.7 | its (d) at the board's main; the section check | small = internally finite with moderate |I|ₕ, and small ⇒ testable; one more line "no roadmap has that name" | cited section exists and states the notion | N02 |

## Checks

**Plan validator** (`design.validate_plan`): `[]`. Summary: "design of SamplingFromExpandingNets:
4 layers, 21 targets, 56 tests, 2 gaps (2 for suppliers)".

**Dependency check** (`gate --candidate … --only SamplingFromExpandingNets`):

    candidate: SamplingFromExpandingNets is not in the merge order yet; checked as if placed after MetricPoincareInequalities (the intake inserts it when its design is accepted)
    depcheck: 138 roadmaps, 678 edges, 0 problem(s)

There is no UPWARD or CYCLE line.

**Section check** (`gate --sections … --name SamplingFromExpandingNets`): `sections: 80 finding(s)
against fcc23ef28402`.
- All 80 lines are `UNRESOLVED: … no roadmap has that name`. By roadmap: HyperfiniteLengthCategories
  12, HyperfiniteLengthCategoriesPartII 33, HyperfiniteLengthCategoriesPartIII 22,
  HyperfiniteLengthCategoriesPartIV 9 and HyperfiniteLengthCategoriesPartVI 4.
- There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- The review counted 79 such lines. The one new line is `README.md:312:
  HyperfiniteLengthCategoriesPartII §2.7`, which N02 asked for.
- The five suppliers are designs on the board's main. They are not on the content repository's main
  and not in an open roadmap pull request, so the check, which resolves names against content main,
  cannot see them. Every cited id exists at the board's main; I opened §2.7 for this round.
- At the design stage this is the expected state, the same as in the review.

## For the maintainer

- No section id or name changed.
- SamplingFromExpandingNetsPartII (its design on the board's main) cites §18(e), the supply theorem,
  not §18(d). Its own Checks already use "h ≥ 0 for nonempty D". The repairs therefore change nothing
  it uses.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §4 | 1.4 | same statement; the design's own Check corrected (F02), with a negative control for an empty D |
| §5 | 1.5 | same statement; the design's own Check corrected (F02); *Needs:* gains HyperfiniteLengthCategoriesPartII §2.7, the section the filed notation paragraph names for small types (N02) |
| §6 | 1.6 | same; one letter renamed in the design's own Check (N01) |
| §9 | 2.9 | same; the design's added clause "trails of length n are testable" is now a hypothesis of (a), (b)(ii) and (b)(iv) (F03); filed §9 has no such clause, and its standing convention on averages already presupposed it |
| §18 | 3.18 | corrected: REV-DESIGN-SamplingFromExpandingNets~2/F01. Filed (d): "… h ≼ L and every W_i (i ≤ h) is testable, then net_h expands on V at d"; now "… h ≼ L, every W_i (i ≤ h) is testable and the decks of length h(k + 1) over the dice are testable, then …". (a)–(c) and (e) are the same |

## Beyond the filed text

- 1.4: the negative-control instance (an empty D gives a laser with h = −1).
- 1.5: the *Needs* item HyperfiniteLengthCategoriesPartII §2.7.

## Doubts about the filed text

- Filed §18(d) lacks the hypothesis that the decks of length h(k + 1) over the dice are testable. The
  library's `expands` (SAM/Climb.lean) assumes it, and the route needs it. It is corrected as F01.
