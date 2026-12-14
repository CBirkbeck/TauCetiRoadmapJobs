# Review of LengthSpacesAndPointedLimitsDictionary (pull request #6314 at 4f6603d)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review (5.2's definition of a sub-Riemannian manifold now carries Hausdorff, boundaryless, finite dimension and finite rank), and a full second pass over every statement, Check and route found nothing false or unsupported. There is one small correction (the connectedness Check of 3.2 varies two hypotheses at once) and one format note, neither blocking. One question about the edition of a source is left for the human reviewers.

## C01 — The Check "connectedness is needed" in 3.2 drops a different hypothesis, the one that already forces connectedness

The compatibility bullet of 3.2 (line 550) assumes `Z` connected and that its distance is its Riemannian distance. For a metric space the second hypothesis implies the first: Mathlib's `IsRiemannianManifold` says `edist x y = riemannianEDist I x y`, the distance of a `MetricSpace` is finite, and `Manifold.riemannianEDist` is an infimum over `C¹` paths, so it is `∞` between points that no path joins. The Check's example (line 570, two unit circles "with the Riemannian distance on each and distance `π` between them") is therefore not a space whose distance is its Riemannian distance, and it shows what happens when that hypothesis is dropped, not what connectedness adds to it. The computed values of the Check (cone distance `2`, Riemannian distance `∞` in the smooth cone) are correct.

The smallest change is in the first sentence of the Check: say that the hypothesis that the distance of `Z` is its Riemannian distance cannot be weakened to holding on each component. The word "connected" in the bullet, and in the Riemannian Check of 2.2 (line 420), can stay as a reminder or be marked as a consequence.

## N01 — The *Needs:* line of 3.4 omits the polar-decomposition declarations its first Check uses

The first Check of 3.4 uses `MeasureTheory.Measure.toSphere`, `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd` and `homeomorphUnitSphereProd`, and the layer's Dependencies paragraph says 3.4 uses Mathlib's polar decomposition, but the *Needs:* line (line 601) lists none of them. Add them there "for the first Check only", as the other sections do.

## Earlier findings

- R01 (5.2 admitted non-Hausdorff manifolds): repaired. 5.2 now reads "a sub-Riemannian manifold when moreover `M` is connected, Hausdorff, boundaryless and of finite dimension and `U` is of finite rank (ABB, Definition 3.2 and the paragraph after it)". With it, the three sentences the finding named ("which makes a sub-Riemannian manifold a metric space"; "on a sub-Riemannian manifold (5.4), where they are metrics"; "that is, a sub-Riemannian manifold (5.2)") hold as written, and the line with two origins is excluded. The locator was corrected as asked, and the description's summary now says "connected, Hausdorff, boundaryless finite-dimensional manifold".
- C01 (description claimed the theory is carried over): repaired. It now reads "At the level of convergence, the roadmap is the pointed, noncompact counterpart of GromovHausdorffProkhorov and of `GromovHausdorff.GHSpace`."
- C02 (Dependencies paragraph named no roadmap): repaired. It lists GromovHausdorffProkhorov 1.4 and Completed/HopfRinow Layers 0 and 4 as used, and the roadmaps cited for comparison or scope.
- N01 (ambiguous reference in the *Needs:* of 5.3): repaired. It reads "2.1, for the third API bullet only".

## Verified sound

