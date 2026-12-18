# Review of CATZeroSpacesPartII (pull request #7160 at c2f7e58)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding: Mathlib already has the space obtained by gluing two metric spaces along isometric embeddings, so §13.1 restates a library construction without citing it, and the basic gluing theorem, a headline of the Summary, can be stated at the pins although `Suggested.lean` says it cannot. The four findings of the previous round are repaired, the one on arrangement in part. There are three small corrections and one format note, none blocking. Two things are left for a human: the Bridson–Haefliger text could not be read, and whether the placement of Layers 10–12 should still change.

## R01 (P2) — Mathlib's `Metric.GlueSpace` is the glued space `X₁ ⊔_A X₂` of §13.1, so that item restates the library and the basic gluing theorem is statable at the pins

An implementer who follows §13.1 would build a second copy of a construction Mathlib has, and the acceptance file leaves out a headline it could carry. The module docstring of `Suggested.lean` (lines 37–40) says the gluing theorems "need glued spaces, scwols, complexes of groups and étale groupoids of local isometries, constructions of those layers that the pins do not have". For the two-space case this is not so. `Mathlib/Topology/MetricSpace/Gluing.lean` defines `Metric.GlueSpace hΦ hΨ` for isometries `Φ : Z → X`, `Ψ : Z → Y` of metric spaces with `[Nonempty Z]`. It is the separation quotient of `X ⊕ Y` for the distance `glueDist Φ Ψ 0`, which between `x ∈ X` and `y ∈ Y` is `⨅ p, dist x (Φ p) + dist y (Ψ p)`: the formula of BH I.5.24 that the second item of §13.1 (lines 1244–1246) asks to prove. It carries a `MetricSpace` instance, and `Metric.toGlueL_isometry` and `Metric.toGlueR_isometry` are the statement that the two pieces embed isometrically. The *Needs:* line of §13.1 (line 1254) and the Mathlib contracts name none of these.

The Summary lists "CAT(κ) spaces glued along isometric complete convex subspaces are CAT(κ)" among the headline theorems. Added to a copy of the file, the following elaborates with `sorry` as its only warning:

```lean
theorem isCATSpace_glueSpace {κ : ℝ} {X₁ X₂ A : Type*} [MetricSpace X₁] [MetricSpace X₂]
    [MetricSpace A] [Nonempty A] [CompleteSpace A] [IsCATSpace κ X₁] [IsCATSpace κ X₂]
    {i₁ : A → X₁} {i₂ : A → X₂} (h₁ : Isometry i₁) (h₂ : Isometry i₂)
    (hc₁ : ∀ a b : A, edist a b < modelDiam κ →
      ∃ γ : ℝ → X₁, IsGeodesicSegment γ (i₁ a) (i₁ b) ∧ ∀ t ∈ Icc (0 : ℝ) 1, γ t ∈ range i₁)
    (hc₂ : ∀ a b : A, edist a b < modelDiam κ →
      ∃ γ : ℝ → X₂, IsGeodesicSegment γ (i₂ a) (i₂ b) ∧ ∀ t ∈ Icc (0 : ℝ) 1, γ t ∈ range i₂) :
    IsCATSpace κ (Metric.GlueSpace h₁ h₂) := sorry
```

Repair, in three parts:

- In the second item of §13.1, say that the glued space of two metric spaces along isometric embeddings of a nonempty space is Mathlib's `Metric.GlueSpace`, with `Metric.toGlueL_isometry` and `Metric.toGlueR_isometry`, and keep as the target what Mathlib lacks: that the chain pseudometric of BH I.5.19 on the quotient agrees with it, completeness, and the geodesic clause. Add the three names to the *Needs:* line and to "From Mathlib".
- State the basic gluing theorem of §13.2 in `Suggested.lean`, in the form above or the author's.
- In the module docstring, restrict the last bullet to what does need new carriers: local gluing, tubes, graphs and trees of spaces (quotient pseudometrics by chains), and Layer 14.

