# Review of LieGroupoidsPoisson (pull request #4352 at ee83a0b)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 45 changed lines since `22651bd`. `README.md` and `Suggested.lean` are byte-identical to that head; the new head merges `main`, which brings a new progress section and a rewritten status snapshot into the folder, and the merge then changes "moment" to "momentum" in five places of those two machine-written files. The Lean file elaborates, the dependency check is clean and the library pins did not move. There is no finding; two small corrections (one new, about the hand edit of the generated files; one carried over, on untouched text), no format note, and one item for the human reviewers.

## C01 — The merge edits the two machine-written files of the folder by hand, and the description does not say so

Against `main`, this head changes two sentences of `TauCetiRoadmap/LieGroupoidsPoisson/PROGRESS.md` (the section "2026-12-06 to 2026-12-09": "a regular value `ξ` of the moment map", "an equivariant moment map makes") and three of `TauCetiRoadmap/LieGroupoidsPoisson/STATUS.md` (two "Named results" bullets and "the infinitesimal moment identity"), each "moment" to "momentum". The repository's README, section "Generated status files", says both files are "written by machine, not by hand": `STATUS.md` is rewritten whole on each update, so the rename there lasts only until the next report (and that report's pull request will touch the same lines), and `PROGRESS.md` is an append-only log, of which this alters a section already written. The description lists the roadmaps renamed and what stays unchanged, but nowhere mentions these files.

The smallest change is to take both files as they are on `main` (five words); the wording of the generated reports is then a matter for the tool that writes them. If the edit is meant to stay, add a sentence to the description, for example: "The rename is also applied to the generated `PROGRESS.md` and `STATUS.md` of LieGroupoidsPoisson and SymplecticGeometry."

## C02 — Untouched text: the overview (line 51), §G7.3 and the supplier contract "From TauCetiRoadmap.HamiltonianSystems" name a supplier that is not on main

Carried over unchanged. The overview links `../HamiltonianSystems/README.md`, and about twenty further lines (for example the `*Needs:*` line of §G7.3, line 1820, and the contract paragraph at line 2067) consume "HamiltonianSystems Layer 1" and "Layer 3". Neither `TauCetiRoadmap/HamiltonianSystems/` nor `Completed/HamiltonianSystems/` exists at this head, so the link is dead. The declarations these lines rely on are in the pinned Tau Ceti: `TauCeti.SmoothTwoForm.IsHamiltonianVectorField` (`TauCeti/Geometry/Symplectic/Hamiltonian/Manifold.lean`) and `TauCeti.SmoothTwoForm.IsMomentMap` (`TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`). This pull request did not write these lines (it changes one word in two of them); a separate pull request would repoint them to the Tau Ceti declarations.

## Previous findings

