# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review with no changed line in the folder since `90aa369`: this round read the pull request's title and description, as they stand now, against the head. Every sentence of the description about this roadmap agrees with the head; the list of READMEs in which #4629 conflicts with this pull request, now nine, is the nine that a comparison of the two heads gives, and in this README the conflict is exactly the two dependency lines the description names. Accepted: no finding, no small correction, one format note carried from the previous review (not blocking); nothing is left for a human to decide.

## N01 — Sources are still cited by line numbers of a private text extraction

64 lines of the README carry "H26 line N", "HKW22 line N", "FS24 line N", "FU25 line N" or "KAL18 line N" beside the published locators. A reader with the papers cannot find these. For a separate pull request: keep the theorem, section and printed page, and drop the line numbers.

## Deferred findings

- D01 — stands

## Previous findings

- The report on `90aa369` had no finding (R) and no small correction.
- N01 (format note) — not repaired: 64 lines carry "line N" locators; written again as N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) §§2.4, 3.1, 5.1 *Needs:*, Layer 2, 3 and 5 Dependencies, supplier contract | EndoscopicTransferAndUnitaryTraceComparison §2.18 | yes, heading at this head | yes | finitely many `G(F)`-classes of maximal tori, `F` local of characteristic 0; this README uses `E/ℚ_p` finite |
| §3.2 route and *Needs:*, Layer 3 Dependencies, supplier contract | EndoscopicTransferAndUnitaryTraceComparison §2.22 | yes, heading at this head | yes | compact closure of `T(F)_Ω` for every maximal torus; this README uses elliptic `T` and `Ω = supp f` |
| Conventions, §§0.1, 0.3, 3.2, Layer 0 and 3 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §§2.19–2.21 | yes, three headings | yes | unchanged in the folder and in the supplier since `90aa369` |
| §§1.2, 4.1 *Needs:*, Layer 1 and 4 Dependencies, Scope and ownership | SmoothRepresentationsOfLocalGroups §SR.3a.1 | yes | yes | compact and cuspidal representations, admissibility of irreducibles; supplier's folder unchanged since `90aa369` |

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| EndoscopicTransferAndUnitaryTraceComparison §2.22 as §3.2 consumes it (the `t` with `O_t(f) ≠ 0` have compact closure in `T`) | `SL₂(ℚ_p)`, split `T`, `Ω = SL₂(ℤ_p)`; `GL₂(ℚ_p)`, elliptic `T = L^×`, `Ω = GL₂(ℤ_p)` | `diag(a, a⁻¹)` meets `Ω` iff `a + a⁻¹ ∈ ℤ_p` iff `a ∈ ℤ_p^×`: `T_Ω = T(ℤ_p)`; `x ∈ L^×` meets `Ω` iff trace integral and norm a unit: `T_Ω = O_L^×` | compact in both, though `L^×` is not compact: the statement is not vacuous for elliptic tori with centre | none |
| Description: #4629 "conflicts with this pull request in nine of these READMEs", and in this one "both rewrite the Layer 0 and Layer 4 dependency lines" | the nine names against the comparison of the two heads; a three-way merge of this README (main, this head, the head of #4629) | 9 named, 9 conflicting, same names; 2 conflict hunks, in the Dependencies of Layer 0 and of Layer 4; #4629 writes §§AG2.6.12, AG2.6.13 for AG2.6 there | true | none |
| Description: SmoothRepresentationsOfLocalGroupsPartII "consumes ExcursionOperatorsAndSpectralActionPartII §§0.0, 3.3 and 4.1–4.3 and comes after it in the merge order" | its supplier contract and §3.2 on main; positions in the merge order | contract names §0.0, §3.3, §§4.1–4.3; §3.2 is independence of characters of pairwise non-isomorphic irreducible admissible representations; positions 214 and 320 | true; the gap on character independence stays declared, 8 occurrences | none |
| Description: "README files (51) and seven Lean files"; "7 contracts stay declared and gain one sentence" | diff of the head against main; the seven named contracts | 58 files in 51 folders, 51 READMEs, 7 Lean files, nothing outside `TauCetiRoadmap/`; 1 + 1 + 1 + 2 + 1 + 1 = 7, this roadmap's Kazhdan contract among them, 3 occurrences of its label at the head | true | none |

The rows for the other statements stand as in the previous review, of `90aa369`.

- The change since `90aa369`: 0 lines in the folder. Of the suppliers this README cites, EndoscopicTransferAndUnitaryTraceComparison changed in 3 lines (a layer name of AdelicAlgebraicGroups, section ids of EtaleCohomologyFoundations, none in §§1.3–2.22 as cited here) and BunGAndNewtonStrata in 6 *Needs:* lines (ModularCurves §0E written §0.5; none in §§1.46–1.49); SmoothRepresentationsOfLocalGroups is unchanged.
- Against `main` the folder differs by 25 replaced lines of the README, as at `90aa369`: no heading, layer or Lean declaration removed, added or retitled; 11 gap labels remain, the 11 of D01.
- Title and description read from the live text (64,083 characters, beyond the quoted cut) against the head: "113" in the title and the opening paragraph, 95 + 18; the Kazhdan contract kept with one sentence; the gap on character independence kept to avoid a two-way citation; the conflict with #4629 and its stated order; the lines shared with #5059 (on main, merged in: *Needs:* of §§2.4 and 5.1, Layer 1, 2 and 5 Dependencies, a paragraph of Scope and ownership); §2.22 as the section on compact support, after §§2.18–2.21 (five headings at this head, §2.17 being the section on twisted weighted orbital terms); the new-units row "EndoscopicTransferAndUnitaryTraceComparison §§2.18–2.22". All true.
- Cross-roadmap citations resolved: 6 headings (EndoscopicTransferAndUnitaryTraceComparison §§2.18–2.22, SmoothRepresentationsOfLocalGroups §SR.3a.1), BunGAndNewtonStrata §§1.46–1.49 (four headings) and SmoothRepresentationsOfLocalGroupsPartII §3.2 with its contract on this roadmap. Source locators checked: 0 new (no passage changed; the seeded sample falls in no changed passage). Library declarations opened: 0 (the Lean file is unchanged).
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51; no `set_option`; the one elaborated signature keeps all its binders.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and EndoscopicTransferAndUnitaryTraceComparison (the list by results and headings is empty); nothing shared. No id this README cites is dropped by an open pull request, and none is defined only by an open revision; the conflict with #4629 in this README is stated in the description with its order, and #5417 merges with this head without conflict.

Source independence: changed passages only; 0 passages compared (no line of the folder changed since `90aa369`); largest share H26, as in the previous reviews; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, with the inner-form map τ_G; it uses the character formula of Hansen–Kaletha–Weinstein (HKW22), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.1.

## Not verifiable

- The description's counts for the whole pull request (85 new units in 26 suppliers, 27 consumer roadmaps, 95 citations, 18 declarations closed by the consumer) were not recounted; only the file counts, the seven kept contracts and the sentences about this roadmap were read against the head.
- The description's sentences about the other fifty folders were not read against their files: each folder has a review of its own.
- The description's statements about the heads of #4186, #4189, #4349, #4396 and #4628, and that #4629 merges with `main` without conflict, were not checked against their files.

## Source issues

- none

## For the human reviewers

- none
