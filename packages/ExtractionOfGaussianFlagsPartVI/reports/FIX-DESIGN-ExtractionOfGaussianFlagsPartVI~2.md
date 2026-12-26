# FIX-DESIGN-ExtractionOfGaussianFlagsPartVI~2

Repair of the design (`packages/ExtractionOfGaussianFlagsPartVI/design/README.md`, `design/plan.json`) after `REV-DESIGN-ExtractionOfGaussianFlagsPartVI` (eight findings F01–F08, no small corrections, no format notes). `sources.toml` is unchanged.

## F01 (P1) — not actionable in this package: ExtractionOfGaussianFlagsPartV has no design yet; its admission is its own design, review and intake, and the filed ownership keeps those sections there

ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV are now accepted designs on board main (merge-order lines 626, 630). Every cited id there states what is used (table below), including §§2.5(b)–(c) and Part IV §6.20 for 5.17. Part V's triage (C1) binds the cited ids. Edit: temperatures, spin, 1_s^c now attributed to ExtractionOfGaussianFlags' Conventions.

## F02 (P2) — applied

1.2(c): "valid weights for temperatures v, w with accuracy-moderate coordinates" → "valid weights for all temperatures v, w on I", as filed §2(c) and `stamp_valid`, `stamp_change_valid` (Play/Round.lean) have it. Route: |bucket| ≤ δ_ℤ² for every argument. New Check: v = 2δ, w = −2δ valid; approximation fails at x = 2δ. plan.json 1.2 mirrors.

## F03 (P2) — applied

4.13: hot(a, s), slope(a, s) now defined for accuracy-moderate a, s, and lamp(a, s) for s > 0 (Play/Curves.lean); a sentence records that 4.13(c) and 4.14(a) take s = blur(j) ≥ 1/δ. New Check: lamp(0, −1) decreases (0.5 → 0.158655); hot(a, 0)(0) = a. plan.json 4.13 statement, hypotheses, test.

## F04 (P2) — applied

3.9 Check: "peel_clip(y) = |y| − clip/2" → "|peel_clip(y)| = |y| − clip/2" (peel_clip(−2clip) = −3clip/2). 4.13 route: "peel_clip(y) = 0" for |y| ≤ clip removed; the term 8t²·peel_clip(y)² is ≥ 0 and only enlarges the bound (peel_clip(3clip/4) = clip/4). 2.7's vanishing on |y| ≤ clip/2 kept. plan.json 3.9 test.

## F05 (P2) — applied

3.11 Check: "would make launch(f) fail to be accuracy-moderate" → the fuel condition keeps J·launch(f)² = log 2/f accuracy-moderate, as 4.14(b)'s walks need. Negative control f = 1/J: launch(f) = √(log 2) ≈ 0.832555 is moderate, J·log 2 is not. plan.json 3.11 test rewritten.

## F06 (P2) — applied

2.7 Check: "energy Y(r, plus) itself is not small" → "is not required to be small for every read set"; at r = ∅ both energies are nGoal-negligible by (zero), and 0 for the stock's family (cast(∅) = 0, ⌊k/skips⌋ = 0 for k < skips). N⁻² estimate kept. plan.json 2.7 test extended.

## F07 (P2) — applied

3.10(a): "a glass gives a wed deck with the same box and budget 1" → for r ∈ ℤˢ with 0 ≤ r and r polish-moderate, a glass at peak sends Box(r) decks to wed Box(r) decks, budget 1 (`Deck.flash`, Play/Dance.lean). Route cites ExtractionOfGaussianFlagsPartV §3.19(b); uses at pathRad (3.10(c)), rawRad (5.16(b)). New Check. plan.json 3.10.

## F08 (P2) — applied

plan.json 1.2(c): "x =ₐ bucket(x)/δ at accuracy" → "… for accuracy-moderate x", with that hypothesis listed. 1.3(a): "a menu m on I …" → "for I hyperfinite with |I| accuracy-moderate, a menu m on I …", with that hypothesis listed. README 1.2(c) and 1.3(a), filed §§2(c), 3(a), `bucket_close` and `compile` already carry both.

## The cited supplier ids, read at board main (evidence for F01)

