# FIX-DESIGN-ArithmeticTensorProductFormulaPartIII~3

Repair of the findings of REV-DESIGN-ArithmeticTensorProductFormulaPartIII~2 (two findings, both P2; no small corrections, no format notes). The review's tables call them R01 and R02; its findings list numbers them F01 and F02, used here.

## F01 (P2) — applied

README §1.4, first Check, and plan.json test "one site, flag off": "T = (3, 4), λ = 1 gives ln 4" → the absolute value is nonarchimedean (ArithmeticTensorProductFormula 2.1); over ℚ with the 2-adic absolute value, T = (3, 4) gives ln max(1, 1/4) = 0, since max(|3|, |4|) = 1 at every nonarchimedean value; T = (3, 1/4) gives ln max(1, 4) = ln 4 ≈ 1.386294.

## Evidence for F01

The finding is right. ArithmeticTensorProductFormula §2.1 (board design of Part I, the clause after the tariff's three data) requires a nonarchimedean absolute value when the flag is off. For such a value |n| ≤ 1 for every integer n, so |3|, |4| ≤ 1, and 1 = |1| = |4 − 3| ≤ max(|3|, |4|): the maximum is 1 and the entry size of (3, 4) is ln 1 = 0 at every flag-off tariff, whatever the characteristic (in characteristic 2, T = (1, 0); in characteristic 3, T = (0, 1); both have maximum 1). The old value ln 4 is the real absolute value, which a flag-off tariff does not admit.

I applied the requested repair (2-adic tariff, value 0) and kept T = (3, 4). Because a value of 0 is shared by many wrong candidates (the zero function on nonzero tensors, the trivial absolute value), the same bullet also gives one nonzero instance at the same tariff: |3|₂ = 1 and |1/4|₂ = 4, so the entry size of (3, 1/4) is ln 4 ≈ 1.386294, which the trivial absolute value (value 0) and the real absolute value (value ln 3 ≈ 1.098612) both miss. The adjacent flag-on Check (ℝ, bounds ln 4 and ln 5, price ln 5) is unchanged, as the review says.

Pattern search (other Checks that evaluate a flag-off or cold tariff): README §1.4 "Zero width function" (wire entries 1, |1| = 1: value 0, correct), §3.2 "Nonarchimedean, one point" (no value), §3.2 route "A crude bound" (ultrametric bound on the eraser, correct), §3.3 "Two points at the cold tariff" (w({a, b})·ln 2, the width term, not an entry size), §4.2 "g = 0" (trivial value, both bounds 0, correct); plan tests "zero width function" and "nonarchimedean point" (consistent). The §1.4 flag-on Check and the worked example "The one-site ℓ² price" use ℝ with the flag on and are correct. No other occurrence of an archimedean value at a flag-off tariff.

## F02 (P2) — applied

plan.json, target 1.2, test "local matrices cost nothing for H": "A ⊗ 1 is local with operator norm at most 1 … (1 for nonempty Z, 0 for empty Z)" → "for a nonzero local matrix A, A ⊗ 1 is local with operator norm at most 1 … (1 for nonempty Z, 0 for empty Z)", matching the README Check of §1.2.

## Evidence for F02, and the other places checked

The finding is right. A local matrix c·⊗_a A_a (ArithmeticTensorProductFormula §2.2) may have c = 0; for singleton X, Y, Z and A = [0], A ⊗ 1 = [0] and ‖A ⊗ 1‖_op = sup of zero ratios = 0, not 1. At the cold tariff (trivial absolute value, max norm), for A ≠ 0 some column j has a nonzero entry, so ‖A e_j‖ = 1 = ‖e_j‖, and every entry of Ax has absolute value 0 or 1, so ‖A‖_op = 1; A ⊗ 1 acts block by block over Z, so its norm is 1 when Z is nonempty and 0 when Z is empty (empty domain). The conclusion "cost at most 0" holds for every A, the zero matrix included (0 ≤ 1).

Other places stating an operator norm of A ⊗ 1 or of an eraser: README §1.2 Check (already "A nonzero local matrix A"), §3.2 route "A crude bound" (upper bounds only), §14.1 route ("at most that of ι(A) (equal to it when Z is nonempty, and 0 when Z is empty)": for A = 0 both are 0, so equality holds for every A). No other repair needed.

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.4 flag-off Check, T = (3, 4) | ℚ, 2-adic, λ = 1 | lower ln max(1, 1/4) = 0; upper ln‖T‖_C + empty sum = 0 | bounds coincide at 0 | value ln 4 → 0 |
| same, every nonarchimedean value | trivial value on ℚ; 3-adic; 𝔽₂ (T = (1, 0)); 𝔽₃ (T = (0, 1)) | max(1, 1) = 1; max(1/3, 1) = 1; 1; 1 | value 0 in each | sentence added |
| §1.4 flag-off Check, T = (3, 1/4) | ℚ, 2-adic, λ = 1 | |3|₂ = 1, |1/4|₂ = 4; both bounds ln 4 ≈ 1.386294 | separates the trivial value (0) and the real value (ln 3 ≈ 1.098612) | added instance |
| §1.4 flag-on Check (unchanged) | ℝ, T = (3, 4), λ = 1 | lower ln 4 ≈ 1.386294, upper ln 5 ≈ 1.609438, soft_(1/2)(ln 3, ln 4) = (1/2)·ln 25 = ln 5 | correct | none |
| §1.4 zero width Check (unchanged) | flag off, W = 0, wire on q = 2 letters, entries 1 | lower 0 = upper 0 | correct | none |
| plan 1.2 test | A = [0], singleton Z | norm 0; cost 0 ≤ 0 | now excluded from the norm claim by "nonzero" | hypothesis added |
| plan 1.2 test | A = [1], singleton Z / empty Z | norms 1 / 0; cost bound 0 in both | correct | none |
| plan 1.2 test | A = [[1, 1]] over ℚ (trivial value), singleton Z | ‖A e₁‖ = 1 = ‖e₁‖; ‖A(1, 1)‖ = |2| = 1 | norm 1 | none |
| §14.1 route norm comparison | A = 0, Z nonempty | ‖ι(0) ⊗ 1‖ = 0 = ‖ι(0)‖ | equality holds | none |

## Checks

Dependency check:

```text
candidate: ArithmeticTensorProductFormulaPartIII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 68 roadmaps, 250 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

plan.json parses as JSON after the edit. The design lane has no `Suggested.lean`, so no elaboration was run and no binders were compared.

## For the maintainer

- Only two Checks changed (one README bullet in §1.4, two plan tests in 1.2 and 1.4). No statement, Lean name, section id or citation changed; no consumer of this roadmap is affected.
- No gate failures were listed for this round.

## Filed text

| filed section | roadmap location | status |
|---|---|---|
| §1 | 1.2, 1.4 | same: statements (b)–(d) and the compactness clause unchanged; only a Check of 1.4 (flag-off value) and a plan test of 1.2 (nonzero matrix) changed |

## Beyond the filed text

- The §1.4 flag-off Check now carries the 2-adic instances T = (3, 4) (value 0) and T = (3, 1/4) (value ln 4), and the remark that max(|3|, |4|) = 1 at every nonarchimedean absolute value.

## Doubts about the filed text

None.
