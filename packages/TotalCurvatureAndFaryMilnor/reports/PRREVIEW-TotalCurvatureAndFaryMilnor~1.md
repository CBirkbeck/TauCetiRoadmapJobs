# Review of TotalCurvatureAndFaryMilnor (pull request #3336 at d250d9f)

**Verdict:** accepted

**Summary.** Accepted: no finding. All twelve targets were recomputed on degenerate instances (n = 0, 1, 2, dimensions 0, 1, 2, collinear and repeated configurations, junk angles), every route was re-derived, every source locator was read in the three texts, and every cited Mathlib and Tau Ceti declaration was opened at the pins; nothing false was found. There are three small corrections (a hypothesis of 1.2 stronger than its route uses, 4.3 stated only for equally spaced vertices, the additivity step of 2.3 in dimension two) and three format notes, none blocking. Two points are left to the human reviewers: the prior Lean statement of Fáry–Milnor in another repository, and that the primary papers were cited through secondary sources.

## C01 — Fáry's angle inequality (1.2) holds for every `o` that is not a vertex; the hypothesis `o ∉ p.boundary ℝ` is stronger than the route uses

A user who has a point on an edge (for instance a crossing point of a projected diagram that lies on the polygon) cannot apply the statement, although it is true there. The route of 1.2 uses only `o ≠ p_i` (to apply the angle sum in the triangle `p_{i-1} p_i o`) and the triangle inequality for angles; nothing uses that `o` is off the open edges. Instance: the square `0, e₁, e₁ + e₂, e₂` with `o = e₁/2`, the midpoint of a side: the subtended angles are `π`, `arctan 2`, `2 arctan(1/2)`, `arctan 2`, with sum `2π`, and the total curvature is `2π`, so the inequality holds with equality.

The smallest change: replace the hypothesis in 1.2 (README line 108 and the Lean signature) by `∀ i, o ≠ p i`, and say that Petrunin–Stadler state it for `o` off the polygon. If the stronger hypothesis is kept on purpose, a sentence saying so would do.

## C02 — The limit theorem 4.3 is stated only for equally spaced vertices, while its source and its own route give every sequence of inscribed polygons with mesh tending to zero

Sullivan's Proposition 3.1 (p. 8), which 4.3 cites, is for any inscribed polygons `P_k` with `Mesh(P_k) → 0`. The route of 4.3 does not use equal spacing: the upper bound is 4.2, which already takes arbitrary increasing times, and the lower bound uses on each interval only its own midpoint and length (the estimate `‖c_k − h_k γ'(μ_k)‖ ≤ h_k² ω(h_k)`) and a Riemann sum of `‖T'‖`, which converges for any partitions with mesh tending to zero. A consumer who needs the supremum form (total curvature in Milnor's sense equals `∫ κ ds`) or polygons at other times gets it only from the general form.

A possible repair: state 4.3 for a sequence of strictly increasing `t^{(k)} : Fin n_k → ℝ` in one period with mesh (including the closing gap `t_0 + L − t_{n−1}`) tending to zero, and keep `Polygon.inscribed γ L m` as its special case; or keep the statement and add the sentence that the route gives the general form.

## C03 — In 2.3 the additivity step is phrased through a "planar convex arc", which in dimension two is not what the projection gives

In the route of 2.3 (lines 269–272) the projected arc is said to be, for almost every `u`, a planar convex arc. When `dim E = 2` the image lies in the line `u⊥` for every `u`, so the projection is never injective on the plane of the arc and an implementer who formalises "the image is again a convex planar arc" is stuck in exactly the lowest dimension the theorem allows. The additivity is nevertheless true there: if `b` is a nonnegative combination of `a` and `c`, then `πᵤ b` is a nonnegative combination of `πᵤ a` and `πᵤ c`, and `InnerProductGeometry.angle_eq_angle_add_add_angle_add_of_mem_span` gives `∠(πᵤ a, πᵤ c) = ∠(πᵤ a, πᵤ b) + ∠(πᵤ b, πᵤ c)` whenever `πᵤ b ≠ 0` (on a line: `0 + 0 = 0` or `π + 0 = π`); for `α + β = π` the two sides are both `π`.

The smallest change: say that additivity holds because a linear map carries the cone of `a, c` into the cone of their images, cite that Mathlib lemma in the route, and add it to the `*Needs:*` line of 2.3.

## N01 — The prior-formalization paragraph narrates a search

