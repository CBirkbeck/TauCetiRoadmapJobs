# Review of RandomTessellations (pull request #3452 at f1bee54)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every theorem, definition and Check was recomputed on instances (`d = 0, 1, 2, 3`, `γ ≤ 0`, `k = 0, d` and `k > d`, the square, hexagonal and cubic lattices, a hyperplane process with axis-parallel directions) and none failed; the locators into Last–Penrose and Baccelli–Błaszczyszyn–Karray were read and agree, and those into Calka's chapter in the Coupier volume agree in content. There are five small corrections, one format note and one question, none blocking. Schneider–Weil, which carries 71 of the 123 locators, Chiu et al. and Calka's chapter in Kendall–Molchanov could not be read legally; that, the public repository the README names, and an overlap with a pull request this roadmap may not cite are left to the human reviewers.

## C01 — IntegralGeometryOfConvexBodies is on main, but the README, the module docstring and the description still call it an open roadmap

A reader is told that this roadmap waits for an unmerged supplier when it does not. `TauCetiRoadmap/IntegralGeometryOfConvexBodies/README.md` is on main with every section cited here (Conventions, §§1.1, 1.2, 1.4, 4.1–4.3, 5.1, 5.4). The heading "From IntegralGeometryOfConvexBodies (open roadmap)" (README line 831), "the open roadmap IntegralGeometryOfConvexBodies" in the module docstring (`Suggested.lean` line 50) and "Suppliers, open PRs: IntegralGeometryOfConvexBodies (#3227)" in the description are out of date.

Link it as the other suppliers on main are linked, drop "open" in the docstring, and move its bullet in the description under "Suppliers, on main". RandomClosedSetsAndBooleanModels is then the only open supplier.

## C02 — The 6.3 target titled "Intensities of all faces" states `d_k^(k)`, which in the README's notation is not a face intensity

An implementer reading the title looks for `γ^(k)` of the Poisson–Voronoi tessellation in every dimension, which the target does not give. In 5.2 (line 558) `d_j^(k)` is the specific `j`-th intrinsic volume of the `k`-faces, so `d_k^(k)` is the `k`-volume of the `k`-faces per unit volume; the face intensity is `d_0^(k) = γ^(k)`. The bullet at line 728 and the phrase "the intensities of all faces of the Poisson–Voronoi tessellation" in the module docstring (`Suggested.lean` line 22) use the other name.

Retitle the bullet, for instance "Specific `k`-volumes of the `k`-faces", and change the docstring phrase to match.

## C03 — The relations of 3.1 and 3.2 are stated without the finiteness that their Lean statements assume

The Conventions say that intensities and incidence numbers can be infinite, and the alternating sums of 3.1 and 3.2 have no meaning then; the prose and the formal statements also differ in generality. `faceIntensity_mul_incidenceNumber_comm`, `euler_faceIntensity`, `incidenceNumber_of_isNormal` and `planar_relations` assume `γ^(i) < ∞` for all `i ≤ d`, and `incidenceNumber_euler` and `spatial_relations` also `n_ik < ∞`; the bullets at lines 342–352 and 375–386 state neither. Finite intensities do not obviously give finite incidence numbers in dimension four and above (a vertex with `n` edges can lie in about `n²` cells), so the second hypothesis is not redundant.

One clause at the head of 3.1 ("for finite face intensities, and finite incidence numbers where an alternating sum of them is taken") would make the two agree, as 2.2 already does for window independence.

## C04 — The Conventions' sentence that distinct atoms give distinct flats fails for `k = d`

The Conventions (lines 93–96) say of `k`-flats in general that "Because the offset measure is diffuse, almost surely distinct atoms of the parameter process give distinct flats, so counting atoms counts flats." For `k = d`, which 4.1 admits (`poissonFlat_meanContent` has `k ≤ d`), the offset space is a point carrying a unit mass, the process has a Poisson number of atoms with mean `γ`, and every atom gives the flat `ℝ^d`: counting atoms counts that one flat with multiplicity. No stated result is touched: the mean content is `γ λ(B)` with multiplicity, and the general-position clauses do not apply at `k = d`.

