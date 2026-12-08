# Review of MapProjections (pull request #4673 at 2469f04)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the four layers was recomputed (the identities, the degenerate cases, the Checks and the Examples) and agrees with `Suggested.lean`, which elaborates with `sorry` as its only warning; no statement closes with one tactic, and the Tau Ceti area formula applies to the Lambert maps as 3.1 and 3.2 need. There is one small correction (the attribution of 1.2 to Euler is not supported at the locator given) and two format notes, none blocking. Snyder's manual, which carries half of the locators, could not be read through the sources service, so its eight locators are unverified; that, the scope of the subject and the credited outside formalisations are left to the human reviewers.

## C01 — The source cited for 1.2 does not say that Euler's "perfect" map is the constant-factor conformal statement

The heading of 1.2 ("Euler: no conformal parametrization with constant factor") and the Scope paragraph ("Euler (infinitesimal)") attach the theorem to Euler, and the note after the theorem says "The theorem above is the infinitesimal statement", with Miyachi–Ohshika–Papadopoulos §2 as the only locator. A reader who opens §2 finds less: it says that Euler proved there is no "perfect" map, that reading "perfect" as "distance-preserving up to scale" is a mistranslation, and that the meaning of "perfect" is examined in two other papers (its references [6], Charitos–Papadoperakis, and [7]); it does not define "perfect" and does not state 1.2 (MOP2025 lines 133–152). So 1.2, which is true and fully proved in the README, has no locator for its statement, and the attribution rests on a paper the README does not cite.

Smallest change: either cite the paper where the meaning of Euler's "perfect" is actually stated (Charitos–Papadoperakis, with its locator, once read), or say in the note that 1.2 is this roadmap's formulation of an infinitesimal impossibility statement in the spirit of Euler's, proved here, and keep MOP §2 only for the remark that Euler's statement is not 1.1.

## N01 — `Real.arctanh` in the *Needs* line of 2.2 is not a Mathlib name

Mathlib's inverse hyperbolic tangent is `Real.artanh` (`Mathlib/Analysis/SpecialFunctions/Artanh.lean`); a search for `Real.arctanh` finds nothing.

## N02 — The module docstring of `Suggested.lean` lists nine of the ten theorems

`mercatorInv_latitude_and_bijOn` (2.2) is stated in the file but missing from the docstring's list of headlines; adding its name would make the list match the file.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Menelaus | `s = 1`; `t ∈ (0, π/2]`; rank 2; `k = 0` | `g(1) = 1.27456`, `2g(1/2) = 1.38344`; `cos g(2t) − cos 2g(t) = 2(1−c²)² > 0`; circle: `arg` is an isometry on an arc; constant map | true; hypotheses each needed | none |
| 1.2 constant-factor conformal | cyclic identity; Clifford torus in `ℝ⁴`; `c = 0` | `ψ₁₂ = 0`, `ψ₁₁ = −c²ψ` ⇒ `ψ₂ = 0` vs `‖ψ₂‖ = c`; torus Gram `= ½·I`; constant `ψ` | true; `dim E = 3`, `c > 0` needed | C01 (attribution only) |
| 2.1 Mercator conformal | general `(x, y)`; `y = 0` | `‖ψ‖² = sech² + tanh² = 1`; `‖ψₓ‖² = ‖ψ_y‖² = sech² y`, `⟪ψₓ, ψ_y⟫ = 0`; at `y = 0` factor 1 | true | none |
| 2.2 latitude formula, strip | `φ = 0`, `φ → ±π/2`; `x = −π` vs `π` | `tan(π/4+φ/2) = (1+sin φ)/cos φ` ⇒ `sech y = cos φ`, `tanh y = sin φ`; `φ = 0` ⇒ `y = 0`; `Ico (−π) π` gives each longitude once | true | none |
| 2.3 loxodromes | meridian, parallel, southward; `β ∉ [0, π]`; pole | `ψ_y = sech y · northward`, `‖northward‖ = 1` on the sphere; `β = 0, π/2, π`; both sides false for `β ∉ [0, π]`; `northward = 0` at poles, never met | iff holds both ways | none |
| 3.1 cylindrical equal-area | `z = 0`, `|z| → 1`; zone | Gram `(1−z²)·1/(1−z²) = 1`; not differentiable at `z = ±1` (excluded); zone area `2π(b−a)`, whole sphere `4π` | true | none |
| 3.2 azimuthal equal-area | `w = 0`; `r = 0`, `r = 2`; `h = 2` | `ρ²(1−ρ²/4) + (1−ρ²/2)² = 1`; radial `1/(1−ρ²/4)` × tangential `(1−ρ²/4)` = 1; `r = 0`: both sides empty; `r = 2`: sphere minus south pole, area `4π` | true | none |
| 4.1 Tissot | `(a, b) = (2, 1)`; `a = b`; `[[1,1],[0,1]]` | `tan δ_max = (1−k)/(2√k)`, `sin = (1−k)/(1+k)`; `2 arcsin(1/3) = 0.67967`; `a = b`: set `{0}`, `ω = 0`; `2 arcsin(1/√5) = 0.92730` | true; maximum attained at `±arctan(1/√k)` | none |
| 4.2 Milnor's bound | `h′(δ) ≥ 0`; radial projection identity; `α → π`; equidistant map | `h′ = sin α (sin(δ sin α) − sin α sin δ) ≥ 0`; identity expands to `(‖y‖−‖z‖)² + 2(‖y‖‖z‖−r²)(1−cos)`; bound `→ ∞`; equality at `α < π/2` | true; route's seven steps close | none |
| 4.3 equidistant projection optimal | `α = 1`, `α = 0.1`; boundary pairs, radial pairs; `α ≥ π/2` | `1/sin 1 = 1.18840`; `0.1/sin 0.1 = 1.00167`; boundary circle `2π sin α → 2πα`; radii isometric; arc stays in cap only for `cos α > 0` | true for `α < π/2` as stated | none |
| Examples (gnomonic, loxodrome length, stereographic, hat-box) | `w = (1, 0)`; `β = 0.7, T = 2`; `h = 2` | form `diag(1/4, 1/2)`; `gd(1.52968)/cos 0.7 = 1.4960`; circle equation `(n₂−d)‖w‖² + 2(n₀w₀+n₁w₁) − (n₂+d) = 0`; `2πh = 4π` | all true | none |
| Stereographic factor in Scope | rescale `w = 2y` | Tau Ceti factor `(4/(‖w‖²+4))²`; equatorial plane `(2/(1+‖y‖²))²·` after `w = 2y`: agree | true | none |

