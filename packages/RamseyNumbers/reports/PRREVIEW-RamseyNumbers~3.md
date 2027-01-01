# Review of RamseyNumbers (pull request #10880 at 65fb60b)
**Verdict:** accepted

**Summary.** Accepted for final human approval. The title and description accurately describe the ownership change, and the complete-target comparison still holds without a reverse dependency. There are no findings, small corrections or format notes, and no separate question for the human reviewers.

## Previous findings

- None at `0843323`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| README lines 528–529, complete targets recover §1.1 | Demands (2,2,4), all 761 colourings for n = 0,…,4 | Colourings avoiding copies by n: 1,1,1,1,0. Avoiding cliques: 1,1,1,1,0. Both infima equal 4. | 0 mismatches | none |

The other rows stand as in the previous review of `0843323`.

- The folder is identical to `0843323`. Against `01816cc`, the 9 insertions and 5 deletions affect only README ownership and exclusions. All 6 layers, 15 sections and 18 declarations remain.
- The title and description match README lines 520–537. No supplier or fingerprint changed. All changes fall within the three named folders, and `core = true` is present.
- No seeded target changed and 0 literature locators required rechecking. Both ownership references resolve at GraphRamseyNumbers §§0.1, 0.3 and BanachSpaceTheory §B4.1. No changed section cites a supplier.
- Opened 4 pinned declarations in `TauCeti/Combinatorics/Ramsey/Basic.lean` lines 75, 86 and `Mathlib/Combinatorics/SimpleGraph/Clique.lean` lines 373, 395. Lean proved the property equivalence and identified the two complete-graph definitions by `rfl`.
- All automatic checks passed, including the targeted build and supplier-gap check. Direct elaboration gave only 14 `sorry` warnings. All 18 `#check @name` signatures match the README with no lost binders.
- `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`
- `sections: 0 finding(s) against 01816cc5e2fa (CYCLE, UNRESOLVED and HELD block)`
- Filed text: none found.

Overlap check: Read LovaszLocalLemma, ArithmeticRamseyTheory and GraphColouring on main and at #6810, PerfectAndChordalGraphs at #6810, BipartiteSpectralInequalities at #7279 and GraphRamseyNumbers at #10880. RamseyNumbers owns complete targets and the Schur bound. GraphRamseyNumbers owns non-complete targets and the comparison. LovaszLocalLemma owns Spencer’s criterion. ArithmeticRamseyTheory uses the hypergraph theorem. No competing claim surfaced. The RamseyNumbers README and Lean file at #6810 match main.

Source independence: changed passages only. 0 passages compared with 0 sources. No new locators or reuse, so no largest share applies. No layer changed order or scope.

Research link: The README's Summary and References place these targets in finite Ramsey theory through Greenwood–Gleason (1955), Erdős (1947) and Radziszowski's survey (2026). The added reference connects that established complete-target theory to GraphRamseyNumbers' non-complete targets. This statement rests on the READMEs, not a fresh literature audit.

Scope: mainstream mathematics — An ownership-only revision of an accepted combinatorics roadmap: no section, target, source or contributor-devised mathematics is added. The change-only scope rule therefore passes without reopening the existing roadmap's published-source assessment.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