"read at commit cdbb4b9", "found", "read at their default branches" (Scope and ownership, lines 526–552) describe when and how the text was written. A timeless form states what each named file contains and how the statements here differ; the list of repositories that contain nothing belongs in the pull request description, where it already is.

## N02 — Three locator slips of form

The remark on loops in a line that 2.1 cites "after" Sullivan's Proposition 4.1 is on p. 11, not p. 10. The reference list gives Sullivan, Lemma 4.2 and Petrunin–Zamora Barrera, Observation 3.10 and Theorem 3.11, which no layer cites. The `*Needs:*` line of 4.3 names "uniform continuity on compact sets" in words; the declaration is `IsCompact.uniformContinuousOn_of_continuous`.

## N03 — Two section comments of the Lean file differ from the README's layer titles

"Layer 2: height functions and projections" and "Layer 4: closed curves" in `Suggested.lean` against "Layer 2: heights, projections and Fenchel's theorem" and "Layer 4: closed curves and smooth knots".

## Questions for the author

- The README describes the benchmark statement in atlas-lean as for analytic curves (`ContDiff ℝ ⊤`). The lean-eval page of the same problem describes a smooth, regular, `2π`-periodic curve. Is `⊤` there the top of `ℕ∞` (smooth) or of `ℕ∞ω` (analytic) at that repository's Mathlib? I read the lean-eval page only, not the atlas-lean file, so could not settle it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 inserting a vertex | n=0,1 (vacuous: no `i`, or no nondegenerate 1-gon); 2-gon `(0,e₁)` + `e₂`; `c` on the line outside the edge `(0,1)`, `c=2` | 2-gon `2π`; triangle `π/2+3π/4+3π/4=2π`; collinear `(0,2,1)`: `π+0+π=2π` | `2π ≤ 2π` holds; route's three inequalities rederived, n=2 case `u=x=a−b` | none |
| 1.2 Fáry angle inequality | n=0 (`0≤0`); 2-gon `(−e₁,e₁)`, `o=e₂`; `(0,1)`, `o=2` in ℝ; square, `o` centre; square, `o=e₁/2` | `π ≤ 2π`; `0 ≤ 2π`; `2π ≤ 2π`; `π+2arctan2+2arctan(1/2)=2π ≤ 2π` | holds; telescoping `φ_i ≥ ψ_i+θ_{i−1}−θ_i` rederived | C01 |
| 1.3 DNA inequality | n=0 excluded by `NeZero` (`0<0` false); n=1 vacuous; 2-gon `(−e₁,e₁)`; regular m-gon; `(0,4e₁)` outside ball; a vertex at `o`; a vertex with zero turning | `4 < 2π`; `2m sin(π/m) < 2π`; `8 > 2π`; `‖s_i−s_{i−1}‖=0 ≤ φ_i`; `ω=|π−α−β| ≤ φ_i` both cases | holds; strictness from one `φ_i>0` | none |
| 2.1 Milnor's formula | `E=0` (forces n=0: `0=0`); `E=ℝ`, `(0,1,0,1)`; 2-gon `(0,e₁)`; square in ℝ² | `4π = 2π·2`; `2π = 2π·1`; square: count 1 a.e., `2π`; sector opening `π−∠(a,−b)=∠(a,b)` | holds; constant `π` instead of `2π` gives `π ≠ 2π` on the 2-gon | none |
| 2.2 Fenchel and equality | 2-gon (`2π`, not simple); triangle; square in ℝ³; triangle twice (n=6); collinear quadrangle `0,1,2,3`; reflex quadrangle `(0,0),(1,0),(2,1),(2,−1)`; `0,1,−1,(0,1)` | `2π`; `2π`; `4π` with `IsConvexPlanar` true and not simple; `0+0+π+π=2π`; reflex `>2π`; `π+3π/4+3π/4+π/2=3π` | inequality and both directions of the iff hold for simple polygons | none |
| 2.3 Fáry projection formula | `E=ℝ`, `(0,1)` (excluded); square in ℝ²; cone additivity on a line | dim 1: right side `π/2+π/2=π ≠ 2π`; square: two reversals, `2π`; `0+0=0`, `π+0=π` | holds for `finrank ≥ 2`; hypothesis needed | C03 |
| 3.1 unknotting criterion | n=3 (`q=p`); n=4; `u=0` (injectivity fails); three highest collinear; `x` higher or lower than `z` | run `x,y,z` consecutive; edge `[z,v]∩D={z}` in each of the three side cases; collinear case is Tau Ceti's `subdivide` | holds in any real inner product space; matches `Polygon.IsDeltaMove` (affinely independent, other edges meet `D` in `{x,z}`) | none |
| 3.2 Fáry–Milnor, polygons | dim 0, 1 (no simple polygon: `3 ≤ n`, collinear edges overlap); dim 2; convex polygon | `∫ count = tc/2π < 2`, count `≥ 1` a.e., so `{count=1}` has positive measure | holds | none |
| 4.1 hemisphere lemma | `a>b` (vacuous); `a=b` (`z=γ a`); dim 1 (constant); great circle (length `2π`); half great circle not closed | `∠(x,y) ≤ ℓ < π`; `ρ(r)=2⟪r,z⟫z−r=−r`; `2ℓ ≥ 2π` contradiction | holds in any inner product space; both negative controls fail as stated | none |
| 4.2 inscribed ≤ curve | `L ≤ 0` (excluded by `t 0 < t 0 + L`); n=1 (vacuous); circle radius r; double period | corners `π−α`, `π−β`; `∫ ≥ α+β`; circle `2π ≤ 2π`; `∫‖γ''‖ = 2πr` | holds; regrouping `Σ(α_i+β_{i+1})` over arcs with `t_n=t_0+L` checked | none |
| 4.3 limit | circle, m=0,1,2,≥3; circle traversed twice over `L=2π`, m odd and even | `0`, `π/2` (junk), `2π`, `2π`; star `{m/2}`: `m·4π/m=4π`; doubled j-gon: `2j·2π/j=4π` | holds; estimates `h²ω(h)`, `2hω/v₀`, `4Lω/v₀` rederived | C02 |
| 4.4 Fáry–Milnor, smooth | dim 0, 1 (no embedding); dim 2; `k=2,…,ω`; composition order of isotopies | `(Φ₁.trans Φ₂).final = Φ₂.final ∘ Φ₁.final` at the pin; inscribed polygon's times `k·2π/m` satisfy 4.2 | holds; Tau Ceti lemmas need only `1 ≤ k` | none |
| `turningAngle`, `totalCurvature` | zero edge vector; `(0,1,0,1)` in ℝ | junk `π/2`; `4π` | definitions as README | none |
| `IsConvexPlanar` | square (true); triangle twice (true); 2-gon in ℝ (false: no plane); reflex quadrangle (false) | as listed | separates convex from reflex; needs simplicity for the iff, as stated | none |
| `curveTotalCurvature` | circle radius r | `2π` for all r; variant `∫‖γ''‖` gives `2πr` | is `∫ κ ds` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | GeometricTopology (knots, ambient isotopy, invariants) | yes, on main | yes | not a supplier; no `*Needs:*` line cites a roadmap |
| Scope and ownership | MeanWidthAndCauchyFormulas 4.1 | yes, on main, "Crofton's formula for curves" | yes | named as analogue, not used |
| Scope and ownership | RiemannianGeometry R4.9.6a | yes, on main | yes: it owns the closed Fenchel inequality in `ℝ³` and an endpoint-tangent turning bound | neither is a target here |