Add "for `k < d`" to the sentence, and, if wanted, a clause that for `k = d` the atoms count copies of `ℝ^d`.

## C05 — The Calka locator of 5.3 points at the zero cell, while the result it is cited for is in the next subsection

5.3 cites "Coupier (Calka), §1.3.4.1, pp. 17–18" beside the inradius of the typical cell. In the text of that chapter that I could read (the HAL version, where the same passages are numbered §2.4.1–§2.4.3 and equation (14)), the subsection on the zero cell gives the probability that a convex body lies in the zero cell and the law of the largest centred ball (C lines 672–690); the statement that the inradius of the typical cell is exponential with the same law is in the following subsection (C lines 691–706). Cite that subsection (§1.3.4.2 in the README's numbering) in 5.3.

## N01 — One formula in the *Needs:* line of 5.2 stands outside a code span

Line 563 has `m_d = 2κ_{d-1}/(d κ_d)` in running text with TeX-style subscripts; put it in a code span like the formulas beside it.

## Questions for the author

- The locators into Calka's chapter of the Coupier volume are §1.3.4.1, (1.14) on p. 18 and §1.3.4.3 on pp. 18–19. In the open version on HAL (hal-02377523) the passages are §2.4.1, equation (14) and §2.4.3, and they fall on its printed pp. 17–18. Were the locators read in the published volume? I could not read it; if they come from the HAL text, cite its numbering or add a note on the two numberings.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 tessellations, faces, `IsNormal`, polytope lemma | unit squares; `d = 0`; a cell as its own `d`-face; `k = d` in `IsNormal` | squares: vertex in 4 cells ≠ 3; `d = 0`: one cell, hull of one point; `k = d`: only the cell itself, `d-d+1 = 1` | sound; Schneider–Weil not readable | none |
| 1.2 `isTessellation_voronoiTess` | `A = ℤ`; `A = ℤ × {0}`; `d = 0`; ray `x + tu` in a cell | cells `[n-1/2, n+1/2]`; strips, hull a line; ray stays in cell iff `⟪z-x,u⟫ ≤ 0` for all `z`, excluded by hull `= ℝ^d` | sound | none |
| 2.1 random and stationary tessellations | `ℤ² + U`; unshifted `ℤ²`; `k > d` | shifted: law invariant, cell intensity 1; unshifted: translate by `(1/2, 0)` differs; `k > d`: face measure 0 on both sides | sound | none |
| 2.2 window independence, re-centring, mean volume | `ℤ² + U`, corner and centroid centres; unshifted `ℤ²`; `λ(B) = ∞`; `d = 0` | intensities 1, 2, 1; typical cells `[0,1]²`, `[-1/2,1/2]²`; corners in `[0,1/2)²`: 1 vs 1/4; Campbell: `∫ V dQ' = 1`; `d = 0`: 1 = 1 | sound | none |
| 2.3 `zeroCellLaw`, volume bias, stochastic order | areas 2, 1/2 with weights 0.3, 0.7; `f = 1`; `k = 0`; unshifted `ℤ²` | `E V = 0.95`, `γ = 1.05263`, `P(V₀ = 2) = 0.63158`, `E V₀⁻¹ = 1.05263`, `E V₀ = 1.44737`; `k = 0`: 1 ≤ 1; unshifted: mass 0 | sound | none |
| 2.4 inversion formula | `d = 1` Poisson `γ = 1.7`, `f = 1{no atom in [0, 0.4]}`; `γ = 0`; mixture; `2N'` | right side `e^{-0.8γ}/2 + (e^{-0.4γ} - e^{-0.8γ}/2) = e^{-0.68} = 0.50662`, the left; `γ = 0`: 0 = 0; mixture `0.7 = 1.4·0.5`; `2N'`: 2 ≠ 1 | sound; same shift convention as LP (9.17) and BBK (6.2.4) | none |
| 3.1 symmetry, Euler relations, normal case | squares; hexagons; cubes; `d = 1`; `d = 3` Voronoi values | squares `1-2+1 = 0`, `1-4+4 = 1`; hexagons `2·3 = 3·2`, `6-6 = 0`; cubes `-1+6-12+8 = 1`; `d = 3`: `2γ₃ = 4γ₀-3γ₁+2γ₂` gives `γ₂ = γ₀+γ₃` | sound | C03 |
| 3.2 planar and spatial relations | squares, hexagons, cubes | `n_02 = 4, 3`; `n_20 = 2γ₁/γ₂ = 4, 6`; `1/4+1/4 = 1/3+1/6 = 1/2`; cubes `3+1 = 1+3`, `8-12+6 = 2`, `n_01 = 6 ≠ 4` | sound | C03 |
| 4.1 flat mean content, general position | `k = 0`, `k = d`, `k > d`; two fixed directions with `2k < d`; `γ ≤ 0` | `k = 0`: `γλ(B)`; `k = d`: Poisson(γ) copies, `γλ(B)`; `k > d`: 0; meeting needs `t-t' ∈ L+L'`, a proper subspace condition, null | sound | C04 (Conventions) |
| 4.2 hits of a segment, avoidance | `u = 0`; `K = ∅`; ball `r = 0.3`, `γ = 1.7`; `d = 1`; `φ = δ_{2e₁}`; `γ < 0` | offsets hitting `[0,u]` have length `|⟪u,v⟫|`; `2L/π = 1.08225`; `e^{-1.02} = 0.36059`; `e^{-2.6} = 0.07427`; `e^{-2.04} = 0.13003`; `γ < 0` would give 1 ≠ `ofReal(>1)`, excluded | sound; C line 684 is the isotropic case, convex `K ∋ 0` | none |
| 4.3 `intersectionDensity_eq` | `k = 0, 1, 2`; `k > d`; axis-parallel `φ` in `ℝ²`; `γ < 0` | `k = 1`: `γ` both; isotropic `k = d = 2`: `(L²/2)(2/π) = L²/π`; axis: `γ²/4` both; `k > d`: 0 = 0; general `k`: both `(γ^k/k!)∫∇_k dφ^k`; `γ < 0`: 1 ≠ 0 | sound for `γ ≥ 0` as stated | none |
| 5.1 hyperplane tessellation, general position | `d = 1`; `m = 0`; atoms `(u,τ)`, `(-u,-τ)`; `φ` on `{±e₁, ±e₂}`; `φ` on `{±e₁}` | `d = 1`: intervals; `m = 0`: empty family independent; antipodal pair null (diffuse `τ`); `m > d`: offsets in a `d`-dimensional subspace of `ℝ^m`, null | sound | none |
| 5.2 face intensities, incidences, isotropic case | `d = 1, 2, 3`; axis-parallel `φ`; `L = 1.7` | `d = 1`: `γ`; `d = 2`: `0.91992`, `1.83983`; `d = 3`: `πγ³/48`; axis: vertices `(γ/2)² = V_2(Π)`; `C(d,j)C(d-j,k-j) = C(d,k)C(k,j)` | sound | N01 |
| 5.3 zero-cell mean volume, inradius, isoperimetric bound | `d = 1, 2, 3`; axis-parallel `φ`; `a < 0` | `d = 1`: `2/γ`; `d = 2`: `π³/(2L²) = 5.36441`; axis: `16/γ²` both, inradius tail `e^{-2γa}`; `d = 3`, `γ = 1.3`: `91.5166` both; `a < 0`: 0 = 0 | sound | C05 (locator) |
| 5.4 Poisson line values | `L = 1.7`; `L ≤ 0` | `ϱ = 1.08225`; `πϱ²/4 = L²/π = 0.91992`; `1/ϱ = 0.92400`; `4/ϱ = 3.69599`; `8/ϱ⁴ = π⁴/(2L⁴)`; `L ≤ 0`: no cells, vacuous | sound | none |
| 6.1 Poisson–Voronoi tessellation, typical cell | `d = 1` | cell `[-G₁/2, G₂/2]`, mean `1/γ`; second moment `3/(2γ²)`, zero-cell mean `3/(2γ)`; `2γ₁ = (d+1)γ₀` at `d = 1`: `2γ = 2γ` | sound | none |
| 6.2 flower and containment | `r < 0`, `r = 0`, `d = 0`; `K = {0}`; `γ = 1.7`, `r = 0.2`; `γ < 0` | `r ≤ 0`, `d = 0`: both `∅`; `|1-t| < t` iff `t > 1/2`, `t‖y‖ ≤ r` solvable iff `‖y‖ < 2r`; `0.42549` vs `0.80765` | sound; C lines 715–732 give the flower and `exp(-λ2^dκ_d r^d)` | none |
| 6.3 Blaschke–Petkantschin, vertex intensity | `d = 1, 2, 3`; scaling; `d = 0`; `γ ≤ 0` | `d = 1`: Jacobian `2 = 1!·Δ_1(1,-1)`, sum over `u = (±1, ∓1)` covers both orders; scaling `d + d² = d(d+1)`; formula `1`, `2`, `24π²/35 = 6.76773`; `γ ≤ 0`: 0 = 0 | sound | C02 (a neighbouring bullet) |
| 6.4 planar and spatial values | `γ = 1.7` | `2-3+1 = 0`; `3γ·2/(3√γ) = 2√γ = 2.60768`; `4/√γ = 3.06786`; `γ₂ = γ₀+γ₃`; `n_30 = 4γ₀/γ = 27.0709`; BBK line 16758: `6`, `2λ`, `3λ` | sound | none |

- Source locators checked against the text: 14. Last–Penrose 8 ((9.12) at LP line 4063, Theorem 9.6 and (9.14) at 4078–4082, (9.17)–(9.18) at 4100–4108, Proposition 9.7 and (9.20)–(9.21) at 4122–4128, §12.4 at 5482), all on the cited pages; Baccelli–Błaszczyszyn–Karray 4 (Theorem 6.2.8 and (6.2.4) at BBK lines 11914–11917, printed p. 320; Theorem 11.2.3 at 16758, p. 463; §11.2.2 at 16796, p. 464); Calka 2 in content (C lines 684, 715–732), in the HAL numbering.
- Library at the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d): the three imported Tau Ceti modules and the five Mathlib declarations pinned by `#check` elaborate; neither library has zonoids, intrinsic volumes, Poisson random measures, Palm probabilities or a Blaschke–Petkantschin formula; Tau Ceti's `MeasureTheory/OptimalTransport/Wasserstein/Quantization.lean` (line 72) has a nearest-point quantizer on a finite set, not a tessellation.
- Cross-roadmap citations resolved: every cited section of SpatialPointProcessFoundations (§§1.1, 1.2, 2.1, 5.1–5.3, 7.1, 7.2, 8.1–8.3), IntegralGeometryOfConvexBodies (§§1.1, 1.2, 1.4, 4.1–4.3, 5.1, 5.4), MeanWidthAndCauchyFormulas (§§1.1, 1.2, 3.1, 3.2), ConvexAnalysisAndDuality (§§2.1, 2.2) and LatticePackingsAndPerfectForms (§3.1) on main, and RandomClosedSetsAndBooleanModels (§§1.2–1.4, 5.2, 5.4) at its open head. The copied definitions of SpatialPointProcessFoundations and `compactsMeasurableSpace` were compared with their owners' and agree.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only supplier not on main is RandomClosedSetsAndBooleanModels, an open pull request that adds a new roadmap.
- Elaboration of `Suggested.lean`: exit 0, 37 `sorry` warnings and nothing else. `#check @name` for all 38 theorems, compared with the README: every statement about a probability keeps `[IsProbabilityMeasure P]`, and no binder is lost; nothing changed. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 37 closes.
- Headline theorems of the overview (window independence and re-centring, volume bias, Palm inversion, Euler-type relations, hyperplane face intensities and inradius, Poisson line values, the Poisson–Voronoi typical cell, containment, the Blaschke–Petkantschin formula and vertex intensity, planar and spatial values) are all stated in `Suggested.lean`; the targets its docstring leaves in prose are corollaries or auxiliary results.
- The pull request changes nothing outside the folder; the folder is not on main.