Read from the accepted designs on the board's main branch (`packages/ExtractionOfGaussianFlags/design/README.md` and `packages/ExtractionOfGaussianFlagsPartIV/design/README.md`, each with `review.json` status accepted, 2026-12-26). ExtractionOfGaussianFlagsPartV has only `filed.md` and `target.md` (verdict part-ii); its convention C1 maps filed §n to 1.1–1.4, 2.5–2.9, 3.10–3.23 and 4.24, the ids cited here.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.13, 4.14 | ExtractionOfGaussianFlags §1.2 | yes | yes: howe = ★owe, htail = ★tail; (a) bounds, 1-Lipschitz, homogeneity; (d) tail(σ, 0)² = σ²/2 |  |
| 3.10, 5.16 | ExtractionOfGaussianFlags §2.4 | yes | yes: stacks; (b) closure under sectors, powers, products |  |
| 3.10, 5.17 | ExtractionOfGaussianFlags §2.5 | yes | yes: (a) recipient, (b) equipped, (c) no port | the input predicates of 5.17 |
| 1.2, 3.8, 4.14, 5.15–5.17 | ExtractionOfGaussianFlags §2.6 | yes | yes: σ(v, w); (a) ray certificate; (b) Output(P); (c) comparison of σ; (d) lanes testable | temperatures, spin(g, v) = v∘g⁻¹ and 1_s^c are in its Conventions (same witness 1_{1} ↦ 1_{2}); attribution corrected |
| 1.3, 2.7, 3.10, 5.16 | ExtractionOfGaussianFlags §2.7 | yes | yes: (a) LocStep and located cubes, (b) Produces, (c) Writes, (d) flag transfer, (e) Carries, (f) Fields: ledgerD ≤ G ≤ H with the three |  |
| 5.17 | ExtractionOfGaussianFlags §2.8 | yes | yes: no port and equipped give Output(P), for all scales, categories, O, P |  |
| 2.4 | ExtractionOfGaussianFlagsPartIV §1.1(b)–(c) | yes | yes: bill_g and the fat bound; loss_g ≥ 0, the 16r·bill_g/ht bound, the edge bound |  |
| 5.17 | ExtractionOfGaussianFlagsPartIV §6.20 | yes | yes: equipped and no port give Fields(O, P), same O and P | the first-half implication |
| Layers 1–5 | ExtractionOfGaussianFlagsPartV §§1.4, 2.5, 2.9, 3.10–3.23, 4.24 | no design | filed §§4, 5, 9, 10–24 state them; ids fixed by its triage C1 | the residue of F01 |

The prose distinctions (ExtractionOfGaussianFlags §§2.3, 2.9, 3.10) name sections that exist there with the subjects named. No sibling README cites this roadmap in a *Needs:* line except as its consumer (ExtractionOfGaussianFlags §2.8 and ExtractionOfGaussianFlagsPartIV §6.20 point to 5.16(c) and 5.17 in prose), so no cycle.

Placement, by the dependency check with other orders: with board main's order the candidate is placed after ExtractionOfGaussianFlagsPartIV (807 edges, 0 problems); with ExtractionOfGaussianFlagsPartV appended to it, after Part V (808 edges, 0 problems). The citations stay in the Dependencies paragraphs, signed: the three siblings are on no content branch, so a signed *Needs:* id would be UNRESOLVED.

## Checks run

- Dependency check (command of the brief, checkout order):

  ```text
  candidate: ExtractionOfGaussianFlagsPartVI is not in the merge order yet; checked as if placed after HyperfiniteLengthCategoriesPartVI (the intake inserts it when its design is accepted)
  depcheck: 155 roadmaps, 805 edges, 0 problem(s)
  ```

