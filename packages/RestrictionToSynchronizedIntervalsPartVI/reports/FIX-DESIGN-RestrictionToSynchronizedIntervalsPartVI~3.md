# FIX-DESIGN-RestrictionToSynchronizedIntervalsPartVI~3

This round repairs the design after review REV-DESIGN-RestrictionToSynchronizedIntervalsPartVI~2. The review has one finding, F01 (P2), and no small corrections or format notes. Its "For the human reviewers" item asks for no change. Only `packages/RestrictionToSynchronizedIntervalsPartVI/design/README.md` changed. `design/plan.json` already signed these prerequisites (for example `RestrictionToSynchronizedIntervalsPartIV §3.7`) and is unchanged, and so is `sources.toml`.

## F01 (P2) — applied

On Needs lines and in Dependencies paragraphs, the 58 citation runs (one per supplier and section) of the seven board-only suppliers were signed: "Name a, Name b and Name c" → "Name §§a, b and c", and "Name a" → "Name §a" (1.1: "HyperfiniteLengthCategoriesPartIII §§2.6, 2.7, 2.8, 3.9 and 3.12"). The Conventions, routes, Scope and contracts got 108 further signs.

## What the repair touches, and how it was verified

**The same pattern elsewhere.** The bare form also stood in prose:
- the Conventions bullets *Citations of the family's suppliers*, *Names*, *Orders of magnitude* and the paragraph on winding;
- the routes and Checks of 1.1–1.3, 1.5–1.9, 1.11 and 2.12–2.17;
- `## Scope and ownership`;
- the `### From TauCetiRoadmap.<X>` bullets of the seven suppliers.

All of these now use the same signed form as the README's citations of RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII and PressureLawsAndTaggedPacketsPartIII. A contract bullet now reads, for example, "HyperfiniteLengthCategoriesPartII §§1.1 and 1.2 (…); §2.6 (…); …; §5.14(a), (d), (e) (…)", which matches the style of the RestrictionSpacesOfStations bullets. Sub-clause references inside a bullet's parentheses ("testability 1.2(e)") stay as the RestrictionSpacesOfStations bullets write them. The filed text also cites these suppliers with signs ("Part V §9", "HLC-III §12"), so the signed form follows it more closely.

**Nothing but the signs changed.** The README had 681 lines before and has 681 after, and 91 lines changed. A per-line comparison of the old and new text found, on every changed line:
- the same sequence of section ids (`\d+\.\d+`);
- the same set of roadmap names.

So no id was lost, added or moved to another roadmap, and no statement, hypothesis or route changed. The worker's sign check (`depgraph.sign_problems`, with all twelve names) gives `[]` on the new text.

**Every cited id exists at the supplier and states what is used.** All 29 distinct family ids exist as section headings in the supplier designs on board main 6baf47499:
- HyperfiniteLengthCategories §2.5;
- HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13 and 5.14;
- HyperfiniteLengthCategoriesPartIII §§2.6, 2.7, 2.8, 2.22, 3.9, 3.12, 3.13 and 3.14;
- RestrictionToSynchronizedIntervals §4.11;
- RestrictionToSynchronizedIntervalsPartIII §1.2;
- RestrictionToSynchronizedIntervalsPartIV §3.7;
- RestrictionToSynchronizedIntervalsPartV §§1.4, 2.6, 2.7, 2.8, 2.9 and 2.10.

The review checked the content of these designs at board main 0af6cc8f0, and Part IV's at f25ae0a61. `git diff 0af6cc8f0 origin/main` is empty for the six other design READMEs, and `git diff f25ae0a61 origin/main` is empty for Part IV's. Part IV's accepted §3.7 states (a), membership of pins in MM, and (b), MM(s, x, y, 0) = v(x) × (zone of ker ev(s, y)). These are what 1.1(b) and 1.2 use.

## Checks run

**Dependency check** (the brief's command, with the working tree's `merge-order/ORDER.txt`):

