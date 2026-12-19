# Review of LengthSpacesAndPointedLimitsDictionary (pull request #6314 at 5a09f0f)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired in this pull request (the ultralimit of 1.7 is now the general carrier, on pseudometric factors and at arbitrary scales, and its headlines are stated in Lean), the four Kleiner–Leeb locators added since then are correct, and a full recomputation of the statements, Checks and routes found nothing false. There is one small correction and one format note, neither blocking. Four facts are left for the human reviewers, among them that the open roadmap ContinuousRankLatticesAndFiltrationsPartII still states the same ultralimit carrier at its head, and that the recognition of cones from dilations is the roadmap's own lemma.

## C01 — Two sentences written before 1.7 was widened to pseudometric spaces still say that the ultralimit along a principal ultrafilter is the space itself

In the first Check of 1.7 (line 538), "On a finite index set every ultrafilter is principal …, and the ultralimit is one of the spaces", and in the Conventions under "Limits along filters" (line 98), "along the principal ultrafilter at `i₀` the ultralimit of the `(X_i, p_i)` is `(X_(i₀), p_(i₀))`". Both are right for metric spaces, which the example of 3, 2 and 4 points and the Conventions' pointed spaces are. But 1.7 now takes pseudometric `X_i`, and its own bullet on principal ultrafilters (line 462) gives the correct general statement: the ultralimit is the metric quotient of `X_(i₀)`. For two points at distance `0` it is one point, not one of the spaces. Adding "for metric spaces; in general its metric quotient" to each sentence makes them agree with that bullet.

## N01 — The *Needs:* line of 1.7 does not list 2.1, which the last sentence of its bullet on rescaled ultralimits uses

"Where `s_i > 0` and `X_i` is a metric space, `(X_i, s_i·d)` is the rescaled space of 2.1" (line 499) identifies a space of 1.7 with the carrier of 2.1. The other sections list such uses with their extent (1.4: "for the first Check only, the example of 2.2"); "2.1, for the last sentence of the bullet on rescaled ultralimits only" would do the same here. It creates no cycle: 2.1 needs 1.1 and 1.6 only.

## Verified sound

Earlier findings (previous review, at 5119d04).

- R01 (two owners of the ultralimit): repaired as far as this pull request can. 1.7 now reads "pointed pseudometric spaces (Mathlib `PseudoMetricSpace`), metric spaces in particular" (line 385) and has the bullet "*Rescaled ultralimits.* For real numbers `s_i`, any of which may vanish, …" (line 493); Scope and ownership says "The ultralimit of 1.7 is the general carrier of ultralimits of pointed pseudometric spaces" (line 1391). The matching change, a citation of 1.7 from ContinuousRankLatticesAndFiltrationsPartII, lies in pull request #7002, which is later in the merge order and whose head still states the carrier in its 6.2; this roadmap cannot cite a later one, so nothing more can be changed here. Reported to the human reviewers.
- R02 (ultralimit headlines not in Lean): repaired. `BoundedFamily`, `exists_pseudoMetricSpace_boundedFamily`, `completeSpace_separationQuotient_boundedFamily`, `PointedGHConverges.exists_isometryEquiv_ultralimit`, `PartialFamily` and `exists_equiv_euclideanCone_ultralimit` are declared; the docstring paragraph is gone; the README writes `BoundedFamily 𝒰 X p` (line 391) in place of the undeclared name.
- C01 (no sources in the new sections): repaired. Kleiner–Leeb §2.4.2 p. 131, Lemma 2.4.2 p. 132, Lemma 2.4.3 p. 132 and §2.4.3 p. 133 are cited and were read (below); 3.2 says "This criterion is the roadmap's own; no source cited here states it".
- C02 (description of an earlier head): repaired; the description names ultralimits, the recognition from dilations and the single headline not stated in Lean.
- N01, N02: repaired (the *Needs:* line of 3.4 and "From Mathlib" list the names; "GromovHausdorffProkhorov §1.4" carries its sign in 1.2 and in the Dependencies of Layer 1).

