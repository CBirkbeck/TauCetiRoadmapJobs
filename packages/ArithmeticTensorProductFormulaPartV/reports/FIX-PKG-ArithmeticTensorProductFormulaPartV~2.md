# FIX-PKG-ArithmeticTensorProductFormulaPartV~2

This round repairs the findings of REV-PKG-ArithmeticTensorProductFormulaPartV: two findings (F01, F02; the review's summary calls them R01 and R02), four small corrections (C01–C04) and no format notes. Files changed: `packages/ArithmeticTensorProductFormulaPartV/README.md` and `packages/ArithmeticTensorProductFormulaPartV/additions/flat-strip-two-flats.md`. `Suggested.lean`, `additions.json`, the `.lean` units, `metadata.toml`, `sources.toml` and `design/plan.json` are unchanged.

## F01 (P2) — applied

Verified. ArithmeticTensorProductFormulaPartVI §7.1 states (M) for 𝒞_ℚ unconditionally, and its remark ends by saying that the roadmap does not decide whether (M) holds. Here 6.4(e) gives meshes only for a class that excludes a cube. With 2.3(e) and 1.3(vi), that is (M) only where some ℝ^k with k ≥ 1 carries no flat over ℚ.

Summary, first paragraph: "the mesh hypothesis of ArithmeticTensorProductFormulaPartVI and the orientation class" → "the mesh hypothesis of ArithmeticTensorProductFormulaPartVI where some ℝ^k with k ≥ 1 carries no flat over ℚ, and the orientation class".

Pattern search: Downstream consumers (the (M) bullet), Scope and ownership ("meshes for every class that excludes a cube") and 6.4(e) already carry the condition. The barrier class (ArithmeticTensorProductFormulaPartIV §8.1(B): "if (F_k) holds, then Large_k(Trip fails)") and the orientation class (ArithmeticTensorProductFormulaPartVIII §0.7: "if (F_(k+1)) fails, then …") are implications in their owners' texts and are proved in full by 10.1 and 7.3(iii). No other sentence claims (M).

## F02 (P2) — applied

Verified. Gain_𝒞(k, ρ, τ) quantifies over the w > 0 at which d is concentrated at τ·w, that is, scatter ≤ τ·w for every a. The README defines this in 4.2, and `IsConcentrated` in `Suggested.lean` is `∀ a, scatter … ≤ e`. A scatter is a mean of absolute values, so it is at least 0. For τ < 0 no member qualifies, and Gain holds vacuously.

Changes in 4.3, Checks:
- "k = 1 and a nonzero member": "fails for every ρ < 1" → "fails for every ρ < 1 and τ ≥ 0".
- "The zero class": "It fails for ρ < 0" → "It fails for ρ < 0 and τ ≥ 0". One sentence is added: for τ < 0 no member is concentrated at τ·w, so Gain holds for every class and every ρ.

Statement (e) and `HasGain`/`exists_hasGain` have τ > 0 and are unaffected. No other Check of the README asserts that Gain fails.

## C01 (small correction) — disputed

The suggestion is to write `CATZeroSpaces §5.3` and `CATZeroSpaces §1.4` on the *Needs:* lines of 3.1 and 4.1. I applied it as a probe and ran the section check:

```
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:304: CATZeroSpaces §5.3: not in the README
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:365: CATZeroSpaces §1.4: mentioned in the README, never defined
sections: 2 finding(s) against 6a08b506946b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The package's section check writes only this README into a copy of main and applies no supplier unit. Until the port, a signed id of the package's own addition on a *Needs:* line is a blocking UNRESOLVED. I reverted the probe, and the check now gives 0 findings.

The Needs lines therefore keep the title form: "CATZeroSpaces Layer 5 (its section on the flat strip for two flats, which this roadmap adds)", and the same for Layer 1. This names the one section used, not the whole layer. The ids 5.3 and 1.4 stand in the route of 3.1, the Dependencies of Layers 3 and 4, Scope and the contracts. `additions.package_problems` needs them there, and it reports 0 problems. At the port, when the units are in CATZeroSpaces, the Needs lines can switch to the § form.

## C02 (small correction) — applied

Verified the reviewer's instance. In the ℓ∞ plane at p = f 0, q = g 1, r = g 2, s = f 1, the diagonals give 2² + 1² = 5 and the four sides give 1 + 1 + 1 + 1 = 4, so (H3) fails. (H1) holds there: d(f a, g b) = max(|a − b|, 1), and u ↦ max(|u|, 1) is convex.

In `additions/flat-strip-two-flats.md`, the third Check's heading "(H2) is needed" → "(H1) alone is not enough". It now states why (H1) holds and records the failure of (H3) beside that of (H2). I found no instance with (H1) and (H3) but not (H2), and none is claimed.

## C03 (small correction) — applied

2.3, Check "(f) needs exclusion": the unconditional witness is now the line class at k = 1, which does not exclude the 1-cube (1.4(ix)). The member ∅ ↦ 0, {1} ↦ 1 has d² = |s Δ t|, so (f) fails for every η > 0. The Euclidean class of ℝ^k is kept as a second instance, now with its hypothesis ("given a flat on ℝ^k").

The same pattern appeared in 3.2, Check "Exclusion is needed": "the Euclidean class of the plane" → "the Euclidean class of the plane over a field of characteristic 0 (1.4(x), with the status 1.4 gives it)". This matches the Check of 7.1.

## C04 (small correction) — applied

Worked examples, second bullet: "the cross distances are 0.64 + (x − y)²" → "the squared cross distances are …". At x = y the distance is 0.8 and its square 0.64. The route of 3.1(b) and the §5.3 unit already said "squared". "The cross distance √2·|x|" in 3.1's second Check is a distance and is correct.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, (M) clause | 6.4(e) at s₀ = r | e ≥ r, d^r ≤ 2^e ⇒ 2^e ≥ max(2^r, d^r) = max(2, d)^r; for a 𝒞_ℚ containing every cube (flats in every dimension) 6.4(e) is vacuous | the clause matches 6.4(e) with 2.3(e), 1.3(vi) | F01 |
| 4.3 Check, k = 1 nonzero member | ℤ/2, d(0,1) = 1, w = 1: (ρ, τ) = (1/2, 0), (1/2, −1) | τ = 0: scatter 0 ≤ 0, shift 1 ≤ 1, conclusion 1 ≤ 1/2 false; τ = −1: 0 ≤ −1 false, vacuous | fails exactly at τ ≥ 0 | F02 |
| 4.3 Check, zero class | d = 0, w = 1: (ρ, τ) = (−1, 0), (−1, −1), (0, −5) | τ = 0: 0 ≤ −1 false; τ = −1: hypothesis 0 ≤ −1 false; ρ = 0: 0 ≤ 0 holds | fails for ρ < 0 ≤ τ; vacuous for τ < 0 | F02 |
| 2.3 Check, (f) needs exclusion | line class, k = 1, φ(∅) = 0, φ({1}) = 1; k = 2 indicator vectors in ℝ² | d(∅,{1})² = 1 = \|{1}\|; ‖1_s − 1_t‖² = \|s Δ t\| (e.g. 2 for s = {1}, t = {2}) | 0 ≤ η for every η: (f)'s conclusion fails | C03 |
| 3.2 Check, exclusion is needed | f x = (x, 0), g y = (y + 0.3, 0.8) | D = 0.8 > 0; plane class exists for char 0 by 1.4(x) with ATPPartII §8.4(d)'s status | conditional now explicit | C03 pattern |
| §5.3 unit, third Check | ℓ∞ plane, f x = (x,0), g y = (y,1) | (H1): max(\|(1−t)u + t u′\|, 1) ≤ (1−t)max(\|u\|,1) + t max(\|u′\|,1); (H2) at t = 1/2: 1 > 0.5 + 0.5 − 0.25 = 0.75; (H3): 4 + 1 = 5 > 4; conclusion: d(f 1, g 0)² = 1 ≠ 2 | (H1) holds, (H2) and (H3) fail, conclusion fails | C02 |
| Worked example 2 | x = y, x − y = 1 | distance 0.8, square 0.64; x − y = 1: square 1.64, distance 1.2806 | "squared" is right | C04 |

## Checks

- **Elaboration.** `lake env lean packages/ArithmeticTensorProductFormulaPartV/Suggested.lean`, run from the content repository: exit 0. There are five warnings, each "declaration uses `sorry`", at lines 125, 132, 167, 194 and 310. The file did not change this round, so the elaborated signatures in the worker's `signatures.md` still hold and no new `#check` comparison was needed. The `.lean` units did not change.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 96 roadmaps, 422 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections`): `sections: 0 finding(s) against 6a08b506946b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Citations of roadmaps not on main were read at the heads of their open pull requests: ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorProductFormulaPartVI, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartIV. The probe output for C01 is quoted above.
- **Supplier additions** (`additions.package_problems` against CATZeroSpaces on main): 0 problems.

No gate failures were listed for this round.

## For the maintainer

- No name that other roadmaps cite has changed: no section id, Lean name or Needs edge.
- The CATZeroSpaces §5.3 unit changed in one Check only (its heading and two added clauses). Its statement and declarations are unchanged.
- The note from the package report still holds: ArithmeticTensorProductFormulaPartX's design plans a different CATZeroSpaces §5.3, so the second to merge renumbers its addition.
- At the port, the Needs lines of 3.1 and 4.1 can take the § form (C01).

## Beyond the filed text

Nothing new beyond the filed text. The changed Checks (4.3, 2.3, 3.2, the §5.3 unit) and the worked example were already beyond the filed text. They are corrected, not extended.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Why it matters (end goal) | Summary, first paragraph | reworded, as before. The clause on the mesh hypothesis is not in the filed text, and this round narrows it to where a flat fails (F01). The end goal is unchanged. |

No filed statement is touched. The Checks changed in 2.3, 3.2 and 4.3, the worked example and the §5.3 unit's Check are not filed text: the filed Checks of §2 (k = 0, k = 1) are unchanged.
