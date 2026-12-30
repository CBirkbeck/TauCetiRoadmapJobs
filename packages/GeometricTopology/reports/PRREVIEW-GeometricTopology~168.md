# Review of GeometricTopology (pull request #10374 at cbedc92)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `74b10d4`. The change corrects §7.4, and the correction holds. The mapping torus of the shift on the discrete space `ℤ` is `ℝ`, so the old claim was false. With a path-connected fibre, `π₁` surjects onto `ℤ`. For a compact connected manifold, virtual fibering forces `π₁` to be infinite. I recomputed both against the pinned definitions, and the `strengthened` classification is right. Accepted: no finding; two small corrections and one format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The corollary's step needs the fibred manifold to be connected and the fibre to be locally path-connected, but it is written for any compact manifold and gets path-connectedness from local connectedness

In the prose of §7.4, line 8598, the step reads "the fibre of a mapping-torus presentation of a compact manifold is compact and locally connected, hence has finitely many components, and the manifold is also the mapping torus of a power of the monodromy on one component, which is path-connected". There are two problems.

- **Connectedness.** The second clause holds only when the manifold is connected. Take `T² ⊔ T²`, presented with fibre `S¹ ⊔ S¹` and identity monodromy. The mapping torus of any power of the identity on one circle is `T²`, not the whole manifold. The monodromy permutes the components transitively exactly when the mapping torus is connected. That is true in the corollary, because the cover in `TauCeti.IsVirtuallyFibered` is connected, so no stated result is affected.
- **Path-connectedness.** Local connectedness alone does not make a component path-connected: the extended long line is compact, connected and locally connected, but not path-connected. What does hold is that the fibre is locally path-connected. Its product with an open interval embeds openly in the mapping torus (`TauCeti.MappingTorus.isOpenEmbedding_mk_Ioo`), so in the manifold, and the projection to the fibre is open. So the components are path components.

The smallest change: "the fibre of a mapping-torus presentation of a compact connected manifold is compact and locally path-connected (its product with an open interval is open in the manifold), hence has finitely many components, each path-connected, which the monodromy permutes transitively; the manifold is the mapping torus of a power of the monodromy on one of them."

## C02 — The Check on finite fundamental groups still argues by the inference this change restricts

The Check *Finite fundamental group*, line 8652, is untouched, but it relies on the statement the change alters. It says `S³` is not virtually fibered because every connected finite cover is `S³`, "whose `π₁` is trivial and does not surject onto `ℤ`". The unstated step, that a space whose `π₁` does not surject onto `ℤ` does not fibre, is exactly what the new parenthetical refutes with `ℝ`. For `S³`, the first statement of §7.4 alone excludes only presentations whose fibre is path-connected. Presentations with a disconnected fibre are excluded only by the component step of the corollary. The conclusion is true. The smallest change: cite the corollary, for instance "by the corollary of 7.4, `S³` being a closed connected manifold with finite `π₁`".

## N01 — The new statement has no locator; a standard one is available

The sentence at line 8595, path-connected fibre implies `π₁` onto `ℤ`, is the tail `π₁(M) → π₁(S¹) → π₀(F)` of the exact sequence of a fibration. The README already cites Hatcher's *Algebraic Topology*. It could add: Hatcher, *Algebraic Topology*, Theorem 4.41 (p. 376), with Proposition 4.48 (p. 379) for fibre bundles; the bundle structure of the projection is Tau Ceti's `TauCeti.MappingTorus.exists_isHomeomorphicTrivialFiberBundle_proj`.

## Verified sound

**Previous findings.** The previous review on the board read another open pull request: the one that specifies modular functors and anomaly reconstruction. Its single remark, C01, is about the group named in §9.3.8, which that pull request adds. §9.3.8 is not in this head, so the remark does not apply here: it is neither repaired nor outstanding.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| 7.4: path-connected fibre ⇒ surjection `π₁(M, x) →* ℤ` | `F = pt, φ = id`; `F = S¹`, reflection; `F = S¹, φ = id` | `S¹`: `ℤ`, identity onto. Klein bottle `⟨a,t ∣ tat⁻¹=a⁻¹⟩`, `t ↦ 1` onto. `T²`: `ℤ²`, projection onto | holds | none |
| 7.4: necessity, `ℝ` = mapping torus of shift on discrete `ℤ` | pinned action `(φⁿx, t+n)` | orbit of `(m,t)` is `{(m+n, t+n)}`; `(m,t) ↦ t−m` descends to homeomorphism onto `ℝ`, inverse `t ↦ [(0,t)]`; `π₁(ℝ) = 1` | holds | none |
| 7.4: compact connected manifold, virtually fibered ⇒ `π₁` infinite | `S¹`; `S³`; `ℝP³`; point; dyadic solenoid (non-manifold) | `S¹`: `ℤ`, fibers. `S³`, `ℝP³`: `π₁` = 1, `ℤ/2`, covers only `S³`, `ℝP³`, not virtually fibered. Point: not virtually fibered (`.infinite`). Solenoid: fibers, `π₁ = 1` | holds; manifold hypothesis needed | none |
| 7.4: component step of the corollary | two points swapped; `S¹ ⊔ S¹`, identity | swap: `k = 2`, torus of `id_pt` = `S¹` = whole. `T² ⊔ T²`: torus on one circle = `T²` ≠ whole | holds for connected manifolds only | C01 |
| 7.4: fibre compact, locally path-connected | pinned `isClosed_fiber`, `fiberHomeomorph`, `isOpenEmbedding_mk_Ioo` | fibre ≅ closed subset of compact `M`, so compact; `F × (a, a+1)` open in `M`, so `F` locally path-connected | holds | C01 wording |
| Check *Finite fundamental group* (affected) | `S³` | conclusion: not virtually fibered, true by the corollary; stated reason "π₁ not onto ℤ" fails for `ℝ` | true, reason outdated | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | no other roadmap (own Layers 1.5, 5.2, 7.2, 7.3; Tau Ceti; Mathlib) | — | — | Needs line unchanged by the change |