Overlap check: read RandomClosedSetsAndBooleanModels, SpatialPointPatternStatistics, SpatialCoxAndClusterProcesses, InfiniteVolumeGibbsPointProcesses, PointProcesses, IntegralGeometryOfConvexBodies, SpatialPointProcessFoundations, DeterminantalPointProcesses. The Palm inversion over the Voronoi cell is owned here (SpatialPointProcessFoundations on main lists it as outside its scope, its README lines 875–876); the Blaschke–Petkantschin formulas and the Euler relation for polytopes are owned here (IntegralGeometryOfConvexBodies lists both under Beyond, its README lines 765–770); flat processes, hyperplane processes and tessellations are owned here (IntegralGeometryOfConvexBodies line 711 and RandomClosedSetsAndBooleanModels line 898 place them outside). The open pull request #417 PointProcesses also plans the Voronoi inversion (its README lines 1667 and 1727); it is not a roadmap this one may cite, see the human reviewers' section.

Source independence: 8 passages compared with 2 sources (Last–Penrose, Calka), none shared; largest share Schneider–Weil, 71 of 123 locators, whose text and table of contents could not be read; by the section numbers of the README's own locators the layers draw on 10.1–10.2, then 4.1/10.1/10.4, 10.1, 4.4/4.6, 10.3/10.4, 10.2/7.3/8.2, which is not one run of that book's sections: independent as far as tested.

