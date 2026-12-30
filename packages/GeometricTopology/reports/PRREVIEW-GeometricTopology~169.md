# Review of GeometricTopology (pull request #10374 at e3e3b47)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `74b10d4`. The corrected §7.4 holds as written: a mapping torus with path-connected fibre has `π₁` onto `ℤ`, the example `ℝ` shows the hypothesis is needed, and for a compact connected manifold virtual fibering forces `π₁` infinite, with the component step now stated for a connected manifold and a locally path-connected fibre. Both small corrections of the previous review are repaired. Accepted: no finding; two small corrections and one format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The description gives the corollary's step in the wording the head replaced

The description says "the fibre is compact and locally connected, so it has finitely many components, and the manifold is the mapping torus of a power of the monodromy on one of them". The head (§7.4, line 8598) says the fibre is "compact and locally path-connected (its product with an open interval is open in the manifold)", that the manifold is connected, and that the monodromy permutes the components transitively. Local connectedness alone does not give path-connected components, which is why the README was changed. The description would be right as: "the fibre of a presentation of a compact connected manifold is compact and locally path-connected, so it has finitely many components, each path-connected and permuted transitively by the monodromy, and the manifold is the mapping torus of a power of the monodromy on one of them". It also leaves out that the Check *Finite fundamental group* now cites the corollary.

## C02 — Untouched text: VirtualPropertiesOfThreeManifoldGroups §1.3 states the same corollary independently

This is in `TauCetiRoadmap/VirtualPropertiesOfThreeManifoldGroups/README.md`, §1.3, first two bullets (line 727), which this pull request does not touch; it is for a separate pull request. That section states, and marks as proved there, that a compact connected manifold fibring over the circle has `π₁` surjecting onto `ℤ` and that a compact connected virtually fibred manifold has `vb₁ ≥ 1`. That is the corollary of §7.4 here. The two agree (its image `nℤ`, `n ≠ 0`, is the `n` components of the fibre here), and its hypotheses were already the correct ones. GeometricTopology is that roadmap's supplier, so the single owner is §7.4 and the citation belongs in §1.3 of the other roadmap. Its route (lift the projection to `ℝ` if the image in `π₁(S¹)` is trivial, and contradict compactness) also proves the corollary here without the component step, should an implementer prefer it.

## N01 — The new statement still has no locator; a standard one is available

The sentence at line 8595 is the end `π₁(M) → π₁(S¹) → π₀(F)` of the exact sequence of a fibration: Hatcher, *Algebraic Topology*, Theorem 4.41 (p. 376), with Proposition 4.48 (p. 379) for fibre bundles. The README already cites that book. This note is carried over from the previous review.

## Verified sound

**Previous findings.** The previous review had no finding. Its C01 (the component step needs a connected manifold and a locally path-connected fibre) is repaired: the head reads "of a compact connected manifold is compact and locally path-connected (its product with an open interval is open in the manifold), hence has finitely many components, each path-connected, which the monodromy permutes transitively". Its C02 (the Check argued by the restricted inference) is repaired: "`S³` is not virtually fibered, by the corollary of 7.4, `S³` being a closed connected manifold with finite `π₁`". Its N01 (locator) is not taken up; it is N01 again.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| 7.4: path-connected fibre ⇒ surjection `π₁(M, x) →* ℤ` | `F = pt`; `F = S¹`, `φ` = reflection; `F = S¹`, `φ = id` | `S¹`: `ℤ → ℤ` identity. Klein bottle `⟨a,t ∣ tat⁻¹=a⁻¹⟩`: `t ↦ 1`, onto. `T²`: `ℤ² → ℤ` projection, onto | holds | none |
| 7.4: hypothesis needed, `ℝ` = torus of shift on discrete `ℤ` | pinned action `n·(x,t) = (φⁿx, t+n)` | orbit of `(m,t)` is `{(m+n,t+n)}`; `(m,t) ↦ t−m` descends to a homeomorphism onto `ℝ`; `π₁(ℝ) = 1`, no map onto `ℤ` | holds | none |
| 7.4: compact connected manifold, virtually fibered ⇒ `π₁` infinite | `S¹`; `S³`; `ℝP³`; `T²` over Klein bottle; solenoid (not a manifold) | `S¹`: `ℤ`. `S³`, `ℝP³`: `π₁` of order 1, 2; covers only `S³`, not fibered. Klein bottle: `π₁` infinite. Solenoid: fibers, `π₁ = 1` | holds; "manifold" needed | none |
| 7.4: component step | two points swapped; `S¹ ⊔ S¹` swapped; `S¹ ⊔ S¹`, identity (disconnected total space) | swap of points: `k = 2`, torus of `id_pt` is `S¹`, the whole. Swapped circles: torus of `id` on `S¹` is `T²`, the whole, via `(x,t) ↦ [(x,2t)]`. Identity: `T² ⊔ T²`, not transitive, excluded by "connected" | holds as now stated | none |
| 7.4: fibre compact, locally path-connected | `TauCeti.MappingTorus.isClosed_fiber`, `isOpenEmbedding_mk_Ioo` | fibre closed in compact `M`; `F × (a,a+1)` open in `M`, projection to `F` open and onto, so `F` locally path-connected | holds | none |
| Check *Finite fundamental group* | `S³`, `L(5,1)` | `π₁` of order 1 and 5, both closed connected manifolds; corollary gives not virtually fibered | holds | none |
| Check *S³* (cites "not fibred", affected) | `S³` | identity cover: fibered would give virtually fibered, excluded by the corollary | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | no other roadmap (own Layers 5.2 and 7.3; Tau Ceti; Mathlib) | — | — | the `*Needs:*` line is unchanged |

