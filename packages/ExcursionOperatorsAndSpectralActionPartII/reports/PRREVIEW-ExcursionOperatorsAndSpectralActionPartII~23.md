# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review with no changed line in the folder since `a2703e5`: this round read the pull request's title and description as they stand now (the title says 154 declarations, the description twelve Lean files) against the head. Every sentence about this roadmap agrees with the head except one count: #4629 now changes nine of this pull request's READMEs, not eight. Accepted: no finding, one small correction and one format note carried from the previous review, neither blocking; nothing is left for a human to decide.

## C01 — The description says #4629 changes eight of these READMEs; at the two heads it changes nine

The sentence "#4629 changes eight of these READMEs (AbelianSurfacesModularity, AutomorphicFormsOnReductiveGroups, ExcursionOperatorsAndSpectralActionPartII, …)" leaves out PadicHodgeTheory, so a reader planning the rebase of one pull request on the other misses a shared file. Comparing each head with the common merge base `72435ad`, both change `TauCetiRoadmap/PadicHodgeTheory/README.md` (this pull request by 22 added and 3 removed lines, #4629 by 33 added and 1 removed), which makes nine shared READMEs; the description's own generated merge-order list already says under PadicHodgeTheory "Also changed by … #4629". The rest of the sentence holds: a trial merge of the two heads conflicts in two READMEs only, this one and IgusaVarietiesAndTorsionConcentrationPartII, and in this README in exactly two places, the Dependencies of Layer 0 and of Layer 4, where #4629 writes AG2.6.12, AG2.6.13.

The text that would be right: "#4629 changes nine of these READMEs (AbelianSurfacesModularity, AutomorphicFormsOnReductiveGroups, ExcursionOperatorsAndSpectralActionPartII, HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentrationPartII, ModularityAndLanglandsExtensions, PadicHodgeTheory, PeriodsAndSpecialValues and PotentialAutomorphyInfrastructurePartII)". This adds 18 characters to a description of 65,004; no file changes.

## N01 — Sources are still cited by line numbers of a private text extraction

64 lines of the README carry "H26 line N", "HKW22 line N", "FS24 line N", "FU25 line N" or "KAL18 line N" beside the published locators. A reader with the papers cannot find these. For a separate pull request: keep the theorem, section and printed page, and drop the line numbers.

## Deferred findings

- D01 — stands

## Previous findings

- The report on `a2703e5` had no finding (R) and no small correction.
- N01 (format note) — not repaired: 64 lines carry "line N" locators; written again as N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) §§2.4, 3.1, 5.1 *Needs:*, Layer 2, 3 and 5 Dependencies, supplier contract | EndoscopicTransferAndUnitaryTraceComparison §2.18 | yes, heading at this head | yes | finitely many `G(F)`-classes of maximal tori, `F` local of characteristic 0; this README uses `E/ℚ_p` finite |
| §3.2 route and *Needs:*, Layer 3 Dependencies, supplier contract | EndoscopicTransferAndUnitaryTraceComparison §2.22 | yes, heading at this head | yes | supplier README unchanged since `a2703e5` |
| Conventions, §§0.1, 0.3, 3.2, Layer 0 and 3 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §§2.19–2.21 | yes, three headings | yes | supplier README unchanged since `a2703e5` |
| §§1.2, 4.1 *Needs:*, Layer 1 and 4 Dependencies, Scope and ownership | SmoothRepresentationsOfLocalGroups §SR.3a.1 | yes | yes | supplier README unchanged since `a2703e5` |

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| EndoscopicTransferAndUnitaryTraceComparison §2.18 as §§2.4, 3.1, 5.1 consume it (finitely many classes of maximal tori) | `GL₂(ℚ_p)`, `p` odd and `p = 2`; `GL₂(𝔽_2((t)))` | classes ↔ étale quadratic algebras: 1 + 3 = 4, 1 + 7 = 8; Artin–Schreier gives infinitely many | finite in characteristic 0, fails in characteristic 2; supplier and README both assume characteristic 0 | none |
| `weightPushforward_sum_abs_sub_uniform_le` (§2.4(a), whose *Needs:* line the pull request changes) | `sl₂`, `A = ℤ/2`, `m = 1`; general `ℤ/N` | weights `kα`, `k = −2..2`, dimension 5 = 4m+1: even 3, odd 2; `|3/5 − 1/2| + |2/5 − 1/2| = 1/5`; in general ≤ `N/(4m+1)` | holds with `C = N/4`; `1/5 ≤ 1/2` | none |
| Title: "Close 154 declared supplier gaps"; description: 129 become citations, 25 closed by the consumer | the sum; this roadmap's share in the folder's diff against main | 129 + 25 = 154; here 3 labels leave (→ §§2.18, 2.22, 2.19), 11 labels remain | consistent | none |
| Description: "106 new units in 27 supplier roadmaps" | the description's own list of new units, counted | 27 roadmaps; 4+2+3+15+15+1+5+2+1+1+16+7+1+2+1+2+6+1+1+1+1+1+2+7+2+2+4 = 106 | consistent | none |
| Description: "6 contracts stay declared", this roadmap's Kazhdan contract among them | the names listed; the label at the head | 1 + 1 + 2 + 1 + 1 = 6; the label occurs 3 times here | true | none |
| Description: "51 README files and twelve Lean files" | files the head changes against main | 63 files in 51 folders: 51 READMEs, 12 `Suggested.lean`, nothing outside `TauCetiRoadmap/` | true | none |
| Description: #4629 "changes eight of these READMEs … conflicts with this one in two", here "both rewrite the Layer 0 and Layer 4 dependency lines" | READMEs both change against merge base `72435ad`; trial merge of the heads; three-way merge of this README | 9 shared (the 8 named and PadicHodgeTheory); 2 conflicting; 2 hunks here, under Dependencies of Layer 0 and of Layer 4 | "eight" is wrong, the rest true | C01 |
| Description: SmoothRepresentationsOfLocalGroupsPartII "consumes ExcursionOperatorsAndSpectralActionPartII §§0.0, 3.3 and 4.1–4.3 and comes after it in the merge order" | its contract and §3.2 at this head; positions in the merge order | §3.2 is linear independence of characters; positions 214 and 322 | true; the gap on character independence stays declared, 8 occurrences | none |

