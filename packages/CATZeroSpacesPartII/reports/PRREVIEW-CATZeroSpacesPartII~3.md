# Review of CATZeroSpacesPartII (pull request #7160 at 1d111ba)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous round is repaired. §13.1 now names Mathlib's `Metric.GlueSpace` as the gluing of two metric spaces and keeps as targets only what Mathlib lacks, and the basic gluing theorem is stated in `Suggested.lean` on that carrier. The three small corrections and the format note are repaired too, and the repairs introduced no new problem; there are no small corrections and no format notes. Two things are still left for a human: the Bridson–Haefliger text could not be read, and the placement of Layers 10–12.

## Questions for the author

- §7.1 and `IsLocalIsometry.injective_fundamentalGroup_map` assume that Y is a length space of curvature at most 0. My recollection of BH II.4.14 is that Y need only be complete, connected and locally a length space, and that nonpositive curvature of Y is a conclusion. Is the narrower hypothesis intended? I could not read the book. (Carried from the previous round; the passage is unchanged.)

## Previous findings

- R01 — repaired: §13.1 reads "the glued space `X₁ ⊔_A X₂` is Mathlib's `Metric.GlueSpace`", with the five Mathlib names on its *Needs:* line and under "From Mathlib"; `isCATSpace_glueSpace` is stated; the module docstring restricts its last bullet to chains, scwols and groupoids.
- C01 — repaired: the route of §11.3 reads "fat triangles are moved by isometries so that a point of one side far from the other two sides lies in a fixed compact set (cocompactness)".
- C02 — repaired: the docstring of `modelDistOfAngle` and the Conventions give `a, b ≤ D_κ`; §1.1 adds "for κ > 0 and `0 < a, b < D_κ` with `a + b ≥ D_κ` it is strictly increasing from `|a − b|` to `2 D_κ − (a + b)`".
- C03 — repaired: §9.1 cites "AKP, Theorem 12.2, in the equivalent form on the links of all simplices".
- N01 — repaired: the *Needs:* line of §6.5 reads "RiemannianGeometry §2.1 (…) and RiemannianGeometry R4.1".
- Second question of the previous round (continuity of the angle only for κ ≤ 0) — answered: §4.1 states continuity at fixed `p` for endpoints with `0 < d(p, x), d(p, y) < D_κ`, with a route.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions and docstring of `modelDistOfAngle`: range `a, b ≤ D_κ` | κ=1, sides (0.9π, 0.9π, 0.1π) at s=t=1; a = D_κ | perimeter 1.9π < 2π, a+b = 1.8π, each side < π: inside the new range; sin a = 0 gives c = π − b for all θ | range now covers every use in `IsCATSpace.dist_le` | none |
| 1.1 monotonicity for `a + b ≥ D_κ` | κ=1, a=b=0.9π, θ = 0, π/2, π; a+b = D_κ | 0; arccos(cos² 0.9π) = arccos 0.9045 ≈ 0.14π; arccos(cos 1.8π) = 0.2π = 2π − 1.8π; endpoint D_κ = a+b, both clauses agree | true: coefficient sin a sin b > 0 | none |
| 4.1 continuity at fixed p | x′ → x with a = d(p,x) ∈ (0, D_κ); a = 0; S², p a pole, x at distance π | comparison angle of (a, a′, ε) → 0; perimeter 2a+ε < 2D_κ; at a = 0 the angle is undefined; at π the segment is not unique | true in the stated range; both excluded ends are needed | none |
| 6.5 *Needs:* | RiemannianGeometry §2.1, R4.1 | §2.1 "Jacobi fields and their initial data"; `rauch_norm_ge_of_sectional_le` at the Tau Ceti pin (Jacobi/Comparison.lean) | citation resolves without inference | none |
| 9.1 citation of AKP 12.2 | AKP19 line 6070–6080 | (a): links of all simplices 2π-simply connected; (b) global form | matches "equivalent form on the links of all simplices" | none |
| 11.3 route, `flat_plane` | ℍ²; ℝ²; triangle translated by g with gx ∈ K | no flat, hyperbolic; flat, not hyperbolic; side lengths unchanged, limit in X | route now stays in X | none |
| 13.1 `Metric.GlueSpace` item | two [0,1] at 0; X=[0,1], A=(0,1], Y=[0,1]; chain with three jumps | d(s,t) = s+t, [−1,1]; inf = 0 at (0,0) though 0 ∉ image: an extra identification, excluded by "closed images"; d(x,i₁a)+d(a,b)+d(i₁b,x′) ≥ d(x,x′) | true; closedness is needed exactly for the last clause | none |
| 13.2 `isCATSpace_glueSpace` | A a point, two circles of length 2π, κ=1; [0,2] and [0,2] along {0,2}, κ=0; half-planes | wedge: closed geodesics ≥ 2π, CAT(1); {0,2} not convex (hc fails), glued circle of length 4 not CAT(0); ℝ² | hypotheses of AKP 9.39(b) and of the README; `[Nonempty A]` is Mathlib's | none |

