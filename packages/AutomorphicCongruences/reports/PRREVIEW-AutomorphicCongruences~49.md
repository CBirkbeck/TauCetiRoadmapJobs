# Review of AutomorphicCongruences (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review found no blocking defect, and the title and description agree with this folder's change. There are no small corrections and one carried, nonblocking format note on text outside the pull request's change. The deferred supplier finding stands; no new question requires a human decision.

## N01 — Untouched text: README.md §3.5, line 1224 omits §5.9 from its needs

The hypothesis paragraph in `TauCetiRoadmap/AutomorphicCongruences/README.md`, line 1212, uses PadicLocalLanglandsForGL2Qp §§5.8–5.9 for the projective envelope and its removal from Hom; line 1224 lists only §§5.5 and 5.8. The supplier's §5.9, line 1793, still states that removal. Adding §5.9 to the needs, or clarifying that the removal is used only in §3.7, would settle the note in a separate pull request; this pull request leaves §3.5 unchanged.

## Deferred findings

- D01 — stands

## Previous findings

The review of `ff00df2` had no findings or small corrections.

- N01 — not repaired: §3.5 still invokes PadicLocalLanglandsForGL2Qp §§5.8–5.9 in its hypotheses but lists only §§5.5 and 5.8 in its needs; carried above as a nonblocking note on untouched text.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Mathlib contract, README line 2233: coefficient one of the reciprocal characteristic polynomial is minus the trace | M = diag(2,3) over ℤ; rank zero | det(1−TM)=1−5T+6T²: coefficient −5 = −(2+3); rank zero: coefficient 0 = −trace 0 | agrees with pinned theorem | none |
| Description: this folder updates its Mathlib pin and citations | merge-base diff; manifest | 9 added = 9 replaced lines; README pin = manifest rev 9a422c5b…8e52; 0 headings or declarations removed | agrees | none |
| Description: 91 READMEs, 15 Suggested.lean files and the classification file | three-dot diff against origin/main | observed (91,15,1) = described (91,15,1) | agrees | none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

- Incremental change: 0 lines; both review files are regular files and byte-identical to `ff00df2`. The pull request revises the existing roadmap; its nine README replacements remove no layer, target or declaration and introduce no supplier. Other changed files lie in the expressly included folders or the named fingerprint record.
- PR text: the title, description prose and folder's full merge-base diff were compared; the Mathlib-pin sentence and citations paragraph describe all this folder's changes. The quoted description has no roadmap-summary block.
- Source sample: 0 newly checked locators; none of the fifteen seeded targets changed, and no new section, target or source requires renewed scope or source review.
- Library evidence: 1 declaration opened, `Matrix.coeff_charpolyRev_eq_neg_trace`, `Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean:334`; the manifest pins match the README. No Lean declarations exist here, so signature and one-tactic probes have no targets.
- Supplier evidence: AutomorphicGaloisRepresentationsPartII §§AG2.5.4 and AG2.6.3 were reopened on main; SerreModularityByCompatibleSystems §S6.3 was reopened in this pull request. Their statements and this folder's citations are unchanged since `ff00df2`; the latter supplier's only new edit is to §S1.2's citation spelling. PadicLocalLanglandsForGL2Qp §5.9 was reopened for N01.
- Automatic checks: the worker reports all checks passing, including the targeted build and supplier-gap check; the nineteen inherited gaps remain D01. Independent elaboration of Suggested.lean exits 0 without warnings. Dependency output: `depcheck: 179 roadmaps, 1098 edges, 0 problem(s)`. The independent section-check rerun timed out; its unavailable result is recorded below, separately from the worker’s passing check.
- Overlap evidence: no dropped cited id, id defined only in an open revision, or dropped local id is reported. The README returned for #6810 equals main; #7284's reported conflict is in PeriodsAndSpecialValues, separately reviewed. The description specifies the order rule for that conflict and the colliding supplier additions.
- Filed text: none found.

Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII and BeilinsonFlach on main; the reverse divisibilities and universal zeta morphism remain owned by AutomorphicCongruences, the modular assembly by ModularIwasawaMainConjectures, elliptic-unit CM theory by its Part II, and general Beilinson–Flach classes by BeilinsonFlach. Earlier open-head ownership checks stand; this folder adds nothing to that allocation.

Source independence: changed passages only; 0 passages compared with 0 sources, since README.md and Suggested.lean are unchanged; largest share FW, 44 of 178 linked locators, carried from the previous review. Arrangement not rechecked: no layer added, removed or reordered.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021) and Fouquet–Wan (2021) towards the Iwasawa main conjectures for GL₂; Layers 5–7 those of Wan (2015) and Burungale–Castella–Skinner (2024). Rests on the README and the previous review's reading of FW p. 24.

Scope: mainstream mathematics — number theory (Iwasawa main conjectures for GL₂). Wan, Forum Math. Sigma 3 (2015), e18, venue read on the article's first page; Skinner–Urban, Invent. Math. 195 (2014), and Kato, Astérisque 295 (2004), as the README gives them; Castella–Liu–Wan, Fouquet–Wan and Burungale–Castella–Skinner read as arXiv preprints resting on these.

## Not verifiable

- Sections must cite existing prerequisites without dependency cycles so that their work can be scheduled. Independent verification of these requirements timed out after 300 seconds without a result; this is not a finding against the roadmap. The worker’s verification at this head passed.
- The fingerprint report could not be made because this head conflicts with the branch it merges into; no fingerprint classifications were inferred or checked.
- The description's fingerprint totals (2469 sections, 86 roadmaps, 2421 editorial and 48 strengthened) were not recomputed.

## Source issues

- none

## For the human reviewers

- none