```text
candidate: RestrictionToSynchronizedIntervalsPartVI is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 957 edges, 0 problem(s)
```

The same command with a scratch copy of the board main's `merge-order/ORDER.txt`, which now lists all four family parts this roadmap cites, Part IV included (line 652):

```text
candidate: RestrictionToSynchronizedIntervalsPartVI is not in the merge order yet; checked as if placed after RestrictionToSynchronizedIntervalsPartV (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 962 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Section check** (the brief's command). The two summary lines:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 56 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 56 findings are lines of the form `UNRESOLVED: …README.md:<line>: <Name> §<id>: no roadmap has that name`. None is CYCLE, HELD, NO-NEEDS or UNSECTIONED. Each of the 56 family ids on the Needs lines gives exactly one finding. These names exist only as accepted board designs: none is on the content main and none has an open roadmap pull request (`roadmaps list` shows none). The bare form had given 0 findings only because the checker skipped those citations unread, which is what the finding describes. By supplier, the counts are:
- HyperfiniteLengthCategories: 3;
- HyperfiniteLengthCategoriesPartII: 10;
- HyperfiniteLengthCategoriesPartIII: 21;
- RestrictionToSynchronizedIntervals: 1;
- RestrictionToSynchronizedIntervalsPartIII: 1;
- RestrictionToSynchronizedIntervalsPartIV: 2;
- RestrictionToSynchronizedIntervalsPartV: 18.

| section | findings | citations reported "no roadmap has that name" |
| --- | --- | --- |
| 1.1 | 8 | HyperfiniteLengthCategoriesPartIII §2.6, §2.7, §2.8, §3.12, §3.9; RestrictionToSynchronizedIntervalsPartIV §3.7; RestrictionToSynchronizedIntervalsPartV §2.7, §2.9 |
| 1.2 | 2 | HyperfiniteLengthCategoriesPartIII §3.9; RestrictionToSynchronizedIntervalsPartIV §3.7 |
| 1.3 | 2 | RestrictionToSynchronizedIntervalsPartV §1.4, §2.9 |
| 1.5 | 2 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §1.1 |
| 1.6 | 4 | HyperfiniteLengthCategoriesPartII §4.13; HyperfiniteLengthCategoriesPartIII §2.8, §3.14; RestrictionToSynchronizedIntervalsPartV §2.9 |
| 1.7 | 2 | HyperfiniteLengthCategoriesPartII §4.13; HyperfiniteLengthCategoriesPartIII §3.13 |
| 1.8 | 8 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §1.1, §1.2, §2.6, §2.7, §3.8, §4.12, §5.14 |
| 1.9 | 2 | HyperfiniteLengthCategories §2.5; RestrictionToSynchronizedIntervalsPartIII §1.2 |
| 1.11 | 3 | HyperfiniteLengthCategoriesPartIII §3.13, §3.9; RestrictionToSynchronizedIntervalsPartV §2.9 |
| 2.12 | 3 | HyperfiniteLengthCategoriesPartIII §2.8, §3.12, §3.14 |
| 2.13 | 5 | HyperfiniteLengthCategoriesPartIII §2.8, §3.12; RestrictionToSynchronizedIntervalsPartV §2.10, §2.7, §2.9 |
| 2.14 | 5 | RestrictionToSynchronizedIntervals §4.11; RestrictionToSynchronizedIntervalsPartV §2.6, §2.7, §2.8, §2.9 |
| 2.15 | 4 | HyperfiniteLengthCategoriesPartIII §2.8, §3.12; RestrictionToSynchronizedIntervalsPartV §2.10, §2.9 |
| 2.16 | 2 | RestrictionToSynchronizedIntervalsPartV §2.10, §2.9 |
| 2.17 | 4 | HyperfiniteLengthCategoriesPartIII §2.7, §3.14, §3.9; RestrictionToSynchronizedIntervalsPartV §2.9 |

**The same check once the suppliers are on main (simulation).** I made a scratch shared clone of the content checkout and committed the seven supplier design READMEs from board main into it as `TauCetiRoadmap/<Name>/README.md`. The section check reads the clone at its HEAD. Two runs:
- Run on this README: `sections: 0 finding(s) against dbb483d6e0a6`. Every one of the 56 citations resolves.
- Negative control: a copy with `RestrictionToSynchronizedIntervalsPartIV §3.7` on the Needs line of 1.1 changed to `§3.99` gives exactly `UNRESOLVED: …README.md:105: RestrictionToSynchronizedIntervalsPartIV §3.99: not in the README` (1 finding).

So each signed id is now read and checked against its supplier. The 56 lines are what remains while the family designs are off main, and they are not a defect of the README. The design-stage repair runs no section check. I deleted the scratch clone afterwards.

A design has no `Suggested.lean`, so there was no `#check` comparison to run. The brief lists no gate failures.

