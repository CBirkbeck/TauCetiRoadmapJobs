# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4856 at cd43131)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `96f2c1d`, so this round read the pull request's title and description against the head. What they say of this roadmap agrees with the head, and the earlier remark on the eight pull requests that add another EndoscopicTransferAndUnitaryTraceComparison §2.17 is repaired. Accepted: no finding, two small corrections (one new, on a sentence of the description that fixes the opposite order with #4629 to its own merge-order block; one carried) and one format note, none blocking; nothing is left for a human to decide.

## C01 — The description gives two opposite orders for this pull request and #4629

In the note on #4629 the description says "This pull request is rebased on #4629 before either merges: its EndoscopicTransferAndUnitaryTraceComparison §2.17 then takes a number that README does not use". Its merge-order block says that no open pull request must merge before this one, lists this folder as "this pull request → #4629" with each rebased onto the ones before it, and the later note on the eight adders of a §2.17 says "whichever merges second" renumbers. A reader cannot tell which of the two pull requests is expected to renumber its §2.17 and move this roadmap's citations of it (the route and *Needs:* line of §3.2, the Layer 3 dependencies, the Scope and ownership and the supplier contract).

The sentence would agree with the rest if it read as the later note does: "Whichever of the two merges second is rebased on the other: its EndoscopicTransferAndUnitaryTraceComparison §2.17 then takes a number that README does not use, and its citations follow."

## C02 — Eleven supplier contracts inherited from `main` stay declared

The README still declares eleven contracts on SmoothRepresentationsOfLocalGroups, HeckeStacksAndLocalShtukas, BunGAndNewtonStrata and EndoscopicTransferAndUnitaryTraceComparison (for example the normalized Bernstein-centre restriction to Levis, the all-weight shriek trace formula, and the stable tempered projection), all as on `main`; this pull request adds none and turns three into citations of EndoscopicTransferAndUnitaryTraceComparison §§2.17–2.19. Not blocking. The repair is the same as for those three: state each in its supplier as a new section at the end of the layer named in the contract and cite it, or state it in this roadmap where it is special to it. The description says which two it keeps deliberately (the Kazhdan decomposition, in part, and character independence, to avoid a two-way citation with SmoothRepresentationsOfLocalGroupsPartII).

## N01 — Sources are still cited by line numbers of a private text extraction

64 lines carry "H26 line N", "HKW22 line N", "FS24 line N", "FU25 line N" or "KAL18 line N" beside the published locators. A reader with the papers cannot find these. For a separate pull request: keep the theorem, section and printed page, and drop the line numbers.

## Previous findings

- The report on `96f2c1d` had no finding (R).
- C01 (small correction) — repaired: the description now says that #4172, #4186, #4189, #4349, #4355, #4396 and #4628 add the same §2.17 as #4629, "so all eight add a §2.17 other than the one this pull request adds". The repair left the older sentence on #4629 beside it: C01 above.
- C02 (small correction) — not repaired: eleven contracts stay declared, as at `96f2c1d`; written again as C02 above.
- N01 (format note) — not repaired: 64 lines carry "line N" locators; written again as N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 (and §3.1's compact representatives) | EndoscopicTransferAndUnitaryTraceComparison §2.17 | yes, at this head (the folder is the pull request's own) | yes | `T(F)_Ω` has compact closure for `F` local of characteristic 0 and any maximal torus; this roadmap uses elliptic `T` over p-adic `E` |

No section of the folder changed since `96f2c1d`; the other citation rows stand as in the previous review.

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| EndoscopicTransferAndUnitaryTraceComparison §2.17 as cited by §3.2: orbital integrals on a torus have relatively compact support | GL₁; split torus of GL₂; elliptic torus of SL₂; Ω empty | GL₁: `T_Ω=Ω`. GL₂ split: `ab`, `a+b` bounded and `ab` away from 0 on Ω, so `a,b` lie in a compact of `F^×`. SL₂ elliptic: `T(F)` compact. Ω=∅: `T_Ω=∅` | compact closure in each case, as §3.2 uses it | none |

The rows for the other statements stand as in the previous review, of `96f2c1d`.

- The change since `96f2c1d`: none in the folder (0 lines). Against `main` the README differs by this pull request's own 25 replaced lines; no heading, layer or Lean declaration removed, added or retitled; 7 layers at the merge base and at the head.
- Suppliers since `96f2c1d`: EndoscopicTransferAndUnitaryTraceComparison, SmoothRepresentationsOfLocalGroups, BunGAndNewtonStrata and GeometricSatakeAndFusion are unchanged; HeckeStacksAndLocalShtukas gained §§HS2.19–HS2.20 and rewrote one sentence of its Scope and ownership, and the README of ReductiveGroupsPartII gained 40 lines and lost none, so every id this roadmap cites there (HS1, HS3.8, HS3.10, RG2.1.5, RG2.5) stands.
- Cross-roadmap citations resolved again: the headings of EndoscopicTransferAndUnitaryTraceComparison §§2.16–2.21 and SmoothRepresentationsOfLocalGroups §SR.3a.1 at this head; §2.17 read at its statement.
- Title and description, sentences on this roadmap read against the head: the kept contract on the Kazhdan decomposition with its added sentence (README contract paragraph, true); character independence kept as on `main` (true); the lines shared with #4629 (Layer 0 and Layer 4 dependencies: both are in this pull request's diff) and with the merge of `main` (*Needs:* lines of §§2.4 and 5.1, Layer 1, 2 and 5 dependencies, one Scope paragraph: all in the diff); new units EndoscopicTransferAndUnitaryTraceComparison §§2.17–2.21 (present). "README files (48) and seven Lean files": 48 and 7 in the diff against `main`, 55 files, none outside `TauCetiRoadmap/`.
- Source locators checked against the text: 0 new (no passage changed); the seeded sample falls in no changed passage. Library declarations opened: 0 (the Lean file is unchanged).
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51; the one elaborated signature keeps all its binders.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and EndoscopicTransferAndUnitaryTraceComparison (the list by results and headings is empty); nothing shared. No id this README cites is dropped by an open pull request, and none is defined only by an open revision; the conflict with #4629 in this README and the adders of a §2.17 are stated in the description (C01 on the order).

Source independence: changed passages only; none changed since `96f2c1d`, so 0 passages compared; largest share H26, as in the previous reviews; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, with the inner-form map τ_G; it uses the character formula of Hansen–Kaletha–Weinstein (HKW22), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.1.

## Not verifiable

- The description's counts for the whole pull request (96 declarations closed, 82 new units in 23 suppliers, 26 consumer roadmaps) were not recounted; only the file counts and the sentences about this roadmap were read against the head.
- The description's statements about the heads of other open pull requests (#4629 and the seven others that add a §2.17) were taken from the computed overlap of the heads, which lists the same nine adders; their files were not opened.

## Source issues

- none

## For the human reviewers

- none
