# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4856 at a2703e5)

**Verdict:** accepted

**Summary.** An incremental re-review with no changed line in the folder since `6844336`: this round read the pull request's title and description, as they stand now (the title says 149 declarations, the description six kept contracts and eight Lean files), against the head. Every sentence of the description about this roadmap agrees with the head; #4629 now conflicts with this pull request in two READMEs, as the description says, and in this README the conflict is exactly the two dependency lines it names. Accepted: no finding, no small correction, one format note carried from the previous review (not blocking); nothing is left for a human to decide.

## N01 — Sources are still cited by line numbers of a private text extraction

64 lines of the README carry "H26 line N", "HKW22 line N", "FS24 line N", "FU25 line N" or "KAL18 line N" beside the published locators. A reader with the papers cannot find these. For a separate pull request: keep the theorem, section and printed page, and drop the line numbers.

## Deferred findings

- D01 — stands

## Previous findings

- The report on `6844336` had no finding (R) and no small correction.
- N01 (format note) — not repaired: 64 lines carry "line N" locators; written again as N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) §§2.4, 3.1, 5.1 *Needs:*, Layer 2, 3 and 5 Dependencies, supplier contract | EndoscopicTransferAndUnitaryTraceComparison §2.18 | yes, heading at this head | yes | finitely many `G(F)`-classes of maximal tori, `F` local of characteristic 0; this README uses `E/ℚ_p` finite |
| §3.2 route and *Needs:*, Layer 3 Dependencies, supplier contract | EndoscopicTransferAndUnitaryTraceComparison §2.22 | yes, heading at this head | yes | compact closure of `T(F)_Ω` for every maximal torus; text of the section unchanged since `6844336` |
| Conventions, §§0.1, 0.3, 3.2, Layer 0 and 3 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §§2.19–2.21 | yes, three headings | yes | the supplier changed elsewhere since `6844336` (new units in Layers 4, 6, 11; none in §§2.16–2.22) |
| §§1.2, 4.1 *Needs:*, Layer 1 and 4 Dependencies, Scope and ownership | SmoothRepresentationsOfLocalGroups §SR.3a.1 | yes | yes | the supplier's changes since `6844336` all lie after Layer SR.3a |

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| EndoscopicTransferAndUnitaryTraceComparison §2.22 as §3.2 consumes it (the `t` with `O_t(f) ≠ 0` have compact closure in `T`) | `G = T` a torus; `GL₂(ℚ_p)`, elliptic `T = L^×`, `Ω = GL₂(ℤ_p)` | `T_Ω = Ω ∩ T(F)`, `O_t(f) = f(t)`; `x ∈ L^×` meets `Ω` iff trace integral and norm a unit: `T_Ω = O_L^×` | compact in both, though `L^×` is not compact | none |
| Title: "Close 149 declared supplier gaps"; description: 128 become citations, 21 closed by the consumer | the sum; this roadmap's share in the folder's diff against main | 128 + 21 = 149; here 3 labels leave (elliptic-torus-representatives, bounded-elliptic-orbital-integrals, stable-orbital-inversion-duality → §§2.18, 2.22, 2.19), 11 labels remain | consistent | none |
| Description: "6 contracts stay declared and gain one sentence", this roadmap's Kazhdan contract among them | the names listed under the kept gaps; the contract at the head | 1 + 1 + 2 + 1 + 1 = 6; the label occurs 3 times here, its contract says what §§2.20–2.21 state and that it is for the tempered-character kernel and the cuspidal splitting | true | none |
| Description: "51 README files and eight Lean files" | files the head changes against main | 59 files in 51 folders: 51 READMEs, 8 `Suggested.lean`, nothing outside `TauCetiRoadmap/` | true | none |
| Description: #4629 "changes eight of these READMEs … conflicts with this one in two", here "both rewrite the Layer 0 and Layer 4 dependency lines" | READMEs both change; trial merge of the two heads; three-way merge of this README | 8 shared, the 8 named; 2 conflicting (this one and IgusaVarietiesAndTorsionConcentrationPartII); 2 hunks here, under Dependencies of Layer 0 and of Layer 4; #4629 writes AG2.6.12, AG2.6.13 | true | none |
| Description: SmoothRepresentationsOfLocalGroupsPartII "consumes ExcursionOperatorsAndSpectralActionPartII §§0.0, 3.3 and 4.1–4.3 and comes after it in the merge order" | its contract and §3.2 at this head; positions in the merge order | contract names §0.0, §3.3, §§4.1–4.3; §3.2 is linear independence of characters; positions 214 and 320 | true; the gap on character independence stays declared, 8 occurrences | none |

The rows for the other statements stand as in the previous review, of `6844336`.

- The change since `6844336`: 0 lines in the folder. Of the suppliers this README cites, EndoscopicTransferAndUnitaryTraceComparison and SmoothRepresentationsOfLocalGroups gained units and list entries, none inside §§2.18–2.22 or Layer SR.3a; HeckeStacksAndLocalShtukas changed in 2 lines; BunGAndNewtonStrata §§1.46–1.49 keep their headings.
- Against `main` the folder differs by 25 replaced lines of the README: no heading, layer or Lean declaration removed, added or retitled; 11 gap labels remain, the 11 of D01.
- Title and description read from the live text (about 66,000 characters, beyond the quoted cut) against the head: the title's 149; six kept contracts; eight Lean files; the gap on character independence kept to avoid a two-way citation; the conflict with #4629 and its stated order; the lines shared with #5059; §2.22 as the section on compact support after §§2.18–2.21, §2.17 being the section on twisted weighted orbital terms; the new-units row "EndoscopicTransferAndUnitaryTraceComparison §§2.18–2.22". All true.
- Cross-roadmap citations resolved: 6 headings (EndoscopicTransferAndUnitaryTraceComparison §§2.18–2.22, SmoothRepresentationsOfLocalGroups §SR.3a.1), BunGAndNewtonStrata §§1.46–1.49 (four headings) and SmoothRepresentationsOfLocalGroupsPartII §3.2 with its contract on this roadmap. Source locators checked: 0 new (no passage changed; the seeded sample falls in no changed passage). Library declarations opened: 0 (the Lean file is unchanged).
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51; no `set_option`; the one elaborated signature keeps all its binders.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and EndoscopicTransferAndUnitaryTraceComparison (the list by results and headings is empty); nothing shared. No id this README cites is dropped by an open pull request, and none is defined only by an open revision; the conflict with #4629 in this README is stated in the description with its order, and #5417 merges with this head without conflict.

Source independence: changed passages only; 0 passages compared (no line of the folder changed since `6844336`); largest share H26, as in the previous reviews; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, with the inner-form map τ_G; it uses the character formula of Hansen–Kaletha–Weinstein (HKW22), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.1.

## Not verifiable

- The description's counts for the whole pull request (106 new units in 27 suppliers, 28 consumer roadmaps, 107 + 21 citations, 21 declarations closed by the consumer) were not recounted; only the sum in the title, the file counts, the six kept contracts and the sentences about this roadmap were read against the head.
- The description's sentences about the other fifty folders were not read against their files: each folder has a review of its own.
- The description's statements about the heads of #4186, #4189 and #4349 were not checked against their files.

## Source issues

- none

## For the human reviewers

- none
