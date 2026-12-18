# Review of FusionExtensionsAndBrauerPicard (pull request #6631 at 8400cfa)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `789e66d`, made to read the pull request's title and description against this head. Accepted: there is no finding, and the description's sentences about this folder (16 changed lines, 0.3 consuming the two induction functors of TensorMoritaAndCentres §1.3, three needs lines and the contract narrowed) agree with the diff. Two small corrections, neither blocking: the unclear "Their" of the previous review stands, and the needs line of 0.1 lists a supplier's layer and sections under one mention of its name. One fact is left for the human reviewers.

## C01 — In the supplier contracts, "Their equivalence for invertible modules" follows the clause on centre transport, not the induction functors it refers to

Carried from the previous review; the folder did not change. A reader of the paragraph under "From TensorMoritaAndCentres" (lines 303–310) meets "and §§3.1–3.3 for braided centre transport. Their equivalence for invertible modules is proved in §0.3 here", and the nearest antecedent of "Their" is §§3.1–3.3 or the centre transport, neither of which 0.3 treats. What 0.3 proves (lines 94–95, "For invertible M prove these are equivalences") is about the two induction functors of the §1.3 clause two lines earlier. Naming the subject removes the doubt, for example: "That the two induction functors are equivalences for invertible modules is proved in 0.3 here."

## C02 — The needs line of 0.1 lists a layer and sections of TensorMoritaAndCentres after one mention of the roadmap, and this roadmap has sections with the same numbers

The needs line of 0.1 (line 70) reads "*Needs:* TensorMoritaAndCentres Layer 0, §§1.1–1.2, 2.1–2.2." This roadmap has sections 1.1, 1.2, 2.1 and 2.2 of its own, so the list after "Layer 0," can be read, by a person and by the repository's tools that build the section-level dependencies, as 0.1 needing this roadmap's own 1.1–1.2 and 2.1–2.2, which lie later than 0.1. The roadmap-level edge survives through "Layer 0", and the dependency check reports no problem today. Naming the roadmap before each kind makes the line unambiguous: "*Needs:* TensorMoritaAndCentres Layer 0 and TensorMoritaAndCentres §§1.1–1.2, 2.1–2.2."

## Previous findings

- The previous review had no finding (no R-numbered remark).
- C01 of the previous review — not repaired: "and §§3.1–3.3 for braided centre transport. Their equivalence for invertible modules is proved in §0.3 here." (contract paragraph, lines 307–308; the folder is unchanged since `789e66d`). Written again as C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: "FusionExtensionsAndBrauerPicard also changes 16 lines … three Needs lines and the contract" | diff of the folder against the base | 10 insertions + 6 deletions = 16; needs lines changed: 0.1, 0.3, 1.1 (three); contract paragraph gains §1.3 and §§3.1–3.3; 0 headings, 0 declarations | description agrees with the head | none |
| 0.3 consuming the two induction functors from TensorMoritaAndCentres §1.3 (cited by the description) | B=Vec; B=Vec_{C₃} with β(a,b)=ω^{ab}; symmetric B; non-invertible exact M | §1.3 comparisons differ by β(x,y)β(y,x): 1 on Vec, ω²≠1 at (1,1) on C₃, 1 for symmetric B (so ∂_M is the identity there); §1.3 builds both functors with no invertibility | 0.3's use (equivalence only for invertible M, isomorphism only when nondegenerate) fits what §1.3 gives | none |
| 0.1 needs: TensorMoritaAndCentres Layer 0, §§1.1–1.2, 2.1–2.2 | the supplier's headings at this head; this roadmap's own ids | supplier has 0.1–0.3, 1.1, 1.2, 2.1, 2.2; this roadmap also has 1.1, 1.2, 2.1, 2.2 | sections exist and state what 0.1 uses; the list is ambiguous in form | C02 |
| Contract sentence "Their equivalence … is proved in §0.3 here" | antecedents in the paragraph | nearest: §§3.1–3.3 (centre transport); intended: the two functors of §1.3 | unclear reference, no false statement | C01 |

