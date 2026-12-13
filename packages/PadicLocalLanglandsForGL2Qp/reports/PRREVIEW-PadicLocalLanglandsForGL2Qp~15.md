# Review of PadicLocalLanglandsForGL2Qp (pull request #5289 at 770c4ff)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines of this folder changed since `a20f6c9`, and of the pull request's title and description against this head. Accepted with no finding: the three sentences changed are the repairs of the previous review's corrections on §4.12's source line, on the attribution of §4.10 in the route of §6.12 and on the consumer sentence about §6.13, each is true at this head, and the title and description agree with what the pull request changes. One small correction is carried, in untouched text of §0.2, and does not block; no format note, and nothing is left for a human to decide.

## C01 — Untouched text: §0.2 still uses "general p-adic field" without defining it

Carried from the previous review, in text this change does not touch: "potentially semistable periods over general p-adic fields" (README line 92) and "Over a general p-adic field construct `D_dif^+(V)`…" (line 95). Many readers take "p-adic field" to mean a finite extension of `ℚ_p`; the class intended is the one the first paragraph of §0.2 spells out (complete, discretely valued, characteristic zero, perfect residue field of characteristic `p`). A separate pull request would name that class at the first paragraph, or replace the two occurrences by "the field `K` of the first paragraph".

## Previous findings

- The previous review had no finding. Its five small corrections are accounted for here.
- C01 (source line of §4.12) — repaired: "The source, for `F/ℚ_p` unramified and for `σ^cr(τ)`, the type with `N=0`, is … ; for ramified `F` and for `σ(τ)=st⊗(θ∘det)` the statement is obtained by the route above from §4.4, §1.7 and SmoothRepresentationsOfLocalGroups SR.3.2 and SR.5.2."
- C02 (consumer sentence about §6.13) — repaired: "§6.13 states the finiteness of `Ext¹` with a fixed central character, at every prime, that ModpRepresentationsOfGL2OverLocalFields §1.4 relies on"; §1.4 of that roadmap now cites §6.13 in its statement and its *Needs:* line.
- C03 (attribution of §4.10 in §6.12) — repaired: "otherwise from Dospinescu's de Rham extension argument, which at every prime needs only … (Corollaries 2.24 and 2.26); here its all-prime form is the de Rham self-extension bound of §4.10."
- C04 (description: file count, CohomologyComparisonsPartII §4.6, the changed Lean line) — repaired: the description says "Files changed: 24 README files" and names four `Suggested.lean` files; the head changes exactly those 28 files, and CohomologyComparisonsPartII gains §4.6.
- C05 (§0.2, "general p-adic field") — not repaired: lines 92 and 95 are unchanged; C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §4.12 source line: the two sources cover `F` unramified and `σ^cr(τ)` | The three cases of `τ` | Principal series, cuspidal: `σ=σ^cr`, dims `q+1`, `q−1`; scalar: `σ^cr=θ∘det` (dim 1), `σ=st⊗θ∘det` (dim `q`), not in either source | Scope of the sources stated correctly; the remainder is assigned to the route | none |
| §4.12 source line: the sections named for the remaining cases | §4.4, §1.7 of this README; SR.3.2, SR.5.2 on main | All four exist; they are the sections of the unchanged *Needs:* line; SR.5.2 holds the classical parameters and generic convention | The second clause names nothing beyond the *Needs:* line | none |
| §6.12 route: reducedness when `τ` extends to an irreducible representation of `W_{ℚ_p}`, at `p = 3` | §4.9 against §4.10 at `p = 3` | §4.9 is stated for `p ≥ 5`: not applicable; §4.10 holds "for every prime" and states the one-dimensional de Rham self-extension space for distinct weights `a<b` | The link to §4.10 is the right one and the attribution now separates the argument from its all-prime form | none |
| §4.10 against CDNKISIN Theorem 4.1 (sampled, cited by the changed sentence) | Hypotheses and prime | Source: `V₀` absolutely irreducible of dimension 2, `E` a finite-dimensional quotient of the deformation ball, `End_{E[G]}V=E`; density iff de Rham with weights not all equal; no condition on `p` | Agrees with §4.10 (rank two: "not all equal" = distinct) | none |
| Consumer sentence on §6.13 | ModpRepresentationsOfGL2OverLocalFields §1.4 at this head | Its statement: `Ext¹_{G,ζ}(π, π′)` finite-dimensional "by PadicLocalLanglandsForGL2Qp §6.13"; its *Needs:* lists §§2.7, 5.1, 5.2 and 6.13 | True | none |
| Description against the head | Counts | Closures 32+2+2+5+4+1 = 46 (title); units 11+6+3+3+2+1+2+1+1+3+1+1 = 35 in 12 suppliers; 24 README and 4 Lean files changed, as listed | Agree | none |
| Description: sentences on this roadmap | Row "§4.12, §6.12, §6.13"; the two declarations left open | Folder adds exactly those three sections (67 insertions, 0 deletions); the two tokens against this roadmap still stand in ModpRepresentationsOfGL2OverLocalFields and PadicLocalLanglandsForGL2QpPartII | Agree | none |

