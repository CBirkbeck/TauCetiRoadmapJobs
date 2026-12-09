# Review of GanGrossPrasadUnitaryGroups (pull request #4352 at 22651bd)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since the head last reviewed (`2279c5e`); this round read the pull request's title and description against the head. They describe this folder's change correctly: one sentence of the downstream-consumers list now says "momentum map geometry", and no statement, locator, layer or Lean declaration changes. No finding; one small correction and one format note, both about untouched text and neither blocking. Two points are left for a human to decide.

## C01 — Untouched text: the consumer entry for QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups names a label "G8" and a section §7.4 that the consumer does not use

Carried from the previous review, not repaired and not part of the rename. In `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/README.md`, the third bullet of "Downstream consumers" (line 1399) and the closing sentence of §2.7 ("the microlocal G8 obligation", line 410) send a reader to "G8" of the consumer. That roadmap's README at this head contains no "G8", and it cites this roadmap for §§2.6, 2.7, 3.3, 4.2, 5.1a and 6.2 (in its §4.5, §6.1, §6.3, §9.1 and its scope paragraph), never for §7.4. A reader following the pointer finds nothing.

This needs no action in this pull request. The open pull request "Close 53 declared supplier gaps of the automorphic forms and representations roadmaps" rewrites the same bullet: at its head the bullet drops "G8" and "§7.4" and lists §§2.6, 2.7, 2.7a, 3.3, 3.11a, 4.2, 5.1a and 6.2, while keeping "moment-map geometry" (and "G8" in §2.7). The two heads conflict on this one line. The description already states the order ("they can go first … I will merge main here and reapply the rename to their lines"), so after that merge the only edit left here is "moment-map geometry" → "momentum map geometry" in the rewritten bullet.

## N01 — Untouched text: source locators in the README end with a line number of a private text extraction

Locators such as "Theorem 7.2.1, p. 181, bp-arch line 6813–6814" in §3.3, and "ggp line 2229" in §2.6, carry a trailing "<source> line N" that only someone holding the same text extraction can resolve. The theorem, section and printed page already given suffice; the trailing line references would be dropped when the roadmap is next revised.

## Previous findings

- none: the previous review (of `2279c5e`) had no finding; its small correction and its format note are carried as C01 and N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed sentence (against the base): this roadmap "does not supply … momentum map geometry" to the microlocal consumer | "moment"/"momentum" in this folder; the term in the consumer at head | Folder: 1 occurrence (README line 1399), 0 in `Suggested.lean`; consumer: 6 "momentum map", 0 "moment map" | True; term uniform | none |
| §2.6 multiplicity ≤ 1, with its non-example Check (cited by the changed line), in the convention `Hom_H(π_V ⊗ π_W, ν)`, r = 0, ν = 1 | U(2) standard restricted to U(1): weights 0, 1; π_W of weight 1, of weight −1 | weight 1: tensor weights 1, 2, invariants 0; weight −1: tensor weights −1, 0, invariants 1 | Check true (0); bound 1 attained, not exceeded | none |
| Description: "Only comments change in the Suggested.lean files" | Changed lines of the three `Suggested.lean` files of the pull request | 13 removed, 13 added, all in docstrings or comments; this folder's `Suggested.lean`: 0 | True | none |
| Description: "Every renamed heading keeps its old link anchor"; "without a hyphen" | Added heading lines, added anchor lines, added "momentum-map" | 11 headings, 11 anchors (8 with "moment-map"); 0 "momentum-map"; none in this folder | True | none |
| Description: "The completed roadmaps are left alone"; the list of renamed roadmaps | Files changed against the merge base | 22 files: the 13 named roadmaps besides this one, three SymplecticGeometry members and the family's index files; 0 under `Completed/` | True | none |
| C01: the consumer's use of this roadmap | "G8" and §7.4 in the consumer's README at head; the same bullet at the head of the other open pull request | 0 and 0; the other head: bullet without "G8", with "moment-map geometry" | Pointer not resolvable; conflict on one line, order stated | small correction (untouched text) |

The rows of the previous reviews for untouched statements stand as in the previous review, of `2279c5e`.

- Incremental re-review: 0 changed lines in the folder since `2279c5e`; against the merge base (`29845f9`) the folder differs by one line (README line 1399); 7 layers at base and at head; 0 headings and 0 Lean declarations removed, added or restated.
- Pull request's text against the head: title and description read in full; 0 sentences wrong for this folder, and no section, headline, declaration or supplier of this folder changes, so nothing is left unstated.
- Changes outside the folder: 21 files, all in the pull request's other roadmap folders and the SymplecticGeometry family index; 0 elsewhere.
- Source locators checked against the text: 0 (no passage changed since `2279c5e`; the README flags none as unverified; the seeded sample falls in no changed passage). Library declarations opened: 0 (`Suggested.lean` declares nothing).
- Cross-roadmap citations resolved: the consumer's citations of this roadmap at this head (§§2.6, 2.7, 3.3, 4.2, 5.1a, 6.2); the resolver reports 0 unresolved citations and 0 unresolved Lean names.
- Automatic checks, run again on this head: every counter 0 except files outside the folder (the pull request's own). Elaboration of `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 35 roadmaps, 164 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared (unitary relevant pairs, Bessel data and periods are owned here and imported by them, as in the previous reviews). One other open pull request changes this roadmap (C01); no cited id is dropped. Declared gaps untouched (34 slugs); the acceptance is conditional on them as before.
- Source independence: changed passages only: 0 passages changed since `2279c5e` (the one changed sentence against the base cites no source); none shared; largest share ggp, 54 of 236 locators, as counted earlier and not recounted; arrangement not compared, no layer added, removed or reordered.
- Research link: The roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture of Gan–Gross–Prasad (2009) with multiplicity one (Aizenbud–Gourevitch–Rallis–Schiffmann 2007, Sun–Zhu 2009) and Beuzart-Plessis's tempered theorem (2012, 2015), and the global period identity of Harris (2012) proved by Beuzart-Plessis–Liu–Zhang–Zhu (2019) and Beuzart-Plessis–Chaudouard–Zydor (2020); from the README's summary and sources.

## Not verifiable

- xue-bessel is waived and cited by its recorded locator only; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- **Terminology.** The description says the Lean identifiers (`IsMomentMap`, `momentCocycle`, …) keep "moment" until Tau Ceti renames them; whether prose and identifiers should differ in the meantime is a project decision. This folder has no such identifier.
- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
