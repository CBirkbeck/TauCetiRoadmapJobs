# FIX-DESIGN-ObstructionToMixingPartIII~3

Repair of the design of ObstructionToMixingPartIII after the review REV-DESIGN-ObstructionToMixingPartIII~2 (three P2 findings; no small corrections or format notes). All three findings were verified on the sources and applied. Files changed: `packages/ObstructionToMixingPartIII/design/README.md`, `packages/ObstructionToMixingPartIII/design/plan.json` (one test statement), `packages/ObstructionToMixingPartIII/sources.toml` (one locator).

## F01 (P2) — applied

6.22, the paraphrase of OAI26TSF Theorem 12.9: "every representation by scalar and gate arrows forming legal families and satisfying its matrix identities up to errors negligible in rank" → a representation on the actual objects whose scalar and gate arrows are generating arrows, legal on every allowed internal index set, satisfying the §8.1 identities exactly except for a Fine-negligible actual-rank error in the commutative square, with the sublist masks and the gates extended by zero calibrated through Fine to the volumes.

Also added: a sentence giving the manuscript's §12.1.1 (p. 328) definitions of Fine (the scale e_9), of "through Fine", and of allowed index sets. Added "in which volumes are measured" to the mass unit, and "with the primitive objects indexed by that list" to the appeal to Theorem 12.3. The *Hypotheses* bullet, "identities up to negligible rank errors and full-rank tests", now names the square error and the calibration of masks and gates. The locator §12.1.1 (p. 328) was added to the References entry and to the OAI26TSF `locator` in `sources.toml`.

Evidence: OAI26TSF Theorem 12.9, pp. 338–339 (OAI26TSF lines 16856–16866) states exactly these four requirements, and filed §22 carries them. §12.1.1 (OAI26TSF lines 16329–16336, running head p. 328) defines Fine = e_9, "through Fine" and the index sets. Pattern search: the only other paraphrase of Theorem 12.9 is the Scope sentence ("approximate matrix identities"). That sentence is true and still stands. Lines 521 and 798 describe a different paragraph of §12.4.2 (p. 345), not the hypotheses of the theorem.

## F02 (P2) — applied

2.7, Check "Why the bare table, not a solo table with tones": "so only κ = 0 agrees with the ready table" → tones not divisible by half move the phase; the constant tone half gives table(solo(f, half), f) = −bare(f) (at half = 2, turn(2, 0, 0) = −1 against 1); tones that are multiples of 2·half give bare(f) itself (turn(4, 0, 0) = 1). So toned tables need not agree.

Evidence: 1.1(a) gives spin_half = id, twist_half = −1, spin_(2·half·a) = id and twist_(2·half·a) = 1. solo(f, κ) and solo(f, 0) have the same support (OAI26lib Geo/Solo.lean, `solo`), and bare is `(f.solo 0).table f` (Geo/Strobe.lean, `bare`). So turn(half, u, v) = −turn(0, u, v) entrywise and turn(2·half·a, u, v) = turn(0, u, v). Same pattern: the plan's test `bare_not_toned` in `design/plan.json` made the same claim ("tones /= 0 … disagrees with the star"). It now states the three cases. Layer 1's `### Examples` and the Check "Tones shift solo tables" of 1.5 make no such claim.

## F03 (P2) — applied

1.2, Check "The zero recipe": the final sentence "This is the bare table of 2.7." → it is not the bare table, which is table(solo(f, 0), f). Solo is none unless step(y) = f and the digits are col(y), row(y). Witness: the target cylinder of width 2I ≥ 2 gives a slot z′ with equal phase and wipe but read(f.a, tape z′) ≠ row(y). There the zero recipe has 1 and bare has 0.

Evidence: OAI26lib Geo/Solo.lean, `solo`: `if y.step = f ∧ i = y.col ∧ j = y.row then some (s y) else none`. Geo/Recipe.lean, `Path`, has validity, two residences and wipe equality, and no digit condition. ObstructionToMixing §5.26(c) (board design) gives the target cylinder (t, 2I) with the same pool as the source, so for every x On f.s and every l < 2I the tape write(f.a, l, wipe(f.a, tape x)) is On f.t. Geo/Population.lean: `Node` is a board, a lane, a phase and a grid cell, and `stageSlot b x` exists for every batch and node, so z′ exists. I used the target digit rather than the review's source digit 1: 2I ≥ 2 always holds, while I > 1 needs a separate argument. Same pattern: Layer 1's `### Examples` (zero recipe "joins slots of one phase along the paths of the step with entries 1") does not equate it with bare. 5.15's Check "Designs do not matter" uses shift(f, 0, all) = corestriction of play(★bare(f)), which is solo(f, 0) and correct. The plan's test `zero_recipe` makes no claim about bare.

## Checks

Dependency check:

