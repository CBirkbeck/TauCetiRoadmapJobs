# Review of LieGroupoidsPoisson (pull request #4352 at 36aec1b)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 104 changed lines since `ee83a0b`. All of them arrive through the merge of `main`: against `main` the folder still differs only by the rename (eleven lines of `README.md`, two of `PROGRESS.md`, two of `STATUS.md`), and `Suggested.lean` is unchanged. The sections `main` added or rewrote (§G1.7, §G2.6 and the renamed supplier citations) were checked and resolve; the Lean file elaborates and the dependency check is clean. There is no finding; two small corrections, both carried over, no format note, and two items for the human reviewers.

## C01 — The rename still reaches the two machine-written files of the folder, and the description does not say so

Against `main`, this head changes two sentences of `TauCetiRoadmap/LieGroupoidsPoisson/PROGRESS.md` (the section "2026-12-06 to 2026-12-09": "a regular value `ξ` of the moment map", "an equivariant moment map makes") and two "Named results" bullets of `TauCetiRoadmap/LieGroupoidsPoisson/STATUS.md` ("a regular value of the moment map", "with an equivariant moment map"), each "moment" to "momentum". The status file was regenerated on `main` since the last head, and the merge applied the rename to its new text again, which is what the repository README's section "Generated status files" predicts: both files are "written by machine, not by hand", `STATUS.md` is rewritten whole on each update and `PROGRESS.md` is an append-only log. The description lists the roadmaps renamed and what stays unchanged, and does not mention these files.

The smallest change is to take both files as they are on `main` (four words). If the edit is meant to stay, add a sentence to the description, for example: "The rename is also applied to the generated `PROGRESS.md` and `STATUS.md` of LieGroupoidsPoisson and SymplecticGeometry."

## C02 — Untouched text: the overview (line 51), §G7.3 and the supplier contract "From TauCetiRoadmap.HamiltonianSystems" name a supplier that is not on main

Carried over unchanged. The overview and the scope section (line 1971) link `../HamiltonianSystems/README.md`, and about twenty further lines (for example the `*Needs:*` line of §G7.3, line 1833, and the contract paragraph at line 2080) consume "HamiltonianSystems Layer 1" and "Layer 3". Neither `TauCetiRoadmap/HamiltonianSystems/` nor `Completed/HamiltonianSystems/` exists at this head, so the link is dead. The declarations these lines rely on are in the pinned Tau Ceti: `TauCeti.SmoothTwoForm.IsHamiltonianVectorField` (`TauCeti/Geometry/Symplectic/Hamiltonian/Manifold.lean`) and `TauCeti.SmoothTwoForm.IsMomentMap` (`TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`). This pull request did not write these lines (it changes one word in two of them); a separate pull request would repoint them to the Tau Ceti declarations.

## Previous findings

- The previous report (of `ee83a0b`) had no finding. Its small correction C01 is not repaired (the hand edit of the generated files now covers four words in place of five) and is written again as C01; its C02 concerns untouched text and is written again as C02. Neither blocks.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §G1.7 (new on `main`): pullback of §G1.3a cochains along a morphism is a chain map | the anchor `ρ : A → TM` as morphism to the tangent algebroid, degrees 0 and 1 | deg 0: `(ρ*df)(a) = ρ(a)f = (d_A f)(a)`. Deg 1: both sides `ρ(a)θ(ρb) − ρ(b)θ(ρa) − θ(·)`, with `[ρa,ρb]` against `ρ[a,b]`; equal by the anchor law | true | none |
| §G2.6 (new on `main`): `0 → 𝔤_L → A|_L → TL → 0` along an orbit | `𝔰𝔬(3) ⋉ ℝ³`: a sphere of radius `r > 0`; the origin | sphere: rank `1 + 2 = 3 = rank A`; origin: `3 + 0 = 3`. Order: §G2.6 needs §G1.5, §G2.4; §G2.4 needs §G1.5; §G5.3 needs §G2.6; no cycle | true | none |
| §G4.2a, first two Checks (its `*Needs:*` line changed) | `ω((q,α),(q',β)) = βq − αq'`, `X_H = (∂H/∂α, −∂H/∂q)`; `H = q`, `H = p` | `ω(X_H,(q',β)) = β ∂H/∂α + (∂H/∂q)q' = dH(q',β)`; `X_q = −∂_p`, `X_p = ∂_q`, `{q,p} = dq(X_p) = 1` | true | none |
| §G5.6, the degree Check (its `*Needs:*` line changed) | `σ = (f,g)`, degrees `(1,0)`, `(0,1)`; `λ = p/q` | periods `1` and `λ`; group `ℤ + λℤ`, dense for irrational `λ`, `(1/q)ℤ` for `λ = p/q` (coprime) | true | none |

