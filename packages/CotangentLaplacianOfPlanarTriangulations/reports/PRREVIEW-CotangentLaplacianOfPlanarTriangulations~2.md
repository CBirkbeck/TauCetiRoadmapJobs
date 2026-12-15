# Review of CotangentLaplacianOfPlanarTriangulations (pull request #6247 at 1298f9f)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The one finding of the previous review is repaired: the new target 2.4 (any two Delaunay triangulations of `V` have the same cotangent weights) is correct, its route is complete, and 3.5 and 4.3 now hold for every Delaunay triangulation with no hypothesis on cocircular points; every statement and every Check was recomputed with exact arithmetic and holds, and `Suggested.lean` elaborates. There are no small corrections and two format notes, neither blocking; three facts are left for the human reviewers.

## N01 — The headings of 3.5 and 4.3 still say "The Delaunay triangulation"

"3.5 The Delaunay triangulation minimises the energy" and "4.3 The Delaunay triangulation minimises the harmonic index" (lines 533 and 614) read as if there were one; both statements are now about every Delaunay triangulation, and the second Check of 3.5 has five. "Every Delaunay triangulation minimises …" would match the statements. If the headings change, an anchor line with the old slug is only needed once another roadmap links to them; none does.

## N02 — The routes of 2.2 and 2.4 rederive the pencil computation of DelaunayTriangulations

The formulas for `φ`, for the points strictly inside `C_t` and for `cot ∠ a x b = ±φ(x)/h` (lines 262–271 and 328–335) are items (i)–(iii) of the "Pencil computation" in the Conventions of DelaunayTriangulations. The two routes could cite it and shorten to what is new (the reduction to the plane `P` in 2.2, steps (a)–(e) in 2.4). A suggestion only.

## Verified sound

Previous review, finding by finding:

