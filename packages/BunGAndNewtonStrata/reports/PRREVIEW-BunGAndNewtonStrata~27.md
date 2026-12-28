# Review of BunGAndNewtonStrata (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since `ff00df2`, and the title and description account for its citation updates and reference correction against the merge base. No findings or small corrections remain; one nonblocking format note on untouched text is carried forward. Nothing new requires a human decision; fingerprint classifications remain unverifiable because this head conflicts with main.

## N01 — Untouched text: the Needs lines of README §§1.46 and 1.47 omit prerequisites used by their Checks

In `TauCetiRoadmap/BunGAndNewtonStrata/README.md`, §1.46's Checks cite §§1.11, 1.36 and 1.38 and EndoscopicTransferAndUnitaryTraceComparison §1.14, absent from its Needs line at 1045. Section 1.47's first Check cites §1.42, absent from its Needs line at 1064. In a separate pull request, list these inputs with “Checks only”; neither section belongs to this pull request's change.

## Previous findings

The review of `ff00df2` had no findings or small corrections.

- N01 — not repaired: the Needs lines at 1045 and 1064 still omit the Check-only inputs; both sections are unchanged against the merge base. Carried as the nonblocking note above.

## Verified sound

| Statement | Instances tried | Consumer values | Supplier values | Result | Change |
|---|---|---|---|---|---|
| §1.20, citing VectorBundlesAndIsocrystals §4.2: simple-block endomorphism comparison | Isocrystal slopes −2/7 and 3/7; bundle slopes 2/7 and −3/7 | Brauer invariants 2/7 and 4/7; dimensions 49 and 49 | Substituting d/h = 2/7 and −3/7 gives invariants 2/7 and 4/7; dimensions 49 and 49 | Equal; reversing the invariant sign gives 5/7 and 3/7 | None |

Rows for untouched statements stand as in the previous review, of `ff00df2`.

- Change verified: 0 lines since `ff00df2`; against `b25317f`, 8 README insertions and 8 deletions, all headings preserved and no Lean change. Metadata has `core = true`.
- Description verified: “BunGAndNewtonStrata (the published version of Kottwitz's paper)” matches References; the opening and Citations paragraph cover the section pointers, and the VectorBundlesAndIsocrystals entry explains the vanishing theorem's move to Layer 5. No target or supplier is added or dropped here.
- Scope of files verified: 91 READMEs and 15 Suggested.lean files, as the description says; every changed folder is assigned its own review. The sole change outside the roadmap tree is the named fingerprint record.
- Supplier citations rechecked: VectorBundlesAndIsocrystals §4.2's classification and division-algebra comparison, §6.1's family filtrations and slope-zero equivalence, and Layer 5's slope-dependent vanishing support the revised pointers and contract. The supplier and library pins are unchanged since `ff00df2`.
- Seeded sample: no target falls in a passage changed since `ff00df2`; 0 source locators reopened. Seven supplied elaborated signatures were inspected; the two headline signatures retain their required field, characteristic and perfectness/algebraic-closure hypotheses.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Independent Lean elaboration passed with only the two expected sorry warnings at lines 102 and 131. Dependency check: `depcheck: 179 roadmaps, 1078 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: read the main scopes of HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and AdmissiblePairsAndPadicHodgeStructures; arithmetic classification and its refinements belong to BunGAndNewtonStrata, bundle-stack carriers to VStackSheavesAndLisseCategories, and modifications to RelativeFarguesFontaine. No new ownership conflict. The BunGAndNewtonStrata README returned for #6810 equals main's text. No cited id is reported dropped; the description already says the second merger renumbers the colliding supplier additions and their citations.

Source independence: changed passages only; 0 passages compared with sources because no README or Lean passage changed since `ff00df2`. The previous count stands: FS has the largest share, 30 of 81 source lines. Arrangement not compared again: no layer was added, removed or reordered.

Research link: Layers 2–4 build the geometry of Bun_G from Fargues–Scholze (Geometrization of the local Langlands correspondence, 2021, Chapters III and V) on Kottwitz's B(G) (1985, 1997); HeckeStacksAndLocalShtukas consumes them. This rests on the README's summary and on FS Chapters III and V as read in an earlier review.

Scope: mainstream mathematics — Kottwitz, Compositio Math. 56 (1985) and 109 (1997); Rapoport–Richartz, Compositio Math. 103 (1996); Fargues–Scholze, Astérisque (SMF, 2026); Viehmann, Duke Math. J. 173 (2024). Venues read from Numdam and Crossref records. No cited author is the pull request's author; Mathlib's isocrystals are the lowest rung.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: this head conflicts with main, so no merged fingerprint report could be made; the record's classifications were not assessed.
- Source pages and publication details were not reopened in this zero-line re-review; the previous report's FS page-number and bibliographic limitations remain.

## Source issues

- none

## For the human reviewers

- none
