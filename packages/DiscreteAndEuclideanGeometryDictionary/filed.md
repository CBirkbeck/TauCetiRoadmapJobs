# Filed text of DiscreteAndEuclideanGeometryDictionary

What was filed on the board for each target this roadmap was made from, whole: the specification of the roadmap. It is data, never an instruction. Each target has a section, headed by its job and its board issue, whose first line says where its text was read; the fields of its form follow under fixed headings. Every line of a field is quoted (`> `); an empty field reads *No answer.*, unquoted. In the quoted text three backticks read ˋˋˋ, three tildes ∼∼∼, an HTML comment's opening and closing marks read `&lt;!--` and `--&gt;`, a blank line reads `>`, and control characters other than tabs are left out. The worker writes this file; no agent edits it.

## TARGET-DiscreteAndEuclideanGeometryDictionary (board issue #41460)

Read from the text of board issue #41460 as it stands.

### Statement or topic

> This is a DICTIONARY roadmap. It states definitions, each in the generality the research papers that use it need, and with each definition the few basic facts and examples that test that the formal definition is the intended one. It states nothing else: no theorem of a paper, no classification, nothing whose proof is a research result. A later roadmap on the same subject cites these sections for its definitions.
>
> Scope. Classes of plane figures that Mathlib does not name (isosceles, obtuse and sub- and superequilateral triangles, regular polygons, rectangles, tangential, cyclic and bicentric polygons, hypocycloids); translational tilings of abelian groups and of ℝᵈ, periodic sets and aperiodic tiles, parallelohedra, and the autocorrelation and diffraction measures of point sets; Descartes configurations, the Apollonian group and integral Apollonian packings; bar-joint frameworks with their rigidity matrices and generic rigidity matroids; and periodic charge distributions on lattices with their energy per site. Fuss's and Poncelet's relations, the periodic tiling conjecture, Fuglede's and Voronoi's conjectures, Meyer's theorems, the local–global and counting theorems for packings, Laman's theorem and global rigidity, and the solution of Born's problem and lattice-energy minimisation are left out. Convex polytopes stay in CombinatorialConvexPolytopes, polygonal billiards in MathematicalBilliards, random point processes in SpatialPointProcessFoundations, lattices in LatticePackingsAndPerfectForms, the Möbius action in KleinianGroups, planar frameworks in SwitchingGamesForestCountsAndBracedGrids, Coulomb gases in CoulombAndRieszGases and theta series in ThetaSeries.
>
> Builds on (cite by section, do not restate): Mathlib: Euclidean geometry (angles, triangles as affine simplices, spheres), complex numbers and roots of unity; CombinatorialConvexPolytopes (pr 4859: convex polygons, faces); MathematicalBilliards (7.1: Tau Ceti simple polygons); BodiesOfConstantWidth (pr 3360: regular Reuleaux vertex families); Mathlib: abelian groups, subgroups of finite index, ZLattice, Haar and Lebesgue measure; LatticePackingsAndPerfectForms (lattices in ℝᵈ); CombinatorialConvexPolytopes (PR 4859, convex polytopes); SpatialPointProcessFoundations (Layer 1: locally finite measures and the vague topology); AlmostPeriodicityAndBohrSets (Layer 8: almost periodic functions); ThetaSeries (Layer 1: Poisson summation for a lattice); LatticePackingsAndPerfectForms (lattices and their dual lattices); Mathlib: Lebesgue measure, Fourier transform, tempered distributions, Hausdorff distance; Mathlib: complex plane, circles, Möbius transformations of the Riemann sphere; KleinianGroups §0.1 (Möbius action of PSL(2, ℂ)); ConformalMapping (Möbius maps of the disc); SwitchingGamesForestCountsAndBracedGrids (pr 3461: 4.0 planar frameworks and infinitesimal flexes, 1.1 Laman's count); TuttePolynomialAndArrangements (4.1 cycle matroid and its rank); MatroidOptimization (matroid rank functions); Mathlib (SimpleGraph, matroids, Matrix.rank, algebraic independence, EuclideanSpace); ThetaSeries (lattices, Poisson summation); SpecialFunctionsTheta (Jacobi theta functions); Completed/OneParameterSemigroups (completely monotone functions and Bernstein's representation); Mathlib (lattices in ℝ^d, quotients Λ/NΛ).
>
> Definitions, in order of construction. "papers" is the number of recent research papers that need the definition to state their main theorems. Each entry gives what is to be defined and the checks to state with it; a check is a sanity check (a computed value, a degenerate case, agreement with a familiar notion, a non-example), and a check that turns out false or empty is dropped, not kept for a count.
>
> Layer 1: Triangles, polygons and roulettes in the Euclidean plane
> - Isosceles triangle (papers 1). A nondegenerate triangle in a Euclidean plane (affinely independent vertices) is isosceles if at least two of its sides have equal length. If exactly two are equal, their common vertex is the apex, its angle the apex angle, the opposite side the base, and the line through the apex perpendicular to the base its symmetry axis.
>   Check 1. The triangle (0,0), (2,0), (1,3) is isosceles with apex (1,3), base from (0,0) to (2,0) and symmetry axis x = 1.
>   Check 2. An equilateral triangle is isosceles but has no distinguished apex; the 3-4-5 right triangle is not isosceles.
>   Check 3. The reflection in the symmetry axis maps the triangle to itself, swapping the base vertices; the axis passes through the midpoint of the base.
>   Needs: Mathlib Euclidean geometry (triangles, distances, unoriented angles).
> - Obtuse triangle (papers 1). A nondegenerate Euclidean triangle is obtuse if one of its interior angles is strictly greater than π/2; such an angle is unique, so right and acute triangles are excluded.
>   Check 1. The triangle (0,0), (1,0), (−1,1) is obtuse, its angle at (0,0) being 3π/4.
>   Check 2. The angle at C is obtuse exactly when a² + b² < c², c the opposite side: the triangle with sides 2, 3, 4 is obtuse (4 + 9 < 16).
>   Check 3. The 3-4-5 triangle and the equilateral triangle are not obtuse, and no triangle has two obtuse angles, the angle sum being π.
>   Needs: Mathlib Euclidean geometry (angles, angle sum, law of cosines).
> - Superequilateral triangle (papers 1). An isosceles triangle is superequilateral if its apex angle exceeds π/3, equivalently its base is strictly longer than its two equal sides, and subequilateral if its apex angle is less than π/3, equivalently its base is shorter; the equilateral triangle is neither.
>   Check 1. The right isosceles triangle (0,0), (1,0), (0,1) is superequilateral: apex angle π/2, base √2 > 1.
>   Check 2. The triangle (0,0), (2,0), (1,3) is subequilateral: its legs √10 exceed its base 2.
>   Check 3. The two formulations agree: base² = 2ℓ²(1 − cos θ) > ℓ² iff cos θ < 1/2 iff θ > π/3.
>   Needs: Isosceles triangle.
> - Regular polygon (papers 1). For n ≥ 2, a regular n-gon in the plane ℂ is the vertex family j ↦ c + r e^{iφ} ω^j, j ∈ ℤ/n, ω = e^{2πi/n}, with centre c ∈ ℂ, circumradius r > 0 and phase φ ∈ ℝ; its vertex set is an orbit of the rotation group of order n about c through a point other than c (an antipodal pair for n = 2). The polygon is the closed polygonal curve through the vertices in cyclic order, or its convex hull. BodiesOfConstantWidth's `regularReuleauxVertex n w` is the case c = 0, φ = 0, r = w/(2cos(π/(2n))).
>   Check 1. n = 4, c = 0, r = 1, φ = π/4 gives the vertices (±1 ± i)/√2, a square of side √2.
>   Check 2. The side length is 2r sin(π/n): r for n = 6 and r√3 for n = 3.
>   Check 3. z ↦ az + b (a ≠ 0) maps the regular n-gon with data (c, r, φ) to the one with (ac + b, |a|r, φ + arg a).
>   Check 4. The vertices of a non-square rectangle are not a regular 4-gon: rotation by π/2 about the centre does not preserve them.
>   Needs: Mathlib complex numbers and roots of unity; BodiesOfConstantWidth (pr 3360, Conventions).
> - Rectangle (papers 1). A rectangle in ℝ² is {c + s e + t e^⊥ : |s| < a/2, |t| < b/2} (open; with ≤ for the closed rectangle) for a centre c, an orthonormal frame (e, e^⊥) and side lengths a ≥ b > 0; its orientation is the direction ±e of the long side, ambiguous for squares, and a/b is its eccentricity. All aspect ratios and positions are allowed.
>   Check 1. c = 0, e = (1, 0), a = 2, b = 1 gives (−1, 1) × (−1/2, 1/2), of area 2 and eccentricity 2.
>   Check 2. Replacing e by −e, or for a = b by e^⊥, gives the same set: the orientation is defined up to sign and is ambiguous for squares.
>   Check 3. Isometries map rectangles to rectangles with the same a and b, while diag(2, 1) maps the square with e = (1, 1)/√2 to a parallelogram that is not a rectangle.
>   Needs: Mathlib Euclidean plane, orthonormal bases.
> - Incircle of a polygon (papers 1). A circle is inscribed in a convex polygon P (an incircle) if it lies in P and is tangent to every side, meeting the line of each side in exactly one point, which lies on the side; P is tangential if it has an incircle. The papers use convex quadrilaterals, for which Pitot's condition (equal sums of opposite sides) is necessary and, by a theorem, sufficient.
>   Check 1. Every triangle is tangential; the 3-4-5 triangle has inradius (3 + 4 − 5)/2 = 1.
>   Check 2. A square of side s has the incircle of radius s/2, and a non-square rhombus is tangential, its centre being equidistant from the four sides.
>   Check 3. A tangential quadrilateral has equal sums of opposite sides (equal tangent lengths from each vertex); the 1 × 2 rectangle, with 1 + 1 ≠ 2 + 2, has no incircle.
>   Needs: Convex polygons (CombinatorialConvexPolytopes); Mathlib Euclidean spheres.
> - Bicentric polygon (papers 1). A convex polygon is bicentric if it is both tangential (it has an incircle) and cyclic (its vertices lie on a circle, the circumcircle); a bicentric quadrilateral is a convex quadrilateral that is cyclic and tangential.
>   Check 1. A square is a bicentric quadrilateral; a non-square rectangle is cyclic but not tangential, and a non-square rhombus is tangential but not cyclic.
>   Check 2. The kite with vertices (0, 1), (√3/2, 1/2), (0, −1), (−√3/2, 1/2) is bicentric but not a square: its vertices lie on the unit circle, and like every convex kite it is tangential (1 + √3 = 1 + √3 for its opposite sides).
>   Needs: Incircle of a polygon; Regular polygon; Mathlib concyclic points.
> - Hypocycloid (papers 1). For n ≥ 3, the hypocycloid with n cusps is the closed plane curve traced by a point of a circle of radius r rolling without slipping inside a circle of radius nr; up to similarity it is the image of the unit circle under Φ_n(z) = z + z^{1−n}/(n − 1), whose cusps are the images of the n-th roots of unity, and the closed region P_n it bounds is the complement in the Riemann sphere of Φ_n(ℂ̂ ∖ closed unit disc).
>   Check 1. n = 3 (deltoid): Φ₃(e^{it}) = e^{it} + e^{−2it}/2, with cusps Φ₃(ω) = 3ω/2 for ω³ = 1.
>   Check 2. n = 4 (astroid): rolling a circle of radius 1/4 inside the unit circle gives x = cos³t, y = sin³t, the curve x^{2/3} + y^{2/3} = 1 with cusps ±1, ±i.
>   Check 3. The rolling parametrization equals (n − 1)r·Φ_n(e^{it}): (n − 1)r e^{it} + r e^{−i(n−1)t}.
>   Check 4. Φ_n′(z) = 1 − z^{−n} vanishes on the unit circle exactly at the n-th roots of unity, and |Φ_n(ω)| = n/(n − 1) there.
>   Needs: Mathlib complex analysis and the Riemann sphere; ConformalMapping (univalent maps of the exterior disc).
> - Eccentricity of an ellipse (papers 1). For an ellipse in a Euclidean plane, the image of {x²/a² + y²/b² = 1} (a ≥ b > 0) under an isometry, the eccentricity is e = √(1 − b²/a²) ∈ [0, 1), equal to c/a for the linear eccentricity c = √(a² − b²), half the distance between the foci. EllipsoidalFiguresOfEquilibrium's meridional eccentricity of the spheroid ![R, R, R√(1 − e²)] and the modulus e = √(1 − b²/a²) of EllipticIntegrals 8.1 are this eccentricity.
>   Check 1. e = 0 exactly for circles.
>   Check 2. x²/4 + y²/3 = 1 has a = 2, b = √3, c = 1 and e = 1/2, with foci (±1, 0).
>   Check 3. e is invariant under similarities: scaling both semi-axes by k > 0 leaves b/a unchanged.
>   Check 4. For the ellipse {z : |z − F₁| + |z − F₂| = 2a} with foci F₁ ≠ F₂, e = |F₁ − F₂|/(2a).
>   Needs: Mathlib EuclideanSpace and isometries; Mathlib Real.sqrt; consumers: EllipsoidalFiguresOfEquilibrium Conventions (pr 3455), EllipticIntegrals 8.1.
>
> Layer 2: Translational tilings, parallelohedra and the diffraction of point sets
> - Translational tiling (papers 2). Let G be an abelian group and F ⊆ G. A set A ⊆ G tiles G by F, written A ⊕ F = G, when every x ∈ G is uniquely a + f with a ∈ A and f ∈ F, i.e. the translates a + F (a ∈ A) partition G; F tiles when some such A exists. In a locally compact abelian group with Haar measure, such as ℝᵈ, a measurable tile Σ of positive finite measure tiles with Λ when almost every point lies in exactly one translate λ + Σ (Σ_{λ∈Λ}1_Σ(x − λ) = 1 a.e.); for a convex body this is equivalent to the translates covering ℝᵈ with pairwise disjoint interiors. Only translations are allowed.
>   Check 1. In ℤ, 2ℤ ⊕ {0, 1} = ℤ and ({0, 1} + 4ℤ) ⊕ {0, 2} = ℤ.
>   Check 2. {0, 1, 3} does not tile ℤ: if 0 ∈ A, the point 2 must lie in a + {0, 1, 3} with a ∈ {−1, 1, 2}, and each of these translates meets {0, 1, 3}.
>   Check 3. The closed cube [0, 1]ᵈ tiles ℝᵈ with ℤᵈ up to null sets but not exactly (neighbouring cubes share faces); the half-open cube [0, 1)ᵈ tiles exactly.
>   Needs: Mathlib: abelian groups, Haar and Lebesgue measure.
> - Periodic set (papers 2). A subset A of an abelian group G is (fully) periodic when A + H = A for a subgroup H of finite index, equivalently when A is a finite union of cosets of H; it is weakly periodic when A + h = A for some h ≠ 0 (a stabilizer of infinite index allowed). In ℝᵈ a periodic (crystallographic) point set is a finite union of cosets λ_i + Λ of one full-rank lattice Λ, and a translational tiling is periodic when its set of translations is.
>   Check 1. 2ℤ ∪ (5 + 6ℤ) ⊆ ℤ is periodic with period group 6ℤ, while ℕ ⊆ ℤ is not even weakly periodic.
>   Check 2. ℤ × {0} ⊆ ℤ² is weakly periodic, invariant under ℤ × {0}, but not periodic.
>   Check 3. ℤᵈ ∪ (ℤᵈ + (1/2, …, 1/2)) ⊆ ℝᵈ is a periodic point set, the union of two cosets of ℤᵈ.
>   Needs: Mathlib: subgroups of finite index, ZLattice.
> - Parallelohedron (papers 1). A parallelohedron is a convex polytope P ⊆ ℝᵈ with nonempty interior that tiles ℝᵈ by translations: some T ⊆ ℝᵈ has ⋃_{t∈T}(P + t) = ℝᵈ with the interiors of distinct translates disjoint (a translational tiling with a convex polytope as tile). The Minkowski–Venkov–McMullen characterization (P and its facets centrally symmetric, belt condition on (d−2)-faces) and the existence of a face-to-face lattice tiling are theorems.
>   Check 1. The cube [0, 1]ᵈ is a parallelohedron with T = ℤᵈ, and so is the Voronoi cell of every lattice (LatticePackingsAndPerfectForms 3.1).
>   Check 2. The regular hexagon with vertices e^{ikπ/3} tiles ℝ² with T the lattice spanned by √3e^{iπ/6} and √3e^{iπ/2}.
>   Check 3. The image of a parallelohedron under an affine bijection is a parallelohedron.
>   Check 4. The L-tromino of three unit squares tiles ℝ² by translations but is not convex, so it is not a parallelohedron.
>   Needs: Translational tiling (TranslationalTilings); CombinatorialConvexPolytopes (pr 4859: convex polytopes); Centrally symmetric set (CombinatorialConvexPolytopes).
> - Affinely Voronoi parallelohedron (papers 1). A parallelohedron P ⊆ ℝᵈ is affinely Voronoi (satisfies Voronoi's conjecture) if A(P) = DV₀(Λ) for some full-rank lattice Λ ⊆ ℝᵈ and affine bijection A, where DV₀(Λ) = {x : |x| ≤ |x − λ| for all λ ∈ Λ} is the Dirichlet–Voronoi cell of LatticePackingsAndPerfectForms 3.1; equivalently, up to translation, P is the Voronoi cell of a lattice for some Euclidean inner product. Voronoi's conjecture that every parallelohedron is affinely Voronoi is not part of the definition.
>   Check 1. Every parallelogram is affinely Voronoi, as an affine image of [−1/2, 1/2]², the Voronoi cell of ℤ².
>   Check 2. The regular hexagon is the Voronoi cell of the hexagonal lattice.
>   Check 3. The two formulations agree: A(P) = DV₀(Λ) for the standard inner product iff P − A⁻¹(0) is the Voronoi cell of A_lin⁻¹Λ for the inner product ⟨A_lin ·, A_lin ·⟩.
>   Needs: Parallelohedron; LatticePackingsAndPerfectForms 3.1 (Voronoi cell); Mathlib ZLattice.
> - Lattice of a parallelohedron (papers 1). For a parallelohedron P ⊆ ℝᵈ centred at the origin, its lattice Λ_P is the additive group generated by the facet vectors 2c_F, c_F the centre of the facet F, and its tiling is T_P = {P + x : x ∈ Λ_P}. That Λ_P is a full-rank lattice and T_P the unique face-to-face tiling of ℝᵈ by translates of P containing P (the intersection of two tiles being a face of both) is the Venkov–McMullen theorem, not part of the definition.
>   Check 1. For P = [−1, 1]² the facet centres are ±e₁, ±e₂, so Λ_P = 2ℤ² and T_P is the grid of squares of side 2.
>   Check 2. For the regular hexagon with vertices e^{ikπ/3} the facet centres are (√3/2)e^{i(π/6 + kπ/3)}, so Λ_P is the hexagonal lattice generated by √3e^{iπ/6} and √3e^{iπ/2}.
>   Check 3. The brick tiling by [−1, 1] × [−1/2, 1/2] with alternate rows shifted by 1 is a translational tiling that is not face-to-face; T_P is the grid 2ℤ × ℤ instead.
>   Needs: Parallelohedron; Centrally symmetric set (CombinatorialConvexPolytopes); CombinatorialConvexPolytopes (facets); Mathlib ZLattice.
> - Free direction of a parallelohedron (papers 1). A nonzero vector v is a free direction of a d-dimensional parallelohedron P ⊆ ℝᵈ if the Minkowski sum P + I is again a parallelohedron for some nondegenerate segment I parallel to v. The independence of the length of I and the combinatorial characterization of free directions (Grishukhin; Dutour Sikirić–Grishukhin–Magazinov) are theorems.
>   Check 1. Every coordinate direction eᵢ is free for the cube [0, 1]ᵈ, the sum being a box.
>   Check 2. For the regular hexagon every direction parallel to a side is free: the sum is again a centrally symmetric hexagon, and centrally symmetric hexagons tile the plane by translations.
>   Check 3. v is free for P exactly when A_lin v is free for A(P), for an affine bijection A.
>   Needs: Parallelohedron; Mathlib Minkowski sums.
> - Aperiodic tile (papers 1). A translational tile F (a finite subset of a discrete abelian group G, or a measurable subset of ℝᵈ up to null sets; TranslationalTilings' translational tiling) is aperiodic if it tiles by translations but no tiling set A with A ⊕ F = G is periodic (TranslationalTilings' periodic set). It is a property of the tile, not of one tiling; the existence of aperiodic tiles in some groups is a theorem.
>   Check 1. {0, 1} ⊆ ℤ tiles with the periodic set 2ℤ, so it is not aperiodic.
>   Check 2. The square {0, 1}² ⊆ ℤ² is not aperiodic (it tiles with 2ℤ²), although it also has non-periodic tilings with independently shifted rows.
>   Check 3. F is aperiodic exactly when F + x and φ(F) are, for x ∈ G and an automorphism φ of G.
>   Needs: Translational tiling (TranslationalTilings); Periodic set (TranslationalTilings).
> - Asymptotic density of a point set (papers 1). For a locally finite set Λ ⊆ ℝᵈ, its asymptotic density is D(Λ) = lim_{R→∞} #(Λ ∩ B_R(0))/vol(B_R(0)) when the limit exists, the upper and lower densities using limsup and liminf (values in [0, ∞]); the uniform density asks for the same limit uniformly in the centres of the balls, which is strictly stronger.
>   Check 1. D(ℤ) = lim (2⌊R⌋ + 1)/(2R) = 1, and ℕ ⊆ ℝ has density 1/2.
>   Check 2. Λ = ⋃_k ([4^k, 2·4^k) ∩ ℤ) has no density: the ratio is about 1/3 at R = 2·4^k and about 1/6 at R = 4^{k+1}.
>   Check 3. ℕ has density 1/2 for balls centred at 0 but no uniform density: balls of radius R centred far to the right contain about 2R of its points (ratio 1), those far to the left none.
>   Needs: Mathlib Lebesgue measure; SpatialPointProcessFoundations (Layer 1: locally finite counting measures).
> - Autocorrelation measure (papers 1). For a locally finite set Λ ⊆ ℝᵈ, its autocorrelation is the vague limit γ = lim_{R→∞} vol(B_R)⁻¹ Σ_{x,y ∈ Λ∩B_R} δ_{x−y} of the truncated autocorrelations, both points being cut off in the same centred ball and R running through the reals (or a chosen averaging sequence of balls or van Hove sets), when the limit exists.
>   Check 1. For Λ = ℤ the truncated autocorrelations converge to γ = Σ_{k∈ℤ} δ_k = δ_ℤ.
>   Check 2. For a lattice Λ ⊆ ℝᵈ, γ = covol(Λ)⁻¹·δ_Λ.
>   Check 3. A finite set has γ = 0, and γ is symmetric: γ(−E) = γ(E).
>   Needs: Asymptotic density of a point set; SpatialPointProcessFoundations (Layer 1: vague topology).
> - Diffraction measure (papers 1). For a point set with autocorrelation γ, the diffraction measure is the distributional Fourier transform γ̂ (φ ↦ γ(φ̂), φ̂(k) = ∫ φ(x)e^{−2πik·x}dx); that it is a positive translation-bounded measure, γ being positive definite, is a theorem. Its support, the complement of the largest open γ̂-null set, is the diffraction spectrum, and its atoms are the Bragg peaks.
>   Check 1. For Λ = ℤ, γ̂ = δ_ℤ by Poisson summation: pure point diffraction with a Bragg peak of intensity 1 at each integer.
>   Check 2. For a lattice Λ, γ̂ = covol(Λ)⁻²·δ_{Λ*}, Λ* the dual lattice.
>   Check 3. For a finite set γ = 0, so γ̂ = 0 and the diffraction spectrum is empty.
>   Needs: Autocorrelation measure; Mathlib Fourier transform and tempered distributions; ThetaSeries Layer 1 (Poisson summation).
> - Stealthy hyperuniform point set (papers 1). A hyperuniform point set Λ ⊆ ℝᵈ with diffraction measure γ̂ is stealthy if 0 is an isolated point of the support of γ̂: γ̂({0}) > 0 and γ̂(B_ε(0) ∖ {0}) = 0 for some ε > 0. Hyperuniformity is a hypothesis, as the papers' name 'stealthy hyperuniform' says, and a diffraction that merely vanishes near 0 does not make a set stealthy.
>   Check 1. Every lattice Λ is stealthy, for every ε below the minimal norm of Λ*.
>   Check 2. Finite unions of translates of one lattice are stealthy, their diffraction being supported on the dual lattice.
>   Check 3. Stealthiness is invariant under translations and rotations of the set, and dilating the set by c > 0 changes the admissible ε to ε/c.
>   Check 4. A finite set has autocorrelation 0, hence γ̂ = 0 and 0 ∉ supp γ̂: it is not stealthy, although γ̂ vanishes near 0.
>   Needs: Diffraction measure; Hyperuniform point set (another entry of the list).
>
> Layer 3: Descartes configurations and Apollonian circle packings
> - Apollonian circle packing (papers 2). Start from a Descartes configuration: four mutually tangent generalized circles (circles or lines of the Riemann sphere) with disjoint interiors, with oriented curvatures (b₁, b₂, b₃, b₄) (a bounding circle negative, a line 0) satisfying (Σb_i)² = 2Σb_i². Repeatedly, for each triple of mutually tangent circles present, add the circles tangent to all three, i.e. replace b_i by b_i′ = 2Σ_{j≠i}b_j − b_i; the Apollonian circle packing is the set of all circles so obtained, with its curvature multiset, and the Apollonian gasket is the closure of their union (the residual set, the complement of the open discs). Up to Euclidean motion the packing is determined by its initial curvature quadruple; the normalized gasket in the closed unit disc is also the limit set of three parabolic Möbius maps.
>   Check 1. (−1, 2, 2, 3) satisfies (Σb)² = 36 = 2Σb², and its four moves give the curvatures 15, 6, 6 and 3.
>   Check 2. The strip packing from (0, 0, 1, 1), two parallel lines and two tangent unit circles, satisfies Descartes' relation (4 = 4); replacing a line gives the curvature 2(0 + 1 + 1) − 0 = 4, the circle in the gap between the two unit circles and the other line.
>   Check 3. Every curvature in the packing generated by (−1, 2, 2, 3) is an integer, since the moves b_i ↦ 2Σ_{j≠i}b_j − b_i preserve integrality.
>   Needs: Mathlib: circles, Möbius transformations; KleinianGroups §0.1 (Möbius action).
> - Apollonian group (papers 1). The Apollonian group 𝒜 ⊂ GL₄(ℤ) is the group generated by the four involutions S₁, …, S₄, where S_i replaces the i-th entry a_i of a quadruple by 2(Σ_{j≠i} a_j) − a_i and fixes the others. It preserves the Descartes form Q_D(a) = (Σa_i)² − 2Σa_i², hence acts on Descartes quadruples, and the Descartes quadruples of an Apollonian packing form a single 𝒜-orbit, whose entries are the curvatures of the packing.
>   Check 1. S_i² = 1, and Q_D(S_ia) = Q_D(a): as a function of a_i, Q_D is a quadratic symmetric about a_i = Σ_{j≠i}a_j, and S_i is the reflection in that value.
>   Check 2. (−1, 2, 2, 3) is a Descartes quadruple, 36 = 2(1 + 4 + 4 + 9), and S₁ sends it to (15, 2, 2, 3), again with (22)² = 2(225 + 4 + 4 + 9).
>   Check 3. The orbit of an integral quadruple consists of integral quadruples, so a packing with one integral Descartes quadruple is integral.
>   Needs: Descartes quadruple; Apollonian circle packing (ApollonianCirclePackings); Mathlib Matrix.GeneralLinearGroup.
> - Integral Apollonian circle packing (papers 1). An Apollonian circle packing is integral when one (equivalently every) Descartes quadruple of curvatures in it consists of integers, so that all curvatures are integers; it is primitive when moreover the gcd of a quadruple's entries, which is the same for every quadruple of the packing, is 1. The root quadruple of an integral packing is its Descartes quadruple consisting of the four smallest curvatures (the outer circle's negative curvature first).
>   Check 1. (−1,2,2,3) is a Descartes quadruple (2(1+4+4+9)=36=(−1+2+2+3)²) and is the root quadruple of a primitive integral packing.
>   Check 2. The reflections x_i↦2Σ_{j≠i}x_j−x_i of the Apollonian group preserve integrality and the gcd: (−1,2,2,3)↦(−1,2,6,3)↦(−1,2,6,11).
>   Check 3. Halving all radii of that packing gives the quadruple (−2,4,4,6): integral but not primitive.
>   Check 4. The strip packing (0,0,1,1) is integral and primitive.
>   Needs: Apollonian circle packing; Mathlib: integer gcd, quadratic forms.
> - Missing curvature of an Apollonian packing (papers 1). For a primitive integral Apollonian packing 𝒜, a positive integer c is admissible for 𝒜 when it is congruent modulo 24 to the curvature of some circle of 𝒜, and missing when it is admissible but no circle of 𝒜 has curvature c.
>   Check 1. In the packing with root quadruple (−1,2,2,3) the curvatures modulo 24 are exactly 2, 3, 6, 11, 14, 15, 18, 23 (the orbit of the root quadruple under the Apollonian group mod 24), so 1, 5 and 7 are not admissible.
>   Check 2. All of 2, 3, 6, 11, 14, 15, 18, 23, 26, 27, 30 occur as curvatures in that packing, so none of them is missing.
>   Check 3. Every curvature of 𝒜 is admissible, and admissibility depends only on c mod 24.
>   Needs: Integral Apollonian circle packing.
> - Oriented curvature of a generalized circle (papers 1). A generalized (oriented) circle is a circle or a line in the plane, completed in the Riemann sphere, together with a choice of one complementary component as its interior; its oriented curvature (bend) is 1/r if the interior is the bounded disc of radius r, −1/r if the interior is the unbounded component, and 0 for a line. Two generalized circles are tangent with disjoint interiors if they meet in exactly one point of the extended plane and their interiors are disjoint.
>   Check 1. The unit circle with the unit disc as interior has bend 1, with the exterior as interior bend −1, and the real line with the upper half-plane has bend 0.
>   Check 2. The lines y = 0 and y = 1 with interiors y < 0 and y > 1 are tangent with disjoint interiors, meeting only at ∞.
>   Check 3. The circles |z| = 1 and |z − 3| = 2, with their discs as interiors, are tangent at 1 with disjoint interiors and bends 1 and 1/2.
>   Check 4. z ↦ 1/z maps the circle |z − 1| = 1 to the line Re w = 1/2: bends are not Möbius invariant, but tangency with disjoint interiors is preserved.
>   Needs: Mathlib complex numbers and the Riemann sphere; Möbius transformations (Mathlib, Tau Ceti).
> - Descartes quadruple (papers 1). A Descartes quadruple is (a, b, c, d) ∈ ℝ⁴ with (a + b + c + d)² = 2(a² + b² + c² + d²) and a + b + c + d > 0; it is integral if it lies in ℤ⁴ and primitive if moreover gcd(a, b, c, d) = 1. That these are exactly the bend quadruples of four mutually tangent generalized circles with disjoint interiors is the Descartes circle theorem, not part of the definition.
>   Check 1. (−1, 2, 2, 3) is a primitive integral Descartes quadruple: 6² = 36 = 2(1 + 4 + 4 + 9).
>   Check 2. (0, 0, 1, 1), two parallel lines and two unit circles, is one: 2² = 4 = 2(0 + 0 + 1 + 1); (1, 1, 1, 1) is not, as 16 ≠ 8.
>   Check 3. (1, −2, −2, −3) satisfies the quadratic equation but has negative sum, so it is excluded.
>   Check 4. Replacing a by 2(b + c + d) − a preserves the equation: (−1, 2, 2, 3) gives (15, 2, 2, 3), with 22² = 484 = 2(225 + 4 + 4 + 9).
>   Needs: Oriented curvature of a generalized circle.
>
> Layer 4: Bar-joint frameworks, rigidity matrices and generic rigidity matroids
> - Edge function of a framework (papers 1). For a finite simple graph G = (V, E) and d ≥ 1, the edge function (measurement map) m_{d,G} : (ℝᵈ)^V → ℝ^E sends a placement p to the squared edge lengths (‖p(u) − p(v)‖²)_{uv∈E}; it is a polynomial map and does not depend on the order of the endpoints of an edge. It extends the planar bar frameworks of SwitchingGamesForestCountsAndBracedGrids 4.0 (`p : ι → ℝ × ℝ` with a relation `bar`) to every dimension.
>   Check 1. For K₃ with p = (0,0), (1,0), (0,1) the edge function is (1, 2, 1) on the edges 01, 12, 02.
>   Check 2. m_{d,G}(Ap + b) = m_{d,G}(p) for every orthogonal A and translation b (invariance under rigid motions).
>   Check 3. m_{d,G}(t·p) = t²·m_{d,G}(p): the map is homogeneous of degree 2.
>   Needs: SwitchingGamesForestCountsAndBracedGrids 4.0 (planar frameworks); Mathlib SimpleGraph; Mathlib Euclidean space.
> - Rigidity matrix (papers 1). For a d-dimensional framework (G, p), the rigidity matrix R(G, p) is the real E × (V × d) matrix whose row for an edge uv has p(u) − p(v) in the d columns of u, p(v) − p(u) in those of v and zeros elsewhere; it is one half of the Jacobian of m_{d,G} at p, its row space does not depend on how each edge is oriented, and its kernel is the space of infinitesimal flexes, equal for d = 2 to `infFlexes p bar` of SwitchingGamesForestCountsAndBracedGrids 4.0.
>   Check 1. For K₂ in ℝ¹ with p = (0, 1) the matrix is [−1, 1] and its kernel is the line of equal velocities (translations).
>   Check 2. For d = 2 the kernel of R(G, p) is `infFlexes p bar` of SwitchingGamesForestCountsAndBracedGrids 4.0, the row condition being (p(u) − p(v))·(u_u − u_v) = 0.
>   Check 3. For the triangle K₃ with affinely independent vertices in ℝ², R is a 3 × 6 matrix of rank 3, and its kernel is the 3-dimensional space of rigid-motion flexes.
>   Needs: Edge function of a framework; SwitchingGamesForestCountsAndBracedGrids 4.0; Mathlib matrices and rank.
> - Generic rigidity matroid (papers 1). For a finite graph G and d ≥ 1, the d-dimensional rigidity matroid R_d(G) is the row matroid, on the edge set E(G), of R(G, p) for a generic placement p (coordinates algebraically independent over ℚ), as a Mathlib matroid; it does not depend on the generic p, since a minor of R(G, p) vanishes at one generic point exactly when it vanishes as a polynomial with rational coefficients. Its rank function is written r_d.
>   Check 1. R_1(G) is the cycle matroid of G (TuttePolynomialAndArrangements 4.1): in ℝ¹ a set of rows is independent exactly when its edges form a forest.
>   Check 2. In R_2 the triangle is independent (rank 3) and K₄ has rank 5 = 2·4 − 3, so its six edges contain a circuit.
>   Check 3. For a subgraph H of G, R_d(H) is the restriction of R_d(G) to E(H), and isomorphic graphs have isomorphic rigidity matroids.
>   Needs: Rigidity matrix; Mathlib matroids (row matroid of a matrix); Mathlib algebraic independence; TuttePolynomialAndArrangements 4.1.
> - Generically rigid graph (papers 1). A graph G on a finite vertex set V is (generically) rigid in ℝᵈ if r_d(E(G)) = r_d(E(K_V)), that is, its edges span the d-dimensional rigidity matroid of the complete graph on V; for |V| ≥ d + 1 that rank is d|V| − (d+1 choose 2) and the condition says that generic frameworks (G, p) are infinitesimally rigid. The spanning form is the definition, valid for every vertex set.
>   Check 1. The triangle is rigid in ℝ², while the 4-cycle C₄ is not (rank 4 < 5 = r_2(E(K₄))).
>   Check 2. K₂ is rigid in ℝ³ (its edge spans R_3(K₂)), although d|V| − (d+1 choose 2) = 0 ≠ 1: the count formula only applies for |V| ≥ d + 1.
>   Check 3. For a nonempty vertex set V, a graph is rigid in ℝ¹ exactly when it is connected: R_1 is the cycle matroid, so r_1(E(G)) = |V| − c(G) and r_1(E(K_V)) = |V| − 1.
>   Needs: Generic rigidity matroid.
>
> Layer 5: Periodic charge distributions on lattices and the energy of ionic crystals
> - Periodic charge distribution (papers 1). For a lattice Λ ⊂ ℝ^d with basis b₁, …, b_d and an integer N ≥ 1, an N-periodic charge distribution is a function ε: Λ → ℝ with ε(x + Nb_i) = ε(x) for all i, i.e. a function on Λ/NΛ. It is admissible (neutral and normalised) if Σ_{x∈K_N}ε(x) = 0 and Σ_{x∈K_N}ε(x)² = N^d, over the period cell K_N = {Σm_ib_i : 0 ≤ m_i < N}.
>   Check 1. On Λ = ℤ² with N = 2, the rock-salt pattern ε(x) = (−1)^{x₁+x₂} is admissible: its sum over K₂ is 0 and its square sum is 4 = 2².
>   Check 2. An N-periodic distribution is kN-periodic for every k ≥ 1, and admissibility is preserved: sums over K_{kN} are k^d times those over K_N.
>   Check 3. For N = 1 none is admissible: a constant with sum 0 is 0, whose square sum is 0 ≠ 1.
>   Check 4. Any set of representatives of Λ/NΛ can replace K_N without changing the sums.
>   Needs: Mathlib: lattices in ℝ^d and the quotient Λ/NΛ.
> - Ionic crystal energy (papers 1). For an admissible N-periodic charge distribution ε on Λ and an interaction p: (0, ∞) → ℝ of the squared distance, the energy per site is C_{p,Λ}(ε) = N^{−d}Σ_{y∈K_N}Σ_{x∈Λ, x≠y}ε_xε_yp(|x − y|²), assuming the inner sums converge absolutely. Born's problem asks for its minimum over all periods N and all admissible ε. The papers' case is d = 2 with p completely monotone.
>   Check 1. C_{p,Λ}(ε) does not depend on the period used: viewing ε as kN-periodic gives the same value.
>   Check 2. C_{p,Λ}(ε(· + z)) = C_{p,Λ}(ε) for z ∈ Λ, and C_{p,Λ}(−ε) = C_{p,Λ}(ε).
>   Check 3. On Λ = ℤ with p(r) = e^{−tr} and ε(x) = (−1)^x (N = 2), C = Σ_{k≠0}(−1)^ke^{−tk²} = θ₄(e^{−t}) − 1.
>   Check 4. C is linear in p, so for completely monotone p = ∫e^{−tr}dν(t), C_p = ∫C_{e^{−t·}}dν(t).
>   Needs: Periodic charge distribution; Completed/OneParameterSemigroups (completely monotone functions); SpecialFunctionsTheta (Jacobi theta functions).
>
> Rules for this roadmap.
> - One place per notion: a notion that an existing roadmap or the library already defines is cited from there, with the section or declaration, and not defined again; where an existing section defines a narrower form, this roadmap states the general one and says so.
> - No gaps: if a definition here needs a notion that no roadmap and neither library states, the roadmap states that notion too, in a section of its own before the first use, with its own checks. Nothing is declared as missing.
> - Each definition is a numbered section with its own Needs line, so that a consumer can cite it alone.
> - Suggested.lean declares the definitions that the pinned libraries can already express, and the checks as statements where they are short; a definition whose carriers are missing is a README target only.

