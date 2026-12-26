# Review of ExceptionalThetaCorrespondencesForG2 (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** No blocking finding remains in this incremental re-review. The title and description accurately describe this folder's citation-only revision, and the folder is unchanged since `b41d2ab`. One inherited small correction and one inherited format note remain for separate changes; neither blocks acceptance or calls for an additional human decision.

## C01 — Untouched text: README.md, Exact supplier contracts, leaves twelve inputs unprovided

The twelve supplier-gap contracts in `TauCetiRoadmap/ExceptionalThetaCorrespondencesForG2/README.md`, lines 1704–1758, are identical to the merge base. They still request inputs instead of citing sections that state them. In a separate change, state each input in its named supplier layer, or here when special to this roadmap, and replace each request with its section citation.

## N01 — Untouched text: README.md §8.9 and References use extraction-line locators

In `TauCetiRoadmap/ExceptionalThetaCorrespondencesForG2/README.md`, lines 1387 and 1768, extraction-line locators remain beside public theorem and page locators. These passages are identical to the merge base; a separate change could omit the extraction-line locators.

## Previous findings

The previous report contained no R findings.

- C01 — not repaired: all twelve supplier contracts at lines 1704–1758 remain unchanged from main; carried as C01, nonblocking.
- N01 — not repaired: the extraction-line references at line 1387 and the References preamble remain; carried as N01, nonblocking.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §8.9 unramified input and supplier contract, line 1754 | Identity Satake matrix; q=2, s=1; spin and one-dimensional trivial representations | Spin: dimension 1+3+3+1=8, P(1/2)=1/256, L=256. Trivial: dimension 1, P(1/2)=1/2, L=2 | Specifying the spin representation distinguishes the factors | No new statement; citation-only PR description checked |

Rows for untouched statements stand as in the previous review of `b41d2ab`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7; Layer 5 Dependencies; supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.3.8.1 | yes, main and head | yes: nonzero adjacent-rank invariant functional | Opposite Whittaker characters retained |
| 8.9; Layer 8 Dependencies; supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes, main and head | yes: determinant Euler polynomial for specified r | Supplies the unramified input only |

- No seeded target changed; zero new source locators or library declarations required verification. The zero-declaration Lean file needs no signature or one-tactic probes.
- Two cited supplier sections reopened on main and at head; their statements cover the narrowed citations.
- All worker automatic checks passed, including the targeted build, dependency, section and supplier-gap checks; none set aside.
- Independent dependency output: `depcheck: 157 roadmaps, 823 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Direct Lean elaboration: exit 0, no output.
- Folder diff: zero lines since `b41d2ab`; six citation substitutions against the merge base, no section or declaration removed, all 11 layers retained. Every outside change belongs to a named PR folder or its fingerprint record; `core = true` is present.
- Filed text: none found.

Overlap check: read scope summaries of LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII, GanGrossPrasadUnitaryGroups, EndoscopicTransferAndUnitaryTraceComparison, MetaplecticAutomorphicForms and ModularityAndLanglandsExtensions on main. No new owned object is introduced: exceptional correspondences remain here, classical oscillator inputs belong to MetaplecticAutomorphicForms, and the adjacent-rank period belongs to AutomorphicLFunctionsAndLocalFactors. The README returned for overlapping PR #6810 equals main, so it creates no conflict with these six substitutions.

Source independence: changed passages only: zero README or Lean passages changed, zero source passages needed comparison; no new wording, reused material or arrangement is introduced. The previous largest-source and arrangement assessment stands; no layer was added, removed or reordered.

Research link: The roadmap formalises the exceptional theta correspondences for G₂ of Gan–Savin (2021, 2023) and Savin–Weissman (2009), used in the local Langlands conjecture for G₂ (Gan–Savin 2023); rests on the README's summary and reference list.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README lists them: Gan–Savin, Forum Math. Pi (Cambridge, 2023); Gan–Savin, Compositio Math. 140 (2004); Savin–Weissman arXiv:0908.3340; venues read from the README's publisher links, not re-verified.

## Not verifiable

- Fingerprint comparison: the worker could not produce its report; record classifications were not inferred.
- Source texts and published venues were not reverified in this zero-line incremental review; the earlier scope determination is carried forward.

## Source issues

- none

## For the human reviewers

- none
