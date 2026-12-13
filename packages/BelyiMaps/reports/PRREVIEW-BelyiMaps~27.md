# Review of BelyiMaps (pull request #5319 at b85e5fc)

**Verdict:** accepted

**Summary.** An incremental re-review of 35 changed lines since `35182ab`: all of them lie in the two generated files `PROGRESS.md` and `STATUS.md`, which this head takes from `main` by merging it and which are now identical to `main`'s; the README and `Suggested.lean` are unchanged, so no statement, hypothesis, citation or Lean declaration changed. The description's sentences about BelyiMaps still hold at this head. Accepted, with no small correction and no format note. Nothing is left for a human to decide.

## Previous findings

The previous review, of `35182ab`, had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
| --- | --- | --- | --- | --- |
| 6.3's pointed counts `13, 71, 461`, which the changed status text cites as proved | degrees 1 to 5, by `a_n = n·n! − Σ_{k=1}^{n−1} k!·a_{n−k}` (index-`n` subgroups of the free group of rank 2) | `a₁ = 1`; `a₂ = 4 − 1 = 3`; `a₃ = 18 − 5 = 13`; `a₄ = 96 − 25 = 71`; `a₅ = 600 − 139 = 461` / README's row `(3) 13 71 461` | agrees | none |
| Layer 7's local model, which the changed status text cites: a connected finite cover of the punctured disc is `z ↦ zᵉ` | `e = 1, 2`; the disconnected double cover | `π₁ = ℤ` has exactly one subgroup of index `e`, namely `eℤ`: `e = 1` the identity, `e = 2` the squaring map; two disjoint copies are excluded by connectedness | agrees | none |
| Description: the repository's pin is Tau Ceti `f98bd9c`, Mathlib `9a422c5`, and the README states its record at `2fd255d` | `lake-manifest.json` at this head; README §What Tau Ceti supplies | manifest: `f98bd9c3c208…`, `9a422c5b432b…` / README: "Tau Ceti revision `2fd255d997f4`, with Mathlib revision `1b1ccf4b088b`" | agrees | none |
| Description: at `f98bd9c` degree 6 has its 16 groups, and 6.2's existence statement is `exists_monodromyRepresentation_eq` | the pinned Tau Ceti | `TauCeti.numTransitiveGroups_six : numTransitiveGroups 6 = 16` in `TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Basic.lean`; `ConnectedFiberNumberedCover.exists_monodromyRepresentation_eq` in `TauCeti/AlgebraicTopology/UniversalCover/Classification/NumberedFiber.lean`; the older name occurs nowhere | agrees | none |
| Description: #1791 conflicts in the first line of §Boundaries only by replacing it | this head's line; #1791's README | "Twelve roadmaps supply material to this one. The boundaries are stated once here." / "The supplier boundaries are stated once here." | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `35182ab`.

No changed passage cites another roadmap's section (the changed files are the generated progress and status reports), so there is no table of supplier citations in this round; the README's citations are unchanged since `35182ab`.

- Diff since `35182ab` read in full: 22 insertions and 13 deletions, in `PROGRESS.md` (one new report) and `STATUS.md`; both files are byte-identical to `main`'s. README and `Suggested.lean`: no line changed. None of the fifteen seeded targets lies in a changed passage.
- Library declarations opened at the pin: 5 (`numTransitiveGroups_six`, `ConnectedFiberNumberedCover.exists_monodromyRepresentation_eq`, `MarkedIsoClass.natCard_five` in `TauCeti/Combinatorics/PermutationTriple/ConnectedCount.lean`, `IsCoveringMap.exists_homeomorph_puncturedDiscPow_comp_eq_iff` in `TauCeti/Topology/Covering/PuncturedDisc.lean`, `RiemannSurface.riemannHurwitz` in `TauCeti/Analysis/Complex/RiemannSurface/Genus.lean`).
- The pinned Tau Ceti proves `natCard_five = 461`, while the README's list of what remains and the record line of 6.3 still list the counts `13, 71, 461` as remaining. The README states its record at `2fd255d`, and the description already says that the items its *Tau Ceti:* lines list as remaining are to be checked against `f98bd9c` in a revision of BelyiMaps; this is one such item, untouched by this pull request, and no remark.
- Folder's change against `main`: 39 insertions, 38 deletions in the README and one docstring line of `Suggested.lean`; 0 headings and 0 Lean declarations removed or added; no layer removed, retitled or added; no `gap:` token and no "must provide" contract in the README. The three-dot diff against `main` outside the pull request's ten roadmap folders is empty.
- Overlaps: #5417 merges cleanly with this head; #1791 conflicts in the README, as the description states. No id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none.
- Automatic checks: all of the worker's passed; its one note, on `import Mathlib`, is not a remark. `Suggested.lean` elaborates with `sorry` as the only warning (lines 113, 128).
- Dependency check output: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read NoncongruenceModularForms, GroupActionsOnRiemannSurfaces (both on `main`) and ProfiniteArithmetic (Completed), as in the previous review; nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since the diff changes no line of the README or of `Suggested.lean` (the changed files are generated reports that cite no source). Largest share of the README's locators: Girondo–González-Diez (about 20 mentions). Contents not compared, since no layer is added, removed or reordered.

Research link: per the README's overview and References, Layers 10–13 are Belyi's theorem (Köck 2004's proof), the faithful Galois action on dessins, Fried's branch-cycle lemma (1977) and the outer Galois action on π₁ of the thrice-punctured line (Deligne 1989; Szamuely 2009 §4.7); Layer 14 gives the semantics of the LMFDB Belyi database (Musty–Schiavone–Sijsling–Voight 2019). Rests on the README.

## Not verifiable

- The description's statements about the other nine roadmap folders were not checked here; each has a review of its own.
- The description's sentence that the cycle statistics are the same with and without the change was not recomputed.
- The conflict with #1791 was not trial-merged in this round: the two sides of the conflicting line were read, and that its other hunks merge stands as the previous review computed it.
- The *Tau Ceti:* names of the README were not rechecked at `2fd255d997f4` in this re-review.

## Source issues

- none

## For the human reviewers

- none
