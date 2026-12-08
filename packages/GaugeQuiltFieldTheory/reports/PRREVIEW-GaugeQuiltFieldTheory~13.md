# Review of GaugeQuiltFieldTheory (pull request #4352 at 2279c5e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `cdf5b6b` (0 lines), so this round read the pull request's title and description against the head. Every sentence of the description that bears on this folder holds at this head, and the one small correction of the previous review (no stated order of merging with the other open pull requests that edit the same lines) is repaired by the description's new paragraph. No finding, no small correction, no format note; one point (prose term against library identifiers) remains for a human.

## Previous findings

- The previous report had no finding (no R-numbered remark).
- C01 (small correction) — repaired: the description now says of the open pull requests editing the same lines "they can go first: if one of them merges before this one, I will merge main here and reapply the rename to their lines."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Supplier contract for HamiltonianReduction R5 (cited by the renamed sentences): momentum map `⟨μ(A),ξ⟩ = ∫_Σ B(F_A,ξ)`, `ι_ξΩ = dμ_ξ`, generator `−d_Aξ` | `g = exp(tξ)` in the left action; general compact `K` | generator `[ξ,A] − dξ = −d_Aξ`; `dμ_ξ(a) = ∫B(d_A a,ξ) = ∫B(a∧d_Aξ)`; `Ω(−d_Aξ,a) = −∫B(d_Aξ∧a) = ∫B(a∧d_Aξ)` | equal; agrees with HamiltonianReduction §R5.1 at this head | none |
| Description: "GaugeQuiltFieldTheory" is among the roadmaps renamed; prose only | folder diff against the merge base `109d9bc` | 4 insertions, 4 deletions, all in `README.md` (§1.1 twice, Layer 1 Dependencies, R5 contract); folder: 4 "momentum map", 0 "moment" | true | none |
| Description: "written without a hyphen, also when used as a modifier" | §1.1 adapter sentence | base "moment-map sign"; head "momentum map sign" | true | none |
| Description: "The completed roadmaps are left alone" | diff of `Completed/` against `main` | 0 files (the one-word edit to `Completed/AnalyticToricGeometry/README.md` present at `cdf5b6b` is gone) | true | none |
| Description: "Every renamed heading keeps its old link anchor" | whole pull request | 11 heading lines changed, 11 `<a id=…>` lines added; none in this folder; `### R5.1` carries `r51-…-its-moment-map` | true | none |
| Description: "Only comments change in the Suggested.lean files" | Lean diff of the whole pull request | 12 changed lines, all in docstrings or comments; this folder's `Suggested.lean` unchanged | true | none |
| Description: "Several open pull requests edit the same lines (… GaugeQuiltFieldTheory)" | computed overlap list | four open pull requests conflict in this README | true; order now stated | none |

The rows for the other statements stand as in the previous review, of `cdf5b6b`: no statement changed.

- Source locators checked against the text: 0 (no changed passage; the seeded sample falls in no changed or affected text).
- Library declarations opened: 0 new (the README names no library identifier in the renamed sentences; `Suggested.lean` is unchanged).
- Cross-roadmap citations resolved: 2 (HamiltonianReduction `## R5` and `### R5.1` at this head; SmoothBundlesConnections B2–B5, sections `B2.1`–`B5.2` present at this head).
- Record comparison with the README at the merge base: 6 layers, none removed, retitled or added; no heading and no Lean declaration changed.
- Changes outside the pull request's own roadmap folders: none (21 files, all in the fifteen folders and the SymplecticGeometry family index).
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/GaugeQuiltFieldTheory/Suggested.lean`: three `sorry` warnings (lines 59, 67, 78), nothing else.
- Dependency check: `depcheck: 45 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap check: read InstantonFloerTheory, FukayaTheory, CerfTheory (as in the previous review for the first two; the change adds no object); nothing shared.

Downstream-use check: not run (incremental re-review; no statement changed).

Source independence: 4 passages compared (changed passages only) with 0 sources, since the changed sentences cite none and differ from `main` by one word each; none shared; arrangement not compared (the diff adds, removes and reorders no layer).

Research link: Layers 1–5 plan the Floer field theory of Wehrheim and Woodward (2016) for coprime rank and degree, with the orientations of Wehrheim–Woodward (2015) and the functors of Ma'u–Wehrheim–Woodward (2016); its rank-two surface moduli feed InstantonFloerTheory toward the Atiyah–Floer statement of Daemi–Fukaya–Lipyanskiy (2021). Rests on the README's sources and its downstream consumers.

## Not verifiable

- The description's claim that the rename reaches every roadmap meaning the symplectic notion, and its list of deliberate exceptions, were checked for this folder only; the other folders have reviews of their own.
- The heads of the four open pull requests that edit this README were not reread this round; their conflict with this head is taken from the computed overlap list.

## Source issues

- none

## For the human reviewers

- Scope of the term: the README says "momentum map" while the pinned Tau Ceti identifiers keep `MomentMap` (`IsMomentMap`, `.../MomentMap.lean`), as the description states. Whether prose and library names may diverge is a project decision.
