# Review of GaugeQuiltFieldTheory (pull request #4352 at cdf5b6b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `5bf1356`. The change replaces "moment map" by "momentum map" in four sentences of `TauCetiRoadmap/GaugeQuiltFieldTheory/README.md` (§1.1 twice, the Dependencies of Layer 1, and the supplier contract for HamiltonianReduction R5); each was read against HamiltonianReduction R5 at this head, the sign convention it cites was recomputed, and the build and the dependency check were rerun. No finding; one small correction (the order of merging with four other open pull requests that edit the same lines is not stated) and no format note. Two points are left for a human: the choice of term itself, and a one-word edit to a completed roadmap's README.

## C01 — Four other open pull requests edit the same four lines of this README, and no order of merging is stated

Whichever merges second has to be rebased, and a rebase done by taking the other side's lines silently undoes the rename in this folder. Pull requests #4355, #4396, #4628 and #4629 each change `TauCetiRoadmap/GaugeQuiltFieldTheory/README.md`; at the heads of #4355 and #4628 (read) the lines of §1.1, the Dependencies of Layer 1 and the R5 supplier contract are edited for their citations and still read "moment map" (four occurrences each), so the heads conflict textually with this one. #4396 and #4629 are reported to conflict in the same file; their heads were not read.

A sentence in the description saying which goes first would settle it: this rename is mechanical and is the cheaper one to redo, so "rebase this pull request on the citation-id revisions once they merge and reapply the rename" would do, or the reverse if this one is meant to land first.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Supplier contract for R5: momentum map `⟨μ(A),ξ⟩ = ∫_Σ B(F_A,ξ)` with `ι_ξΩ = dμ_ξ`, generator `−d_Aξ` | general `K`; `K = U(1)` | `dμ_ξ(a) = ∫B(d_A a,ξ) = ∫B(a∧d_Aξ)` (Stokes); `Ω(−d_Aξ,a) = −∫B(d_Aξ∧a) = ∫B(a∧d_Aξ)`. Abelian: `∫B(a∧dξ)` both sides | equal; matches HamiltonianReduction §R5.1 at head | none |
| Same contract, wrong-convention control | right action `g⁻¹Ag + g⁻¹dg` | generator `+d_Aξ`; `Ω(d_Aξ,a) = −∫B(a∧d_Aξ) = −dμ_ξ(a)` | sign flips, so the stated left convention is the one pinned | none |
| §1.1 adapter sentence: "its momentum map sign, curvature, Chern–Weil and integral-class normalizations" | `B = −tr(ξη)/(4π²)` on `su(r)`, `ξ = diag(i,−i)` | `B(ξ,ξ) = −(−2)/(4π²) = 1/(2π²) > 0`: positive definite, so R5's hypothesis on `B` holds | consistent | none |
| §1.1 *Needs:* and Layer 1 Dependencies: "HamiltonianReduction R5 (… momentum map …)" | id resolved at head and at merge base | head: `## R5: gauge actions over a surface`, `### R5.1 … and its momentum map`; base: same ids, old word | id and subject unchanged; term now agrees with supplier at head | none |
| Term consistency in the folder | all files of the folder | README: 4 "momentum map", 0 "moment"; `Suggested.lean`, `STATUS.md`, `PROGRESS.md`, `metadata.toml`: 0 either | no mixed usage | none |

- Source locators checked against the text: 0 (the changed sentences carry none; no target of the seeded sample falls in changed or affected text).
- Library declarations opened: 1 (`IsMomentMap`, `TauCeti/Geometry/Symplectic/Hamiltonian/EquivariantMomentMap/Basic.lean` at the pin: the library keeps the old word in identifiers, as the description says; the README names no such identifier).
- Cross-roadmap citations resolved: 2 (HamiltonianReduction R5 and §R5.1; SmoothBundlesConnections B3–B4, sections `B3.1`–`B4.2` present at head).
- Record comparison with the README at the merge base: 6 layers, none removed, retitled or added; no heading and no Lean declaration changed.
- Elaboration of `TauCetiRoadmap/GaugeQuiltFieldTheory/Suggested.lean`: three `sorry` warnings (lines 59, 67, 78), nothing else. The file is unchanged, so the one-tactic probe and the signature comparison were not repeated.
- Dependency check: `depcheck: 50 roadmaps, 221 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the title and description (a rename in prose only, Lean identifiers unchanged, lines not rewrapped, GaugeQuiltFieldTheory among the roadmaps renamed) agree with the folder's diff; nothing omitted for this folder.
- Overlap check: read InstantonFloerTheory, FukayaTheory, HeegaardFloer; nothing shared (InstantonFloerTheory consumes GQ1 and already writes "momentum map" at this head; the change adds no object).

Downstream-use check: not run (a review of a change; the diff alters no statement).

Source independence: 4 passages compared (changed passages only) with 0 sources, since the changed sentences cite none and differ from `main` by one word each; none shared; arrangement not compared (the diff adds, removes and reorders no layer).

Research link: Layers 1–5 plan the Floer field theory of Wehrheim and Woodward (2016) for coprime rank and degree, with the orientations of Wehrheim–Woodward (2015) and the functors of Ma'u–Wehrheim–Woodward (2016); its rank-two surface moduli feed InstantonFloerTheory toward the Atiyah–Floer statement of Daemi–Fukaya–Lipyanskiy (2021). Rests on the README's sources and its downstream consumers.

## Not verifiable

- The heads of #4396 and #4629: not available to read; their conflict with this head in this README is taken from the computed overlap list, not confirmed line by line.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged `Completed/AnalyticToricGeometry/README.md`; that file is a completed roadmap's own README, the edit is the same one-word rename, and the description names it, so it is part of the declared change and not a stray edit (it is reported to the human reviewers below, because no review covers that folder).

## Source issues

- none

## For the human reviewers

- Scope of the term: the README now says "momentum map" while the pinned Tau Ceti identifiers keep `MomentMap` (`IsMomentMap`, `.../MomentMap.lean`); the description says so. Whether prose and library names may diverge is a project decision.
- `Completed/AnalyticToricGeometry/README.md` line 48 changes by one word ("symplectic moment maps" → "symplectic momentum maps"). It lies outside the fourteen folders under review, so no AI review reads it.
