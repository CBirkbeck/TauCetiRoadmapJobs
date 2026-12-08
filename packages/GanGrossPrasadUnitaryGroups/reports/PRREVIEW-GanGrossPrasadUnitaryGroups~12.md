# Review of GanGrossPrasadUnitaryGroups (pull request #4352 at 2279c5e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since the head last reviewed (`09a63da`), and this round read the pull request's title and description against the head. They describe this folder's change correctly: one sentence of the downstream-consumers list now says "momentum map geometry", and no statement, locator, layer or Lean declaration changes. No finding; one small correction and one format note, both about untouched text and neither blocking. Two points are left for a human to decide.

## C01 — Untouched text: the consumer entry for QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups names a label "G8" and a section §7.4 that the consumer does not use

Carried from the previous review, not repaired and not part of the rename. In `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/README.md`, the third bullet of "Downstream consumers" (line 1399) and the closing sentence of §2.7 ("the microlocal G8 obligation", line 410) send a reader to "G8" of the consumer. That roadmap's README at this head contains no "G8", and it cites this roadmap for §§2.6, 2.7, 3.3, 4.2, 5.1a and 6.2 (in its §4.5, §6.1, §6.3, §9.1 and its scope paragraph), never for §7.4. A reader following the pointer finds nothing.

For a separate change: name the consumer's sections instead of "G8" (§4.5 for §§2.6, 2.7, 3.3, 5.1a; §§6.1 and 6.3 for §§6.2 and 2.7; §9.1 for §§2.6, 3.3, 4.2, 5.1a), and replace "§§4.2, 7.4" by "§4.2".

## N01 — Untouched text: 236 source locators in the README end with a line number of a private text extraction

Locators such as "Theorem 7.2.1, p. 181, bp-arch line 6813–6814" in §3.3 carry a trailing "<source> line N" that only someone holding the same text extraction can resolve; a reader with the published or arXiv version cannot use it. The theorem, section and printed page already given suffice; the trailing line references would be dropped when the roadmap is next revised.

## Previous findings

- none: the previous review (of `09a63da`) had no finding; its one small correction is carried as C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed sentence (against the base): this roadmap "does not supply … momentum map geometry" to the microlocal consumer | "moment"/"momentum" in this folder; the term in the consumer and in SymplecticGeometry/HamiltonianReduction at head | Folder: 1 occurrence (README line 1399), 0 in `Suggested.lean`; consumer: 6 "momentum map", 0 "moment map"; HamiltonianReduction: "moment-map" only in 4 kept anchor lines | True; term uniform | none |
| §3.3 regularized Bessel form, r = 0 formula and its Checks (cited by the changed line) | H = 1 of mass a; U(1) of mass 1 with characters of total weight k = −1, 0, 2 | H = 1: ∫<v,w> dt = a<v,w>; U(1): ∫ t^k dt = 0, 1, 0 | Checks agree with the r = 0 formula; equivariance law holds on both | none |
| Description: "Only comments change in the Suggested.lean files" | Changed lines of the three `Suggested.lean` files in the pull request | 13 changed lines, all inside docstrings or comments; this folder's `Suggested.lean`: 0 | True | none |
| Description: "The completed roadmaps are left alone" | Files changed under `Completed/` against the merge base | 0 (the line "symplectic moment maps" of the completed AnalyticToricGeometry README is as on main) | True at this head | none |
| C01: the consumer's use of this roadmap | "G8" and this roadmap's §7.4 in the consumer's README at head | 0 and 0; cited sections: §§2.6, 2.7, 3.3, 4.2, 5.1a, 6.2 | Pointer not resolvable | small correction (untouched text) |

The rows of the previous review for untouched statements (§§2.6, 2.7, 4.2, 7.4) stand as in that review, of `09a63da`.

- Incremental re-review: 0 changed lines in the folder since `09a63da`; against the merge base the folder differs by one line (README line 1399), 7 layers at base and at head, 0 headings and 0 Lean declarations removed, added or restated.
- Pull request's text against the head: title and description read in full; 0 sentences wrong for this folder. It is listed among the renamed roadmaps; "written without a hyphen, also when used as a modifier" matches line 1399; 0 added lines contain "momentum-map"; 11 kept anchor lines for the renamed headings (none in this folder, whose headings do not change); no section, headline, declaration or supplier of this folder changes, so nothing is left unstated.
- Changes outside the folder: 20 files, all in the pull request's other roadmap folders and the SymplecticGeometry family index; 0 elsewhere (the edit to a completed roadmap noted in the previous review is gone).
- Source locators checked against the text: 0 (no passage changed; the README flags none as unverified; the seeded sample falls in no changed passage). Library declarations opened: 0 (`Suggested.lean` declares nothing).
- Cross-roadmap citations resolved: the consumer's citations of this roadmap (its §4.5, §6.1, §6.3, §9.1, scope paragraph and supplier contracts) at this head; the resolver reports 0 unresolved citations and 0 unresolved Lean names.
- Automatic checks, run again on this head: every counter 0 except files outside the folder (the 20 above, the pull request's own). Elaboration of `Suggested.lean`: exit 0, no diagnostic. Dependency check: `depcheck: 45 roadmaps, 201 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared (unitary relevant pairs, Bessel data and periods are owned here and imported by the first two, as in the previous review). No other open pull request changes this roadmap; no cited id is dropped. Declared gaps untouched (34 slugs); the acceptance is conditional on them as before.
- Source independence: changed passages only: 0 passages changed since `09a63da` (the one changed sentence against the base cites no source); none shared; largest share ggp, 54 of 236 locators, as counted earlier and not recounted; arrangement not compared, no layer added, removed or reordered.
- Research link: The roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture of Gan–Gross–Prasad (2009) with multiplicity one (Aizenbud–Gourevitch–Rallis–Schiffmann 2007, Sun–Zhu 2009) and Beuzart-Plessis's tempered theorem (2012, 2015), and the global period identity of Harris (2012) proved by Beuzart-Plessis–Liu–Zhang–Zhu (2019) and Beuzart-Plessis–Chaudouard–Zydor (2020); from the README's summary and sources.

## Not verifiable

- xue-bessel is waived and cited by its recorded locator only; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- **Terminology.** The description says the Lean identifiers (`IsMomentMap`, `momentCocycle`, …) keep "moment" until Tau Ceti renames them; whether prose and identifiers should differ in the meantime is a project decision. This folder has no such identifier.
- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