- Source locators: the change adds none. Opened for N01: Hatcher, *Algebraic Topology*, Theorem 4.41 (printed p. 376; `hatcher-at` line 16327) and Proposition 4.48 (printed p. 379; line 16461). The seeded sample lies outside the changed and affected text.
- Library declarations opened at the pin: `TauCeti.MappingTorus.vadd`, `TauCeti.MappingTorusPresentation` (fields `Fiber`, `nonemptyFiber`, `fiberTopology`, `monodromy`, `equivalence`), `TauCeti.FibersOverCircle`, `TauCeti.FibersOverCircle.infinite`, `TauCeti.MappingTorus.isClosed_fiber`, `TauCeti.MappingTorus.pathConnectedSpace` (`Topology/MappingTorus/Basic.lean`); `TauCeti.MappingTorus.isOpenEmbedding_mk_Ioo` (`Topology/MappingTorus/LocalProduct.lean`); `TauCeti.IsVirtuallyFibered`, `.connectedSpace`, `.infinite`, `TauCeti.FibersOverCircle.isVirtuallyFibered` (`Topology/VirtuallyFibered.lean`). None proves the `π₁` surjection, so no `*In Tau Ceti:*` line is owed.
- Cross-roadmap: searched every roadmap on `main` and at the open heads for mapping-torus presentations, fibring over the circle and `π₁` onto `ℤ`. VirtualPropertiesOfThreeManifoldGroups §1.3 states the corollary (C02) and cites §7.4 only for the `b₁ = 1` Check, which is unchanged. The open revisions of this README carry the old sentence untouched.
- Record kept: no heading, layer, item or Lean declaration removed or renumbered since the merge base; 11 layers at both ends.
- Fingerprints: `GeometricTopology.7.4` is recorded and read as `strengthened`. The hypotheses of both statements change and the corollary needs a new argument, so it is no rewording.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1173 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 74b10d426d78 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean` (unchanged): exit 0, 40 `sorry` warnings, nothing else.
- No change outside the folder besides the pull request's own fingerprint record; `core = true` is present. Title and description agree with the head except as in C01.
- Filed text: none found.

Downstream use: the change touches no headline statement (`gabai_meyerhoff_milley`, `virtual_fibering_conjecture`, `virtual_haken_conjecture`, `agol_virtually_haken_of_aspherical` unchanged); the corrected sentence is consumed by no other roadmap.

Overlap check: read GeometricTopologyPartII, SuturedManifoldsAndTautFoliations, TopologicalManifolds, DehnSurgeryIntersectionGraphs, SurfacesInFourManifolds, TanglesLongKnotsAndSatellites for the changed objects, and VirtualPropertiesOfThreeManifoldGroups and VirtualFibering beyond the lists; the corollary "compact connected manifold fibring over the circle has `π₁` onto `ℤ`" is shared with VirtualPropertiesOfThreeManifoldGroups §1.3, owner GeometricTopology §7.4 (the supplier, on `main` first); the overlap predates this change (C02).

Source independence: changed passages only; 3 passages compared with 1 source (Hatcher, *Algebraic Topology*, Theorem 4.41 and Proposition 4.48), none shared; the change adds no locator and no layer, so the arrangement was not compared.

Research link: §7.4 states Agol's virtual Haken and virtual fibering theorems (Agol, Doc. Math. 18 (2013), Theorems 9.1, 9.2) and the Gabai–Meyerhoff–Milley minimal-volume theorem. The corrected sentence is the elementary reason that manifolds with finite `π₁` fall outside the fibering theorem. This rests on the README and the cached Agol text.

Scope: mainstream mathematics — 3-manifold topology. §7.4's headline sources: Agol, Doc. Math. 18 (2013); Gabai–Meyerhoff–Milley, J. Amer. Math. Soc. 22 (2009); the new fact is Hatcher, *Algebraic Topology*, Cambridge UP (2002), Theorem 4.41. I read Agol's Theorems 9.1–9.2 in the cached arXiv text. Venues are as the README records them, because the publisher pages refused access. No source author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample (2.1, 2.1b, 2.3, 4.3.3, 4.3.6, 4.4.7, 4.6.3, 4.7.1, 4.9.1, 4.11, 5.4.2, 6.3, 8.6, 9.1, 11.3) lies in text the change neither touches nor affects; it was not checked.
- The description's Lean counterexample was not recompiled; its mathematics was checked against the pinned definitions (second row of the table).
- The journal venues of Agol and Gabai–Meyerhoff–Milley were not confirmed online in this round; the line above is the previous review's.

## Source issues

- none

## For the human reviewers

- none
