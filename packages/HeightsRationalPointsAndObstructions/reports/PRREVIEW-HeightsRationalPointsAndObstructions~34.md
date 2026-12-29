# Review of HeightsRationalPointsAndObstructions (pull request #9835 at 0cb9f20)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of an unchanged folder. The title and description accurately identify the §1.20 supplier addition, its generality and its downstream use. There is one carried nonblocking bibliography correction on untouched text and no format note; no new human decision is needed.

## C01 — Untouched text: README, References, line 3105 gives Lieblich's paper the wrong title

In `TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md`, the reference labels arXiv math/0511244 “Moduli of twisted sheaves”, which misidentifies the cited work. Its [arXiv record](https://arxiv.org/abs/math/0511244) gives *Twisted sheaves and the period-index problem*. Correct the title in a separate pull request; this entry is unchanged from the merge base.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §1.20 still treats a curve over any field k, with c=log q for finite k and c=1 for infinite k; the previously accepted repair is unchanged.
- C01 — not repaired: the Lieblich reference at line 3105 still has the wrong title; carried as C01 above, for a separate pull request.
- Earlier C01 — not repaired: deferred (D01).
- N01 — repaired: §1.20 still explicitly cites SchemeAndStackFoundations §3.9 and §§3.4 and 3.9.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §1.20(b), cited by the description's normalization claim | k=𝔽₉, degree-two place v, E=O(v), ord_v(t)=1 | λ(E)=2 log 9=log 81; local sum=log 81; λ/log 3=4 | Normalizations agree with the consumer's base-3 height | none |

The other rows for untouched statements stand as in the previous review, of `37595dd`.

- Change verified: 0 lines since `37595dd`; against the merge base, 15 README insertions, no removed layer, item or Lean declaration.
- PR text: the supplier-additions paragraph agrees with §1.20 at lines 929–941 and the consumer entry at line 3036; the stated §3.9 collision and renumbering order are recorded.
- Sources: no changed mathematical locator or seeded target; one bibliographic record reopened for C01. No new source-text comparison was required.
- Library declarations reopened at the pin: `TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean:92`, `TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean:117`, `TauCeti/AlgebraicGeometry/CartierDivisor/Factorial.lean:258`; the three route inputs remain available.
- Cross-roadmap checks: SchemeAndStackFoundations §3.9 retains its smooth-family specialization; NeronModelsAndHeightsPartII §3.4 step (5), §3.5 and its supplier contract retain the claimed use of §1.20.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Fresh dependency check: `depcheck: 170 roadmaps, 1188 edges, 0 problem(s)`. Fresh section check: `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`.
- Direct elaboration of `Suggested.lean`: exit 0, seven `declaration uses sorry` warnings only; no Lean declarations changed. The outside-folder diff contains only the other five named roadmap folders and the authorized fingerprint-change record; the worktree remains unchanged.
- Filed text: none found.

Overlap check: the previous scope comparison of HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeightsPartII and ArakelovGeometryAndAbelianHeights stands; no ownership changed here. The description records the shared-folder order and which §3.9 addition is renumbered.

Source independence: changed passages only; 0 changed roadmap passages, so 0 new source-text comparisons. No layer was added, removed or reordered since the previous review; its wording and arrangement assessment stands.

Research link: §1.20 is the Néron-model form of the Néron–Tate pairing over function fields of curves, built from the extension of the Poincaré biextension to identity components (Milne, ADT, 2006, III Appendix C) and Conrad (2006) §9. NeronModelsAndHeightsPartII uses it for the regulator of the Birch–Swinnerton-Dyer formula over global function fields. This rests on the README, the consumer's README and the sources as read.

Scope: mainstream mathematics — §1.20 rests on Milne, *Arithmetic Duality Theorems* (Academic Press 1986; second edition BookSurge 2006, title page read), III Proposition 9.2 and Appendix C Proposition C.12, and Conrad, Enseign. Math. 52 (2006), Remark 9.9/Theorem 9.10 (venue as the references give it); arithmetic geometry; neither author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Carried limitation: Conrad's journal pagination was not verified; the previous review used the author's preprint, whose page 34 is cited.

## Source issues

- none

## For the human reviewers

- none

