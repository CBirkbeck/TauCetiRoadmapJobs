# Review of RamseyNumbers (pull request #10880 at 0843323)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `01816cc`. Accepted: the ownership reference agrees with GraphRamseyNumbers, its complete-target comparison agrees with the pinned definitions, and no reverse dependency is introduced. The changed passages, affected definitions, overlapping roadmaps, pull-request description and automatic checks were checked; there are no findings, small corrections or format notes from this review. Nothing about this change requires a separate human decision beyond final approval.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Complete targets recover §1.1, as asserted at README lines 528–529 | Every graph on `n ≤ 4` vertices, clique size `j ≤ 4` | Complete-graph copy and `j`-clique existence agree in all 380 cases; zero mismatches | Both directions agree | none |
| Same comparison: empty target | Demands `(0,3)` | At `n=0`, both properties true; both infima `0` | Empty clique and empty copy agree | none |
| Same comparison: singleton target | Demands `(1,3)` | Bad-colouring counts at `n=0,1`: `1,0`; both infima `1` | Agrees | none |
| Same comparison: edge target | Demands `(2,3)` | Bad-colouring counts at `n=0,1,2,3`: `1,1,1,0`; both infima `3` | Agrees | none |
| Same comparison: triangles | Demands `(3,3)` | Bad-colouring counts at `n=0,…,6`: `1,1,2,6,18,12,0`; both infima `6` | Agrees | none |
| Same comparison: no colours | Empty colour type; `n=0,1,2` | Both properties: false, false, true; both infima `2` | Vacuity conventions agree | none |
| Same comparison: infinitely many colours | `K=ℕ`, all demands `3`; distinct colours on distinct edges | Both admissible sets empty; both natural-number infima `0` | Comparison needs no finiteness hypothesis | none |

- Record and scope: all 6 layers, 15 numbered sections and 18 Lean declarations preserved; only the ownership paragraph and the reflowed exclusion paragraph change; `core = true` is present.
- Earlier review: no P1/P2 findings to revisit; its C01, C02 and N01 concern untouched, unaffected text, and this ownership edit does not repair or reopen them.
- Seeded sample: no sampled theorem or source locator changed; §1.1 was checked where the new comparison refers to its object. No new literature locator requires verification; the other sampled targets remain outside this change review.
- Pinned declarations opened: `TauCeti.RamseyProp` and `TauCeti.ramseyNumber`, `TauCeti/Combinatorics/Ramsey/Basic.lean` lines 75 and 86; `SimpleGraph.CliqueFree` and `SimpleGraph.not_cliqueFree_iff_top_isContained`, `Mathlib/Combinatorics/SimpleGraph/Clique.lean` lines 373 and 395. The two Ramsey-number definitions agree by `rfl`; the complete-target property equivalence was proved in a Lean probe without `sorry`.
- Cross-roadmap reference: GraphRamseyNumbers §§0.1 and 0.3, Layers 2–8, and Scope and ownership support every clause of the added paragraph; its Lean comparison is `graphRamseyNumber_top_eq_ramseyNumber`. No changed section has a cross-roadmap `*Needs:*` citation. BanachSpaceTheory §B4.1 remains an unchanged non-supplier reference.
- Checks: every worker check passed, including the targeted build, dependency, section and supplier-gap checks; none was set aside. Independent dependency output: `depcheck: 158 roadmaps, 1101 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 01816cc5e2fa (CYCLE, UNRESOLVED and HELD block)`.
- Lean: the unchanged module elaborated; the copy with all 18 `#check @name` commands and the two comparison proofs exited successfully with exactly 14 `sorry` warnings. The signatures retain their stated binders; no declaration or headline was added, removed or changed. The fingerprint report has zero transitions; the pull-request description accurately describes this folder's edit; no files outside the three declared roadmap folders change.
- Filed text: none found.

Overlap check: read LovaszLocalLemma, ArithmeticRamseyTheory and GraphColouring on main and at #6810; PerfectAndChordalGraphs at #6810; BipartiteSpectralInequalities at #7279; and GraphRamseyNumbers and StructuralRamseyAndTopologicalDynamics at #10880. RamseyNumbers owns the complete-graph and complete-hypergraph numbers and Schur bound; LovaszLocalLemma owns Spencer's criterion, ArithmeticRamseyTheory consumes the hypergraph theorem, and GraphRamseyNumbers owns non-complete targets and their comparison. The other closest roadmaps claim no new object of this edit. Searches of open/main roadmaps and board packages found no competing owner of the added comparison. RamseyNumbers at #6810 equals its text on main, so that overlap introduces no conflicting change.

Source independence: changed passages only; 2 paragraphs inspected, 0 source-derived passages, 0 new literature sources and 0 new locators. Largest locator share in the changed passages: not applicable. The ownership wording was compared with GraphRamseyNumbers §§0.1, 0.3 and its scope paragraph, and the mathematical comparison with the two pinned library files above; no copied source exposition or reused data was found. No layer was added, removed or reordered, so no source-contents comparison was required.

Research link: The README's Summary and References place these targets in finite Ramsey theory through Greenwood–Gleason (1955), Erdős (1947) and Radziszowski's survey (2026). The added reference connects that established complete-target theory to GraphRamseyNumbers' non-complete targets. This statement rests on the READMEs, not a fresh literature audit.

Scope: mainstream mathematics — An ownership-only revision of an accepted combinatorics roadmap: no section, target, source or contributor-devised mathematics is added. The change-only scope rule therefore passes without reopening the existing roadmap's published-source assessment.

## Not verifiable

- No changed claim remains unverified. Literature locators, source licences and nonblocking remarks concerning untouched, unaffected passages were not independently re-audited in this change review.

## Source issues

- none

## For the human reviewers

- none
