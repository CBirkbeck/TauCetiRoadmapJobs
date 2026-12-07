# Review of HeegaardFloer (pull request #4352 at cdf5b6b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 10 changed lines since `5bf1356`. The five changed sentences of `TauCetiRoadmap/HeegaardFloer/README.md` replace "moment map" by "momentum map" and nothing else; the formula, values and weights of the momentum map they name were recomputed and hold, the cross-references to ConvexityToric resolve at this head, and `Suggested.lean` is untouched and elaborates. One finding (P2), which is not about this folder's text: the pull request also edits `Completed/AnalyticToricGeometry/README.md`, a file outside every roadmap folder it revises. No small correction and no format note; one question is left for the human reviewers.

## R01 (P2) — The pull request changes `Completed/AnalyticToricGeometry/README.md`, which lies outside the roadmap folders it revises

A completed roadmap's README is a record that no folder review of this pull request reads, so a change to it reaches `main` unreviewed alongside the fifteen reviewed folders. The diff against `main` outside those folders is one file, one line: in `Completed/AnalyticToricGeometry/README.md` the scope sentence "symplectic moment maps, and special deformation retractions are outside" becomes "symplectic momentum maps, …". The description does announce it ("and the completed AnalyticToricGeometry"), and the edit is the same rename and asserts nothing false.

The smallest change: take that one line out of this pull request and propose it in a pull request of its own for the completed roadmap. Nothing in `TauCetiRoadmap/HeegaardFloer/` needs to change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.7 (M.7), line 1075: with `df=ι_XΩ`, `f=−(‖z₀‖²−‖z₂‖²)/Σ‖z_j‖²−ε(‖a‖²−‖b‖²)/(‖a‖²+‖b‖²)` | CP¹ factor, w=a/b, action w↦e^(2it)w, X=2∂_θ, 2πω_FS=2r dr∧dθ/(1+r²)² | ι_XΩ=−4εr dr/(1+r²)²; d of claimed f=d(−ε+2ε/(1+r²))=−4εr dr/(1+r²)² | equal | none |
| Same, CP² factor, weights (1,0,−1) | general rule f=−Σm_j‖z_j‖²/‖z‖² for i∂∂̄log‖z‖²; checked against CP¹ weights (1,−1) | gives −(‖z₀‖²−‖z₂‖²)/Σ‖z_j‖²; README the same | equal | none |
| Action preserves B (`z₀b=z₂a`) | apply e^(it) weights | (e^(it)z₀)(e^(−it)b)=z₀b; (e^(−it)z₂)(e^(it)a)=z₂a | holds | none |
| Values at poles of E and at the other fixed points | ([0:1:0],[1:0]); ([0:1:0],[0:1]); ([1:0:0],[1:0]); ([0:0:1],[0:1]) | −ε; +ε; −1−ε; +1+ε. README: −ε, +ε, −1−ε, +1+ε | equal | none |
| Weights and indices at the poles | chart z₀=u, z₂=uv, v=b/a; chart z₂=w, s=a/b | u↦e^(it)u, v↦e^(−2it)v: (+1,−2), f≈−ε−‖u‖²+2ε‖v‖², index 2; (−1,+2), f≈ε+‖w‖²−2ε‖s‖², index 2 | equal | none |
| E is a component of the ℤ/2-fixed set | t=π | ([−z₀:z₁:−z₂],[a:b]); fixed iff z₁=0 or z₀=z₂=0; the latter is {[0:1:0]}×CP¹=E | holds | none |
| Lines 1097 and 4959: ConvexityToric T2's "compact momentum map attachment and rational perfection theorem", from MorseTheory M5 and characteristic classes | ConvexityToric README at this head | Layer 2 titled "Morse–Bott and momentum map topology"; 2.1 consumes MorseTheory M5, proves perfection over rational coefficients, needs CharacteristicClasses C1–C3 | agrees | none |

- Source locators checked against the text: 0. The changed sentences carry none, and no target of the seeded sample falls in 1.7 (M.7) or in Downstream consumers.
- Library declarations opened: 0 needed; the change touches no Lean name. `Suggested.lean` is identical to the merge base (6 declarations, elaborated types read against the README headings: unchanged).
- Cross-roadmap citations resolved in the changed and adjacent sentences: 4 (ConvexityToric Layer 2 at this head; MorseTheory, on `main`; ComplexKahlerGeometry 7.1 (K7.1) and 7.2 (K7.2), on `main`; GeometricCurrents G2 and G3, on `main`).
- Record: the README at the merge base and at the head have the same 9 layers and the same headings; no item removed, no id changed.
- Remaining "moment map" in the folder: none (README and `Suggested.lean` searched, case-insensitive). No other roadmap cites M.7 or M.8 by the old wording.
- Elaboration of `TauCetiRoadmap/HeegaardFloer/Suggested.lean` with `lake env lean`: six `sorry` warnings, nothing else. Dependency check: `depcheck: 50 roadmaps, 223 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the title and description name HeegaardFloer among the renamed roadmaps, say identifiers are unchanged and lines are not rewrapped; the head agrees (5 lines, longest changed line 83 columns, no Lean change).
- The two tree-wide open pull requests that also touch this roadmap conflict with this one only in files of other folders, none in `TauCetiRoadmap/HeegaardFloer/`.

Overlap check: read DGFloer, FukayaTheory, AnalyticStableMaps, PseudoholomorphicCurveAnalysis (scope and ownership as cited from this README); nothing shared is added or moved by this change, which alters no ownership sentence.

Source independence: changed passages only: 5 passages compared with 4 sources (`os-disks-invariants`, `os-triangles`, `os-absolutely-graded`, `perutz2008`), none shared (none of the four texts contains the phrase or its older form); the changed sentences carry no locator, so no share or arrangement is computed; no layer added, removed or reordered.

Research link: The roadmap builds Morse, Lagrangian Floer and holomorphic Heegaard Floer homology toward the invariants of Ozsváth–Szabó (2001) and the handleslide invariance of Perutz (2008), with the grid and nice-diagram comparisons of Manolescu–Ozsváth–Sarkar; rests on the README's summary and references.

## Not verifiable

- Nothing in the changed passages. The sources recorded as uncertified (`witten1982`, `helffer-sjostrand1985`, `fhs1995`, `oh1996`) are cited only in untouched text the change does not affect.

Automatic checks set aside as false positives: the scan for names the project no longer cites as suppliers flagged three mentions of HamiltonianSystems, all in untouched text and all naming it as a consumer of this roadmap ("consume this roadmap and supply nothing to it"), never as a supplier.

## Source issues

- none

## For the human reviewers

- **Scope of the pull request.** R01 rests only on the one-line rename in `Completed/AnalyticToricGeometry/README.md`, which the description announces; whether a tree-wide terminology change may carry a completed roadmap's README is yours to decide.
- **Terminology.** The change is a choice of term ("momentum map" for "moment map"); Lean names such as `IsMomentMap` in the pinned Tau Ceti keep the older word, as the description states.
