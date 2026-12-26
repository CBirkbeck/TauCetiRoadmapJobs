# FIX-DESIGN-ObstructionToMixingPartII~3

Repair of the design after REV-DESIGN-ObstructionToMixingPartII~2. The review has two findings (F01, F02), no small corrections and no format notes. Both findings are right and both are applied. The changed files are `packages/ObstructionToMixingPartII/design/README.md` (the 1.2 Check and the Layer 3 Examples) and `packages/ObstructionToMixingPartII/design/plan.json` (the test `sum_not_scalar`). `sources.toml` is unchanged.

## F01 (P2) — applied

Verified. A stock is three finite types (colours, labels, slots) with no nonemptiness clause. "There is a slot" is a clause of Fits, not of the stock: OAI26lib Housing/Basic.lean, `Stock` and `Fits.inhabited` (extraction lines 138–147 and 160), and SimultaneousArithmeticRealization §1.1(e) in its board design. With no slot, the one matrix is 0, so identity = 0 and identity + identity = 0, which is a scalar (Housing/Closure.lean, `Scalar.zero`, line 91). The old Check was therefore false for that stock.

Change in the 1.2 Check: "identity + identity has the entry 2 on the diagonal, so it is not a scalar" → "For a stock with at least one slot x, identity + identity has the entry 2 at (x, x), whose absolute value exceeds 1, so it is not a scalar … On a stock with no slot the only matrix is 0, and identity + identity = 0 is a scalar." The plan test `sum_not_scalar` now carries the same restriction. Theorem 1.2 itself still covers every stock, unchanged.

Pattern search. I checked every other Check and example that speaks of scalars or switches of an unnamed stock:
- 1.1 "scalar is not constant": uses additivity at 0 and holds on every stock.
- 1.2 "The colour clause in products", 4.17 "A swap of two slots" and "Colours must be kept": each names its slots.
- 4.17 "The empty switch": true on every stock.
- Layer 1 Examples ("the zero object with its only action"): true on every stock.

None needed a change.

## F02 (P2) — applied

Verified. Under 3.14, a parade's star has no cable among its labels (OAI26lib Geo/Pad.lean, `Parade.dark`, line 32). The line between two bobbins has as labels every cable (x, z, a) with x and z in the two slot sets (3.11; Geo/Bobbin.lean, `line`, lines 72–76). A hall has echo_j·copies > 0 slots (3.13(a); Geo/Yards.lean, `ground_card`, line 82). So a line between halls has echo_j·echo_k·copies² > 0 cable labels and cannot be a star. A further mismatch: star_x must be all of Seat(X), while one hall is ground(j, u) alone.

Change in the Layer 3 Examples: "a parade whose star is a drum line between two halls" → "the packed line from attic(j, {u}) to hall(j, u) (3.13(b) and 3.11(c))". That line is down(j, u) of 3.14. The march, the walk and the bridge examples are kept.

Pattern search. "star" and "halls" occur elsewhere only in:
- 3.13 and 3.14, with their Checks;
- the Summary's Ready-gates paragraph and the scope list;
- the plan entries of 3.13–3.15.

None of these makes a hall line, or any line with cables, a star. The 3.14 Check "No cables in the star" stays correct.

## Question for the author (SimultaneousArithmeticRealization §§1.1–1.6)

This is not a finding, so nothing in the package changed for it. The supplier text is the board design of SimultaneousArithmeticRealization. This checkout's `packages/SimultaneousArithmeticRealization/` has no `design/` folder. I read the design read-only at the heads of the open board pull requests "[Design] SimultaneousArithmeticRealization: submission": #45053 at 0a2018a, #45034 at d96a925 and #45010 at 82ffd1f. At all three heads, §§1.1–1.6 are:

- §1.1 Environments, cells, bricks and stocks
- §1.2 Signed cell tables, scalars and the square law; sectors; activation problems
- §1.3 Logarithmic comparison
- §1.4 Sectors of cells and bricks
- §1.5 Masses of cells
- §1.6 Pins

The three heads differ only in a sentence of §1.6(g) and in the sign of one citation in a Needs line.

Its §1.1(e) gives the stock as finite types, with "there is a slot" a clause of Fits. Its §1.2(a) gives a scalar as a map with |u| ≤ 1, colour-preserving and with at most one nonzero entry per row and column. Both agree with the repaired F01 Check.

SimultaneousArithmeticRealization (Part I) is on neither the merge order nor content main. This roadmap's place in the order follows that design once it is accepted.

## Checks run

Dependency check (`gate --candidate … --only ObstructionToMixingPartII`):

```text
candidate: ObstructionToMixingPartII is not in the merge order yet; checked as if placed after ObstructionToMixing (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 800 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections …`): exit status 1, 90 lines. Every line is `UNRESOLVED: … no roadmap has that name`, the same 90 the review lists, by supplier:

| supplier | lines |
| --- | --- |
| ObstructionToMixing | 47 |
| SimultaneousArithmeticRealization | 34 |
| HyperfiniteLengthCategories | 4 |
| HyperfiniteLengthCategoriesPartII | 1 |
| HyperfiniteLengthCategoriesPartIII | 4 |

There are no CYCLE, HELD, NO-NEEDS or UNSECTIONED lines. The summary lines:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
sections: 90 finding(s) against ef0d3d9e98b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 90 cite board designs that are neither on main nor open roadmap pull requests. The edits of this round changed no Needs line, so the set is unchanged.

`plan.json` parses as JSON. No Lean was elaborated: the design has no `Suggested.lean`, and this round changes no Lean plan.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2 Check, repaired | stock with no slot; one slot x; two slots of different colours | no slot: slots × slots → ℤ has one element, 0 = identity, identity + identity = 0, and the scalar clauses hold vacuously. One slot: (identity + identity)(x, x) = 2 and the clause \|u\| ≤ 1 fails. Two colours: diagonal 2, 2, so the clause fails again | true as restricted, and the empty case is stated as its negative control | F01 |
| plan test `sum_not_scalar` | same three instances | as above | true | F01 |
| Layer 3 example: line from attic(j, {u}) to hall(j, u) | any layer j, any node u | 3.13(a): both are bobbins. 3.13(b): attic sends to hall along tag 1, with 1 + jump = P ∈ [3/2, 5/2] and tag 1 going 0 → 1. 3.11(c): the line is packed. Sizes: inputs echo_j·shares(u), outputs echo_j·copies > 0, and echo_j²·shares(u)·copies cable labels | true; it is down(j, u) of 3.14 and is not presented as a star | F02 |
| removed example: hall-to-hall line as a star | halls at layers j and k | cable labels echo_j·echo_k·copies² > 0 against the 0 that `Parade.dark` and 3.14 require; inputs are one hall, not Seat(X) | false, so removed | F02 |

## Beyond the filed text

Nothing new this round: one Check is restricted to stocks with a slot (with its empty-stock control), and one Layer 3 example is replaced. Neither is a filed statement.

## Filed text

none touched. The filed §2 (design 1.2) and §§11–15 (design 3.11–3.15) are unchanged. The changed Check and Examples sentence are the design's own additions and are not in the filed text.