Downstream use: Milnor's theorem (4.3, the Summary's last headline), 6 clauses: three-dimensional `E` and orthonormal `(p, u, v)` → Mathlib `Orthonormal`; cap → `closedCap` (4.2); great-circle distance → Mathlib `InnerProductGeometry.angle`; the projection → `azimuthalEquidistant` (4.3); two-sided bound → 4.3(a); least ratio → 4.2 with `F = EuclideanSpace ℝ (Fin 2)`.

Downstream use: Lambert's azimuthal map preserves area (3.2), 4 clauses: the map → `lambertAzInv`; Jacobian → Mathlib `LinearMap.normDet`; area on the sphere → Mathlib `μHE[2]`; equality of measures → Tau Ceti `MeasureTheory.lintegral_normDet_fderiv_eq_euclideanHausdorffMeasure_image` (a test statement instantiating it at this map with `μHE[2]` on the right elaborated and closed with `simpa`; no hypothesis beyond measurability, differentiability on `s`, injective derivative and injectivity on `s`).

Downstream use: Mercator's projection is conformal (2.1), 3 clauses: the map → `mercatorInv`; derivative → Mathlib `fderiv`; factor `sech² y` → the statement itself.

- Source locators checked against the text: 6 (MOP2025 Propositions 2.1 and 2.3 and the remark on Euler, lines 91–152; Kloeckner2014 Lemma 3.1 and Theorem 3.2, lines 472–533; Petrunin2026 §1, lines 11–33); 8 Snyder locators not readable.
- Library declarations opened at the pin: 12 in Tau Ceti (the area formula, the Banach indicatrix formula, the sphere measure, invariance of domain, the singular system, the stereographic and curvature statements cited in Scope) and 30 in Mathlib; all exist under the cited names except the one of N01.
- Cross-roadmap citations resolved: RiemannianGeometry, RiemannianGeometry/Surfaces and DifferentialGeometry exist on main; they are named as neighbours only, no section is consumed.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap has no roadmap supplier (Mathlib and Tau Ceti only).
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: ten `sorry` warnings, nothing else.
- One-tactic probe on a copy: none of the ten theorems closes with `simp`, `rfl` or `simp` with the six definitions unfolded. Elaborated types compared with the README statements for all 16 declarations: same hypotheses and generality, no binder lost.
- Search of the roadmaps on main and at the open heads for Mercator, loxodromes, Tissot, map projections, the azimuthal maps, Menelaus and Kloeckner: no other roadmap states any of them.

Overlap check: read TotalCurvatureAndFaryMilnor, GeometricMeasureTheory, RiemannianGeometry/Surfaces; nothing shared (Milnor's integral geometry of curves, rectifiability and coarea, and intrinsic surface geometry respectively; the area formula and sphere measure used here are Tau Ceti declarations, cited).

Source independence: 8 passages compared with 3 sources (MOP2025, Kloeckner2014, Petrunin2026), none shared; largest share Snyder1987, 8 of 16 locators; its text and contents could not be read, so wording and arrangement were not compared with it (its equation numbers place the cited chapters at 4, 7, 10, 24, 25, which the layers do not follow in order).

Research link: Layer 4 states Milnor's cartography theorem (Milnor 1969), which Kloeckner (arXiv:1403.4197, Lemma 3.1, Theorem 3.2) generalises to curvature bounds and Petrunin (arXiv:2608.20265, §1) extends to convex regions; rests on the two preprints as read. Layers 1–3 are classical.

## Not verifiable

- Snyder, *Map Projections — A Working Manual*: the sources service does not classify the USGS host and returned no text, so (4-1) p. 21, pp. 38 and 41 with (7-1)–(7-2), p. 77 with (10-1)–(10-2), p. 185 with (24-1) and p. 195 with (25-1) were not checked. The statements they are cited for (2.1–2.3, 3.1, 3.2, 4.1, 4.3's projection) were verified by computation instead.
- Milnor 1969 and Euler 1777: cited as original sources only, not read.
- The outside formalisations credited in Scope (silmaril-lean, formal-papers, LeanPool, PaperLib): repositories not opened.

## Source issues

- none

## For the human reviewers

- **Scope.** Layers 1–3 are classical results (Menelaus, Mercator, Lambert); 8 of 16 locators cite a USGS cartography manual, not refereed mathematics. Research literature found only for Layer 4: Milnor 1969, Kloeckner arXiv:1403.4197, Petrunin arXiv:2608.20265 (a preprint).
- **Not tested.** Snyder1987 has the largest share of locators; the sources service does not classify `pubs.usgs.gov`, so neither its text nor its contents were read and wording and arrangement were not compared with it.
- **Licence.** README Scope ("Prior formalization") credits silmaril-lean (MIT), formal-papers (Apache-2.0), LeanPool (Apache-2.0) and PaperLib (no licence named) and says no route uses them; the Lean statements were not compared with those repositories.
