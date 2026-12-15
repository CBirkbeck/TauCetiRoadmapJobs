# Review of Poincare3D (pull request #6212 at f370337)

**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed since `d311ad4`: the Needs line of 9.5 now cites PDE §§1.4 and 1.6 in place of "PDE harmonic-map compactness", which repairs the previous small correction; both sections exist in the PDE roadmap on main and state the Sobolev embeddings and the Rellich compactness that 9.5 builds on. The title and description agree with the head for what they say about Poincare3D. No finding. One small correction (the description does not mention the changed PDE citation) and one format note carried from the previous review, neither blocking; nothing is left for a human to decide.

## C01 — The description does not state the change to the PDE item of 9.5's Needs line

The description introduces its list with "**Notes for review: changes to existing text.** Everything else is new text.", and of Poincare3D's README it records only that "§9.5 cites MinimalSurfaces §6.3b … and defines the case of a surface target itself". The head also changes an item that is on main: in the Needs line of 9.5 (README line 1098), "PDE harmonic-map compactness" is now "PDE §§1.4 and 1.6 (Sobolev embeddings, Rellich compactness)". A reader who relies on the list does not learn that an existing supplier citation was rewritten. A sentence after the §9.5 one would do: "Its *Needs:* line names PDE §§1.4 and 1.6 (Sobolev embeddings, Rellich compactness) where it said 'PDE harmonic-map compactness', a result the PDE roadmap does not state."

## N01 — The Dependencies of Layer 9 do not name the new supplier of 9.5

The Needs line of 9.5 and the supplier table cite MinimalSurfaces §6.3b, while the Dependencies paragraph of Layer 9 (line 1145) lists only Layer 1, AlgebraicTopology, DifferentialGeometry, Riemannian area calculus and PDE/GMT. A clause "MinimalSurfaces §6.3b (for 9.5)" there would keep the layer's summary in step with its targets.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report (of `d311ad4`) had no finding. Its C01 — repaired: "*Needs:* 9.2–9.3; PDE §§1.4 and 1.6 (Sobolev embeddings, Rellich compactness); RiemannianGeometry area variation; MinimalSurfaces §6.3b …"; the repair introduced no new problem in the folder. Its N01 — not repaired: "Layer 1; AlgebraicTopology based-loop inputs; DifferentialGeometry smoothing; Riemannian area calculus; PDE/GMT weak compactness."; written again as N01.

## Verified sound

**Adversarial table.** The diff since `d311ad4` changes no statement; the rows are for the statement whose Needs line changed and for what the description says of the folder.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 9.5 least sphere area, against its new inputs PDE §1.4 (embeddings) and §1.6 (Rellich) | `u = log log(e/|x|)` on the unit disc; dilations `u_λ(z) = λz` of the identity of `S²`; `sin(jx)/j` on `(0, π)` | first: in `W^{1,2}`, unbounded, so no `C⁰` embedding at `p = n = 2`; second: energy `4π` for every λ, weak limit constant with energy 0, `L²` limit exists; third: `‖u_j‖₂² = π/(2j²) → 0`, `‖u_j′‖₂² = π/2` | Rellich gives `L²`, not `W^{1,2}`, convergence: `4π` of energy concentrates. Harmonic-map compactness is not in PDE; 9.5 builds it ("Build the Sobolev compactness, harmonic replacement, …"), consistent with the new line | none |
| Description: the three endpoint theorems renamed, 14.1 with explicit atlas, "No statement changes" | diff of `Suggested.lean` against the merge base; `ℝP³`, `S²×S¹`, `ℝ³` for 13.1 | binders and conclusions identical under the new names; `π₁ = ℤ/2`, `ℤ` excluded by `SimplyConnectedSpace`, `ℝ³` by `CompactSpace`; old names occur nowhere under `TauCetiRoadmap/` | description true at this head | none |
| Description: "Poincare3D §9.5 cites MinimalSurfaces §6.3b …, and defines the case of a surface target itself" | README 9.5 lines 1071–1076; §6.3b heading and range | 9.5: "When `M` is a surface, outside the range `m ≥ 3` of §6.3b …"; §6.3b present at the head, statement unchanged since `d311ad4` | true; the PDE item is left unstated (C01) | none |

