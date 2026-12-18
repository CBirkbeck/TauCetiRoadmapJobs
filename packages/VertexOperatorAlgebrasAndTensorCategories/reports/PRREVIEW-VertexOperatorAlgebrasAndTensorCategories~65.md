# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6434 at b0040f5)

**Verdict:** accepted

**Summary.** An incremental re-review at an unchanged head: the folder has 0 changed lines since the previous review, and this round reads the pull request's title and description against it. The description now states the last README commit, so the previous small correction is repaired, and no sentence about the change is contradicted by the head. There is no finding; one small correction, on two paragraphs of the description that give opposite statuses for the same author-side checks, does not block. The licence question is left for a human, as before.

## C01 — Two passages of the description give opposite outcomes for the same two author-side checks

A reader cannot tell from the description whether the actual-field and the same-variable normal-order comparisons were qualified. The opening section says "The complete 249-line Operators consumer also passed on qualified 23207.od in job operators-full-source-23207-20261217-05" and "The complete same-variable normal-order consumer passed"; the later section "Complete field-locality and normal-order source interfaces" still says of the 249-line consumer that "its outcome is **UNKNOWN** after transport loss, and it has not been replayed" and that the normal-order consumer "remains **UNRUN**". The later section was written for an earlier state and only its last sentences are marked as such ("At that earlier checkpoint").

Neither passage describes the folder's change, and no stated result depends on it. It would be enough to open the later paragraph with "At that earlier checkpoint", or to replace its two status sentences by a pointer to the opening section.

## Previous findings

- C01 — repaired: the description now ends its opening section "Current head `b0040f5…` also names Tau Ceti `LaurentPolynomial.derivative` and Mathlib's scoped convolution action in §0.2a … it changes 19 README lines … and changes no target"; "body-only update" is gone.

The previous report had no finding (R).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.2a example cited by the description: `D(p)=coeff(p,1)·X²`, `Y(p,z)=M_(p+zD(p))`, operator law fails at state X, mode −1, vector X | p = X: `X_(−1)=M_X`, `X_(−2)=M_(X²)` | `[D,X_(−1)]X = D(X²) − X·X² = −X³`; `(∂Y(X))_(−1)X = X²·X = X³`; `D²=0`, `D(1)=0`, `Y(Dp,z)=M_(Dp)=∂Y(p,z)` | as the description and line 148 say; sides differ over ℂ | none |
| Description: the head commit "changes 19 README lines, leaves Suggested.lean and metadata bytes unchanged" | the head commit's own diff | README 9 insertions, 10 deletions = 19; no other file | true | none |
| Description: "This PR changes README §§0.2a/1.2a and the source appendix, plus only the Suggested.lean module docstring" | the six README hunks and the one Lean hunk against the merge base | hunks at 0.2a (line 102), 1.2a (line 515), maintained-source appendix (lines 3365, 3386, 3592); Lean hunk inside the module docstring, 0 declarations | true | none |
| Suggested.lean docstring, as the description reports it: Tau Ceti provides `FormalVertexAxioms`, morphisms, weak modules with restriction, quotient, pullback | pinned Tau Ceti `Algebra/Vertex` | `FormalVertexAxioms.Hom` and `Hom.map_translation` in `Hom.lean`; `WeakModule` in `Module/Basic.lean`; `restrict`, `quotient` in `Module/Restrict.lean`, `Module/Quotient.lean` | as stated | none |

The rows of the previous reviews for the folder's untouched statements stand as in the previous review, of `b0040f5`.

- Source locators checked against the text: none due; the folder is unchanged, the README flags no locator as unverified, and the eight seeded targets lie in untouched text that the earlier reviews passed.
- Library declarations opened at the pin: Tau Ceti `FormalVertexAxioms.Hom`, `Hom.map_translation` (`Algebra/Vertex/Hom.lean`), `WeakModule` (`Algebra/Vertex/Module/Basic.lean`), `WeakModule.restrict`, `WeakModule.quotient`.
- Cross-roadmap citations resolved: none in changed sections (no section changed), so no citation table is due.
- Record comparison: 11 layers at the merge base, none removed, retitled or added; no heading or Lean declaration removed; the pull request changes only the two files of this folder.
- Dependency check: `depcheck: 41 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message and declares nothing, so no signature comparison or one-tactic probe applied.
- Overlap check: read TensorGroupActionsAndEquivariantization, AffineLieAlgebraTensorCategories, FiniteTypeAVOARealization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; nothing shared (the two open ones named second and third cite this roadmap's sections as a supplier and own none of its objects). The two other open pull requests touching this folder merge cleanly with this one.
- Pull request text: title and the whole live description (about 41,000 characters) read against the head; the hosted build, validate and sections checks it reports as passing do pass on this head; no sentence about the change contradicted; no summary block; one internal inconsistency (C01).

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared; no largest-share source recomputed and contents not compared (no layer added, removed or reordered).

Research link: the roadmap plans Zhu's modularity of characters, the Huang–Lepowsky–Zhang logarithmic tensor category theory and Huang's rigidity and modular tensor category theorem for rational C₂-cofinite vertex operator algebras; this change serves the foundations (Layers 0–1) those theorems rest on. Rests on the README's statement of purpose and its sources Hua95, Hua95TensorIV.

Scope: mainstream mathematics — Huang, Commun. Contemp. Math. 10 suppl. 1 (2008) 871–911; Zhu, J. Amer. Math. Soc. 9 (1996) 237–302; Huang, J. Pure Appl. Algebra 213 (2009) 458–475; Huang–Lepowsky–Zhang I, Springer 2014 (later parts arXiv). Venues verified in Crossref's publisher records; texts read on arXiv.

## Not verifiable

- The description's author-side verification reports (job names, module and endpoint counts, axiom reports, result hashes, the Tau Ceti pull requests it names): nothing in this pull request lets a reader check them, and they are not declarations of this change.

## Source issues

- none

## For the human reviewers

- Licence: the README's source appendix names declarations and files of `jcguu95/Lean_VOA` (Apache-2.0 per the README), including its formal-calculus files, and the description says comparison proofs adapt that material; whether this fits the project's licence is yours to read.
