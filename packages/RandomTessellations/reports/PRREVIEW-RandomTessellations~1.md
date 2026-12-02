# Review of RandomTessellations (pull request #3452 at f1bee54)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every formula, Check and Lean statement was recomputed in its degenerate cases (`d = 0, 1, 2, 3`, `γ ≤ 0`, `k > d`, empty sets) and none failed; the locators into Last–Penrose, Baccelli–Błaszczyszyn–Karray and Calka's chapter in the Coupier volume were read and agree. There are two small corrections, two format notes and one question, none blocking. Schneider–Weil, which carries more than half of the locators, Chiu et al. and Calka's chapter in Kendall–Molchanov could not be read legally, so their locators and wording are unverified; that and three other points are left to the human reviewers.

## C01 — IntegralGeometryOfConvexBodies is on main, but the README, the Lean docstring and the description still call it an open roadmap

A reader is told that a supplier is unmerged, and that this roadmap must wait for it, when it is not. `TauCetiRoadmap/IntegralGeometryOfConvexBodies/README.md` is on main and has every section cited here (Conventions, §§1.1, 1.2, 1.4, 4.1–4.3, 5.1, 5.4), and the local copies agree with the definitions in its `Suggested.lean`. The supplier-contract heading "From IntegralGeometryOfConvexBodies (open roadmap)" (README line 831), "the sibling roadmap IntegralGeometryOfConvexBodies" in the overview (line 27), "the open roadmap IntegralGeometryOfConvexBodies" in the module docstring (`Suggested.lean` line 50), and "Suppliers, open PRs: IntegralGeometryOfConvexBodies (#3227)" in the description are out of date.

Link it as the other suppliers on main are linked, drop "open" in the docstring, and move its bullet in the description under "Suppliers, on main"; RandomClosedSetsAndBooleanModels is then the only open supplier.

## C02 — The 6.3 target titled "Intensities of all faces" states `d_k^(k)`, which by the README's own notation is not a face intensity

In 5.2 (line 558) `d_j^(k)` is introduced as the specific intrinsic volumes of the faces, the mean `j`-th intrinsic volume of the `k`-faces per unit volume; the face intensity is `γ^(k)` throughout. The 6.3 bullet (line 728) is titled "Intensities of all faces" and then gives `d_k^(k)`, and the module docstring repeats "the intensities of all faces of the Poisson–Voronoi tessellation" (`Suggested.lean` line 22). An implementer reading the title would look for `γ^(k)` of the Poisson–Voronoi tessellation in every dimension, which this target does not give.

Retitle the bullet, for instance "Specific `k`-volumes of the `k`-faces", and change the docstring phrase to match.

## N01 — One formula in the *Needs:* line of 5.2 stands outside a code span

Line 563 has `m_d = 2κ_{d-1}/(d κ_d)` in running text with TeX-style subscripts; put it in a code span like the formulas around it.

## N02 — The Euler and spatial relations of 3.1–3.2 are stated without the finiteness the Lean statements assume

`incidenceNumber_euler`, `euler_faceIntensity`, `incidenceNumber_of_isNormal` and `spatial_relations` assume finite face intensities, and the first and last also finite incidence numbers, since the alternating sums are taken in `ℝ`; the README bullets say neither. One clause in 3.1 ("for finite intensities and incidence numbers") would make the two agree, as 2.2 already does for window independence.

## Questions for the author

