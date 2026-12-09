# Review of GaugeQuiltFieldTheory (pull request #4352 at 22651bd)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `2279c5e` (0 lines; the head only merges `main`), so this round read the pull request's title and description against the head. Every sentence of the description that bears on this folder holds: the folder's change against `main` is the one-word rename in four prose sentences of `README.md`, with no heading, layer or Lean declaration touched. No finding, no small correction, no format note; one point (prose term against library identifiers) remains for a human.

## Previous findings

- The previous report had no finding (no R-numbered remark), no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Supplier contract for HamiltonianReduction R5 (cited by the renamed sentences): momentum map `⟨μ(A),ξ⟩ = ∫_Σ B(F_A,ξ)`, `ι_ξΩ = dμ_ξ`, generator `−d_Aξ` | `g = exp(tξ)` in the left action; general compact `K` | generator `[ξ,A] − dξ = −d_Aξ`; `dμ_ξ(a) = ∫B(d_A a,ξ) = ∫B(a∧d_Aξ)` by Stokes; `Ω(−d_Aξ,a) = −∫B(d_Aξ∧a) = ∫B(a∧d_Aξ)` | equal; R5 and R5.1 present at this head | none |
| Description: "GaugeQuiltFieldTheory" is among the roadmaps renamed | folder diff against the merge base `29845f9` | 4 insertions, 4 deletions, all in `README.md` (§1.1 twice, Layer 1 Dependencies, R5 contract); folder has 4 "momentum map", 0 other "moment" | true | none |
| Description: the list of fourteen roadmap names | files changed against `main` | 22 files, all in the SymplecticGeometry family and the thirteen named folders; none elsewhere | true | none |
| Description: "written without a hyphen, also when used as a modifier" | §1.1 adapter sentence | base "moment-map sign"; head "momentum map sign" | true | none |
| Description: "The completed roadmaps are left alone" | diff of `Completed/` against `main` | 0 files | true | none |
| Description: "Every renamed heading keeps its old link anchor" | whole pull request | 11 heading lines changed, 11 `<a id=…>` lines added; none in this folder; `### R5.1` carries `r51-the-affine-space-of-connections-and-its-moment-map` | true | none |
| Description: "Only comments change in the Suggested.lean files" | Lean diff of the whole pull request | 13 changed lines in 3 files, all in docstrings or section comments; this folder's `Suggested.lean` unchanged | true | none |
| Description: "Several open pull requests edit the same lines (… GaugeQuiltFieldTheory)", with the order of merging | computed overlap list | seven open pull requests conflict in this README; the description lets them go first and reapplies the rename | true; order stated | none |

The rows for the other statements stand as in the previous review, of `2279c5e`: no statement changed.

- Source locators checked against the text: 0 (no changed passage; the seeded sample falls in no changed or affected text).
- Library declarations opened: 0 new (the renamed sentences name no library identifier; `Suggested.lean` is unchanged).
- Cross-roadmap citations resolved: 2 (HamiltonianReduction `## R5` and `### R5.1` at this head; SmoothBundlesConnections sections `B2.1`–`B5.2` at this head).
- Record comparison with the README at the merge base: 6 layers, none removed, retitled or added; no heading and no Lean declaration changed.
- Changes outside the pull request's own roadmap folders: none.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/GaugeQuiltFieldTheory/Suggested.lean`: three `sorry` warnings (lines 59, 67, 78), nothing else.
- Dependency check: `depcheck: 33 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap check: read InstantonFloerTheory, FukayaTheory, CerfTheory (as in the previous review; the change adds no object); nothing shared.

Downstream-use check: not run (incremental re-review; no statement changed).

Source independence: 4 passages compared (changed passages only) with 0 sources, since the changed sentences cite none and differ from `main` by one word each; none shared; arrangement not compared (the diff adds, removes and reorders no layer).

Research link: Layers 1–5 plan the Floer field theory of Wehrheim and Woodward (2016) for coprime rank and degree, with the orientations of Wehrheim–Woodward (2015) and the functors of Ma'u–Wehrheim–Woodward (2016); its rank-two surface moduli feed InstantonFloerTheory toward the Atiyah–Floer statement of Daemi–Fukaya–Lipyanskiy (2021). Rests on the README's sources and its downstream consumers.

## Not verifiable

- The description's claim that the rename reaches every roadmap meaning the symplectic notion, and its list of deliberate exceptions, were checked for this folder only; the other folders have reviews of their own.
- The heads of the seven open pull requests that edit this README were not reread this round; their conflict with this head is taken from the computed overlap list.

## Source issues

- none

## For the human reviewers

- Scope of the term: the README says "momentum map" while the pinned Tau Ceti identifiers keep `MomentMap` (`IsMomentMap`, `.../MomentMap.lean`), as the description states. Whether prose and library names may diverge is a project decision.