```text
candidate: ObstructionToMixingPartIII is not in the merge order yet; checked as if placed after SamplingFromExpandingNetsPartII (the intake inserts it when its design is accepted)
depcheck: 145 roadmaps, 747 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
sections: 0 finding(s) against ef0d3d9e98b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan validation (`validate_plan`): `[]`. Summary: "design of ObstructionToMixingPartIII: 7 layers, 24 targets, 56 tests, 2 gaps (2 for suppliers)", unchanged. README residue scans (process words, TeX, LaTeX): none.

There is no `Suggested.lean` at the design stage, so no elaboration or `#check` was run. No Needs line, layer, target, gap entry or supplier contract changed. The one new cross-roadmap mention, ObstructionToMixing §5.26(c), stands in a Check of 1.2, whose Needs line already cites ObstructionToMixing 5.26. It was checked in `packages/ObstructionToMixing/design/README.md`: §5.26(c) gives the source (s, I) and target (t, 2I) cylinders with the same pool.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 6.22 restored calibration (comparison only) | Zero mask on a sublist of volume 100; empty sublist; zero gate between sublists of volume 99 | Zero mask: rank 0 against 100, a difference of 100, not Fine-negligible, so excluded. Empty sublist: volume 0 = rank 0, allowed. Zero gate: rank 0 against 99, excluded. | The restored hypotheses exclude the degenerate representations the old wording allowed | F01 |
| 6.22 square error | A square identity off by an arrow of rank r | Allowed only if r is negligible at e_9. It applies to the commutative square alone, not to the other identities of §8.1. | Matches Theorem 12.9 p. 338 | F01 |
| 2.7 Check, κ = half | half = 1, 2, 3 at phase 0 | half = 2: turn(2, 0, 0) = (−1)^⌊2/2⌋ = −1 against turn(0, 0, 0) = 1. half = 3: twist_3(x) = (−1)^⌊(x+3)/3⌋ = −1 for x = 0, 1, 2, and spin_3 = id. half = 1: turn(1, 0, 0) = −1. | table(solo(f, half), f) = −bare(f) | F02 |
| 2.7 Check, κ ∈ 2·half·ℤ | half = 2, κ = 4; half = 3, κ = 6; a tone 0 at some flashes and 2·half at others | turn(4, 0, 0) = (−1)^2 = 1; twist_6(x) = (−1)^2 = 1 with spin_6 = id; mixed tone: entrywise equal to bare at each flash | Gives bare(f): the old "only κ = 0" was false | F02 |
| 2.7 Check, κ ≢ 0 mod half | half = 2, κ = 1, phase 0 | spin_1(0) = 1, so turn(1, 0, 0) = 0 and turn(1, 0, 1) = twist_1(0) = 1: off the star's single phase | The phase moves | F02 |
| 1.2 Check, zero recipe vs bare | half = 2, ph x = ph z′ = 0, row(y) = 0, target digit 1; degenerate I = 1 | Zero recipe: jump 0, turn(0, 0, 0) = 1. Bare: solo(f, 0)(y, read x, 1) = none since 1 ≠ 0, turn(none, 0, 0) = 0. At I = 1 the target digits are {0, 1}, so z′ still exists. | Tables differ at (z′, x, y) | F03 |
| 1.2 Check, existence of z′ | On(f.s, x); cylinder (f.t, f.a, 2I, pool) | wipe(f.a, write(f.a, l, q)) = q ∈ pool, l < 2I, so On(f.t, ·) holds. `stageSlot b_y` at a node (f.t, lane, ph x, any grid cell) is Resident. | Path(f, x, y, z′) holds | F03 |

## For the maintainer

- No name, id, section or citation that other roadmaps use changed. The edits are confined to two Checks (1.2, 2.7), the comparison 6.22 (which states nothing), one plan test statement and one manuscript locator.
- The review's notes on ObstructionToMixingPartII and SimultaneousArithmeticRealization (no design available in this checkout; this roadmap must follow both in the merge order) were addressed to the human reviewers and raise no finding. Nothing was changed for them.
- Ownership against open pull requests: no new construction was introduced, so no new ownership search was needed.

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| §2 Recipes and their tables | 1.2 | same (the statements are untouched; only the added Check "The zero recipe" was corrected, F03) |
| §7 The parade and the test gate | 2.7 | same (the statements are untouched; only the added Check on tones was corrected, F02) |
| §22 What the manuscript states | 6.22 | reworded: the filed representation hypotheses are restored, namely generating arrows, legality on all allowed index sets, the Fine-negligible actual-rank error in the square identity, and the Fine calibration of sublist masks and gates extended by zero (F01) |

## Beyond the filed text

- 6.22 gives the manuscript's own definitions of Fine (the scale e_9), of "through Fine" and of the allowed index sets, with the locator §12.1.1 (p. 328). Filed §22 uses these terms without defining them. The page was read in OAI26TSF, and its running head is 328.
- The F03 Check gives an explicit entry where the zero-recipe table and the bare table differ. The F02 Check gives the three cases of tones (not divisible by half, odd multiple of half, multiple of 2·half) with computed values.

## Doubts about the filed text

None.
