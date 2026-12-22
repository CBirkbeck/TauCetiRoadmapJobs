# FIX-DESIGN-NoPatchRuleByDiagonalizationPartIV~3

Repair of the review REV-DESIGN-NoPatchRuleByDiagonalizationPartIV~2 (head a71aa13). It has one finding, F01, and no small corrections or format notes. The files changed:

- `packages/NoPatchRuleByDiagonalizationPartIV/design/README.md`: one Check in §4.1.
- `packages/NoPatchRuleByDiagonalizationPartIV/design/plan.json`: the matching test `pad_needs_coordinate` of target 4.1.

`sources.toml` is unchanged.

## F01 (P2) — applied

The finding is right.

- **Old** (§4.1 Check *Padding needs a coordinate*): "For C empty, ℤ^C has one element, emitted with no slot; there is no destination for a padding slot."
- **New:** for C empty and Σ a single situation, the vector is emitted at cost 1 with no slot, but not with exactly one: a destination is a map Σ → C, and there are 0 such maps. For Σ empty there is exactly 1 such map, and one slot emits the vector. So C ≠ ∅ is needed only when Σ ≠ ∅.

The `plan.json` test says the same.

**Evidence.** In OAI26lib, D/SoupFast.lean, the structure `Codec.Emissions` has the field `dst : I → σ → C`, and its `spec` quantifies over x : σ (worker's extraction of SoupFast.lean at 25d68c0, lines 61–68). The theorem `Codec.Emits.pad` carries `[Nonempty C]` (same extraction, line 241). It pads with `Emissions.idle a` at a chosen `a : C` (lines 160 and 246).

So a destination is a function Σ → C, not a point of C. The number of maps Σ → ∅ is 1 for Σ = ∅ and 0 for Σ ≠ ∅.

**The theorem is unchanged.** "If C is not empty, … exactly k slots" is the filed §4(a). The corrected Check shows that its hypothesis cannot be dropped once Σ ≠ ∅, so it still tells the true statement apart from the variant without the hypothesis. On Σ = ∅ the padding holds whatever C is, and the Check now says so.

**Pattern search.** I searched the README for every other statement about empty coordinate sets, empty situation sets, destinations and padding:

- §4.1 Check *Cost 0* is true for every Σ and C.
- §4.2 dense vectors use a constant destination only when C has the coordinate. Its Check *k ≥ 1 for one slot* fixes a coordinate.
- §4.3 route: "if C is empty, q = 0" holds for every Σ.
- §4.4 Check: one fixed coordinate.
- §4.5 reading: g : Σ → C is given.
- §1.4 and §1.7 empty index sets: the empty cover forces Σ = ∅ and is already stated that way.
- §6.4 degenerate enumerations.
- §7.2 nonemptiness of K.

None of these has the defect, so nothing else changed. The layer's Examples paragraph ("the empty set of coordinates (4.1)") is still accurate and stays as written.

### Adversarial pass on the changed Check

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §4.1 Check, C = ∅, Σ one point | k = 0 and k = 1; slots with destination Σ → ∅ | ℤ^∅ = {0}. With 0 slots the empty sum is 0, so 0 is emitted at k = 1 (0 ≤ 1 slot). Maps Σ → ∅: 0. So no list of exactly 1 slot exists. | true; the hypothesis C ≠ ∅ of the padding clause is needed | Check rewritten |
| §4.1 Check, C = ∅, Σ = ∅ | k = 1 | Maps ∅ → ∅: 1. The amount is the empty function ∅ → ℤ. Destination and amount are bits on ∅, constant, cost 0 ≤ 1. The bound \|amount\| ≤ 2 and `spec` are vacuous. One slot: padding holds. | true; stated in the Check | Check rewritten |
| §4.1 padding clause, C ≠ ∅ | C = {c₀}, Σ one point, k = 2, q = 0 emitted with 0 slots | Pad with 2 slots of amount 0 at the constant destination c₀ (cost 0): the sum is 0 = q, the slot count is 2 = k, and \|0\| ≤ 4 | holds | none |
| §4.3 route, C = ∅ | Σ one point and Σ = ∅ | q = 0 is the only vector, emitted with 0 slots at every cost | holds | none |

## Checks

**Dependency check** (final README):

```
candidate: NoPatchRuleByDiagonalizationPartIV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 74 roadmaps, 264 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

**Section check** (final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 9b5f74279cc2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Other checks.**

- `plan.json` parses as JSON after the edit.
- `Suggested.lean` does not exist at the design stage, so no Lean name or signature changed.
- No gate failures were listed for this round.

## For the maintainer

- No name, section id or citation changed, so no other roadmap is affected.
- The change is one added Check (and its plan test), not a filed statement.
- Ownership against open pull requests needed no new check: no construction was added.

## Filed text

None touched. The changed Check was added by the design and is not in the filed text. The padding clause it tests (filed §4(a), README §4.1, fourth bullet) is unchanged.