## C01 — The route of the flat plane theorem speaks of rescaled triangles, and rescaling leaves X

In §11.3 (lines 1156–1158) the route reads "rescaled fat triangles converge (cocompactness and Arzelà–Ascoli) to a flat triangle of large inradius". Rescaling a triangle of X by `1/n` puts it in `(X, d/n)`, and a limit of such triangles lies in an asymptotic cone, not in X; it also would not have large inradius. Cocompactness and Arzelà–Ascoli act on triangles moved by isometries so that the fat point stays in a fixed compact set. Writing "fat triangles, translated by isometries so that the point far from the other two sides lies in a fixed compact set, converge" says what the argument uses.

## C02 — The range given for `modelDistOfAngle` is narrower than the range in which the definition of CAT(κ) uses it

The docstring of `modelDistOfAngle` (`Suggested.lean`, lines 58–60) says it is meaningful, for κ > 0, when `a + b ≤ D_κ`, and the Conventions (lines 97–99) say the model functions "are not used outside" their stated hypotheses. `IsCATSpace.dist_le` applies it to `s·d(x, y)` and `t·d(x, z)` in triangles of perimeter less than `2 D_κ`, where the two sides can sum to more than `D_κ`: for κ = 1 the sides `(0.9π, 0.9π, 0.1π)` have perimeter `1.9π < 2π` and `a + b = 1.8π > π`. The formula is still right there. It is the spherical law of cosines, valid for `a, b ≤ D_κ` each, and it returns `c = 0.1π` at the comparison angle. But the monotonicity item of §1.1 (lines 178–179), which the route of §3.2 uses in this range, is stated only for `a + b < D_κ`. For `a + b ≥ D_κ` the map `θ ↦ modelDistOfAngle κ a b θ` increases from `|a − b|` to `2 D_κ − (a + b)`, not to `a + b`: at `a = b = 0.9π`, `θ = π` it gives `arccos(cos 1.8π) = 0.2π`. State the range as `a, b ≤ D_κ` in the docstring, and add this case to the monotonicity item.

## C03 — AKP's Theorem 12.2(a) is a different criterion from the link condition it is cited for

§9.1 (line 896) cites "AKP, Theorem 12.2(a), for finite simplicial complexes" for the statement that K has curvature at most κ if and only if every vertex link is CAT(1). AKP's 12.2(a) says that a piecewise `M(κ)` space is locally CAT(κ) if and only if every connected component of the link of every simplex of a triangulation is `2π`-simply connected, equivalently every closed local geodesic in such a link has length at least `2π`. A reader who opens it finds no CAT(1) vertex links. Say "in the equivalent form on the links of all simplices", or cite 12.2 as a whole, since part (b) is what turns the condition on a link into CAT(1).

## N01 — One supplier citation on the *Needs:* line of §6.5 has an id with no roadmap name of its own

Line 718 reads "RiemannianGeometry §2.1 (…) and R4.1". The tools read `R4.1` as RiemannianGeometry's today, by inference from the opener. "RiemannianGeometry §2.1 and RiemannianGeometry R4.1" does not depend on that inference.

## Questions for the author

- §7.1 (lines 742–744) and `IsLocalIsometry.injective_fundamentalGroup_map` assume that Y is a length space of curvature at most 0. My recollection of BH II.4.14 is that Y need only be complete, connected and locally a length space, and that nonpositive curvature of Y is a conclusion. Is the narrower hypothesis intended? I could not read the book.
- §4.1 (lines 466–467) states continuity of the angle for fixed `p` only for κ ≤ 0. My recollection of BH II.3.3(1) is that it holds for every κ at endpoints within `D_κ` of `p`. Same obstacle.

## Verified sound

Previous round, finding by finding:

- R01 (Salvetti complexes): repaired. Lines 1027–1031 now read "Salvetti complexes … are nonpositively curved cube complexes, not CAT(0) cube complexes when the graph has a vertex"; the consumer line (1653–1654) says "locally CAT(0) metric".
- R02 (three absent headlines): repaired. `flat_plane`, `solvable_subgroup` and `hasCurvatureLE_of_sectionalCurvature_le` are stated, and so are `isCATSpace_join_iff` and `exists_isometry_prod_minSet`; the docstring names the rest.
- R03 (arrangement): partly repaired. The clause "as it is taught from Parts I.7, II and III.C of Bridson–Haefliger" is gone, and AKP is cited in §§5.3, 6.3, 9.1, 9.3 and 13.2. The layer order is unchanged. Not raised again: read by the README's own BH item numbers, the layers in order draw on I.2, I.1, II.1, II.3 with II.2, I.5 with II.3, II.4 with II.1A, II.4, I.7, II.5, II.6 with II.2, II.7, II.8, II.11 with I.5, III.C with III.G. That is not one run of chapters with the same scope each. What remains is the place of Layers 10–12, left to the human reviewers.
- R04 (completeness of strips): repaired. Both routes use the closed `3/4`-ball about a vertex (lines 1319–1324, 1373–1379). Recomputed: `z_n = (a, 1/2 + (−1)ⁿ/(n + 2))` lies over that ball for every `n`.
- C01–C05, N01–N04: repaired. `exists_axis` uses `translationLength`; the three Layer 1–2 facts are gone; consumers are named by subject; "RiemannianGeometry §2.1"; `m, n ≠ 0`; the description lists the eight suppliers and the three open dependencies.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 model functions | (3,4,π/2), κ=0; octant, κ=1; κ=−1, θ=π; κ=1, a=b=0.9π | 5; π/2 against π/√2; 2t; θ=π gives 0.2π, not 1.8π | true in the stated range; range understated | C02 |
| 2.1 angle; `alexandrovAngle_le_add` | sup-norm plane; γ against itself; tripod | cos = s/(2t) for s ≤ 2t, else 1: limsup π/2; arccos 1 = 0; π ≤ π + π | true | none |
| 3.1 definition; `isCATSpace_zero_iff` | d(x,y)=0; two points at distance d | arccos(·/0) = π/2, model value t·b = d(x, σ t); perimeter 2d < 2D_κ fails iff d ≥ D_κ | determines CAT(κ) | none |
| 3.2 `isCATSpace_iff_alexandrovAngle_le` | circle of length 4, p=0, x=y=2 | angle π against comparisonAngle 0 2 2 0 = arccos 1 = 0 | Check true | none |
| 3.3 `IsCATSpace.mono`, `.hasCurvatureLE` | circle 2π; circle 4 = circle 2π scaled by 2/π; S² | antipodes at D₁ = π, two geodesics; CAT(π²/4); CAT(1), not CAT(0) | true | none |
| 3.4 Examples (sample) | M₁⁰, M₁¹, tree hinge | two points at π: vacuous; great circle in M₁²; shared stem gives angle 0, else p ∈ [x,y] gives π | true | none |
| 3.5 hyperbolicity (sample) | ideal triangle; ℝ² | δ = arsinh 1 = log(1+√2), scaled by 1/√(−κ); 3δ from the dictionary's §3.3; ℝ² not hyperbolic | true; BH locator unread | none |
| 4.2 angle sums (sample) | tripod; collinear triple | sum 0 < π, sides ℓa+ℓb strict; angle 0 = comparison angle, hull a segment | true; BH locator unread | none |
| 5.1, 5.2 cone and join carriers | Y two points at π, at 1; Y₁ = ∅; α=0 against α=π/2 | r+s; 2 sin ½ ≈ 0.959 < 2; join = truncated Y₂; arccos 0 = π/2 | metrics as stated | none |
| 5.3 Berestovskii (sample) | Y=∅; point; two points at π/2, κ=1; circle ℓ | point; ray; arccos(cos r cos s) < r+s, not geodesic, neither side holds; CAT(1) iff ℓ ≥ 2π | true; AKP 11.7(a) read, covers κ = 0, −1, converse included | none |
| 6.3 Cartan–Hadamard (sample) | circle 4; punctured plane; AKP 9.65, 9.67 | not simply connected; lifts of (1,0), (1,π): infimum 2 unattained; both read | true | none |
| 6.5 Riemannian | dim 0, 1; S²; curve pull-back | hypothesis vacuous, line CAT(κ) for all κ; angle excess at 1−ε; minimizer of length < s stays in B(x,s) | true | N01 |
| 7.1 π₁-injectivity | geodesic circle in torus; round circle in ℝ² | ℤ → ℤ² injective; chord < arc, not a local isometry | true | question |
| 8.3 Bridson; Leary (sample) | edges 2⁻ⁿ; edges 1/n; cubes [0,1]ⁿ; fan | Cauchy, no limit; d_K = 0; (1/3, 1/9, …) leaves the union; complete | Leary A.6, A.7, B.5 read and match; BH I.7.19, I.7.50 unread | none |
| 9.1 link condition | ∂[0,1]³; tree vertex | links of length 3π/2 < 2π; discrete at π, CAT(1) | true; AKP 12.2(a) in another form | C03 |
| 9.3, 9.4 flag and cubes | ∂Δ²; 4-cycle; two squares on two edges; corner | 3π/2; 2π; link of length π; 2t against √2 t | true; Leary B.6–B.9, C.4, C.6, C.9 read | none |
| 9 Examples | Salvetti complex, one vertex | loop, π₁ = ℤ, NPC, not CAT(0) | now true | none |
| 10.1 classification (sample) | translation; rotation; z ↦ z+1 on ℍ² | ‖v‖, Min = ℝⁿ; 0; arcosh(1 + 1/(2y²)) → 0, unattained | true; BH locators unread | none |
| 10.2 axes, `exists_axis`, `exists_isometry_prod_minSet` (sample) | (x,y) ↦ (x+1,y); glide reflection; limit of parallel lines | Y = ℝ; Y a point; corresponding points at constant distance ≤ d(xₙ,xₘ), so closed | true | none |
| 11.1 `flat_torus` | n=0; n=1 with a fixed point | point, X nonempty from the semisimplicity hypothesis; infinite stabilizer contradicts properness, so τ ≠ 0 | true | none |
| 11.2 `solvable_subgroup` | BS(m,n), m,n ≠ 0; Heisenberg | \|m\|\|a\| = \|n\|\|a\|, \|a\| > 0; not virtually abelian | true | none |
| 11.3 `flat_plane` (sample) | X=∅; ℍ²; ℝ²×ℝ; rescaling by 1/n | both sides true; no flat; flat; limit leaves X | statement true; route wording | C01 |
| 12.1, 12.2 | ℝ²; infinitely many rays at a point; ℝ×T | one parallel ray; boundary infinite discrete; suspension of a Cantor set | true | none |
| 13.1 gluing | two [0,1] at 0; [0,10] self-glued; Mathlib `glueDist Φ Ψ 0` | [−1,1]; d(1,9) = 2; ⨅ p, d(x,Φp) + d(y,Ψp) | true; in Mathlib | R01 |
| 13.2 basic gluing (sample) | half-planes; [0,2] along {0,2}; AKP 9.39 | ℝ²; circle 4, not CAT(0); 9.39(b) read, same hypotheses | true; statable | R01 |
| 13.3, 13.4 strips | zₙ over the 3/4-ball; points of two strips at heights s, t; g with gv adjacent to v | inside for all n; distance ≥ s+t; displacement a + (1−a) = 1 | true | none |
| 13.5 orbi-covers (sample) | H_j = π₁(Y_k); translation by 1/2 | π₁(X) *_{π₁(Y)} π₁(Y) ≅ π₁(X); not cellular | Agol §2, Definition 2.3, Theorem 3.1 read and match | none |
| 14.1 scwols | triangle; one-square torus | 7 vertices, 6+3+3 = 12 edges, 6 composable pairs; 4 edges square → vertex | true | none |
| 14.2 complexes of groups (sample) | all g = 1; (π/2, π/4, π/4) | ψ_ab = ψ_a ψ_b; dihedral orders 4, 8, 8 | consistent; BH III.C.2 unread | none |
| 14.5 étale groupoids (sample) | deck action; G over one vertex | free action, equivalent to trivial groupoid X; G ⋉ pt | consistent; BH III.G.2 unread | none |
| 14.6 (sample) | Γ ⋉ X, X locally complete | xₙ within r of one orbit point, closed r-ball complete: converges | "complete exactly when X is" holds | none |
| 14.7 (sample) | BH III.G.2.11 example | ∂U and its image inseparable in every cover: no Hausdorff development | Check consistent with theorem | none |
| 14.8 | (2,3,6); (2,3,7) | orders 4, 6, 12; links of length 2π | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 1.3, 3.4, 5.1, 8.1 | PolyhedralAndCubicalComplexesDictionary §§1.1–1.2 | yes, at its open head | yes: M_κⁿ as Euclidean space, rescaled `AngleSphere (n + 1)`, rescaled hyperboloid; cells | — |
| 8.1–8.3, 14.1, 14.4 | PolyhedralAndCubicalComplexesDictionary §§2.1–2.2, 3.1–3.2 | yes | yes: string pseudometric; K″ simplicial; the 2⁻ⁿ ray and the infinite fan are its Checks | — |
| 9.1, 9.3, 9.4, 13.5 | PolyhedralAndCubicalComplexesDictionary §§3.4, 4.1, 5.1–5.2, 6.3, 7.1–7.3 | yes | yes: flag and full subcomplexes; links all-right and isometric to the geometric link; boundary 4-cycle Check; `d₂` | — |
| 9 Examples, scope | PolyhedralAndCubicalComplexesDictionary §9.2, Layer 8 | yes | yes: one vertex, NPC; hyperplanes | — |
| 2.2, 3.3, 5.1, 5.2 | LengthSpacesAndPointedLimitsDictionary §§2.1, 3.1 | yes, at its open head | yes: `Rescaled`, `EuclideanCone`, `AngleSphere n` = S^(n−1) | — |
| 3.1, 3.3, 4.2, 5.3, 6.2, 6.4, 7.2, 10.1–10.3, 11.1, 12.1–12.3, 13.3, 13.4, 14.7, 14.8 | CATZeroSpaces §§1.2, 2.1, 2.2, 3.1, 3.3, 4.2, 5.1, 5.2, 6.1 | yes, main | yes: `isCATZeroSpace_iff_comparison`, `IsGeodesicallyConvexSet`, contractibility, bounded orbits, flat strip, `WithLp 2` products | — |
| 8.2 | PolyhedralAndCubicalComplexesDictionary §§2.1–2.2, 3.1–3.2 | yes, at its open head | yes: polyhedral complexes and the string pseudometric (§§2.1–2.2); complexes of simplices and the barycentric subdivision giving `K″` (§§3.1–3.2) | — |
| 10.2 | CATZeroSpaces §§3.3, 5.2, 6.1 | yes, main | yes: nearest-point projection with the Pythagoras inequality (§3.3); `flat_strip` (§5.2); `isCATZeroSpace_withLp_prod` for the `L²` product `Y × ℝ` (§6.1) | — |
| 12.2 | CATZeroSpaces §3.3 | yes, main | yes: unique nearest point on a complete nonempty convex set, used for the projection to `B̄(x₀, r)` | — |
| 3.5, 6.4, 10.3, 11.3, 12.1, 12.3 | CoarseGeometryOfGroupsDictionary §§2.1–2.2, 3.1–3.3 | yes, main | yes: `3δ` in §3.3; bordification topology by `U(ξ, R)` in §3.2 | — |
| 11.3, 12.3 | GromovHyperbolicGroups Layer 2, §4.1 | yes, at its open head | yes: ray bijection and the topology of fellow-travelling rays | it names §§3.5, 11.3, 12.3 here as left to this roadmap: no cycle |
| 3.4 | ContinuumRandomTrees §1.3 | yes, main | yes: real trees and the four-point condition | — |
| 6.5 | RiemannianGeometry §2.1, R4.1 | yes, main | yes: Jacobi fields; `rauch_norm_ge_of_sectional_le` under `K ≤ κ`, `b < π/√κ` | N01 |
| 6.5 | SmoothBundlesConnections B6.0 | yes, main | yes: uniform normal and strong-convexity radii on compact sets | — |
| 13.3 | GraphsOfSpaces §§2.1, 2.2, 5.1, 5.3 | yes, main | yes: `GraphOfSpaces Γ`, `TotalSpace 𝕏`, tree of spaces | — |
| 13.4, 13.5, 14.2, 14.3 | FreeGroupsAndLimitGroups §§4.1, 4.2, 4.6–4.8 | yes, main | yes: actions without inversions on Serre trees, Bass–Serre tree, structure theorem | — |
| scope | OptimalTransport §8.1 | yes, main | yes: the `CBB(κ)` predicate | — |