| target | roadmap says | computed here / source side | agrees |
|---|---|---|---|
| 1.1 definition, API | restriction to `(R′, 3ε)`; `ρ²/R`; `(i−1)/2` | `R′−3ε+2ε+ε = R′`; height deficit `≤ ρ²/(2R)`; diameters `i` and `1`; gms-convergence lines 1199–1209 | yes |
| 1.2 forms (a)–(c) | distortion `ε`, `3ε`, `5ε`; `η = ε/2`; (b)⇒(a) with `2ε` | `ε+2ε`, `ε+2ε+2ε`; `d(x,p) < ε+(R−3ε)+ε`; GromovHausdorffProkhorov §1.4 on main has the same formula | yes |
| 1.3 `PointedGHConverges.exists_isometryEquiv` | `h_n` of distortion `6/n`; properness needed | `5/n + 1/n`; `(ℝ,0)` converges to `(ℝ,0)` and `(ℚ,0)`; Lean has `l.NeBot`, both `ProperSpace` | yes |
| 1.4 `pointedGHConverges_iff_closedBall` | moves `2δ`, `4δ`; only the limit is length | preimage at `D−3δ+2δ+δ = D`; 2.2 Check 4: closed unit balls `→ {0}`, limit ball `{0,1}`; dong-song-pmt lines 253–259 assume `X_i` length | yes |
| 1.5 `cappedPointedDist_triangle`, convergence, Checks | `ε₂(ε₁+ε₂) ≤ 1/2`; `min(1/2, a/2, 1/a)`; cap for `ℝ` | `1/ε₂ − 1/(ε₁+ε₂) = ε₁/(ε₂(ε₁+ε₂)) ≥ 2ε₁`; `a = 4`: `1/4`; `2/ε ≤ 2ε` forces `ε ≥ 1`; sun-zhang-collapsing lines 165–168 | yes |
| 1.6 pmGH | integral over the ball; `2`, not `1`; `d ≤ 4ε_n` | `(Leb + δ_n)(X_n) = 2`; `2ε+ε+ε`; gms-convergence lines 1232–1240 integrate over all `X_n` | yes |
| 1.7 pseudometric, completeness (`exists_pseudoMetricSpace_boundedFamily`, `completeSpace_separationQuotient_boundedFamily`) | `d(x^k_i, x_i) ≤ 2^(1−k)` on `n(i) ≥ k`; KL Lemma 2.4.2 | `Σ_{j≥k} 2^(−j) = 2^(1−k)`; principal `𝒰`, `ℚ`: `ℚ`, incomplete; not `CountableInterFilter` ⇔ sets of `𝒰` with empty intersection; KL97 lines 653–666 | yes |
| 1.7 comparison (i), (ii) (`PointedGHConverges.exists_isometryEquiv_ultralimit`) | `5ε/6`; image within `ε/2`; `d(x_i,p_i) ≤ d(y,q) + 3/m(i)` | `ε/6 + 2·ε/3`; `ε/3 + ε/6`; `2/m + 1/m`; principal `𝒰`, `ℚ → ℝ`: (ii) fails, as stated; KL97 lines 668–678 | yes |
| 1.7 Checks, limits of sets, rescaled ultralimits, principal ultrafilters (C01, N01) | `24` families, `3, 2, 4` classes; `S_𝒰 = (0,1]` or `[0,1]`; point if `s_i = 0` | `3·2·4`; `{x_i < 1/k}` in `𝒰` for all `k` forces `x_i ≤ 0`; `1/(i+1) → 0`; two points at distance `0`: quotient is one point | yes; C01 |
| 2.2 `IsTangentCone`, `isTangentCone_unique_of_tendsto`, Checks 3 and 4 | cones `{0}∪4^ℤ`, `{0}∪2·4^ℤ`; limit `{0,1}` | `½·4^ℤ = 2·4^ℤ`, `1 ∉ 2·4^ℤ`; `2^(−2^j)/t_j = 1+1/j`, next `≤ 2^(−2^j)(1+1/j)`; mohsen-tangent-groupoid lines 43–45, 137–141 | yes |
| 2.3 measured tangent cones | unit ball mass `1`; `Leb/ω_n`; closed ball twice the open | `(ω_n tⁿ)⁻¹·ω_n tⁿ`; `2^(1−n)` against `2^(−n)`; sun-zhang-collapsing lines 205–215 normalise by the unit ball | yes |
| 2.5 and its Check | two ultralimits by parity; KL asymptotic cone | even `n`: `{0}∪4^ℤ`; odd: `{0}∪½·4^ℤ`; `𝒰 ∋` evens is finer than the even-tail filter; KL97 lines 711–717: `ω-lim λ_n = ∞`, metric `λ_n⁻¹ d` | yes |
| 3.1 `exists_metricSpace_euclideanCone`, `exists_equiv_euclideanCone_angleSphere` | `1.683`; `1.819`; all `n` | `2 sin 1 = 1.6829`; `√(2−2cos 4) = 1.8186`; `n = 0`: both a point; ketterer-cones lines 2318–2323 truncate at `π` | yes |
| 3.2 `exists_crossSection_iff`, `properSpace_euclideanCone_iff`, Checks | `t = sin(α+β)/(sin α+sin β)`; sup norm `1/2, 1/2, −1`; `2x − p` | `t = cos((α+β)/2)/cos((α−β)/2)`, on the chord; `(1+1−1)/2`, `(1+1−4)/2`; `(4+1−4)/2 = 1/2 ≠ 1`; `{y,a}`: `δ_2` gives `0` or `1`, not `2` | yes |
| 3.4 cone measures | `m_Z(Z)R^N/N`; `c^(−N)μ`; `π` against `2π/3` | `∫₀^R r^(N−1) dr`; `μ(δ_(1/c)A) = c^(−N)μ(A)`; `2π/2`, `2π/3`; ketterer-cones line 81 has `r^N dr` | yes |
| 3.6 `exists_equiv_euclideanCone_ultralimit` | `C_𝒰 = C(Z_𝒰)`; collapse to the half-line; `5/i → 0`, `2i/i = 2` | `√(r²+s²−2rs cos(1/i)) → |r−s|`; `Z_i = ∅` a.e.: both sides a point; Lean `hZ` gives `min(π, d)` where both families are defined | yes |
| 4.1 piecewise Riemannian metrics | `3,4,5`: right angle; `1,1,3`: Gram determinant `1 − 49/4` | `(9+16−25)/2 = 0`; `⟨·,·⟩ = (1+1−9)/2 = −7/2`, `1·1 − 49/4 < 0`; bgm-degrees line 1181 names the term only | yes |
| 4.2 length pseudometric | corners at `2`; ray incomplete; distance `0` | `1+1`; the edge `[v_(m+1), v_(m+2)]` of length `2^(−m−1)` is crossed; `2/n → 0` | yes |
| 4.3 finite complexes (not in Lean) | constants `L`, `1/L` | edge with lengths `1` and `L`; the docstring names the missing carriers; pins have no metric on a realization | yes |
| 5.2 sub-Riemannian structures | Grushin norm of `∂_y` is `1/|x|` | `∂_y = (1/x)·X₂`, least control `1/|x|`; abb-subriemannian lines 2739–2742, 2791; mohsen-tangent-groupoid lines 1230–1241 | yes |
| 5.3 `SubRiemannianStructure.ccEDist_pos`, Checks | `2√(π|c|)`; `≥ 2`; `2δ` on the two origins | radius `√(|c|/π)`, circumference `2π√(|c|/π)`; out to `x > 0` and back from `x = −1`; abb-subriemannian line 3286; mohsen-tangent-groupoid line 1252 | yes |
| 5.4 `SubRiemannianStructure.rashevskii_chow` | finite, manifold topology; `2a + √δ`; `|z| ≤ L²/2` | `δ·e^(1/a²) = √δ`; `|z′| ≤ L·speed/2`; abb-subriemannian lines 3136–3142; elaborated type has `T2Space`, `ConnectedSpace`, both `FiniteDimensional`, `I.Boundaryless` | yes |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GromovHausdorffProkhorov §1.4 | yes, main | yes: a correspondence of distortion `≤ 2η` gives the coupling `inf d(x,x′)+η+d(y′,y)`, at most `η` on `C` | 1.2 proves the formula for relations in any universe |
| 2.2 | HopfRinow Layer 0 | yes, main (under Completed/) | yes: the reconciled Riemannian distance, restriction to open submanifolds | fifth Check only |
| 5.3 | HopfRinow Layer 0 | yes, main (under Completed/) | yes: the piecewise `C¹` infimum equals `Manifold.riemannianEDist` | first Check only |

