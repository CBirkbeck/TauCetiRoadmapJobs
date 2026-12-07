# Review of LieGroupoidsPoisson (pull request #4352 at cdf5b6b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 22 changed lines since `5bf1356`. The change to this folder is eleven one-word substitutions of "momentum" for "moment" in `README.md`; every statement they touch was recomputed and is unchanged in content, the Lean file is untouched and elaborates, and no layer, heading, citation or supplier moves. The one finding is not about this folder's mathematics: the pull request also edits `Completed/AnalyticToricGeometry/README.md`, a completed roadmap that is not one of the folders it carries. There is one small correction (about untouched text, for a separate pull request) and no format note; one question is left for the human reviewers.

## R01 (P2) — The pull request edits a completed roadmap outside the folders it carries

The pull request changes one line of `Completed/AnalyticToricGeometry/README.md` (in the scope paragraph, line 48: "symplectic moment maps" becomes "symplectic momentum maps"). A completed roadmap's README is the project's record of finished work, and no review of this pull request's roadmap folders covers that file, so the edit would merge unreviewed.

The diff of the head against the merge base outside the roadmap folders the pull request carries lists exactly that file, one insertion and one deletion. The description does announce it ("and the completed AnalyticToricGeometry"), and the replaced word asserts nothing false. The smallest change is to drop that hunk from this pull request and propose it separately; the fourteen active folders and the SymplecticGeometry index are unaffected by removing it.

## C01 — Untouched text: `README.md`, overview (line 51), §G7.3 and the supplier contract "From TauCetiRoadmap.HamiltonianSystems" name a supplier that is not on main

The overview links `../HamiltonianSystems/README.md`, and about twenty further lines (for example the `*Needs:*` line of §G7.3 and the contract paragraph near the end) consume "HamiltonianSystems Layer 1" and "Layer 3". Neither `TauCetiRoadmap/HamiltonianSystems/` nor `Completed/HamiltonianSystems/` exists on main or at this head, so the link is dead, and a roadmap on main may only consume Mathlib, Tau Ceti and roadmaps on main. The declarations these lines rely on are in the pinned Tau Ceti: `TauCeti.SmoothTwoForm.IsHamiltonianVectorField` (`TauCeti/Geometry/Symplectic/Hamiltonian/Manifold.lean`, `σ(X x, v) = df_x(v)`) and `TauCeti.SmoothTwoForm.IsMomentMap` (`TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`). This pull request did not write these lines (it changes one word in two of them); a separate pull request would repoint them to the Tau Ceti declarations.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §G7.3 Check (changed line): momentum map of the cotangent lift of left translation is `Coad_g ν` | `α_g = ν∘dL_{g⁻¹}`, `ξ_G(g) = dR_g ξ` | `α_g(dR_g ξ) = ν(Ad_{g⁻¹}ξ) = (Coad_g ν)(ξ)`; `L_{ξ_P}θ = 0` gives `ι_{ξ_P}(−dθ) = d(θ(ξ_P))`; opposite sign gives `−Coad_g ν` | true | none |
| §G7.3 statement (changed): momentum equation `ι_{Z_P}ω = d⟨μ,Z⟩`, so `X_{⟨μ,Z⟩} = Z_P` | pinned `IsMomentMap` unfolds to `IsHamiltonianVectorField σ μ_Z (a Z)`, i.e. `σ(Z_M,v) = dμ_Z(v)` | README side `ι_{Z_P}ω = d⟨μ,Z⟩`; pin side `σ(a Z x, v) = d(μ·Z)_x v`: same sign | agree | none |
| §G7.3 bullets (changed line): abelian `G`; `SO(3)` on `T*ℝ³` | `G = Tⁿ`; `ξ ≠ 0 ∈ so(3)* ≅ ℝ³` | `Coad` trivial, `G_ξ = G`; stabiliser of a nonzero vector is rotations about its axis, `S¹` | true | none |
| §G7.1 definition (changed line): graph Lagrangian in `Γ × P × P⁻` | `dim Γ = 2m`, `dim M = m`, `dim P = p` | graph dimension `2m + p − m = m + p`; half of the ambient `2m + 2p` is `m + p` | consistent | none |
| Overview sentence (changed, line 38) against §G7.3 | hypotheses compared | both: equivariant Hamiltonian action, `T*G ⇉ 𝔤*`, action recovered | agree | none |
| Scope and contract lines (changed, lines 1960, 1968, 2071) against HamiltonianReduction at this head | R1, R4 lines 48–49, 1722–1732 | HamiltonianReduction head says "momentum maps", consumes §G7.2–§G7.4, §G4.6A: matches the scope sentence | agree | none |
| `submersion_iff_split_mfderiv`, `rightInvariant_bracket` (untouched headlines) | one-tactic probe `first \| rfl \| simp \| infer_instance \| aesop` | first: unsolved goals; second: `aesop` no progress | not padding | none |

