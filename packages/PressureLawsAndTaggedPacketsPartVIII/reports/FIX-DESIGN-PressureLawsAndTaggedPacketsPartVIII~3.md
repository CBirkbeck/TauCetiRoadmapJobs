# FIX-DESIGN-PressureLawsAndTaggedPacketsPartVIII~3

This repair answers the review REV-DESIGN-PressureLawsAndTaggedPacketsPartVIII~2 of the design at 26313c8. The review has one finding (F01, P2), one small correction (C01) and no format note. Both are applied.

Files changed:
- `packages/PressureLawsAndTaggedPacketsPartVIII/design/README.md`
- `packages/PressureLawsAndTaggedPacketsPartVIII/design/plan.json`

`sources.toml` is unchanged.

The review's adversarial table labels the finding "R01"; it is the finding F01 of its list.

## F01 (P2) — applied

I verified the finding.
- 3.8(a) defines a sign as a signal with values in {1, −1}, and K is any field.
- In characteristic 3, 2 = −1, so the constant signal 2 is a sign, and its square is 4 = 1.
- More generally, 2 = 1 would give 1 = 0, and 2 = −1 holds exactly when 3 = 0. So the constant 2 is a sign exactly in characteristic 3.

Change, 3.8 Check "Signs":
- Old: "…; the constant 2 is not, and has square 4."
- New: "The constant signal 0 is integer of size 0 (the image of the integer 0) but is not a sign, and its square is 0 ≠ 1: a sign is more than an integer signal of size 0. The constant signal 2 is a sign exactly when K has characteristic 3, where 2 = −1 and 2² = 4 = 1; in every other characteristic it is not (…), and its square 4 is not 1."
- plan.json, the test "signs" of 3.8a: changed to match.

I used both of the reviewer's options:
- The non-example 0 holds in every field. It also tells a sign apart from the plausible wrong definition "an integer signal of size 0": that definition admits 0, because abs(0) ≤ e^0.
- The constant 2 is kept with its characteristic stated, which shows the definition at work in the case the neighbouring Check treats.

Pattern search: I looked for other Checks and statements that make a numerical claim over an arbitrary field K:
- 1.1 Checks "Signs against rates" and "The cut on the product term";
- 3.8 Checks "Characteristic 2" and "Characteristic 3";
- 3.8(d) route ("if 2 = 0 in K, then −1 = 1").

Each of them holds in every characteristic, or names its characteristic. All other numerical Checks are about real numbers: labels, shares, meshes and constants. No other occurrence needed a change.

## C01 — applied

- Summary, headline "The reference folio": "In a live game over any field K, every sign v …" → "In a live game over any field K, for every real ρ ≥ 32, every sign v …".
- This is the hypothesis of 3.8(d): a resolution is a real ρ ≥ 32 (2.3(a)).
- Pattern: the other three headlines either bind ρ already ("for every real ρ ≥ 32", "For a real ρ ≥ 32") or do not use it (the signs headline). In the layers, every section that uses ρ opens with "Fix a resolution ρ" or has ρ among its hypotheses. In plan.json, ρ appears as "rho a resolution" or "rho >= 32". Nothing else needed a change.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.8 Check, constant 0 | every field; ℚ, 𝔽₂, 𝔽₃ | 0 = image of the integer 0, abs(0) = 0 ≤ e^0 = 1, so integer of size 0; 0 ≠ 1 and 0 ≠ −1 in a field (1 ≠ 0); 0² = 0 ≠ 1 | holds in every field; the variant "sign = integer of size 0" admits 0 | F01 |
| 3.8 Check, constant 2 in characteristic 3 | 𝔽₃ | 2 = −1 ∈ {1, −1}; 2² = 4 = 1; integer of size 0 as the image of −1 | a sign, as now stated | F01 |
| 3.8 Check, constant 2 elsewhere | ℚ; 𝔽₂; 𝔽₅ | ℚ: 2 ∉ {1, −1}, 4 ≠ 1. 𝔽₂: 2 = 0 ∉ {1}, 4 = 0 ≠ 1. 𝔽₅: 2 ∉ {1, 4}, 4 ≠ 1. In general 2 = 1 iff 1 = 0, 2 = −1 iff 3 = 0, and 4 = 1 iff 3 = 0 | not a sign; its square is not 1 | F01 |
| 3.8 Check, 1 and (−1)^ω | char 0, 2, 3 | values ±1, images of the integers ±1 with abs ≤ 1 = e^0; in char 2, (−1)^ω = 1 | signs of size 0 in every field | none |
| sign ⟺ v² = 1 (pointwise) | any field | x² − 1 = (x − 1)(x + 1), and a field has no zero divisors | the law v² = 1 of 3.8(a) agrees with the definition on constants 0 and 2 in every characteristic | none |
| Summary, reference-folio headline | ρ = 32; ρ = 31 | ρ = 32 is a resolution (2.3(a)), and 3.8(d) applies; ρ = 31 is not a resolution, and the headline now excludes it, as 3.8(d) does | the headline's hypotheses equal those of 3.8(d) | C01 |
| plan.json "signs" test | the README Check | the same three claims in ASCII | matches | F01 |

## Checks

**plan.json.**
- A scratch validator ran `design.validate_plan` and `design.design_summary` with the worker's interpreter.
- Results: `roundtrip-identical: True`; `validate_plan: []`; `design of PressureLawsAndTaggedPacketsPartVIII: 3 layers, 8 targets, 25 tests, 0 gaps`.

**Dependency check** (`gate --candidate … --only PressureLawsAndTaggedPacketsPartVIII`):

```
candidate: PressureLawsAndTaggedPacketsPartVIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 93 roadmaps, 403 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Section check** (`gate --sections … --name PressureLawsAndTaggedPacketsPartVIII`): exit 1, with 39 findings, all UNRESOLVED. For example:

```
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVIII/README.md:334: PressureLawsAndTaggedPacketsPartVI §3.9: no roadmap has that name
sections: 39 finding(s) against 9fdfac9bf2f3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- Counts: PressureLawsAndTaggedPacketsPartV §2.3 ×6 and §2.4 ×8; PressureLawsAndTaggedPacketsPartVI §1.3 ×6, §1.4 ×5, §1.5 ×1, §1.6 ×3, §2.7 ×1, §3.9 ×4, §3.13 ×5.
- These are the same 39 lines as in the last round and the review's count. This repair changed no *Needs:* line.
- There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- The two suppliers are still only on the board. `roadmaps list` shows no pull request for Part V or Part VI; the only open roadmap of the family is PressureLawsAndTaggedPackets. Neither part is on main.
- The review accepted these lines as true of the tree and raised no finding on them.

**Lean.** A design has no `Suggested.lean`, so nothing was elaborated and no `#check` comparison applies.

**Gate failures listed in the brief:** none.

## Notes for the maintainers

- No name, section id or clause letter that other roadmaps cite changed. Only one Check of 3.8 and one Summary headline changed.
- Ownership against open pull requests: this repair adds no construction, so no new ownership search was needed.

## Beyond the filed text

- The 3.8 Check "Signs" is the design's own; the filed text has no such Check. The repaired Check adds the non-example 0 and the characteristic-3 case of the constant 2.
- The Summary's reference-folio headline now states ρ ≥ 32. The Summary is not a filed section.

## Filed text

none touched