The rows for the untouched statements stand as in the previous review, of `a20f6c9`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.12 | PadicLocalLanglandsForGL2Qp §4.4 | yes | yes | types `σ(τ)`, `σ^cr(τ)` and their occurrence property |
| §4.12 | PadicLocalLanglandsForGL2Qp §1.7 | yes | yes | classical correspondence in the geometric normalization |
| §4.12 | PadicLocalLanglandsForGL2Qp §0.3 | yes | yes | tame characters and the Teichmüller lift (*Needs:* line, unchanged) |
| §4.12 | SmoothRepresentationsOfLocalGroups SR.3.2 | yes (main) | yes | inertial classes in the Bernstein decomposition |
| §4.12 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes (main) | yes | classical parameters and the generic convention |
| §6.12 | PadicLocalLanglandsForGL2Qp §4.10 | yes | yes | all-prime de Rham self-extension bound; own section |

- Source locators checked against the text: 1 (CDNKISIN Theorem 4.1 and Remark 4.2, printed p. 14, CDNKISIN lines 491–512, arXiv:2204.11217v2); the LLHL19 and BHHMS23 locators of §4.12 are unchanged and were read by the previous review.
- Cross-roadmap citations resolved: 2 supplier sections on main (SR.3.2, SR.5.2) and the consumer sections named in the changed list line (ModpRepresentationsOfGL2OverLocalFields §1.4; its §5.7 and LocalGaloisDeformationRingsPartII and AutomorphicCongruences as in the previous review, still citing §4.12 and §6.12).
- Record: no heading, layer, item or Lean declaration removed or retitled; against the merge base the folder has 67 insertions and 0 deletions; the three changed lines each replace one sentence.
- Seeded sample: only §4.10 lies in text the change cites; checked above. The other targets are in untouched text.
- Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): two `sorry` warnings (lines 108 and 147), nothing else. The worker's automatic checks all passed.
- Changes outside the folder: none outside the 24 roadmap folders of this pull request.
- Duplication and library declarations: no statement changed, none opened anew.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2QpPartII, LocalGaloisDeformationRings and ModpRepresentationsOfGL2OverLocalFields as in the previous review; nothing shared. One other open pull request changes this folder and merges cleanly with this head; the description names it.

Source independence: changed passages only; 3 passages compared with 1 source read this round (CDNKISIN §4.1) and the 2 of the previous review (LLHL19, BHHMS23), none shared; largest share COLMEZ10, 32 of 160 reference links. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: §4.12 gives the explicit tame case of Henniart's inertial local Langlands correspondence as used by Le–Le Hung–Levin (2019) and Breuil–Herzig–Hu–Morra–Schraen (2023); §6.12 the type modules by which Paškūnas (2015, 2016) proves Breuil–Mézard for generic `ρ̄`; the roadmap builds Colmez's (2010) correspondence. Rests on the README's summary and LLHL19 §2.3.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
