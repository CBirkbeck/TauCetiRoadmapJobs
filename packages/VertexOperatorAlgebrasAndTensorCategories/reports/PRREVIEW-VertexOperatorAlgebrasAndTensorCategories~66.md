# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6434 at b0040f5)

**Verdict:** accepted

**Summary.** An incremental re-review at an unchanged head: the folder has 0 changed lines since the previous review, and this round reads the pull request's title and rewritten description against it. The new opening paragraph describes the change correctly (a revision of the roadmap's text in 0.2a, 1.2a and the source appendix, and of one Lean module docstring), and no sentence about the change is contradicted by the head. There is no finding; one small correction, carried from the previous review in weaker form, does not block. The licence question is left for a human, as before.

## C01 — Inside the collapsed block, two records still give opposite outcomes for the same two author-side checks

The description now places all author-side records in a collapsed block titled "Historical author-side qualification records and source references", and its opening says they are "historical evidence for their stated endpoints", so a reader is warned. Within the block the two passages still disagree in the present tense: "The complete 249-line Operators consumer also passed on qualified 23207.od" and "The complete same-variable normal-order consumer passed", against the later section "Complete field-locality and normal-order source interfaces", which says of the first that "its outcome is **UNKNOWN** after transport loss, and it has not been replayed" and of the second that it "remains **UNRUN**".

Neither passage describes the folder's change, and no stated result depends on it. Opening the later paragraph with "At that earlier checkpoint", or replacing its two status sentences by a pointer to the section "Latest author-side qualification and scope", would remove the disagreement.

## Previous findings

- C01 — partly repaired: the records now sit in a collapsed block titled "Historical author-side qualification records and source references"; the later section still says "its outcome is **UNKNOWN**" and "remains **UNRUN**". Written again as C01.

The previous report had no finding (R).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.2a example cited by the description: `D(p)=coeff(p,1)·X²`, `Y(p,z)=M_(p+zD(p))`; operator-law sides at state X, mode −1, vector X | p = X: `X_(−1)=M_X`, `X_(−2)=M_(X²)` | `[D,X_(−1)]X = D(X²) − X·X² = 0 − X³ = −X³`; `(∂Y(X))_(−1)X = M_(X²)X = X³` | sides differ, as the description says (−X³ and X³) | none |
| Description: "The changes are to the roadmap text and a Lean module docstring" | the pull request's file list and the Lean file | 2 files, both in this folder; README +253 lines; `Suggested.lean` 70 lines, 0 declarations, hunk inside the module docstring | true | none |
| Description: the head commit "changes 19 README lines, leaves Suggested.lean and metadata bytes unchanged" | the head commit's own diff | README 9 insertions + 10 deletions = 19; no other file | true | none |
| Description: "Current-head hosted build, validate and sections checks pass" | the hosted checks on `b0040f5` | build, validate, sections: each success; head of the pull request is `b0040f5` | true | none |

The rows of the previous reviews for the folder's untouched statements stand as in the previous review, of `b0040f5`.

- Source locators checked against the text: none due; the folder is unchanged, the README flags no locator as unverified, and the eight seeded targets lie in untouched text that the earlier reviews passed.
- Library declarations opened at the pin: none new; the folder is unchanged and the description's library claims are those the previous review checked (`FormalVertexAxioms.Hom`, `WeakModule` and its restriction and quotient).
- Cross-roadmap citations resolved: none in changed sections (no section changed), so no citation table is due.
- Record comparison: 11 layers at the merge base, none removed, retitled or added; no heading or Lean declaration removed; the pull request changes only the two files of this folder.
- Dependency check: `depcheck: 42 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message and declares nothing, so no signature comparison or one-tactic probe applied.
- Overlap check: read TensorGroupActionsAndEquivariantization, AffineLieAlgebraTensorCategories, FiniteTypeAVOARealization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; nothing shared, as in the previous review (the folder and the overlap facts are unchanged). The two other open pull requests touching this folder merge cleanly with this one.
- Pull request text: title and the whole live description (about 42,000 characters, the collapsed block included) read against the head; it says that the pull request revises the roadmap and which parts; no section, declaration or supplier is removed, so none is left unstated; no summary block; one internal inconsistency (C01).

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared; no largest-share source recomputed and contents not compared (no layer added, removed or reordered).

Research link: the roadmap plans Zhu's modularity of characters, the Huang–Lepowsky–Zhang logarithmic tensor category theory and Huang's rigidity and modular tensor category theorem for rational C₂-cofinite vertex operator algebras; this change serves the foundations (Layers 0–1) those theorems rest on. Rests on the README's statement of purpose and its sources Hua95, Hua95TensorIV.

Scope: mainstream mathematics — Huang, Commun. Contemp. Math. 10 suppl. 1 (2008) 871–911; Zhu, J. Amer. Math. Soc. 9 (1996) 237–302; Huang, J. Pure Appl. Algebra 213 (2009) 458–475; Huang–Lepowsky–Zhang I, Springer 2014 (later parts arXiv). Venues verified in Crossref's publisher records; texts read on arXiv.

## Not verifiable

- The description's author-side verification reports (job names, module and endpoint counts, axiom reports, result hashes, the Tau Ceti pull requests it names): nothing in this pull request lets a reader check them, and they are not declarations of this change.

## Source issues

- none

## For the human reviewers

- Licence: the README's source appendix names declarations and files of `jcguu95/Lean_VOA` (Apache-2.0 per the README), including its formal-calculus files, and the description says comparison proofs adapt that material; whether this fits the project's licence is yours to read.