- R01 (3.5 and 4.3 narrowed to generic point sets): repaired. 3.5 now reads "if `D` is a Delaunay triangulation of `V`, then `E(g_D) ≤ E(g_T)` for every triangulation `T` of `V`", 4.3 "`harmonicIndex V D ≤ harmonicIndex V T`, and the inequality is strict when `T` is not a Delaunay triangulation", both resting on the new 2.4; the Lean statements dropped the genericity hypothesis.
- C01 (file of `measureSpaceOfInnerProductSpace`): repaired, "`Mathlib/MeasureTheory/Measure/Haar/OfBasis.lean`" (declared there at the pin).
- C02 (parenthesis of 2.3): repaired, "Proposition 17 states this for surfaces and for all weights; it holds for the weights of interior edges only, see the first Check".
- N01 ("to be replaced by those declarations"): repaired, "repeated so that the statements elaborate".
- N02 (pencil computation): not taken; kept as N02 above, optional.
- N03 (a comparison with Tau Ceti's Riemannian energy): not taken; a suggestion, not repeated.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 copied definitions | seven declarations against DelaunayTriangulations' Lean file at its open head | bodies identical character for character (docstrings differ) | agree | none |
| 0.4 weights | unit square with diagonal; `a = b`; `a ∉ V` | diagonal `0`, sides `1/2`; `cot ∠ a c a = cot 0 = 0`; empty sum `0` | Check true | none |
| 0.5 harmonic index | right triangle; kite both diagonals; unit square | `2·4/(2·1/2) = 8`; `26`, `14`; `16`, `16` | Checks true | none |
| 1.1 one triangle | right triangle, `A = x`; `(0,0),(1,0),(2,0)`; `p = q ≠ r` | `1/2 = 1/2`; angles `0, π, 0`, both sides `0`; angles `π/2, π/2, 0`, both `0` | holds, also degenerate | none |
| 1.2 bilinear formula | route read; collinear `V` | polarisation of 1.1 per triangle, symmetry of `w`; null hull and no triangle, `0 = 0` | holds | none |
| 1.3 cotangent formula | every triangulation of 14 point sets (up to 64 triangulations, 3×3 grid), 20 integer `f` each; square `f = xy` | direct `∑ area·‖∇‖²` equals `(1/2)∑ w (f a − f b)²` exactly in all; `1 = 1` | holds | none |
| 2.1 hinge lemma | route read; every edge of every enumerated triangulation | each edge lies in at most 2 triangles (1 or 2 unless `V` is collinear, then 0) | sound | none |
| 2.2 sign lemma | kite both ways; `a = b` | `−3/4, −3/4`: (i), (iii) fail (`t > −3/2` or `t < 3/2`); `3/4, 3/4`: hold; `a = b`: `0 ≥ 0`, `0 ≤ π`, radius-0 sphere | holds | N02 |
| 2.3 weights and Delaunay | all triangulations of the 14 sets; obtuse triangle; kite | interior weights all `≥ 0` exactly for the Delaunay ones; boundary `−3/8`; `−3/4` / `3/4` | holds both directions | none |
| 2.4 equal weights | all Delaunay triangulations of each set: 3×3 grid (16), 3×2 grid (4), circle of 5 (5), square with two inner points (4), two cocircular cells (4), set of the Check (2) | `w_D(a, b) = w_{D'}(a, b)` for all pairs in all cases; Check: six pairs `1/2`, rest `0`; non-Delaunay control `−1/2` | holds; route (a)–(e) checked step by step | none |
| 3.1 chord criterion | kite; collinear control | `1 ≤ 4` Delaunay, `4 ≤ 1` fails; control `1 ≤ 1` with `b = (1/2, 0)` inside every circle | holds; hypothesis needed | none |
| 3.2 flip identity | kite, indicator of `(0,0)`; unit square | `5/4 − 1/2 = 3/4 = (1/4)·4·2·3/8`; `1 − 1 = 0`, `r_a r_b − r_c r_d = 0` | holds for `∫ ‖∇g‖²` | none |
| 3.3 Rippa | kite flip; route: `x₀` from 2.1 for `T` and for `T'` | `1/2 ≤ 5/4`; `θ ∈ (0, π)`, denominator positive | holds | none |
| 3.4 a Delaunay minimiser | pentagon; `V = ∅`; collinear `V` | Delaunay fan `579/440` least of `579/440, 3385/2508, 17/12 ×3`; energies `0` | holds | none |
| 3.5 every Delaunay triangulation minimises | all triangulations of the 14 sets, 20 integer `f` each | every Delaunay triangulation attains the minimum energy in all cases; circle of 5: five equal energies | holds | N01 |
| 4.1 index as energies | all triangulations of the 14 sets; kite | `harmonicIndex = 4 ∑ E(g_x)` exactly; `26 = 4·(5/4 + 5/4 + 2 + 2)` | holds | none |
| 4.2 Lawson flip lowers index | kite | `26 → 14`; indicator energies `1/2, 1/2, 5/4, 5/4` | holds | none |
| 4.3 minimal index, strict | pentagon; set of 2.4; unit square; all 14 sets | `1447/55 < 302/11 < 263/9`; `24, 24` against `34, 40, 34`; `16 = 16`; equal on Delaunay, strictly larger otherwise, in all | holds | N01 |
| Lean file | elaboration; `#check` of every declaration; `simp`, `rfl`, `aesop` on each theorem | `sorry` warnings only (15); binders as in the README, only `[DecidableEq E]` and an unused `[InnerProductSpace ℝ E]` of `IsDelaunay` dropped; no theorem closes | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | DelaunayTriangulations §§0.1–0.6 | yes, at its open head | yes | definitions identical |
| 2.3 | DelaunayTriangulations §2.2 | yes | yes: (A) ⇔ (D) for a triangulation in a plane | |
| 2.4 | DelaunayTriangulations §1.3 (and §0.2 in step (d)) | yes | yes: a nonempty, affinely independent, strongly Delaunay set is a face of every Delaunay triangulation; closed-ball definition | any dimension |
| 3.3 | DelaunayTriangulations §2.3 | yes | yes: the new edge is locally Delaunay | remark only |
| 3.4 | DelaunayTriangulations §§2.1–2.4 | yes | yes: existence, Delaunay lemma, flip lemma, bound `(#V).choose 2` | |
| 4.2 | DelaunayTriangulations §2.3 | yes | yes: the flipped complex triangulates `V` | |
| 4.3 | DelaunayTriangulations §§2.2–2.4 | yes | yes | |

- Source locators checked against the text: 14 in Bobenko–Springborn (arXiv v3: §1 at BS07 lines 44–73, Lemma 9 line 368, Rippa's Theorem lines 499–520, the comparison formula line 525, Theorem 15 and its proof lines 555–576, Definition 16 and Proposition 17 lines 583–613), 4 in Glickenstein (arXiv v1: Theorem 30 at Gli05 lines 1005–1016, Lemma 32 lines 1033–1045); all found where cited and supporting the statements as written.
- Library declarations opened at the pins: the 22 Mathlib names of the supplier contract (all resolve), the two Tau Ceti interpolation theorems in `TauCeti/Analysis/Convex/SimplicialComplex/Interpolation.lean`, and `TauCeti.Manifold.dirichletEnergyOn` (no factor `1/2`, needs `IsContinuousRiemannianBundle`).
- Cross-roadmap citations resolved: 7, all into DelaunayTriangulations at its open head. The three outside formalisations credited under "Prior formalization" were opened at the named commits and contain the named declarations; `cotWeight` there is a function on an abstract triangulated surface, a different signature.
- Automatic checks: all passed. Dependency check: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning.
- Downstream use: cotangent formula (Summary, 1.3), 5 clauses: plane → Mathlib; triangulation → DelaunayTriangulations §0.1; interpolant → 0.2 (existence: Tau Ceti); energy → 0.3; weights → 0.4.
- Downstream use: Delaunay ⇔ nonnegative interior weights (Summary, 2.3), 4 clauses: triangulation, Delaunay triangulation → DelaunayTriangulations §§0.1, 0.3; interior edge → 2.1; weights → 0.4.
- Downstream use: every Delaunay triangulation minimises the energy (Summary, 3.5), 4 clauses: triangulations → §0.1; energy → 0.3; a Delaunay minimiser → 3.4; every Delaunay triangulation → 2.4 with 1.3.

Overlap check: read DelaunayTriangulations, CombinatorialConvexPolytopes, UnimodularTriangulationsAndKnudsenMumfordWaterman; triangulations, Delaunay and strongly Delaunay sets and flips are shared with DelaunayTriangulations, which owns them and is cited; nothing else shared (GalerkinMethodsAndLagrangeFiniteElements on main states no cotangent formula).

Source independence: 17 passages compared with 2 sources, none shared; largest share BS07, 14 of 18 locators; contents compared with BS07 (§§1–3): independent, Layer 2 draws on its §§2 and 3, Layers 3 and 4 both on its §2, and 2.1, 2.4's route and 3.1 are not in it.

Research link: Layers 1–4 are the planar case of the results Bobenko–Springborn (2007) use to define the discrete Laplace–Beltrami operator: the cotangent formula (Duffin 1959), Rippa's theorem (1990) and Musin's harmonic index (1997), with Glickenstein (2005) as second witness; rests on BS07 §§1–3 as read.

## Not verifiable

- Duffin 1959, Rippa 1990, Musin 1997: cited second hand in the README and not opened; only what Bobenko–Springborn and Glickenstein report of them was checked.
- The journal version of Bobenko–Springborn (Discrete Comput. Geom. 38): not opened; the locators were checked in arXiv v3.

## Source issues

- **Error** in BS07 at the comparison formula after Rippa's Theorem, §2, p. 13 of arXiv v3: the source says the displayed product equals the difference of the energies of §1, which carry a factor `1/2`; it should be the difference of the integrals of `‖∇f‖²`, twice that (kite: `3/4`, not `3/8`); affects a stated result.
- **Error** in BS07 at Proposition 17 and the sentence before it, §3, p. 15 of arXiv v3: the source says all weights are nonnegative exactly for Delaunay triangulations; it should be the weights of interior edges, a boundary weight being `(cot α)/2 < 0` for an obtuse opposite angle (`−3/8` for the triangle `(0,0), (2,0), (1,1/2)`); affects a stated result.

## For the human reviewers

- Scope: README line 689 says "No consumer of these statements is declared"; the main source (Bobenko–Springborn, Discrete Comput. Geom. 2007) is refereed, the second (Glickenstein, arXiv:math/0508188v1) is cited as a preprint with no journal reference.
- Licence: `cotWeight` and `cotLaplacian` share their names with declarations of google-deepmind/formal-papers-2023 (Apache-2.0, README lines 694–699); opened at commit `07aeb630`: different carriers and statements, names only.
- Not tested: the only supplier, DelaunayTriangulations, is an open pull request; the seven repeated definitions and the cited §§0.2, 1.3, 2.1–2.4 agree with its head today and would drift if that head changes.
