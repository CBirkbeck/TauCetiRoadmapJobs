# FIX-PKG-NoPatchRuleByDiagonalizationPartVIII~2

Repair of the package of NoPatchRuleByDiagonalizationPartVIII after the review REV-PKG-NoPatchRuleByDiagonalizationPartVIII (head 2aeddcb). The review raised one finding (F01, P2) and one small correction (C01). It raised no format note. Outcome:

- F01 is not actionable in this package. The review itself says the fix round may be unable to act and lists the sequencing for the human reviewers.
- C01 is applied.

Files changed: `packages/NoPatchRuleByDiagonalizationPartVIII/README.md` (seven sentences). `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## F01 (P2) — not actionable in this package: signing the Part VII citations needs NoPatchRuleByDiagonalizationPartVII to be a roadmap the checks can read and to stand before this one in the merge order, which is the acceptance of its design and a merge-order placement

The finding is true as a statement of fact, and I did not dispute any of it:

- The 116 citations of Part VII on 27 Needs lines and Dependencies paragraphs are in the bare form `NoPatchRuleByDiagonalizationPartVII 9.1`. The tools read no edge from that form while Part VII is a board design.
- With the sign, every one of them is unresolved.

No edit of this folder can settle it.

**The signed form gives defects.** I tested it on a scratch copy of the README with only the sign restored before every bare Part VII id (116 replacements on 27 lines: 20 Needs lines and 7 Dependencies paragraphs).
- `gate --sections` reports `sections: 58 finding(s)`, every one of the form `UNRESOLVED: …:824: NoPatchRuleByDiagonalizationPartVII §3.1: no roadmap has that name`.
- The brief makes an `UNRESOLVED:` line a defect of the README. So the review's "smallest change" would replace a missing edge with 58 blocking defects.

**Part VII has no standing the checks can read.**
- `roadmaps list` shows four content pull requests in the family: #7807 (base), #7944 (Part II), #7992 (Part IV) and #8013 (Part VI). None is Part VII.
- `ORDER.txt` holds the base at line 527 and Parts II, VIII, IV, V and VI at lines 550–554. Part VII is not in it.
- Its design is a board pull request whose last commit is FIX-DESIGN~4 at 795e3b0, after REV-DESIGN~3 (needs_changes). It has not been accepted.
- At that head every section cited here exists: 1.1, 2.1, 2.2, 2.4, 3.1–3.3, 4.1–4.3, 5.1, 5.2, 7.1, 8.1, 8.2, 9.1–9.3, 11.1–11.4, 12.1–12.3, 13.1 and 13.2, each heading read. The mathematics of the dependence is therefore not in question, as the review also found.

**The alternative inside this folder is excluded.** Stating Part VII's calculus of records here would plan that roadmap's work a second time:
- projections, refinements, recoding, trimming, cut decks, descriptors, exhibits, catalogs, the expanded deck and the bijection of choices;
- about thirty sections of an accepted design.

The principles forbid this ("what another roadmap plans is imported by name and section, never planned again"), and so does the rule that a package does not re-plan the accepted design. The review does not ask for it either.

**What the package keeps.** The bare form is the board's form for a supplier that is only a board design. DimensionModulesAndDefinableSubspaces, ContinuousRankLatticesAndFiltrationsPartIV and TwistedBundlesAndHermitianPencilsPartIII were ported this way, and their signs were restored once the supplier could be read.

Every bare citation here has the full roadmap name before a single id, separated by `;` (checked: no `NoPatchRuleByDiagonalizationPartVII x.y, z.w` list after one opener). So when the signs are restored, no id can be read as this roadmap's own. Prose citations of Part VII already carry `§`.

**Related change (from C01).** The Summary and the Conventions now call Part VII "the planned NoPatchRuleByDiagonalizationPartVII", as C01 suggests for as long as this finding stands.

**What settles it.** A human decides:
- whether to accept Part VII's design;
- whether the intake then inserts Part VII before this roadmap in the merge order.

After that, the 116 citations take the sign back (`NoPatchRuleByDiagonalizationPartVII §9.1`, one sign per id), which is mechanical.

## C01 (small correction) — applied

Part III is now called planned wherever it is named, and the contracts say where the constant is recorded.

Five Part III mentions changed. Old "NoPatchRuleByDiagonalizationPartIII" → new "the planned NoPatchRuleByDiagonalizationPartIII" in:
- the Check of 12.1;
- the Comparison of 13.1;
- the Scope bullet;
- "Not in this part";
- the contracts bullet, which also says that the constant read in the Check of 12.1 "is the one PlanarPricesInPositiveCharacteristic §2.2(e) records".

The filed citations stay, and so does the subsection heading.

Following the correction's last sentence, Part VII is called "planned" in the Summary and the Conventions.

## Checks

- `lake env lean` on `Suggested.lean` (file unchanged), from the content checkout: seven warnings `declaration uses 'sorry'`, at lines 640, 679, 700, 714, 836, 846 and 854, and no other message.
- `#check @name` comparison: not rerun, because no declaration changed. `signatures.md` lists 0 declarations that look to have lost a section binder.
- Dependency check:

      depcheck: 81 roadmaps, 302 edges, 0 problem(s)

  No UPWARD and no CYCLE line. The edge count is the same as before the edit.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
      sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Section check on the scratch copy with Part VII signed (evidence for F01 only, not applied): `sections: 58 finding(s)`, all `UNRESOLVED … NoPatchRuleByDiagonalizationPartVII §…: no roadmap has that name`.