- Source locators checked against the text: 22 of 22 (Sullivan 7, Petrunin–Zamora Barrera 8, Petrunin–Stadler 7); all theorem numbers and printed pages agree, except the p. 10/11 slip of N02.
- Library declarations opened at the pins: 13 in Mathlib (`Mathlib/Geometry/Polygon/Basic.lean`, `Mathlib/Geometry/Euclidean/Angle/Unoriented/TriangleInequality.lean`, `Mathlib/Geometry/Euclidean/Triangle.lean`, `Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`, `Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean`, `Mathlib/Topology/EMetricSpace/BoundedVariation.lean`, `VariationOnFromTo.lean`, `Mathlib/Geometry/Manifold/Instances/Sphere.lean`, `Mathlib/Geometry/Manifold/ContMDiff/NormedSpace.lean`) and 17 in Tau Ceti (`TauCeti/Geometry/Polygon/{Basic,Simple,DeltaMove,AmbientIsotopy,Inscribed}.lean`, `TauCeti/KnotTheory/InscribedPolygon.lean`, `TauCeti/Topology/Homotopy/Isotopy/Basic.lean`, `TauCeti/Probability/Distributions/Uniform/Sphere/Basic.lean`, `TauCeti/Analysis/Calculus/MetricVariation.lean`, `TauCeti/Geometry/Manifold/Instances/Sphere.lean`); all exist with the hypotheses the README states.
- Duplication by object: no total curvature of polygons or space curves, turning angle, Fenchel or Fáry–Milnor statement in the pinned Mathlib or Tau Ceti, in the roadmaps on main, or at the open heads searched.
- Cross-roadmap citations resolved: 3 of 3 (table above). Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` at the pins: 12 `sorry` warnings, nothing else; no `set_option`, no sorry'd data.
- One-tactic probe on a copy of the file: `simp` and `rfl` each fail on all 12 theorems. `#check @name` for all 18 declarations: each elaborated type agrees with its README statement; no section variable is lost (`FiniteDimensional`, `MeasurableSpace`, `BorelSpace`, `NeZero n` are in the signatures that need them).
- Headline theorems (2.1 with 2.3, 2.2, 3.2, 4.4) are all stated in `Suggested.lean`; none is declared not statable.
- Downstream use: Fáry–Milnor for smooth knots (README summary, 4.4), 5 clauses: `C^k` embedding of the circle → Tau Ceti `SmoothEmbedding`; `k ≥ 2` → hypothesis; total curvature → `curveTotalCurvature` (4.1 definitions); finite dimension → instance; ambient isotopy onto a triangle → Tau Ceti `AmbientIsotopy`, `SimplePolygon`. Downstream use: Fáry–Milnor for polygonal knots (3.2), 3 clauses: polygonal knot → `TauCeti.SimplePolygon ℝ E`; `totalCurvature < 4π` → 1.1 definitions; trivial → `CombinatoriallyEquivalent` to a 3-vertex polygon. Downstream use: Milnor's formula (2.1), 4 clauses: polygon with nondegenerate edges → Mathlib; count of maxima → `heightMaxCount`; uniform law → `uniformSphereMeasure`; constant `2π` → Check on the 2-gon.