The rows of the previous reviews for untouched statements stand as in the previous review, of `789e66d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TensorMoritaAndCentres Layer 0, §§1.1–1.2, 2.1–2.2 | yes (0.1–0.3, 1.1, 1.2, 2.1, 2.2 at this head) | yes | relative products (2.1), inverse witnesses and the module 2-equivalence (2.2), duals (1.1–1.2); form of the list: C02 |
| 0.3 | TensorMoritaAndCentres §1.3 | yes, added by this pull request at the end of Layer 1 | yes | both functors for a nonzero finite exact module, right action and left/right constraints; text of §1.3 unchanged since `789e66d` |
| 1.1 | TensorMoritaAndCentres §§3.1–3.3 | yes | yes | text of 3.1–3.3 unchanged since `789e66d` |
| Exact supplier contracts | TensorMoritaAndCentres §§0.1–0.2, 1.1–1.3, 2.1–2.2, 3.1–3.3 | yes | yes | the supplier's change since `789e66d` adds its §0.3, rewrites from 2.3 on, 3.4 and Layer 4; none of the cited sections changed |

- Source locators checked against the text: none new (the folder is unchanged; no seeded target falls in a changed passage; the README flags no locator as unverified).
- Venues verified for the scope line: 2 (the publishers' pages of both sources).
- Library declarations opened at the pin: none (the Lean file declares nothing and is unchanged).
- Cross-roadmap citations resolved: 4 rows above, against the supplier at this head.
- Record: the README at the merge base and at the head have the same 5 layers and headings; no item removed or reduced.
- Dependency check: `depcheck: 46 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the worker's checks all passed on this head; `lake env lean` on `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/Suggested.lean` prints nothing and exits 0 (no declaration, so no one-tactic probe and no signatures to compare).
- Pull request text: the title names the supplier's subject only; the description states that this folder is revised, by how much and how, and that §1.3 of the supplier is newly consumed. No heading, layer or declaration of this folder is removed. Its remaining paragraphs describe `TensorMoritaAndCentres`, which has its own review; the only files changed outside this folder are that roadmap's two files.

Overlap check: read ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, TensorMoritaAndCentres (scope as in the previous reviews; nothing in this folder changed); the two induction functors are owned by TensorMoritaAndCentres §1.3 and consumed here, their equivalence for invertible modules and the Pic(B)→Aut_br(B) comparison are owned here (0.3); nothing else shared. The two other open pull requests that change this roadmap merge cleanly with this one.

Source independence: changed passages only; 0 passages changed since `789e66d`, so none compared anew (the 2 compared in the previous review with ENO and DN stand, none shared); largest share ENO, 16 of 17 locator groups in the layers; contents not compared (no layer added, removed or reordered).

Research link: The headline targets are Theorems 1.1 and 1.3 of Etingof–Nikshych–Ostrik (2010); the Picard comparison of 0.3 is Davydov–Nikshych (2012 preprint), Theorem 4.3 and Corollary 4.6, which the roadmap reaches through general α-induction. Rests on the README's sources and the DN text read.

Scope: mainstream mathematics — headline targets in Etingof–Nikshych–Ostrik, Quantum Topology 1 (2010), no. 3, 209–273, and Davydov–Nikshych, Algebra & Number Theory 7 (2013), no. 6, 1365–1403; both venues read on the publishers' pages. No cited author matches the pull request's author; the change adds no target; suppliers are roadmaps on main.

## Not verifiable

- The numbering of the published version of [DN] (Algebra & Number Theory 7 (2013)): only arXiv v1 was read, which is the version the README cites.
- The [EGNO] locators of the supplier's sections: not read here; they belong to the review of that folder.
- Ownership against open pull requests rests on the closest roadmaps read for the previous reviews; other open roadmaps were not read in full.

Automatic checks set aside as false positives: run for this folder alone, the check on changes outside the roadmap folder reports the two changed files of `TensorMoritaAndCentres` as not being a supplier addition; that folder is this pull request's own revision with a review of its own, so it is no remark here.

## Source issues

- none

## For the human reviewers

- Authorship: the README's authorship paragraph (lines 26–29) names one AI system for the original draft; the pull request description names two others for this change. The README is not updated; whether it should be is yours to decide.