- Gate failures listed by the brief: none.

## Citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Contracts, From …PartIII (Check of 12.1) | PlanarPricesInPositiveCharacteristic §2.2(e) | open head 031ad26 | yes: "One may take K = 1025^(32768a)·(8a + 1)" in (e), with its Check "The separator constant" | prose; already cited in the Check of 12.1 |
| 12.1 Check, 13.1 Comparison, Scope, Not in this part | NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4, 7.4 | board design 401b81e | yes: 2.4 the class (NS), 3.4 the panel certificate and (PC), 7.4 (CS) with K = 1025^(32768a)·(8a + 1); its 7.3 Check gives 1025^(393216a)·(96a + 1) at shrink 12a | prose only; now "the planned" |
| Summary, Conventions | NoPatchRuleByDiagonalizationPartVII §§1.1–13.2 (as listed) | board design 795e3b0 | yes: all cited headings present | now "the planned"; Needs lines unchanged (F01) |

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Contracts: the constant of Part III §7.4 is that of PP §2.2(e) | shrink a; shrink 12a; a = 1; a = 2 at shrink 12a | PP (e): 1025^(32768a)·(8a + 1); Part III 7.4: the same, at Q = 2a and b = 8a; at shrink 12a: 32768·12 = 393216 and 8·12 = 96, giving 1025^(393216a)·(96a + 1); a = 1: 9·1025^32768; a = 2: log₂ K = 7865435.0416 and log₁₀ K = 2367731.88 | agrees with both suppliers and with the Check of 12.1 | none |
| "planned" for Parts III and VII | ORDER.txt; `roadmaps list` | Part III and Part VII: not in the order, no content pull request; board designs 401b81e and 795e3b0, not accepted | true at this state; same usage as Parts IX and X | none |

## For the maintainer

- **Part VII before this roadmap.** NoPatchRuleByDiagonalizationPartVII must be accepted and placed before this roadmap in the merge order. Its design at 795e3b0 is awaiting the review that follows FIX-DESIGN~4. Until then the scheduler reads no edge from this roadmap to Part VII.
- **Restoring the signs.** When Part VII is an open content pull request or on main, all 116 bare citations take the sign back, in the Needs lines and the Dependencies paragraphs together. The substitution is `NoPatchRuleByDiagonalizationPartVII ([0-9])` → `NoPatchRuleByDiagonalizationPartVII §\1`, with 116 replacements on 27 lines (20 Needs lines and 7 Dependencies paragraphs).
- **Dropping "planned".** The word "planned" for Parts III and VII is dropped when those roadmaps exist.
- **No cited names changed.** No name other roadmaps cite changed. No Lean name changed.

## Beyond the filed text

- The contracts sentence naming PlanarPricesInPositiveCharacteristic §2.2(e) as the record of the separator constant read in the Check of 12.1. The README already cited that section in the same Check.

## Doubts about the filed text

- none new.

## Suspicious passages

- none.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| From Part VII: (G1)–(G10), §5(a)–(b), the name map | Conventions "The calculus of records"; Needs lines | cited: NoPatchRuleByDiagonalizationPartVII, as before. Only "the planned" was added in the Conventions; the Needs lines are unchanged (bare form, F01) |
| §12 (the threshold; Needs "Part III §10 (the constant, for the remark)") | 12.1, Check "The threshold is genuine" | same statement. The Check's citation now reads "the planned NoPatchRuleByDiagonalizationPartIII §7.4" |
| §13 (Needs "Part III §§3(c), 5, 10 (where the classes are closed)") | 13.1, Comparison | same statement. The Comparison now reads "the planned NoPatchRuleByDiagonalizationPartIII §3.4 … §7.4" |
| Not in this part | Scope and ownership, "Not in this part" | same, with "the planned" before Part III |
