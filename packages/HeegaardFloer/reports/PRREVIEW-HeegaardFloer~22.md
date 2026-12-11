# Review of HeegaardFloer (pull request #4352 at ee83a0b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 60 lines changed in `TauCetiRoadmap/HeegaardFloer/` since `22651bd`. All of them are in the generated `PROGRESS.md` and `STATUS.md` and come from merging `main`: both files, and `Suggested.lean`, are identical to `main`'s at the merge base `c59b852`, and the folder's change against `main` is still the five renamed README lines. The previous review had no finding; `Suggested.lean` elaborates at the unchanged pins with `sorry` as the only warning and the dependency check is clean. No finding, no small correction and no format note; one question of terminology is left for the human reviewers.

## Previous findings

- none: the previous report, of `22651bd`, has no finding, small correction or format note to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `PROGRESS.md`, new entry: Künneth gives `H₃(ℝP² × ℝP²; ℤ) = ℤ/2` | `H_*(ℝP²) = ℤ, ℤ/2, 0` in degrees 0, 1, 2 | tensor terms `i+j=3`: `ℤ/2⊗0`, `0⊗ℤ/2` = 0; Tor terms `i+j=2`: `Tor(ℤ/2,ℤ/2)=ℤ/2`, `Tor(ℤ,0)=0`; total `ℤ/2` | agree | none |
| `PROGRESS.md`, new entry: no harmonic forms for large `t` in a degree that is no Morse index; low-energy rank between the quasimode count and the chart count | `S²` height function; `S¹` height function | `S²`: `c₁=0`, `b₁=0`; `S¹`: `c₀=c₁=1`, `b₀=b₁=1`, low-energy dimension 1 ≥ 1 harmonic | consistent with `b_k ≤ c_k` | none |
| `PROGRESS.md`, new entry: mod-two reduction of lattice homology is onto exactly without 2-torsion | universal coefficients for a free complex `C` | cokernel of `H_n(C) → H_n(C/2)` is `Tor(H_{n−1}(C), ℤ/2)`; `H=ℤ`: 0; `H_{n−1}=ℤ/2`: `ℤ/2`, not onto | agree | none |
| `PROGRESS.md`, new entry: `PSL(2, ℂ)` deformation retracts onto `PSU(2)` | polar decomposition `g = u·p` | `p` positive Hermitian of determinant 1, contractible (`p ↦ pˢ`); at `g=1` the homotopy is constant | consistent | none |
| README line 1097 (renamed sentence citing ConvexityToric T2) | unchanged since `22651bd` | not recomputed | stands | none |

The rows for the untouched statements stand as in the previous review, of `22651bd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7, scope sentences (README lines 1092–1097, 4959; unchanged since `22651bd`) | ConvexityToric "Layer 2: Morse–Bott and momentum map topology", "2.1 Momentum components and equivariant perfection" | yes, at this head, former anchors kept on the line before each heading | yes: perfection of momentum map components | part of this pull request's rename |

- Source locators checked against the text: 0. `README.md` and `Suggested.lean` have an empty diff against `22651bd`; no target of the seeded sample falls in a changed passage.
- The 60 changed lines: `PROGRESS.md` (two new generated entries) and `STATUS.md` (regenerated); both are byte-identical to the merge base `c59b852` of `main`, so the pull request itself contributes none of them.
- The folder's diff against `main`: the five renamed README lines (1059, 1075, 1092, 1097, 4959); 9 layers at the merge base, none removed, retitled or added; no Lean declaration removed, added or restated.
- Cross-roadmap citations resolved: 1 (the ConvexityToric row above).
- Library declarations opened: 5 looked for (the Künneth, Cerf-density, Witten-kernel, lattice-reduction and `PSL(2, ℂ)` retraction declarations the new entries link). None is in the pinned Tau Ceti (`f98bd9c`, unchanged since `22651bd`); the entries report later library commits and are `main`'s text, so nothing follows for this pull request.
- Changes outside the pull request's roadmap folders, against the merge base: none (the files that differ from `22651bd` outside the folder are `main`'s, brought in by the merge).
- Elaboration of `TauCetiRoadmap/HeegaardFloer/Suggested.lean` with `lake env lean`: six `sorry` warnings (lines 69, 82, 114, 125, 149, 172), nothing else. Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the title and description still describe the folder's change (the rename only, HeegaardFloer named, Lean identifiers unchanged, renamed headings keep their anchors, completed roadmaps untouched); the merge of `main` changes nothing they describe. The open pull requests that also touch this roadmap do not conflict in this folder, and the description states the order (they go first).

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
