# FIX-DESIGN-ArithmeticTensorProductFormulaPartIII~5

Repair of the review `REV-DESIGN-ArithmeticTensorProductFormulaPartIII~4`. It has one finding, no small corrections and no format notes.

## F01 (P2) — applied

README Conventions, "Units and values", first bullet. Old: "For w > 0 it is Tau Ceti `TauCeti.softMaximum` at inverse temperature 1/w." New: the extended convention is spelled out ("entries −∞ contribute nothing, and the empty family gives −∞"). Then: "For w > 0 and a nonempty finite family of real inputs, soft_w agrees with … `TauCeti.softMaximum` at inverse temperature 1/w". A witness follows: (0, 0) at w = 1 gives ln 2 on both sides, and the empty family gives 0 there (`TauCeti.softMaximum_eq_zero_of_isEmpty`), not −∞.

Verification. The finding is right. At the Tau Ceti pin, `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean` defines `TauCeti.softMaximum` at line 51 on `EuclideanSpace ℝ ι`, so its inputs are real coordinates. Its value is `Real.log (expPartition β x) / β`. Line 82 has `TauCeti.softMaximum_eq_zero_of_isEmpty`, which gives the value 0 for an empty `ι`: the sum is empty, `Real.log 0 = 0`, and 0/β = 0. The roadmap's soft_w comes from the Conventions of ArithmeticTensorProductFormula (its design README, "Units", first and third bullets). There soft_w takes values in `WithBot ℝ`, entries −∞ contribute nothing, and the empty family gives −∞. Part I already limits the identification to "w > 0 and a nonempty finite real family". So the unqualified sentence here was false on the empty family, and it could not even be read for families with −∞ entries.

I followed the suggested wording and added two things. The extended convention is now written out in this README, where before it was only imported by reference. The empty-family discrepancy now has a computed witness, as the conventions-with-a-witness rule asks.

Pattern search. I searched the README, `plan.json` and the filed text for `softMaximum`, "soft max", "inverse temperature" and soft_w:
- The Conventions sentence was the only place that identified soft_w with the Tau Ceti declaration.
- §3.2 cites `TauCeti.softMaximum` on its `*Needs:*` line and in the plan's prerequisites. Both name the declaration only and make no identification, so they are unchanged.
- I qualified the entry under `### From Tau Ceti` in `## Exact supplier contracts` the same way ("on nonempty finite real families"). I also added `TauCeti.softMaximum_eq_zero_of_isEmpty` there as "compared only", because the Conventions now name it.

The other soft_w statements already handle the extended values correctly:
- §1.4: soft_w of the real values of the nonzero members of a block family.
- §3.2: Fold gives Crude through soft_w ≤ max + w·ln m, and Fold at rate 1/2 fails with ln 2 against (1/2)·ln 2.
- §3.3: the rate soft_(W(s)+c_C)(0, 0), and the comparison soft_(v+d) ≤ soft_v + d·ln m.
- §10.1: the envelope.
- §16.1: the manuscript comparison.

None of these appeals to the Tau Ceti declaration.

### Adversarial pass on the changed sentence

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| soft_w = `TauCeti.softMaximum` (1/w) on nonempty finite real families, w > 0 | (0, 0), w = 1 | soft_1 = ln(e⁰ + e⁰) = ln 2 ≈ 0.693147; softMaximum 1 (0, 0) = log 2 / 1 = ln 2 | agree | the witness is now in the Conventions |
| same | (ln 3, ln 4), w = 1/2 (the §1.4 Check) | soft_(1/2) = (1/2)·ln(9 + 16) = ln 5; softMaximum 2 = log 25 / 2 = ln 5 ≈ 1.609438 | agree | none |
| the empty family | ι = ∅, w = 1 | roadmap −∞; `TauCeti.softMaximum_eq_zero_of_isEmpty` gives 0 | they disagree, so the empty family is excluded from the identification | the sentence now requires nonempty families |
| entries −∞ | (−∞, 0), w = 1 | roadmap: e^(−∞) = 0, so soft_1 = ln 1 = 0 = soft_1 of (0); the declaration cannot take −∞ as a coordinate | the identification applies only to the real entries | the sentence now requires "real inputs" |
| all entries −∞ | (−∞, −∞), w = 1 | roadmap: ln 0 read in `WithBot ℝ` is −∞, the same as the empty family | consistent with "contribute nothing" | none |
| w = 0 | (0, 0) | roadmap max = 0; softMaximum at β = 0 is 0 by `TauCeti.softMaximum_zero`, but β = 1/w is undefined | the identification is stated only for w > 0 | none (already "w > 0") |

## Checks run

Dependency check:

```text
candidate: ArithmeticTensorProductFormulaPartIII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 257 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation resolver: no backticked Lean name was found missing. Its only leads are PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9, which are the planned supplier additions and are unchanged by this round. The resolver did not check names outside TauCetiRoadmap on this host, so I checked `TauCeti.softMaximum_eq_zero_of_isEmpty` by hand at the pin, in the file and at the line given above.

This is a design lane with no `Suggested.lean`, so I ran no elaboration or `#check` probe. I did not edit `plan.json` or `sources.toml`.

## For the maintainer

- No section id, `*Needs:*` line, plan record or name that another roadmap cites has changed. Two lines of the README changed: the Conventions bullet and the Tau Ceti supplier contract.
- ArithmeticTensorProductFormula's Conventions already qualify the same identification correctly, so that roadmap needs no change.

## Beyond the filed text

The changed Conventions sentence compares the roadmap with a Tau Ceti declaration, together with its two-term witness and its empty-family value. The filed text does not make that comparison.

## Filed text

None touched. The filed Conventions ("Units and values as in ATPF: … soft_w(x) = w·ln Σ_i e^(x_i/w) (max_i x_i at w = 0), values in ℝ ∪ {−∞} …") are carried as before. The sentence I changed is the design's own comparison with `TauCeti.softMaximum`, which the filed text does not contain.
