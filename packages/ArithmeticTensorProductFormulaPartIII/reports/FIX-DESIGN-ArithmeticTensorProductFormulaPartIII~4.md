# FIX-DESIGN-ArithmeticTensorProductFormulaPartIII~4

Repair of the review `REV-DESIGN-ArithmeticTensorProductFormulaPartIII~3` (one finding, no small corrections, no format notes).

## F01 (P2) — applied

README §7.1, last Check: "*Homogeneity is needed for exactness only.* … a translation-invariant price at the cold tariff, which is not exact" → "*The conversion to a cold price does not use homogeneity.* … still gives a price at the cold tariff, translation invariant by ArithmeticTensorPricesPartII §1.2(a), but does not establish exactness, and its subadditivity step uses homogeneity at 2", plus: H is exact exactly when p((r·)_*x) = r·p(x) for r > 0 at objects of nonzero tensors; the point (p = 0) is such a case. plan.json test renamed and restated to match.

Verification. The finding is right. On E = {0} with p = 0, H is 0 off 0 and −∞ at 0. It satisfies both laws of an exact price (ArithmeticTensorProductFormula §2.3: dilation by r > 0, translation by e). The preceding Check of §7.1 already calls it the exact price on a point, so "not exact" without homogeneity was false as a general claim. OAI26lib HeckeWeil/T/Exact/Convert.lean separates the two conversions: `price` (OAI26lib Convert.lean line 144) takes only `hd : p.d = dist`, and `exactPrice` (line 181) also takes `hp : Cube.FlatGrid.Homog p`.

The added equivalence is a short proof from the definitions. The dilated layout carries the object (r·)_*x. So the dilation law ln 2·p((r·)_*x) = r·ln 2·p(x) at T ≠ 0 is that equation divided by ln 2; at T = 0 both sides are −∞. Translation invariance holds without homogeneity. ArithmeticTensorPricesPartII §1.2(a) (read at its open head) needs only a local price for a nonarchimedean absolute value, here the trivial one, at a width with W({a, b}) = ‖a − b‖, which w_p is since d_p = ‖·‖. The source proves translation invariance differently: Convert.lean lines 191–204 derive it from `subadd`, which uses homogeneity. That is a route difference only; the README's route was already the supplier's.

The old heading "needed for exactness only" also wrongly implied that subadditivity does not use homogeneity. The route's subadditivity step ends with "then homogeneity at 2", and the new text says so.

Pattern search. Every other "is needed" Check of the README carries a computed witness: §3.2 (Fold at rate 1/2 fails, ln 2 against (1/2)·ln 2), §5.1 (E = {0}, no outline), §8.1 (p(g^n) = 2^(n²); p ≡ 0). The only other `necessity` test in plan.json (§11.1, PSL₂(ℤ) on the projective line) is a true non-example: hyperbolic elements with disjoint fixed-point pairs admit no common invariant probability. No other occurrence of the claim was found in the README, the plan or the Summary.

### Adversarial pass on the changed Check

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| H exact ⇔ p((r·)_*x) = r·p(x) for r > 0, x the object of a nonzero tensor | E = {0}, p = 0, any r > 0 | p((r·)_*x) = 0, r·p(x) = 0; H(dilated) = 0 = r·0 | equation holds, H exact (agrees with the point Check) | new wording |
| same, at T = 0 | any L, r = 2 | H = −∞ on both sides, 2·(−∞) = −∞ | no constraint, hence "nonzero tensors" | none |
| same, on a wire | homogeneous flat, E_ab(2) with a = 0, b = 1 in ℝ, r = 2 | p at dilated wire = ‖0 − 2‖·log₂2 = 2; r·p = 2·1 = 2 | equation holds; H values 2 ln 2 = 2·ln 2 | none |
| translation invariance without homogeneity (ArithmeticTensorPricesPartII §1.2(a)) | wire E_ab(q), translate by e | w({a + e, b + e}) = ‖a − b‖ = w({a, b}); value ‖a − b‖·ln q on both sides | hypotheses met (trivial absolute value is nonarchimedean, W({a, b}) = ‖a − b‖) | none |
| subadditivity step uses homogeneity | f = g = placement of E_01(2) in ℝ | joint convexity gives p(f_*x) ≤ p(f_*x), a tautology; p((2f)_*x) = 2 needs homogeneity at 2 to equal 2·p(f_*x) = 2 | route needs homogeneity at 2 | stated in the Check |

## Checks run

Dependency check:

```text
candidate: ArithmeticTensorProductFormulaPartIII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 69 roadmaps, 254 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`plan.json` parses as JSON after the edit. This is a design lane with no `Suggested.lean`, so no elaboration or `#check` probe was run.

## For the maintainer

- No Lean name, section id or `*Needs:*` line changed. No consumer and no other roadmap is affected.
- The changed Check newly cites ArithmeticTensorPricesPartII §1.2(a). §7.1's `*Needs:*` line and the route's "Exact" step already cite that section, so no new supplier edge arises.
- `sources.toml` is unchanged. The Convert.lean locators above are from the cached text of OAI26lib at commit 25d68c0, the commit the manifest records.

## Beyond the filed text

The changed Check (equivalence of exactness with the dilation equation for p, and the remark on the subadditivity step) is a README Check, not a filed statement.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §7 (a) Exact prices from homogeneous flats | README §7.1(a) | same: the statement is unchanged, and only a Check absent from the filed text was reworded |
