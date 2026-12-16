# Review of LengthSpacesAndPointedLimitsDictionary (pull request #6314 at 5da9cbd)

**Verdict:** accepted

**Summary.** Accepted: a full pass over this head, including everything added since the last review (the open-ball remark in Conventions, uniqueness of proper pmGH limits in 1.6 with its corollary in 2.3, cross-sections in 3.2, the nonempty and length conditions on flat cones in 3.5, the boundary with DifferentialGeometry Layer 4), found no false statement, Check or route. There is one small correction (the new definition of a flat cone can be read with the length condition on `Z` instead of on `C(Z)`, and the two readings differ) and two format notes, none blocking. Two questions are left for the human reviewers, one of them the ownership of the sub-Riemannian notions against the census plan.

## C01 — In 3.5, "a cone `C(Z)` over a nonempty `Z` that is a length space" can be read as a condition on `Z`, which is a different notion

A reader who attaches "that is a length space" to the nearest noun gets a definition that the section's own Checks contradict. The two readings differ on the tripod of the fourth Check (line 694): `Z` is three points at mutual distance `π`, which is not a length space (no curve joins two of its points, so the infimum in `TauCeti.IsLengthSpace` is `∞`, not `π`), while `C(Z)`, three rays with `d([r,a],[s,b]) = r + s`, is one, by the criterion of 3.2, which only constrains distances less than `π`. The same holds for `ℝ = C(S⁰)`, a flat cone of dimension `1` that Sun–Zhang, Theorem 1.2, needs. The intended reading is the cone: the last Check says "but the cone is not a length space" (line 700), and "all of whose points other than `o`" can only refer to the cone.

The smallest change is the word order in the definition (lines 664–666): "a cone `C(Z)` over a nonempty `Z` such that `C(Z)` is a length space (Tau Ceti `TauCeti.IsLengthSpace`) and all its points other than `o` are locally Euclidean of dimension `n`".

## N01 — The *Needs:* line of 3.4 still omits the polar-decomposition declarations its first Check uses

Carried from the previous review: the first Check of 3.4 uses `MeasureTheory.Measure.toSphere`, `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd` and `homeomorphUnitSphereProd`, and the *Needs:* line (lines 649–650) lists none of them. Add them "for the first Check only".

## N02 — The list "From Mathlib" does not name the two declarations the new text uses

`MeasureTheory.Measure.ext_of_integral_eq_on_compactlySupported` (1.6; file `MeasureTheory/Integral/RieszMarkovKakutani/Real.lean`, for regular measures on a locally compact Hausdorff space) and `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` (3.5; file `Analysis/Normed/Affine/MazurUlam.lean`) are in the *Needs:* lines of their sections but not in the supplier contracts. One line there for each would complete the list.

## Earlier findings

- The previous review had no finding. Its C01 (the Check of 3.2 varied the wrong hypothesis) is repaired: the Check now opens "The hypothesis that the distance of `Z` is its Riemannian distance cannot be weakened to holding on each component". Its N01 is not applied and is carried above.

## Verified sound