Named outside *Needs:* lines and found on main under the stated subject: GromovHausdorffProkhorov §§3.7 and 6.3, OptimalTransport §§3.9, 14.5, 15.6 and Layer 14, TopologicalDataAnalysis §5.4, GeometricTopology §11.1, DifferentialGeometry Layer 4, Completed/HopfRinow Layer 4, CATZeroSpaces.

- Source locators read against the text this round: 27, in KL97 (4, all new), gms-convergence, sun-zhang-collapsing, dong-song-pmt, mohsen-tangent-groupoid, bps-noncollapsed, dss-ricci-pinched, szekelyhidi-kerd, ketterer-cones, bgm-degrees and abb-subriemannian; each supports its statement, apart from the error in GMS below, which the README works around.
- Library declarations opened at the pins: 32 Mathlib names in 26 files and 32 Tau Ceti names in 16 files of the supplier contracts; every name is in the file the contract gives. Searched by object: neither pin has an ultralimit of metric spaces, pointed Gromov–Hausdorff convergence, a cone over a metric space, a Carnot–Carathéodory distance or the bracket-generating condition (Mathlib's asymptotic cone is of a set in an affine space; Tau Ceti's `IsHorizontalMap` asks for differentiable maps into a distribution, not for controls).
- `Suggested.lean` elaborates with `sorry` as the only warning: 15 sorried theorems, no sorried data, no `set_option`. The elaborated types of the six new declarations and of the Layer 5 theorems carry every hypothesis the README states.
- One-tactic probe (`rfl`, `trivial`, `infer_instance`, closing `simp` with and without the definitions unfolded, `aesop`) on all 15 theorems: none closes.
- The automatic checks pass on this head; nothing outside the folder changes; the dependency check prints `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`. The section check is not available in this checkout and was not run.
- Roadmaps that cite this one (CATZeroSpacesPartII, PolyhedralAndCubicalComplexesDictionary, HyperkahlerAndQuaternionKahlerGeometryDictionary, GeometricConvergenceOfHyperbolicManifolds, ContinuousRankLatticesAndFiltrationsPartII, CoarseGeometryOfGroupsDictionary on main): the ids they cite (1.1, 1.3, 2.1, 2.4, 3.1, 3.5, 4.1, 4.2) exist at this head with their subjects.
- The pull request's title and description were read against the head: no sentence is contradicted and no change of the kinds listed is left out.

