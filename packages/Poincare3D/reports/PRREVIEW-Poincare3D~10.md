# Review of Poincare3D (pull request #6212 at d311ad4)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `93fe9e5`, so this round read the pull request's title and description against the folder's change from `main`, and re-resolved the one supplier section the change cites (MinimalSurfaces §6.3b), which gained a source line since. The title and description agree with the head for everything they say about Poincare3D: the three renamed endpoint theorems, the explicit atlas in 14.1, and the surface-target clause and new supplier of 9.5. No finding. One small correction and one format note are carried from the previous review, both in text this pull request does not need to change to be right, neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: in the Needs line of 9.5 (README line 1098), "PDE harmonic-map compactness" names a result the PDE roadmap does not state

An implementer who looks in PDE for compactness of harmonic maps finds nothing: the PDE README has no statement about harmonic maps. What PDE supplies is the general Sobolev theory, §1.4 (embeddings) and §1.6 (Rellich compactness), from which 9.5 itself builds the harmonic-map compactness and bubbling ("Build the Sobolev compactness, harmonic replacement, …"). The item would read "PDE §§1.4 and 1.6 (Sobolev embeddings, Rellich compactness)". The item is on main; the change only appends a further item to the same line.

## N01 — The Dependencies of Layer 9 do not name the new supplier of 9.5

The Needs line of 9.5 and the supplier table cite MinimalSurfaces §6.3b, while the Dependencies paragraph of Layer 9 (line 1145) lists only Layer 1, AlgebraicTopology, DifferentialGeometry, Riemannian area calculus and PDE/GMT. A clause "MinimalSurfaces §6.3b (for 9.5)" there would keep the layer's summary in step with its targets.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report (of `93fe9e5`) had no finding. Its C01 — not repaired: "*Needs:* 9.2–9.3; PDE harmonic-map compactness; RiemannianGeometry area variation; MinimalSurfaces §6.3b …"; written again as C01. Its N01 — not repaired: "Layer 1; AlgebraicTopology based-loop inputs; DifferentialGeometry smoothing; Riemannian area calculus; PDE/GMT weak compactness."; written again as N01.

## Verified sound

**Adversarial table.** The folder's diff since `93fe9e5` is empty and changes no statement; the rows are for the statement that cites text changed outside the folder, and for the statements the description speaks of.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 9.5 definition of a branched minimal sphere through MinimalSurfaces §6.3b (which gained a *Sources* line; statement unchanged) | identity of round `S²`; `z ↦ z²`; double cover `S² → ℝP²`; a slice in `S²×S¹`; constant map | identity: `⟨u_z,u_z⟩ = 0`, no branch point, area `4π`; `z²`: branch set `{0,∞}`, area `8π`; cover: `4π = 2·2π`; slice: `m = 3`, in §6.3b's range; constant excluded | §6.3b still states the three equations for `m ≥ 3` and `B = {du = 0}`; the surface cases are covered by 9.5's own clause | none |
| Description: "`poincare_3d_smooth`, `poincare_3d_topological` and `poincare_3d_topological_homotopyEquiv` are now …; No statement changes" | diff of `Suggested.lean` against the merge base; elaborated types | three names changed, binders and conclusions identical; 14.1: `@IsManifold … (𝓡 3) ∞ M _ atlas`, the bound atlas, same proposition as the `letI` form | description true at this head | none |
| `nonempty_diffeomorph_sphere_three` (13.1) against the description's "Mathlib's names for existence statements" | `ℝP³`; `S²×S¹`; `ℝ³` | `π₁ = ℤ/2`, `ℤ`: excluded by `SimplyConnectedSpace`; `ℝ³`: excluded by `CompactSpace` | hypotheses equal Mathlib's wanted `SimplyConnectedSpace.nonempty_sdiffeomorph_sphere_three`; old names occur nowhere in the repository's roadmaps | none |
| Description: "Poincare3D §9.5 cites MinimalSurfaces §6.3b …, and defines the case of a surface target itself, which §6.3b (targets of dimension at least three) leaves out" | README 9.5; §6.3b's hypothesis | 9.5: "When `M` is a surface, outside the range `m ≥ 3` of §6.3b …"; §6.3b: "a Riemannian m-manifold, `m ≥ 3`" | description true at this head | none |