| target | roadmap says | computed here / source side | agrees |
|---|---|---|---|
| Conventions, open balls (new) | 2.2 Check 4: closed unit balls → `{0}`; open `D`-balls → `{0}` (`D ≤ 1`), `{0,1}` (`D > 1`); mass factor 2 | point at `1+1/j`: `> 1`, eventually `< D` for `D > 1`; `Σ_{k≥n} 2^(−k) = 2^(1−n)`, `Σ_{k>n} = 2^(−n)` | yes |
| 1.1 definition, restriction | `(R, ε)` restricts to `(R′, 3ε)`; GMS Def. 3.24 without measure clause | `d(x,p) ≤ (R′−3ε)+2ε+ε = R′`; gms-convergence lines 1197–1209: three clauses, adapted from BBI 8.1.1 | yes |
| 1.2 equivalences | distortion `ε, 3ε, 5ε`; `η = ε/2`; GromovHausdorffProkhorov 1.4 formula | `ε+2ε`, `ε+4ε`; main 1.4 has `d(x,x′)+η+d(y′,y)`, `≤ η` on `C`, carriers in `Type` | yes |
| 1.3 `PointedGHConverges.exists_isometryEquiv` | `h_n` distortion `≤ 6/n`; properness needed | `5/n + 1/n`; `(ℝ,0)` → `(ℝ,0)` and `(ℚ,0)`; Lean has `l.NeBot`, both `ProperSpace` | yes |
| 1.4 `pointedGHConverges_iff_closedBall` | only limit is length; moves `2δ`, `4δ` | `d(x,p) ≤ D−3δ+2δ+δ = D`; `l = ⊥`: both sides true | yes |
| 1.5 `cappedPointedDist_triangle`, Checks | `ε₂(ε₁+ε₂) ≤ 1/2` gives radii; `min(1/2, a/2, 1/a)` | `1/ε₂ − 1/(ε₁+ε₂) = ε₁/(ε₂(ε₁+ε₂)) ≥ 2ε₁`; `a = 4`: `1/4`; `2/ε ≤ 2ε` impossible for `ε < 1/2` | yes |
| 1.5 vs Sun–Zhang Def. 2.1 | metric on disjoint union, proper length spaces | sun-zhang-collapsing lines 163–168: `min{ε₀, 1/2}`, `d(p₁,p₂) ≤ ε`, `1/ε`-balls in `ε`-neighbourhoods | yes |
| 1.6 uniqueness of proper pmGH limits (new) | `d(h_n(f_n x), f′_n x) ≤ 4ε_n`; `e_* m = m′` by regular measures | `d(x_y, x) ≤ 2ε_n+ε_n`, then `+ε_n`; bump `ψ ≥ 1` on `B̄(q, S+1)` bounds mass; Mathlib lemma needs `μ.Regular`, `ν.Regular` | yes |
| 2.1 rescaling | `(R, ε)` for `d` is `(cR, cε)` for `c·d` | both clauses scale by `c`; `{0,1}` by 2 is `{0,2}`; Lean instance has a real body | yes |
| 2.2 `isTangentCone_unique_of_tendsto`, Check 4 | unique cone from `c → ∞`; `{0,1}` | `2^(−2^j)/t_j = 1+1/j`; larger `≥ 2^(2^(j−1))`; smaller `≤ 2^(1−2^j)`; `comap val atTop` nontrivial | yes |
| 2.3 measured tangent cones (changed) | `(ℝⁿ, Leb/ω_n, 0)` via `y ↦ (y−x)/t`; `θ = ω_n`; `[0,∞)` | push-forward of `(ω_n tⁿ)⁻¹Leb` is `(ω_n tⁿ)⁻¹ tⁿ Leb`; `t^(−n)`: `Leb`; `m(B̄(0,t)) = t` | yes |
| 3.1 `exists_metricSpace_euclideanCone`, Checks | chordal `1.683`; untruncated `1.819` | `2 sin 1 = 1.6829`; `√(2 − 2cos 4) = 1.8186`; ketterer-cones lines 2318–2323 | yes |
| 3.1 `exists_equiv_euclideanCone_angleSphere` | bijective isometry, all `n` | `‖ru−sv‖² = r²+s²−2rs⟨u,v⟩`; `n = 0`: empty sphere, both a point | yes |
| 3.2 cross-sections (new), `properSpace_euclideanCone_iff` | bound on every distance; unique up to isometry; proper iff compact | `Metric.diam ℝ = 0`; `2 sin(θ/2)` increasing on `[0, π]`; `Z = ∅`: both sides hold; `2 sin(1/2) = 0.9589 < 2` | yes |
| 3.3 `k`-symmetric | `ℝ^k × C(Z)`, `ℓ²`; `Z` not determined | bps-noncollapsed lines 161–163, 3739; `ℝⁿ = ℝ^k × C(S^(n−k−1))`; sup metric gives 1, not `√2` | yes |
| 3.4 cone measures | ball mass `m_Z(Z)R^N/N`; push-forward `c^(−N)μ`; `π` vs `2π/3` | `∫₀^R r^(N−1) = R^N/N`; `μ(δ_c⁻¹A) = c^(−N)μ(A)`; `2π/2`, `2π/3`; ketterer line 81 has `r^N dr` | yes; N01 |
| 3.5 flat cones (changed) | nonempty `Z`, length cone; `r sin 1`; `n ≥ 1` for `ℝⁿ/Γ`; tripod flat | distance to other ray `min_s √(r²+s²−2rs cos 1) = r sin 1 < r`; `n = 1`, `Γ = ±1`: half-line; tripod: `Z` not length, `C(Z)` is | yes; C01 |
| 4.1 piecewise Riemannian metrics | `3,4,5` flat; `1,1,3` Gram determinant `1 − 49/4` | `(9+16−25)/2 = 0`; `(1+1−9)/2 = −7/2`; bgm-degrees lines 1179–1181 | yes |
| 4.3 finite complexes (headline, not in Lean) | compact geodesic components; constants `L`, `1/L` | edge with lengths 1, `L`; ray of 4.2: `Σ_{k=m+1}^{n−1} 2^(−k) ≥ 2^(−m−1)`; docstring names the missing carriers | yes |
| 5.1 brackets | Heisenberg `[X₁,X₂] = ∂_z`; step `k+1` | `1/2 + 1/2`; `k` brackets with `∂_x` give `k!·∂_y`; abb-subriemannian lines 2683–2693 | yes |
| 5.2 sub-Riemannian structures | connected, Hausdorff, boundaryless; Grushin `1/|x|` | abb lines 2696–2700, 2719, 2780; `∂_y = u₂·x∂_y`, `u₂ = 1/x` | yes |
| 5.3 `SubRiemannianStructure.ccEDist_pos`; "or horizontal" (new) | positive on Hausdorff `M`; circle lift `2√(π|c|)` | abb line 2739 has "admissible (or horizontal)"; radius `√(|c|/π)`, circumference `2√(π|c|)`; Lean: `T2Space`, finite `E`, `F` | yes |
| 5.4 `SubRiemannianStructure.rashevskii_chow` | finite; `d_CC`-balls a basis; `2a+√δ` | abb lines 3136–3142, 3188, 3283–3286; `φ(a) = √δ`, cost `δ/φ(a)`; `dim 0`: one point, holds | yes |