Downstream use: an ultralimit of rescalings equals a proper tangent or asymptotic cone (2.5), 4 clauses: rescalings → 2.1 `Rescaled`; ultralimit carrier → 1.7 `BoundedFamily` with `SeparationQuotient`; countably incomplete ultrafilter finer than `atTop` → Mathlib `Ultrafilter`, `CountableInterFilter`; isometry onto the proper limit → 1.7 (ii). Written out and elaborated against the declarations of the file, it is closed by `h.exists_isometryEquiv_ultralimit 𝒰 hl h𝒰 hd`, with no further hypothesis.

Downstream use: BPS, Theorem 1.4 (ii) (every tangent cone at `x` is `k`-symmetric), 5 clauses: tangent cone → 2.2 `IsTangentCone`; `ℝ^k` factor with the `ℓ²` product → 3.3, Mathlib `WithLp 2`; `C(Z)` as a metric space → 3.1 `EuclideanCone`, `coneDist`, `exists_metricSpace_euclideanCone`; pointed isometry → Mathlib `IsometryEquiv`; cross-section → 3.2. The predicate elaborates against the file with the cone's metric given as a structure whose distance is `coneDist`.

Downstream use: Mohsen, Theorem A (tangent cones of `(M, d_CC)` along `x_n → x`), 5 clauses: Hörmander's condition → 5.1 `IsBracketGenerating`, 5.2; `d_CC` → 5.3 `ccEDist`; metric space → 5.4 with 5.3; rescalings → 2.1; convergence along moving base points → 1.1, 2.2.