The rows for the untouched statements stand as in the previous review, of `93fe9e5`.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.5 (text and *Needs:*) | MinimalSurfaces §6.3b | yes, in the MinimalSurfaces README at this head (added by this pull request) | yes, for targets of dimension at least three; 9.5 states the surface case itself | §6.3b's statement is unchanged since `93fe9e5`; it gained a source line |
| 9.5 (*Needs:*) | RiemannianGeometry "area variation" | yes, R5a.2 | yes | item on main |
| 9.5 (*Needs:*) | PDE "harmonic-map compactness" | PDE §§1.4, 1.6 exist; no harmonic-map statement | no, named in prose | C01 (item on main) |
| supplier table | MinimalSurfaces §6.3b | yes, the link resolves | yes | none |

- Change since `93fe9e5`: none in the folder; outside it, seven READMEs of the pull request's own folders. Of these only MinimalSurfaces is cited by a changed passage of Poincare3D; its change adds source lines and four References entries and alters no statement of §6.3b.
- Pull request text: every sentence about Poincare3D (the `Suggested.lean` bullet; the §9.5 sentence under "Citations in other roadmaps") agrees with the head; the count "34 sections in five roadmaps" equals the table's 13 + 6 + 5 + 5 + 5; "the eight READMEs changed here" equals the eight changed against the merge base. The supplier added (MinimalSurfaces §6.3b) and the three renamed declarations are both stated. The tree-wide counts under "How it was checked" were not recomputed.
- Record against the merge base: 15 layers at both; no heading, layer or item removed or retitled; three Lean declarations renamed with unchanged types.
- Library declarations opened at the pin: the three `proof_wanted` statements of Mathlib's `Wanted/Geometry/Manifold/PoincareConjecture.lean` (`ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere`, `SimplyConnectedSpace.nonempty_homeomorph_sphere_three`, `SimplyConnectedSpace.nonempty_sdiffeomorph_sphere_three`), the names README 15.1 and 15.2 cite.
- Elaboration: `lake env lean` on `Suggested.lean`, four `sorry` warnings only (lines 37, 48, 69, 75); the elaborated types of the five declarations equal their README statements, no binder lost.
- Dependency check: `depcheck: 29 roadmaps, 120 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. No file outside the pull request's own roadmap folders changes.
- Overlap check: read SingularRicciFlows, RicciFlow, RiemannianGeometry (main and its open revision), DiffeomorphismGroupsOfThreeManifolds; branched minimal immersions are owned by MinimalSurfaces §6.3b, least sphere area by Poincare3D 9.5; nothing else shared. The other open pull request changing this folder merges cleanly with this head.
- Source independence: changed passages only; none changed since `93fe9e5`, so no new passage was compared; the previous review's comparison stands (5 passages with 2 sources, none shared; largest share Morgan–Tian); arrangement not compared, since no layer is added, removed or reordered.
- Research link: the roadmap carries out Perelman's proof of the Poincaré conjecture (2002–03) in Morgan and Tian's account (2007); 9.5 is their Lemmas 18.10–18.11, the `π₂` step toward finite extinction, also consumed by SingularRicciFlows. Rests on the README's summary and references and on Morgan–Tian Chapter 18.

## Not verifiable

- Nothing the change touches. The paywalled citations of untouched text (among them Hildebrandt 1969) are unchanged and cited by locator only.
- The description's tree-wide counts (7 groups of mutually dependent sections, 810 unresolved references, the umbrella statistics) concern the whole repository, not this folder, and were not recomputed in this round.

## Source issues

- none

## For the human reviewers

- none
