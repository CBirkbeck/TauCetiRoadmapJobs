# Review of FiniteTensorAndExactModuleCategories (pull request #5442 at 8d1b967)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review accepted (`cccde23`), so this round reads the pull request's title and description, as they stand now, against the folder's change (one paragraph break in §3.1, 4 lines added and 2 removed against `main`). What they say of this roadmap is what the head shows: the remark that the representability used in §3.2 does not use Layer 2 opens a paragraph of its own after the *Needs:* paragraph of §3.1, and no statement, hypothesis, source locator or Check of the folder changes. Accepted: no findings, no small corrections, no format notes, and nothing left for a human to decide.

## Previous findings

- None: the previous review, of `cccde23`, raised no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: in §3.1 "the remark that the representability used in 3.2 does not use Layer 2" leaves the *Needs:* paragraph | diff of the folder against `main` | *Needs:* paragraph ends "…use Layer 2."; blank line; next paragraph opens "The core representability used in 3.2 does not use Layer 2", then the adjunction sentence and [EGNO] §7.9 locators, unchanged | description agrees with the head | none |
| Description: outside six named roadmaps "no statement, hypothesis, source locator or Check changes" | this folder's diff: `README.md` only, 4 insertions, 2 deletions; this folder is not among the six | 0 headings, 0 Lean lines, 0 locators changed; "does not" became "does not use Layer 2" | true of this folder | none |
| Description and title: "nine roadmaps on `main`"; "those six"; "Five changes are not about cycles" | diffstat against `main`; the description's own lists | 9 roadmap folders, 13 files, no file elsewhere; 6 roadmaps named in the exception sentence; 5 paragraphs follow (first to fifth) | counts agree | none |
| 3.1 (cited by the moved remark), `internalHom_representable`: `X ↦ Hom(X⋅m, n)` is representable without Layer 2 | `Vec_k` on finite modules over `A = k[ε]/(ε²)`, `X = k²`: `(m,n) = (A,A)`, `(k,k)`, `(0,n)` | `(A,A)`: `Hom_A(A²,A)` dim 4 = `Hom_k(k², A)` dim 4. `(k,k)`: 2 = 2. `(0,n)`: zero functor, represented by 0. `k⋅k = k` not projective, so `M` not exact | representable although `M` is not exact; the Lean statement assumes linearity and right exactness in `C` only, no exactness of `M` | none |

The rows of the previous review, of `cccde23`, stand for every other statement: the folder is unchanged since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | no other roadmap (0.3, Layers 1 and 2 of this one) | n/a | n/a | the one section this pull request changes has no cross-roadmap citation |

- Folder diff since `cccde23`: empty. Folder diff against `main`: one paragraph break in §3.1; the README at the merge base and at this head have the same 4 layers and headings, and `Suggested.lean` is unchanged.
- Title and description read against the head: 3 sentences bear on this folder (the opening count of nine roadmaps, the sentence of exceptions, the §3.1 bullet); all agree with it. The pull request changes nine roadmap folders and no other file; it adds or drops no supplier, section or declaration of this roadmap.
- Elaboration of `TauCetiRoadmap/FiniteTensorAndExactModuleCategories/Suggested.lean`: four `sorry` warnings (lines 66, 72, 82, 90), nothing else. The elaborated types of the four theorems each carry the `Category` instances of `C` and `M` (and `N`), so no binder was lost.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed for this folder; one note about form (`import Mathlib`), not raised.
- Overlap: the one other open pull request that changes this folder merges cleanly with this head, and the description says the two have no fixed order; this head also merges cleanly with `main`. No cited id is dropped by an open pull request, and this change drops none. No cross-roadmap citation or Lean name of the README is unresolved.
- Source locators: none re-read this round (no passage changed since `cccde23`); the locators checked by the earlier reviews stand.
- Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, BraidedFusionAndModularData; each consumes this roadmap's sections by citation; nothing shared.

Source independence: changed passages only; no passage changed since `cccde23`, so none compared this round (an earlier review compared 2 passages with 2 sources, none shared); largest share EGNO, 21 of 27 bracketed citations; contents not compared (no layer added, removed or reordered).

Research link: Layers 2–3 are the exact module categories and internal-Hom reconstruction of Etingof–Ostrik and Ostrik as presented in Etingof–Gelaki–Nikshych–Ostrik (2015, ch. 7), in the weaker-hypothesis form of Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

## Not verifiable

- None.

## Source issues

- none

## For the human reviewers

- none
