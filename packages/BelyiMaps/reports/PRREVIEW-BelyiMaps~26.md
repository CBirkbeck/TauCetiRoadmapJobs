# Review of BelyiMaps (pull request #5319 at 35182ab)

**Verdict:** accepted

**Summary.** An incremental re-review of 8 changed lines since `7352636`: the four changed lines of the README write "ConformalMapping Layer 0" for "ConformalMapping L0", which is `main`'s own wording, taken in by merging `main`; no statement, hypothesis or Lean declaration changed. The cited layer exists under that name and owns the local degree that 8.2 uses, and the previous review's one small correction, on the description, is repaired. Accepted, with no small correction and no format note. Nothing is left for a human to decide.

## Previous findings

The previous review, of `7352636`, had no finding; its one small correction is accounted for here.

- C01 (previous) — repaired: the description now has "**Open pull requests that rewrite neighbouring lines of BelyiMaps.**", which says that `main` writes "ConformalMapping Layer 0", that this branch carries it, and that #1791 conflicts "in one place, the first line of §Boundaries".

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
| --- | --- | --- | --- | --- |
| 8.2, as changed: the local degree is ConformalMapping Layer 0's `TauCeti.exists_localDegree`, used for the normal form `w ↦ w^e` | `f = z²` at 0; `f = z` at 0; `f` constant | `z²`: order at 0 is 2, and for small `w ≠ 0` the roots `±√w` have order 1 each, sum 2; `z`: 1 = 1; constant: both sides 0 by the junk value of the order | agrees with the pinned statement (sum of orders of `f − w` over a small ball equals the order of `f − f z₀` at `z₀`) | none |
| 8.2's warning: `e` is not the size of a nearby fibre of `f` | `z ↦ z²` on the sphere at 0; `z ↦ z³ − 3z` at 1 | `z²`: `e = 2`, nearby fibre has 2 points (equal only locally); `z³ − 3z = −2` is `(z − 1)²(z + 2)`: `e = 2` at 1, fibre sum `2 + 1 = 3 ≠ 2` | agrees | none |
| Description: `main` writes "Layer 0" for "L0" in four lines of the BelyiMaps README, and this branch carries that text | diff since `7352636`; `main`'s README | 4 lines changed (§Internal boundaries, the row of 8.2 in §What Tau Ceti supplies, the route and the *Prerequisites:* line of 8.2) / the same four lines read "Layer 0" on `main` | agrees | none |
| Description: #1791 conflicts in one place, the first line of §Boundaries, and does not change the list of what remains | trial merge of #1791's head (`a370b60`) with this head | 1 conflict block, "Twelve roadmaps supply material …" against "The supplier boundaries are stated once here."; its other five hunks merge | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `7352636`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 8.2 (route and *Prerequisites:*) | ConformalMapping Layer 0 | yes: `## Layer 0: local mapping and zero counting` of the completed roadmap | yes: its scope gives the local degree to Layer 0 and its Tau Ceti contract lists `TauCeti.exists_localDegree` under Layer 0 (module `LocalDegree`, in the layer's Dependencies) | the branch roots are Mathlib's `BranchLogRoot`, which that roadmap's contracts name |
| §What Tau Ceti supplies, row of 8.2 | ConformalMapping Layer 0 | yes | yes, as above | — |
| §Internal boundaries (the line listing what section B uses) | ConformalMapping Layer 0; UniversalCovers; AlgebraicTopology Stage 1 | yes; both roadmaps are on `main`, and AlgebraicTopology names its Stage 1 (§§1.1–1.6) | yes for Layer 0, as above; the other two items are unchanged words of the line and stand as in the previous review | — |

- Diff since `7352636` read in full: 4 insertions, 4 deletions, all in the README, all the same substitution; `Suggested.lean` unchanged. None of the fifteen seeded targets lies in a changed passage ("Ramification and the finite-cover category" is a paragraph of Layer 9, not of 8.2).
- Library declarations opened at the pin: 1, `TauCeti.exists_localDegree` in `TauCeti/Analysis/Complex/Conformal/LocalDegree.lean`, hypothesis `AnalyticAt ℂ f z₀`.
- Cross-roadmap citations resolved: 3 (table above). No id this README cites is dropped by an open pull request, and this pull request drops none.
- Folder's change against `main`: 39 insertions, 38 deletions, 0 headings and 0 Lean declarations removed or added, as at the previous review; no `gap:` token and no "must provide" contract in the README. The three-dot diff against `main` outside the pull request's ten roadmap folders is empty.
- Open heads trial-merged with this head: 7. #5417 merges cleanly; #1791 as in the table. #4186, #4189, #4349, #4628 and #4629 each carry a BelyiMaps README identical to `main`'s (same blob), so they change nothing in this folder against `main`; a direct merge of their branches with this one still shows one block, the FuchsianOrbifolds and ModularForms §10B rows under the row of 8.2, because those branches have not merged `main` since it took the "Layer 0" wording. It goes away when they merge `main`, and the description's rule (whichever merges second keeps both edits) covers it.
- Automatic checks: all of the worker's passed; its one note, on `import Mathlib`, is not a remark. `Suggested.lean` elaborates with `sorry` as the only warning (lines 113, 128).
- Dependency check output: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read NoncongruenceModularForms, GroupActionsOnRiemannSurfaces (both on `main`) and ProfiniteArithmetic (Completed), as in the previous review; nothing shared.

Source independence: changed passages only; 4 changed lines compared with 0 sources, since each is a three-word citation of another roadmap's layer and none is taken from a source. Largest share of the README's locators: Girondo–González-Diez (about 20 mentions). Contents not compared, since no layer is added, removed or reordered.

Research link: per the README's overview and References, Layers 10–13 are Belyi's theorem (Köck 2004's proof), the faithful Galois action on dessins, Fried's branch-cycle lemma (1977) and the outer Galois action on π₁ of the thrice-punctured line (Deligne 1989; Szamuely 2009 §4.7); Layer 14 gives the semantics of the LMFDB Belyi database (Musty–Schiavone–Sijsling–Voight 2019). Rests on the README.

## Not verifiable

- The description's statements about the other nine roadmap folders were not checked here; each has a review of its own.
- The description's sentence that the cycle statistics are the same with and without the change was not recomputed.
- The *Tau Ceti:* names of the README were not rechecked at `2fd255d997f4` in this re-review.

Automatic checks set aside as false positives: a run of the checks on this folder alone reports the changes to the nine other roadmap folders of this pull request as changes outside the roadmap's folder; they are the pull request's own folders, each with a review of its own, and the diff outside all ten is empty.

## Source issues

- none

## For the human reviewers

- none