The rows for all other statements stand as in the previous review, of `ee83a0b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §G1.6 | SmoothBundlesConnections Layer 2 (complexification) | "Layer 2: Associated bundles, frames and square-integrable sections", B2.1 | yes: B2.1 constructs complexification of real bundles | head of this pull request; its change there is one renamed word |
| §G1.6 | PseudodifferentialOperators P1.0 (complex section modules) | "P1.0. Differential-operator core" | yes | wording of the citation unchanged |
| §G4.1 | SmoothBundlesConnections Layer 2 (exterior powers) | B2.1 | yes: exterior-power bundles constructed there | |
| §G4.1, §G1.3 | DifferentialGeometry 0.1, 0.2 | Layer 0 on main | yes | unchanged citations on changed lines |
| §G4.2 (its `*Needs:*` line, after the label G4.2a) | CotangentLagrangian Layer 1 (`ω = −dθ`) | "Layer 1: intrinsic cotangent phase space", 1.2 | yes: canonical form `−dλ` with the Liouville form | that roadmap's "Former numbering" maps C1 to Layer 1, so the remaining "C1" citations also resolve |
| §G4.2 (its `*Needs:*` line, after the label G4.2a) | DifferentialGeometry 0.4 | Layer 0 on main | yes | unchanged |
| §G4.2 (its `*Needs:*` line, after the label G4.2a) | HamiltonianSystems Layer 1 | no folder on main | n/a | untouched words; C02 |
| §G5.3 | LieGroups Layer 5 (simply connected covers) | "Layer 5: simply-connected covers and the enveloping algebra" | yes | |
| §G5.3 | AlgebraicTopology Stage 1 | Layer 1, §§1.1–1.6 ("Stage 1 items 1–6 are §§1.1–1.6") | yes: fundamental groupoid | |
| §G5.6 | DifferentialGeometry 8.3, 10.3, Layer 5 | bullets "8.3 Smooth chains", "10.3–10.4 The degree", "Layer 5: integration and Stokes' theorem" | yes: the integral degree formula is in the 10.3–10.4 bullet | |
| §G6.1, §G6.2, §G6.3, §G6.4, §G7.1 | CotangentLagrangian Layer 1; DifferentialGeometry Layer 1; LieGroups Layers 0–1 | all present on main | yes | only "C1" became "Layer 1" |

- Folder diff since `ee83a0b`: `README.md` +34 −21, `PROGRESS.md` +7, `STATUS.md` +24 −18, `Suggested.lean` 0. Against `main` at this head: `README.md` 11 and 11, `PROGRESS.md` 2 and 2, `STATUS.md` 2 and 2, every one the word "moment" to "momentum"; so §G1.7, §G2.6, the removal of the label G1.3b and the renamed citations are `main`'s text, not this pull request's. 8 layers before and after; no heading, layer id or Lean declaration removed against the merge base.
- Changes outside the folders the pull request carries: none (the three-dot diff against `main`, excluding the sixteen named folders and the files directly in `TauCetiRoadmap/SymplecticGeometry/`, is empty). The other files that differ from `ee83a0b` are `main`'s, brought in by the merge. The library pins did not move.
- Source locators checked against the text: 0. The seeded targets G1.3a and G4.2a fall in changed passages but carry no source locator (G1.3a's changed sentence is a pointer to §G1.7; G4.2a's change is one citation); G4.6A and G4.6B are untouched.
- Library declarations opened at the pin: 2 (`TauCeti.SmoothTwoForm.IsHamiltonianVectorField`, `TauCeti/Geometry/Symplectic/Hamiltonian/Manifold.lean`; `TauCeti.SmoothTwoForm.IsMomentMap`, `TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`), both present.
- Cross-roadmap citations resolved: 11 rows above; no id the README cites is dropped by an open pull request, none is defined only by an open revision, this pull request drops none. No README in the repository cites the removed label G1.3b. One other open pull request changes this folder ("meta: mark the core roadmaps") and merges cleanly with this one.
- Dependency check: `depcheck: 24 roadmaps, 102 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `TauCetiRoadmap/LieGroupoidsPoisson/Suggested.lean`: two `declaration uses sorry` warnings (lines 50 and 66), nothing else. The elaborated types of the three declarations were compared with the README: all binders present; nothing changed.
- Pull-request text against this head: the title and description name LieGroupoidsPoisson among the renamed roadmaps (true: no "moment map" is left in the folder's prose), say Lean identifiers stay (`IsMomentMap` at README lines 1833 and 2083), that only comments change in Lean files (this folder's is unchanged) and that renamed headings keep their anchors (this folder renames none). The one change left unstated is C01.

Overlap check: read FoliationCStarAlgebras, HamiltonianReduction, SmoothBundlesConnections; nothing shared (HamiltonianReduction owns group momentum maps and the comparison R4, this roadmap owns §G7.1–§G7.4; no ownership moves).

Source independence: changed passages only; 6 changed passages read (§G1.3a's pointer sentence, §G1.5's pointer sentence, §G1.7, §G2.6 and two `*Needs:*` lines), none cites or paraphrases a source, so 0 compared with 0 sources; arrangement not compared again: the diff adds two sections inside Layers 1 and 2 and adds, removes or reorders no layer; Crainic–Fernandes–Mărcuț (GSM 217) could not be read.

Research link: The headline targets are the integrability theorems of Crainic–Fernandes (Annals 2003; J. Differential Geom. 2004) and the symplectic-groupoid reduction of Crainic–Fernandes–Mărcuț (2021), used by HamiltonianReduction R4; rests on the README's overview and References.

## Not verifiable

- Crainic–Fernandes–Mărcuț, *Lectures on Poisson Geometry* (GSM 217), Definition 14.38, Example 14.40 and Proposition 14.45 (pp. 388–392), cited in §G7.1 and §G7.3: no legal copy was read in the earlier reviews and none was sought again, the locators being untouched.
- The seeded targets G4.6A and G4.6B lie outside the changed passages and were not re-read.
- The accuracy of the new progress section and of the regenerated status snapshot: both are machine-written and describe a Tau Ceti commit later than the pin, not the roadmap's statements.

Automatic checks set aside as false positives: the scan for names the project no longer cites flagged twenty lines naming HamiltonianSystems; none is this change's doing (the pull request alters only the word "momentum" in two of them); the point is C02, for a separate pull request.

## Source issues

- none

## For the human reviewers

- **Not tested.** Crainic–Fernandes–Mărcuț (GSM 217), the source cited beside the renamed passages, could not be read; whether it writes "moment map" or "momentum map" for groupoid actions was not checked.
- **Generated files.** The head hand-edits four words in the machine-written `PROGRESS.md` and `STATUS.md` of this folder (C01); whether a rename may reach generated reports is a project decision.
