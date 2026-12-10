# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4856 at 1b8ac42)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `0383a67`, so this round read the pull request's title and description against the folder's change and re-checked the two supplier sections whose text moved (EndoscopicTransferAndUnitaryTraceComparison §§2.17–2.18, which gained source notes only). The title and description agree with this head for everything they say about this roadmap. Accepted: no finding, two small corrections (one on the description, one on the contracts inherited from `main`) and one format note on untouched text, none blocking; nothing is left for a human to decide.

## C01 — Eight open pull requests add a different EndoscopicTransferAndUnitaryTraceComparison §2.17, and the description names one

This roadmap cites EndoscopicTransferAndUnitaryTraceComparison §2.17 (compact closure of the support of orbital integrals on a maximal torus) in the route and *Needs:* line of §3.2, the Layer 3 dependencies, the Scope and ownership and its supplier contract. The description says that #4629 adds a §2.17 on another subject and that this pull request is rebased on it. At their heads #4172, #4186, #4189, #4349, #4355, #4396 and #4628 add the same heading, "2.17 Twisted weighted orbital terms and weighted distributions", so a reader who merges one of those first finds this roadmap's five citations of §2.17 pointing at the wrong section. The second to merge renumbers its addition and its citations; the sentence on #4629 would be right if it named all eight ("#4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each add …; whichever of them merges before this pull request, its §2.17 takes a number that README does not use, and the citations in ExcursionOperatorsAndSpectralActionPartII follow").

## C02 — Thirteen supplier contracts inherited from `main` stay declared

The README still declares thirteen contracts on SmoothRepresentationsOfLocalGroups, HeckeStacksAndLocalShtukas, BunGAndNewtonStrata and EndoscopicTransferAndUnitaryTraceComparison (for example the normalized Bernstein-centre restriction to Levis and the all-weight shriek trace formula), all as on `main`; this pull request adds none and closes three. Not blocking. The repair is the same as for the three closed here: state each in its supplier as a new section at the end of the layer named in the contract and cite it, or state it in this roadmap where it is special to it. The description already says which two it keeps deliberately (the Kazhdan decomposition, in part, and character independence).

## N01 — Untouched text: sources are still cited by line numbers of a private text extraction

63 lines outside the passages this pull request changed carry "H26 line N", "HKW22 line N", "FS24 line N", "FU25 line N" or "KAL18 line N" beside the published locators (for example the convolution conventions and the locator of §0.3). A reader with the papers cannot find these. For a separate pull request: keep the theorem, section and printed page, and drop the line numbers.

## Previous findings

- The report on `0383a67` had no finding (R) and no small correction.
- N01 (format note) — not repaired: untouched text, 63 lines still carry "line N" locators; written again as N01 above.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Contract on EndoscopicTransferAndUnitaryTraceComparison §2.18 (finitely many classes of maximal tori), supplier text now with a note that the kernel, not all of H¹(F,N), classifies | G = T the norm-one torus of a quadratic E′/E; GL₂ over ℚ_p, p odd and p = 2 | G = T: one class; kernel of H¹(E,T) → H¹(E,T) has 1 element, H¹(E,T) = E^×/N(E′^×) has 2. GL₂: 1+3 = 4 and 1+7 = 8 | supplier's statement (kernel) is the right one; finiteness, all this roadmap uses, holds either way | none |
| Contract on §2.17 (compact closure in T(E)), supplier statement unchanged, source note added | GL₂, diagonal T, f = 1_K; SL₂(ℚ₃), γ = [[0,−1],[1,0]] | nonvanishing set {a,b ∈ 𝒪^×, a ≠ b}, closure T(𝒪) compact; class of γ contains entries 3^(±2m), unbounded in G | agrees: claim is about T(E), as this README states it | none |
| Description: "closes 60", "55 new units in 12 supplier roadmaps", "README files (37) and four Lean files" | counted at this head | 58 + 2 = 60; table rows 3+3+13+10+1+2+8+7+2+4+1+1 = 55 in 12 rows; 37 README.md and 4 Suggested.lean among 41 changed files | agrees | none |
| Description: this roadmap keeps the Kazhdan contract with one appended sentence and keeps character independence as on `main` | the README's contract paragraphs and slug counts | Kazhdan contract ends with the sentence naming §§2.20–2.21 and "the rest"; the independence slug occurs 8 times, text as on `main`; 13 distinct slugs remain, 3 closed (§§2.17, 2.18, 2.19) | agrees | none |
| Description: conflicts with #5059 "on six lines" and with #4629 in the Layer 0 and Layer 4 dependency lines | three-way merge of this README with each head | #5059: 6 conflicts (Layer 1, 2, 5 dependencies; *Needs:* of §§2.4 and 5.1; one Scope paragraph). #4629: 2 conflicts (Layer 0 and Layer 4 dependencies, AG2.6 → §§AG2.6.12–AG2.6.13) | agrees; an order is stated for each | none |

The rows for the other statements stand as in the previous review, of `0383a67`.

- The folder is identical at `0383a67`, at `1b8ac42` and at the pull request's later tip; no section of it changed, so there is no table of changed-section citations.
- Cross-roadmap citations resolved again: 6 (EndoscopicTransferAndUnitaryTraceComparison §§2.17–2.21 at this head; SmoothRepresentationsOfLocalGroups §SR.3a.1). §§2.17 and 2.18 changed since `0383a67` by one source note each; their statements and hypotheses are unchanged.
- Source locators checked against the text: 0 new (no locator of this folder changed); library declarations opened: 0 (the Lean file is unchanged).
- Record: 7 layers at the merge base and at the head, no heading or Lean declaration removed, added or retitled.
- Files changed by the pull request: 41, all in this folder and the 36 other roadmap folders that are its own.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 164 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51; the elaborated signature keeps all its binders.
- Title and description: every sentence about this roadmap read against the head; the title's count matches the description's at this head.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and EndoscopicTransferAndUnitaryTraceComparison (the list by results and headings is empty); nothing shared. The sections this roadmap cites are owned by EndoscopicTransferAndUnitaryTraceComparison §§2.17–2.21; the description states an order for the conflicts with #4629 and #5059; the eight adders of a §2.17 are C01.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared; largest share H26, as in the review of `0383a67` (56 of the 98 README lines that carry a source locator); no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, with the inner-form map τ_G; it uses the character formula of Hansen–Kaletha–Weinstein (HKW22), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.1.

## Not verifiable

- Kazhdan 1986, Theorem 0: not opened; it is cited only through H26 §2.1 and EndoscopicTransferAndUnitaryTraceComparison §2.20.
- The description beyond the part quoted to this review was read at the pull request's later tip, where this folder is unchanged; its sentences about other folders were not checked here.

Automatic checks set aside as false positives: a hand run of the checks reports the pull request's 36 other roadmap folders as changes outside the folder; they are the pull request's own, and nothing else outside the folder changes.

## Source issues

- none

## For the human reviewers

- none