Overlap check: read MapProjections, DelaunayTriangulations, BodiesOfConstantWidth, MeanWidthAndCauchyFormulas, GeometricMeasureTheory (the third list is empty); nothing shared. MeanWidthAndCauchyFormulas owns Crofton's formula for length (its 4.1), which this roadmap names and does not use.

Source independence: 12 passages compared with 3 sources (statements of 1.1, 4.1 and 4.3, the routes of 1.2, 1.3, 2.2, 2.3, 3.1, 4.1, 4.2, two docstrings), none shared beyond seven consecutive words of a forced statement; largest share PetruninZamora, 8 of 22 locators; contents compared with PetruninZamora (Chapters 2–4, sections A–F of Chapter 4): independent, its results are spread over Layers 1, 2 and 4 in another order.

Research link: The headline targets are Milnor (1950) and Fáry (1949), with Fenchel (1929) and Borsuk (1947); Sullivan (2008) §§2–4 places them in the theory of curves of finite total curvature and names later work using them (Denne's alternating quadrisecants, second hulls, knots in CAT(0) spaces). Rests on Sullivan's text, which was read.

## Not verifiable

- The contents of the atlas-lean files and of the other repositories named in the prior-formalization paragraph: not opened; only the lean-eval problem page was read, and it agrees with the README's description except for the smoothness class (see the question) and names no submitter.
- Milnor 1950, Fáry 1949, Fenchel 1929, Borsuk 1947: not read; the README attributes them through Sullivan and Petrunin–Stadler, whose attributions were read (Sullivan, Lemma 2.1 and §4).
- The page numbers of the published versions (Birkhäuser volume, Monthly): the locators were checked against the arXiv versions the README cites.

## Source issues

- **Error** in PetruninZamora at Theorem 4.9 (proof), p. 45: the source says each external angle strictly exceeds the corresponding distance between consecutive apexes; it should be a weak inequality for each index, strict for at least one, since both vanish at a vertex with zero external angle; affects the proof.

## For the human reviewers

- **Licence.** A `theorem_wanted` statement of Fáry–Milnor exists in facebookresearch/atlas-lean (Apache-2.0 per the README, lines 529–540) and as the lean-eval problem `fary_milnor`. The statements here differ in carrier and hypotheses; only the definition name `totalCurvature` coincides. The atlas-lean file was not opened.
- **Scope.** The three sources read are expository (a survey chapter, an arXiv textbook, a Monthly article); the refereed primary papers (Milnor, Ann. of Math. 1950; Fáry 1949; Fenchel 1929; Borsuk 1947) are cited through them and were not read.
