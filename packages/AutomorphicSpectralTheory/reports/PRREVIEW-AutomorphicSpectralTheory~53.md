# Review of AutomorphicSpectralTheory (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review at an unchanged head (0 lines changed in this folder since the previous review, of `26b4db1`), whose work was to read the pull request's title and description against this folder's change. No statement of the roadmap is affected and no finding stands. There is one small correction, to the description (it does not say that this roadmap's paired-Hadamard citation moves to AnalyticNumberTheoryPartI), and two format notes carried from the previous review; none blocks, and nothing is left for a human to decide.

## C01 — The description does not say that the positivity citation of the Yun–Zhang derivative statement moves from AutomorphicLFunctionsAndLocalFactors to AnalyticNumberTheoryPartI

A reader of the description expects this roadmap's changes to be narrowings inside `AL.0`–`AL.5` plus the Fourier re-pointing to AnalyticNumberTheoryPartII. The folder's change also replaces, in the `*Needs:*` line of the central-derivative positivity statement sourced to [YZ17] Appendix B (line 1986) and in the supplier table (line 3834), "AutomorphicLFunctionsAndLocalFactors AL.2, centered entire functions and paired Hadamard theorem" by "AnalyticNumberTheoryPartI §0.29c (strict positivity from the paired Hadamard product)". The new citation is right: AnalyticNumberTheoryPartI §0.29c states the strict positivity, and AutomorphicLFunctionsAndLocalFactors itself refers its AL.2.5.2 to §§0.29a–0.29c. Only the description lags. The Fourier bullet likewise names §5.3g alone, where this README cites AnalyticNumberTheoryPartII §§5.3g–5.3h (local and adelic).

A sentence such as "In `AutomorphicSpectralTheory`, cite `AnalyticNumberTheoryPartI` §0.29c directly for the paired Hadamard positivity, and `AnalyticNumberTheoryPartII` §§5.3g–5.3h for local and adelic Fourier analysis" would make the description match the head.

## N01 — The supplier list in the `*Needs:*` line of §1.10a has no section sign

"ReductiveGroupsPartII RG2.0 and RG2.4" (line 999, a line this pull request edits) names two sections after a bare opener, so the second id is not certain to be read as the supplier's. Writing `ReductiveGroupsPartII §§RG2.0 and RG2.4` settles it.

## N02 — Untouched text: `README.md`, the `*Needs:*` and Dependencies lines of §§1.15a, 1.15b and Layer 5: supplier lists without a section sign

The same form stands in lines this pull request does not change, for example "ArithmeticLocallySymmetricSpaces ALS.F.1 and ALS.F.6" (line 1108), "SmoothRepresentationsOfLocalGroups SR.2 and SR.4" (line 1134) and "ArithmeticLocallySymmetricSpaces ALS.4.5 and ALS.F.5" (line 2862). A `§§` before each list would settle them; this is for a separate pull request.

## Previous findings

- N01 — not repaired: the head is the one the previous review read; "ReductiveGroupsPartII RG2.0 and RG2.4" stands at line 999. Written again as N01.
- N02 — not repaired: the lists at lines 1108, 1134 and 2862 stand as they were, in text this pull request does not change. Written again as N02. (The previous report had no finding and no small correction.)

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Central-derivative positivity (line 1986), resting on AnalyticNumberTheoryPartI §0.29c, the citation C01 concerns | `f=cosh z` (δ=1); `f=sinh z` (δ=−1); polynomial `1+z²`; constant 1 | cosh: `f^(k)(x)` is cosh or sinh, >0 for x>0. sinh: even derivatives at 0 are 0, odd are 1. `1+z²`: `f'=2x>0`, `f''=2`, `f'''=0`. Constant: `f=1>0`, `f'=0` | agrees with §0.29c and with the three Checks: strictness needs the non-polynomial hypothesis, which both state | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `26b4db1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed) | — | — | — | no section of this folder changed since `26b4db1`; the rows of the earlier reviews stand |

- Folder change since `26b4db1`: none (0 insertions, 0 deletions); nothing changed outside the folder either.
- Pull request text against this head: the folder's change against the merge base (28 lines replaced in `README.md`, no heading, layer or Lean declaration removed, added or restated) read word by word. The title and the bullets on narrowing `AL.0`–`AL.5` citations and on the Fourier suppliers hold for this folder; the one unstated re-pointing is C01. AnalyticNumberTheoryPartI and AnalyticNumberTheoryPartII are suppliers of this roadmap at the merge base already, so no supplier is added or dropped. The merge-order paragraph names the one open pull request whose head conflicts in this README.
- Cross-roadmap citations resolved for C01: AnalyticNumberTheoryPartI §0.29c (read: strict positivity of derivatives, non-polynomial case); AutomorphicLFunctionsAndLocalFactors §AL.2.1.7 (heading present) and its pointer from AL.2.5.2 to AnalyticNumberTheoryPartI §§0.29a–0.29c; AnalyticNumberTheoryPartII §§5.3g, 5.3h (present in its block index and `*Needs:*` lines).
- Source locators checked against the text: none; no line of the folder changed and no sampled target lies in a changed passage.
- Library declarations opened: none (no Lean declaration changed).
- Dependency check: `depcheck: 163 roadmaps, 893 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed. Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheory/Suggested.lean`: two `sorry` warnings, nothing else. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison not re-read, no line of this folder having changed since `26b4db1`; nothing shared by the change.

Source independence: changed passages only: no line of the folder changed since `26b4db1`, so no passage was compared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap plans Langlands' spectral decomposition and Arthur's trace formula (Arthur 1980, 2005), the residual spectrum of `GL(n)` (Mœglin–Waldspurger 1989) and the function-field counting applications (Yu, Chaudouard); from the README's sources and the title pages of Art80, Art05 and MW89.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources verified from their title pages: Mœglin–Waldspurger, Ann. Sci. É.N.S. (4) 22 (1989); Arthur, Compositio Math. 40 (1980); Arthur, Clay Mathematics Proceedings 4 (2005). No cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report could be made for this head, so the kinds given in the pull request's record file were not checked.
- The fifteen sampled targets lie in text unchanged since `26b4db1` and were not checked in this review.
- The description's bullets on other roadmaps were not checked here; each of those folders has a review of its own.

## Source issues

- none

## For the human reviewers

- none
