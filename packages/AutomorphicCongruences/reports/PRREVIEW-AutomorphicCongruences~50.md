# Review of AutomorphicCongruences (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review found no blocking defect. The only change to the README since the previous review comes from `main` (five citations of AutomorphicLFunctionsAndLocalFactors narrowed from Layer AL.3 to four of its sections), and those sections exist and state what is used; the pull request's own nine replaced lines are as previously reviewed, and its title and description agree with this head. There are no small corrections and one carried, nonblocking format note on text outside the pull request's change; the deferred supplier finding stands and nothing is left for a human to decide.

## N01 — Untouched text: README.md §3.5, line 1224 omits §5.9 from its needs

The hypothesis paragraph of §3.5 in `TauCetiRoadmap/AutomorphicCongruences/README.md`, line 1212, uses PadicLocalLanglandsForGL2Qp §§5.8–5.9 for the projective envelope and its removal from Hom, while the needs paragraph at line 1224 lists only §§5.5 and 5.8 (§3.7, line 1291, does list §5.9). Adding §5.9 to the needs of §3.5, or saying that the removal is used only in §3.7, would settle it in a separate pull request; this pull request leaves §3.5 unchanged.

## Deferred findings

- D01 — stands

## Previous findings

The review of `5ec944d` had no findings or small corrections.

- N01 — not repaired: §3.5 still invokes PadicLocalLanglandsForGL2Qp §§5.8–5.9 in its hypotheses but lists only §§5.5 and 5.8 in its needs; carried above as a nonblocking note on untouched text.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Needs of §§2.4 and 2.12, Layer 2 Dependencies, scope table and supplier contract: AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2, AL.3.2.1, AL.3.2.2, AL.3.2.3 | each id opened in the supplier (identical to main) | AL.3.1.2 Whittaker realization; AL.3.2.1 integrals for n>m and n=m; AL.3.2.2 convergence; AL.3.2.3 local L-factor: 4 of 4 headings found, matching the gloss "Whittaker realizations, unequal-rank and equal-rank integrals" | agrees | none |
| Source of the changed lines | diff from merge base 47be388; diff from 5ec944d | merge-base diff: 9 replaced lines, the same nine as at 5ec944d (AG2.5.4, AG2.6.3, S6.3, Mathlib pin); the 5 AL.3 lines are absent from it, so they are main's | changed passages are not the pull request's text | none |
| Description: the contract for Mathlib names the current pin | README pin against the manifest | README `9a422c5b…8e52`; manifest contains the same revision once | agrees | none |
| Description: 91 READMEs, 15 `Suggested.lean` files and the classification file | three-dot diff against origin/main | observed (91, 15, 1) = described (91, 15, 1); one file outside `TauCetiRoadmap/`, the named fingerprint record | agrees | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2, AL.3.2.1, AL.3.2.2, AL.3.2.3 | yes, on main | yes: Whittaker models and the local Rankin–Selberg integrals with convergence and L-factor | change brought in from main |
| 2.12 | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2, AL.3.2.1, AL.3.2.2, AL.3.2.3 | yes, on main | yes, as for 2.4 | change brought in from main |
| 2.4 | MetaplecticAutomorphicForms §§3.3, 6.12, 6.13, 6.17, 6.19, 6.20 | yes, on main (folder identical to main at this head) | yes: unitary dual-pair splittings, factorization of theta pairings, the Rallis inner product formula, the Jacobi group, Fourier–Jacobi extraction and the Jacobi theta decomposition | citation unchanged by this change; the unitary Jacobi group is the restriction of §6.17 stated in this roadmap's supplier contracts |
| 2.12 | MetaplecticAutomorphicForms §§6.13, 6.17, 6.19, 6.20 | yes, on main | yes, as for 2.4 | citation unchanged by this change |

- Incremental change: 50 lines, of which 10 in README.md (five citation lines replaced, all from the merge of main), the rest in the generated PROGRESS.md and STATUS.md; Suggested.lean unchanged. No section, target, source, layer or statement added, removed or renumbered.
- Pull request text: title and description compared with the merge-base diff of the folder (nine replaced lines: three supplier citations narrowed to §§AG2.5.4, AG2.6.3 and S6.3, and the Mathlib pin) and with the head; the "Citations" paragraph and the Mathlib-pin sentence cover them. No roadmap-summary block in the quoted description.
- Source sample: 0 locators newly checked; none of the fifteen seeded targets lies in a changed passage, whose only change is a supplier citation.
- Supplier evidence: 4 supplier sections opened in AutomorphicLFunctionsAndLocalFactors (its folder is identical to main at this head); the cross-roadmap citation report lists nothing unresolved.
- Automatic checks: the worker reports every check passing, including the targeted build and the supplier-gap check; the nineteen inherited gaps are D01. Rerun here: elaboration of Suggested.lean exits 0 with no output; `depcheck: 169 roadmaps, 1198 edges, 0 problem(s)`; `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Overlap evidence: no cited id dropped, none defined only by an open revision, none of this roadmap's ids dropped. The other open pull request touching this roadmap merges cleanly with this one. The two colliding supplier additions (AdicSpacesPartII §R0.23, ReductiveGroups §3A.8) are in other folders of this pull request, and the description already says that the second to merge renumbers its addition and its citations.
- Filed text: none found.

Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII and BeilinsonFlach on main, as in the previous review; the change adds nothing to the allocation: the reverse divisibilities and universal zeta morphism remain owned by AutomorphicCongruences, the modular assembly by ModularIwasawaMainConjectures, elliptic-unit CM theory by its Part II, and general Beilinson–Flach classes by BeilinsonFlach.

Source independence: changed passages only; 0 passages compared with 0 sources, since the changed lines are supplier citations with no prose from a source; largest share FW, 44 of 178 linked locators, carried from the previous review. Arrangement not rechecked: no layer added, removed or reordered.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021) and Fouquet–Wan (2021) towards the Iwasawa main conjectures for GL₂; Layers 5–7 those of Wan (2015) and Burungale–Castella–Skinner (2024). Rests on the README and the previous review's reading of FW p. 24.

Scope: mainstream mathematics — number theory (Iwasawa main conjectures for GL₂). Wan, Forum Math. Sigma 3 (2015), e18, venue read on the article's first page; Skinner–Urban, Invent. Math. 195 (2014), and Kato, Astérisque 295 (2004), as the README gives them; Castella–Liu–Wan, Fouquet–Wan and Burungale–Castella–Skinner read as arXiv preprints resting on these.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made; no fingerprint classification of the pull request's record file was inferred or checked.
- The description's fingerprint totals (2470 sections in 86 roadmaps, 2422 editorial and 48 strengthened) were not recomputed.

## Source issues

- none

## For the human reviewers

- none
