# Review of BunGAndNewtonStrata (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: the README and Lean targets are unchanged since the previous accepted review; all 97 changed lines are generated progress and status updates inherited from main. No findings or small corrections remain; one nonblocking format note on untouched text is carried forward. No new human decision is requested; fingerprint classifications remain unverified.

## N01 — Untouched text: the Needs lines of README §§1.46 and 1.47 omit prerequisites used by their Checks

In `TauCetiRoadmap/BunGAndNewtonStrata/README.md`, §1.46's Checks cite §§1.11, 1.36 and 1.38 and EndoscopicTransferAndUnitaryTraceComparison §1.14, absent from its Needs line at 1045. Section 1.47's Check at 1059 cites §1.42, absent from its Needs line at 1064. In a separate pull request, list these inputs with “Checks only”; neither section belongs to this pull request's change.

## Previous findings

The review of `5ec944d` had no findings or small corrections.

- N01 — not repaired: the Needs lines at 1045 and 1064 still omit the Check-only inputs. Both sections remain unchanged against the merge base; the note above does not block this pull request.

## Verified sound

| Statement | Instances tried | Consumer values | Supplier values | Result | Change |
|---|---|---|---|---|---|
| §1.20, citing VectorBundlesAndIsocrystals §4.2: simple-block endomorphism comparison | Isocrystal slopes −3/5 and 2/5; bundle slopes 3/5 and −2/5 | Brauer invariants 3/5 and 3/5; dimensions 25 and 25 | Substituting d/h = 3/5 and −2/5 gives invariants 3/5 and 3/5; dimensions 25 and 25 | Equal; reversing the invariant sign gives 2/5 in both cases | None |

Rows for untouched statements stand as in the previous review, of `5ec944d`.

- Change verified: 97 lines since `5ec944d`, entirely in generated PROGRESS.md and STATUS.md, both identical to the merge base; the PR itself changes 8 README lines, preserves all five layers and changes no Lean declaration. Metadata has `core = true`.
- Description verified: its citation paragraph and VectorBundlesAndIsocrystals entry cover the section pointers and moved vanishing theorem; “BunGAndNewtonStrata (the published version of Kottwitz's paper)” matches References. No target or supplier is added or dropped here.
- File scope verified: 91 READMEs and 15 Suggested.lean files, as the description says; all changed roadmap folders have their own reviews. The sole other file is the named fingerprint record.
- Supplier citations rechecked: VectorBundlesAndIsocrystals §4.2 gives the endomorphism comparison and geometric classification, §6.1 gives family filtrations and slope-zero local systems, and Layer 5 states slope-dependent vanishing. These consumed statements have not changed since the previous review.
- Seeded sample: no sampled README target changed; 0 source locators reopened. All seven elaborated signatures retain the required binders. At the pin, `TauCeti/RingTheory/Isocrystal/DecentBasis/WittVector.lean`, lines 41 and 64, gives rank-one slopes and realization of Newton tuples, not the full arbitrary-rank sigma-conjugacy classification.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Independent Lean elaboration passed with only the expected sorry warnings at lines 102 and 131.
- Dependency check: `depcheck: 169 roadmaps, 1178 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and AdmissiblePairsAndPadicHodgeStructures on main and at #6810, and ShimuraVarietiesPartII and PadicHodgeTheoryPartII at #6810. Arithmetic classification and its refinements belong to BunGAndNewtonStrata; bundle-stack carriers to VStackSheavesAndLisseCategories; modifications to RelativeFarguesFontaine; integral Shimura-model strata and generic filtered-isocrystal monodromy remain the two Part II roadmaps' applications. No new ownership conflict. The BunGAndNewtonStrata README returned for #6810 equals main. No cited id is dropped; the description already states how the second merger handles the colliding supplier additions.

Source independence: changed passages only; 0 README or Lean passages changed, so 0 passages compared anew with sources. The previous count stands: FS has the largest share, 30 of 81 source lines. Arrangement not compared again: no layer was added, removed or reordered.

Research link: Layers 2–4 build the geometry of Bun_G from Fargues–Scholze (Geometrization of the local Langlands correspondence, 2021, Chapters III and V) on Kottwitz's B(G) (1985, 1997); HeckeStacksAndLocalShtukas consumes them. This rests on the README's summary and on FS Chapters III and V as read in an earlier review.

Scope: mainstream mathematics — Kottwitz, Compositio Math. 56 (1985) and 109 (1997); Rapoport–Richartz, Compositio Math. 103 (1996); Fargues–Scholze, Astérisque (SMF, 2026); Viehmann, Duke Math. J. 173 (2024). Venues read from Numdam and Crossref records. No cited author is the pull request's author; Mathlib's isocrystals are the lowest rung.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the fingerprint report could not be made; the record's classifications were not assessed.
- Source pages and publication details were not reopened because no README or Lean source passage changed; the previous report's FS page-number and bibliographic limitations remain.

## Source issues

- none

## For the human reviewers

- none
