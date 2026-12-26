# Review of AutomorphicSpectralTheory (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 0 lines changed in this folder since `b41d2ab`; the two commits since then touch four other folders of the pull request and its fingerprint-change record. The sections of this roadmap that those changed lines cite (§§2.9, 4.4, 4.5 and 6.19) exist and state what is used, and the pull request's title and description hold against this head for this folder. Two format notes remain, neither blocking; nothing is left for a human to decide.

## N01 — The supplier list in the `*Needs:*` line of §1.10a has no section sign

"ReductiveGroupsPartII RG2.0 and RG2.4" (line 999, a line this pull request edits for its AutomorphicLFunctionsAndLocalFactors citation) names two sections after a bare opener, so the second id is not certain to be read as the supplier's. Writing `ReductiveGroupsPartII §§RG2.0 and RG2.4` settles it.

## N02 — Untouched text: `README.md`, the `*Needs:*` and Dependencies lines of §§1.15a, 1.15b and Layer 5: supplier lists without a section sign

The same form stands in lines this pull request does not change, for example "ArithmeticLocallySymmetricSpaces ALS.F.1 and ALS.F.6" (line 1108), "SmoothRepresentationsOfLocalGroups SR.2 and SR.4" (line 1134) and "ArithmeticLocallySymmetricSpaces ALS.4.5 and ALS.F.5" (line 2862). A `§§` before each list would settle them; this is for a separate pull request.

## Previous findings

- N01 — not repaired: `README.md` is unchanged since `b41d2ab`; "ReductiveGroupsPartII RG2.0 and RG2.4" and the other lists stand as they were. Written again as N01 and N02. (The previous report had no finding and no small correction.)

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.9, strict exponent bounds `1/2>β_i>0`, `1/2>α_j>0` (cited by the changed `*Needs:*` line of TwistedAutomorphicDescents §3.5) | `α=β=0`; `α=β=1/4`; `α,β→1/2`; excluded boundary `α=β=1/2` | numerator argument `1−α−β`: 1, 1/2, →0⁺, 0; denominators `3/2−α−β`: 3/2, 1, →1/2; `2−2α`: 2, 3/2, →1 | strict bounds of §2.9 give positive arguments, as the consumer uses; equality would give 0, so strictness is needed and stated | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `b41d2ab`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed) | — | — | — | no section of this folder changed since `b41d2ab`; the rows of the previous review stand |

- Folder change since `b41d2ab`: none (0 insertions, 0 deletions); `README.md` and `Suggested.lean` are as the previous review read them.
- Changes outside the folder since `b41d2ab`: `README.md` of LevelOneAutomorphicFormsForClassicalGroups, ModularSymbolsPadicLFunctions, ModularityAndLanglandsExtensions and TwistedAutomorphicDescents, all folders of this pull request with reviews of their own, and its fingerprint-change record. No change outside the pull request's own folders.
- Citations of this roadmap in those changed passages resolved at this head: §2.9 (TwistedAutomorphicDescents §3.5 and Layer 3 Dependencies), §4.5 and §§4.4–4.5, 6.19 (LevelOneAutomorphicFormsForClassicalGroups Dependencies): each opens exactly one heading; §2.9 read in full.
- Source locators checked against the text: none; no line of the folder changed and no sampled target lies in a changed passage.
- Library declarations opened: none (no Lean declaration changed).
- Record check: against the merge base, 0 headings and 0 Lean declarations removed, added or restated; no layer removed, retitled or added.
- Dependency check: `depcheck: 155 roadmaps, 814 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed. Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheory/Suggested.lean`: two `sorry` warnings, nothing else.
- Pull request text against this head: the title and the bullets that bear on this folder hold (the README's changed lines cite sections of AutomorphicLFunctionsAndLocalFactors in place of layers; AnalyticNumberTheoryPartI §2.3a and AnalyticNumberTheoryPartII §5.3g are cited directly); the description states no removal, renumbering or supplier change for this folder and the head has none; the stated merge order covers the other open pull request whose head conflicts in this README. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison not re-read, the change since `b41d2ab` adding no object to this folder; nothing shared by the change.

Source independence: changed passages only: no line of the folder changed since `b41d2ab`, so no passage was compared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap plans Langlands' spectral decomposition and Arthur's trace formula (Arthur 1980, 2005), the residual spectrum of `GL(n)` (Mœglin–Waldspurger 1989) and the function-field counting applications (Yu, Chaudouard); from the README's sources and the title pages of Art80, Art05 and MW89.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources verified from their title pages: Mœglin–Waldspurger, Ann. Sci. É.N.S. (4) 22 (1989); Arthur, Compositio Math. 40 (1980); Arthur, Clay Mathematics Proceedings 4 (2005). No cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report could be made for this head, so the kinds given in the pull request's record file were not checked.
- The fifteen sampled targets lie in text unchanged since `b41d2ab` and were not checked in this review.
- The description's bullets on other roadmaps were not checked here; each of those folders has a review of its own.

## Source issues

- none

## For the human reviewers

- none
