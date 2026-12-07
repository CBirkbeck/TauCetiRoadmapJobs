# Review of LieGroupoidsPoisson (pull request #4352 at 89f0334)

**Verdict:** needs changes

**Summary.** An incremental re-review: this folder has not changed since the head the previous review read (`cdf5b6b`); the new head only merges `main`. The previous review's one finding stands unrepaired: the pull request still edits `Completed/AnalyticToricGeometry/README.md`, a completed roadmap that is not one of the folders it carries. The folder's own mathematics is unchanged, the Lean file elaborates and the dependency check is clean. One small correction is carried over (untouched text, for a separate pull request), there is no format note, and one question is left for the human reviewers.

## R01 (P2) — The pull request edits a completed roadmap outside the folders it carries

The pull request still changes one line of `Completed/AnalyticToricGeometry/README.md` (scope paragraph, line 48: "symplectic moment maps" becomes "symplectic momentum maps"). A completed roadmap's README is the project's record of finished work, and none of the reviews of this pull request's roadmap folders covers that file, so the edit would merge unreviewed.

The diff of this head against its merge base with `main` (`109d9bc`), outside the fifteen roadmap folders and the SymplecticGeometry index that the pull request carries, lists exactly that file: one insertion, one deletion. The description announces it ("and the completed AnalyticToricGeometry"), and the replaced word asserts nothing false. The smallest change is to drop that hunk from this pull request and propose it separately; nothing in the active folders depends on it.

## C01 — Untouched text: the overview (line 51), §G7.3 and the supplier contract "From TauCetiRoadmap.HamiltonianSystems" name a supplier that is not on main

The overview links `../HamiltonianSystems/README.md`, and about twenty further lines (for example the `*Needs:*` line of §G7.3, line 1820, and the contract paragraph at line 2067) consume "HamiltonianSystems Layer 1" and "Layer 3". Neither `TauCetiRoadmap/HamiltonianSystems/` nor `Completed/HamiltonianSystems/` exists at this head, so the link is dead and a reader cannot open the supplier. The declarations these lines rely on are in the pinned Tau Ceti: `TauCeti.SmoothTwoForm.IsHamiltonianVectorField` (`TauCeti/Geometry/Symplectic/Hamiltonian/Manifold.lean`) and `TauCeti.SmoothTwoForm.IsMomentMap` (`TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`). This pull request did not write these lines (it changes one word in two of them); a separate pull request would repoint them to the Tau Ceti declarations.

## Previous findings

- R01 — not repaired: `Completed/AnalyticToricGeometry/README.md` line 48 still reads "intersection theory, symplectic momentum maps, and special deformation retractions" against "moment maps" at the merge base. Raised again as R01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `rightInvariant_bracket` (§G2.2; untouched, cited by the Lean docstring's witness) | affine group `(a,b)(a',b') = (aa', ab'+b)`, `ξ = (1,0)`, `η = (0,1)` | right fields `a∂_a + b∂_b`, `∂_b`, bracket `−∂_b`; left fields `a∂_a`, `a∂_b`, bracket `a∂_b`, so `⁅ξ,η⁆ = η`; RHS `−∂_b` | true | none |
| same, matrix groups | `V_A(g) = Ag`, `W_A(g) = gA` with `[V,W] = DW·V − DV·W` | `[V_A,V_B] = (BA − AB)g = −V_{[A,B]}`; `[W_A,W_B] = g(AB − BA) = W_{[A,B]}` | sign as stated | none |
| §G7.3 momentum equation `ι_{Z_P}ω = d⟨μ,Z⟩` against the pin | pinned `IsMomentMap`, `IsHamiltonianVectorField` | README `X_{⟨μ,Z⟩} = Z_P`; the pinned identifier `IsMomentMap` is still the name the README uses (lines 1820, 2070) | agree | none |

The rows for the statements the pull request's eleven one-word changes touch stand as in the previous review, of `cdf5b6b`: the folder is byte-identical to that head.

- Folder diff since `cdf5b6b`: 0 lines. Against the merge base: `README.md` 11 insertions, 11 deletions; 8 layers before and after; 0 headings, 0 layer ids, 0 Lean declarations removed, added or restated.
- Source locators checked against the text: 0 (no passage changed; the seeded targets G1.3a, G4.2a, G4.6A, G4.6B lie outside any changed passage).
- Library declarations opened at the pin: 2 (`TauCeti.SmoothTwoForm.IsHamiltonianVectorField`, `TauCeti.SmoothTwoForm.IsMomentMap`).
- Cross-roadmap citations: every citation of the README resolves on main or at an open head; no id it cites is dropped by an open pull request and it drops none that others cite.
- Dependency check: `depcheck: 51 roadmaps, 230 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `TauCetiRoadmap/LieGroupoidsPoisson/Suggested.lean`: two `declaration uses sorry` warnings (lines 50 and 66), nothing else. Elaborated types of the three declarations compared with the README: `IsManifold … ∞`, `ContMDiff … ∞ f`, `CompleteSpace E`, `LieGroup I ∞ G`, `BoundarylessManifold I G` all present; nothing changed.
- Pull-request text against this head: the description names LieGroupoidsPoisson among the renamed roadmaps, says Lean identifiers stay (`IsMomentMap` does, twice) and that only prose changes; all hold for this folder. No correction.
- Other open pull requests that touch this pull request conflict only in files of other folders (`GeometricQuantization`, `GaugeQuiltFieldTheory`, a script), not in this one.

Overlap check: read FoliationCStarAlgebras, HamiltonianReduction, SmoothBundlesConnections; nothing shared (HamiltonianReduction owns group momentum maps and the comparison R4, this roadmap owns §G7.1–§G7.4; no ownership moves).

Source independence: changed passages only; 0 passages changed since the previous review, so 0 compared with 0 sources; the pull request's eleven one-word substitutions are in the roadmap's own sentences; arrangement not compared, since the diff adds, removes and reorders no layer; Crainic–Fernandes–Mărcuț (GSM 217) could not be read.

Research link: The headline targets are the integrability theorems of Crainic–Fernandes (Annals 2003; J. Differential Geom. 2004) and the symplectic-groupoid reduction of Crainic–Fernandes–Mărcuț (2021), used by HamiltonianReduction R4; rests on the README's overview and References.

## Not verifiable

- Crainic–Fernandes–Mărcuț, *Lectures on Poisson Geometry* (GSM 217), Definition 14.38, Example 14.40 and Proposition 14.45 (pp. 388–392), cited beside the lines of §G7.1 and §G7.3 that the pull request changes: no legal copy was read in the previous review and none was sought again, the locators being untouched.
- The seeded targets G1.3a, G4.2a, G4.6A and G4.6B lie outside the changed passages and were not re-read.

Automatic checks set aside as false positives: the scan for names the project no longer cites flagged twenty lines naming HamiltonianSystems; none is this change's doing (eighteen untouched, two changed only in the word "momentum"); the point is C01, for a separate pull request.

## Source issues

- none

## For the human reviewers

- **Scope of the pull request.** `Completed/AnalyticToricGeometry/README.md` line 48 changes by one word ("moment" to "momentum"), declared in the description. Whether a completed roadmap's text may be edited in this pull request is yours to decide; it is R01.
- **Not tested.** Crainic–Fernandes–Mărcuț (GSM 217), the source cited beside the changed passages, could not be read; whether it writes "moment map" or "momentum map" for groupoid actions was not checked.