- Source locators checked against the text this round: 34, in gms-convergence, sun-zhang-collapsing, ketterer-cones, bps-noncollapsed, dss-ricci-pinched, szekelyhidi-kerd, mohsen-tangent-groupoid, bgm-degrees and abb-subriemannian (all of the seeded sample); each supports the statement it is attached to, apart from the error in GMS recorded below, which the README works around.
- Library declarations opened at the pins: the two new Mathlib names (`MeasureTheory/Integral/RieszMarkovKakutani/Real.lean`, `Analysis/Normed/Affine/MazurUlam.lean`), `TauCeti.IsLengthSpace` (`TauCeti/Topology/MetricSpace/Length.lean`), `TauCeti.IsContMDiffDistribution` and `TauCeti.IsInvolutiveDistribution` (`TauCeti/Geometry/Manifold/Distribution.lean`). Neither pin has pointed Gromov–Hausdorff convergence, a cone over a metric space or a Carnot–Carathéodory distance.
- `Suggested.lean` is unchanged since the previous review and elaborates with `sorry` as the only warning: 27 declarations, 10 sorried theorems, no sorried data, no `set_option`. The elaborated types of the Layer 5 declarations carry every fibre instance and `T2Space`, `ConnectedSpace`, `FiniteDimensional`, `I.Boundaryless` as the README states them.
- One-tactic probe (`rfl`, `trivial`, `infer_instance`, closing `simp`, `aesop`) on all 10 theorems: none closes.
- The repository's roadmap checks pass on this head, the change touches nothing outside the folder, and the dependency check prints `depcheck: 35 roadmaps, 130 edges, 0 problem(s)`.
- Cross-roadmap citations resolved on main: 12 (table below). Three open roadmaps cite this one (PolyhedralAndCubicalComplexesDictionary 2.1, 3.1, 4.1, 4.2; CoarseGeometryOfGroupsDictionary 2.4; HyperkahlerAndQuaternionKahlerGeometryDictionary 3.1, 3.5): every id they cite exists at this head, and `C_β` is still a flat cone under the new 3.5.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GromovHausdorffProkhorov 1.4 | yes, main | yes: coupling formula, bound `η` on `C`, carriers in `Type` | 1.2 proves the inequalities again in any universe |
| 2.1 | GromovHausdorffProkhorov 3.7 | yes, main | yes: scaling of compact classes | contrast only |
| 2.2 | HopfRinow Layer 0 | yes, main (Completed/HopfRinow) | yes: piecewise `C¹` infimum equals `Manifold.riemannianEDist` | Checks only |
| 5.3 | HopfRinow Layer 0 | yes, main (Completed/HopfRinow) | yes: piecewise `C¹` infimum equals `Manifold.riemannianEDist`, used to compare `ccEDist` of the full tangent bundle with the Riemannian distance | first Check only, as the *Needs:* line says |
| Scope | Completed/HopfRinow Layer 4 | yes, main | yes: length-space API | declarations at the pin |
| Scope | TopologicalDataAnalysis 5.4 | yes, main | yes: correspondences, `ghDist` | declarations at the pin |
| 1.6; Scope | OptimalTransport 3.9 | yes, main | yes: the measured-metric carrier | finite on bounded sets |
| 1.6 Checks; Scope | OptimalTransport §15.6, 14.5, Layer 14 | yes, main | yes | compared or excluded |
| Scope | GromovHausdorffProkhorov 6.3 | yes, main | yes | compared |
| Scope | GeometricTopology §11.1 | yes, main | yes: realizations | description only |
| 5.1 Checks; Scope; contracts (new) | DifferentialGeometry Layer 4 | yes, main | yes: constant-rank distributions, involutivity, Frobenius and leaves; no sub-Riemannian notion | third Check of 5.1 only |
| Scope | CATZeroSpaces | yes, main | ownership boundary | not consumed |