### Why it matters for the library

> 14 research papers of the definitions census (872 papers of 2024 to 2026 in general and specialist journals) need these 32 definitions to state their main theorems, and no roadmap on main or in an open pull request states them (three independent readings of every roadmap). The most used: Translational tiling (2 papers), Periodic set (2 papers), Apollonian circle packing (2 papers), Oriented curvature of a generalized circle (1 papers), Descartes quadruple (1 papers), Isosceles triangle (1 papers).

### Known sources

> https://doi.org/10.4007/annals.2024.200.2.6 — Summer Haag, Clyde Kertzer, James Rickards, Katherine E. Stange, The local-global conjecture for Apollonian circle packings is false, Annals of Mathematics 200 (2024), no. 2: uses Apollonian circle packing, Apollonian group, Integral Apollonian circle packing, Missing curvature of an Apollonian packing, Oriented curvature of a generalized circle, Descartes quadruple
> https://doi.org/10.1007/s00222-025-01325-0 — Alexey Garber, Voronoi conjecture for five-dimensional parallelohedra, Inventiones mathematicae 240 (2025), no. 2: uses Translational tiling, Parallelohedron, Affinely Voronoi parallelohedron, Lattice of a parallelohedron, Free direction of a parallelohedron
> https://doi.org/10.1007/s00222-024-01307-8 — Lior Alon, Mario Kummer, Pavel Kurasov, Cynthia Vinzant, Higher dimensional Fourier quasicrystals from Lee–Yang varieties, Inventiones mathematicae 239 (2025), no. 1: uses Periodic set, Asymptotic density of a point set, Autocorrelation measure, Diffraction measure, Stealthy hyperuniform point set
> https://doi.org/10.1017/fmp.2025.4 — Dániel Garamvölgyi, Tibor Jordán, Csaba Király, Soma Villányi, Highly connected orientations from edge-disjoint rigid subgraphs, Forum of Mathematics, Pi 13 (2025): uses Edge function of a framework, Rigidity matrix, Generic rigidity matroid, Generically rigid graph
> https://doi.org/10.4007/annals.2024.200.1.5 — Rachel Greenfeld, Terence Tao, A counterexample to the periodic tiling conjecture, Annals of Mathematics 200 (2024), no. 1: uses Translational tiling, Periodic set, Aperiodic tile
> https://doi.org/10.1007/s00222-025-01398-x — Hongbin Chen, Changfeng Gui, Ruofei Yao, Uniqueness of critical points of the second Neumann eigenfunctions on triangles, Inventiones mathematicae 244 (2026), no. 1: uses Isosceles triangle, Superequilateral triangle
> https://doi.org/10.1215/00127094-2025-0034 — David Kalaj, Petar Melentijević, Gaussian Curvature Conjecture For Minimal Graphs, Duke Mathematical Journal 175 (2026), no. 3: uses Incircle of a polygon, Bicentric polygon
> https://doi.org/10.1017/fmp.2026.10040 — Laurent Bétermin, Markus Faulhuber, Stefan Steinerberger, A variational principle for Gaussian lattice sums, Forum of Mathematics, Pi 14 (2026): uses Periodic charge distribution, Ionic crystal energy
> https://doi.org/10.4007/annals.2020.191.1.3 — Chris Judge, Sugata Mondal, Euclidean triangles have no hot spots, Annals of Mathematics 191 (2020), no. 1: uses Obtuse triangle
> https://doi.org/10.1215/00127094-2025-0043 — Joshua Evan Greene, Andrew Lobb, Polynomial inscriptions, Duke Mathematical Journal 175 (2026), no. 4: uses Regular polygon
> https://doi.org/10.1215/00127094-2025-0025 — Paul Hagelstein, Blanca Radillo-Murguia, Alexander Stokolos, Probabilistic construction of Kakeya-type sets in R2 associated to separated sets of directions, Duke Mathematical Journal 175 (2026), no. 2: uses Rectangle
> https://doi.org/10.1007/s00222-026-01405-9 — Curtis T. McMullen, The question mark function, welding, and complex dynamics, Inventiones mathematicae 244 (2026), no. 2: uses Hypocycloid

### Suggested name

> DiscreteAndEuclideanGeometryDictionary

### Licence class of the sources

> Unknown