- The locators into Calka's chapter of the Coupier volume are §1.3.4.1, (1.14) and §1.3.4.3, pp. 17–19. In the open version on HAL (hal-02377523) the same passages are §2.4.1, equation (14) and §2.4.3, on its pp. 17–18. Were the locators taken from the published volume? I could not read it; if they come from the HAL text, cite its numbering or add a note on the two numberings.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 tessellations, faces, `IsNormal`, polytope lemma | unit squares; `d = 0`; a cell as its own `d`-face | squares: vertex in 4 cells ≠ `d-k+1 = 3`; `d = 0`: one cell `{0}`, hull of one point; zero functional exposes `K` | sound; source (Schneider–Weil) not readable | none |
| 1.2 `isTessellation_voronoiTess` | `A = ℤ`; `A = ℤ × {0}`; `d = 0`; `A = ∅` | cells `[n-1/2, n+1/2]`; strips unbounded, hull a line; `d = 0` forces `A = {0}`; hull of `∅` is not `univ` | sound | none |
| 2.1 random and stationary tessellations | `ℤ² + U`; unshifted `ℤ²`; `k > d` | shifted: law invariant, cell intensity 1; unshifted: translate by `(1/2, 0)` differs; `k > d`: face measure 0 | sound | none |
| 2.2 window independence, re-centring, mean volume | `ℤ² + U` with corner and centroid centres; unshifted `ℤ²`; `B = ∅`; `γ^(d) = 0` | intensities 1, 2, 1; typical cells `[0,1]²` and `[-1/2,1/2]²`; corners in `[0,1/2)²`: 1 vs 1/4; mean volume 1 | sound; `γ^(d) = 0` excluded by positivity under a probability `P` | none |
| 2.3 volume bias, stochastic order, `zeroCellLaw` | areas 2, 1/2 with weights 0.3, 0.7; `f = 1`; `x = ∞`; unshifted `ℤ²` | `E V = 0.95`, `γ = 1.05263`, `P(V₀ = 2) = 0.63158`, `E V₀⁻¹ = 1.05263`, `E V₀ = 1.44737 ≥ 0.95`; unshifted: mass 0 | sound | none |
| 2.4 inversion formula | `d = 1` Poisson `γ = 1.7`, `f = 1{no atom in [0, 0.4]}`; `d = 0`; `γ = 0`; mixture; `2N'` | left `e^{-0.68} = 0.50662`; right `0.12833 + 0.37829 = 0.50662`; `d = 0`: both `p·f(δ₀)`; mixture `0.7 = 1.4·0.5`; `2N'`: 2 ≠ 1 | sound; agrees with Last–Penrose (9.14), (9.17) and Baccelli et al. (6.2.4) | none |
| 3.1 symmetry, Euler relations, normal case | squares; hexagons; `d = 0` | squares `1-2+1 = 0`, `1-4+4 = 1`; hexagons `2γ₁ = 3γ₀ = 6`, `6-6 = 0`, `1-3+3 = 1`; `d = 0` sum is 1, excluded by `d ≥ 1` | sound | N02 |
| 3.2 planar and spatial relations | squares, hexagons, cubes | `n_02 = 4, 3`; `n_20 = 4, 6`; `1/4+1/4 = 1/3+1/6 = 1/2`; cubes `3+1 = 1+3`, `8-12+6 = 2`, `n_01 = 6 ≠ 4`; planar `n_02` finite from `γ₀n_01 = 2γ₁` | sound | none |
| 4.1 flat mean content, general position | `k = 0`, `k = d`, `k > d`; planes in `ℝ³`; one direction; `γ ≤ 0` | `k = 0`: `γλ(B)`; `k = d`: Poisson(γ) copies of `ℝ^d`, `γλ(B)`; `k > d`: 0 ≠ `γλ(B)`; `2k = 4 > 3` meet; atom gives translates | sound | none |
| 4.2 hits of a segment, avoidance | `u = 0`; `K = ∅`; ball `r = 0.3`, `γ = 1.7`; `d = 1`; `φ = δ_{2e₁}`; `d = 0` | `2h_Π(u) = γ∫|⟪u,v⟫|dφ`; isotropic `2L/π = 1.08225`; `e^{-1.02} = 0.36059`; `e^{-2.6} = 0.07427`; non-unit: `e^{-2.04} = 0.13003`; `d = 0`: no directional law | sound; Calka's (14) read, convex `K ∋ 0` there | none |
| 4.3 `intersectionDensity_eq` | `k = 0, 1, d`; `k > d`; `γ = 0`; `γ < 0`; `d = 1` | `k = 0`: 1 = 1; `k = 1`: `γ = V_1(Π)`; `k = d`: `(γ^d/d!)∫|det|dφ^d` both; `k > d`: 0 = 0 (offsets null); `γ < 0`: `Π = ∅`, 0 ≠ 1 | sound for `γ ≥ 0` as stated | none |
| 5.1 hyperplane tessellation, general position | `d = 1`; `m = 0`; atoms `(u,τ)`, `(-u,-τ)`; `φ` on `{±e₁, ±e₂}`; `φ` on `{±e₁}` | `d = 1`: intervals; `m = 0`: empty family independent; antipodal pair has probability 0; parallel lines disjoint; degenerate law gives strips | sound | none |
| 5.2 face intensities, incidences, isotropic case | `d = 1, 2, 3`; `L = 1.7` | `d = 1`: `γ`; `d = 2`: `L²/π = 0.91992`, `1.83983`; `d = 3`: `πγ³/48`; `γ_j n_jk = γ_k n_kj = d!/(j!(d-k)!(k-j)!)·2^{k-j}`; `m_2 = 2/π`, `m_3 = 1/2` | sound | N01 |
| 5.3 zero-cell mean volume, inradius, isoperimetric bound | `d = 1, 2, 3`; `a < 0` | `d = 1`: `2/γ` both, typical inradius Exp(2γ); `d = 2`: `π³/(2L²) = 5.36441`; `d = 3`, `γ = 1.3`: `64π/γ³ = 91.5166` both; `a < 0`: 0 = 0 | sound | none |
| 5.4 Poisson line values | `L = 1.7`; `L ≤ 0` | `ϱ = 1.08225`; `πϱ²/4 = L²/π`; `1/ϱ = π/(2L) = 0.92400`; `4/ϱ = 3.69599`; `8/ϱ⁴ = π⁴/(2L⁴)`; `L ≤ 0`: no cells, vacuous | sound | none |
| 6.1 Poisson–Voronoi tessellation, typical cell | `d = 1`; `γ ≤ 0` excluded | cell `[-G₁/2, G₂/2]`, mean `1/γ`; zero cell mean `3/(2γ)`; `2γ₁ = (d+1)γ₀` at `d = 1`: `2γ = 2γ` | sound | none |
| 6.2 flower and containment | `r < 0`, `r = 0`, `d = 0`; `K = {0}`; `γ = 1.7`, `r = 0.2` | `r ≤ 0` and `d = 0`: both sides `∅`; `t > 1/2`, `t‖y‖ ≤ r` solvable iff `‖y‖ < 2r`; `e^{-1.7π·0.16} = 0.42549` vs `0.80765` | sound; Calka's flower and `exp(-λ2^dκ_d r^d)` read | none |
| 6.3 Blaschke–Petkantschin, vertex intensity | `d = 1, 2, 3`; scaling; `d = 0`; `γ ≤ 0` | `d = 1`: Jacobian `2 = 1!·Δ_1(1,-1)`; scaling `d + d² = d(d+1)`; formula gives `1, 2, 6.76773 = 24π²/35`; `γ ≤ 0`: 0 = 0 | sound | C02 (a neighbouring bullet) |
| 6.4 planar and spatial values | `γ = 1.7` | `2-3+1 = 0`; `2√γ = 2.60768`; `4/√γ = 3.06786`; `γ₂ = γ₀ + γ`; `n_30 = 4γ₀/γ = 27.0709`; agrees with Baccelli et al. Theorem 11.2.3 | sound | none |