The rows for the untouched statements stand as in the previous review, of `d311ad4`.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.5 (*Needs:*) | PDE §1.4 | yes, "1.4 Embeddings (A4)", PDE README on main (this pull request does not change PDE) | yes: Gagliardo–Nirenberg–Sobolev for `1 ≤ p < n`, Morrey for `p > n`, the critical `p = n` statements, on `ℝⁿ`, `W^{1,p}_0` and bounded Lipschitz domains | Lane A, inside the supplier table's "Lanes A, C–F" |
| 9.5 (*Needs:*) | PDE §1.6 | yes, "1.6 Lipschitz domains, graph measure, trace, extension and Rellich (A6)" | yes: compactness of `W^{1,p}(Ω) → Lᵖ(Ω)` on bounded Lipschitz domains, `1 ≤ p ≤ ∞` | used in charts of `S²`; the passage to the sphere is 9.5's own work |
| 9.5 (*Needs:*) | RiemannianGeometry "area variation" | yes, R5a.2 | yes | item on main, unchanged |
| 9.5 (text and *Needs:*) | MinimalSurfaces §6.3b | yes, at this head (added by this pull request) | yes, for targets of dimension at least three; 9.5 states the surface case itself | §6.3b untouched since `d311ad4` (the MinimalSurfaces change is the source line of 2.7) |

- Change since `d311ad4`: one line of the README (the Needs line of 9.5); `Suggested.lean` unchanged. Outside the folder, files of the pull request's own roadmap folders only; of these Poincare3D cites MinimalSurfaces, whose change does not touch §6.3b.
- Seeded sample: of its targets only 9.5 lies in a changed passage; the change is its Needs line, checked above. Its source locator (Morgan–Tian, Lemmas 18.10 and 18.11) is untouched and was not opened again this round.
- Pull request text: the sentences about Poincare3D (the `Suggested.lean` bullet; the §9.5 sentence) agree with the head; "34 sections in five roadmaps" equals the table's 13 + 6 + 5 + 5 + 5; "the eight READMEs changed here" equals the eight changed against the merge base. One change unstated (C01). The tree-wide counts under "How it was checked" were not recomputed.
- Record against the merge base: 15 layers at both; no heading, layer or item removed or retitled; three Lean declarations renamed with unchanged types.
- Elaboration: `lake env lean` on `Suggested.lean`, four `sorry` warnings only (lines 37, 48, 69, 75), as at `d311ad4`.
- Dependency check: `depcheck: 33 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. No file outside the pull request's own roadmap folders changes.
- Overlap check: read SingularRicciFlows, RicciFlow, RiemannianGeometry; branched minimal immersions are owned by MinimalSurfaces §6.3b, Sobolev embeddings and Rellich compactness by PDE §§1.4 and 1.6, least sphere area by Poincare3D 9.5; nothing else shared. The other open pull request changing this folder merges cleanly with this head.
- Source independence: changed passages only; the one changed line is a list of supplier sections and has no source wording to compare, so the previous comparison stands (5 passages with 2 sources, none shared; largest share Morgan–Tian); arrangement not compared, since no layer is added, removed or reordered.
- Research link: the roadmap carries out Perelman's proof of the Poincaré conjecture (2002–03) in Morgan and Tian's account (2007); 9.5 is their Lemmas 18.10–18.11, the `π₂` step toward finite extinction, also consumed by SingularRicciFlows. Rests on the README's summary and references and on Morgan–Tian Chapter 18.

## Not verifiable

- Nothing the change touches. The paywalled citations of untouched text (among them Hildebrandt 1969) are unchanged and cited by locator only.
- The description's tree-wide counts (7 groups of mutually dependent sections, 810 unresolved references, the umbrella statistics) concern the whole repository, not this folder, and were not recomputed.

## Source issues

- none

## For the human reviewers

- none