Overlap check: read CATZeroSpacesPartII, ContinuousRankLatticesAndFiltrationsPartII, PolyhedralAndCubicalComplexesDictionary, QuasiIsometries, HyperkahlerAndQuaternionKahlerGeometryDictionary, GromovHausdorffProkhorov, ContinuumRandomTrees, OptimalTransport (scope sections, and all open roadmaps and main searched by object for ultralimits, asymptotic cones, pointed convergence, Euclidean cones, piecewise Riemannian metrics and Carnot–Carathéodory distances); one object shared: the ultralimit of pointed pseudometric spaces with its completeness, stated here (1.7) and in 6.2 of ContinuousRankLatticesAndFiltrationsPartII, owner this roadmap as the earlier in the merge order. QuasiIsometries and GromovHyperbolicGroups exclude asymptotic cones; CATZeroSpacesPartII takes 2.1 and 3.1 from here and owns the `κ`-cones for `κ ≠ 0`; the ultralimits of RealisationOfMatrixRankFunctionals are of rank functionals.

Source independence: 12 passages compared with 7 sources (GMS, Dong–Song, Sun–Zhang, Mohsen, Kleiner–Leeb, ABB, BPS), none shared beyond forced terms and formulas; largest share abb-subriemannian, 21 of 64 locators in the layers, all in Layer 5; contents compared with abb-subriemannian Chapter 3: independent (5.1, 5.2 and half of 5.3 draw on §3.1, the distance and 5.4 on §3.2, §§3.3–3.6 are not taken; the order 5.1 → 5.4 is forced by the *Needs:* lines of 5.2, 5.3 and 5.4).

Research link: the vocabulary in which BPS (2026) Theorem 1.4, Sun–Zhang (2024) Theorem 1.2, Dong–Song (2025) Theorem 1.3, Mohsen (2024) Theorem A and Berdnikov–Guth–Manin (2024) Theorem B are stated, and the ultralimits of Kleiner–Leeb (1997) §2.4; rests on the README's Downstream consumers and on those texts, read at the locators above.

Scope: mainstream mathematics — metric geometry; headline sources Gigli–Mondino–Savaré (Proc. London Math. Soc. 111, 2015), Sun–Zhang (Acta Math. 232, 2024), Ketterer (J. Math. Pures Appl., 2015), Agrachev–Barilari–Boscain (Cambridge University Press, 2020), Kleiner–Leeb (Publ. Math. IHÉS 86, 1997, read from Numdam); the others as verified in the previous review; no cited manuscript is the pull request author's.

## Not verifiable

- bbi-metric-geometry (Definition 8.1.1, Chapter 3, Theorem 3.6.17): uncertified, text not available; used only through GMS Definition 3.24, BPS §3.2 and Ketterer Remark 5.2, which cite it as stated.
- bridson-haefliger (Theorem I.7.50): uncertified, text not available; named only in the list of what is not treated.
- The section check: not available in this checkout.
- The semantic library search returned nothing (it timed out for every declaration), and the search by constants covered 20 of the 34 declarations; the pins were searched by object instead (above).

Automatic checks set aside as false positives: none failed. Two tool leads were checked and dropped: that four Layer 5 declarations lost section binders (their elaborated types carry the three fibre instances), and that six backticked names occur in no library (they are this roadmap's own declarations in namespaces).

## Source issues

- **Error** in gms-convergence at Proposition 3.28, item B4: the source says the integral of `φ ∘ f_n` against `m_n` is taken over all of `X_n`, though `f_n` is constrained only on the ball; it should be the integral over `B_{R_n}(x̄_n)`, as `X_n = [0,1] ∪ {n}`, `m_n = Leb + δ_n` shows; affects a stated result.

## For the human reviewers

- At its head 17e47b7, pull request #7002 (ContinuousRankLatticesAndFiltrationsPartII, later in the merge order) still states the ultralimit carrier and its completeness in its own 6.2; replacing that by a citation of 1.7 here is a change to that pull request.
- The recognition of cones from dilations (README 3.2, a headline of the Summary, `exists_crossSection_iff` in `Suggested.lean`) is stated by no cited source; the README says so at line 815. Its proof in the README was checked and is complete.
- ABB is cited in the numbering of the authors' draft of 6 February 2019 (README, References), the text that was read; the numbering was not compared with the Cambridge edition.
- BBI and Bridson–Haefliger are cited by locator without their text (both recorded as uncertified); no statement of the roadmap rests on them alone.
