# FIX-DESIGN-ExtractionOfGaussianFlagsPartVI~3

Review REV-DESIGN-ExtractionOfGaussianFlagsPartVI~2 (one finding, three small corrections, two format notes). All of them were checked against the cached OAI26lib files, HyperfiniteLengthCategoriesPartII §5.14 as it stands on board main, Cha06 and the filed text, and all are applied. Edited: `packages/ExtractionOfGaussianFlagsPartVI/design/README.md` and `packages/ExtractionOfGaussianFlagsPartVI/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

1.2(d): "for a seating e and temperatures v, w" → "for a seat map e and temperatures v, w", as filed §2(d) and `stamp_total` (any `e : Seats I`) have it; plan 1.2 already agreed. The Check "variance identity on one index" (README and plan) now also covers the non-seating map e(j, 1) = N − J + j.

## C01 (small correction) — applied

1.1 Check (README) and plan test "non-fitting type": Cloud_691000000 → the internal maps [SlackN_691000000] → Bits, of cardinality 2^(Slack_691000000), log-size at least Slack_691000000/2, not pound-moderate by (C3), cardinality at most Cloud_691000000 < Cloud_685000000; a parenthesis says why Cloud_691000000 is the cardinality of no type.

## C02 (small correction) — applied

4.13 classification: "using only the first two conditional moments" → f thrice continuously differentiable with bounded derivatives of orders 1 to 3 in each coordinate, the dependence on the past entering only through the first two conditional moments, beside a bound on third absolute moments (Cha06, Theorem 1.1).

## C03 (small correction) — applied

Plan 5.16(b): "a Marked deck on its lab" → "a deck on its lab with Box(rawRad), the first statistics and Marked(e, m, act, d)", as README 5.16(b), filed §16(b) and the hypotheses `box`, `first`, `mark` of `finale` have it.

## N01 (format note) — applied

Supplier contract for PolyaUrnsAndExchangeableSequences: "next to which the section below goes" → "which the section below uses".

## N02 (format note) — applied

4.14, last clause of Accent: "act(sew p) and act(p), for p ∈ m, rest the probe bank" → "act(sew p) rests the probe bank for every permutation p of I; and act(p) rests the probe bank for every p ∈ m" (the fields `rotate_rest` and `menu_rest`).

## Evidence for the items above

- F01: OAI26lib Play/Target.lean, `stamp_total` (OAI26lib Target.lean line 48) takes `[HFinite I]`, `e : Seats I` and `v w : IV I`; `Seating` enters only in `Seating.walk` (line 66), which calls `stamp_total` and adds the seating facts. Filed §2(d) carries no seating. The route of 1.2(d) uses injectivity alone.
- C01: HyperfiniteLengthCategoriesPartII §5.14(d) on board main: Slack_i = 2^(Slackbits_i), Cloud_i = exp(Slack_i), and Slack_i > Slack_j with 1 ≺_(Slack_j) Slack_i for i < j. `Fits.cloud` (Play/Fits.lean line 49) uses Cloud_685000000 only as an upper bound.
- C02: Cha06 lines 56–67 (Theorem 1.1): Y with independent components; A_i, B_i the first and second conditional-moment discrepancies; M₃ a bound on E|X_i|³ + E|Y_i|³; f thrice continuously differentiable with |∂ʳ_i f| ≤ L_r, r = 1, 2, 3.
- C03: OAI26lib Play/Cast.lean lines 130–135 (`finale`: `box : d.Box rawRad`, `first : d.First`, `mark : Marked k m act d`).
- N02: OAI26lib Play/Accent.lean lines 104–105 (`rotate_rest (p : HPerm I) : d.Rest (act (sew p))`, `menu_rest (p) (in_menu : p ∈ menu) : d.Rest (act p)`).

## Repairing the pattern

- **Seating where the library takes any seat map.** In 4.14, cert, shelf and Accent are defined for "a seating e of I", and so are (c)–(e). The library's `field`, `shelf`, `Accent`, `Late.indicator_field` and `Box.field` take any `e : Seats I`. Only `Late.field`, which is 4.14(b), asks for `Seating e`. Filed §14, however, opens "For a seating e and a fuel f". That narrowing is filed and is not false, so it is kept: a repair departs from a filed statement only to correct a falsehood. 5.15 and 5.16 use seatings as filed §§15–16 and `finale` do. 1.2(b) "For a seating, J·|I| ≤ N, …" is correct as it stands.
- **Cloud as a cardinality.** This occurred in the README Check of 1.1 and in the plan's test of 1.1, and both are fixed. Elsewhere Cloud_685000000 is used only as an upper bound (1.1(a) and its route, (C4)), which is correct.
- **Cha06.** Cited only at 4.13 and in the References. The References entry is unchanged.
- **First statistics and Box in the plan.** Plan 5.16(a) already lists the first statistics and Box(rawRad). Plan 1.2 and 1.3 were repaired in the earlier round.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2(d) at a seat map | I = {1}, v = 1, w = 0, with e(j, 1) = j (a seating) and e(j, 1) = N − J + j (not a seating: e(0, 1) = N − J ≥ J as N = QN_506000000 ≥ 2·QN_505000000 by (C1)) | both: f·J·(launch/δ)²·δ_ℤ² = f·J·launch² = log 2; σ(1, 0)² = log 2 | equal; injectivity is all that is used | "seat map" (F01); Check extended |
| 1.2(d), two indices | I = {1, 2}, v = (1, −1), w = 0, any injective e | stamp ±δ_ℤ on 2J positions: f·2J·launch²·(δ_ℤ/δ)² = 2 log 2; σ² = log 2·(1 + 1) = 2 log 2 | equal | none |
| 1.2(d), degenerate cases | v = w; I = ∅ | 0 = 0 (zero weight; empty sum) | equal | none |
| 1.2(d), no moderation | I = {1}, v = 2δ, w = −2δ | quant difference 2δ_ℤ² at J positions: f·J·launch²·4δ_ℤ⁴/δ² = 4δ²·log 2; σ(δ_ℤ²/δ·(1, −1))² = log 2·(2δ)² = 4δ²·log 2 | equal; (d) correctly has no moderation hypothesis (like `stamp_total` on any `IV I`) | none |
| 1.1 Check, new object | [S] → Bits with S = Slack_691000000 (a hypernatural, 2^(Slackbits)) | \|A\| = 2^S; log-size S·log 2 ∈ [S/2, S]; S > Slack_692000000^(n+1) ≥ 2·Slack_692000000^n by (C3), so S/2 exceeds every standard power of Slack_692000000; 2^S = exp(S·log 2) ≤ exp S = Cloud_691000000 < Cloud_685000000, as Slack_685000000 > Slack_691000000 | does not fit, yet lies under the bound of (a): it refutes "fits iff \|A\| ≤ Cloud_685000000" | Check rewritten (C01) |
| 1.1 Check, old object | Cloud_691000000 | exp of a positive hypernatural; eⁿ is irrational for standard n ≥ 1, so by transfer it is no hypernatural | old Check's object does not exist | removed (C01) |
| 4.13 Cha06 sentence | Cha06 Theorem 1.1 | bound Σ_i (A_i·L₁ + B_i·L₂/2) + n·L₃·M₃/6; A_i, B_i: first and second conditional moments; M₃: third absolute moments; f ∈ C³ with \|∂ᵣ_i f\| ≤ L_r for r = 1, 2, 3 | the sentence now names all three inputs | reworded (C02) |
| Accent, last clause | empty menu m = ∅; p = id | ∅: the menu clause is vacuous, but act(sew p) must still rest for every p (`rotate_rest`); a reading of "act(sew p), for p ∈ m" would make it vacuous too | two clauses match the structure | split (N02) |
| plan 5.16(b) | zero deck on a packed tray | Marked and Box(rawRad) hold; (low) fails (energy 0 is price-negligible), so there are no first statistics | the added hypothesis is not redundant | added (C03) |

## Checks run

Dependency check:

```text
candidate: ExtractionOfGaussianFlagsPartVI is not in the merge order yet; checked as if placed after HyperfiniteLengthCategoriesPartVI (the intake inserts it when its design is accepted)
depcheck: 156 roadmaps, 813 edges, 0 problem(s)
```

Section check:

```text
sections: 0 finding(s) against cd39e1a767dd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There are no UPWARD or CYCLE lines. No gate failures were listed for this round. `plan.json` parses as JSON. This is a design, so there is no `Suggested.lean` and no elaboration was run.