- Source locators checked against the text: 14 (Last–Penrose 8, Baccelli–Błaszczyszyn–Karray 4, Calka in the Coupier volume 2 in the HAL numbering); all agree.
- Library declarations opened at the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d): `TauCeti.Probability.uniformSphereMeasure` (Probability/Distributions/Uniform/Sphere/Basic.lean:77), `TauCeti.orthogonalGroupToLinearIsometryEquiv` (LinearAlgebra/OrthogonalGroup.lean:44), `TauCeti.orthogonalGroupMeasure` (Geometry/Euclidean/Volume/OrthogonalGroup.lean:344), and the five Mathlib declarations the file pins with `#check`; no Voronoi cell, random tessellation, zonoid or Blaschke–Petkantschin formula in either library.
- Cross-roadmap citations resolved: 30 sections of SpatialPointProcessFoundations, IntegralGeometryOfConvexBodies, MeanWidthAndCauchyFormulas, ConvexAnalysisAndDuality and LatticePackingsAndPerfectForms on main and of RandomClosedSetsAndBooleanModels at its open head; the copied definitions agree with their owners' (the copied topology instances of SpatialPointProcessFoundations §1.2 were not compared).
- Dependency check: `depcheck: 1 roadmaps, 0 edges, 0 problem(s)`; no upward or cyclic line. All suppliers are on main except RandomClosedSetsAndBooleanModels, an open pull request that adds a new roadmap.
- Elaboration of `Suggested.lean`: exit 0, 37 `sorry` warnings and nothing else. `#check @name` for all declarations: every sorried theorem about a probability keeps `[IsProbabilityMeasure P]`, and no binder is lost. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 37 closes.
- Headlines of the overview (window independence and re-centring, volume bias, Palm inversion, Euler-type relations, hyperplane face intensities and inradius, Poisson line values, Poisson–Voronoi typical cell, containment, vertex intensity, planar and spatial values) are all stated in `Suggested.lean`; the prose-only targets named in its docstring are corollaries or auxiliary results.
- The pull request changes nothing outside the folder.

