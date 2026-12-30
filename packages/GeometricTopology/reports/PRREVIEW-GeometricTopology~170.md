# Review of GeometricTopology (pull request #10374 at e3e3b47)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since the previous review of `e3e3b47`, and this round read the pull request's title and description against the head. They now agree with it: the description gives the corollary's step as §7.4 states it (compact connected manifold, locally path-connected fibre, components permuted transitively) and reports the changed Check, so the previous C01 is repaired. Accepted: no finding; one small correction, on another roadmap's untouched text, and one format note, neither blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: VirtualPropertiesOfThreeManifoldGroups §1.3 states the same corollary independently

This is in `TauCetiRoadmap/VirtualPropertiesOfThreeManifoldGroups/README.md`, §1.3, first two bullets, which this pull request does not touch; it is for a separate pull request. That section states, and proves there, that a compact connected manifold fibring over the circle has `π₁` surjecting onto `ℤ`, and that a compact connected virtually fibred manifold has `vb₁ ≥ 1`. That is the corollary of §7.4 here. The two agree (its image `nℤ`, `n ≠ 0`, corresponds to the `n` components of the fibre here). GeometricTopology is that roadmap's supplier, so the single owner is §7.4 and the citation belongs in §1.3 of the other roadmap. Its route (lift the projection to `ℝ` if the image in `π₁(S¹)` is trivial, and contradict compactness) also proves the corollary here without the component step, should an implementer prefer it.

## N01 — The new statement of §7.4 has no locator; a standard one is available

The sentence "a space with a mapping-torus presentation whose fibre is path-connected has `π₁` surjecting onto `ℤ`" (line 8595) is the end `π₁(M) → π₁(S¹) → π₀(F)` of the exact sequence of a fibration: Hatcher, *Algebraic Topology*, Theorem 4.41 (p. 376), with Proposition 4.48 (p. 379) for fibre bundles. The README already cites that book.

## Previous findings

The previous review had no finding (no R-numbered remark). Its other remarks:

- C01 (description worded the component step as the head no longer does) — repaired: the description reads "compact and locally path-connected, so it has finitely many components, each path-connected and permuted transitively by the monodromy", and has a bullet for the Check *Finite fundamental group*.
- C02 (the corollary is also stated in VirtualPropertiesOfThreeManifoldGroups §1.3) — not repaired, and not this pull request's to repair: C01 above.
- N01 (locator) — not taken up: N01 above.

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| 7.4 (cited by the description): path-connected fibre ⇒ surjection `π₁(M, x) →* ℤ` | `F = pt`; `F = S¹`, `φ = id`; `F = S¹`, `φ` = reflection | `S¹`: `ℤ → ℤ` identity. `T²`: `ℤ² → ℤ`, `(a,b) ↦ b`, onto. Klein bottle `⟨a,t ∣ tat⁻¹=a⁻¹⟩`: `t ↦ 1`, onto | holds | none |
| Description's counterexample: `ℝ` is the mapping torus of the shift on discrete `ℤ` | pinned action `n·(x,t) = (φⁿx, t+n)` | `(m,t) ↦ t−m` is constant on orbits `{(m+n,t+n)}` and descends to a homeomorphism onto `ℝ`; `π₁(ℝ) = 1`; identity is a finite cover, so `IsVirtuallyFibered ℝ` | description true | none |
| Description: "compactness and connectedness of a general space are not enough (a solenoid)" | dyadic solenoid = mapping torus of `x ↦ x+1` on `ℤ₂` | compact, connected; path components are images of lines, so `π₁ = 1`, finite; yet it fibers | description true | none |
| Description: library consequences "true and unaffected" | `TauCeti.FibersOverCircle.infinite`, `TauCeti.IsVirtuallyFibered.connectedSpace`, `.infinite` | each concludes `Infinite M` or `ConnectedSpace M` of the space, not of `π₁`; `ℝ` is infinite and connected | consistent with the counterexample | none |

The rows for the statements of §7.4 and its Checks stand as in the previous review, of `e3e3b47`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | no other roadmap (own Layers 5.2 and 7.3; Tau Ceti; Mathlib) | — | — | the `*Needs:*` line is unchanged by the pull request |

- Title and description read against the head and the change from `74b10d4` (21 lines of `README.md`, §7.4 only; no heading, layer or Lean declaration removed, added or restated; `Suggested.lean` unchanged and without `FibersOverCircle`, `IsVirtuallyFibered` or `MappingTorus`): every sentence agrees; the record file is named and its kind, `strengthened`, is as stated.
- Library declarations opened at the pin: `TauCeti.MappingTorusPresentation`, `TauCeti.FibersOverCircle`, `TauCeti.FibersOverCircle.infinite` (`TauCeti/Topology/MappingTorus/Basic.lean`); `TauCeti.IsVirtuallyFibered`, `.connectedSpace`, `.infinite` (`TauCeti/Topology/VirtuallyFibered.lean`).
- Cross-roadmap: VirtualPropertiesOfThreeManifoldGroups §1.3 on `main` opened and read (C01).
- Fingerprints: `GeometricTopology.7.4` recorded and read as `strengthened`; the hypotheses of both statements change, so it is no rewording.
- Automatic checks: all passed. Dependency check: `depcheck: 162 roadmaps, 1128 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 74b10d426d78 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: exit 0, 40 `sorry` warnings, nothing else.
- No change outside the folder besides the pull request's own fingerprint record; `core = true` is present.
- Filed text: none found.

Downstream use: not repeated in an incremental re-review; the change touches no headline statement.

Overlap check: read GeometricTopologyPartII, SuturedManifoldsAndTautFoliations, TopologicalManifolds, DehnSurgeryIntersectionGraphs, SurfacesInFourManifolds, TanglesLongKnotsAndSatellites as in the previous review (folder unchanged), and VirtualPropertiesOfThreeManifoldGroups again; the corollary "compact connected manifold fibring over the circle has `π₁` onto `ℤ`" is shared with VirtualPropertiesOfThreeManifoldGroups §1.3, owner GeometricTopology §7.4 (C01).

Source independence: changed passages only; no passage changed since `e3e3b47`, so none compared in this round (the previous review compared 3 passages with 1 source, Hatcher, *Algebraic Topology*, none shared); no layer added, removed or reordered, so the arrangement was not compared.

Research link: §7.4 states Agol's virtual Haken and virtual fibering theorems (Agol, Doc. Math. 18 (2013), Theorems 9.1, 9.2) and the Gabai–Meyerhoff–Milley minimal-volume theorem. The corrected sentence is the elementary reason that manifolds with finite `π₁` fall outside the fibering theorem. This rests on the README and the cached Agol text.

Scope: mainstream mathematics — 3-manifold topology. §7.4's headline sources: Agol, Doc. Math. 18 (2013); Gabai–Meyerhoff–Milley, J. Amer. Math. Soc. 22 (2009); the new fact is Hatcher, *Algebraic Topology*, Cambridge UP (2002), Theorem 4.41. I read Agol's Theorems 9.1–9.2 in the cached arXiv text. Venues are as the README records them, because the publisher pages refused access. No source author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample (2.3, 3.1, 4.2.2, 4.3.2, 4.4.3, 4.4.4, 4.4.7, 4.10.6, 4.11.1, 5.1, 6.3, 8.3.1, 9.1.2, 9.2, 10.1) lies in text the change neither touches nor affects; it was not checked.
- The description's Lean counterexample was not recompiled; its mathematics was checked against the pinned definitions (second row of the table).
- The description's statement that the fingerprint check passes locally was not rerun by hand; the worker's run of it reports no problem.

## Source issues

- none

## For the human reviewers

- none