The rows for the other statements stand as in the previous review, of `a2703e5`.

- The change since `a2703e5`: 0 lines in the folder; the READMEs of EndoscopicTransferAndUnitaryTraceComparison, SmoothRepresentationsOfLocalGroups, HeckeStacksAndLocalShtukas, BunGAndNewtonStrata and SmoothRepresentationsOfLocalGroupsPartII are unchanged too.
- Against `main` the folder differs by 25 replaced lines of the README: no heading, layer or Lean declaration removed, added or retitled; 11 gap labels remain, the 11 of D01.
- Title and description read from the live text (65,004 characters, beyond the quoted cut) against the head: every sentence naming this roadmap (the kept Kazhdan contract, the gap on character independence, #4629, #5059, §2.22 after #4172, the merge-order entry "Also changed by #4629, #5417").
- Cross-roadmap citations resolved: 6 headings (EndoscopicTransferAndUnitaryTraceComparison §§2.18–2.22, SmoothRepresentationsOfLocalGroups §SR.3a.1), BunGAndNewtonStrata §§1.46–1.49 (four headings), SmoothRepresentationsOfLocalGroupsPartII §3.2. Source locators checked: 0 new (no passage changed; the seeded sample falls in no changed passage). Library declarations opened: 0 (the Lean file is unchanged).
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 128 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51; no `set_option`; the one elaborated signature keeps all its binders.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and EndoscopicTransferAndUnitaryTraceComparison (the list by results and headings is empty); nothing shared. No id this README cites is dropped by an open pull request, and none is defined only by an open revision; the conflict with #4629 in this README is stated in the description with its order, and #5417 merges with this head without conflict.

Source independence: changed passages only; 0 passages compared (no line of the folder changed since `a2703e5`); largest share H26, as in the previous reviews; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, with the inner-form map τ_G; it uses the character formula of Hansen–Kaletha–Weinstein (HKW22), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.1.

## Not verifiable

- The description's counts of gap declarations for the whole pull request (129 citations as 107 + 22, 25 closed by the consumer, 28 consumer roadmaps) were not recounted; only the sum in the title, the count of new units in the description's own list, the file counts, the six kept contracts and the sentences about this roadmap were read against the head.
- The description's sentences about the other fifty folders were not read against their files: each folder has a review of its own.
- The description's statements about the heads of #4186, #4189 and #4349 were not checked against their files.

## Source issues

- none

## For the human reviewers

- none
