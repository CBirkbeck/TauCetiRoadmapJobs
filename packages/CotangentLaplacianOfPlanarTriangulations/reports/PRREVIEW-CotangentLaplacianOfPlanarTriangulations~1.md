# Review of CotangentLaplacianOfPlanarTriangulations (pull request #6247 at 3e5e941)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the minimality theorems 3.5 and 4.3 are stated only for point sets with no four points on an empty circle, while both cited sources state them for every Delaunay triangulation, and the missing piece (the weights and the energy do not depend on which Delaunay triangulation is chosen) is exactly what the discrete Laplace–Beltrami operator of the main source rests on. Every statement, formula and Check that is in the text was recomputed and holds, and `Suggested.lean` elaborates. There are two small corrections and three format notes, none blocking; three facts are left for the human reviewers.

## R01 (P2) — Theorems 3.5 and 4.3 assume that no four points lie on an empty circle, but the sources state the minimality for every Delaunay triangulation, and the general statement is true

A reader who needs the theorem as the literature has it cannot get it from this roadmap: for a point set with four cocircular points (a grid, the unit square of the roadmap's own Checks) 3.5 and 4.3 say nothing about a given Delaunay triangulation, and 3.4 only produces some Delaunay minimiser. The Scope paragraph "Carriers and generality" (lines 574–579) records this as "not treated here". That leaves out the statement the main source is built on: Bobenko–Springborn need, for their discrete Laplace–Beltrami operator, that the weights do not depend on the choice of the Delaunay triangulation (BS07 lines 132–138 and 602–606), and they state the minimum of the energy and of the harmonic index for any Delaunay triangulation (after Rippa's Theorem, BS07 lines 510–520; Theorem 15, BS07 lines 558–563, "and hence for all of them"). Glickenstein's Theorem 30, which 3.4 cites, also concludes for every Delaunay triangulation (Gli05 lines 1014–1016).

The general statement holds. Instances computed with exact arithmetic: for `V = {(5,0), (3,4), (−3,4), (−4,−3), (0,−5)}` (all on the circle of radius 5, so all five fans are Delaunay) the five energies agree for each of 500 integer-valued `f`, and the harmonic index is `88/3` for every fan; for `V = {(0,0), (2,0), (2,2), (0,2), (3,1)}` the two Delaunay triangulations (one for each diagonal of the square) have the same energy for random `f` and harmonic index `24` both. The reason is already in the roadmap: when `{a, b}` and `{c, d}` are both Delaunay for `{a, b, c, d}`, 3.1 applied twice gives `r_a r_b = r_c r_d`, so the right side of 3.2 is `0`.