- Section check:

  ```text
  sections: 0 finding(s) against 388f2c8305a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- Plan validator of the worker (`design.validate_plan`): `[]`; summary "5 layers, 17 targets, 39 tests, 1 gap (1 for suppliers)" (three tests added).
- plan.json keeps its form (indent 1, no trailing newline).
- No `Suggested.lean` at the design stage: nothing to elaborate and no `#check` comparison to run.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2(c) stamp validity, all temperatures | I = {1}: (v, w) = (2δ, −2δ), (0, 0), (10δ, 0) | stamped differences 2δ_ℤ², 0, δ_ℤ²; cap = QN_503600000 ≥ 2·Q_503500000² by (C1) | holds unconditionally | restriction removed (F02) |
| 1.2(c) approximation | x = 2δ, 1, 1/(2δ) | bucket/δ = δ, 1, 0; errors δ (not tiny), 0, 1/(2δ) (tiny) | needs x accuracy-moderate | plan restored (F08) |
| 1.3(a) word length | I = [QN_510000000], empty menu; \|I\| = 1 | log(\|m\| + 1) = 0 both; hlength ≥ 4·Q_510000000 (not locTier-moderate) vs 4(tracks + 1)(2tracks + 1) ≤ Q_509999900 | needs \|I\| accuracy-moderate | plan restored (F08) |
| 2.7 Check (short) | r = ∅ for the stock's family; r = ∅ in general | horn(∅, plus) = chop⌊k/skips⌋ = 0, Y = 0: energies 0 and 0; (zero) gives nGoal-negligible | old wording false at ∅ | reworded (F06) |
| 3.9 Check (a) | y = −2c, 2c, c (c = clip) | peel = −3c/2, 3c/2, c/2; y² = 4c² ≤ c² + 9c² = 10c²; at y = c, c² ≤ c² + c² | inequality holds; signed value fixed | absolute value (F04) |
| 4.13(a) route, \|y\| ≤ clip | y = 3c/4, c/4, 0 | peel = c/4, 0, 0; Taylor ≤ t²/δ, heat ≤ t²/δ; right side t²(2/δ + c²/2), 2t²/δ, 2t²/δ | bound holds without peel vanishing | assertion removed (F04) |
| 4.13 curves | lamp(0, −1) at x = 0, 1; hot(a, 0), slope(a, 0) at 0 with a > 0 not G-moderate; hot(a, 1/δ) with a accuracy-moderate | 0.5 and 0.158655 (decreasing); value a (not moderate); htail(1/δ, x + a) ≤ 1/δ + \|x\| + \|a\| (moderate) | domains needed | domains added (F03) |
| 3.10(a) glass move | r = rawRad, pathRad, 0, Q_509100000 | (0 ≤ r, polish-moderate) = (yes, yes), (yes, yes), (yes, yes), (yes, no) | uses covered; Q_509100000 excluded | hypotheses added (F07) |
| 3.11 Check | f = 1/J; f = 1 | fJ = 1, launch² = log 2 ≈ 0.693147, launch ≈ 0.832555, J·launch² = J·log 2 (not moderate); f = 1: J·launch² = log 2 | claim concerns J·launch² | reworded (F05) |
| 5.17 composition | Part IV §6.20 output against 5.16(c) input | Fields(O, P) with the same O, P, G ≤ H; equipment gives G < H | composes with no extra premise | none |

## Ownership against open work

No new object is introduced. The planned PolyaUrnsAndExchangeableSequences §1.6 stays free on main and at its open pull request #6810 (Layer 1 still ends at §1.5 there). The overlaps file lists no pull request that changes or drops an id cited here.

## Sources

No source fetched or added; `sources.toml` unchanged; no `needs-references.toml` written. The library locators checked: Play/Round.lean (`stamp_valid`, `stamp_change_valid`, `bucket_close`), Play/Curves.lean (`hot`, `slope`, `lamp`), Play/First.lean (`peel`, `peel_square`), Play/Local.lean (`local_heat`), Play/Dance.lean (`Deck.flash`, `dance`), Play/Cast.lean (`finale`, which applies `flash` at rawRad), Play/Step.lean (curve parameters a and blur).

## Beyond the filed text

Three Checks: stamp validity without moderation (1.2), the radius of a glass move (3.10), the parameters of the curves (4.13); the 3.10(c) and 5.16(b) routes name the radius of their glass moves.

## Notes for the maintainer

- F01 is settled for ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV by their acceptance on board main; this branch's merge-order copy predates it. What remains is ExtractionOfGaussianFlagsPartV, which has no design yet; this design cannot be admitted before it.
- No name another roadmap cites changed; section ids are unchanged.

## Filed text

| Filed section | In the roadmap | Carried |
| --- | --- | --- |
| Owned elsewhere; notation | Conventions, The family's objects and Signs and permutations; Exact supplier contracts | reworded: temperatures, spin, 1_s^c cited to the Conventions of ExtractionOfGaussianFlags, used in its §2.6 |
| §2 | 1.2 | reworded; (c) stamp validity back to the filed unconditional form (F02); plan.json keeps the filed "for accuracy-moderate x" (F08) |
| §3 | 1.3 | reworded; plan.json keeps the filed hypothesis on \|I\| (F08) |
| §7 | 2.7 | reworded; a Check corrected (F06) |
| §9 | 3.9 | reworded; a Check corrected (F04) |
| §10 | 3.10 | corrected: F07. Filed: "a glass gives a wed deck with the same box and budget 1". Now: for r ∈ ℤˢ, 0 ≤ r, r polish-moderate, a glass at peak sends a deck with Box(r) to a wed deck with Box(r) and budget 1 |
| §11 | 3.11 | reworded; a Check corrected (F05) |
| §13 | 4.13 | corrected: F03. Filed: "hot(a, s), slope(a, s), lamp(a, s) are the curves x ↦ htail(s, x + a), howe(s, x + a), curve(s, x + a)". Now: hot, slope for accuracy-moderate a, s; lamp for s > 0. Route commentary on peel corrected (F04) |
| §16 | 5.16 | reworded; route names rawRad for its glass move |
