# Review of LieGroupoidsPoisson (pull request #4352 at 2279c5e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which this folder is unchanged since the previous head (`89f0334`), and the previous review's one finding is repaired, since the pull request no longer edits the completed AnalyticToricGeometry roadmap and its description now says so. The folder's own change against `main` remains eleven one-word substitutions ("moment" to "momentum") that touch no statement; the Lean file elaborates and the dependency check is clean. One small correction is carried over (untouched text, for a separate pull request), there is no format note, and one item is left for the human reviewers.

## C01 — Untouched text: the overview (line 51), §G7.3 and the supplier contract "From TauCetiRoadmap.HamiltonianSystems" name a supplier that is not on main

The overview links `../HamiltonianSystems/README.md`, and about twenty further lines (for example the `*Needs:*` line of §G7.3, line 1820, and the contract paragraph at line 2067) consume "HamiltonianSystems Layer 1" and "Layer 3". Neither `TauCetiRoadmap/HamiltonianSystems/` nor `Completed/HamiltonianSystems/` exists at this head, so the link is dead and a reader cannot open the supplier. The declarations these lines rely on are in the pinned Tau Ceti: `TauCeti.SmoothTwoForm.IsHamiltonianVectorField` (`TauCeti/Geometry/Symplectic/Hamiltonian/Manifold.lean`) and `TauCeti.SmoothTwoForm.IsMomentMap` (`TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`). This pull request did not write these lines (it changes one word in two of them); a separate pull request would repoint them to the Tau Ceti declarations.

## Previous findings

- R01 — repaired: the diff of this head against its merge base with `main` (`109d9bc`) no longer lists `Completed/AnalyticToricGeometry/README.md`; outside the folders the pull request carries it is empty, and the description now reads "The completed roadmaps are left alone."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §G7.3 momentum equation `ι_{Z_P}ω = d⟨μ,Z⟩` (changed word "momentum equation") against the pin | pinned `TauCeti.SmoothTwoForm.IsMomentMap`, convention `ι_{X_f}σ = df` | pin: `ι_{Z_M}σ = d⟨μ,Z⟩`; README: same, hence `X_{⟨μ,Z⟩} = Z_P`; identifier `IsMomentMap` kept (lines 1820, 2070) | agree | none |
| §G7.3 Check, momentum map of the cotangent lift of left translation (changed word) | `ω = −dθ`, `ξ_G(g) = dR_g ξ`, `α_g = ν∘dL_{g⁻¹}` | `L_ξθ = 0` gives `ι_ξ(−dθ) = d(θ(ξ))`; `α_g(dR_g ξ) = ν(Ad_{g⁻¹}ξ) = (Coad_g ν)(ξ)`; opposite sign gives `−Coad_g ν` | true as stated | none |
| `rightInvariant_bracket` (§G2.2; untouched, the Lean statement) | matrix groups, `V_A(g) = Ag`, `[V,W] = DW·V − DV·W` | `[V_A,V_B] = (BA − AB)g = −V_{[A,B]}` | sign as stated | none |

The rows for all other statements stand as in the previous review, of `89f0334`: the folder is byte-identical to that head.

- Folder diff since `89f0334`: 0 lines. Against the merge base: `README.md` 11 insertions, 11 deletions; 8 layers before and after; 0 headings, 0 layer ids, 0 Lean declarations removed, added or restated.
- Changes outside the folders the pull request carries: none at this head (the one-word edit of the completed AnalyticToricGeometry README is reverted).
- Source locators checked against the text: 0 (no passage changed; the seeded targets G1.3a, G4.2a, G4.6A, G4.6B lie outside any changed passage).
- Library declarations opened at the pin: 2 (`TauCeti.SmoothTwoForm.IsMomentMap` in `TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`, `TauCeti.SmoothTwoForm.IsHamiltonianVectorField` in `TauCeti/Geometry/Symplectic/Hamiltonian/Manifold.lean`).
- Cross-roadmap citations: every citation of the README resolves on main or at an open head; no id it cites is dropped by an open pull request and it drops none that others cite.
- Dependency check: `depcheck: 52 roadmaps, 230 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `TauCetiRoadmap/LieGroupoidsPoisson/Suggested.lean`: two `declaration uses sorry` warnings (lines 50 and 66), nothing else. Elaborated types of the three declarations compared with the README: `IsManifold … ∞`, `ContMDiff … ∞ f`, `CompleteSpace E`, `LieGroup I ∞ G`, `BoundarylessManifold I G` all present; nothing changed.
- Pull-request text against this head: it names LieGroupoidsPoisson among the renamed roadmaps, says Lean identifiers stay (`IsMomentMap` does, twice), that only prose changes and that completed roadmaps are left alone; all hold. No heading of this folder is renamed, so no anchor line is needed. No correction. The other open pull requests that touch this one conflict only in files of other folders (GeometricQuantization, GaugeQuiltFieldTheory), not in this one.

Overlap check: read FoliationCStarAlgebras, HamiltonianReduction, SmoothBundlesConnections; nothing shared (HamiltonianReduction owns group momentum maps and the comparison R4, this roadmap owns §G7.1–§G7.4; no ownership moves).

Source independence: changed passages only; 0 passages changed since the previous review, so 0 compared with 0 sources; the pull request's eleven one-word substitutions are in the roadmap's own sentences; arrangement not compared, since the diff adds, removes and reorders no layer; Crainic–Fernandes–Mărcuț (GSM 217) could not be read.

Research link: The headline targets are the integrability theorems of Crainic–Fernandes (Annals 2003; J. Differential Geom. 2004) and the symplectic-groupoid reduction of Crainic–Fernandes–Mărcuț (2021), used by HamiltonianReduction R4; rests on the README's overview and References.

## Not verifiable

- Crainic–Fernandes–Mărcuț, *Lectures on Poisson Geometry* (GSM 217), Definition 14.38, Example 14.40 and Proposition 14.45 (pp. 388–392), cited beside the lines of §G7.1 and §G7.3 that the pull request changes: no legal copy was read in the earlier reviews and none was sought again, the locators being untouched.
- The seeded targets G1.3a, G4.2a, G4.6A and G4.6B lie outside the changed passages and were not re-read.

Automatic checks set aside as false positives: the scan for names the project no longer cites flagged twenty lines naming HamiltonianSystems; none is this change's doing (eighteen untouched, two changed only in the word "momentum"); the point is C01, for a separate pull request.

## Source issues

- none

## For the human reviewers

- **Not tested.** Crainic–Fernandes–Mărcuț (GSM 217), the source cited beside the changed passages, could not be read; whether it writes "moment map" or "momentum map" for groupoid actions was not checked.
