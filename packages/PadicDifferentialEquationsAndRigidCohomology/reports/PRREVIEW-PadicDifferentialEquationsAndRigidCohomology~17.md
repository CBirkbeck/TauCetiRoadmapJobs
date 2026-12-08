# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `30a5c54`, whose review had no finding, so this round reads the pull request's title and description against this head and re-resolves the folder's four citations of PadicPeriodRings against the supplier, which did change. The citations still point to the sections that state the period rings and the functors `D_cris`, `D_st`, `D_dR`, and the description's migration table gives exactly the translation this folder applies. No finding, no small correction and no format note; nothing is left for a human to decide beyond the recorded decision on the supplier's numbering, which was applied.

## Previous findings

- none: the previous report, of `30a5c54`, has no finding, small correction or format note; its two repaired points (the PadicPeriodRings citations, the description's sentence on consumer repairs) still hold at this head.

## Verified sound

| Statement or passage | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| RD.7.21, hypothesis bullet and *Needs:* (README lines 13823, 13834), citation "PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4" | Each cited section against the supplier's headings and §6.1 at this head; base fields `K = ℚ_p`, `L = ℚ_p(√−p)` | Supplier: Layer 3 = 3 sections (de Rham), Layer 5 = 6 (crystalline, maximal, semistable, topologies), Layer 6 = 3 (functors), Layer 7 = 4; §6.1 defines `D_cris`, `D_st` over `K₀`, `D_dR` over `K`, any complete discretely valued `K` with perfect residue field; `L₀ = ℚ_p` | All 16 sections exist with these subjects; none |
| Description's migration table, rows for old §§4.1–4.3 | Old citation in this folder on main (`§§4.1–4.3`, four places) translated by the table | Table: §4.1 → §§3.1–3.3, 5.1–5.6; §4.2 → §§6.1–6.3; §4.3 → §§7.1–7.4; union = the list at README lines 13823, 13834, 14184, 14617 | Equal; none |
| Description: "eight layers with 42 numbered sections" | Count of `###` sections per layer of the supplier at this head | 6 + 9 + 8 + 3 + 3 + 6 + 3 + 4 = 42; layers 0–7 = 8, titles as the description lists them | Equal; none |
| Description: "Suggested.lean changes in the complete PR remain documentation only", for this folder | Diff of the folder against the merge base `e13c39f` | 9 lines (4 insertions, 5 deletions), all in the README, all section numbers in four citations; `Suggested.lean` unchanged | Agrees; none |

The rows for untouched statements stand as in the previous review, of `30a5c54`.

- Folder change since `30a5c54`: 0 lines. Record: 8 layers at the merge base and at the head; 0 headings and 0 Lean declarations removed, retitled or added.
- Supplier change since `30a5c54` (PadicPeriodRings README, 116 lines): no heading added, removed or renumbered; §6.1 read at this head. Cross-roadmap citations resolved: 4 citations, 16 sections.
- Source locators: the folder's diff is empty and the seeded sample falls in no changed passage; 0 checked.
- Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, 0 errors, no other message.
- Automatic checks: all passed at this head. Dependency check: "depcheck: 46 roadmaps, 183 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Changes outside the folder: 48 files, all in the other roadmap folders this pull request revises (each has its own review); none elsewhere.
- Overlap data: no id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none; main has not changed this folder since the merge base, so the folder's part merges without conflict.
- The pull request's text: title and description read against the folder's change and this head. The description states that consumer citations are migrated and gives the translation; for this folder that is the whole change. No sentence contradicted, no change of this folder left unstated.

Overlap check: read PadicPeriodRings (headings and §6.1 at this head), PadicHodgeTheory, CrystallineCohomology, PadicDifferentialEquationsAndRigidCohomologyPartII; the period rings and the functors `D_cris`, `D_st`, `D_dR` are owned by PadicPeriodRings (Layers 3, 5–7) and only cited here; nothing else shared.

Source independence: changed passages only; 0 changed passages since `30a5c54`, compared with 0 sources, no prose added; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (local monodromy 2001, finiteness 2002, p-adic Weil II 2002); the target RD.7.21, whose citations this pull request changes, is Proposition 5.23 of Fresán–Sabbah–Yu, Hodge theory of Kloosterman connections, on the p-adic realisation of Kloosterman moments. Rests on the README and its source list.

## Not verifiable

- Fresán–Sabbah–Yu, Proposition 5.23, and Mieda's theorems, cited by RD.7.21: not among the texts held for this roadmap; the change alters no locator into them, so they were not fetched.
- The description's statements about its own validation runs, its audit of other open pull requests and AI assistance: provenance, not checkable from the head.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers of PadicPeriodRings was applied: this folder's four citations were checked against the new numbering by subject, and the numbers of main were not asked for.