- Source locators checked against the text: 0 (the one source the changed passages cite could not be read; see below).
- Library declarations opened at the pin: 2 (`TauCeti.SmoothTwoForm.IsMomentMap`, `TauCeti.SmoothTwoForm.IsHamiltonianVectorField`); the identifier `IsMomentMap` in the README still matches the pinned name.
- Cross-roadmap citations resolved: HamiltonianReduction R1, R2, R3, R4 at this head (its lines 1722–1732 consume §G7.2–§G7.4); FoliationCStarAlgebras cites §G0.2, §G3.4–§G3.5, none renamed.
- Record: 8 layers at the merge base, 8 at the head; 0 headings, 0 layer ids, 0 Lean declarations removed, added or restated. Remaining "moment" in the folder: only the identifier `IsMomentMap` (twice).
- Dependency check: `depcheck: 50 roadmaps, 221 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `TauCetiRoadmap/LieGroupoidsPoisson/Suggested.lean`: two `declaration uses sorry` warnings, nothing else. Elaborated signatures compared with the README: `IsManifold … ∞`, `ContMDiff … ∞ f`, `CompleteSpace E`, `LieGroup I ∞ G`, `BoundarylessManifold I G` all present; nothing changed.
- Lines over 100 columns in `README.md`: 23 at the merge base, 23 at the head.
- Pull-request text against the head: the description names LieGroupoidsPoisson among the renamed roadmaps, says Lean identifiers stay (`IsMomentMap` does) and that only prose changes; all three hold for this folder.

Overlap check: read FoliationCStarAlgebras, HamiltonianReduction, SmoothBundlesConnections; nothing shared (HamiltonianReduction owns group momentum maps and the comparison R4, this roadmap owns §G7.1–§G7.4; the change moves no ownership). The other open pull requests that touch this pull request conflict only in files of other folders, not in this one.

Source independence: changed passages only; 11 changed lines compared, each a one-word substitution in the roadmap's own existing sentences, none shared with a source; the only source they cite (Crainic–Fernandes–Mărcuț, GSM 217) could not be read; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: The headline targets are the integrability theorems of Crainic–Fernandes (Annals 2003; J. Differential Geom. 2004) and the symplectic-groupoid reduction of Crainic–Fernandes–Mărcuț (2021), used by HamiltonianReduction R4; rests on the README's overview and References.

## Not verifiable

- Crainic–Fernandes–Mărcuț, *Lectures on Poisson Geometry* (GSM 217), Definition 14.38, Example 14.40 and Proposition 14.45 (pp. 388–392), cited beside the changed lines of §G7.1 and §G7.3: the publisher's page refused access and no other legal copy was found, so neither the locators nor the term the book uses for `μ` were read. The locators themselves are untouched by this change.
- The seeded targets G1.3a, G4.2a, G4.6A and G4.6B lie outside the changed and affected passages and were not re-read.

Automatic checks set aside as false positives: the scan for names the project no longer cites flagged twenty lines naming HamiltonianSystems; eighteen are untouched and two changed only in the word "momentum", so none is this change's doing (the point is C01, for a separate pull request).

## Source issues

- none

## For the human reviewers

- **Scope of the pull request.** `Completed/AnalyticToricGeometry/README.md` line 48 changes by one word ("moment" to "momentum"), declared in the description. Whether a completed roadmap's text may be edited in this pull request is yours to decide; it is R01.
- **Not tested.** Crainic–Fernandes–Mărcuț (GSM 217), the source cited beside the changed passages, could not be read; whether it writes "moment map" or "momentum map" for groupoid actions was not checked.
