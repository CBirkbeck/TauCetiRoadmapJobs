Verdict: design
Name: DiscreteAndEuclideanGeometryDictionary
Base: none
Owner: none

## Scope

This is a dictionary roadmap for discrete and Euclidean geometry. It states the definitions that recent papers use to state their main theorems, each with a few Checks that test the definition (computed values, degenerate cases, agreement with a familiar or library notion, non-examples). It states no theorem of a paper. In particular it states none of the following, which are cited by name where a definition leans on them and otherwise left out:

- Fuss's and Poncelet's relations for bicentric polygons, and Pitot's converse (a convex quadrilateral with equal sums of opposite sides has an incircle);
- the periodic tiling conjecture and its counterexample, Fuglede's conjecture and the Lev–Matolcsi theorem, Voronoi's conjecture;
- the Minkowski–Venkov–McMullen characterisation of parallelohedra and the existence and uniqueness of the face-to-face tiling;
- the Grishukhin / Dutour Sikirić–Grishukhin–Magazinov criterion for free directions;
- Meyer's theorems, the Lev–Olevskii and Lagarias results on Fourier quasicrystals, and the Björklund–Hartnick equivalence of the two definitions of hyperuniformity;
- the Descartes circle theorem beyond what a Check needs, the local–global conjecture and its failure, Bourgain–Kontorovich, and the counting theorems for packings;
- Laman's theorem, the theorem that the generic rigidity matroid does not depend on the generic placement (cited, see 6.3), and global rigidity;
- Born's problem and its solution, and every lattice-energy minimisation theorem.

**What no roadmap owns today.** `roadmaps grep` over main and every open roadmap pull request, the board's packages, Mathlib and Tau Ceti at the pins give no owner for any of the 32 filed definitions:

- no match anywhere for "Apollonian", "Descartes quadruple/configuration", "Soddy", "hyperuniform", "stealthy", "parallelohedr", "Voronoi conjecture", "translational til", "periodic tiling", "rigidity matroid", "rigidity matrix", "generically rigid", "Born's problem", "ionic", "charge distribution", "hypocycloid", "deltoid", "astroid", "bicentric", "tangential quadrilateral";
- "autocorrelation" only for stationary time series and Gowers norms; "diffraction" only for time-harmonic scattering; "aperiodic" only for Markov chains, words and ergodic theory; "isosceles", "incircle" and "regular polygon" only as words inside other roadmaps' proofs and Checks (RulerAndCompassConstructions Layer 2 constructs the vertex e^{2πi/n}, not the polygon);
- the triangle, polygon and sphere notions that exist are Mathlib's and are cited (Suppliers).

**Owners that exist and are cited, not restated.** Each is cited by section or declaration:

- Mathlib: triangles `Affine.Triangle`, `Affine.Simplex.Equilateral`, `Affine.Simplex.Regular`, `Affine.Simplex.AcuteAngled`, unoriented angles `EuclideanGeometry.angle`, the insphere `Affine.Simplex.insphere`/`inradius`, spheres `EuclideanGeometry.Sphere` with `Sphere.IsTangent` (tangent affine subspace), `Sphere.IsExtTangent`, `Sphere.IsIntTangent`, `EuclideanGeometry.Cospherical`/`Concyclic`, polygons `Polygon P n` with `Polygon.edgeSet`/`boundary`, the Riemann sphere `OnePoint ℂ` with the Möbius action `OnePoint.instGLAction` of `GL (Fin 2) ℂ`, lattices (`IsZLattice`, `ZLattice.covolume`), Haar and Lebesgue measure, Schwartz functions, tempered distributions with their Fourier transform (`TemperedDistribution`, `MeasureTheory.Measure.toTemperedDistribution`) and support (`dsupport`), matroids (`Matroid`, `IndepMatroid`, `Matroid.eRk`), `AlgebraicIndependent`, `SimpleGraph`.
- Tau Ceti: simple polygons `Polygon.IsSimple`, the dual lattice `ZLattice.dual`, Poisson summation `SchwartzMap.tsum_eq_tsum_dual_fourier`, completely monotone functions on [0, ∞) `TauCeti.IsCompletelyMonotone` with Bernstein's theorem `TauCeti.exists_representsLaplace_of_isCompletelyMonotone`.
- Roadmaps on main: LatticePackingsAndPerfectForms §3.1 (the Voronoi cell `voronoiCell A` of `ℤⁿ` for a positive definite form A); ThetaSeries Conventions 1 and 4 (lattices, the dual lattice) and §1.1 (Poisson summation over a full lattice); SpatialPointProcessFoundations §§1.1–1.2 (locally finite measures, point measures, the vague topology); SpecialFunctionsTheta §1.1 (θ₄); TuttePolynomialAndArrangements §4.1 (the cycle matroid `IsGraphicMatroid`); EllipticIntegrals §8.1 (the modulus e = √(1 − b²/a²) of the ellipse γ(t) = a cos t + i b sin t).
- Open roadmap pull requests (none is in the merge order, so they are cited in agreement remarks only, never in a Needs line; see Risks): CombinatorialConvexPolytopes (#4859; Conventions: `IsConvexPolytope`, faces as exposed sets, `IsFacet`); BodiesOfConstantWidth (#3360; Conventions: `regularReuleauxVertex n w`); SwitchingGamesForestCountsAndBracedGrids (#3461; Conventions and §4.0: planar frameworks, `infFlexes p bar`, `IsInfRigid`); GradedPosetsAndGeometricLattices (#6060; §2.4: `IsLinearMatroid`, the linear matroid of a finite family of vectors).

**Owners named in the filed text that do not exist or are misnamed.**

- "EllipsoidalFiguresOfEquilibrium Conventions (pr 3455)", named as a consumer of 1.9: pull request #3455 was closed without merging on 2026-12-17. No roadmap of that name exists on main or in an open pull request; the consumer is dropped.
- "EllipticIntegrals 8.1", named as a consumer: EllipticIntegrals is on main and cannot consume a later roadmap. 1.9 cites it in an agreement Check instead.
- "KleinianGroups §0.1 (Möbius action of PSL(2, ℂ))": KleinianGroups §0.1 is the action on hyperbolic 3-space `ℍ³`, not on the Riemann sphere. The action on circles of the sphere that Layer 5 needs is Mathlib's `OnePoint.instGLAction` (`GL (Fin 2) ℂ` acting on `OnePoint ℂ`). KleinianGroups is not a supplier.
- "Centrally symmetric set (CombinatorialConvexPolytopes)": CombinatorialConvexPolytopes defines no such notion. Central symmetry is one line and is stated in 3.1.
- "Translational tiling (TranslationalTilings)", "Periodic set (TranslationalTilings)", "Apollonian circle packing (ApollonianCirclePackings)": no roadmap of these names exists; the names refer to this roadmap's own sections 2.1, 2.2 and 5.4.
- "Hyperuniform point set (another entry of the list)": the filed list has no such entry. The rule "no gaps" makes it a section of this roadmap (4.4).
- "MatroidOptimization (matroid rank functions)", "AlmostPeriodicityAndBohrSets (Layer 8)", "ConformalMapping (Möbius maps of the disc; univalent maps of the exterior disc)", "Mathlib Hausdorff distance": no definition below needs them. Rank functions are Mathlib's `Matroid.eRk`; the univalence of the hypocycloid map is a Check proved directly (1.9). They are not suppliers.

**Generality.** Each section states the widest setting its sources and the library need.

- **Triangles and circles** live in any Euclidean affine space (Mathlib's `[NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]`); a triangle spans a plane, and the papers' plane is the case `finrank ℝ V = 2`.
- **Polygons, rectangles, ellipses and hypocycloids** live in a Euclidean plane (`finrank ℝ V = 2`), or in `ℂ` where the papers use complex coordinates (regular polygons, hypocycloids, generalised circles). All positions, sizes and orientations are allowed; incircles are defined for convex n-gons of every n ≥ 3, not only for the papers' quadrilaterals.
- **Tilings and periodicity** are stated for every abelian group (discrete form) and for every locally compact abelian group with a Haar measure (measurable form, tiles of positive finite measure; GT24 takes bounded tiles in ℝᵈ, a special case).
- **Parallelohedra** live in a finite-dimensional real vector space (an affine notion; ℝᵈ in the sources). Only "affinely Voronoi" uses an inner product.
- **Point sets** are locally finite subsets of ℝᵈ, every d ≥ 1, as simple point measures of SpatialPointProcessFoundations §1.1. Autocorrelation and diffraction are stated for such sets, as in AKKV25; weighted Dirac combs are left to a consumer.
- **Circles** are generalised circles of the Riemann sphere `OnePoint ℂ`, oriented by a choice of interior.
- **Frameworks** are placements in ℝᵈ, every d ≥ 1, of finite simple graphs on any finite vertex type.
- **Charge distributions** live on full-rank lattices of ℝᵈ, every d ≥ 1; the papers' case is d = 2.

**Out of scope.** Convex polytopes as such (CombinatorialConvexPolytopes), polygonal billiards (MathematicalBilliards), random point processes (SpatialPointProcessFoundations and its consumers), lattices, perfect forms and their invariants (LatticePackingsAndPerfectForms), Kleinian groups and their limit sets (KleinianGroups, GeometricallyFiniteKleinianGroups), planar frameworks and braced grids (SwitchingGamesForestCountsAndBracedGrids), planar linkages (PlanarLinkagesAndPolygonSpaces), Coulomb and Riesz gases (CoulombAndRieszGases), theta series (ThetaSeries), Fourier quasicrystals (a consumer may define them from 4.2–4.3), Delone and Meyer sets.

**Layers.** Seven layers, in the order of construction. The filed text has five; its Layer 2 holds three subjects with separate dependencies (tilings, polytopes that tile, and the diffraction of point sets), so it is split into Layers 2–4:

- Layer 1: triangles, polygons and plane curves.
- Layer 2: translational tilings and periodicity.
- Layer 3: parallelohedra.
- Layer 4: density, autocorrelation and diffraction of point sets.
- Layer 5: Descartes configurations and Apollonian circle packings.
- Layer 6: bar-joint frameworks and generic rigidity.
- Layer 7: periodic charge distributions and the energy of ionic crystals.

The filed order of Layer 3 (Apollonian packing, Apollonian group, integral packing, missing curvature, oriented curvature, Descartes quadruple) puts the packing before the bends and quadruples it is built from. Layer 5 below reverses this: bends (5.1), Descartes quadruples (5.2), Descartes configurations (5.3), packings (5.4), the group (5.5), integrality (5.6), missing curvatures (5.7).

Four supporting sections are added under the rule "no gaps": 1.6 (convex polygon), 3.1 (convex polytopes, facets, vertex barycentres, central symmetry), 4.4 (hyperuniform point set) and 5.3 (Descartes configuration). With the 32 filed definitions this makes 36 sections.

**Section numbering and Lean.** Each definition below is one numbered section with its own Needs line, so that a consumer can cite it alone. The numbering is a proposal; the design fixes it. `Suggested.lean` declares the definitions the pinned libraries can express and the short Checks as statements; what is statable is listed under Risks.

## Final targets

Thirty-six sections in seven layers. Each is one definition with its Checks; nothing below is a theorem of a paper. "Source" gives the locator in the fetched copy named under Sources (printed page numbers of that copy). "Needs" names only roadmaps on main, Mathlib, Tau Ceti and earlier sections of this roadmap; open pull requests appear only in agreement remarks (Risks).

Conventions for the whole roadmap. P is a Euclidean affine space over a finite-dimensional real inner product space V (Mathlib's `[NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]`); a Euclidean plane is the case `finrank ℝ V = 2`. ∠ is Mathlib's unoriented angle `EuclideanGeometry.angle`, with values in [0, π]. ℝᵈ is `EuclideanSpace ℝ (Fin d)`, B_R(x) the open ball, vol Lebesgue measure. A lattice of ℝᵈ is `L : Submodule ℤ (EuclideanSpace ℝ (Fin d))` with `[DiscreteTopology L] [IsZLattice ℝ L]` (ThetaSeries Convention 1), covol(L) its `ZLattice.covolume` and L* its dual `ZLattice.dual` (ThetaSeries Convention 4). The Fourier transform is Mathlib's, 𝓕φ(ξ) = ∫ φ(x) e^{−2πi⟨x, ξ⟩} dx.

**Layer 1. Triangles, polygons and plane curves.**

### 1.1 Isosceles triangle

- Definition. A triangle t (Mathlib `Affine.Triangle ℝ P`: three affinely independent points t₀, t₁, t₂, in a Euclidean affine space of any dimension) is isosceles with apex i if dist(t_i, t_j) = dist(t_i, t_k), where j, k are the two other indices; it is isosceles if it is isosceles with some apex. When exactly two side lengths are equal the apex is unique; then the apex angle is ∠ t_j t_i t_k, the base is the segment [t_j, t_k], the legs are [t_i, t_j] and [t_i, t_k], and the symmetry of t is the reflection in the hyperplane bisecting the base perpendicularly (in a plane: the line through t_i and the midpoint of the base).
- Source. CGY26 §1, p. 3 (isosceles triangles and their apex angle; CGY26 treat a triangle as the open region it bounds, which this roadmap identifies with its vertex triple).
- Checks. (1) (0, 0), (2, 0), (1, 3) is isosceles with apex (1, 3), legs √10, base [(0, 0), (2, 0)] and symmetry axis x = 1. (2) An equilateral triangle (Mathlib `Affine.Simplex.Equilateral`) is isosceles with every vertex as apex, so it has no distinguished apex; the 3-4-5 triangle is not isosceles. (3) For a triangle isosceles with apex i, the reflection in the perpendicular bisector of [t_j, t_k] fixes t_i and swaps t_j and t_k; the base angles are equal (Mathlib `EuclideanGeometry.angle_eq_angle_of_dist_eq`).
- Needs: Mathlib `Affine.Triangle`, `dist`, `EuclideanGeometry.angle`, `Affine.Simplex.Equilateral`, `EuclideanGeometry.angle_eq_angle_of_dist_eq`.

### 1.2 Obtuse triangle

- Definition. A triangle t is obtuse at the vertex i if ∠ t_j t_i t_k > π/2, right at i if this angle equals π/2, and obtuse if it is obtuse at some vertex.
- Source. JM20 §1, p. 1, and Theorem 13.4 (arXiv v4: obtuse triangles have no interior critical point of a second Neumann eigenfunction); the erratum (arXiv v5, Theorem 4.1) treats obtuse and right triangles separately.
- Checks. (1) (0, 0), (1, 0), (−1, 1) is obtuse at (0, 0), with angle 3π/4. (2) With c the side opposite the vertex C, the triangle is obtuse at C exactly when a² + b² < c² (Mathlib `EuclideanGeometry.law_cos`): the triangle with sides 2, 3, 4 is obtuse, 4 + 9 < 16. (3) A triangle is obtuse at no more than one vertex (Mathlib `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`), and every triangle is exactly one of acute (Mathlib `Affine.Simplex.AcuteAngled`: all angles < π/2), right at one vertex, or obtuse; the 3-4-5 triangle is right and the equilateral triangle acute (Mathlib `Affine.Simplex.Equilateral.acuteAngled`).
- Needs: Mathlib `EuclideanGeometry.angle`, `EuclideanGeometry.law_cos`, `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`, `Affine.Simplex.AcuteAngled`.

### 1.3 Subequilateral and superequilateral triangles

- Definition. A triangle that is isosceles with apex i (1.1) and not equilateral is subequilateral if its apex angle is less than π/3 and superequilateral if it is greater than π/3. Equivalently (Check 3), its base is shorter, respectively longer, than its legs. The equilateral triangle is neither.
- Source. CGY26 §1, p. 3.
- Checks. (1) (0, 0), (1, 0), (0, 1) is superequilateral: apex (0, 0), apex angle π/2, base √2 > 1. (2) (0, 0), (2, 0), (1, 3) is subequilateral: its legs √10 exceed its base 2. (3) With legs ℓ and apex angle θ, base² = 2ℓ²(1 − cos θ), which exceeds ℓ² exactly when cos θ < 1/2, that is θ > π/3; at θ = π/3 all sides are equal.
- Needs: §1.1.

### 1.4 Regular polygon

- Definition. In the plane ℂ, for n ≥ 1, a centre c ∈ ℂ, a circumradius r > 0 and a phase φ ∈ ℝ, the regular vertex family is v_{c,r,φ}(j) = c + r e^{iφ} ω^j for j ∈ ℤ/n, with ω = e^{2πi/n}. For n ≥ 3, a regular n-gon is a Mathlib polygon `Polygon ℂ n` whose vertex family is j ↦ v_{c,r,φ}(j) or j ↦ v_{c,r,φ}(−j) (either orientation) for some (c, r, φ). Its vertex set is the orbit of c + r e^{iφ} under the rotations about c through multiples of 2π/n.
- Source. GL26 §1, pp. 1–2 (regular n-gons inscribed in curves, pairs of concentric regular n-gons, and pinwheels built from them).
- Checks. (1) n = 4, c = 0, r = 1, φ = π/4 gives (±1 ± i)/√2, a square of side √2. (2) The side length is 2r sin(π/n): r for n = 6 and r√3 for n = 3. (3) z ↦ az + b (a ≠ 0) maps the family with data (c, r, φ) to the one with data (ac + b, abs(a)·r, φ + arg a). (4) A regular 3-gon is an equilateral triangle (Mathlib `Affine.Simplex.Equilateral`), and every equilateral triangle in ℂ is a regular 3-gon. (5) The vertices of a non-square rectangle (1.5) are not the vertex set of a regular 4-gon: the rotation by π/2 about the centre does not preserve them.
- Agreement remark. BodiesOfConstantWidth (open pull request #3360, Conventions) writes `regularReuleauxVertex n w k = ρ e^{2πik/n}` with ρ = w/(2 cos(π/(2n))); this is the regular vertex family with c = 0, φ = 0, r = ρ.
- Needs: Mathlib `Complex.exp`, `Polygon`, `Affine.Simplex.Equilateral`.

### 1.5 Rectangle

- Definition. In a Euclidean plane, a rectangle is given by a centre c ∈ P, an orthonormal pair (e, e′) of V and side lengths a ≥ b > 0: the open rectangle is {c + s e + t e′ : abs(s) < a/2, abs(t) < b/2} and the closed rectangle uses ≤. Its aspect ratio is a/b ≥ 1, and for a > b its direction is the line ℝe of its long sides (undefined for squares). The filed text calls a/b the eccentricity; it is renamed so that "eccentricity" keeps its meaning for ellipses (1.10).
- Source. Hag26 §2, p. 3 (open rectangles of the plane whose longest side points in a given direction, in the definition of a directional maximal operator).
- Checks. (1) c = 0, e = (1, 0), a = 2, b = 1 gives (−1, 1) × (−1/2, 1/2), of area 2 and aspect ratio 2. (2) (−e, e′) gives the same set, and for a = b so does (e′, −e): the direction is a line, undefined for squares. (3) Isometries map rectangles to rectangles with the same a and b, while the linear map diag(2, 1) maps the square with e = (1, 1)/√2 to a rhombus that is not a rectangle. (4) The closed rectangle is the convex hull of its four vertices c ± (a/2)e ± (b/2)e′, which lie on the circle of radius √(a² + b²)/2 about c.
- Needs: Mathlib `Orthonormal`, `AffineIsometryEquiv`, `convexHull`.

### 1.6 Convex polygon (supporting)

- Definition. For n ≥ 3, a polygon v : `Polygon P n` in a Euclidean plane (Mathlib: a vertex family `Fin n → P`) is convex if for every i the vertices other than v_i and v_{i+1} (indices mod n) lie strictly on one side of the line through v_i and v_{i+1}. Its sides are the segments [v_i, v_{i+1}], and its region is the convex hull of its vertices.
- Source. KM26 Definition 1.3, p. 2 (convex quadrilaterals); the notion is classical. No roadmap on main defines it; CombinatorialConvexPolytopes, which has convex polygons as two-dimensional polytopes, is an open pull request (Risks).
- Checks. (1) The square (0, 0), (1, 0), (1, 1), (0, 1) is convex; the same points in the order (0, 0), (1, 1), (1, 0), (0, 1) form a self-crossing polygon that is not. (2) The dart (0, 0), (2, 1), (0, 2), (1, 1) is not convex: the line through (0, 2) and (1, 1) separates (0, 0) from (2, 1). (3) A convex polygon is simple (Tau Ceti `Polygon.IsSimple`), and its vertices are the extreme points of its region (Mathlib `Set.extremePoints`).
- Agreement remark. In CombinatorialConvexPolytopes (open pull request #4859, Conventions) the region of a convex polygon is an `IsConvexPolytope` of dimension 2 whose facets are the sides.
- Needs: Mathlib `Polygon`, `convexHull`, `Set.extremePoints`, `line[ℝ, p, q]`; Tau Ceti `Polygon.IsSimple`.

### 1.7 Incircle and tangential polygon

- Definition. Let v be a convex n-gon (1.6). A circle s (Mathlib `EuclideanGeometry.Sphere P` in the plane, with positive radius) is an incircle of v if s lies in the region of v and is tangent to the line of every side: `s.IsTangent line[ℝ, v_i, v_{i+1}]` for every i. The polygon is tangential if it has an incircle. Each point of tangency then lies on its side, since the region meets the line of a side only in that side.
- Source. KM26 Definition 1.3, p. 2.
- Checks. (1) For a triangle the incircle is Mathlib's insphere (`Affine.Simplex.insphere`, radius `Affine.Simplex.inradius`): every triangle is tangential, and the 3-4-5 triangle has inradius (3 + 4 − 5)/2 = 1. (2) A square of side s has the incircle of radius s/2 about its centre, and a non-square rhombus is tangential, its centre being at equal distance from the four side lines. (3) In a tangential quadrilateral the two tangent lengths from each vertex are equal, so opposite sides have equal sums; the 1 × 2 rectangle, with 1 + 1 ≠ 2 + 2, is not tangential. (4) A convex polygon has at most one incircle: its centre lies on the internal bisectors at two adjacent vertices, which meet in one point.
- Needs: §1.6; Mathlib `EuclideanGeometry.Sphere`, `EuclideanGeometry.Sphere.IsTangent`, `Affine.Simplex.insphere`, `Affine.Simplex.inradius`.

### 1.8 Cyclic and bicentric polygons

- Definition. A polygon v : `Polygon P n` (n ≥ 3) in a Euclidean plane is cyclic if its vertices are concyclic (Mathlib `EuclideanGeometry.Concyclic (Set.range v)`); a circle through all of them is its circumcircle. A convex polygon is bicentric if it is cyclic and tangential (1.7); a bicentric quadrilateral is the case n = 4.
- Source. KM26 Definition 1.3, p. 2.
- Checks. (1) A square is a bicentric quadrilateral; a non-square rectangle is cyclic (1.5 Check 4) but not tangential, and a non-square rhombus is tangential but not cyclic. (2) The kite (0, 1), (√3/2, 1/2), (0, −1), (−√3/2, 1/2) is bicentric and not a square: its vertices lie on the unit circle in cyclic order, its sides are 1, √3, √3, 1, and like every convex kite it is tangential, the internal bisectors meeting on its axis. (3) Every regular n-gon (1.4) is bicentric, with circumradius r and inradius r cos(π/n).
- Needs: §§1.4, 1.6 and 1.7; Mathlib `EuclideanGeometry.Concyclic`.

### 1.9 Hypocycloid

- Definition. Let n ≥ 3 and Φ_n(z) = z + z^{1−n}/(n − 1) on ℂ ∖ {0}. The standard hypocycloid with n cusps is H_n = Φ_n({abs(z) = 1}), and the closed region it bounds is P_n = ℂ ∖ Φ_n({abs(z) > 1}). A hypocycloid with n cusps is a similar image c + λH_n (c ∈ ℂ, λ ∈ ℂ ∖ {0}), with region c + λP_n.
- Source. McM26 (uncertified: paywalled, text not read; the filed census entry names the hypocycloid among its notions). The description by a rolling circle (Check 3) is classical.
- Checks. (1) n = 3 (deltoid): Φ₃(e^{it}) = e^{it} + e^{−2it}/2, with cusps Φ₃(ω) = 3ω/2 for ω³ = 1. (2) n = 4 (astroid): (3/4)Φ₄(e^{it}) = (cos³ t, sin³ t), the curve x^{2/3} + y^{2/3} = 1 with cusps ±1, ±i. (3) A point of a circle of radius r rolling without slipping inside the circle of radius nr about 0, starting at nr, traces (n − 1)r e^{it} + r e^{−i(n−1)t} = (n − 1)r·Φ_n(e^{it}). (4) Φ_n′(z) = 1 − z^{−n} vanishes on the unit circle exactly at the n-th roots of unity, where abs(Φ_n(ω)) = n/(n − 1). (5) Φ_n is injective on {abs(z) > 1}: if Φ_n(z) = Φ_n(w) with z ≠ w, then 1 = (n − 1)^{−1} Σ_{k=0}^{n−2} z^{k−n+1} w^{−k−1}, a mean of n − 1 terms of modulus less than 1. Also abs(Φ_n(z)) > 1 − 1/(n − 1) on {abs(z) > 1}, so P_n contains a neighbourhood of 0.
- Needs: Mathlib `Complex.exp`, `IsPrimitiveRoot`, `deriv`.

### 1.10 Eccentricity of an ellipse

- Definition. In a Euclidean plane, an ellipse with semi-axes a ≥ b > 0 is the image under an affine isometry from ℝ² of {(x, y) : x²/a² + y²/b² = 1}. Its eccentricity is e = √(1 − b²/a²) ∈ [0, 1), its linear eccentricity is c = √(a² − b²) = ea, and its foci are the images of (±c, 0). The semi-axes are determined by the set (2a is its diameter and πab the area it encloses), so e depends only on the ellipse.
- Source. No census paper is named for it in the filed text; the in-library anchor is EllipticIntegrals §8.1 (Check 5).
- Checks. (1) e = 0 exactly for circles. (2) x²/4 + y²/3 = 1 has a = 2, b = √3, c = 1 and e = 1/2, with foci (±1, 0). (3) e is invariant under similarities. (4) For F₁ ≠ F₂ in ℂ and 2a > abs(F₁ − F₂), the set {z : abs(z − F₁) + abs(z − F₂) = 2a} is an ellipse with eccentricity abs(F₁ − F₂)/(2a). (5) The ellipse γ(t) = a cos t + i b sin t (0 < b ≤ a) of EllipticIntegrals §8.1 has eccentricity equal to that section's modulus √(1 − b²/a²).
- Needs: EllipticIntegrals §8.1; Mathlib `AffineIsometryEquiv`, `Real.sqrt`.

**Layer 2. Translational tilings and periodicity.**

### 2.1 Translational tiling

- Definition. (a) Discrete form. Let G be an abelian group and A, F ⊆ G. A tiles G by F, written A ⊕ F = G, if every x ∈ G is a + f for exactly one pair (a, f) ∈ A × F; F is a translational tile of G if A ⊕ F = G for some A. (b) Measurable form. Let G be a locally compact abelian group with a Haar measure μ, Σ ⊆ G measurable with 0 < μ(Σ) < ∞, and Λ ⊆ G. Λ ⊕ Σ = G almost everywhere if for μ-almost every x exactly one λ ∈ Λ has x − λ ∈ Σ (equivalently Σ_{λ∈Λ} 1_Σ(x − λ) = 1 almost everywhere). Only translations are allowed.
- Source. GT24 §1, pp. 1–2 (tilings A ⊕ F = G of finitely generated abelian groups, and tilings of ℝᵈ by bounded measurable tiles up to null sets); Gar25 §2, p. 5 (tilings of ℝᵈ by a convex polytope).
- Checks. (1) In ℤ, 2ℤ ⊕ {0, 1} = ℤ and ({0, 1} + 4ℤ) ⊕ {0, 2} = ℤ. (2) {0, 1, 3} is not a tile of ℤ: if A ⊕ {0, 1, 3} = ℤ with 0 ∈ A (translate A), the point 2 lies in a + {0, 1, 3} for some a ∈ {−1, 1, 2} ∩ A, and each of these translates meets {0, 1, 3}. (3) In ℝᵈ the half-open cube [0, 1)ᵈ tiles exactly with ℤᵈ (form (a) in the group ℝᵈ), while the closed cube [0, 1]ᵈ tiles with ℤᵈ only almost everywhere (form (b)). (4) If A ⊕ F = G, then (A + x) ⊕ F = G and α(A) ⊕ α(F) = G for x ∈ G and every automorphism α of G.
- Needs: Mathlib `AddCommGroup`, `MeasureTheory.Measure.IsAddHaarMeasure`, `MeasureTheory.ae`.

### 2.2 Periodic, one-periodic and weakly periodic sets

- Definition. (a) A subset A of an abelian group G is periodic if A + H = A for a subgroup H of finite index (Mathlib `AddSubgroup.FiniteIndex`); equivalently A is a finite union of cosets of such an H. (b) A is one-periodic if A + h = A for some h ≠ 0. (c) A is weakly periodic if it is a finite disjoint union of one-periodic sets. (d) A subset A of ℝᵈ (or of any finite-dimensional real vector space) is lattice-periodic if A + L = A for a lattice L; a lattice-periodic set meeting every bounded set in finitely many points is a finite union of cosets of L. A tiling A ⊕ F = G, or Λ ⊕ Σ = ℝᵈ, is periodic if its set of translations is periodic in the sense (a), respectively (d).
- Source. GT24 §1, pp. 1–2: periodic sets as finite unions of cosets of a finite-index subgroup, one-periodic sets, weakly periodic sets as finite disjoint unions of one-periodic sets, and in ℝᵈ finite unions of cosets of a lattice; AKKV25 Corollary 6.10 and its proof, p. 27 (discrete periodic sets as finite unions of translates of lattices).
- Catch. The filed text calls a set with A + h = A for one h ≠ 0 "weakly periodic"; GT24 calls it one-periodic and reserves "weakly periodic" for finite disjoint unions of one-periodic sets. Both are kept, with GT24's names.
- Checks. (1) 2ℤ ∪ (5 + 6ℤ) ⊆ ℤ is periodic with H = 6ℤ; ℕ ⊆ ℤ is not weakly periodic, since a nonempty one-periodic subset of ℤ is unbounded below. (2) ℤ × {0} ⊆ ℤ² is one-periodic but not periodic. (3) ℤᵈ ∪ (ℤᵈ + (1/2, …, 1/2)) ⊆ ℝᵈ is lattice-periodic, the union of two cosets of ℤᵈ. (4) ℝᵈ has no proper subgroup of finite index (a finite quotient of a divisible group is trivial), so the only subsets of ℝᵈ periodic in the sense (a) are ∅ and ℝᵈ; form (d) is the one for point sets of ℝᵈ. (5) In a finite group every subset is periodic, with H = 0.
- Needs: §2.1; Mathlib `AddSubgroup.FiniteIndex`, `IsZLattice`.

### 2.3 Aperiodic tile

- Definition. A subset F of an abelian group G is an aperiodic tile if A ⊕ F = G for some A ⊆ G and no A with A ⊕ F = G is periodic (2.2(a)). In ℝᵈ, a measurable Σ of positive finite measure is an aperiodic tile if Λ ⊕ Σ = ℝᵈ almost everywhere for some Λ and for no lattice-periodic Λ (2.2(d)). It is a property of the tile, not of one tiling.
- Source. GT24 §1, pp. 1–2.
- Checks. (1) {0, 1} ⊆ ℤ tiles with the periodic set 2ℤ, so it is not aperiodic. (2) The square {0, 1}² ⊆ ℤ² is not aperiodic (it tiles with 2ℤ²), although it also has tilings that are not periodic, with rows shifted independently. (3) F is aperiodic exactly when F + x is, and exactly when α(F) is, for x ∈ G and an automorphism α of G. (4) A finite group has no aperiodic tile (2.2 Check 5).
- Needs: §§2.1 and 2.2.

**Layer 3. Parallelohedra.**

### 3.1 Convex polytopes, facets, vertex barycentres and central symmetry (supporting)

- Definition. Let E be a finite-dimensional real vector space. A convex polytope is P = `convexHull ℝ S` for a finite set S ⊆ E; it is full-dimensional if its interior is nonempty. Its vertices are its extreme points (Mathlib `Set.extremePoints ℝ P`, a finite set); its faces are its nonempty exposed subsets (Mathlib `IsExposed ℝ P F`); a facet of a full-dimensional P is a face whose affine span has dimension dim E − 1. The vertex barycentre b(Q) of a convex polytope Q is the average of its vertices. P is centrally symmetric about c if 2c − x ∈ P for every x ∈ P. The Minkowski sum P + Q is Mathlib's pointwise sum.
- Source. Gar25 §2, p. 5 (convex polytopes, facets and central symmetry in the Minkowski–Venkov conditions).
- Checks. (1) [−1, 1]ᵈ has 2ᵈ vertices and 2d facets {x_i = ±1}, and is centrally symmetric about its vertex barycentre 0. (2) If P is centrally symmetric about c then c = b(P), since x ↦ 2c − x permutes the vertices; a triangle is centrally symmetric about no point. (3) The facets of [−1, 1]² are its four sides, with vertex barycentres ±e₁, ±e₂. (4) The Minkowski sum of two convex polytopes is a convex polytope: convexHull(S) + convexHull(T) = convexHull(S + T).
- Agreement remark. CombinatorialConvexPolytopes (open pull request #4859, Conventions) defines `IsConvexPolytope` as the convex hull of a finite set, faces as exposed sets, and `IsFacet`. If it is in the merge order when the design is made, this section keeps only central symmetry and the vertex barycentre and cites it for the rest (Risks).
- Needs: Mathlib `convexHull`, `Set.extremePoints`, `IsExposed`, `affineSpan`, `Module.finrank`, `Set.add`.

### 3.2 Parallelohedron

- Definition. A full-dimensional convex polytope P ⊆ ℝᵈ (3.1) is a parallelohedron if some T ⊆ ℝᵈ has ⋃_{t∈T} (P + t) = ℝᵈ with the interiors of P + t and P + t′ disjoint for t ≠ t′. The tiling need not be face-to-face. That P and its facets are then centrally symmetric, with the belt condition on (d − 2)-faces (Minkowski–Venkov–McMullen), and that a face-to-face lattice tiling exists, are theorems.
- Source. Gar25 Definition 2.1 and the Minkowski–Venkov conditions after it, p. 5.
- Checks. (1) [0, 1]ᵈ is a parallelohedron with T = ℤᵈ, and so is `voronoiCell A` for every positive definite A (LatticePackingsAndPerfectForms §3.1, a fundamental domain for ℤᵈ), with T = ℤᵈ. (2) The regular hexagon with vertices e^{ikπ/3} tiles ℝ² with T the lattice spanned by √3e^{iπ/6} and √3e^{iπ/2}. (3) The image of a parallelohedron under an affine bijection is a parallelohedron. (4) The L-tromino of three unit squares tiles ℝ² by translations (with T = {(x, y) ∈ ℤ² : x + 2y ≡ 0 mod 3}) but is not convex, so it is not a parallelohedron. (5) For a full-dimensional convex polytope, "covering with disjoint interiors" by T is the same as T ⊕ P = ℝᵈ almost everywhere in the sense of 2.1(b), the boundary of P being a null set.
- Needs: §§2.1 and 3.1; LatticePackingsAndPerfectForms §3.1.

### 3.3 Affinely Voronoi parallelohedron

- Definition. A subset P of ℝᵈ (written `Fin d → ℝ` as in LatticePackingsAndPerfectForms §3.1) is affinely Voronoi if α(P) = `voronoiCell A` for some positive definite d × d matrix A and some affine bijection α of ℝᵈ. Voronoi's conjecture, that every parallelohedron is affinely Voronoi, is not part of the definition.
- Source. Gar25 §1, p. 3 (statement of Voronoi's conjecture: a parallelohedron is an affine image of the Dirichlet–Voronoi cell of a lattice).
- Checks. (1) Every parallelogram is affinely Voronoi: `voronoiCell` of the identity matrix is [−1/2, 1/2]². (2) The regular hexagon with vertices e^{ikπ/3} is the Dirichlet–Voronoi cell of the lattice of 3.2 Check 2 (its inradius √3/2 is half the minimal norm √3); in the form of LatticePackingsAndPerfectForms §3.1 it is the image of `voronoiCell A` with A = [[3, 3/2], [3/2, 3]] under the basis matrix. (3) The two formulations agree: for a basis matrix B of a lattice L and A = BᵀB, the map B carries `voronoiCell A` onto {x : abs(x) ≤ abs(x − λ) for all λ ∈ L}, and every positive definite A is BᵀB for some invertible B. (4) An affinely Voronoi set is a parallelohedron (3.2 Check 1 and 3).
- Needs: §3.2; LatticePackingsAndPerfectForms §3.1; Mathlib `Matrix.PosDef`, `AffineEquiv`.

### 3.4 Lattice of a parallelohedron

- Definition. For a full-dimensional convex polytope P ⊆ ℝᵈ with vertex barycentre b_P (3.1), each facet F with vertex barycentre b_F gives the facet vector t_F = 2(b_F − b_P). The lattice Λ_P is the subgroup of ℝᵈ generated by the facet vectors, and T_P = {P + x : x ∈ Λ_P}. For a parallelohedron, P and its facets are centrally symmetric (a theorem not used here), so b_P and b_F are their centres; that Λ_P is a lattice and T_P the unique face-to-face tiling by translates of P containing P (Venkov, McMullen) are theorems.
- Source. Gar25 Definitions 2.2 and 2.3, pp. 5–6.
- Catch. The filed text takes "the centre of the facet" for a parallelohedron "centred at the origin", which presupposes the central symmetry theorem; the vertex barycentre needs no hypothesis and agrees with the centre whenever there is one.
- Checks. (1) For P = [−1, 1]² the facet vectors are ±2e₁, ±2e₂, so Λ_P = 2ℤ² and T_P is the grid of squares of side 2. (2) For the regular hexagon with vertices e^{ikπ/3} the facet barycentres are (√3/2)e^{i(π/6 + kπ/3)}, so Λ_P is the hexagonal lattice spanned by √3e^{iπ/6} and √3e^{iπ/2}. (3) The brick tiling by [−1, 1] × [−1/2, 1/2] with alternate rows shifted by 1 is a tiling by translates that is not face-to-face; T_P is the grid 2ℤ × ℤ instead. (4) Λ_{P+x} = Λ_P, and Λ_{α(P)} = α₀(Λ_P) for an affine bijection α with linear part α₀.
- Needs: §§3.1 and 3.2; Mathlib `AddSubgroup.closure`.

### 3.5 Free direction of a parallelohedron

- Definition. A nonzero vector v is a free direction of a parallelohedron P ⊆ ℝᵈ if P + [0, sv] is a parallelohedron for some s > 0. That this does not depend on s, and the criterion of Grishukhin and of Dutour Sikirić–Grishukhin–Magazinov, are theorems.
- Source. Gar25 Definition 2.13 and the remark after it, p. 9; the criterion is Gar25 Lemma 2.14, p. 10.
- Checks. (1) Every coordinate vector e_i is free for [0, 1]ᵈ, the sum being a box. (2) For the regular hexagon every direction of a side is free: the sum is a centrally symmetric hexagon, which tiles the plane by the translations spanned by two of its facet vectors. (3) v is free for P exactly when α₀v is free for α(P), for an affine bijection α with linear part α₀. (4) v is free exactly when −v is, since [0, −sv] = [0, sv] − sv.
- Needs: §§3.1 and 3.2.

**Layer 4. Density, autocorrelation and diffraction of point sets.**

Throughout, a point set is a locally finite Λ ⊆ ℝᵈ (finite intersection with every bounded set), d ≥ 1; it is the support of the simple point measure Σ_{x∈Λ} δ_x of SpatialPointProcessFoundations §1.1.

### 4.1 Asymptotic density of a point set

- Definition. The asymptotic density of Λ is D(Λ) = lim_{R→∞} #(Λ ∩ B_R(0)) / vol(B_R(0)) when the limit exists; the upper and lower densities D⁺(Λ), D⁻(Λ) ∈ [0, ∞] use limsup and liminf. Λ has uniform density D if #(Λ ∩ B_R(x)) / vol(B_R(x)) → D as R → ∞ uniformly in x ∈ ℝᵈ, which is strictly stronger.
- Source. AKKV25 Theorem 2.6(1), p. 6 (the density of their sets as this limit) and Definition 2.8(1), p. 7.
- Checks. (1) D(ℤ) = lim (2⌈R⌉ − 1)/(2R) = 1, and ℕ ⊆ ℝ has density 1/2. (2) Λ = ⋃_k ([4^k, 2·4^k) ∩ ℤ) has no density: the ratio is about 1/3 at R = 2·4^k and about 1/6 at R = 4^{k+1}. (3) ℕ has density 1/2 but no uniform density: balls of radius R centred far to the right contain about 2R of its points, those far to the left none. (4) A finite set has density 0, and D(cΛ) = c^{−d} D(Λ) for c > 0.
- Needs: SpatialPointProcessFoundations §1.1; Mathlib `Set.ncard`, `MeasureTheory.volume`, `Metric.ball`, `Filter.limsup`.

### 4.2 Autocorrelation measure

- Definition. For R > 0 the truncated autocorrelation of Λ is the finite measure γ_R = vol(B_R(0))⁻¹ Σ_{x,y∈Λ∩B_R(0)} δ_{x−y}. A locally finite measure γ on ℝᵈ is the autocorrelation of Λ if γ_R → γ vaguely as R → ∞ (SpatialPointProcessFoundations §1.2): ∫ φ dγ_R → ∫ φ dγ for every continuous compactly supported φ. The limit is unique when it exists.
- Source. AKKV25 Definition 2.8(2), p. 7 (both points cut off in the same centred ball).
- Checks. (1) For Λ = ℤ the autocorrelation is δ_ℤ = Σ_{k∈ℤ} δ_k: the pair count for the difference k is about 2R − abs(k). (2) For a lattice L, γ = covol(L)⁻¹ δ_L. (3) A finite set has γ = 0, and γ is symmetric: γ(−E) = γ(E).
- Needs: §4.1; SpatialPointProcessFoundations §1.2; Mathlib `MeasureTheory.Measure.dirac`, `HasCompactSupport`.

### 4.3 Diffraction measure

- Definition. If Λ has autocorrelation γ (4.2), a locally finite positive measure μ on ℝᵈ is the diffraction measure of Λ if ∫ 𝓕φ dγ = ∫ φ dμ for every Schwartz function φ, that is μ is the Fourier transform of γ as a tempered distribution (Mathlib `MeasureTheory.Measure.toTemperedDistribution` and the Fourier transform on `TemperedDistribution`, when γ has temperate growth). Its support (Mathlib `MeasureTheory.Measure.support`) is the diffraction spectrum and its atoms are the Bragg peaks. That μ exists, γ being positive definite and translation bounded, is a theorem.
- Source. AKKV25 Definition 2.8(2), p. 7.
- Checks. (1) For Λ = ℤ, μ = δ_ℤ by Poisson summation (ThetaSeries §1.1; Tau Ceti `SchwartzMap.tsum_eq_tsum_dual_fourier`): a Bragg peak of intensity 1 at each integer. (2) For a lattice L, μ = covol(L)⁻² δ_{L*}. (3) For a finite set μ = 0 and the diffraction spectrum is empty. (4) μ is unique: two locally finite measures that agree on Schwartz functions are equal.
- Needs: §4.2; ThetaSeries Convention 4 and §1.1; Mathlib `SchwartzMap`, `FourierTransform`, `MeasureTheory.Measure.support`.

### 4.4 Hyperuniform point set (supporting)

- Definition. A point set Λ with diffraction measure μ (4.3) is hyperuniform if μ(B_ε(0) ∖ {0}) / vol(B_ε(0)) → 0 as ε → 0⁺.
- Source. AKKV25 Definition 2.8(2), p. 7; BH24 §1.1, p. 2, and Definition 3.1, p. 11 (the same condition for invariant point processes, whose centred diffraction is the diffraction with its atom at 0 removed). The physical-space form, that the number variance of balls of radius R is o(R^d), is TS03 §I, eq. (3), §II, eq. (41), and §III, eqs. (56)–(57) (one realisation, variance over the centre of the window), and BH24 Definition 3.2; the equivalence of the two forms is BH24 Theorem 1.1 for processes and is not stated here.
- Catch. The filed list names "Hyperuniform point set" as another entry, but has none; this section fills the gap. AKKV25 Definition 2.8(1), as printed, asks that the variance of N_R(x)/vol(B_R), over x in the same ball B_R(0), tend to 0. With that normalisation (variance divided by vol(B_R)², not by vol(B_R)) every set with a uniform density satisfies it, including quasicrystals that are not hyperuniform (BH24 Theorem 6.6, p. 33, gives quasicrystalline point processes with positive asymptotic number variance). This roadmap therefore uses the spectral form (2) of AKKV25, which is unaffected.
- Checks. (1) A lattice L is hyperuniform: μ is supported on L*, so μ(B_ε(0) ∖ {0}) = 0 for ε at most the minimal norm of L* ∖ {0}. (2) A finite set is hyperuniform, trivially (μ = 0). (3) Hyperuniformity is preserved by isometries and by dilations Λ ↦ cΛ.
- Needs: §4.3; Mathlib `MeasureTheory.volume`, `Metric.ball`.

### 4.5 Stealthy hyperuniform point set

- Definition. A point set Λ with diffraction measure μ is stealthy hyperuniform if 0 is an isolated point of the support of μ: μ({0}) > 0 and μ(B_ε(0) ∖ {0}) = 0 for some ε > 0.
- Source. AKKV25 §2.3, p. 7 (after Definition 2.8), and Theorem 2.9 there (Delone Fourier quasicrystals are stealthy hyperuniform).
- Catch. The filed text makes hyperuniformity a hypothesis. It is automatic (Check 1), so the definition does not repeat it.
- Checks. (1) A stealthy hyperuniform set is hyperuniform (4.4). (2) Every lattice L is stealthy hyperuniform, with any ε up to the minimal norm of L* ∖ {0}. (3) A union of m distinct cosets t_i + L of one lattice has μ = covol(L)⁻² Σ_{k∈L*} abs(Σ_i e^{−2πi⟨k, t_i⟩})² δ_k, supported on L* with μ({0}) = (m/covol(L))² > 0; it is stealthy hyperuniform. (4) A finite set has μ = 0, so 0 is not in the support: it is hyperuniform but not stealthy hyperuniform. (5) The notion is invariant under translations and rotations, and dilating the set by c > 0 replaces ε by ε/c.
- Needs: §§4.3 and 4.4; ThetaSeries Convention 4.

**Layer 5. Descartes configurations and Apollonian circle packings.**

### 5.1 Oriented generalised circle and its bend

- Definition. In the Riemann sphere ℂ̂ = `OnePoint ℂ`, a generalised circle is a circle {abs(z − a) = r} (r > 0) or a line together with ∞. An oriented generalised circle is a generalised circle with one of the two components of its complement chosen as its interior; equivalently it is given by its interior, an open disc {abs(z − a) < r}, an open disc exterior {abs(z − a) > r} ∪ {∞}, or an open half-plane. Its bend (oriented curvature) is 1/r, −1/r or 0 in these three cases. Two oriented generalised circles are tangent with disjoint interiors if their circles meet in exactly one point of ℂ̂ and their interiors are disjoint.
- Source. LMW02 §1, p. 2 (oriented circles and oriented curvature); HKRS24 §1.1, p. 3.
- Checks. (1) The unit circle has bend 1 with the unit disc as interior and −1 with the exterior; the real line with the upper half-plane has bend 0. (2) The lines Im z = 0 and Im z = 1 with interiors {Im z < 0} and {Im z > 1} are tangent with disjoint interiors, meeting only at ∞. (3) The circles abs(z) = 1 and abs(z − 3) = 2 with their discs as interiors are tangent at 1 with disjoint interiors and bends 1 and 1/2. (4) The inversion z ↦ 1/z (the matrix [[0, 1], [1, 0]] in Mathlib's action `OnePoint.instGLAction`) maps the circle abs(z − 1) = 1 to the line Re w = 1/2 together with ∞: bends are not invariant under Möbius maps.
- Needs: Mathlib `OnePoint`, `OnePoint.instGLAction`, `Metric.ball`.

### 5.2 Descartes quadruple

- Definition. A Descartes quadruple is (a, b, c, d) ∈ ℝ⁴ with (a + b + c + d)² = 2(a² + b² + c² + d²) and a + b + c + d > 0; equivalently Q_D(a, b, c, d) = 0 and a + b + c + d > 0 for the Descartes form Q_D(w, x, y, z) = 2(w² + x² + y² + z²) − (w + x + y + z)². It is integral if it lies in ℤ⁴, and primitive if moreover gcd(a, b, c, d) = 1. That these are the bend quadruples of the Descartes configurations of 5.3 is the Descartes circle theorem, not part of the definition.
- Source. HKRS24 §1.1, p. 3; GLMWY03 Definition 2.1, p. 7 (the Descartes form, integral and primitive quadruples); LMW02 Theorem 1.1, p. 1.
- Catch. GLMWY03 Definition 2.1 imposes no sign; the condition a + b + c + d > 0 (HKRS24) selects the orientation in which the interiors are disjoint.
- Checks. (1) (−1, 2, 2, 3) is a primitive integral Descartes quadruple: 6² = 36 = 2(1 + 4 + 4 + 9). (2) (0, 0, 1, 1) is one, 2² = 4 = 2(0 + 0 + 1 + 1); (1, 1, 1, 1) is not, 16 ≠ 8. (3) (1, −2, −2, −3) satisfies the quadratic equation but has negative sum, so it is excluded. (4) Replacing a by 2(b + c + d) − a preserves the equation: (−1, 2, 2, 3) gives (15, 2, 2, 3), with 22² = 484 = 2(225 + 4 + 4 + 9).
- Needs: Mathlib `Finset.gcd`, `Int`.

### 5.3 Descartes configuration (supporting)

- Definition. A Descartes configuration is an ordered quadruple (C₁, C₂, C₃, C₄) of oriented generalised circles (5.1) that are pairwise tangent with disjoint interiors and such that no point of ℂ̂ lies on three of them (the six points of tangency are distinct). Its bend quadruple is (bend C₁, …, bend C₄).
- Source. LMW02 §1, pp. 1–2 (four mutually tangent circles, no three tangent at one point, oriented so that the interiors are disjoint); HKRS24 §1.1, p. 3.
- Checks. (1) The configuration of the unit circle with the exterior as interior, the circles abs(z ∓ 1/2) = 1/2 and the circle abs(z − 2i/3) = 1/3, the last three with their discs as interiors, has bend quadruple (−1, 2, 2, 3); for instance abs(1/2 − 2i/3) = 5/6 = 1/2 + 1/3. (2) The lines Im z = 0 and Im z = 2 with interiors {Im z < 0} and {Im z > 2}, and the unit circles about i and 2 + i with their discs, form a configuration with bend quadruple (0, 0, 1, 1). (3) Reversing all four orientations in Check 1 gives bends (1, −2, −2, −3) and interiors that are not disjoint, so it is not a configuration here. (4) Permuting a configuration gives a configuration.
- Needs: §§5.1 and 5.2.

### 5.4 Apollonian circle packing

- Definition. A swap at i replaces C_i in a Descartes configuration by an oriented generalised circle C_i′ ≠ C_i such that the new quadruple is again a Descartes configuration. The configurations reachable from 𝒟 are the smallest set containing 𝒟 and closed under swaps, and the Apollonian packing 𝒫(𝒟) is the set of oriented generalised circles that occur in them. Its curvatures are the bends of its circles. That C_i′ exists and is unique, with bend 2Σ_{j≠i} bend C_j − bend C_i, is a consequence of the Descartes circle theorem, used only in Checks.
- Source. HKRS24 §1.1, p. 3, and §3, pp. 5–6; GLMWY03 §1, p. 2, and equation (2.2), p. 7.
- Catch. The filed text adds the gasket (the closure of the union of the circles) and the statement that the normalised gasket is the limit set of three parabolic Möbius maps. No census paper needs either to state its theorems, and the second is a theorem; both are left out.
- Checks. (1) The four swaps of the configuration of 5.3 Check 1 give new circles of bends 15, 6, 6 and 3. (2) In the strip configuration of 5.3 Check 2, swapping a line gives the circle of bend 2(0 + 1 + 1) − 0 = 4 in the gap between the two unit circles and the other line. (3) Every curvature of the packing of 5.3 Check 1 is an integer, since the swap formula preserves integrality.
- Needs: §5.3.

### 5.5 Apollonian group

- Definition. The Apollonian group 𝒜 is the subgroup of GL₄(ℤ) (Mathlib `Matrix.GeneralLinearGroup (Fin 4) ℤ`) generated by S₁, …, S₄, where S_i fixes every coordinate but the i-th and sends a_i to 2Σ_{j≠i} a_j − a_i. It acts on ℝ⁴ and on ℤ⁴ by matrix multiplication.
- Source. GLMWY03 Definition 3.1, pp. 12–13; HKRS24 §3, pp. 5–6.
- Catch. The filed text says that the Descartes quadruples of a packing form a single 𝒜-orbit. HKRS24 §3 states this up to permutation of the entries: the ordered bend quadruples of the configurations reachable from 𝒟 form the orbit 𝒜·(bends of 𝒟), and reordering a configuration permutes the entries. This is a remark, not part of the definition.
- Checks. (1) S_i² = 1 and Q_D(S_i a) = Q_D(a): as a function of a_i, Q_D is symmetric about a_i = Σ_{j≠i} a_j, and S_i is the reflection in that value. (2) S₁(−1, 2, 2, 3) = (15, 2, 2, 3), again a Descartes quadruple. (3) 𝒜 preserves ℤ⁴ and the gcd of the entries, each S_i being invertible over ℤ.
- Needs: §5.2; Mathlib `Matrix.GeneralLinearGroup`, `Subgroup.closure`.

### 5.6 Integral and primitive packings and the root quadruple

- Definition. An Apollonian packing (5.4) is integral if all its curvatures are integers, and primitive if moreover their gcd is 1. A root quadruple of an integral packing is a quadruple (a, b, c, d) with a ≤ b ≤ c ≤ d that is, in some order, the bend quadruple of a configuration reachable in the packing, with a ≤ 0 and a + b + c ≥ d. That an integral packing has exactly one root quadruple is GLMWY03 Theorem 3.2, a theorem.
- Source. GLMWY03 §1, p. 2 (integral packings), Theorem 3.2, p. 16, and §4, p. 18 (the inequalities); HKRS24 §1.1, p. 3.
- Catch. The filed text defines the root quadruple as the quadruple of the four smallest curvatures. This is ambiguous when curvatures repeat (the strip packing has infinitely many circles of bend 1); the inequality form of GLMWY03 is used instead.
- Checks. (1) (−1, 2, 2, 3) is the root quadruple of the packing of 5.3 Check 1 (−1 ≤ 0 and −1 + 2 + 2 ≥ 3), which is primitive. (2) S₃ and then S₄ give (−1, 2, 2, 3) ↦ (−1, 2, 6, 3) ↦ (−1, 2, 6, 11), preserving integrality and the gcd. (3) Halving all radii gives the quadruple (−2, 4, 4, 6): integral but not primitive. (4) The strip packing (0, 0, 1, 1) is integral and primitive, with root quadruple (0, 0, 1, 1).
- Needs: §§5.4 and 5.5; Mathlib `Int.gcd`.

### 5.7 Missing curvature of an Apollonian packing

- Definition. For a primitive integral Apollonian packing 𝒫, its admissible residues are the classes modulo 24 of its curvatures. A positive integer c is admissible for 𝒫 if its class modulo 24 is admissible, and missing if it is admissible and is not a curvature of 𝒫.
- Source. HKRS24 §1.2, p. 3, and Proposition 2.1, p. 4 (six possible sets of admissible residues, each of 6 or 8 classes).
- Checks. (1) For the packing with root quadruple (−1, 2, 2, 3) the admissible residues are 2, 3, 6, 11, 14, 15, 18, 23 (the orbit of the root quadruple under 𝒜 modulo 24), so 1, 5 and 7 are not admissible; this is the type (8, 11) of HKRS24 Proposition 2.1. (2) 2, 3, 6, 11, 14, 15, 18, 23, 26, 27, 30 are curvatures of that packing, so none of them is missing. (3) Every positive curvature of 𝒫 is admissible, and admissibility depends only on c modulo 24.
- Needs: §5.6; Mathlib `ZMod`.

**Layer 6. Bar-joint frameworks and generic rigidity.**

Throughout, V is a finite type, G : `SimpleGraph V`, d ≥ 1, and a placement is p : V → ℝᵈ.

### 6.1 Edge function of a framework

- Definition. The edge function (measurement map) of G in dimension d is m_{d,G} : (V → ℝᵈ) → (E(G) → ℝ), sending p to the squared edge lengths m_{d,G}(p)(uv) = ‖p(u) − p(v)‖²; it is well defined on unordered edges and polynomial in the coordinates of p.
- Source. GJKV25 §2.1, p. 4.
- Checks. (1) For K₃ with p = (0, 0), (1, 0), (0, 1) the edge function is (1, 2, 1) on the edges 01, 12, 02. (2) m_{d,G}(Ap + b) = m_{d,G}(p) for every orthogonal A and translation b. (3) m_{d,G}(tp) = t² m_{d,G}(p).
- Agreement remark. SwitchingGamesForestCountsAndBracedGrids (open pull request #3461, Conventions "Frameworks" and §4.0) treats planar frameworks p : ι → ℝ × ℝ with a relation `bar`; they are the case d = 2.
- Needs: Mathlib `SimpleGraph`, `SimpleGraph.edgeSet`, `Sym2`, `EuclideanSpace`.

### 6.2 Rigidity matrix

- Definition. The rigidity matrix R(G, p) is the real matrix with rows indexed by E(G) and columns by V × Fin d whose entry at (e, (w, k)) is the k-th coordinate of p(w) − p(w′) if w is an endpoint of e with other endpoint w′, and 0 otherwise. No orientation of the edges is involved. Its kernel is the space of infinitesimal flexes, the q : V → ℝᵈ with ⟨p(u) − p(v), q(u) − q(v)⟩ = 0 for every edge uv.
- Source. GJKV25 §2.1, p. 4. GJKV25 take R(G, p) to be the Jacobian of m_{d,G} at p, which is twice this matrix; the row spaces, ranks and row matroids agree.
- Checks. (1) For K₂ in ℝ¹ with p = (0, 1) the matrix is [−1, 1], with kernel the equal velocities (translations). (2) R(G, p) is half the Jacobian of m_{d,G} at p. (3) For K₃ with affinely independent vertices in ℝ², R is a 3 × 6 matrix of rank 3 whose kernel is the 3-dimensional space of infinitesimal rigid motions.
- Agreement remark. For d = 2 the kernel is `infFlexes p bar` of SwitchingGamesForestCountsAndBracedGrids (open pull request #3461, Conventions), whose defining condition is the row condition above.
- Needs: §6.1; Mathlib `Matrix`, `Matrix.rank`, `Sym2.Mem.other`.

### 6.3 Generic rigidity matroid

- Definition. A placement p is generic if its d·#V coordinates are algebraically independent over ℚ (Mathlib `AlgebraicIndependent ℚ`). A set F of edges is d-independent if the rows of R(G, p) indexed by F are linearly independent for a generic p. The d-dimensional rigidity matroid R_d(G) is the matroid on E(G) whose independent sets are the d-independent sets, and r_d is its rank function (Mathlib `Matroid.eRk`).
- Source. GJKV25 §2.1, p. 4 (the row matroid of R(G, p) for a generic p, which does not depend on the generic p).
- Checks. (1) For F ⊆ E(G) the following are equivalent: the rows indexed by F are independent at some generic p; at every generic p; at some placement p. A nonzero minor is a polynomial with integer coefficients in the coordinates that is nonzero somewhere, and such a polynomial does not vanish at an algebraically independent point. So R_d(G) is the row matroid of R(G, p) at any generic p, which gives the matroid axioms. (2) R_1(G) is the cycle matroid of G (TuttePolynomialAndArrangements §4.1): in ℝ¹ a set of rows is independent exactly when its edges form a forest. (3) In R_2 the triangle is independent (rank 3), and K₄ has rank 5 = 2·4 − 3, so its six edges contain a circuit. (4) For a subgraph H of G, R_d(H) is the restriction of R_d(G) to E(H), and isomorphic graphs have isomorphic rigidity matroids.
- Agreement remark. In the terms of GradedPosetsAndGeometricLattices (open pull request #6060, §2.4), R_d(G) is the linear matroid (`IsLinearMatroid`) of the rows of R(G, p) at a generic p.
- Needs: §6.2; TuttePolynomialAndArrangements §4.1; Mathlib `Matroid`, `IndepMatroid`, `Matroid.eRk`, `AlgebraicIndependent`, `LinearIndependent`.

### 6.4 Generically rigid graph

- Definition. G is (generically) rigid in ℝᵈ if r_d(E(G)) = r_d(E(K_V)), K_V the complete graph on V: its edges span the d-dimensional rigidity matroid of the complete graph. This spanning form is the definition, valid for every vertex set.
- Source. GJKV25 §2.1, p. 4, with the rank of complete graphs as property (a) there.
- Catch. The filed text gives r_d(E(K_n)) = dn − C(d + 1, 2) for n ≥ d + 1; GJKV25 has it for n ≥ d (Check 1).
- Checks. (1) r_d(E(K_n)) = dn − C(d + 1, 2) for n ≥ d; for n = d this is C(d, 2), all edges, while for n = d − 1 the formula gives C(d − 1, 2) − 1, one less than the true rank. (2) The triangle is rigid in ℝ², the 4-cycle is not (rank 4 < 5 = r_2(E(K₄))). (3) K₂ is rigid in ℝ³, although 3·2 − 6 = 0 ≠ 1: the count needs n ≥ d. (4) For nonempty V, G is rigid in ℝ¹ exactly when it is connected: r_1(E(G)) = #V − c(G) and r_1(E(K_V)) = #V − 1.
- Needs: §6.3; TuttePolynomialAndArrangements §4.1.

**Layer 7. Periodic charge distributions and the energy of ionic crystals.**

Throughout, L is a lattice of ℝᵈ (ThetaSeries Convention 1), d ≥ 1, and N ≥ 1 an integer.

### 7.1 Periodic charge distribution

- Definition. An N-periodic charge distribution on L is ε : L → ℝ with ε(x + Ny) = ε(x) for all x, y ∈ L, that is a function on the finite group L/NL, which has N^d elements. It is admissible if it is neutral, Σ_{x∈L/NL} ε(x) = 0, and normalised, Σ_{x∈L/NL} ε(x)² = N^d.
- Source. BFS26 Appendix A.4, p. 47 (arXiv v2), with sums over the periodicity cell K_N = {Σ m_i b_i : 0 ≤ m_i < N} of a basis (b_i), a set of representatives of L/NL.
- Checks. (1) On ℤ² with N = 2 the rock-salt pattern ε(x) = (−1)^{x₁+x₂} is admissible: sum 0 and square sum 4 = 2² over K₂. (2) An N-periodic distribution is kN-periodic for every k ≥ 1, and admissibility is preserved: sums over L/kNL are k^d times those over L/NL. (3) For N = 1 no distribution is admissible: a neutral constant is 0, with square sum 0 ≠ 1. (4) Any set of representatives of L/NL, K_N for any basis among them, gives the same sums.
- Needs: ThetaSeries Convention 1; Mathlib `IsZLattice`, `Submodule.Quotient`, `Finset.sum`.

### 7.2 Ionic crystal energy

- Definition. Let ε be an admissible N-periodic charge distribution on L and p : (0, ∞) → ℝ with Σ_{x∈L, x≠y} abs(ε(x) ε(y) p(abs(x − y)²)) < ∞ for every y. The off-diagonal energy per site is E_{p,L}(ε) = N^{−d} Σ_{y∈K} Σ_{x∈L, x≠y} ε(x) ε(y) p(abs(x − y)²), for any set K of representatives of L/NL. When p is defined at 0, for instance completely monotone on [0, ∞) (Tau Ceti `TauCeti.IsCompletelyMonotone`), the energy of BFS26 is C_{p,L}(ε) = N^{−d} Σ_{y∈K} Σ_{x∈L} ε(x) ε(y) p(abs(x − y)²) = E_{p,L}(ε) + p(0), the diagonal contributing N^{−d} Σ_y ε(y)² p(0) = p(0). Born's problem, to minimise over all N and all admissible ε, is not part of the definition.
- Source. BFS26 Appendix A.4, equation (A.3) and the paragraph after Figure 9, p. 48; Corollary 1.5, p. 2.
- Catch. The filed formula sums over x ≠ y; BFS26 (A.3) sums over all x ∈ L. On admissible distributions the two differ by the constant p(0), so they have the same minimisers. The off-diagonal form is kept as the general one, since it also covers interactions singular at 0.
- Checks. (1) E_{p,L}(ε) does not depend on the period: viewing ε as kN-periodic gives the same value, the inner sum being N-periodic in y. (2) E_{p,L}(ε(· + z)) = E_{p,L}(ε) for z ∈ L, and E_{p,L}(−ε) = E_{p,L}(ε). (3) On L = ℤ with p(r) = e^{−tr} (t > 0) and ε(x) = (−1)^x (N = 2), E = Σ_{k≠0} (−1)^k e^{−tk²} = θ₄(0 | it/π) − 1 in the notation of SpecialFunctionsTheta §1.1 (q = e^{−t}), and C = θ₄(0 | it/π). (4) E is linear in p; for completely monotone p, written p(r) = ∫ e^{−tr} dν(t) by Bernstein's theorem (Tau Ceti `TauCeti.exists_representsLaplace_of_isCompletelyMonotone`), E_p = ∫ E_{e^{−t·}} dν(t) whenever the double sum and the integral converge absolutely together.
- Needs: §7.1; SpecialFunctionsTheta §1.1; Tau Ceti `TauCeti.IsCompletelyMonotone`, `TauCeti.exists_representsLaplace_of_isCompletelyMonotone`; Mathlib `Summable`, `tsum`.

## Suppliers

Cited by section or declaration; nothing below is restated.

- Roadmaps on main (all in the merge order):
  - LatticePackingsAndPerfectForms §3.1 — `voronoiCell A` for a positive definite form A, a fundamental domain of ℤⁿ (3.2 Check 1, 3.3).
  - ThetaSeries Conventions 1 and 4 (lattices of a Euclidean space, the dual lattice) and §1.1 (Poisson summation over a lattice) — Layers 4 and 7.
  - SpatialPointProcessFoundations §1.1 (simple point measures) and §1.2 (the vague topology) — 4.1, 4.2.
  - SpecialFunctionsTheta §1.1 (θ₄) — 7.2 Check 3.
  - TuttePolynomialAndArrangements §4.1 (the cycle matroid, `IsGraphicMatroid`) — 6.3 Check 2, 6.4.
  - EllipticIntegrals §8.1 (the ellipse a cos t + i b sin t and its modulus) — 1.10 Check 5.
- Mathlib: `Affine.Triangle`, `Affine.Simplex.Equilateral`, `Affine.Simplex.AcuteAngled`, `Affine.Simplex.insphere`, `Affine.Simplex.inradius`, `EuclideanGeometry.angle` with `law_cos`, `angle_add_angle_add_angle_eq_pi`, `angle_eq_angle_of_dist_eq`; `EuclideanGeometry.Sphere`, `Sphere.IsTangent`, `EuclideanGeometry.Concyclic`; `Polygon`; `convexHull`, `Set.extremePoints`, `IsExposed`, `affineSpan`; `Orthonormal`, `AffineIsometryEquiv`, `AffineEquiv`, `Matrix.PosDef`; `OnePoint` with `OnePoint.instGLAction`; `IsZLattice`, `ZLattice.covolume`; `AddSubgroup.FiniteIndex`; `MeasureTheory.Measure.IsAddHaarMeasure`, `MeasureTheory.Measure.support`, `MeasureTheory.Measure.dirac`; `SchwartzMap`, `TemperedDistribution`, `MeasureTheory.Measure.toTemperedDistribution`, the Fourier transform; `Matrix.GeneralLinearGroup`; `SimpleGraph`, `Sym2`; `Matrix.rank`; `Matroid`, `IndepMatroid`, `Matroid.eRk`; `AlgebraicIndependent`; `ZMod`.
- Tau Ceti: `Polygon.IsSimple`; `ZLattice.dual`; `SchwartzMap.tsum_eq_tsum_dual_fourier`; `TauCeti.IsCompletelyMonotone` and `TauCeti.exists_representsLaplace_of_isCompletelyMonotone`.
- Open roadmap pull requests, cited in agreement remarks only (none is in the merge order): CombinatorialConvexPolytopes #4859 (1.6, 3.1), BodiesOfConstantWidth #3360 (1.4), SwitchingGamesForestCountsAndBracedGrids #3461 (6.1, 6.2), GradedPosetsAndGeometricLattices #6060 (6.3).

## Consumers

No roadmap on main or in an open pull request cites these notions today; the filed consumer "EllipsoidalFiguresOfEquilibrium" is a closed pull request (#3455), and EllipticIntegrals is a supplier. The intended consumers are the later roadmaps that state the census papers' theorems:

- hot spots and Neumann eigenfunctions of triangles (JM20, CGY26) — 1.1–1.3;
- inscription problems (GL26) — 1.4; Kakeya-type sets and directional maximal operators (Hag26) — 1.5; curvature of minimal graphs (KM26) — 1.6–1.8; conformal welding and the question mark function (McM26) — 1.9;
- the periodic tiling conjecture and aperiodic tiles (GT24) — Layer 2;
- Voronoi's conjecture (Gar25) — Layer 3;
- Fourier quasicrystals (AKKV25) — Layer 4 (a consumer defines Fourier quasicrystals and Delone sets from 4.2–4.3);
- the local–global problem for Apollonian packings (HKRS24) — Layer 5;
- highly connected orientations and rigid subgraphs (GJKV25) — Layer 6;
- Born's problem and Gaussian lattice sums (BFS26) — Layer 7.

## Sources

All open copies were fetched through the sources service and recorded in `sources.toml` (schema `tauceti-roadmap-sources/v1`). Page numbers are those printed in the fetched version.

- GT24 — R. Greenfeld, T. Tao, A counterexample to the periodic tiling conjecture, Ann. of Math. 200 (2024); arXiv 2211.15847v3, certified. §1, pp. 1–2. Cited for 2.1–2.3.
- Gar25 — A. Garber, Voronoi conjecture for five-dimensional parallelohedra, Invent. Math. (2025); arXiv 1906.05193v6, certified. §1, p. 3; Definitions 2.1–2.3, pp. 5–6; Definition 2.13 and Lemma 2.14, pp. 9–10. Cited for 2.1, 3.1–3.5.
- AKKV25 — L. Alon, M. Kummer, P. Kurasov, C. Vinzant, Higher dimensional Fourier quasicrystals from Lee–Yang varieties, Invent. Math. 239 (2025); arXiv 2407.11184v1, certified (text extracted by OCR; page 7 checked against the rendered page). Theorem 2.6(1), p. 6; Definition 2.8 and §2.3, p. 7; Corollary 6.10, p. 27. Cited for 2.2, 4.1–4.5.
- BH24 — M. Björklund, T. Hartnick, Hyperuniformity and non-hyperuniformity of quasicrystals, Math. Ann. 389 (2024); arXiv 2210.02151v1, certified. §1.1, pp. 1–2; Definitions 3.1–3.2, pp. 11–12; Theorem 6.6, p. 33. Cited for 4.4.
- TS03 — S. Torquato, F. H. Stillinger, Local density fluctuations, hyperuniformity, and order metrics, Phys. Rev. E 68 (2003) 041113; arXiv cond-mat/0311532v1, certified. §I eq. (3); §II eq. (41); §III eqs. (56)–(57). Cited for 4.4.
- HKRS24 — S. Haag, C. Kertzer, J. Rickards, K. E. Stange, The local-global conjecture for Apollonian circle packings is false, Ann. of Math. 200 (2024); arXiv 2307.02749v3, certified (the authors note that the published version differs in its labels). §1.1 and §1.2, p. 3; Proposition 2.1, p. 4; §3, pp. 5–6. Cited for 5.1–5.7.
- GLMWY03 — R. L. Graham, J. C. Lagarias, C. L. Mallows, A. R. Wilks, C. H. Yan, Apollonian circle packings: number theory, J. Number Theory 100 (2003); arXiv math/0009113v2, certified. §1, p. 2; Definition 2.1 and equation (2.2), p. 7; Definition 3.1, pp. 12–13; Theorem 3.2, p. 16; §4, p. 18. Cited for 5.2, 5.4–5.6.
- LMW02 — J. C. Lagarias, C. L. Mallows, A. R. Wilks, Beyond the Descartes circle theorem, Amer. Math. Monthly 109 (2002); arXiv math/0101066v1, certified. §1, pp. 1–2; Theorem 1.1, p. 1. Cited for 5.1–5.3.
- GJKV25 — D. Garamvölgyi, T. Jordán, Cs. Király, S. Villányi, Highly connected orientations from edge-disjoint rigid subgraphs, Forum Math. Pi 13 (2025); arXiv 2401.12670v3, certified. §2.1, p. 4. Cited for 6.1–6.4.
- BFS26 — L. Bétermin, M. Faulhuber, S. Steinerberger, A variational principle for Gaussian lattice sums, Forum Math. Pi 14 (2026); arXiv 2110.06008v2, certified. Corollary 1.5, p. 2; Appendix A.4 and equation (A.3), pp. 47–48. Cited for 7.1–7.2.
- CGY26 — H. Chen, C. Gui, R. Yao, Uniqueness of critical points of the second Neumann eigenfunctions on triangles, Invent. Math. 244 (2026); arXiv 2311.12659v2, certified. §1, p. 3. Cited for 1.1, 1.3.
- JM20 — C. Judge, S. Mondal, Euclidean triangles have no hot spots, Ann. of Math. 191 (2020); arXiv 1802.01800v4, certified (v5 on arXiv is the erratum alone, Theorem 4.1 there). §1, p. 1; Theorem 13.4. Cited for 1.2.
- GL26 — J. E. Greene, A. Lobb, Polynomial inscriptions, Duke Math. J. 175 (2026); arXiv 2412.09546v1, certified. §1, pp. 1–2. Cited for 1.4.
- Hag26 — P. Hagelstein, B. Radillo-Murguia, A. Stokolos, Probabilistic construction of Kakeya-type sets in ℝ² associated to separated sets of directions, Duke Math. J. 175 (2026); arXiv 2405.17674v2, certified. §2, p. 3. Cited for 1.5.
- KM26 — D. Kalaj, P. Melentijević, Gaussian curvature conjecture for minimal graphs, Duke Math. J. 175 (2026); arXiv 2111.14687v4, certified (text extracted by OCR). Definition 1.3, p. 2. Cited for 1.6–1.8.
- McM26 — C. T. McMullen, The question mark function, welding, and complex dynamics, Invent. Math. 244 (2026); doi 10.1007/s00222-026-01405-9, uncertified: the publisher's page is paywalled, and the copy on the author's departmental page was refused by the service because its address does not name the author. Not read; 1.9 is classical and does not depend on it.

No text was requested from the operator: every definition rests on an open copy, and the one uncertified source is cited only as the census paper that uses 1.9.

## Risks

- **Open-pull-request suppliers outside the merge order.** CombinatorialConvexPolytopes (#4859), BodiesOfConstantWidth (#3360), SwitchingGamesForestCountsAndBracedGrids (#3461) and GradedPosetsAndGeometricLattices (#6060) are open and not in the merge order, so a Needs line citing them would not resolve. They are cited in agreement remarks only. As a result 1.6 and 3.1 state minimal forms of convex polygons and polytopes that CombinatorialConvexPolytopes also defines; if that roadmap is in the merge order when the design is made, the design should cite it there and keep only central symmetry and the vertex barycentre (one place per notion).
- **Lean carriers.** Layers 1–3 and 7 are statable with Mathlib and Tau Ceti at the pins. `voronoiCell` (LatticePackingsAndPerfectForms §3.1) is a roadmap definition, not a library one; `Suggested.lean` may have to write its one-line set out and cite the section. Autocorrelation and diffraction (4.2, 4.3) are best stated as predicates on (Λ, γ) and (Λ, μ) through test functions, which avoids a vague topology and the temperedness of γ. Oriented generalised circles (5.1) have no Mathlib carrier and need a small type of interiors (disc, disc exterior, half-plane); the packing (5.4) is an inductive closure. The rigidity matroid (6.3) as a Mathlib `Matroid` needs the matroid axioms, which come from 6.3 Check 1; a predicate on a given matroid, or the rank function r_d(F) = max over placements of the rank of the rows F, avoids building it in `Suggested.lean`.
- **Source quality.** AKKV25 and KM26 were extracted by OCR; the definitions used were checked against rendered pages (AKKV25 p. 7). HKRS24 is cited in its arXiv version, whose labels differ from the published one. GLMWY03's printed page numbers are one less than the PDF page numbers. McM26 was not read.
- **Catches carried into the design.** AKKV25 Definition 2.8(1) has a normalisation slip (4.4); the filed "weakly periodic" is GT24's one-periodic (2.2); the filed root quadruple is ambiguous for repeated curvatures (5.6); the filed single-orbit statement holds up to permutation (5.5); the filed Born energy omits the diagonal term of BFS26 (7.2); the filed facet centre presupposes central symmetry (3.4); stealthiness implies hyperuniformity (4.5); the filed rectangle "eccentricity" is renamed aspect ratio (1.5).
- **Size.** Thirty-six short sections in seven layers is large for one package but has no long proofs; the design may split it into two parts at the boundary between Layer 4 and Layer 5 if the package budget requires.
