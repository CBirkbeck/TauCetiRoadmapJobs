# Review of DerivedModuleAlgebra (pull request #5313 at 405d8d2)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review: the folder has not changed since the head the previous review accepted, so the round read the pull request's title and description against this head, and they agree with it. Every sentence about this roadmap holds (§0.26 as the last unit of Layer 1, what it states and how it follows from §S.1, the overlap with #5319's §S.2 and how it is settled), and so do the counts. There are no findings, no small corrections and one format note carried from the previous review; nothing is left for a human to decide.

## N01 — The layer guide does not place §0.26, and its number suggests Layer 2

Under "How to read the build" (`TauCetiRoadmap/DerivedModuleAlgebra/README.md` line 61), Layer 1 is §§0.I.1–0.3 with §S.1, and §§0.4–0.25 are the cotangent layer, so a reader looking for §0.26 by its number looks after §0.25 in Layer 2. The description explains the numbering; the README does not. One added clause there would place it, for example "§0.26, in Layer 1, gives the homological edge morphisms and five-term sequence of §S.1".

## Previous findings

- none: the previous report (of `75279ac`) had no finding. Its small correction C01 (the description did not say which of §0.26 and #5319's §S.2 stays) is repaired: the description now says that whichever merges second drops its own section and consumer sentence and repoints the citations. Its format note N01 stands (above).

## Verified sound

The folder's diff since `75279ac` is empty, so no statement changed. The description cites §0.26; one row for it, with a fresh instance, and rows for the description's own claims.

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.26 edge morphisms and five-term sequence | `C_(1,0) = ℤ·b`, `C_(0,0) = ℤ·e`, `d_h b = 2e`, all else zero | `H_0(Tot) = ℤ/2`, `H_1 = H_2 = 0`; `E²_(0,0) = ℤ/2`, `E²_(1,0) = ker 2 = 0`; edge `E²_(0,0) → H_0` iso; sequence `0 → 0 → 0 → 0 → 0 → 0` | true | none |
| Description: "7 new units in 5 supplier roadmaps" | headings added at this head | SchemeKTheoryOperations 5.17, 6.14; KTheoryFiniteLocalFields 1.11, 6.15; K3BlochGroups 5.9; SpectralSequencesAndConvergencePartII 4.5; DerivedModuleAlgebra 0.26: 2+2+1+1+1 = 7 | true | none |
| Description: "5 gap declarations become ordinary citations" in 3 consumers | gap tokens removed by the diff | CohomologyOfGroups 3 (low-degree sequence, flat Künneth, least period; 0 tokens left); RefinedTraceMethodsPartII 1; SymplecticReidemeisterTorsionModSquares 1: 5 | true | none |
| Description: 24 requests, 17 not closed | rows of the table | 17 rows; 5 closed + 2 kept + 17 = 24 | true | none |
| Description: "README files only (8)" | diffstat against `main` | 8 files, all `README.md`; nothing outside the eight folders | true | none |
| Description: §0.26 last unit of Layer 1, after §0.3; Layer 2 is §§0.4–0.17 and §0.25 | README headings | 0.26 at line 1176, after 0.3 (line 1111), before Layer 1's Examples; Layer 2 holds 0.4–0.17 and 0.25 | true | none |
| Description: §S.1 states the sequence only in cohomological indexing | README §S.1 | five-term sequence `0 → E₂^{1,0} → E¹ → E₂^{0,1} → E₂^{2,0} → E²`; the "Homological form" paragraph gives pages, `d_r` and `E^∞` only | true | none |
| Description: #5319 adds §S.2 with the same morphisms and sequence, plus clauses §0.26 lacks | DerivedModuleAlgebra README at #5319's head, lines 1025–1056, 2925 | same hypotheses and sequence; extra: edge maps on classes, image of `e_n = F_0 H_n`, kernel of `e′_n = F_(n−1) H_n`; consumer sentence names §S.2 | true | none |
| Description: SchemeKTheoryOperations §5.17 follows §5.9 | that README at this head | 5.9 at line 1958, 5.17 at line 1964, then Layer 6 | true | none |

The rows for untouched statements stand as in the previous review, of `75279ac`.

Supplier citations of the changed section (the section the pull request adds; unchanged since `75279ac`):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.26 | DerivedModuleAlgebra §S.1 | yes (README line 879) | yes: increasing column filtration, `d_r` of bidegree `(−r, r−1)`, `E^∞_(p,q) ≅ F_p/F_(p−1)`, naturality in both indexings | a section of this roadmap; no other roadmap is cited |

- Source locators checked: none this round (no changed passage; §0.26 cites no source). The seeded sample falls in no changed text; of it only 0.26 is the pull request's, and it was read in full at `75279ac`.
- Library declarations opened: none new; the previous review's (Tau Ceti `Convergence.fiveTerm_exact`, cohomological only) stand.
- Cross-roadmap citations resolved: CohomologyOfGroups at this head cites §S.1 and §0.26 (its lines 1385, 1405, 1540, 1649, 2221); DerivedModuleAlgebra at the heads of #5319 (§S.2) and #5331 (nothing on this subject).
- Record: no heading, layer or Lean declaration removed against `main`; 33 lines added, 0 deleted; `Suggested.lean` unchanged.
- Automatic checks: the worker's all pass. My own run passes every check except the one set aside below.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DerivedModuleAlgebra/Suggested.lean` exits 0 with 33 "declaration uses `sorry`" warnings and nothing else. No signature changed, so no `#check` comparison or one-tactic probe was due.
- The generated merge-order block names #5319 and #5331 as also changing this folder, which agrees with the trial merges (both conflict in this README).

Overlap check: read DerivedDeRhamCohomology (main), EnhancedDerivedSheaves (main and #3923), SpectralSequencesAndConvergencePartII (main and this head); nothing shared with another roadmap. The one shared object is §S.2 of #5319, in this same roadmap; the description states the order rule.

Source independence: changed passages only; none changed since `75279ac`, so 0 new passages compared; as before, the 4 passages of the pull request (statement, route and Check of §0.26, the consumer sentence) against StacksHom §12.25, none shared. Largest share StacksMA, 45 of 196 locators; contents not compared, since no layer is added, removed or reordered.

Research link: §0.26 supplies the low-degree sequence of the homological Lyndon–Hochschild–Serre spectral sequence in CohomologyOfGroups 6.3–6.7 (Hochschild–Serre 1953, as that README cites it); the roadmap as a whole serves derived de Rham, prismatic and perfectoid theory (Bhatt 2012; Bhatt–Morrow–Scholze 2019; Bhatt–Scholze 2019). Rests on the READMEs.

## Not verifiable

- NSW (2.1.1), which §S.1 cites for the cohomological five-term sequence: the cached text is a landing page, not the book. The pull request's text does not cite it.
- The description's 17 reasons for declarations left open concern other roadmaps' contracts; only their count and the sentences about this roadmap were checked here.

Automatic checks set aside as false positives: my run of the checks without the list of this pull request's own folders reported the edits to CohomologyOfGroups, RefinedTraceMethodsPartII, SpectralSequencesAndConvergencePartII and SymplecticReidemeisterTorsionModSquares as changes outside the folder; all four are folders of this pull request with reviews of their own.

## Source issues

- none

## For the human reviewers

- none