## Adversarial pass on the changed text

No statement, hypothesis, convention or Check changed: only the citation form did. The pass therefore checks the citations, not the mathematics.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| All 91 changed lines | Per-line comparison of the old and new text | Section-id sequences identical on 91 of 91 lines; roadmap-name sets identical on 91 of 91 | No id dropped, added or re-attributed | Signs only |
| Needs lines of 1.1–1.3, 1.5–1.9, 1.11, 2.12–2.17 | The section check on the content main; then on a simulated main holding the seven designs | Family ids read by the checker: 0 before (bare form skipped), 56 now (8, 2, 2, 2, 4, 2, 8, 2, 3, 3, 5, 5, 4, 2 and 4 per line). Findings: 56 "no roadmap has that name" on main, 0 on the simulated main | Every edge is now read and resolves at the supplier | Signs only |
| Negative control | The Needs line of 1.1 with §3.7 → §3.99 on the simulated main | 1 finding, "§3.99: not in the README" | The checker really checks the signed ids | None (scratch copy) |
| Merged runs such as "§§2.6, 2.7, 2.8, 3.9 and 3.12" | `depgraph.sign_problems` with all 12 names and own = this roadmap | `[]` on the new text | No id is read as this roadmap's own (its ids are 1.1–1.11 and 2.12–2.17) | None |
| Dependency direction | Depcheck with the branch ORDER and with the board main's ORDER | 957 edges, 0 problems; 962 edges, 0 problems, placed after RestrictionToSynchronizedIntervalsPartV | No UPWARD or CYCLE line | None |
| Cited content | 29 distinct family ids against the supplier designs on board main 6baf47499 | 29 of 29 headings present. Design diffs since the review's reads: empty (6 at 0af6cc8f0, Part IV at f25ae0a61) | The review's content verification still holds | None |

## Notes for the maintainer

- **Part IV is accepted.** RestrictionToSynchronizedIntervalsPartIV's design is now on board main, at line 652 of its `merge-order/ORDER.txt`. That settles what the round-2 repair left open under its F01 (the acceptance and placement of Part IV). With the board main's order, the dependency check places this roadmap after RestrictionToSynchronizedIntervalsPartV.
- **The package stage will meet these 56 lines.** The 56 UNRESOLVED lines stay until the seven family suppliers reach the content main or open roadmap pull requests. The design-stage repair runs no section check, but the package gate does. It refuses "no roadmap has that name" for suppliers that exist only as board designs, so the package should be scheduled after the family is ported, or the gate should hold rather than refuse. Going back to the bare form would only hide the edges again.
- **Nothing other roadmaps cite changed.** No section id, heading, Lean name or statement changed.
- **Ownership against open pull requests was not rechecked.** This round changes no ownership. The review's overlap check found no second owner.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §§1–17 | 1.1–1.11, 2.12–2.17 | same: only the sign of the supplier citations on the Needs lines, in the routes and in the Checks changed. The statements are untouched, and the filed text itself cites these suppliers with signs ("Part IV §7(a)", "Part V §9", "HLC-III §12") |
| §18 | Comparison with the manuscripts | none touched |

## Beyond the filed text

Nothing added this round.