- The previous report (of `22651bd`) had no finding. Its small correction C01 concerns untouched text and stands unchanged at this head; it is written again above as C02 and does not block.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §G7.3, forward direction (cited by the changed status text: "an equivariant momentum map turns a Hamiltonian action into a symplectic action of `T*G ⇉ 𝔤*`") | `TauCeti.SmoothTwoForm.IsEquivariantMomentMap.isSymplecticGroupoidAction` opened at the pin; abelian `G`; `SO(3)` on `T*ℝ³` | pin: arrow `(g, μ(x))` sends `x` to `g • x`, hypotheses `σ` symplectic, `μ` equivariant, `σ` `G`-invariant; README: `(g,ν)·p = g·p` when `ν = μ(p)`. Abelian: `G_ξ = G`. `SO(3)`, `ξ ≠ 0`: `G_ξ = S¹` | agree | none |
| Dimension of the isotropy quotient in the changed status text, `dim X − dim M − dim Γ_ξ` (§G7.2) | `G` on `T*G` by cotangent lift, `M = 𝔤*`, `ξ = 0`, `dim G = n` | level: `2n − n = n`; quotient by `G_0 = G`: `n − n = 0`, a point, as `T*G // G` is | true | none |
| `rightInvariant_bracket` (§G2.2, Lean, unchanged; recomputed as the file's own witness) | affine group `(a,b)(a',b') = (aa', ab'+b)` | right-invariant: `X = a∂_a + b∂_b`, `Y = ∂_b`, `[X,Y] = −∂_b`; left-invariant: `[a∂_a, a∂_b] = a∂_b`; so `[ξ^R,η^R] = −[ξ,η]^R` | true | none |

The rows for all other statements stand as in the previous review, of `22651bd`: `README.md` and `Suggested.lean` are byte-identical to that head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| `STATUS.md`, "The frontier" (changed, generated text) | SmoothBundlesConnections, division map and free proper quotient | B1.0–B1.4 on main (division map in the principal-bundle sections, quotients in B1.4) | yes | the same supplier sections the README's §G0.3 names; no `*Needs:*` line changed |

- Folder diff since `22651bd`: `PROGRESS.md` +9, `STATUS.md` +18 −18; `README.md` and `Suggested.lean` 0 lines. Against `main`: `README.md` 11 insertions and 11 deletions (unchanged from the previous review), `PROGRESS.md` 2 and 2, `STATUS.md` 3 and 3, all five the word "moment" to "momentum"; 8 layers before and after; 0 headings, layer ids or Lean declarations removed, added or restated.
- Changes outside the folders the pull request carries: none (24 files against the merge base, all in the sixteen named folders or directly in `TauCetiRoadmap/SymplecticGeometry/`). The other files that differ from `22651bd` are `main`'s, brought in by the merge.
- Source locators checked against the text: 0 (no passage of the README changed; the seeded targets G1.3a, G4.2a, G4.6A, G4.6B lie outside any changed passage).
- Library declarations opened at the pin (unchanged since `22651bd`): 3 (`TauCeti.SmoothTwoForm.IsEquivariantMomentMap.isSymplecticGroupoidAction` in `TauCeti/Geometry/Symplectic/Groupoid/Hamiltonian.lean`; `TauCeti.SmoothTwoForm.IsMultiplicativeAction.eval₂_infinitesimalAction` in `TauCeti/Geometry/Symplectic/Groupoid/Level.lean`; `existsUnique_isSymplectic_mpullback_quotientMk_eq_mpullback` located under `TauCeti/Geometry/Symplectic/`), all present.
- Cross-roadmap citations: no id the README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none that others cite.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `TauCetiRoadmap/LieGroupoidsPoisson/Suggested.lean`: two `declaration uses sorry` warnings (lines 50 and 66), nothing else. Elaborated types of the three declarations compared with the README: all binders present; nothing changed.
- Pull-request text against this head: the title and description name LieGroupoidsPoisson among the renamed roadmaps (true), say Lean identifiers stay (`IsMomentMap` at README lines 1820 and 2070, unchanged), that only comments change in Lean files (this folder's is unchanged) and that renamed headings keep their anchors (this folder renames none). The one change left unstated is C01. The other open pull requests that touch this one conflict only in GeometricQuantization and GaugeQuiltFieldTheory, which the description's last paragraph covers; none changes this folder.

Overlap check: read FoliationCStarAlgebras, HamiltonianReduction, SmoothBundlesConnections; nothing shared (HamiltonianReduction owns group momentum maps and the comparison R4, this roadmap owns §G7.1–§G7.4; no ownership moves).

Source independence: changed passages only; no passage of the README or the Lean file changed since the previous review, so 0 passages compared with 0 sources; the changed text is the machine-written progress and status prose, which cites no source; arrangement not compared, since the diff adds, removes and reorders no layer; Crainic–Fernandes–Mărcuț (GSM 217) could not be read.

Research link: The headline targets are the integrability theorems of Crainic–Fernandes (Annals 2003; J. Differential Geom. 2004) and the symplectic-groupoid reduction of Crainic–Fernandes–Mărcuț (2021), used by HamiltonianReduction R4; rests on the README's overview and References.

## Not verifiable

- Crainic–Fernandes–Mărcuț, *Lectures on Poisson Geometry* (GSM 217), Definition 14.38, Example 14.40 and Proposition 14.45 (pp. 388–392), cited in §G7.1 and §G7.3: no legal copy was read in the earlier reviews and none was sought again, the locators being untouched.
- The seeded targets G1.3a, G4.2a, G4.6A and G4.6B lie outside the changed passages and were not re-read.
- Whether the accuracy of the new progress section and status snapshot holds beyond the three declarations opened: the two files are machine-written and describe a Tau Ceti commit, not the roadmap's statements.

Automatic checks set aside as false positives: the scan for names the project no longer cites flagged twenty lines naming HamiltonianSystems; none is this change's doing (eighteen untouched, two changed only in the word "momentum"); the point is C02, for a separate pull request.

## Source issues

- none

## For the human reviewers

- **Not tested.** Crainic–Fernandes–Mărcuț (GSM 217), the source cited beside the renamed passages, could not be read; whether it writes "moment map" or "momentum map" for groupoid actions was not checked.
- **Generated files.** The head hand-edits five words in the machine-written `PROGRESS.md` and `STATUS.md` of this folder (C01); whether a rename may reach generated reports is a project decision.
