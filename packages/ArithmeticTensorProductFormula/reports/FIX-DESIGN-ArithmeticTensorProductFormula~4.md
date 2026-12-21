# Repair of REV-DESIGN-ArithmeticTensorProductFormula~3 (round 4)

The review had one finding (F01), no small corrections and no format notes. I checked it against OAI26lib at commit 25d68c0 and against the roadmap's own definition of Z_q (§9.1). It is correct and was applied. The README already stated the hypothesis. The plan now matches it, and both carry the reviewer's control as a non-example. Files changed: `packages/ArithmeticTensorProductFormula/design/plan.json` and `design/README.md` (one Check added). `sources.toml` is unchanged: the file I read, HeckeWeil/Prism/KernelAPI.lean, is one the OAI26lib locator of §9.5 already names.

## F01 (P2) — applied

Plan 9.5, old: "(g) Z_0(a) = 1/(1 − e^(−a)), Z_q(0) = q". New: "(g) Z_0(a) = 1/(1 − e^(−a)) for a > 0, and Z_q(0) = q for q ≥ 1". Hypotheses added: "a > 0 (for Z_0(a) = … in (g))", and "q ≥ 1" now also covers (g). API `occupationPartition_zero` is now "Z_q(0) = q for q ≥ 1". The non-example at a = −ln 2 was added to the plan and the README.

## Evidence for F01, and the other places checked

- OAI26lib HeckeWeil/Prism/KernelAPI.lean has `partition_full {a} (ha : 0 < a) : partition 0 a = (1 - exp (-a))⁻¹` and `partition_zero {q} (hq : 0 < q) : partition q 0 = q` (OAI26lib extraction lines 60–61). README §9.5(g) already stated both hypotheses. The README's §9.1 says the series converges exactly when a > 0, and the library's `tsum` gives 0 when it diverges.
- Recomputed at q = 0:
  - At a = −ln 2, e^(−an) = 2ⁿ. The series is not summable, so `tsum` gives Z_0(−ln 2) = 0, while 1/(1 − e^(ln 2)) = 1/(1 − 2) = −1. The unrestricted clause is false.
  - At a = ln 2, Σ 2^(−n) = 2 = 1/(1 − 1/2). At a = 1, both sides are ≈ 1.581977, which is the §9.1 Check.
- The capped clause: Z_3(0) = e^0 + e^0 + e^0 = 3 (the allowed occupations are 0, 1 and 2). At q = 0 the junk value `tsum` of the constant 1 is 0, which happens to equal q. So "q ≥ 1" excludes no counterexample there. I kept it anyway, to agree with README §9.5(g), with the source's `0 < q`, and with (h), which needs q ≥ 1 because ln 0 is junk.

I swept the whole roadmap for the same pattern: every use of 1/(1 − e^(−x)) or of ln Z_0 at an argument that might not be positive.
- README §7.4, Check "Countable": the argument is w = 1 > 0, giving 1.581977.
- README §12.1 and plan 12.1: ℓ = d·ln(1/(1 − e^(−δ))) with δ = ln d + 2 ln(2 + ln d). For d ≥ 1, δ ≥ 2 ln 2 ≈ 1.386294 > 0. At d = 1, e^(−δ) = 1/4 and ℓ = ln(4/3) ≈ 0.287682.
- README §13.1, route step 6: δ is taken at d = |R|. R is nonempty, so δ > 0.
- README §11.4 Check and plan 11.4 (ln Z_0(1)): the arguments are positive.
- README §11.5, ∫_0^∞ ln Z_0(a) da = π²/6: the integrand is evaluated on a > 0, and a = 0 is a null set.
- README §11.7 Check and plan 11.7: the arguments are 1, and the a = 0 case is already marked divergent.

None of these needed a change.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 9.5(g) Z_0(a) = 1/(1 − e^(−a)), a > 0 | a = −ln 2, ln 2, 1; a → 0⁺ | −ln 2: tsum 0 against −1 (excluded); ln 2: 2 = 2; 1: 1.581977 = 1.581977; a = 0.01: 100.500833 against Σ e^(−0.01n) = 100.500833, diverging as a → 0⁺ | The hypothesis is needed and sufficient | Hypothesis added in the plan |
| 9.5(g) Z_q(0) = q, q ≥ 1 | q = 1, 3; q = 0 (junk) | Z_1(0) = 1; Z_3(0) = 3; Z_0(0) = tsum 1 = 0 = q (junk agreement) | True on q ≥ 1; kept to agree with the README and the source | Hypothesis added in the plan |
| API `occupationPartition_zero` | as the row above | as the row above | Agrees with (g) | "for q ≥ 1" added |
| New Check / plan non-example | a = −ln 2 and a = ln 2 at q = 0 | −1 ≠ 0; 2 = 2 | Separates the restricted clause from the unrestricted one | Added |
| 12.1 ℓ (same formula) | d = 1, 10 | d = 1: δ = 1.386294, ℓ = 0.287682; d = 10: δ = 5.221017, ℓ = 0.054165 | Positive argument | None |

## Checks

There is no `Suggested.lean` at the design stage, so there was no elaboration and no `#check @name` probe. The worker's plan validator (`design.validate_plan`) returned `[]`. The design summary reads "13 layers, 49 targets, 97 tests, 0 gaps".

Dependency check:

```text
candidate: ArithmeticTensorProductFormula is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

## For the maintainer

- No names changed. No supplier citations, sections or ids changed. No supplier addition was made, and `additions.json` is not needed.
- The repair adds no new target, so ownership against open pull requests is as it was in the previous round.