| target | roadmap says | computed here / source side | agrees |
|---|---|---|---|
| 1.1 definition and API | `(R, ε)` restricts to `(R′, 3ε)`; GMS Def. 3.24 without measure clause | `d(x,p) ≤ (R′−3ε)+2ε+ε = R′`; gms-convergence lines 1197–1209: three clauses match, adapted from BBI 8.1.1 | yes |
| 1.1 Checks | compact case: correspondence of distortion `5ε`; diameter bound needed | `ε+2·2ε = 5ε`; `[0,1]∪{i}` vs `[0,1]`: diameters `i`, `1`, distance ≥ `(i−1)/2` | yes |
| 1.2 equivalences | (a)⇒(c) distortion `ε, 3ε, 5ε`; (c)⇒(b) with `η = ε/2`; (b)⇒(a) | `ε+2ε`, `ε+4ε`; `5ε/6 < ε`; `d(x,p) < (R−3ε)+2ε ≤ R`, image within `2ε` | yes |
| 1.3 `PointedGHConverges.exists_isometryEquiv` | `h_n` distortion `≤ 6/n`; ultrafilter limits; onto by compact balls | `5/n + 1/n`; Tau Ceti lemma takes compact target, `l.NeBot`, returns `U ≤ l`; `(ℝ,0)`/`(ℚ,0)` needs properness | yes |
| 1.4 `pointedGHConverges_iff_closedBall` | only the limit is a length space; moves of `2δ`, `4δ` | curve length `< D+2δ` leaves `< 2δ` past radius `D`; `d(x,p) ≤ D−3δ+2δ+δ = D`; dong-song-pmt lines 253–259 assume length `X_i` | yes |
| 1.5 `cappedPointedDist_triangle` | radii fit when `ε₂(ε₁+ε₂) ≤ 1/2`; admissibility upward closed | `1/(ε₁+ε₂)+2ε₁ ≤ 1/ε₂ ⇔ 2ε₂(ε₁+ε₂) ≤ 1`; same coupling serves `ε′ > ε` since `1/ε′ < 1/ε` | yes |
| 1.5 `pointedGHConverges_iff_tendsto_cappedPointedDist`, Checks | `({0,a},0)` to a point: `min(1/2, a/2, 1/a)`; point to `(ℝ,0)`: `1/2` | couplings `s ≤ ε`, `t < ε`, `s+t ≥ a` give `ε > a/2`; else `ε ≥ 1/a`; `a=4`: `1/4`; `2/ε ≤ 2ε` impossible | yes |
| 1.5 definition vs Sun–Zhang Def. 2.1 | metric on disjoint union, proper length spaces there | sun-zhang-collapsing lines 163–168: `min{ε₀, 1/2}`, `d(p₁,p₂) ≤ ε`, `1/ε`-balls in `ε`-neighbourhoods | yes |
| 1.6 definition and one-sequence form | integral over the ball; whole carrier matters; no properness | gms lines 457–459, 297–305, 1210–1225 match; `[0,1]∪{n}`, `Leb+δ_n`: whole-space integral of 1 is 2, ball integral 1 | yes; source error below |
| 2.1 rescaling | `(R, ε)` for `d` is `(cR, cε)` for `c·d` | both conditions scale by `c`; `{0,1}` by 2 is `{0,2}`; Lean instance has real body | yes |
| 2.2 `isTangentCone_unique_of_tendsto`, Checks 3–4 | unique cone from convergence as `c → ∞`; `4^ℤ` vs `2·4^ℤ`; `{0,1}` | subsequence plus 1.3; `1 ≠ 2·4^j`; `2^(−2^j)/t_j = 1+1/j`, next point `≥ 2^(2^(j−1))`, smaller `≤ 2^(1−2^j)` | yes |
| 2.3 measured tangent cones | unit ball mass 1; `θ·m_Y` under `t^(−N)`; `(ℝⁿ, Leb/ω_n)` | factor `m(B̄(x,t_n))/t_n^N → θ`; `Leb(B̄) = ω_n tⁿ`; `[0,∞)`: mass `t/t = 1`; sun-zhang lines 205–209 | yes |
| 2.4 asymptotic cones | base point irrelevant; rescaling invariance | `d(p,p′)/t_n → 0`; sun-zhang lines 196–201; `{0}∪4^k` along `4^k`, `2·4^k` gives both cones | yes |
| 3.1 `exists_metricSpace_euclideanCone`, Checks | truncated formula is a metric; chordal `1.683`; untruncated `1.819` | planar comparison, `θ₁₂+θ₂₃ ≥ π` gives `r₁+r₃`; `2 sin 1 = 1.6829`; `2|sin 2| = 1.8186`; ketterer-cones lines 2318–2323 | yes |
| 3.1 `exists_equiv_euclideanCone_angleSphere` | `[r,u] ↦ r·u` bijective isometry, all `n` | `‖ru−sv‖² = r²+s²−2rs⟨u,v⟩`; `n = 0`: sphere empty, both sides one point | yes |
| 3.2 `properSpace_euclideanCone_iff`, length criterion | proper iff `Z` compact; two rays at angle 1 | `Z = ∅`: both hold; `2 sin(1/2) = 0.9589 < 2`; ketterer lines 2333–2335 cite BBI 3.6.17 | yes; C01 on the second Check |
| 3.3 `k`-symmetric | isometric to `ℝ^k × C(Z)`, `ℓ²` product | bps-noncollapsed lines 161–162, 3739–3740; sup metric gives 1, not `√2`, at `(1,1)` | yes |
| 3.4 cone measures | ball mass `m_Z(Z)R^N/N`; push-forward `c^(−N)μ`; circle `π` vs `2π/3` | `∫₀^R r^(N−1) = R^N/N`; `2π/2`, `2π/3`; ketterer line 81 has `r^N dr`; `toSphere` of `{1}` in `ℝ` is 1 | yes; N01 |
| 3.5 flat cones | `C_β`: `2ε sin(πβ/2)`; six points for `β > 1`; `ℝⁿ/Γ` | spacing `2πβ/6 > π/3` gives chords `> ε`; `Γ ≠ 1` free: no `v` with all `gv = −u`, diameter `< π` | yes |
| 4.2 length pseudometric | ray of edges `2^(−n)` incomplete; two-edge paths give 0 | `Σ_{k=m+1}^{n−1} 2^(−k) ≥ 2^(−m−1)`; `2/n → 0`; `IsLengthSpace` takes `PseudoEMetricSpace` | yes |
| 4.3 finite complexes (headline, not in Lean) | compact geodesic components; `d_g′ ≤ C·d_g`; constants `L`, `1/L` | edge with lengths 1, `L`; bgm-degrees lines 1179–1181 and 76–78; docstring's reason holds at the pins | yes |
| 5.1 brackets | Heisenberg `[X₁,X₂] = ∂_z`; `ψ` example step `m+1` | `1/2 + 1/2`; right-nested brackets are `0` or `±ψ^(j)∂_y`; abb-subriemannian lines 2683–2693 | yes |
| 5.2 sub-Riemannian structures | manifold connected, Hausdorff, boundaryless; Grushin norm `1/|x|` | abb lines 2696–2731, 2780–2794; `∂_y = u₂·x∂_y`, `u₂ = 1/x`; two-origin line now excluded | yes |
| 5.3 `SubRiemannianStructure.ccEDist_pos`, Checks | positive on Hausdorff `M`; circle lift `2√(π|c|)`; control `2/t` | Lean has `T2Space`, finite `E`, `F`; abb lines 3286–3332, 2761–2772; circumference of area `|c|` | yes |
| 5.4 `SubRiemannianStructure.rashevskii_chow` | finite; `d_CC`-balls a neighbourhood basis | abb lines 3136–3153, 3188–3192, 3283–3287; Lean: T2, connected, boundaryless, finite `E`, `F`; `dim 0`: one point, holds | yes |
| 5.4 Check, `e^(−1/x²)` | length `2a+√δ` with `1/a² = ½ln(1/δ)` | `φ(a) = √δ`, cost `δ/φ(a) = √δ`; `a → 0` as `δ → 0` | yes |

