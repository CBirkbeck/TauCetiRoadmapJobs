# Review of Poincare3D (pull request #6212 at 93fe9e5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `5fb24ec`. Checked: the surface-target clause added to 9.5 and its citation of MinimalSurfaces §6.3b, against that section and against Morgan–Tian, Lemmas 18.10–18.11; the three renamed endpoint theorems and the explicit-atlas form of 14.1 in `Suggested.lean`, against README 13.1, 14.1, 15.1 and 15.2 and against Mathlib's wanted statements; the new supplier row; the dependency check; the record against the merge base; and the description. The previous review's finding is repaired: a branched minimal sphere is now defined for a surface target as well, so the least-area theorem of 9.5 is stated at the generality of its hypotheses. No finding remains. There is one small correction, in untouched text, and one format note, neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: in the Needs line of 9.5 (README line 1098), "PDE harmonic-map compactness" names a result the PDE roadmap does not state

An implementer who looks in PDE for compactness of harmonic maps finds nothing. The PDE README has no statement about harmonic maps; the phrase occurs there only in the title of a reference. What PDE supplies is the general Sobolev theory, §1.4 (embeddings, A4) and §1.6 (Rellich compactness, A6), from which 9.5 itself builds the harmonic-map compactness and bubbling ("Build the Sobolev compactness, harmonic replacement, …"). The item would read "PDE §§1.4 and 1.6 (Sobolev embeddings, Rellich compactness)". The item is on main and the change does not affect it (the change appends a further item to the same line): it is for a separate pull request.

## N01 — The Dependencies of Layer 9 do not name the new supplier of 9.5

The Needs line of 9.5 and the supplier table now cite MinimalSurfaces §6.3b, while the Dependencies paragraph of Layer 9 (line 1145) still lists only Layer 1, AlgebraicTopology, DifferentialGeometry, Riemannian area calculus and PDE/GMT. A clause "MinimalSurfaces §6.3b (for 9.5)" there would keep the layer's summary in step with its targets.

## Deferred findings

- D01 — stands

## Verified sound

**Adversarial table.** One row per statement the diff adds or changes, and per sampled target lying in changed text.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 9.5 surface clause: nonconstant smooth `u : ℂP¹ → M²` with `|u_x|=|u_y|`, `⟨u_x,u_y⟩=0`, `D_x u_x + D_y u_y = 0`; branch points = zeros of `du` | identity of round `S²`; `z ↦ z²` on `S²`; double cover `S² → ℝP²`; constant map | identity: conformal, harmonic, no branch point, area `4π`; `z²`: branch points `{0,∞}`, area `8π`; cover: no branch point, area `4π = 2·2π`; constant: excluded | defined, and the minimizers of Lemma 18.10 are instances | none |
| 9.5 least area, closed `M`, `π₂ ≠ 0`, every dimension | `dim 0, 1` (`π₂ = 0`, vacuous); `S²`; `ℝP²`; `S²×S¹`; `S³` | `S²`: `4π` by the identity; `ℝP²`: `4π` by the cover; `S²×S¹`: `4π` by a slice (§6.3b, `m = 3`); `S³`: no competitor | true; conclusion defined in each case | none (previous R01 repaired) |
| 9.5 clause "the same three equations in every holomorphic coordinate" | change of coordinate `z = z(w)` | `⟨u_z,u_z⟩` scales by `z′(w)²`, `D_z̄ u_z` by `|z′(w)|²`, in any target dimension | well defined for `m = 2` | none |
| 9.5 dimension-three inequality `A′ ≤ −4π − (ρ/2)A` (untouched, depends on the definition) | round `S³`, `g(t) = (1−4t)g₀`; equator; `z ↦ z²` onto it | equator: `A′ = −16π` = RHS; cover: `A′ = −32π ≤ −28π` | true; uses §6.3b at `m = 3` only | none |
| `nonempty_diffeomorph_sphere_three` (13.1; renamed) | `ℝP³`; `S²×S¹`; `ℝ³`; empty `M` | `π₁ = ℤ/2`, `ℤ`: excluded by `SimplyConnectedSpace`; `ℝ³`: excluded by `CompactSpace`; empty: not simply connected | type identical to the merge base's `poincare_3d_smooth` and to Mathlib's wanted `SimplyConnectedSpace.nonempty_sdiffeomorph_sphere_three` | none |
| `smoothable_closed_three_manifold` (14.1; restated) | fully explicit elaborated type | last argument of `IsManifold` is the bound `atlas`, not the topological atlas instance; `simp` and `⟨_, inferInstance⟩` do not close it | same proposition as the `letI` form at the merge base | none |
| `nonempty_homeomorph_sphere_three` (15.1; renamed, sampled) | proof term in the file | proved from 14.1 and 13.1 by `Diffeomorph.toHomeomorph`; axioms: `sorryAx` through those two only | type equals Mathlib's wanted `SimplyConnectedSpace.nonempty_homeomorph_sphere_three` | none |
| `nonempty_homeomorph_sphere_three_of_homotopyEquiv` (15.2; renamed, sampled) | `M = ℝ³`; non-compact `M` | no `M ≃ₕ S³` exists (`H₃(ℝ³) = 0 ≠ ℤ`, Hatcher 3.29), so compactness need not be assumed | type equals the wanted `ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere` at `n = 3` | none |
| Supplier row and Needs item: MinimalSurfaces §6.3b | §6.3b's statement | nonconstant `u`, the three equations, `m ≥ 3`, branch set `{du = 0}`, order `k` from `u_z = z^k ψ` | supplies the `dim M ≥ 3` use; the surface case is stated in 9.5 | none |

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.5 (text and *Needs:*) | MinimalSurfaces §6.3b | yes, in the MinimalSurfaces README at this head (added by this pull request) | yes, for targets of dimension at least three; 9.5 states the surface case itself | none |
| 9.5 (*Needs:*) | RiemannianGeometry "area variation" | yes, R5a.2 | yes | untouched item |
| 9.5 (*Needs:*) | PDE "harmonic-map compactness" | PDE §§1.4, 1.6 exist; no harmonic-map statement | no, named in prose | C01 (untouched item) |
| supplier table | MinimalSurfaces §6.3b | yes, the link resolves | yes | none |
| 13.1 (*Needs:*) | GeometricTopology Layer 1 "disc theorem and gluing" | yes: Layer 1.3 (gluing along the boundary), Layer 1.4 (connected sum); the disc theorem itself is stated in Layer 3.3 | yes for what 13.1 uses: Layer 1.4 gives independence of the ball embeddings for connected summands with matching orientation behaviour, by the ambient disc theorem (Palais, Theorem B; Hirsch, Chapter 8, Theorem 3.1) | untouched item; the change to 13.1 renames the endpoint only. The linked extract `GeometricTopology/references/hirsch-disc-theorem.md` is not in the repository (untouched line) |
| 15.2 (*Needs:*) | AlgebraicTopology "Stages 1–3" (Layers 1–3) for homotopy and homology invariance | yes: Layer 1 (van Kampen, fundamental group), §2.4 (homology axioms), Layer 3 (excision, sphere calculations) | yes: §2.4 states homotopy invariance of singular homology (Hatcher, Theorem 2.10), which is what transports `H₃` and `π₁` along the homotopy equivalence | untouched item; the change to 15.2 renames the endpoint only |