Research link: the typical-cell and zero-cell calculus and the containment probabilities are the starting formulas for the study of the shape of large cells (Kendall's conjecture, proved in several senses by Hug, Reitzner and Schneider) and for exact distributional results, as Calka's 2019 survey describes them (C lines 645–656); the line rests on that source and on the README's Beyond section.

## Not verifiable

- Every locator into Schneider–Weil (all sampled targets except 2.4 and 6.2 rest on it): the manifest records the book as paywalled and cited by locator alone; the mathematics was checked by computation only.
- The locators into Chiu, Stoyan, Kendall and Mecke (2.3, 3.1, 3.2, 5.4, 6.4) and into Calka's chapter of the Kendall–Molchanov volume (1.1, 2.1–2.3, 5.1, 6.1, 6.2): the publishers' pages refuse access and no legal copy was found.
- The Check of 4.3 that Schneider–Weil print `1/(d! κ_d)` before (4.63), p. 157: the README's own factor `1/(k! κ_d)` is right (`k = 1` gives `γ`), but what the book prints could not be read.
- The published section, equation and page numbers of Calka's chapter in the Coupier volume: only the HAL version was read.

Automatic checks set aside as false positives: the lead that the name of the polytope lemma of 1.1 occurs nowhere in the libraries; it is a declaration of this roadmap's own `Suggested.lean`.

## Source issues

- **Misprint** in C at §2.4.1 (HAL numbering), the displays before and at (14) and the sentence after it, printed p. 17, and §2.4.2, printed p. 17: the source says the avoidance probability is the exponential of minus the measure of hyperplanes hitting the body, and the centred inball radius has mean `1/(dκ_d)`, after giving the count the mean `λ` times that measure; it should be the exponential of minus `λ` times the measure, and mean `1/(λ d κ_d)`; affects nothing.

## For the human reviewers

- Not tested: Schneider–Weil carries 71 of the 123 source locators of the layers; its text and table of contents could not be read, so wording and arrangement were not compared with it. Chiu et al. and Calka's Kendall–Molchanov chapter likewise.
- Licence: the README (lines 902–907) says seven targets are stated under the same names in the public repository lean-MSSS of the pull request's author; the repository and its licence were not opened.
- Ownership: the open pull request #417 PointProcesses, which roadmaps may not cite, also plans the Voronoi inversion formula of 2.4 (its README lines 1667, 1727); SpatialPointProcessFoundations on main leaves that formula outside its scope.
- Scope: nothing to flag; the sources are refereed monographs, lecture notes and surveys, and the headline results are stated in them.