- Source locators checked against the text: 41, in gms-convergence, sun-zhang-collapsing, dong-song-pmt, ketterer-cones, bps-noncollapsed, bgm-degrees and abb-subriemannian; every one supports the statement it is attached to, apart from the error in GMS recorded below, which the README already works around.
- Library declarations opened at the pins: all 47 names of the supplier contracts exist in the files named (Tau Ceti `IsMetricCoupling`, `IsLengthSpace`, `exists_isometric_ultrafilter_limit` and Mathlib `IsRiemannianManifold` read in full); `TauCeti.Manifold.Cone.radiusDomain` is in `TauCeti/Geometry/Manifold/Cone.lean`.
- Neither pinned library has pointed Gromov–Hausdorff convergence, rescaled spaces, a Euclidean cone over a metric space, or sub-Riemannian structures; no declaration of `Suggested.lean` restates one.
- `Suggested.lean` elaborates with `sorry` as the only warning: 27 declarations, 10 sorried theorems, no sorried data, no `set_option`. `#check @` of the Layer 5 declarations and of the two theorems with section-sensitive binders shows every hypothesis of the README statement.
- One-tactic probe (`rfl`, `trivial`, `infer_instance`, closing `simp`, terminal `aesop`) on all 10 theorems: none closes.
- The repository's roadmap checks pass on this head, the change touches nothing outside the folder, and the dependency check prints `depcheck: 25 roadmaps, 109 edges, 0 problem(s)`.
- Cross-roadmap citations resolved on main: 11 (table below).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GromovHausdorffProkhorov 1.4 | yes, main | yes: coupling formula, bound `η` on `C`, carriers in `Type` | 1.2 proves the four inequalities again in any universe |
| 2.1 | GromovHausdorffProkhorov 3.7 | yes, main | yes: scaling of compact classes | contrast only |
| 2.2 Checks | Completed/HopfRinow Layer 0 | yes, main | yes: restriction to open submanifolds | Check only |
| 5.3 | HopfRinow Layer 0 | yes, main (under Completed) | yes: piecewise `C¹` infimum equals `Manifold.riemannianEDist` | needs line of 5.3, used by its first Check only |
| Scope | Completed/HopfRinow Layer 4 | yes, main | yes: `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace` | declarations at the pin |
| Scope | TopologicalDataAnalysis 5.4 | yes, main | yes: correspondences and `ghDist` | declarations at the pin |
| 1.6; Scope | OptimalTransport 3.9 | yes, main | yes: `TauCeti.MetricMeasureSpace` | finite on bounded sets |
| 1.6 Checks; Scope | OptimalTransport §15.6, 14.5, Layer 14 | yes, main | yes | compared or excluded |
| Scope | GromovHausdorffProkhorov 6.3 | yes, main | yes | compared |
| Scope | GeometricTopology §11.1 | yes, main | yes: realizations | description only |
| 5.1 Checks; Scope | DifferentialGeometry Layer 4; CATZeroSpaces | yes, main | yes: distributions; ownership boundary | Checks and scope only |