- Downstream use: cube complex criterion (§9.4, cited by the open CATZeroCubeComplexes), 5 clauses: cube complex → dictionary §4.1; `d₂` → dictionary §7.3; curvature ≤ 0 → §3.1 `HasCurvatureLE`; flag simplicial links → dictionary §§5.2, 7.1; every dimension → Leary C.9. Not statable: no cube complex at either pin.
- Downstream use: basic gluing (§13.2, cited by the open CubicalHierarchiesAndCombination for metric gluing), 5 clauses: CAT(κ) pieces → `IsCATSpace`; complete A → Mathlib `CompleteSpace`; isometries onto `D_κ`-convex sets → Mathlib `Isometry` and a geodesic clause; glued space → Mathlib `Metric.GlueSpace`; conclusion → `IsCATSpace`. Statable (R01).
- Downstream use: gluing along orbi-covers (§13.5, cited by the open CubulatedHyperbolicGroupsAreVirtuallySpecial), 6 clauses: compact NPC cube complex → dictionary §§4.1, 7.1; locally convex subcomplex → dictionary §6.3 with §9.4; orbicomplexes → Agol §2; graph of groups → FreeGroupsAndLimitGroups §§4.2, 4.7; total space → §13.4; proper cocompact action → §13.4.
- Source locators checked against text: AKP19, 6 (9.39, 9.65, 9.67, 11.7(a), 12.2(a), 12.10); Leary13, 11 (A.6, A.7, B.3, B.5–B.9, C.4, C.6, C.9); Agol13, 3 (§2, Definition 2.3, Theorem 3.1 with its proof).
- Library declarations opened at the pins: Mathlib `Metric.GlueSpace`, `Metric.glueDist`, `Metric.gluePremetric`, `Metric.toGlueL_isometry`, `Metric.toGlueR_isometry` (Topology/MetricSpace/Gluing.lean), `Metric.gromovProduct`, `IsCoveringMap.liftPath`, `IsCoveringMap.existsUnique_continuousMap_lifts`; Tau Ceti `TauCeti.IsLengthSpace`, `TauCeti.IsCATZeroSpace`, `TauCeti.UniversalCover.isCoveringMap`, `CovariantDerivative.sectionalCurvature`, `TauCeti.intrinsicEDist`, `TauCeti.curvatureSine`, and the five files named under "From Tau Ceti". No cube complex, scwol, complex of groups or visual boundary at either pin.
- Cross-roadmap citations: 181 read by the tools, all kept, to 11 roadmaps; each cited section opened (table above). Dependency check: `depcheck: 45 roadmaps, 155 edges, 0 problem(s)`. The automatic checks passed on this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives 22 `sorry` warnings and nothing else. The file has no `variable` block, so no binder can be lost; the 35 elaborated types were compared with the README. The one-tactic probe (`simp`; `rfl`, `infer_instance`, `trivial`, `decide`; `aesop`) closes none of the 22 statements. The statement given in R01 elaborates.
- Overlap check: read PolyhedralAndCubicalComplexesDictionary, CATZeroCubeComplexes, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial, GromovHyperbolicGroups, RightAngledArtinGroupsAndSpecialCubeComplexes, CoarseGeometryOfGroupsDictionary, CATZeroSpaces; nothing shared. Each of the open ones cites this roadmap for the link condition, the CAT(0) metric of cube complexes, metric gluing or gluing along orbi-covers, and GromovHyperbolicGroups leaves §§3.5, 11.3 and 12.3 here.

