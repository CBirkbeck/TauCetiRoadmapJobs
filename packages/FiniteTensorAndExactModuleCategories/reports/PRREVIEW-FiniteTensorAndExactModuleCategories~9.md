# Review of FiniteTensorAndExactModuleCategories (pull request #5442 at cccde23)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review accepted (`ca148cb`), so this round reads the pull request's title and description against the folder's change (one paragraph break in §3.1, 4 lines added and 2 removed against `main`). What they say of this roadmap is what the head shows: the remark that the representability used in §3.2 does not use Layer 2 opens a paragraph of its own after the *Needs:* paragraph of §3.1, and no statement, hypothesis, source locator or Check of the folder changes. Accepted: no findings, no small corrections, no format notes, and nothing left for a human to decide.

## Previous findings

- None: the previous review, of `ca148cb`, raised no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: "§3.1: the remark that the representability used in 3.2 does not use Layer 2" leaves the *Needs:* paragraph | diff of the folder against `main` | *Needs:* paragraph now ends "…use Layer 2."; new paragraph opens "The core representability used in 3.2 does not use Layer 2", followed by the adjunction sentence and the [EGNO] §7.9 locators, wording unchanged | description agrees with the head | none |
| Description: outside four named roadmaps "no statement, hypothesis, source locator or Check changes" | this folder's diff: `README.md` only, 4 insertions, 2 deletions | 0 headings, 0 Lean lines, 0 locators changed; only "does not" became "does not use Layer 2" | true of this folder | none |
| 3.1 (cited by the moved remark): `X ↦ Hom(X⋅m, n)` is representable without Layer 2 | `Vec_k` acting on finite modules over `A = k[ε]/(ε²)`, `X = k²`; `(m,n) = (A,k)` and `(k,A)` | `(A,k)`: `Hom_A(A²,k)` dim 2 = `Hom_k(k², Hom_A(A,k)=k)` dim 2. `(k,A)`: `Hom_A(k²,A)` dim 2 = `Hom_k(k², kε)` dim 2. `k⋅k = k` not projective: `M` not exact | representable although `M` is not exact; agrees with the Lean hypotheses (no exactness assumed) | none |

The rows of the previous review, of `ca148cb`, stand for every other statement: the folder is unchanged since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | no other roadmap (0.3, Layers 1 and 2 of this one) | n/a | n/a | the one changed section has no cross-roadmap citation |

- Folder diff since `ca148cb`: empty. Folder diff against `main`: one paragraph of §3.1; the README at the merge base and at this head have the same 4 layers and headings.
- Title and description read against the head: 3 sentences bear on this folder (the opening count of nine roadmaps, the sentence of exceptions, the §3.1 bullet); all three agree with it. The pull request changes nine roadmap folders and no other file.
- Elaboration of `TauCetiRoadmap/FiniteTensorAndExactModuleCategories/Suggested.lean`: four `sorry` warnings (lines 66, 72, 82, 90), nothing else. The four theorem types each carry the `Category` instances of `C` and `M` (and `N`), so no binder was lost.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed for this folder; one note about form (`import Mathlib`), not raised.
- Overlap: the one other open pull request that changes this folder merges cleanly with this head, and the description says that the two have no fixed order; this head also merges cleanly with `main`. No cited id is dropped by an open pull request, and this change drops none.
- Source locators: none re-read this round (no passage changed); the 12 locators of §§3.1–3.3 checked by the previous review stand.
- Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, BraidedFusionAndModularData; each consumes this roadmap's sections by citation; nothing shared.

Source independence: changed passages only; no passage changed since `ca148cb`, so none compared this round (the previous review compared 2 passages with 2 sources, none shared); largest share EGNO, 21 of 27 bracketed citations; contents not compared (no layer added, removed or reordered).

Research link: Layers 2–3 are the exact module categories and internal-Hom reconstruction of Etingof–Ostrik and Ostrik as presented in Etingof–Gelaki–Nikshych–Ostrik (2015, ch. 7), in the weaker-hypothesis form of Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

## Not verifiable

- None.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap's folder, run for this folder alone, lists the README and Lean files of the eight other roadmap folders this pull request revises; they are the pull request's own changes, each with a review of its own, not changes outside it.

## Source issues

- none

## For the human reviewers

- none