Downstream use: BPS, Theorem 1.4 (ii) hypothesis "all tangent cones at `x` are `k`-symmetric", 4 clauses: tangent cone at `x` → 2.2 `IsTangentCone`; `ℝ^k` factor with `ℓ²` product → 3.3, Mathlib `WithLp 2`, `EuclideanSpace`; cone `C(Z)` as a metric space → 3.1 `EuclideanCone`, `coneDist`, `exists_metricSpace_euclideanCone`; pointed isometry → Mathlib `IsometryEquiv`. A scratch predicate written from these declarations alone elaborates.

Downstream use: Mohsen, Theorem A (tangent cones of `(M, d_CC)` along `x_n → x`), 5 clauses: free structure with Hörmander's condition → 5.1, 5.2; `d_CC` → 5.3 `ccEDist`; metric space structure → 5.4 with 5.3; rescalings `t⁻¹d_CC` → 2.1; convergence along moving base points → 1.1, 2.2. A scratch definition of a tangent cone for a metric whose `edist` is `ccEDist` elaborates. The limit `G/H` is the consumer's and is excluded by Scope.

Downstream use: Sun–Zhang, Theorem 1.2 (unique asymptotic cone, a flat metric cone), 3 clauses: asymptotic cone and uniqueness → 2.4 with 1.3; flat metric cone → 3.5 with 3.1; the instanton → the consumer's own.

Overlap check: read GromovHausdorffProkhorov, ContinuumRandomTrees, Completed/HopfRinow, MapProjections, QuasiregularMaps, and by object CATZeroSpaces, RiemannianGeometry, RicciFlow, YoungIntegrationAndRoughPaths; nothing shared. GromovHausdorffProkhorov and ContinuumRandomTrees exclude the pointed noncompact case in their scope, and no roadmap on main or open states a cone over a metric space, a Carnot–Carathéodory distance or a piecewise Riemannian complex.

Source independence: 17 passages compared with 7 sources, none shared beyond forced terms; largest share abb-subriemannian, 20 of 76 citation groups, all in Layer 5; contents compared with abb-subriemannian Chapter 3: independent (5.1 → 5.2 → 5.3 → 5.4 is forced by the *Needs:* lines; the layer takes Definitions 3.1–3.4, 3.8, 3.30 and §3.2.1 and leaves §§3.1.2, 3.1.4, 3.3 onward).

Research link: the vocabulary in which BPS (2026) Theorem 1.4, Sun–Zhang (2024) Theorem 1.2, Dong–Song (2025) Theorem 1.3, Mohsen (2024) Theorem A and Berdnikov–Guth–Manin (2024) Theorem B are stated; rests on the README's Downstream consumers and on those texts, read at the locators above.

## Not verifiable

- bbi-metric-geometry (Definition 8.1.1, Chapter 3, Theorem 3.6.17): uncertified, text not available; the README uses it only through GMS Definition 3.24, BPS §3.2 and Ketterer Remark 5.2, which were read and cite it as stated.
- bridson-haefliger (Theorem I.7.50): uncertified; named only in the Scope's exclusions.

Automatic checks set aside as false positives: none failed. Two tool leads were checked and dropped: the report that four Layer 5 declarations lost section binders (the elaborated types carry the fibre instances), and the report that five backticked names occur in no library (they are this roadmap's own declarations in `Suggested.lean`).

## Source issues

- **Error** in gms-convergence at Proposition 3.28, item B4: the source says the integral of `φ ∘ f_n` against `m_n` is taken over all of `X_n`, though `f_n` is arbitrary off the ball; it should be the integral over `B_{R_n}(x̄_n)`, as `X_n = [0,1] ∪ {n}`, `m_n = Leb + δ_n` shows; affects a stated result.

## For the human reviewers

- ABB is cited in the numbering of the authors' draft of 6 February 2019 (README, References), the text that was read; the numbering was not compared with the 2020 Cambridge edition.
- BBI and Bridson–Haefliger are cited by locator without their text (both recorded as uncertified); no statement of the roadmap rests on them alone.
