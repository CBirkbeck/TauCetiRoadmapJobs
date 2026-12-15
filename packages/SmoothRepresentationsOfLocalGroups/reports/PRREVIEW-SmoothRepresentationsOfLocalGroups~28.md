# Review of SmoothRepresentationsOfLocalGroups (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `6dc83a9` (0 lines), so this round read the pull request's title and description against this head. Every sentence they make about this roadmap agrees with the head: one new unit, §SR.5.4, 34 added lines and none removed, no Lean declaration touched, and the second §SR.5.4 that #4856 adds is stated with its order. There is no finding and no small correction; one format note is carried over, not blocking. Nothing is left for a human to decide.

## N01 — The restriction of a parameter to inertia is a pinned Tau Ceti declaration

`TauCeti.WeilDeligneParameter.inertialType` (`TauCeti/RepresentationTheory/WeilDeligne/InertialType.lean`) restricts a Weil–Deligne parameter to inertia. Naming it where §SR.5.4 restricts ρ_π to I_F (line 4552) would tie the section to the pinned carrier, as the README does with `WeilDeligneParameter.IsFrobeniusSemisimple`.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (at `6dc83a9`) had no finding; its small correction and format note are accounted for here.

- C01 (Weil group namespace in §SR.6.1) — not repaired: deferred (D01)
- N01 (pinned `inertialType`) — not repaired: line 4552 still restricts ρ_π to I_F in prose only; N01 above.

## Verified sound

| statement | instances tried | values computed (source side / roadmap side) | result | change |
|---|---|---|---|---|
| SR.5.4 (cited by the description; unchanged), n = 2, τ trivial | 1_G, Steinberg, unramified principal series | 1_G: unramified, N = 0, 1_K once; St: N ≠ 0, St^K = 0; principal series: dim π^K = 1. Matches Check 2 | holds | none |
| SR.5.4, n = 1 | π = χ, τ a character of I_F | ρ_χ on I_F is τ iff χ on O_F^× is τ∘Art_F; N = 0 automatically; equals Check 1's σ(τ) | holds | none |
| Description: "35 new units in 16 supplier roadmaps" | table rows summed | 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35 in 16 rows; this roadmap's row: §SR.5.4, one heading added at the head | agrees | none |
| Description: "45 gap declarations … 25 … 2 … 1 … 17" | sum | 25+2+1+17 = 45, the title's number | agrees | none |
| Description: "README files (24) and eight Lean files" | diff against the base at this head | 24 README files and 8 `Suggested.lean` files changed; 32 files in all; none outside the pull request's 24 folders | agrees | none |
| Description: gaps declared on §SR.5.2 "now that roadmap's §3.6" | consumer at this head | consumer line 260: "3.6 Principal-series and minimal-stratum test families"; no `gap:` token left in it | agrees | none |
| Description: "states no Bushnell–Kutzko types beyond the Iwahori case other than its maximal distinguished cuspidal types" | Scope sentence, line 5063; §SR.5.4 lines 4559–4562 | Scope excludes types beyond those cases; §SR.5.4 takes σ(τ) as an input theorem and constructs no type | agrees | none |
| Description: tenth citation is "SmoothRepresentationsOfLocalGroups §SR.5.4" | consumer lines 450, 603, 605 | §6.3's needs line cites §SR.5.4 (*inertial-k-types*); contract lines 603 and 605 list it | agrees | none |
| Description: "#4856 also adds a §SR.5.4 … the second to merge renumbers" | open heads | #4856 and this head conflict in this README; both add §SR.5.4; order stated | agrees | none |

The rows of the previous review for untouched statements stand as in that review, of `6dc83a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.5.4 | this roadmap *classical-llc-normalization*, *bernstein-components*, *bernstein-decomposition*, *compact-induction*, *distinguished-cuspidal-types* | yes | yes | unchanged since `6dc83a9`; no other roadmap is cited by it |
| CompletedCohomologyAndLocalGlobalCompatibilityPartII §6.3 (consumer, this head) | SmoothRepresentationsOfLocalGroups §SR.5.4 | yes (line 4544) | yes | the consumer converts through τ∨ as the consumers row at line 4953 says |

- Source locators read at the text: none this round; no passage changed, and none of the 15 targets of the seeded sample lies in a changed passage.
- Library declarations opened at the pin: none anew; `TauCeti/RepresentationTheory/WeilDeligne/InertialType.lean` as in the previous review.
- Cross-roadmap citations resolved: 4 (the consumer's lines 450, 603, 605 and its §3.6 heading at this head).
- Dependency check: `depcheck: 31 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration of `Suggested.lean` (not changed by the pull request): 12 `sorry` warnings, no error. No statement was added or changed, so no signature was compared anew.
- Record: against the merge base the folder has 34 insertions and no deletion; no heading, layer, item or Lean declaration removed.
- Pull request text: title and description read in full, including the part on other open pull requests; every sentence about this folder agrees with the head, and no change of this folder is left unstated.

Overlap check: read LocalFactorsOfTwistsAndTypes, SmoothRepresentationsOfLocalGroupsPartII and LocallyAnalyticRepresentationsOfLocalGroups as in the previous review; nothing shared. #4856 adds another §SR.5.4 and conflicts in this README, which the description states (the second to merge renumbers); #3027 and #5417 merge cleanly.

Source independence: changed passages only; no passage changed, so 0 passages compared with 0 sources this round; largest share Ber92, 43 bracketed citations; no layer added, removed or reordered, so contents were not compared.

Research link: §SR.5.4 is the inertial local Langlands correspondence for GL_n in the potentially crystalline case (Schneider–Zink 1999 and Dat 1999, as stated by Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin 2016, Theorem 3.7), used in patching and in density of potentially crystalline points; rests on CEGGPS §3.6 and Remark 3.8 and on the consumer's §§6.2–6.3.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