- Source locators: the change adds none. I checked Hatcher, *Algebraic Topology*, Theorem 4.41 (printed p. 376) and Proposition 4.48 (printed p. 379) for N01. The seeded sample lies outside the changed and affected text.
- Library declarations opened at the pin: `TauCeti.MappingTorus`, `TauCeti.MappingTorusPresentation` (fields `Fiber`, `nonemptyFiber`, `monodromy`, `equivalence`), `TauCeti.FibersOverCircle` and `TauCeti.FibersOverCircle.infinite` (`Topology/MappingTorus/Basic.lean`). Also `TauCeti.IsVirtuallyFibered`, with `.connectedSpace` and `.infinite` (`Topology/VirtuallyFibered.lean`), `TauCeti.IsFiniteCover` (`Topology/Covering/IsFiniteCover.lean`), and `TauCeti.MappingTorus.isOpenEmbedding_mk_Ioo` (`Topology/MappingTorus/LocalProduct.lean`). No pinned declaration proves the `π₁` surjection, so no `*In Tau Ceti:*` line is owed.
- Cross-roadmap citations: VirtualPropertiesOfThreeManifoldGroups cites §7.4 only for Agol's statements (README downstream consumers and `Suggested.lean` docstrings), which the change leaves alone. No other roadmap, on `main` or at an open head, states or uses the changed sentence.
- Record kept: no heading, layer, item or Lean declaration was removed or renumbered since the merge base. The other open revisions of this README carry the old sentence untouched. The one reported to conflict, which adds ScalarCurvatureAndHyperbolicVolume, differs in §7.4's range only by its new §7.5, away from the changed paragraph.
- Fingerprints: `GeometricTopology.7.4` is recorded and read as `strengthened`. The hypotheses of both statements change and the corollary needs a new argument, so it is not a rewording and the kind is right.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1173 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 74b10d426d78 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean` (unchanged): exit 0, 40 `sorry` warnings, nothing else.
- No change outside the folder besides the pull request's own fingerprint record, and `core = true` is present. The title and description agree with the head.
- Filed text: none found.

Downstream use: the change touches no headline statement (`gabai_meyerhoff_milley`, `virtual_fibering_conjecture`, `virtual_haken_conjecture`, `agol_virtually_haken_of_aspherical` unchanged); the corrected sentence has no consumer.

Overlap check: searched GeometricTopologyPartII, SuturedManifoldsAndTautFoliations, TopologicalManifolds, DehnSurgeryIntersectionGraphs, SurfacesInFourManifolds and TanglesLongKnotsAndSatellites for the changed objects: mapping-torus presentations, `π₁` of a mapping torus, virtual fibering. SuturedManifoldsAndTautFoliations consumes the Tau Ceti mapping-torus notions and states no `π₁` surjection. Nothing shared.

Source independence: changed passages only; 3 passages compared with 1 source (Hatcher, *Algebraic Topology*, Theorem 4.41, Proposition 4.48), none shared; the change adds no locator and no layer, so the arrangement was not compared.

Research link: §7.4 states Agol's virtual Haken and virtual fibering theorems (Agol, Doc. Math. 18 (2013), Theorems 9.1, 9.2) and the Gabai–Meyerhoff–Milley minimal-volume theorem. The corrected sentence is the elementary reason that manifolds with finite `π₁` fall outside the fibering theorem. This rests on the README and the cached Agol text.

Scope: mainstream mathematics — 3-manifold topology. §7.4's headline sources: Agol, Doc. Math. 18 (2013); Gabai–Meyerhoff–Milley, J. Amer. Math. Soc. 22 (2009); the new fact is Hatcher, *Algebraic Topology*, Cambridge UP (2002), Theorem 4.41. I read Agol's Theorems 9.1–9.2 in the cached arXiv text. Venues are as the README records them, because the publisher pages refused access. No source author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample (1.4, 1.7.1, 2.1a, 4.2.1, 4.2.6, 4.2.7, 4.5.3, 4.6.4, 4.7, 4.7.1, 4.7.4, 4.10.5, 9.1, 10.1, 11.1b) lies in text the change neither touches nor affects; I did not check it.
- The journals of Agol (Doc. Math.) and Gabai–Meyerhoff–Milley (J. Amer. Math. Soc.) could not be confirmed online: the publisher pages and zbMATH refused access, and the arXiv pages give no journal reference.
- The description's Lean counterexample was not recompiled. Its mathematics was checked against the pinned definitions instead (second row of the table).

## Source issues

- none

## For the human reviewers

- none