The rows for untouched statements stand as in the previous review, of `c2f7e58`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.5 | RiemannianGeometry §2.1 and RiemannianGeometry R4.1 | yes, main | yes: Jacobi fields and `d exp`; Rauch comparison under `K ≤ κ` | — |
| 6.5 | SmoothBundlesConnections B6.0 | yes, main | yes: uniform normal and strong-convexity radii on compact sets | — |
| 9.1 | PolyhedralAndCubicalComplexesDictionary §5.1 | yes, at its open head | yes: links of cells | — |
| 11.3 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | yes, main | yes: Gromov hyperbolic spaces; slim triangles | — |
| 11.3 | GromovHyperbolicGroups Layer 2 | yes, at its open head | yes: geometry of hyperbolic spaces; it names §11.3 here as a consumer | — |

- Source locators checked against text: AKP19, 2 (Theorem 9.39 at line 4135, Theorem 12.2 at line 6070); the sampled targets do not fall in the changed passages.
- Library declarations opened at the pin: Mathlib `Metric.GlueSpace`, its `MetricSpace` instance, `Metric.glueDist`, `Metric.toGlueL_isometry`, `Metric.toGlueR_isometry`, `Metric.toGlue_commute` (Topology/MetricSpace/Gluing.lean; `toGlue_commute` is `toGlueL ∘ Φ = toGlueR ∘ Ψ`); Tau Ceti `IsJacobiFieldOn.rauch_norm_ge_of_sectional_le`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 23 `sorry` warnings and nothing else. `#check @isCATSpace_glueSpace` shows every binder of its statement (the file has no `variable` block); it agrees with §13.2, including `[Nonempty A]` and `[CompleteSpace A]`. The one-tactic probe (`simp`; `infer_instance`; `rfl`, `trivial`, `decide`; `aesop`) does not close it.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 46 roadmaps, 156 edges, 0 problem(s)`.
- Pull request text: the description names the basic gluing theorem on `Metric.GlueSpace` and "quotient metrics for relations generated by chains (Mathlib glues only two spaces)", as the head has them; no sentence contradicts the head. Nothing changed outside the folder.
- Overlap check: read PolyhedralAndCubicalComplexesDictionary, CATZeroCubeComplexes, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial, GromovHyperbolicGroups, CoarseGeometryOfGroupsDictionary, CATZeroSpaces, RiemannianGeometry; nothing shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 5 passages compared with 1 source (AKP19: 9.39, 12.2), none shared; largest share BH99, 217 of about 260 locators, text and contents page unreadable; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Agol (Doc. Math. 18, 2013), proof of Theorem 3.1, makes `X ∪_Y C_π` an NPC cube orbicomplex by BH II.11.1 and develops it by Haefliger's theorem: Layers 9, 13 and 14 here. Leary (J. Topol. 6, 2013), Appendices A–C, gives the flag and cube criteria in every dimension. Rests on Agol13 lines 181–184 and Leary13 lines 1207–1299.

Scope: mainstream mathematics — headline targets are theorems of Bridson–Haefliger, Grundlehren der mathematischen Wissenschaften, Springer, 1999, and Leary, Journal of Topology 6 (2013), 251–284; both venues verified from the Crossref records of their DOIs. No cited source is the pull request author's.

## Not verifiable

- BH99 (Bridson–Haefliger, Springer): paywalled, as in the previous round. Of the changed passages this leaves unchecked II.3.3 (§4.1), II.5.2 (§9.1), the proof of III.H.1.5 (§11.3), I.5.19–I.5.27 (§13.1) and II.11.1–II.11.3 (§13.2); for §13.2 the hypotheses were checked against AKP 9.39 instead.

Automatic checks set aside as false positives: the citation resolver lists `HasCurvatureLE.contractibleSpace_universalCover`, `IsCATSpace.exists_gromovProduct`, `IsCATSpace.hasCurvatureLE` and `IsLocalIsometry.injective_fundamentalGroup_map` as found nowhere, although `Suggested.lean` declares all four.

## Source issues

- none

## For the human reviewers

- Not tested: Bridson–Haefliger carries 217 of about 260 locators, and neither its text nor its contents page could be read. Its wording was not compared with the README.
- Arrangement: Layers 9–13 cite BH II.5, II.6, II.7, II.8, II.11 in that order; no *Needs:* line puts Layers 10–12 before Layer 13. The first round asked to move them; the head keeps the order.