Downstream use: BPS, Theorem 1.4 (ii) ("all tangent cones at `x` are `k`-symmetric … all the cross-sections `Z`"), 5 clauses: tangent cone at `x` → 2.2 `IsTangentCone`; `ℝ^k` factor with `ℓ²` product → 3.3, Mathlib `WithLp 2`; cone `C(Z)` as a metric space → 3.1 `EuclideanCone`, `coneDist`, `exists_metricSpace_euclideanCone`; pointed isometry → Mathlib `IsometryEquiv`; cross-section → 3.2 (new definition). A test predicate written from these declarations elaborates; it needs the metric structure on the cone as explicit data with the equation `dist = coneDist`, as the docstring says.

Downstream use: Mohsen, Theorem A (tangent cones of `(M, d_CC)` along `x_n → x`), 5 clauses: free structure with Hörmander's condition → 5.1, 5.2; `d_CC` → 5.3 `ccEDist`; metric space structure → 5.4 with 5.3; rescalings `t⁻¹d_CC` → 2.1; convergence along moving base points → 1.1, 2.2. The limit `G/H` is the consumer's and is excluded by Scope.

Downstream use: Sun–Zhang, Theorem 1.2 (unique asymptotic cone, a flat metric cone of dimension 1 to 4), 3 clauses: asymptotic cone and uniqueness → 2.4 with 1.3; flat metric cone of dimension `d` → 3.5 with 3.1 (half-line, `ℝ`, `C_β`, `ℝⁿ/Γ` all satisfy the new definition); the instanton → the consumer's own.

Overlap check: read GromovHausdorffProkhorov, ContinuumRandomTrees, Completed/HopfRinow, PolyhedralAndCubicalComplexesDictionary, HyperkahlerAndQuaternionKahlerGeometryDictionary, and by object CoarseGeometryOfGroupsDictionary, DifferentialGeometry, OptimalTransport, RicciFlow, YoungIntegrationAndRoughPaths, GeometricMeasureTheory; nothing shared. The three open dictionaries cite this roadmap's sections and own none of its objects; DifferentialGeometry Layer 4 owns constant-rank distributions and Frobenius, and no roadmap on main or open states a sub-Riemannian structure, a Carnot–Carathéodory distance, pointed convergence or a cone over a metric space.

Source independence: 14 passages compared with 8 sources, none shared beyond forced terms and formulas; largest share abb-subriemannian, 23 of 55 citations in the layers, all in Layer 5; contents compared with abb-subriemannian Chapter 3: independent (5.1, 5.2 and the first half of 5.3 all draw on §3.1, 5.3's distance and 5.4 on §3.2, §§3.1.2, 3.1.4 and 3.3–3.6 are not taken, and the order 5.1 → 5.4 is forced by the *Needs:* lines).

Research link: the vocabulary in which BPS (2026) Theorem 1.4, Sun–Zhang (2024) Theorem 1.2, Dong–Song (2025) Theorem 1.3, Mohsen (2024) Theorem A and Berdnikov–Guth–Manin (2024) Theorem B are stated; rests on the README's Downstream consumers and on those texts, read at the locators above.

## Not verifiable

- bbi-metric-geometry (Definition 8.1.1, Chapter 3, Theorem 3.6.17): uncertified, text not available; used only through GMS Definition 3.24, BPS §3.2 and Ketterer Remark 5.2, which were read and cite it as stated.
- bridson-haefliger (Theorem I.7.50): uncertified; named only in the Scope's exclusions.

Automatic checks set aside as false positives: none failed. Two tool leads were checked and dropped: the report that four Layer 5 declarations lost section binders (the elaborated types carry the fibre instances), and the report that five backticked names occur in no library (they are this roadmap's own declarations in `Suggested.lean`).

## Source issues

- **Error** in gms-convergence at Proposition 3.28, item B4: the source says the integral of `φ ∘ f_n` against `m_n` is taken over all of `X_n`, though `f_n` is arbitrary off the ball; it should be the integral over `B_{R_n}(x̄_n)`, as `X_n = [0,1] ∪ {n}`, `m_n = Leb + δ_n` shows; affects a stated result.

## For the human reviewers

- A human review comment on this pull request reports that the census plans sub-Riemannian structures, the Hörmander condition, horizontal curves and the Carnot–Carathéodory distance under DifferentialGeometry Layer 4; the README (Scope) keeps them in Layer 5, and DifferentialGeometry on main states none.
- ABB is cited in the numbering of the authors' draft of 6 February 2019 (README, References), the text that was read; the numbering was not compared with the 2020 Cambridge edition.
- BBI and Bridson–Haefliger are cited by locator without their text (both recorded as uncertified); no statement of the roadmap rests on them alone.
