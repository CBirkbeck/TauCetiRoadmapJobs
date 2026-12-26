# Review of ExceptionalThetaCorrespondencesForG2 (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: no finding in this incremental re-review, which read the pull request's title and description against the folder's change and re-resolved the two narrowed supplier citations. The folder is unchanged since the previous review, and the title and description describe its six citation substitutions correctly. One inherited small correction and one inherited format note remain, both on text this pull request does not touch and neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: README.md, Exact supplier contracts, leaves twelve inputs to be provided by suppliers

In `TauCetiRoadmap/ExceptionalThetaCorrespondencesForG2/README.md`, the supplier contracts for ReductiveGroups (line 1704), SmoothRepresentationsOfLocalGroupsPartII (lines 1726–1742) and AutomorphicLFunctionsAndLocalFactorsPartII (lines 1756–1758) still ask those roadmaps for twelve statements that none of them states, so the sections whose Needs lines name them rest on nothing a reader can open. These lines are identical to the merge base and are not this pull request's. In a separate change, state each input as a new section at the end of its named supplier layer (or here, where it is special to this roadmap) and replace the request by the section citation.

## N01 — Untouched text: README.md, layer locators and the References preamble cite lines of a text extraction

Many locators in the layers (for example "GS line 1184" in line 420) and the References preamble (line 1768) give line numbers of a numbered extraction beside the theorem and printed-page locators; a reader holding the paper cannot use them. The passages are identical to the merge base; a separate change could drop the line numbers and keep the theorem and page locators.

## Previous findings

The previous report contained no R findings.

- C01 — not repaired: the twelve supplier requests at lines 1704, 1726–1742 and 1756–1758 are unchanged from the merge base; carried as C01, not blocking.
- N01 — not repaired: extraction-line locators remain in the layers and at line 1768; carried as N01, not blocking.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Supplier contract citing §AL.4.1.1 (line 1754), used by §8.9 | t = 1; r = spin of Spin₇ and r = trivial; q = 2, s = 1 | Spin: dim 1+3+3+1 = 8, det(1−T·1) = (1−T)⁸, L = (1/2)⁻⁸ = 256. Trivial: 1−T, L = 2 | README's claim that the section alone does not select r holds; r is fixed by the README | none |
| §5.7 Needs citing §AL.3.8.1 with m = n−1, π_m = W∨ | n = 2: m = 1, GL₁ ⊂ GL₂; n = 1: m = 0 | n = 2: λ(s,W) = ∫_{F×} W(diag(a,1))χ(a)|a|^s d×a, the Hecke zeta integral, nonzero on the Kirillov model. n = 1: empty group, §5.7 not invoked | supplier's nonzero invariant functional on generic π_m ⊠ π_{m+1} covers the use | none |

Rows for untouched statements stand as in the previous review, of `26b4db1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7; Layer 5 Dependencies; supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.3.8.1 | yes, on main and at this head | yes: nonzero invariant adjacent-rank functional for generic inputs, opposite Whittaker characters | heading "The normalized adjacent-rank period" |
| 8.9; Layer 8 Dependencies; Scope; supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes, on main and at this head | yes: det(1−T r(t)) for a supplied finite-dimensional r | supplies the unramified factor only; ramified factor remains a Part II request (C01) |

- Title and description read against the folder's change: six substitutions in README.md (two Needs lines, two Dependencies paragraphs, the Scope paragraph, one supplier contract), each replacing a whole-layer or by-title citation of AutomorphicLFunctionsAndLocalFactors by §AL.3.8.1 or §AL.4.1.1; the description's first bullet states this; no sentence contradicted, no section, declaration or supplier added or removed.
- Source locators checked: 0 (no source passage changed; no seeded target lies in a changed passage). Library declarations opened: 0 (Suggested.lean has no named declaration; no signature or one-tactic probe applies).
- Cross-roadmap citations resolved: 2 sections, each on main and at this head; their text is the same at both.
- Automatic checks: all passed, the targeted build, the dependency check, the section check and the supplier-gap check included (the twelve inherited requests are C01).
- Dependency check, run again: `depcheck: 168 roadmaps, 959 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/ExceptionalThetaCorrespondencesForG2/Suggested.lean`: exit 0, no output.
- Merge base against head: 11 layers kept with their ids and titles, 0 headings and 0 declarations removed; every change outside the folder lies in a folder the pull request names as its own or is its fingerprint-change record; `core = true` is present.
- Filed text: none found.

Overlap check: read LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII, GanGrossPrasadUnitaryGroups; nothing shared (the change introduces no object; the other open pull request that changes this roadmap merges cleanly with this one).

Source independence: changed passages only: 6 changed README lines compared with 0 sources, since they change supplier citations and no source-derived wording; none shared. Largest-share source and the comparison of contents stand as in the earlier full review; no layer added, removed or reordered.

Research link: The roadmap formalises the exceptional theta correspondences for G₂ of Gan–Savin (2021, 2023) and Savin–Weissman (2009), used in the local Langlands conjecture for G₂ (Gan–Savin 2023); rests on the README's summary and reference list.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README lists them: Gan–Savin, Forum Math. Pi (Cambridge, 2023); Gan–Savin, Compositio Math. 140 (2004); Savin–Weissman arXiv:0908.3340; venues read from the README's publisher links, not re-verified.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's fingerprint-change record were not checked and are not guessed here.
- Source texts and venues were not read again in this zero-line re-review; the earlier scope determination is carried forward.

## Source issues

- none

## For the human reviewers

- none
