# Review of HeegaardFloer (pull request #4352 at 22651bd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 74 lines changed in `TauCetiRoadmap/HeegaardFloer/` since `2279c5e`. All of them are in the generated `PROGRESS.md` and `STATUS.md` and come from merging `main`: both files, and `Suggested.lean`, are identical to `main`'s at the merge base, and the folder's change against `main` is still the five renamed README lines. The previous review had no finding; `Suggested.lean` elaborates at the new pins with `sorry` as the only warning and the dependency check is clean. No finding, no small correction and no format note; one question of terminology is left for the human reviewers.

## Previous findings

- none: the previous report, of `2279c5e`, has no finding, small correction or format note to account for (its own R01 of the review before it was recorded there as repaired, and stays so: the diff against `main` outside the pull request's roadmap folders is empty).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `PROGRESS.md`, new entry: a straight genus-one diagram has `|u₀v₁ − u₁v₀|` generators, "three for `L(3, 1)`" | `α=(1,0)`, `β=(1,3)`; `L(p,q)` with `β=(q,p)`; `α=β` | `|1·3−0·1|=3`; `|1·p−0·q|=p`; `0` (parallel curves, no intersection) | agree | none |
| `PROGRESS.md`, new entry: `∂K + K∂ = E₀ − E₁` for the digon homotopy | constant family, the two pseudo-gradients equal | no rigid parametrized trajectory between distinct critical points, `K=0`; `E₀=E₁`; both sides `0` | consistent | none |
| `PROGRESS.md`, new entry: `HF⁺` of `−Y` dual to `HF⁻` of `Y` degree by degree | `Y=S³` | `HF⁺` rank 1 in degrees `0,2,4,…`; `HF⁻` rank 1 in `−2,−4,…`; pairing `k ↔ −k−2` gives `0↔−2`, `2↔−4` | consistent | none |
| README line 1075 (the renamed sentence of 1.7), `df=ι_XΩ` | unchanged since `2279c5e` | not recomputed | stands | none |

The rows for the untouched statements stand as in the previous review, of `2279c5e`.

- Source locators checked against the text: 0. `README.md` and `Suggested.lean` have an empty diff against `2279c5e`; no target of the seeded sample falls in a changed passage.
- The 74 changed lines: `PROGRESS.md` (three new generated entries) and `STATUS.md` (regenerated); both are byte-identical to the merge base `29845f9` of `main`, so the pull request itself contributes none of them.
- The folder's diff against `main`: the five renamed README lines (1059, 1075, 1092, 1097, 4959); 9 layers at the merge base, none removed, retitled or added; no Lean declaration removed, added or restated.
- Cross-roadmap citations resolved in the renamed sentences: 1 (ConvexityToric "Layer 2: Morse–Bott and momentum map topology" and "2.1 Momentum components and equivariant perfection", both at this head with their former anchors kept on the line before).
- Library declarations opened: 1 looked for. The digon-homotopy declaration that the new `PROGRESS.md` entry links is not in the pinned Tau Ceti (the pin has `TauCeti.signedMorseBoundary_comp_signedDegreeOneMap_add_eq_iff` in `Geometry/Manifold/Morse/Boundary/SignedDegreeOneHomotopy.lean`); the entry reports a later library commit and is `main`'s text, so nothing follows for this pull request.
- Changes outside the pull request's roadmap folders, against the merge base: none (the files that differ from `2279c5e` outside the folder are `main`'s, brought in by the merge).
- Elaboration of `TauCetiRoadmap/HeegaardFloer/Suggested.lean` with `lake env lean` at the new pins (Lean 4.37.0-rc1): six `sorry` warnings, nothing else. Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the title and description still describe the folder's change (the rename only, HeegaardFloer named, Lean identifiers unchanged, renamed headings keep their anchors, completed roadmaps untouched); the merge of `main` changes nothing they describe. The two tree-wide open pull requests that also touch this roadmap do not conflict in this folder, and the description states the order (they go first).

Overlap check: read DGFloer, FukayaTheory, AnalyticStableMaps, PseudoholomorphicCurveAnalysis (scope and ownership as cited from this README); nothing shared is added or moved, since no line of `README.md` or `Suggested.lean` changed.

Source independence: changed passages only: the changed passages are `main`'s generated progress and status text, which cite library declarations and no source; 0 passages compared with the 4 readable sources (`os-disks-invariants`, `os-triangles`, `os-absolutely-graded`, `perutz2008`); no share or arrangement computed; no layer added, removed or reordered.

Research link: The roadmap builds Morse, Lagrangian Floer and holomorphic Heegaard Floer homology toward the invariants of Ozsváth–Szabó (2001) and the handleslide invariance of Perutz (2008), with the grid and nice-diagram comparisons of Manolescu–Ozsváth–Sarkar; rests on the README's summary and references.

## Not verifiable

- Nothing in the changed passages. The sources recorded as uncertified (`witten1982`, `helffer-sjostrand1985`, `fhs1995`, `oh1996`) are cited only in untouched text.

Automatic checks set aside as false positives: the scan for names the project no longer cites as suppliers flagged three mentions of HamiltonianSystems (README lines 56, 2559, 4964), all in untouched text and all naming it as a consumer of this roadmap, never as a supplier.

## Source issues

- none

## For the human reviewers

- **Terminology.** The change is a choice of term ("momentum map" for "moment map"); Lean names such as `IsMomentMap` in the pinned Tau Ceti keep the older word, as the description states.
