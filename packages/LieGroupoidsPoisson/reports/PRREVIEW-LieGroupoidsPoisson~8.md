# Review of LieGroupoidsPoisson (pull request #4352 at 22651bd)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which this folder is byte-identical to the head read before (`2279c5e`); the new head only merges `main`, which moves the Tau Ceti and Mathlib pins. The Lean file still elaborates at the new pins, the dependency check is clean, and the title and description, read against this head, describe the change correctly (eleven one-word substitutions "moment" to "momentum" in the README, no heading, layer or Lean declaration touched). There was no earlier finding; one small correction is carried over (untouched text, for a separate pull request), there is no format note, and one item is left for the human reviewers.

## C01 — Untouched text: the overview (line 51), §G7.3 and the supplier contract "From TauCetiRoadmap.HamiltonianSystems" name a supplier that is not on main

The overview links `../HamiltonianSystems/README.md`, and about twenty further lines (for example the `*Needs:*` line of §G7.3, line 1820, and the contract paragraph at line 2067) consume "HamiltonianSystems Layer 1" and "Layer 3". Neither `TauCetiRoadmap/HamiltonianSystems/` nor `Completed/HamiltonianSystems/` exists at this head, so the link is dead and a reader cannot open the supplier. The declarations these lines rely on are in the pinned Tau Ceti: `TauCeti.SmoothTwoForm.IsHamiltonianVectorField` (`TauCeti/Geometry/Symplectic/Hamiltonian/Manifold.lean`) and `TauCeti.SmoothTwoForm.IsMomentMap` (`TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`). This pull request did not write these lines (it changes one word in two of them); a separate pull request would repoint them to the Tau Ceti declarations.

## Previous findings

- The previous report (of `2279c5e`) had no finding. Its small correction C01 concerns untouched text and stands unchanged at this head; it is written again above and does not block.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §G7.3 momentum equation `ι_{Z_P}ω = d⟨μ,Z⟩` (the changed word, cited from the supplier contract) against the new Tau Ceti pin | `TauCeti.SmoothTwoForm.IsMomentMap` and `IsHamiltonianVectorField` reopened at the new pin | pin: `σ(X x, v) = df_x(v)` and `a Z` Hamiltonian for `μ_Z`, i.e. `ι_{Z_M}σ = dμ_Z`; README: the same, so `X_{⟨μ,Z⟩} = Z_P` | agree | none |
| §G7.3 Check, momentum map of the cotangent lift of left translation (changed word) | `ω = −dθ`, `ξ_G(g) = dR_g ξ`, `α_g = ν∘dL_{g⁻¹}` | `ι_ξ(−dθ) = d(θ(ξ))`; `α_g(dR_g ξ) = ν(Ad_{g⁻¹}ξ) = (Coad_g ν)(ξ)`; opposite sign gives `−Coad_g ν` | true as stated | none |

The rows for all other statements stand as in the previous review, of `2279c5e`: the folder is byte-identical to that head.

- Folder diff since `2279c5e`: 0 lines. Against the merge base (`29845f9`): `README.md` 11 insertions, 11 deletions; 8 layers before and after; 0 headings, 0 layer ids, 0 Lean declarations removed, added or restated.
- Changes outside the folders the pull request carries: none (the diff against the merge base lists 22 files, all in the sixteen named folders or directly in `TauCetiRoadmap/SymplecticGeometry/`). The files that differ from `2279c5e` outside them are `main`'s, brought in by the merge.
- Source locators checked against the text: 0 (no passage changed since `2279c5e`; the seeded targets G1.3a, G4.2a, G4.6A, G4.6B lie outside any changed passage).
- Library declarations opened at the new pin: 2 (`TauCeti.SmoothTwoForm.IsMomentMap` in `TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`, `TauCeti.SmoothTwoForm.IsHamiltonianVectorField` in `TauCeti/Geometry/Symplectic/Hamiltonian/Manifold.lean`); both present with the sign the README states.
- Cross-roadmap citations: no id the README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none that others cite.
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `TauCetiRoadmap/LieGroupoidsPoisson/Suggested.lean` at the new pins: two `declaration uses sorry` warnings (lines 50 and 66), nothing else. Elaborated types of the three declarations compared with the README: `IsManifold … ∞`, `ContMDiff … ∞ f` and the remaining binders all present; nothing changed.
- Pull-request text against this head: the title and description name LieGroupoidsPoisson among the renamed roadmaps (true: 11 lines), say Lean identifiers stay (`IsMomentMap` occurs at lines 1820 and 2070, unchanged), that only comments change in Lean files (this folder's Lean file is unchanged; the three Lean files the pull request touches differ in docstrings and comments only), that completed roadmaps are left alone (no `Completed/` file in the diff), and that renamed headings keep their old anchors (this folder renames none; the eleven headings renamed elsewhere each have an `<a id>` line). No sentence is contradicted and no change of this folder is left unstated. The eight other open pull requests that touch this one conflict only in GeometricQuantization and GaugeQuiltFieldTheory, which the description's last paragraph covers; none changes this folder.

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
