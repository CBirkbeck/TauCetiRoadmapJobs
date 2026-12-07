# Review of HeegaardFloer (pull request #4352 at 89f0334)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 49 lines changed since `cdf5b6b`. They are the generated `PROGRESS.md` and `STATUS.md` of the folder, brought in by merging `main`, and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged since the previous review, the file elaborates, and the dependency check is clean. The one finding of the previous review (P2) is not repaired: the pull request still edits `Completed/AnalyticToricGeometry/README.md`, a file outside every roadmap folder it revises. No small correction and no format note; one question is left for the human reviewers.

## R01 (P2) — The pull request still changes `Completed/AnalyticToricGeometry/README.md`, which lies outside the roadmap folders it revises

A completed roadmap's README is a record that no folder review of this pull request reads, so a change to it reaches `main` unreviewed alongside the fifteen reviewed folders. After the merge of `main`, the diff against `main` outside those folders is still exactly one file and one line: in `Completed/AnalyticToricGeometry/README.md` the scope sentence "symplectic moment maps, and special deformation retractions are outside" becomes "symplectic momentum maps, …". The description announces it ("and the completed AnalyticToricGeometry"), and the edit is the same rename and asserts nothing false.

The smallest change: take that one line out of this pull request and propose it in a pull request of its own for the completed roadmap. Nothing in `TauCetiRoadmap/HeegaardFloer/` needs to change.

## Previous findings

- R01 — not repaired: `Completed/AnalyticToricGeometry/README.md` still differs from `main` by the one line "intersection theory, symplectic momentum maps, and special deformation retractions are outside the"; raised again as R01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.6h (F2.6h), cited by the new progress entry: for `g∈SL(2,ℂ)`, `H=g*g`, `P=(H+I)/sqrt(tr H+2)` has `P²=H`, `det P=1` | Cayley–Hamilton with `det H=1`: `H²=(tr H)H−I` | `(H+I)²=(tr H+2)H`, so `P²=H`; `det(H+I)=1+tr H+1`, so `det P=1`; `tr H≥2>0` | holds | none |
| Progress entry on F2.6h: a symplectomorphism of `S²×S²` with equal areas acts on `H₂` as the identity or the swap | `H₂=ℤA⊕ℤB`, `A·A=B·B=0`, `A·B=1`, `ω(A)=ω(B)=a>0` | isometries of the form: `±id`, `±swap`; `−id` and `−swap` send `ω(A)` to `−a`; the factor swap is symplectic when the areas are equal, so index 2 | consistent with 4.6h's `G₀` as kernel of the `H₂` action | none |
| 1.7 (M.7), line 1075 (the pull request's changed sentence), CP¹ factor: `f=−ε(‖a‖²−‖b‖²)/(‖a‖²+‖b‖²)` | `w=a/b`, `X=2∂_θ`, `2πω_FS=2r dr∧dθ/(1+r²)²` | `ι_XΩ=−4εr dr/(1+r²)²`; `df=d(−ε+2ε/(1+r²))=−4εr dr/(1+r²)²` | equal | none |

The rows for the untouched statements stand as in the previous review, of `cdf5b6b`.

- Source locators checked against the text: 0. The changed files are generated progress and status reports with no locator; no target of the seeded sample is touched by the change.
- Library declarations opened: 0 needed; no Lean statement changed. `README.md` and `Suggested.lean` have an empty diff against `cdf5b6b`.
- The changed files `TauCetiRoadmap/HeegaardFloer/PROGRESS.md` and `STATUS.md` are byte-identical to `main`'s, so the folder's diff against `main` is still the five renamed README lines (1059, 1075, 1092, 1097, 4959).
- Cross-roadmap citations resolved in the pull request's changed sentences: 1 again at this head (ConvexityToric Layer 2 "Morse–Bott and momentum map topology", 2.1 "Momentum components and equivariant perfection").
- Record: no layer removed, retitled or added against the merge base (9 layers).
- Elaboration of `TauCetiRoadmap/HeegaardFloer/Suggested.lean` with `lake env lean`: six `sorry` warnings, nothing else. Dependency check: `depcheck: 51 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the title and description still describe the folder's change (the rename only, HeegaardFloer named, Lean identifiers unchanged); the merge of `main` changes nothing they state.
- The two tree-wide open pull requests that also touch this roadmap conflict with this one only in `TauCetiRoadmap/GaugeQuiltFieldTheory/README.md` and `TauCetiRoadmap/GeometricQuantization/README.md`, not in this folder.

Overlap check: read DGFloer, FukayaTheory, AnalyticStableMaps, PseudoholomorphicCurveAnalysis (scope and ownership as cited from this README); nothing shared is added or moved by this change, which alters no ownership sentence.

Source independence: changed passages only: 2 generated files (progress and status reports, identical to `main`'s) compared with 4 sources (`os-disks-invariants`, `os-triangles`, `os-absolutely-graded`, `perutz2008`), none shared; they carry no locator, so no share or arrangement is computed; no layer added, removed or reordered.

Research link: The roadmap builds Morse, Lagrangian Floer and holomorphic Heegaard Floer homology toward the invariants of Ozsváth–Szabó (2001) and the handleslide invariance of Perutz (2008), with the grid and nice-diagram comparisons of Manolescu–Ozsváth–Sarkar; rests on the README's summary and references.

## Not verifiable

- Nothing in the changed passages. The sources recorded as uncertified (`witten1982`, `helffer-sjostrand1985`, `fhs1995`, `oh1996`) are cited only in untouched text the change does not affect.
- The declarations the new progress entry links to were not opened: the entry reports a Tau Ceti commit (`361a4da`) later than the pin, and the file is generated and identical to `main`'s.

Automatic checks set aside as false positives: the scan for names the project no longer cites as suppliers flagged three mentions of HamiltonianSystems, all in untouched text and all naming it as a consumer of this roadmap, never as a supplier.

## Source issues

- none

## For the human reviewers

- **Scope of the pull request.** R01 rests only on the one-line rename in `Completed/AnalyticToricGeometry/README.md`, which the description announces; whether a tree-wide terminology change may carry a completed roadmap's README is yours to decide.
- **Terminology.** The change is a choice of term ("momentum map" for "moment map"); Lean names such as `IsMomentMap` in the pinned Tau Ceti keep the older word, as the description states.