## Sources

No source was fetched or added. The edits rest on Cha06 (cached), OAI26lib Play/Target.lean, Play/Accent.lean, Play/Cast.lean and Play/Fits.lean (cached), and HyperfiniteLengthCategoriesPartII §5.14(d) on board main.

## Beyond the filed text

- One sentence added to the 1.2 Check "variance identity on one index" (the non-seating seat map), with the matching plan test.
- The rewritten 1.1 Check.
- The reworded Cha06 classification sentence in 4.13. That sentence was already beyond the filed text: filed §13 cites no Cha06.

## Notes for the maintainer

- No Lean names or section ids changed, so no consumer is affected.
- The reviewer's two points for the human reviewers are left to a human, unchanged by this round:
  - the scope of headline 2.5(f);
  - the admission order against ExtractionOfGaussianFlagsPartV, which still has no design.

## Filed text

| Filed section | In the roadmap | Carried |
| --- | --- | --- |
| §1 | 1.1 | reworded, as before; only a Check changed (C01) |
| §2 | 1.2 | reworded; (d) now as filed, for every seat map (F01); a Check extended |
| §13 | 4.13 | corrected: F03 (the earlier round, unchanged here); only the added Cha06 sentence of the classification is reworded (C02) |
| §14 | 4.14 | reworded; the last clause of Accent split into two clauses with the filed content (N02); "for a seating e" kept as filed |
| §16 | 5.16 | reworded; README unchanged; plan.json (b) now carries the filed "with Box(rawRad), the first statistics and Marked(e, m, act)" (C03) |