Source independence: 12 passages compared with 3 sources (AKP19, Leary13, Agol13), none shared beyond forced statements (longest run 6 words); largest share BH99, 217 of about 260 locators; its text and its contents page could not be read, so its wording was not compared and the arrangement was read only through the README's own item numbers: not one run of chapters.

Research link: Agol (Doc. Math. 18, 2013), proof of Theorem 3.1, makes `X ∪_Y C_π` an NPC cube orbicomplex by BH II.11.1 and develops it by Haefliger's theorem: Layers 9, 13 and 14 here. Leary (J. Topol. 6, 2013), Appendices A–C, gives the flag and cube criteria in every dimension. Rests on Agol13 lines 181–184 and Leary13 lines 1207–1299.

Scope: mainstream mathematics — headline targets are theorems of Bridson–Haefliger, Grundlehren der mathematischen Wissenschaften, Springer, 1999, and Leary, Journal of Topology 6 (2013), 251–284; both venues verified from the Crossref records of their DOIs. No cited source is the pull request author's.

## Not verifiable

- BH99 (Bridson–Haefliger, Springer): the DOI resolves only to a paywalled page and the publisher's contents page asks for a login. None of its locators was checked against the text, among them those of the sample: III.H.1.2 (§3.5), II.2.9 (§4.2), II.3.14–II.3.15 (§5.3), II.4.1 and II.4.9–II.4.11 (§6.3), I.7.19 and I.7.50 (§8.3), II.6.1, II.6.2, II.6.7 (§10.1), II.2.14 and II.6.8 (§10.2), III.H.1.5 (§11.3), II.11.1 and II.11.3 (§13.2), III.C.2.1–2.11 (§14.2), III.G.2.1–2.7 (§14.5), III.G.2.9–2.14 and III.G.3.1–3.19 (§14.6), III.G.2.15 and III.G.4 (§14.7).
- Berestovskii 1983, Haefliger 1991, Gromov 1987, Burago–Burago–Ivanov 2001 and Agol–Groves–Manning 2016 were not fetched: the README cites them through BH, and none is in the sample.

Automatic checks set aside as false positives: the citation resolver lists `HasCurvatureLE.contractibleSpace_universalCover`, `IsCATSpace.exists_gromovProduct`, `IsCATSpace.hasCurvatureLE` and `IsLocalIsometry.injective_fundamentalGroup_map` as found nowhere, although `Suggested.lean` declares all four.

## Source issues

- **Misprint** in Leary13 at Theorem B.9, p. 28: the source says D is a combinatorially convex subcomplex of D; it should be a subcomplex of C; affects nothing.
- **Misprint** in AKP19 at the proof of 12.10, p. 181: the third of the three angles is written with v₁ twice; it should be the angle at v₃ between v₁ and v₂, by the cyclic pattern of the first two; affects nothing.

## For the human reviewers

- Not tested: Bridson–Haefliger carries 217 of about 260 locators, and neither its text nor its contents page could be read. Its wording was not compared with the README.
- Arrangement: Layers 9–13 cite BH II.5, II.6, II.7, II.8, II.11 in that order; no *Needs:* line puts Layers 10–12 before Layer 13. The previous round asked to move them; the head keeps the order.
