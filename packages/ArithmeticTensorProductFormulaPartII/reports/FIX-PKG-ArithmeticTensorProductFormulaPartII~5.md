# FIX-PKG-ArithmeticTensorProductFormulaPartII~5

Repair of the review REV-PKG-ArithmeticTensorProductFormulaPartII~4 (one finding, F01; no small corrections or format notes).

## F01 (P2) — applied

**Verified.** Twelve statements of dependency cited the base roadmap ArithmeticTensorProductFormula with a bare id after the roadmap's name, with no `§` sign: seven `*Needs:*` lines (2.1, 3.1, 3.2, 5.4, 7.4, 9.1, 9.2) and five `### Dependencies` paragraphs (Layers 2, 3, 5, 7, 9). A search of the README for a CamelCase name followed by a bare id found no other line with this form, for this supplier or any other. The bare form was a workaround the package used while the base was only a board package, which the section check could not read. The base is now in an open pull request. The section check reads it there (its output below names #7719 at 901d7f4), so the reason for the workaround no longer holds. All the cited sections exist at that head: §§1.1, 1.2, 1.3, 2.1, 2.2, 2.3, 2.4, 3.1, 7.4, 9.1, 9.3, 9.5 and 11.5.

**What changed (old → new).** For example, "ArithmeticTensorProductFormula 9.1; ArithmeticTensorProductFormula 9.3; ArithmeticTensorProductFormula 9.5; ArithmeticTensorProductFormula 11.5" → "ArithmeticTensorProductFormula §§9.1, 9.3, 9.5 and 11.5". A single id now reads "ArithmeticTensorProductFormula §7.4" or "§11.5". The same change was made on all twelve lines. The ids and suppliers are the same, and so is every own need.

**The pattern elsewhere.** Other suppliers were already cited with signs. Prose citations of the base (routes, Checks, Scope, contracts) already carried `§`. The `*Needs:*` lines that cite "StandardDistributions Layer 11 (its section on …, which this roadmap adds)" are layer citations of an addition that has not been applied yet. They have a sign (`Layer`), and the section check would not resolve a `§` id there before the addition is applied, so they stay as they are. The prose shorthand "§2.2(b) there" and "§2.3(c) there" in 3.1 and 3.2 is not on a dependency line, and this roadmap has no §2.2 or §2.3, so it is unchanged.

## Adversarial pass on the changed text

The change is citation form only. No statement, hypothesis, Check or example changed. The table records what each changed line cites, as the tools read it after the change.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 2.1 Needs and Layer 2 Dependencies | edges read by the section check | before: base edges 9.1, 9.3, 9.5, 11.5 (bare, name before each); after: the same four ids under one `§§` | 0 findings; same edges; own §§1.4, 1.5 unchanged | signs added |
| 3.1 / 3.2 Needs and Layer 3 Dependencies | own ids 3.1 and 2.1 also exist here | after: 3.1 → base §§2.2, 3.1; 3.2 → own 3.1 and base §§2.1, 2.3, 2.4, plus ArithmeticTensorPrices §§8.1–8.4 | no base id read as one of this roadmap's own (0 UNRESOLVED or CYCLE) | signs added; ", and" closes the base list before the next roadmap |
| 5.4 Needs and Layer 5 Dependencies | own 7.4 exists | base §7.4 (soft maximum, clause (m)) versus own 7.4 (one-row formula) | read as the base's, no cycle 5.4 → 7.4 → … → 5.4 | sign added |
| 7.4 Needs and Layer 7 Dependencies | base §11.5 exists at #7719 | heading "11.5 Determination of a measure by its hinge integrals" at the head | resolves | sign added |
| 9.1 / 9.2 Needs and Layer 9 Dependencies | own 1.1–1.3 exist | base §§1.1, 1.3 (9.1) and §§1.2, 1.3 (9.2) versus own 1.1–1.3 (the measures ν_t, Λ) | read as the base's (depcheck 0 problems, sections 0 findings) | signs added |

## Checks run

- `lake env lean packages/ArithmeticTensorProductFormulaPartII/Suggested.lean`, run from the content checkout: exit 0. There are ten warnings, each `declaration uses sorry`, at lines 92, 102, 113, 141, 245, 254, 305, 410, 431 and 451, and no errors. `Suggested.lean` is unchanged this round, so no `#check @name` comparison was needed. No Lean name was added or removed.
- Dependency check (`gate --depcheck … --movable`): exit 0.

```text
depcheck: 73 roadmaps, 267 edges, 0 problem(s)
```

- Section check (`gate --sections`): exit 0.

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at 901d7f4); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against dc5b74c88388 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` on the README lists two leads: StandardDistributions §11.6 (README line 78) and §3.11 (line 225). These are the two supplier additions of this package (`additions.json`), which are not applied to main yet, so the leads are expected. They are the same two the worker found before this round.

## Supplier citation changed

Only the form of these citations changed. The sections cited are the same, and so is what is used of them. Each row was checked at the base's open head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ArithmeticTensorProductFormula §§9.1, 9.3, 9.5 and 11.5 | yes, #7719 | yes | headings 9.1 Bose densities, 9.3 positivity/scaling/splitting/integrability, 9.5 hinge integrals, 11.5 determination by hinge integrals |
| 3.1 | ArithmeticTensorProductFormula §§2.2 and 3.1 | yes, #7719 | yes | layouts and local matrices; views |
| 3.2 | ArithmeticTensorProductFormula §§2.1, 2.3 and 2.4 | yes, #7719 | yes | tariffs; prices at a tariff; nonarchimedean tariffs |
| 5.4 | ArithmeticTensorProductFormula §7.4 | yes, #7719 | yes | soft maxima at large width and countable soft maxima |
| 7.4 | ArithmeticTensorProductFormula §11.5 | yes, #7719 | yes | determination of a measure by its hinge integrals (clause (7)) |
| 9.1 | ArithmeticTensorProductFormula §§1.1 and 1.3 | yes, #7719 | yes | Gaussian width; its laws |
| 9.2 | ArithmeticTensorProductFormula §§1.2 and 1.3 | yes, #7719 | yes | Gaussian formula of the first intrinsic volume; laws of the width |

## For the maintainer

- The base is now cited in the signed form throughout, which is the form the filed text uses ("ArithmeticTensorProductFormula (Part I) §§…"). This roadmap depends on the base's open pull request, as it did before this round. No name that other roadmaps cite changed.
- No other file of the package changed this round: `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the additions are all as they were.

## Filed text

The change touches only the dependency lines of the sections that carry these filed sections. No statement changed.

| Filed section (board issue 40700) | Where now | Result |
| --- | --- | --- |
| §2 | 2.1 | same; its Needs line and the Layer 2 Dependencies cite the base with `§§`, as the filed text does |
| §3 | 3.1, 3.2 | same; dependency lines signed |
| §5 | 5.4 | same; dependency lines signed |
| §7 | 7.4 | same; dependency lines signed (ArithmeticTensorProductFormula §11.5, as corrected under F01 of the previous round) |
| §9 | 9.1, 9.2 | same; dependency lines signed |

The filed correction F02 of the previous round (6.3(c), f(1) = 1) is untouched and stays `corrected: F02`.

## Beyond the filed text

Nothing added this round.