Overlap check: read RandomClosedSetsAndBooleanModels, SpatialCoxAndClusterProcesses, SpatialPointPatternStatistics, InfiniteVolumeGibbsPointProcesses, IntegralGeometryOfConvexBodies, SpatialPointProcessFoundations, DeterminantalPointProcesses; the Palm inversion over the Voronoi cell is owned here (SpatialPointProcessFoundations on main places it outside its scope, README line 875 there), the Blaschke–Petkantschin formulas and the Euler relation for polytopes are owned here (IntegralGeometryOfConvexBodies lists both under Beyond), flat and hyperplane processes and tessellations are owned here (both neighbours place them outside). The open pull request #417 PointProcesses also plans the Voronoi inversion (its README lines 1667–1669); it is not a roadmap this one may cite, see the human reviewers' section.

Source independence: 10 passages compared with 3 sources (Last–Penrose, Baccelli–Błaszczyszyn–Karray, Calka), none shared; largest share Schneider–Weil, 71 of 123 locators, whose text and table of contents could not be read; by the section numbers of the README's own locators the layers run 10.1–10.2, 4.1/10.1/10.4, 10.1, 4.4/4.6, 10.3/10.4, 10.2/7.3, which is not that book's order: independent as far as tested.

Research link: The typical-cell and zero-cell calculus and the containment probabilities are the first formulas of the research on shapes of large cells (Kendall's conjecture; Hug, Reitzner and Schneider) and of exact distributional results, as Calka's 2019 survey describes them (C lines 645–656); rests on that source and the README's Beyond section.

## Not verifiable

- Every locator into Schneider–Weil (all sampled targets except 2.4 and 6.2 rest on it): the book is paywalled and no legal copy was found; the mathematics was checked by computation only.
- The locators into Chiu, Stoyan, Kendall and Mecke (2.3, 3.1, 3.2, 5.4, 6.4) and into Calka's chapter of the Kendall–Molchanov volume (1.1, 2.1–2.3, 5.1, 6.1, 6.2): no legal copy found.
- The Check of 4.3 that Schneider–Weil print `1/(d! κ_d)` before (4.63), p. 157: the README's own factor `1/(k! κ_d)` is right (`k = 1` gives `γ`), but what the book prints could not be read.
- The published numbering of Calka's chapter in the Coupier volume: only the HAL version was read.

Automatic checks set aside as false positives: the lead that the name of the polytope lemma of 1.1 occurs nowhere; it is declared in `Suggested.lean` (it was searched for only in the libraries).

## Source issues

- none

## For the human reviewers

- Not tested: Schneider–Weil carries 71 of the 123 source locators of the layers; its text and table of contents could not be read, so wording and locators were not compared with it. Chiu et al. and Calka's Kendall–Molchanov chapter likewise.
- Licence: the README (lines 902–907) says seven targets are stated, with the same names, in the public repository lean-MSSS of the pull request's author; the repository and its licence were not opened.
- Ownership: the open pull request #417 PointProcesses, which roadmaps may not cite, also plans the Voronoi inversion formula of 2.4; SpatialPointProcessFoundations on main hands that formula to this roadmap. Which plan keeps it is not the author's to settle.
- Scope: nothing to flag; the sources are refereed monographs and surveys, and the headline results are stated in them.