- Previous review: R01 — repaired ("When `M` is a surface, outside the range `m ≥ 3` of §6.3b, a branched minimal sphere is a nonconstant smooth map of the Riemann sphere satisfying the same three equations …"); C01 — not repaired: deferred (D01), the Downstream consumers paragraph of MinimalSurfaces still opens "No roadmap on main consumes this sub-roadmap"; C02 — not repaired, untouched text, carried as C01 here.
- Source locators checked against the text: Morgan–Tian, Corollary 0.2(a) (mt07 line 189) for 13.1 and 15.1; Lemma 18.10 (mt07 line 17655, any compact Riemannian `X` with `π₂ ≠ 0`) and Lemma 18.11/Claim 18.12 (lines 17718–17767) for 9.5; Hatcher, Proposition 3.29, printed p. 239 (hatcherAT line 10370) for 15.2. The other sampled targets (1.1–6.2, 9.4, 9.6, 11.2) lie in untouched text the change does not affect.
- Library declarations opened at the pin: the three `proof_wanted` statements in Mathlib's `Wanted/Geometry/Manifold/PoincareConjecture.lean` and `ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere` in `Mathlib/Geometry/Manifold/PoincareConjecture.lean`; hypotheses and conclusions agree with the four endpoint theorems.
- Elaboration: `lake env lean` on `Suggested.lean`, four `sorry` warnings only; `#check @` on a copy of the file for the changed declarations, each type equal to its README statement, no binder lost; one-tactic probes (`simp`, `infer_instance`, `⟨_, inferInstance⟩`) close none of the three sorried changed theorems.
- Record against the merge base: 15 layers at both; no heading, layer or item removed or retitled; three Lean declarations renamed with unchanged types, the old names occur nowhere else in the repository's roadmaps, and README 13.1, 15.1, 15.2 use the new names.
- Dependency check: `depcheck: 24 roadmaps, 102 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. No file outside the pull request's eight roadmap folders changes.
- Pull request text: the Poincare3D bullet and the sentence on §9.5 agree with the head (the three renames, the explicit atlas in 14.1, the surface case stated in 9.5); `poincare_3d_smooth_homotopyEquiv` keeps its name, as the description implies.
- Overlap check: read SingularRicciFlows, RicciFlow, RiemannianGeometry (main and its open revision), DiffeomorphismGroupsOfThreeManifolds; branched minimal immersions are owned by MinimalSurfaces §6.3b, least sphere area by Poincare3D 9.5; nothing else shared. The other open pull request changing this folder merges cleanly with this head.
- Downstream use: 9.5 least area as SingularRicciFlows consumes it, 4 clauses: closed `M`, `π₂ ≠ 0` → hypothesis; positive least area and attainment → 9.5 (Lemma 18.10); branched minimal sphere → MinimalSurfaces §6.3b (`m ≥ 3`) or the surface clause of 9.5; `A′ ≤ −4π − (ρ/2)A` → 9.5 (Lemma 18.11).
- Source independence: changed passages only; 5 passages (the surface clause of 9.5, the Needs item, the supplier row, two docstrings) compared with 2 sources (Morgan–Tian pp. around Lemma 18.10 and Corollary 0.2; Mathlib's wanted file), none shared beyond the standard term "branched immersion"; largest share Morgan–Tian; arrangement not compared, since no layer is added, removed or reordered.
- Research link: the roadmap carries out Perelman's proof of the Poincaré conjecture (2002–03) in Morgan and Tian's account (2007); 9.5 is their Lemmas 18.10–18.11, the `π₂` step toward finite extinction, also consumed by SingularRicciFlows. Rests on the README's summary and references and on Morgan–Tian Chapter 18.

## Not verifiable

- Nothing the change touches. The paywalled citations of untouched text (among them Hildebrandt 1969) are unchanged and cited by locator only.

## Source issues

- none

## For the human reviewers

- none