The smallest change: add a target saying that two Delaunay triangulations `D`, `D'` of `V` have `w_D(a, b) = w_{D'}(a, b)` for all `a ≠ b` in `V` (equivalently, by 1.3, the same energy for every `f`); then state 3.5 without the genericity hypothesis, and 4.3 as `harmonicIndex V D ≤ harmonicIndex V T` for every Delaunay `D`, with strict inequality when `T` is not Delaunay (run Lawson flips from `T` as in the present route; the last triangulation has the index of `D`). Both forms elaborate at the pins (written against the file's definitions: the weight equality with hypotheses `IsDelaunayTriangulation D V`, `IsDelaunayTriangulation D' V`, `a ≠ b`, and 3.5 with `hgen` deleted). One route for the new target is the one the Scope paragraph names: two Delaunay triangulations are joined by flips between Delaunay triangulations (flips inside the cocircular cells), and each such flip changes no energy by 3.1 and 3.2. That flip statement is about Delaunay triangulations and belongs with DelaunayTriangulations, Layer 2; as that roadmap is not on main, it is stated here in a section of its own with a sentence saying so. The present generic statements can stay as corollaries, and the route is the author's to choose.

## C01 — The supplier contract places `measureSpaceOfInnerProductSpace` in a file that does not declare it

In "From Mathlib" (line 615) the instance is given as `Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean`. At the pinned Mathlib it is declared in `Mathlib/MeasureTheory/Measure/Haar/OfBasis.lean` (`instance (priority := 100) measureSpaceOfInnerProductSpace`), and the file named in the README does not mention it. Replace the file name.

## C02 — The parenthesis of 2.3 reads as if Bobenko–Springborn's Proposition 17 were about interior edges

"(Bobenko–Springborn, Proposition 17, for surfaces with the interior edges; proved here.)" (line 285–286). The source's Proposition 17 says that all weights of a triangulation are nonnegative if and only if it is Delaunay, with the boundary weights `(cot α)/2` included (BS07 lines 594–597 and 612–613); it is the roadmap that restricts to edges of two triangles, and its Check shows why. Say so in the parenthesis, for instance "Proposition 17 states this for all weights; it holds for the weights of interior edges only, see the Check", so that a reader comparing the two does not look for the restriction in the source.

## N01 — "copied here byte for byte and to be replaced by those declarations"

The Scope paragraph (lines 559–560), the supplier contract (line 642) and the docstrings of the seven copied definitions describe what will happen to the file. A wording that stays true would be: the definitions are those of DelaunayTriangulations §§0.1–0.6, repeated so that the statements elaborate.

## N02 — The route of 2.2 rederives the pencil computation of DelaunayTriangulations

The formulas for `φ`, for the points strictly inside `C_t` and for `cot ∠ a x b = ±φ(x)/h` are items (i)–(iii) of the "Pencil computation" in the Conventions of DelaunayTriangulations. The *Needs:* line of 2.2 could name it and the route could shorten to the reduction to the plane `P` and the comparison `φ(d) ≤ φ(c)`.

## N03 — A comparison of the flat energy with Tau Ceti's Riemannian one would pin the normalisation

The Scope says that 0.3 has "the same normalisation" as `TauCeti.Manifold.dirichletEnergyOn`, and nothing in the layers ties the two. A Check or a target stating `dirichletEnergy S g = TauCeti.Manifold.dirichletEnergyOn 𝓘(ℝ, E) g S` (under the instance the Scope describes) would make the sentence testable. A suggestion only.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 copied definitions | the seven declarations against DelaunayTriangulations' Lean file at its open head | declarations identical line for line; only docstrings differ | agree | N01 |
| 0.3 energy | `A = x` on `{(0,0),(1,0),(0,1)}`; collinear triple | `1/2` both sides; `0` both sides | holds | none |
| 0.4 weights | unit square with diagonal | diagonal `0`, sides `1/2`; symmetric in `a`, `b` | Check true | none |
| 0.5 harmonic index | right triangle; kite, both diagonals | `8`; `26` and `14` | Checks true | none |
| 1.1 one triangle | right triangle `A = x`; `(0,0),(1,0),(2,0)`; `p = q` | `1/2 = 1/2`; angles `0, π, 0`, both `0`; angles `π/2, π/2, 0`, both `0` | holds, also degenerate | none |
| 1.2 bilinear formula | five fans of the pentagon, random integer `f`, `h` | polarised energy equals `∑ h(a)(Lf)(a)` exactly in all cases | holds | none |
| 1.3 cotangent formula | pentagon fans, indicator of `(0,0)`; square `f = xy` | `3385/2508`, `17/12` ×3, `579/440` on both sides; `1 = 1` | holds | none |
| 2.1 hinge lemma | route read: two triangles on one side share a half-disc at the midpoint | intersection would exceed `conv{a, b}` | route sound | none |
| 2.2 sign lemma | 6983 random integer configurations; kite both ways; `a = b` | (i) ⇔ (iii) in all; `−3/4, −3/4` fail, `3/4, 3/4` hold; `a = b`: all three true | holds | N02 |
| 2.3 weights and Delaunay | obtuse triangle; kite; five pentagon fans; collinear `V` | boundary `−3/8`; interior `−3/4` / `3/4`; interior weights `≥ 0` only for the Delaunay fan; vacuous and Delaunay | holds | C02 |
| 3.1 chord criterion | random configurations; kite; collinear control | equivalence in all; `1 ≤ 4`; control `1 ≤ 1` but not Delaunay | holds; hypothesis needed | none |
| 3.2 flip identity | 20000 random hinges (floating point); kite; Glickenstein's Φ with zero weights | max relative error `2·10⁻¹³`; `5/4 − 1/2 = 3/4`; Φ·A² reduces to the same product | holds for `∫‖∇g‖²` | none |
| 3.3 Rippa | kite flip; route: `x₀` from 2.1 twice | `1/2 ≤ 5/4`; denominators positive | holds | none |
| 3.4 existence of a Delaunay minimiser | pentagon, 2000 random `f`; `V = ∅`, collinear `V` | Delaunay fan least in all; energies `0` | holds | R01 |
| 3.5 generic minimality | pentagon: concyclic 4-sets; cocircular pentagon | only the set without `(2,5)`, centre `(2, 7/3)`, `r² = 85/9`, `64/9 < 85/9`; five fans equal energy | holds; too narrow | R01 |
| 4.1 index as energies | triangle; kite; five pentagon fans | `8`; `26 = 4·13/2`; `4∑E` equals index for each fan | holds | none |
| 4.2 Lawson flip lowers index | kite | `26 → 14`; indicator energies `1/2, 1/2, 5/4, 5/4` | holds | none |
| 4.3 strict minimality | pentagon; unit square; cocircular pentagon | `1447/55 < 302/11 < 263/9`; `16 = 16`; `88/3` five times | holds; too narrow | R01 |
| Lean file | elaboration; one-tactic probe; `#check` of 2.2, 3.1, 3.2 | `sorry` warnings only (14); `simp` and `rfl` close none of 14; binders as in the README | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | DelaunayTriangulations §§0.1–0.6 | yes, at its open head | yes | definitions identical |
| 2.3 | DelaunayTriangulations §2.2 | yes | yes: (A) ⇔ (D) for a triangulation in a plane | collinear `V` covered there |
| 3.3 | DelaunayTriangulations §2.3 | yes | yes: the new edge is locally Delaunay | used in the remark only |
| 3.4 | DelaunayTriangulations §§2.1–2.4 | yes | yes: existence, Delaunay lemma, flip lemma, bound `(#V).choose 2` | |
| 3.5 | DelaunayTriangulations §2.6 | yes | yes: same genericity hypothesis | |
| 4.2 | DelaunayTriangulations §2.3 | yes | yes: the flipped complex triangulates `V` | |
| 4.3 | DelaunayTriangulations §§2.2–2.4, 2.6 | yes | yes | |

- Source locators checked against the text: 12 in Bobenko–Springborn (arXiv v3), 3 in Glickenstein (arXiv v1); all found where cited.
- Library declarations opened at the pins: 20 Mathlib names of the supplier contract (one file name wrong, C01), 2 Tau Ceti interpolation theorems and `TauCeti.Manifold.dirichletEnergyOn`.
- Cross-roadmap citations resolved: 7, all into DelaunayTriangulations at its open head; GalerkinMethodsAndLagrangeFiniteElements is on main and states no cotangent formula.
- Automatic checks: all passed; dependency check `depcheck: 25 roadmaps, 100 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; no outside-folder change.
- Downstream use: cotangent formula (Summary, 1.3), 5 clauses: plane → Mathlib; triangulation → DelaunayTriangulations §0.1; interpolant → 0.2; energy → 0.3; weights → 0.4.
- Downstream use: Delaunay ⇔ nonnegative interior weights (Summary, 2.3), 4 clauses: triangulation, Delaunay triangulation → DelaunayTriangulations §§0.1, 0.3; interior edge → 2.1; weights → 0.4.
- Downstream use: Delaunay triangulations minimise the energy (Summary, sources), 4 clauses: triangulations → §0.1; energy → 0.3; a Delaunay minimiser → 3.4; every Delaunay triangulation → no provider outside generic `V` (R01).

Overlap check: read DelaunayTriangulations, CombinatorialConvexPolytopes, UnimodularTriangulationsAndKnudsenMumfordWaterman; triangulations, Delaunay edges and flips are shared with DelaunayTriangulations, which owns them and is cited; nothing else shared.

Source independence: 13 passages compared with 2 sources, none shared; largest share BS07, 12 of 15 locators; contents compared with BS07 (§§1–4): independent, Layer 2 draws on its §§2 and 3, Layers 3 and 4 both on its §2, and 2.1, 3.1 are not in it.

Research link: Layers 1–4 are the planar case of the results Bobenko–Springborn (2007) use to define the discrete Laplace–Beltrami operator: the cotangent formula (Duffin 1959), Rippa's theorem (1990) and Musin's harmonic index (1997), with Glickenstein (2005) as second witness; rests on BS07 §§1–3 as read.

## Not verifiable

- Duffin 1959, Rippa 1990, Musin 1997: cited second hand in the README and not opened; only what Bobenko–Springborn and Glickenstein report of them was checked.
- The journal version of Bobenko–Springborn (Discrete Comput. Geom. 38): not opened; the locators were checked in arXiv v3, and whether the journal numbering agrees was not tested.
- The three public formalisations named under "Prior formalization": not opened.

## Source issues

- **Error** in BS07 at the comparison formula after Rippa's Theorem, §2, p. 13 of arXiv v3: the source says the displayed product equals the difference of the energies of §1, which carry a factor `1/2`; it should be the difference of the integrals of `‖∇f‖²`, twice that (kite: `3/4`, not `3/8`); affects a stated result.
- **Error** in BS07 at Proposition 17 and the sentence before it, §3, p. 15 of arXiv v3: the source says all weights are nonnegative exactly for Delaunay triangulations; it should be the weights of interior edges, a boundary weight being `(cot α)/2 < 0` for an obtuse opposite angle (`−3/8` for the triangle `(0,0), (2,0), (1,1/2)`); affects a stated result.

## For the human reviewers

- Scope: README line 587 says "No consumer of these statements is declared"; the main source (Bobenko–Springborn, Discrete Comput. Geom. 2007) is refereed, the second (Glickenstein, arXiv:math/0508188v1) is cited as a preprint with no journal reference.
- Licence: `cotWeight` and `cotLaplacian` share their names with declarations of google-deepmind/formal-papers-2023 (Apache-2.0, named at README lines 592–596); that repository was not opened, so the statements were not compared.
- Not tested: the supplier DelaunayTriangulations is an open pull request by the same author; the seven copied definitions agree with its head today and would drift if that head changes.
