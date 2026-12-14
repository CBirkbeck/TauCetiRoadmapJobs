Verdict: design
Name: HigherTeichmullerTheoryDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap. It covers the definitions that research papers in higher Teichmüller theory need to state their main theorems. Each definition comes with the basic facts and Checks that show it is the intended notion. The roadmap states no research theorem and no classification. A later research roadmap cites its sections for definitions.

There are two strands. They share no layer:

- **Geometry and dynamics** (Layers 1–5):
  - properly convex sets in real projective space and in the sphere of rays, and the structure of their boundaries;
  - flags, Cartan projections and flow spaces;
  - Anosov representations;
  - limit sets and convex cocompact actions, both in rank-one geometry and in projective geometry.
- **Higgs bundles** (Layers 6–9):
  - the isotropy data of a real reductive group;
  - twisted (H, V)-pairs on curves and the degree of their parabolic reductions;
  - α-semistability, α-stability and α-polystability;
  - S-equivalence and the moduli-space predicate.

**Proposed layers.** The numbering is a proposal for the design.

- Layer 1, convex sets in projective space and in the sphere of rays: §1.1 rays, charts and spans; §1.2 convex and properly convex sets.
- Layer 2, boundary structure: §2.1 hulls, relative interior and relative boundary; §2.2 supporting hyperplanes and C¹ points; §2.3 faces, extremal points and strict convexity; §2.4 automorphisms and divisibility.
- Layer 3, flags, Cartan projections and flow spaces: §3.1 opposite parabolics and transverse flags; §3.2 the Cartan projection and singular-value gaps; §3.3 flow spaces of hyperbolic groups.
- Layer 4, Anosov representations: §4.1 the Cartan-projection (gap) form; §4.2 transverse dynamics-preserving boundary maps; §4.3 the flow form; §4.4 Anosov loci in Hom(Γ, G).
- Layer 5, limit sets and convex cocompactness: §5.1 limit sets in hyperbolic spaces; §5.2 rank-one convex cocompactness; §5.3 full orbital limit sets and convex cores in projective space; §5.4 projective convex cocompactness.
- Layer 6, isotropy data and cocharacter filtrations: §6.1 the isotropy representation; §6.2 cocharacter parabolics on representations.
- Layer 7, twisted pairs and degrees: §7.1 twisted (H, V)-pairs and G^ℝ-Higgs bundles; §7.2 the degree of a parabolic reduction.
- Layer 8, stability: §8.1 α-semistable, α-stable and α-polystable pairs.
- Layer 9, moduli: §9.1 S-equivalence and polystable classes; §9.2 moduli spaces of semistable pairs.

How the layers depend on each other:
- Layer 2 needs Layer 1.
- Layer 3 needs only suppliers.
- Layer 4 needs Layer 3.
- Layer 5 needs Layers 1–2 for the projective part. Its rank-one part needs only suppliers.
- Layers 6–9 form a chain. They depend on none of Layers 1–5.

**Changes to the filed scope.**

1. **Order and missing notions.** The filed list leaves several notions without a definition. The filed rule says "No gaps", so each of these gets its own section before its first use:
   - opposite parabolic subgroups and transverse flags (§3.1);
   - the Cartan projection and singular-value gaps, including the non-archimedean case (§3.2);
   - the flow space of a hyperbolic group (§3.3);
   - the isotropy representation (H, 𝔪^ℂ) of a real reductive group (§6.1);
   - the subspaces V(λ) and V(λ)⁰ of a representation (§6.2);
   - S-equivalence (§9.1).

   RealSemisimpleLieGroups owns the parabolic subgroups, but it has nothing on opposite parabolics or transversality. It also leaves out the visual boundary.
2. **Anosov: two forms, both general.** The filed entry asks for two forms. They get separate sections:
   - The gap form (§4.1), for any finitely generated group. It uses a linear lower bound on the roots of the Cartan projection, and singular-value gaps for matrix groups over ℝ, ℂ or a non-archimedean local field. That Γ is then hyperbolic is a cited theorem (BPS19 Theorem 3.2; KLP17 Theorem 1.1).
   - The flow form (§4.3), for word-hyperbolic groups. It uses transverse boundary maps and uniform contraction over a flow space (GW12 Definition 2.10).

   The equivalence of the two forms for hyperbolic groups is a cited remark, never a target (GGKW17 Theorem 1.3; BPS19 Propositions 4.5 and 4.9; KLP17 Theorem 1.1). Three other comparisons are remarks too:
   - the flat-bundle section presentation (GW12 Definition 2.2 and Remark 2.11; GGKW17 Definition 2.30);
   - Labourie's original sign convention (GW12 Remark 2.4; Lab06 §2.0.7);
   - GGKW17's coset-distance form (Definition 2.33).

   The filed "contracting-neighbourhood presentation" has no locator in the sources read. It is not a target, and the design adds it only if a source supplies it.

   Flow spaces enter as a structure with the properties of GW12 Theorem 2.9. Their existence is a cited theorem (Gromov, Champetier, Mineyev).
3. **Rank-one convex cocompactness, generalised.** The filed entry asks for this in a rank-one symmetric space. The limit set is defined for isometric actions on a proper geodesic Gromov hyperbolic space (§5.1). The convex hull and convex cocompactness are defined on a proper CAT(0) space that is Gromov hyperbolic (§5.2). Rank-one symmetric spaces are instances. That they are CAT(0) and Gromov hyperbolic is a cited fact: no roadmap proves it (see Risks). The narrower form, FuchsianOrbifoldsPartII §§0.1–0.2 (limit set and Nielsen core for PSL₂(ℝ)), is a special case, and §5.2 says so.
4. **The Higgs side is algebraic over any field. The holomorphic case is the comparison.** The filed entries define holomorphic principal H-bundles on a compact Riemann surface, a Chern–Weil degree and a gauge-theoretic topology. No roadmap and neither library owns holomorphic principal bundles: ComplexManifolds Milestone 7 and ComplexKahlerGeometry §4.1 have only vector and line bundles. A narrower algebraic owner exists, EndoscopicTransferAndUnitaryTraceComparison §§3.6, 3.7 and 3.18a, which covers Hitchin stacks, slope stability and character degrees over finite fields. So the general definitions are algebraic:
   - pairs are H-torsors on a smooth projective curve over a field, built from SchemeAndStackFoundations §§1.15–1.16 (torsors and contracted products);
   - the degree of a parabolic reduction is the degree of the line bundle attached to a character, as in GGM09 Definition 2.7.

   Several statements are cited remarks rather than targets:
   - The compact-Riemann-surface case is k = ℂ, with GAGA identifying algebraic and holomorphic torsors.
   - The Chern–Weil integral of the filed entry agrees with the character degree (GGM09 §2.6; CharacteristicClasses §4.1; ComplexKahlerGeometry §4.2).
   - The gauge-theoretic topology of BCGGO24 §6.1 is the analytic topology of the moduli space (GGM09 Theorem 3.4).
5. **Stability with a parameter α.** The filed entry fixes α = 0. Its own Check (ℂ* with trivial action) shows that α = 0 forces degree zero. The papers use α (GGM09 Definition 2.9; BCGGO24 Definition 6.1), so §8.1 states the general α-version. α = 0 is the default, and for GL_n the slope parameter is a Check.
6. **The moduli entry, settling the checker's note.**
   - The filed entry identifies the GL_n and SL_n case "over any field" with "Nitsure's coarse moduli scheme". No legal copy of Nitsure's paper was found (see the report). Nitsure works over an algebraically closed field. The relative construction over any field, and over bases of finite type over a universally Japanese ring, is Lan14 Theorem 1.1, which this roadmap cites instead.
   - The checker's note about "μ_n before rigidification" is settled by keeping the stack separate from the moduli space:
     - §7.1 defines the stack of pairs, which keeps every automorphism group, including the central μ_n of the fixed-determinant trace-free SL_n case.
     - §9.2 defines the moduli space as a predicate, a uniform categorical moduli space in the sense of SchemeAndStackFoundations §1.23 whose geometric points are the S-equivalence classes. Its existence is cited.
   - The μ_n-rigidified fixed-determinant spaces stay with TopologicalMirrorSymmetryForHitchinSystems §3.1, a narrower form.
7. **Equivalences are remarks.** These are cited remarks, never targets:
   - Gromov hyperbolicity of rank-one symmetric spaces;
   - the GAGA and Chern–Weil comparisons;
   - the existence of the polystable representative of an S-equivalence class;
   - the independence of the limit set from the base point. Its proof is short, so the design may make it a Fact.

**Already owned elsewhere, cited and not redefined.**

- **Mathlib:**
  - `Projectivization` (written `ℙ K V`) with its quotient topology `Projectivization.instTopologicalSpace` and the group actions of `LinearAlgebra/Projectivization/Action.lean`;
  - `Module.Ray`;
  - `ConvexCone.Salient` and `ProperCone`;
  - `convexHull`, `intrinsicInterior`, `intrinsicFrontier`, `IsExtreme` and `IsExposed`;
  - `LinearMap.singularValues` (zero-indexed and antitone);
  - `Group.Generators.wordLength` and `Group.Generators.groupNorm`;
  - `Metric.gromovProduct`;
  - `Metric.hausdorffDist`.
- **Tau Ceti:**
  - `Matrix.GeneralLinearGroup.existsUnique_pos_antitone_and_eq_unitary_mul_diagonal_mul_unitary` and `Matrix.GeneralLinearGroup.mem_doubleCoset_unitarySubgroup_iff_singularValues_eq` (KAK over ℝ and ℂ);
  - `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow` (the Cartan decomposition of GL_n over the fraction field of a discrete valuation ring);
  - `TauCeti.IsGeodesicSpace`.
- **Affine convexity.** Support at frontier points: ConvexAnalysisAndDuality §1.1 (`exists_support_of_mem_frontier`, `exists_nontrivial_support_of_notMem_intrinsicInterior`). Extreme points: ConvexAnalysisAndDuality §1.2.
- **Real Lie theory.**
  - Restricted roots, simple roots `Π` and the closed chamber `𝔞̄⁺`: RealSemisimpleLieGroups Conventions and §§1.1–1.3.
  - Bruhat decomposition and big cell: RealSemisimpleLieGroups §3.3.
  - Standard parabolics `Q_{Π'}`, Levi subgroups and the dynamical parabolic, including the identification of the Higgs-bundle `P_s` with `dynamicalParabolic (−s)`: RealSemisimpleLieGroups §§4.2–4.4.
  - Symmetric spaces: RealSemisimpleLieGroups §§5.1–5.4.
  - The vector-valued distance `d_𝔞`: RealSemisimpleLieGroups §5.5.
  - Complex hyperbolic space: RealSemisimpleLieGroups §5.7.
  - `kakDecomposition` and `CartanInvolution`: LieGroups Layer 9.
  - Compact complexification and its algebraic realization: LieGroups §§7.6–7.7.
- **Smooth bundles.** Homogeneous spaces `G ⧸ H` (SmoothBundlesConnections B1.4). Associated bundles, flat bundles and reductions (SmoothBundlesConnections B2.1, B2.5, B3–B5) are used in the bundle-presentation remark only.
- **Coarse geometry** (CoarseGeometryOfGroupsDictionary, board target #34080, numbering as proposed there):
  - word metrics, §1.4;
  - cocompact actions, §2.1;
  - metrically proper actions, §2.2;
  - Gromov hyperbolic spaces, §3.1;
  - the sequential Gromov boundary, the Gromov bordification and its topology, and the visual boundary, §3.2;
  - hyperbolic groups, §4.1;
  - the boundary of a hyperbolic group, §4.3.

  That target leaves Anosov representations and convex cocompactness to this one.
- **Geodesic convexity and CAT(0).** Geodesically convex sets: CATZeroSpaces §3.1 (`IsGeodesicallyConvexSet`). CAT(0): CATZeroSpaces §§1.1–1.3.
- **Hyperbolic space and geodesic flows.** `ℍⁿ`: GeometricTopology §7.1. Geodesic flows in negative curvature: HyperbolicDynamicsAndThermodynamicFormalism §9.3.
- **Representation spaces and real reductive data** (SurfaceGroupCharacterVarieties):
  - the representation scheme, §4.1;
  - the topologies on Hom(Γ, G(ℝ)) and Hom(Γ, G(ℂ)), §4.2;
  - real reductive data (𝐆, G^ℝ), §5.1;
  - `K = G^ℝ ∩ O(N)` and `𝔭`, §5.3.
- **Algebraic groups.** Cocharacter subgroups `P_G(λ)`, `U_G(λ)` and `Z_G(λ)` (pinned: `TauCeti.Cocharacter.parabolicDefiningHopfIdeal`, `TauCeti.Cocharacter.leviDefiningHopfIdeal`): ReductiveGroups §7.3. Reductive groups: ReductiveGroups §6.1.
- **Schemes and stacks** (SchemeAndStackFoundations):
  - torsors and contracted products, §§1.15–1.16;
  - stacks, §§1.18–1.21;
  - `IsCategoricalModuliSpace`, `IsCoarseModuliSpace` and `IsUniform`, §1.23.
- **Curves.** Smooth projective curves, line bundles and degree: AlgebraicCurves Layers 3–4. Compact Riemann surfaces: ComplexKahlerGeometry §7.7.

**Narrower forms elsewhere.** For each one below, this roadmap states the general notion and says so.

- **FuchsianOrbifoldsPartII §0.1** (limit set) and **§0.2** (Nielsen core) are the special case of §5.1–§5.2 for PSL₂(ℝ) acting on ℍ².
- **EndoscopicTransferAndUnitaryTraceComparison:**
  - §3.6 (the Hitchin stack of a quasi-split group over X with V = ad, over 𝔽_q) is a special case of §7.1;
  - §3.7 (slope semistability of Ω-twisted Higgs sheaves) is the GL_n case of §8.1;
  - §3.18a (the character-valued degree of parabolic reductions, for semisimple G over 𝔽̄_q) is §7.2.
- **CountingBundlesAndHallAlgebrasOfCurves:** §7.1 (stability of canonical Higgs sheaves) and §7.3 (stable GL_n Higgs moduli, coprime case) are GL_n cases of §8.1 and §9.2.
- **TopologicalMirrorSymmetryForHitchinSystems §3.1** (stable SL_n and PGL_n D-twisted moduli, μ_n-rigidified) is a fixed-determinant case of §9.2.
- **IlluminationAndCoveringByHomothets** (open external pull request #3190, not on main). Its affine supporting hyperplanes are compared with §2.2 in a remark only, and nothing depends on that pull request.

**Left out.**

- the equivalences between the forms of the Anosov condition, and between Anosov and convex cocompact conditions;
- openness of the Anosov locus, and Benoist's theorems;
- the Hilbert metric;
- the Hitchin–Kobayashi and nonabelian Hodge correspondences;
- all classifications;
- the existence of flow spaces and of moduli spaces (cited, not proved);
- Gromov hyperbolicity of rank-one symmetric spaces (cited);
- the Cartan projection of a reductive group over a non-archimedean local field other than GL_d (a remark, GGKW17 Remark 1.6(a));
- character varieties (SurfaceGroupCharacterVarieties);
- the affine convex theory (ConvexAnalysisAndDuality and Mathlib).

## Final targets

Every section has a numbered statement, a *Needs* line, a locator and Checks. Statements are in this roadmap's own words. Locators are to the arXiv versions read (see Sources).

### Layer 1: convex sets in projective space and in the sphere of rays

**§1.1 Rays, affine charts and projective spans.**
- Setting: `V` is a finite-dimensional real vector space of dimension `d + 1 ≥ 1`.
- Definition: the sphere of rays `S(V)` is Mathlib's `Module.Ray ℝ V` (nonzero vectors modulo positive scalars). It carries the quotient topology from `V ∖ {0}`.
- Definition: the projection `S(V) → ℙ ℝ V`, and the antipodal map `x ↦ −x` of `S(V)`.
- Definition: an affine chart of `ℙ ℝ V` is the complement `A_f` of `ℙ(ker f)` for a nonzero `f ∈ V*`. It is identified with the affine hyperplane `{f = 1}`.
- Definition: an open hemisphere of `S(V)` is `{[v] : f v > 0}`.
- Definition: the projective span of a set is `ℙ` (or `S`) of the linear span of its lifts.
- Facts: the projection is a two-sheeted covering; the chart identification is a homeomorphism; `GL(V)` acts on both spaces compatibly with the projection.
- Locator: DGK24 §2.1; BV25 §3.1 (opening paragraph and Definition 3.3).
- Checks:
  - For `V = ℝ²`, `S(V)` is a circle and `ℙ ℝ V` is its quotient by the antipodal map.
  - The chart `A_f` meets every projective line not contained in `ℙ(ker f)` in the complement of one point.
- *Needs:* Mathlib `Module.Ray`, `Projectivization`, `Projectivization.instTopologicalSpace`.

**§1.2 Convex and properly convex sets.**
- Definition: `Ω ⊆ ℙ ℝ V` is *convex* when it lies in some affine chart and is convex there.
- Definition: `Ω` is *properly convex* when moreover its closure lies in some affine chart.
- Definition: a *properly convex domain* is a nonempty open properly convex set.
- Definition: on `S(V)`, `Ω` is convex when `{v ≠ 0 : [v] ∈ Ω} ∪ {0}` is a convex cone. It is properly convex when moreover its closure contains no pair of antipodal points.
- Facts:
  - Convexity does not depend on the affine chart containing `Ω`. Proof: the two arcs between two points of a projective line are separated by the line's one intersection point with the hyperplane at infinity.
  - `Ω` is properly convex if and only if `Ω = ℙ(C ∖ {0})` for a convex cone `C` whose closure is salient (`ConvexCone.Salient`).
  - A properly convex set lies in a bounded convex subset of an affine chart.
  - Each nonempty properly convex `Ω ⊆ ℙ ℝ V` has exactly two properly convex lifts to `S(V)`, exchanged by the antipodal map.
  - Projective transformations preserve every notion in this section.
- Locator: DGK24 §2.1; BV25 Definition 3.1.
- Checks:
  - The projectivised open orthant `{[x] : x_i > 0 for all i}` (an open `d`-simplex) and the projective model `{[x] : x₀² > x₁² + ⋯ + x_d²}` of `ℍᵈ` are properly convex domains.
  - For `d ≥ 2`, an affine chart and an open half-space in it are convex but not properly convex. The closures of the cones `{x₀ > 0}` and `{x₀ > 0, x₁ > 0}` contain the lines `ℝe₁` and `ℝe₂`.
  - Every `g ∈ PGL(V)` maps properly convex domains to properly convex domains.
  - A point, and a closed segment (one of the two closed arcs of a projective line between two distinct points), are properly convex. A full projective line is not convex.
- *Needs:* §1.1; Mathlib `ConvexCone`, `ConvexCone.Salient`, `ProperCone`, `Convex`.

### Layer 2: boundary structure

**§2.1 Convex hulls, relative interior and relative boundary.**
- Definition: for `A` contained in the closure of a properly convex set, `conv(A)` is the convex hull of `A` read in any affine chart containing that closure. The fact is that this does not depend on the chart.
- Definition: for a properly convex `Ω` and `A ⊆ Ω̄`, the *hull of `A` in `Ω`* is `Ω ∩ conv(A)`.
- Definition: the *dimension* of a convex set is the dimension of its projective span.
- Definition: the *relative interior* and *relative boundary* are the interior and boundary in the span.
- Facts:
  - In a chart they are Mathlib's `intrinsicInterior ℝ` and `intrinsicFrontier ℝ`.
  - A nonempty convex set has nonempty relative interior.
  - A convex set is convex in its span.
- Locator: BV25 Definitions 3.2–3.4; DGK24 Definition 1.1 and the paragraph after it (hull in `Ω`).
- Checks:
  - A point has dimension 0 and empty relative boundary.
  - A closed segment has the open segment as relative interior.
  - For a properly convex domain the relative boundary is the topological boundary.
- *Needs:* §1.2; Mathlib `convexHull`, `intrinsicInterior`, `intrinsicFrontier`.

**§2.2 Supporting hyperplanes and C¹ points.**
- Definition: let `K` be properly convex and `ξ` a point of its relative boundary. A *supporting hyperplane* of `K` at `ξ` is a projective hyperplane `H` of the span of `K` with `ξ ∈ H` and `H ∩ K̄` contained in the relative boundary.
- Definition: `ξ` is a *C¹ point* when its supporting hyperplane is unique.
- Facts:
  - In a chart containing `K̄`, supporting hyperplanes are the affine supporting hyperplanes of ConvexAnalysisAndDuality §1.1.
  - Every relative boundary point has one (ConvexAnalysisAndDuality §1.1, `exists_nontrivial_support_of_notMem_intrinsicInterior`, in a chart).
  - `g ∈ PGL(V)` carries the supporting hyperplanes of `K` at `ξ` to those of `gK` at `gξ`.
- Remark: the affine convention of IlluminationAndCoveringByHomothets (open pull request #3190) agrees in a chart.
- Locator: BV25 Definitions 3.5–3.6.
- Checks:
  - For the projective model of `ℍᵈ` (a round ball in a chart) every boundary point has exactly one supporting hyperplane, the tangent one, so every boundary point is C¹.
  - At a vertex of the open simplex there are infinitely many supporting hyperplanes when `d ≥ 2`.
- *Needs:* §2.1; ConvexAnalysisAndDuality §1.1.

**§2.3 Faces, extremal points and strict convexity.**
- Definition: let `K` be properly convex with nonempty interior and `ξ ∈ ∂K`. The *closed face* of `ξ` is the intersection of `K̄` with all supporting hyperplanes at `ξ`. The *open face* is its relative interior.
- Definition: `ξ` is *extremal* when its face is `{ξ}`.
- Definition: `K` is *strictly convex* when every boundary point is extremal.
- Fact: strict convexity holds exactly when `∂K` contains no nontrivial segment.
- Facts: in a chart, faces are exposed sets (`IsExposed`), and extremal points are extreme points (`IsExtreme`, ConvexAnalysisAndDuality §1.2). The design checks which of `IsExposed` and `IsExtreme` matches BV25's face, because faces defined by supporting hyperplanes are exposed faces.
- Locator: BV25 Definitions 3.8–3.9.
- Checks:
  - The round ball is strictly convex.
  - The open simplex is not: an edge is a face of dimension 1, and its vertices are extremal.
- *Needs:* §2.2; Mathlib `IsExposed`, `IsExtreme`; ConvexAnalysisAndDuality §1.2.

**§2.4 Projective automorphisms and divisible convex sets.**
- Definition: for an open properly convex `Ω ⊆ ℙ ℝ V`, `Aut(Ω) = {g ∈ PGL(V) : gΩ = Ω}`. On `S(V)` the analogous group is the stabiliser in `GL(V)` modulo positive scalars. BV25 uses its subgroup in `SL(V)`.
- Definition: `Ω` is *divisible* when `Aut(Ω)` contains a subgroup acting properly discontinuously, freely and cocompactly on `Ω`.
- Remark: some authors drop "freely". The two notions agree up to finite index by Selberg's lemma (cited).
- Locator: BV25 Definitions 3.10 and 3.12; DGK24 §1 (the dividing case).
- Checks:
  - Fix `λ > 1`. The matrices `diag(λ^{n_0}, …, λ^{n_d})` with integers `n_i` summing to 0 form a rank-`d` lattice that divides the open simplex. In the coordinates `log(x_i/x_0)` it acts by translations by a lattice of `ℝᵈ`.
  - `Aut` of the projective model of `ℍᵈ` is `PO(d, 1)`.
- *Needs:* §1.2; CoarseGeometryOfGroupsDictionary §2.1–§2.2 (cocompact and proper actions).

### Layer 3: flags, Cartan projections and flow spaces

**§3.1 Opposite parabolic subgroups and transverse flags.**
- Setting: `G` is a real reductive group in the sense of RealSemisimpleLieGroups' group conventions (a `CartanInvolution` datum, with `G = K·exp(𝔞̄⁺)·K`). This covers connected semisimple groups with finite centre and the groups `G^ℝ` of real reductive data (SurfaceGroupCharacterVarieties §5.1, §5.3).
- Definition: for `Θ ⊆ Π` nonempty, `P_Θ` is the standard parabolic whose Levi contains exactly the root spaces of `span(Π ∖ Θ)`. In RealSemisimpleLieGroups' indexing this is `Q_{Π ∖ Θ}`. `P_Θ⁻` is the opposite parabolic, the one with the same Levi and the negative unipotent radical. `L_Θ = P_Θ ∩ P_Θ⁻` is the Levi.
- Definition: two parabolic subgroups are *transverse* when their intersection is a common Levi subgroup.
- Definition: `(x, y) ∈ G/P_Θ × G/P_Θ⁻` is *transverse* when the corresponding parabolics are.
- Facts:
  - The transverse pairs form the open `G`-orbit of `(P_Θ, P_Θ⁻)`, identified with `G/L_Θ`. This uses the big cell of RealSemisimpleLieGroups §3.3.
  - `P_Θ⁻` is conjugate to `P_{ι(Θ)}` for the opposition involution `ι`.
- Locator: GGKW17 §2.2 (setting and the indexing `P_∅ = G`, `P_Π` minimal), Definition 2.10; GW12 §2.1, Definition 2.6 and footnote 1.
- Checks:
  - For `SL_d(ℝ)` and `Θ = {α_k}`, `G/P_Θ` is the Grassmannian of `k`-planes and `G/P_Θ⁻` that of `(d − k)`-planes. A pair is transverse exactly when the two subspaces are complementary.
  - In real rank one, two proper parabolics are transverse exactly when they are distinct.
  - The indexing translation is pinned: `P_Π` is RealSemisimpleLieGroups' minimal `Q_∅`.
- *Needs:* RealSemisimpleLieGroups §§1.2, 3.3, 4.2–4.4; SmoothBundlesConnections B1.4.

**§3.2 The Cartan projection and singular-value gaps.**
- Definition: the *Cartan projection* is `μ : G → 𝔞̄⁺`, `μ(g) = d_𝔞(o, g·o)`, using RealSemisimpleLieGroups §5.5. It is the `𝔞̄⁺` component of `g` in `kakDecomposition`.
- Definition, matrices over `𝕜 = ℝ` or `ℂ`: for `g ∈ GL_d(𝕜)`, `σ_1(g) ≥ ⋯ ≥ σ_d(g)` are its singular values (Mathlib `LinearMap.singularValues`, shifted to start at 1). For `1 ≤ k ≤ d − 1`, the *k-th gap* is `log(σ_k/σ_{k+1})`.
- Definition, matrices over a non-archimedean local field `F`: `F` is the fraction field of a complete discrete valuation ring with finite residue field. For `g ∈ GL_d(F)`, the *Cartan exponents* `a_0 ≤ ⋯ ≤ a_{d−1}` are the unique monotone exponents of `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`. The *k-th gap* is `(a_k − a_{k−1})·log q`, where `q` is the residue cardinality.
- Facts:
  - Gaps are nonnegative and invariant under left and right multiplication by the maximal compact subgroup.
  - For `SL_d(ℝ)` with the standard chamber, `α_k(μ(g))` is the k-th gap.
  - Scalars do not change gaps, so they descend to `PGL_d`.
- Remark: GGKW17 Remark 1.6(a) uses the Cartan projection of a reductive group over a non-archimedean local field. Only `GL_d` and `PGL_d` are targets here.
- Locator: GGKW17 §2.2 (Cartan projection) and Remark 1.6(a); BPS19 §3 (singular values); Tso26 §2.1.
- Checks:
  - For `diag(2, 1/2)ⁿ` the first gap is `2|n| log 2`.
  - Over `F`, `diag(ϖ, ϖ⁻¹)` has Cartan exponents `(−1, 1)` and first gap `2 log q`.
  - Unipotent `[[1, n], [0, 1]]` has first gap `2 log σ_1 = 2 log n + o(1)` as `n → ∞`, which grows sublinearly.
- *Needs:* RealSemisimpleLieGroups §5.5; LieGroups Layer 9 (`kakDecomposition`); Mathlib `LinearMap.singularValues`; Tau Ceti `Matrix.GeneralLinearGroup.existsUnique_pos_antitone_and_eq_unitary_mul_diagonal_mul_unitary`, `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`.

**§3.3 Flow spaces of hyperbolic groups.**
- Setting: `Γ` is a hyperbolic group (CoarseGeometryOfGroupsDictionary §4.1) with boundary `∂Γ` (§4.3 there). `∂Γ⁽²⁾` is the set of pairs of distinct points.
- Definition: a *flow space* for `Γ` is a proper Gromov hyperbolic metric space `Γ̂` with an action of `Γ × ℝ ⋊ ℤ/2` satisfying:
  - the `Γ × ℤ/2` action is isometric;
  - the orbit maps of `Γ` are quasi-isometries;
  - the `ℝ`-action (the flow `φ_t`) is free, with quasi-isometrically embedded orbits;
  - the endpoint map `(τ⁺, τ⁻) : Γ̂ → ∂Γ⁽²⁾` induces a homeomorphism `Γ̂/ℝ ≅ ∂Γ⁽²⁾`.
- Remark (cited): flow spaces exist and are unique up to equivariant quasi-isometry preserving orbits (GW12 Theorem 2.9, after Gromov and Mineyev).
- Locator: GW12 §2.3, Theorem 2.9; GGKW17 §2.1.3.
- Checks:
  - For `Γ = ℤ`, `∂Γ⁽²⁾` has two points, and `Γ̂ = ℝ × {±}` with translation flow and `ℤ` acting by integer translations is a flow space.
  - For `Γ = π₁(Σ)` of a closed hyperbolic surface, the unit tangent bundle of `ℍ²` with the geodesic flow (HyperbolicDynamicsAndThermodynamicFormalism §9.3) and the endpoint map is a flow space. Here `∂Γ` is identified with the circle by a fact that is cited, not proved (CoarseGeometryOfGroupsDictionary, Scope, "Changes to the filed scope" item 4).
- *Needs:* CoarseGeometryOfGroupsDictionary §§1.2, 3.1, 3.2, 4.1, 4.3; HyperbolicDynamicsAndThermodynamicFormalism §9.3.

### Layer 4: Anosov representations

**§4.1 Anosov representations in Cartan-projection form.**
- Setting: `Γ` is finitely generated with a word length `|·|` (CoarseGeometryOfGroupsDictionary §1.4; Mathlib `Group.Generators.wordLength`). `G` and `Θ` are as in §3.1.
- Definition: `ρ : Γ → G` is *`P_Θ`-Anosov in Cartan-projection form* when there are `c > 0` and `C` with `α(μ(ρ γ)) ≥ c|γ| − C` for all `α ∈ Θ` and `γ ∈ Γ`.
- Definition, matrices: `ρ : Γ → GL_d(𝕜)` over `𝕜 = ℝ`, `ℂ` or a non-archimedean local field is *k-Anosov* when the k-th gap of §3.2 satisfies `gap_k(ρ γ) ≥ c|γ| − C`.
- Fact: the definition does not depend on the finite generating set, because word lengths are bi-Lipschitz equivalent.
- Remark (cited): if `Γ` admits such a `ρ` into a real reductive group, or into `GL_d(ℝ)`, then `Γ` is word-hyperbolic (BPS19 Theorem 3.2; KLP17 Theorem 1.1). `GL_d(ℂ)` reduces to `GL_{2d}(ℝ)`, where the k-th complex gap becomes the 2k-th real gap. For non-archimedean fields the sources read give no such statement, so the design must not assert it there.
- Remark: Tso26 Definition 2.3 is the matrix case, and BPS19 (3.2) is the p-dominated condition.
- Locator: Tso26 §2.1, Definition 2.3; BPS19 §3, (3.2), Theorem 3.2; GGKW17 Theorem 1.3(3); KLP17 Theorem 1.1.
- Checks:
  - For `Γ = ℤ` and `ρ(1) = diag(2, 1/2)`, the first gap of `ρ(n)` is `2|n| log 2`, so `ρ` is 1-Anosov with `c = 2 log 2`, `C = 0`.
  - For infinite `Γ` the trivial representation is not k-Anosov for any `k`.
  - If `Γ` is finite, every representation is Anosov (take `C` large).
  - The unipotent representation of `ℤ` is not 1-Anosov (§3.2).
- *Needs:* §3.1, §3.2; CoarseGeometryOfGroupsDictionary §1.4.

**§4.2 Transverse dynamics-preserving boundary maps.**
- Setting: `Γ` hyperbolic, `ρ : Γ → G`, `Θ` as in §3.1.
- Definition: a pair of *boundary maps* is a pair of continuous `ρ`-equivariant maps `ξ⁺ : ∂Γ → G/P_Θ` and `ξ⁻ : ∂Γ → G/P_Θ⁻`.
- Definition: the pair is *transverse* when `ξ⁺(η)` and `ξ⁻(η′)` are transverse for all `η ≠ η′`.
- Definition: the pair is *dynamics-preserving* when, for every infinite-order `γ` with attracting fixed point `η_γ⁺`, `ξ^±(η_γ⁺)` is an attracting fixed point of `ρ(γ)`.
- Facts (GGKW17 Remarks 2.32(b)–(c)):
  - Continuous dynamics-preserving boundary maps are unique if they exist, because they are determined on the dense set of attracting fixed points.
  - `ξ⁺(η)` and `ξ⁻(η)` are compatible.
  - Transverse dynamics-preserving maps are injective.
- Locator: GGKW17 Definition 2.31 and Remarks 2.32; GW12 Lemma 3.1 and Lemma 3.3.
- Checks:
  - For `ρ(1) = diag(2, 1/2)` on `ℤ`, with `G = SL_2(ℝ)` and `Θ = {α}`, `ξ^±(+∞) = ℝe₁` and `ξ^±(−∞) = ℝe₂`. These are the two eigendirections, and they are transverse.
  - In real rank one, transversality is injectivity.
- *Needs:* §3.1; CoarseGeometryOfGroupsDictionary §4.3.

**§4.3 Anosov representations of hyperbolic groups, flow form.**
- Setting: `Γ` hyperbolic with a flow space `Γ̂` (§3.3), and `G`, `Θ` as in §3.1.
- Definition: `ρ` is *`P_Θ`-Anosov* when it has transverse boundary maps `ξ^±` (§4.2) with the following property. For some continuous `Γ`-equivariant family of norms on the tangent spaces `T_{ξ⁺(τ⁺ m)}(G/P_Θ)` and `T_{ξ⁻(τ⁻ m)}(G/P_Θ⁻)`, `m ∈ Γ̂`, there are `A, a > 0` such that the flow contracts the first family backwards and the second forwards at rate `A e^{−at}`.
- Facts: the condition does not depend on the norms, by cocompactness. The boundary maps are then dynamics-preserving.
- Remarks (cited):
  - the flat-bundle section form (GW12 Definition 2.2, Remark 2.11; GGKW17 Definition 2.30) and the coset-distance form (GGKW17 Definition 2.33);
  - Labourie's original convention, with dilation and contraction exchanged (GW12 Remark 2.4; Lab06 §2.0.7);
  - for closed negatively curved `N`, the unit tangent bundle of the universal cover as flow space (GW12 Definition 2.2, Proposition 2.7);
  - equivalence with §4.1 (GGKW17 Theorem 1.3).
- Locator: GW12 §2.3, Definition 2.10.
- Checks:
  - For `Γ = ℤ` and `ρ(1) = diag(2, 1/2)`, the maps of §4.2 satisfy the contraction, with rate `a = 2 log 2` up to the time normalisation of the flow.
  - Transversality alone does not suffice. For an infinite hyperbolic group, the trivial representation has the transverse constant maps `ξ⁺ ≡ P_Θ` and `ξ⁻ ≡ P_Θ⁻`. A constant family of norms is equivariant, and the flow leaves it unchanged, so the contraction fails.
- *Needs:* §3.1, §3.3, §4.2; SmoothBundlesConnections B1.4 (tangent spaces of `G ⧸ P`).

**§4.4 Anosov loci in Hom(Γ, G).**
- Definition: `Anosov_Θ(Γ, G) ⊆ Hom(Γ, G)` is the set of `P_Θ`-Anosov representations in the form of §4.1. Its closure is taken in the topology of SurfaceGroupCharacterVarieties §4.2, which is pointwise convergence on a finite generating set.
- Facts: the locus is invariant under conjugation by `G` and under precomposition by automorphisms of `Γ`.
- Locator: Tso26 §1 and §2.1 (representations inapproximable by Anosov ones); GGKW17 Remark 1.5.
- Checks:
  - For finite `Γ` the locus is all of `Hom(Γ, G)`.
  - For `Γ = ℤ` and `G = SL_2(ℝ)`, `ρ` lies in the locus exactly when `ρ(1)` is hyperbolic. `diag(e^{1/m}, e^{−1/m})` lies in it and converges to the identity, which does not, so the locus is not closed.
- *Needs:* §4.1; SurfaceGroupCharacterVarieties §§4.1–4.2.

### Layer 5: limit sets and convex cocompactness

**§5.1 Limit sets of isometric actions on hyperbolic spaces.**
- Setting: `X` is a proper geodesic Gromov hyperbolic space with Gromov bordification `X ∪ ∂X` (CoarseGeometryOfGroupsDictionary §§3.1–3.2). `Γ` acts on `X` isometrically and metrically properly (§2.2 there).
- Definition: the *limit set* `Λ(Γ) ⊆ ∂X` is the set of accumulation points in `∂X` of an orbit `Γx`.
- Fact: `Λ(Γ)` is closed, `Γ`-invariant and independent of `x`, because orbits are at bounded distance.
- Locator: Kha26 §2.1 (printed p. 7); FuchsianOrbifoldsPartII §0.1 for the narrower form.
- Checks:
  - A finite group has empty limit set.
  - A hyperbolic cyclic subgroup of `Isom(ℍ²)` has the two endpoints of its axis.
  - A parabolic cyclic subgroup has one point.
  - A cocompact Fuchsian group has the whole circle.
- *Needs:* CoarseGeometryOfGroupsDictionary §§2.2, 3.1, 3.2.

**§5.2 Convex cocompact actions on hyperbolic CAT(0) spaces.**
- Setting: `X` is additionally CAT(0) (CATZeroSpaces §§1.1–1.3).
- Definition: `Hull(Λ)` is the smallest geodesically convex subset (CATZeroSpaces §3.1) containing every geodesic line both of whose ends lie in `Λ`.
- Definition: `Γ` is *convex cocompact* when the closure of `Hull(Λ(Γ))` is nonempty and `Γ` acts cocompactly on it (CoarseGeometryOfGroupsDictionary §2.1).
- Definition: the *naive* version only asks for some nonempty closed `Γ`-invariant geodesically convex subset with cocompact action. It is a separate, weaker predicate.
- Remarks (cited):
  - Rank-one symmetric spaces (RealSemisimpleLieGroups §§5.1, 5.7; `ℍⁿ` of GeometricTopology §7.1) are proper CAT(0) Gromov hyperbolic spaces.
  - Kha26 §2.1 asks instead that the closed 1-neighbourhood of the convex core be compact. That agrees for non-elementary `Γ`, but for a parabolic cyclic group it holds vacuously, because the hull is empty. So this roadmap keeps "nonempty" explicit.
  - FuchsianOrbifoldsPartII §0.2 is the case of PSL₂(ℝ) on ℍ².
- Locator: Kha26 §2.1 (printed p. 7); DGK24 Example 1.3.
- Checks:
  - A hyperbolic cyclic subgroup of `Isom(ℍ²)` has its axis as hull and a circle as quotient, so it is convex cocompact.
  - A parabolic cyclic subgroup has one limit point and empty hull, so it is not.
  - A cocompact lattice has hull `ℍ²`.
- *Needs:* §5.1; CATZeroSpaces §§1.1–1.3, 3.1; CoarseGeometryOfGroupsDictionary §2.1.

**§5.3 Full orbital limit sets and convex cores in projective space.**
- Setting: `Γ ⊆ PGL(V)` is an infinite discrete subgroup preserving a nonempty properly convex open `Ω`.
- Definition: the *full orbital limit set* `Λ^orb_Ω(Γ) ⊆ ∂Ω` is the union, over all `x ∈ Ω`, of the accumulation points of `Γx`.
- Definition: the *convex core* `C^cor_Ω(Γ)` is the hull of `Λ^orb_Ω(Γ)` in `Ω` (§2.1).
- Facts: both sets are `Γ`-invariant. If `Ω` is strictly convex, `Λ^orb_Ω(Γ)` is the accumulation set of any single orbit (cited, DGK24 Lemma 3.1).
- Locator: DGK24 Definitions 1.10 and 1.11 and the paragraph after them.
- Checks:
  - In the projective model of `ℍ²`, a hyperbolic cyclic group has `Λ^orb` equal to the two endpoints of its axis and `C^cor` equal to the open segment between them (the axis).
  - On the open triangle, the integer diagonal lattice of §2.4 has the three vertices in `Λ^orb`. For example, `diag(λⁿ, 1, λ⁻ⁿ)·[1 : 1 : 1] → [1 : 0 : 0]`. So `C^cor` is the whole triangle.
- *Needs:* §2.1; §2.4.

**§5.4 Convex cocompact actions in projective space.**
- Setting as in §5.3.
- Definition: the action on `Ω` is *convex cocompact* when `C^cor_Ω(Γ)` is nonempty and has compact quotient by `Γ`.
- Definition: `Γ` is *convex cocompact in ℙ(V)* when it has such an action on some `Ω`.
- Definition: `Γ` is *naively convex cocompact* when it preserves some `Ω` and acts cocompactly on some nonempty closed convex subset of `Ω`.
- Definition: the action is *strongly convex cocompact* when `Ω` is strictly convex with C¹ boundary and the hull of one orbital limit set is nonempty with compact quotient.
- Facts:
  - Strongly convex cocompact implies convex cocompact (DGK24 Example 1.12).
  - Convex cocompact implies naively convex cocompact.
  - If the action is convex cocompact, `Λ^orb` is closed (cited, DGK24 Corollary 4.10(3)).
- Locator: DGK24 Definitions 1.1, 1.9, 1.11; Remark 1.2; Example 1.3.
- Checks:
  - A convex cocompact subgroup of `PO(p, 1)` in the sense of §5.2 is strongly convex cocompact on the projective model (DGK24 Example 1.3, cited).
  - The diagonal lattice on the triangle acts convex cocompactly but not strongly, because the triangle is not strictly convex (§2.3).
  - A divisible `Ω` (§2.4) gives a convex cocompact action (cited, DGK24 Corollary 4.17).
- *Needs:* §2.3, §2.4, §5.3; CoarseGeometryOfGroupsDictionary §2.1.

### Layer 6: isotropy data and cocharacter filtrations

**§6.1 The isotropy representation of a real reductive datum.**
- Setting: `(𝐆, G^ℝ)` is a real reductive datum with a Cartan-compatible realization, `K = G^ℝ ∩ O(N)`, and `𝔭` as in SurfaceGroupCharacterVarieties §§5.1, 5.3.
- Definition: `H` is the Zariski closure of `K` in `𝐆_ℂ`, a complex reductive group, possibly disconnected. It realizes the compact complexification `K^ℂ` (LieGroups §§7.6–7.7).
- Definition: `𝔪^ℂ = 𝔭 ⊗ ℂ`, with `H` acting by the adjoint action. This is the *isotropy representation*.
- Definition: `(H, 𝔪^ℂ)` is the *isotropy datum* of `(𝐆, G^ℝ)`.
- Locator: BCGGO24 §2.3, Definition 5.2 and Example 5.3; GGM09 §3.1, Definition 3.1 and Remark 3.2.
- Checks:
  - Compact `G^ℝ` gives `𝔪^ℂ = 0`.
  - For a complex reductive group viewed as real (SurfaceGroupCharacterVarieties §5.1, `Res_{ℂ/ℝ}`), `H` is the group itself and `𝔪^ℂ` is the adjoint representation.
  - For `SL_2(ℝ)`, `H = ℂ*` and `𝔪^ℂ` has weights `±2`.
  - For `U(p, q)`, `H = GL_p × GL_q` and `𝔪^ℂ = Hom(ℂ^q, ℂ^p) ⊕ Hom(ℂ^p, ℂ^q)`.
- *Needs:* SurfaceGroupCharacterVarieties §§5.1, 5.3; LieGroups §§7.6–7.7; ReductiveGroups §6.1.

**§6.2 Cocharacter parabolics on representations.**
- Setting: `H` is a reductive group over an algebraically closed field `k`, possibly disconnected, and `V` a finite-dimensional representation.
- Definition: for a cocharacter `λ` of `H`, `V(λ)` is the sum of the weight spaces with nonnegative `λ`-weight, the vectors for which `lim_{z→0} λ(z)v` exists. `V(λ)⁰` is the weight-zero part.
- Use: `P(λ) = P_H(λ)` and `L(λ) = Z_H(λ)` (ReductiveGroups §7.3) preserve `V(λ)` and `V(λ)⁰` respectively.
- Fact: `P(nλ) = P(λ)`, `V(nλ) = V(λ)` and `V(nλ)⁰ = V(λ)⁰` for `n ≥ 1`. So all of these are defined for rational cocharacters.
- Fact: for `k = ℂ` and `s ∈ i𝔨` in the Lie algebra of a compact torus, the Higgs-bundle groups and subspaces `P_s`, `L_s`, `V_s`, `V_s⁰` of GGM09 and BCGGO24 equal `P(−λ)`, `L(λ)`, `V(−λ)` and `V(λ)⁰` when `s` is a positive multiple of `dλ`. Irrational `s` give the same subgroups as nearby rational ones. This is the sign convention of RealSemisimpleLieGroups §4.4.
- Locator: GGM09 §2.1, Definition 2.1, and §2.4, Lemma 2.5; BCGGO24 §6.1, (6.1).
- Checks:
  - `λ = 0` gives `P = L = H` and `V(λ) = V(λ)⁰ = V`.
  - For `H = SL_2`, `λ(z) = diag(z, z⁻¹)` and `V = k²`, `P(λ)` is upper triangular and `V(λ) = k e₁`. For `s = diag(1, −1)`, `P_s` is lower triangular, which is the sign check.
  - `P(nλ) = P(λ)` for `n ≥ 1`.
- *Needs:* ReductiveGroups §7.3; RealSemisimpleLieGroups §4.4 (sign convention).

### Layer 7: twisted pairs and degrees

**§7.1 Twisted (H, V)-pairs and G^ℝ-Higgs bundles.**
- Setting: `X` is a smooth projective geometrically connected curve over a field `k` (AlgebraicCurves Layers 3–4). `L` is a line bundle on `X`. `H` is a smooth affine `k`-group (the general stack allows a smooth affine `X`-group scheme). `V` is a representation.
- Definition: an *`L`-twisted `(H, V)`-pair over `X_T`* is an `H`-torsor `E` on `X × T` together with `φ ∈ H⁰(X × T, E ×^H V ⊗ L)`.
- Definition: isomorphisms of pairs are isomorphisms of torsors carrying `φ` to `φ′`.
- Definition: the *stack of pairs* `Pairs_{H,V,L}` is the stack of these pairs over `k`-schemes `T`.
- Definition: for a real reductive datum with isotropy datum `(H, 𝔪^ℂ)` (§6.1), an *`L`-twisted `G^ℝ`-Higgs bundle* is an `L`-twisted `(H, 𝔪^ℂ)`-pair over `ℂ`. Taking `L = K_X` gives the usual `G^ℝ`-Higgs bundles.
- Remarks (cited):
  - over `k = ℂ`, GAGA identifies these with holomorphic pairs on the compact Riemann surface (GGM09 Definition 3.1; BCGGO24 Definitions 5.1–5.2);
  - EndoscopicTransferAndUnitaryTraceComparison §3.6 is the case of a quasi-split group scheme over `X`, `V = ad` and `k = 𝔽_q`.
- Locator: GGM09 Definition 2.8, Definition 3.1, Remark 3.2; BCGGO24 §5.1, Definitions 5.1–5.2 and Example 5.3; SS26 Definition 2.26.
- Checks:
  - `L = K_X` recovers the usual real-group Higgs bundle.
  - For compact `G^ℝ`, `𝔪^ℂ = 0`, so `φ = 0` and pairs are `H`-bundles.
  - For a complex reductive group viewed as real, pairs are the usual principal Higgs bundles `(E, φ ∈ H⁰(ad E ⊗ L))`.
  - For `H = GL_1` and `V = 𝔤𝔩_1`, pairs of degree `d` are `(M, φ)` with `M ∈ Pic^d` and `φ ∈ H⁰(L)`.
- *Needs:* §6.1; SchemeAndStackFoundations §§1.15–1.16, 1.18–1.21; AlgebraicCurves Layers 3–4; EndoscopicTransferAndUnitaryTraceComparison §3.6.

**§7.2 The degree of a parabolic reduction.**
- Setting: `k` algebraically closed, `H` reductive, `E` an `H`-torsor on `X`. Fix an invariant positive form `B` on the rational cocharacters of a maximal torus.
- Definition: for a cocharacter `λ` and a reduction `σ` of `E` to `P(λ)`, the *character-valued degree* is `deg_σ : X^*(P(λ)) → ℤ`, `χ ↦ deg(E_σ ×^{P(λ)} χ)`. This is EndoscopicTransferAndUnitaryTraceComparison §3.18a for semisimple `H` over `𝔽̄_q`. It extends ℚ-linearly.
- Definition: `deg(σ, λ) = deg_σ(χ_λ)`, where `χ_λ = B(λ, ·)` is the rational character of `P(λ)` defined by `λ`.
- Fact: `χ_λ` is trivial on the coroots of `L(λ)`, so it is a character of `P(λ)`.
- Remark (cited): for `k = ℂ`, `deg(σ, λ)` is the Chern–Weil integral of the filed entry (GGM09 §2.6; CharacteristicClasses §4.1).
- Locator: GGM09 §2.5 and Definition 2.7 (the intrinsic form after it); BCGGO24 §6.1; SS26 §2.
- Checks:
  - `λ = 0` gives degree 0.
  - For `H = 𝔾_m`, the identity cocharacter and `B` normalised so the identity pairs to 1, a line bundle of degree `d` has degree `d`. For example `O(d)` on `ℙ¹`.
  - `deg(σ, nλ) = n·deg(σ, λ)` and `P(nλ) = P(λ)` for `n ≥ 1`.
  - For `GL_n` and `λ` the cocharacter `z ↦ diag(z·1_r, 1_{n−r})`, a `P(λ)`-reduction is a rank-`r` subbundle `F`, and `deg(σ, λ) = deg F` for the trace form.
- *Needs:* §6.2, §7.1; AlgebraicCurves Layer 4 (degree of line bundles); EndoscopicTransferAndUnitaryTraceComparison §3.18a.

### Layer 8: stability

**§8.1 α-semistable, α-stable and α-polystable pairs.**
- Setting: `k` algebraically closed. `α` is a real character of `H` trivial on the derived group (for `k = ℂ`, an element of `i𝔷` read through `B`). The pairing `⟨α, λ⟩ ∈ ℝ` is defined.
- Definition: a pair `(E, φ)` is *α-semistable* when `deg(σ, λ) ≤ ⟨α, λ⟩` for every cocharacter `λ` and every reduction `σ` of `E` to `P(λ)` with `φ` in the subbundle `E_σ ×^{P(λ)} V(λ) ⊗ L`. These are the limit-at-zero conventions of §6.2.
- Definition: a pair is *α-stable* when moreover the inequality is strict for every such `λ` that does not lie in the subgroup of central cocharacters acting trivially on `V`.
- Definition: a pair is *α-polystable* when it is α-semistable and the following holds for every such `λ` and `σ` with equality, where `λ` is outside that subgroup: `E_σ` reduces further to `L(λ)`, and `φ` lies in the part coming from `V(λ)⁰`.
- Fact: quantifying over rational or real cocharacters gives the same notions, by §6.2 and the linearity in §7.2.
- Over a non-closed field, the notions are defined after base change to an algebraic closure.
- Fact, the convention dictionary: GGM09 writes the same conditions as `deg(σ, s) − ⟨α, s⟩ ≥ 0` for reductions to `P_s` with `φ` in `V_s`. The substitution `s = −dλ` of §6.2 changes the sign of both terms and gives the form above.
- Remarks (cited):
  - for `H = GL_n`, `V = 𝔤𝔩_n` and `α = μ·det` with `μ = deg E / n`, these are slope semistability, stability and polystability of `L`-twisted Higgs bundles. GGM09 §2.8 (filtrations, Lemma 2.12) is the comparison;
  - EndoscopicTransferAndUnitaryTraceComparison §3.7 and CountingBundlesAndHallAlgebrasOfCurves §7.1 are the slope forms.
- Locator: GGM09 Definition 2.9 and Remark 2.11 (GGM09 assumes `H` connected); BCGGO24 Definition 6.1, Remark 6.4.
- Checks:
  - `λ = 0` adds no condition.
  - For `H = 𝔾_m` acting trivially on `V`, `φ = 0` and `α = 0`, the cocharacters `±λ` force `deg E = 0`, and the Levi condition is automatic. For general `α`, they force `deg(E, id) = ⟨α, id⟩`.
  - For `GL_n` and `λ = diag(z·1_r, 1_{n−r})` (§7.2), the condition reads `deg F ≤ r·μ` for every `φ`-invariant rank-`r` subbundle `F`. This is slope semistability.
  - For `GL_2` with `φ = 0` on `O ⊕ O` and `α = 0`, the reduction to the first summand has degree 0, and the complementary summand supplies the Levi reduction, so the pair is polystable.
  - For `GL_2` with `φ = 0`, `O(1) ⊕ O(−1)` is not semistable, because the subbundle `O(1)` has degree `1 > 0`.
- *Needs:* §6.2, §7.1, §7.2.

### Layer 9: moduli

**§9.1 S-equivalence and polystable classes.**
- Definition: two α-semistable pairs over `k̄` are *S-equivalent* under the equivalence relation generated by isotrivial degenerations within the semistable locus. Such a degeneration is a `𝔾_m`-equivariant family over `𝔸¹` with general fibre one pair and special fibre the other.
- Definition: `M_L(H, V)` (and `M_L(G^ℝ)` for an isotropy datum) is the set of isomorphism classes of α-polystable pairs, possibly restricted to a set of topological types.
- Remark (cited): each S-equivalence class contains exactly one polystable pair up to isomorphism (BCGGO24 Remark 6.6; GGM09 §3.2; Lan14 for `GL_n`).
- Locator: GGM09 §3.2; BCGGO24 §6.1 (printed p. 40) and Remark 6.6.
- Checks:
  - On a curve of genus at least 1, take `GL_2` with `φ = 0`. A non-split extension of `O` by `O` is semistable: every line subbundle has degree at most 0. Scaling the extension class to 0 gives an isotrivial degeneration to `O ⊕ O`, so the two are S-equivalent.
  - Compact `G^ℝ` gives the polystable `H`-bundles.
- *Needs:* §8.1; §7.1.

**§9.2 Moduli spaces of semistable pairs.**
- Definition: a *moduli space of α-semistable pairs* is a `k`-scheme `M` with a morphism from the open semistable substack of `Pairs_{H,V,L}` that is a uniform categorical moduli space (SchemeAndStackFoundations §1.23, `IsCategoricalModuliSpace`, `IsUniform`) and whose points over every algebraically closed field are the S-equivalence classes.
- Remarks (cited, existence):
  - over `ℂ`, GGM09 Theorem 3.4 and Remark 3.5 (complex analytic, and algebraic when `G` is algebraic, after Schmitt);
  - BCGGO24 Remark 6.6;
  - for `GL_n` and `D`-twisted Higgs bundles over any field, and over bases of finite type over a universally Japanese ring, Lan14 Theorem 1.1. On curves Gieseker and slope semistability agree, with a short proof.
- Facts:
  - Fixed-determinant trace-free `SL_n` pairs are the fibre of the determinant-and-trace map. Their stack keeps the central `μ_n`.
  - The μ_n-rigidified stable spaces are TopologicalMirrorSymmetryForHitchinSystems §3.1.
  - The stable `GL_n` spaces of CountingBundlesAndHallAlgebrasOfCurves §7.3 are the coprime case.
- Locator: GGM09 §3.2, Theorem 3.4, Remark 3.5; BCGGO24 Remark 6.6; Lan14 Theorem 1.1; GWZ20 §7.1, Definition 7.1; S16 §6; Yu23 §3.
- Checks:
  - For `n = 1`, the `D`-twisted `GL_1` moduli space of degree `d` is `Pic^d(X) × H⁰(X, D)`. The stack has an extra `𝔾_m` in every automorphism group, which the moduli space forgets.
  - For compact `G^ℝ`, the moduli space is that of polystable `H`-bundles.
- *Needs:* §9.1; SchemeAndStackFoundations §1.23; TopologicalMirrorSymmetryForHitchinSystems §3.1; CountingBundlesAndHallAlgebrasOfCurves §7.3.

## Suppliers

All are on main except CoarseGeometryOfGroupsDictionary, which is a board target.

- **CoarseGeometryOfGroupsDictionary** (board target #34080):
  - §§1.2, 1.4: quasi-isometries, word metrics;
  - §§2.1, 2.2: cocompact and metrically proper actions;
  - §§3.1, 3.2: hyperbolic spaces, the Gromov boundary and bordification, the visual boundary;
  - §§4.1, 4.3: hyperbolic groups, the boundary of a hyperbolic group.

  It must precede this roadmap in the merge order. Its numbering is a proposal, so the design re-checks it against that roadmap's design.
- **RealSemisimpleLieGroups:** Conventions, §§1.2–1.3, 3.3, 4.2–4.4, 5.1–5.5, 5.7.
- **RepresentationTheory/LieGroups** (written LieGroups above): §§7.6–7.7 and Layer 9 (`CartanInvolution`, `kakDecomposition`).
- **ReductiveGroups:** §6.1, §7.3 (pinned cocharacter subgroups).
- **SurfaceGroupCharacterVarieties:** §§4.1–4.2, 5.1, 5.3.
- **ConvexAnalysisAndDuality:** §§1.1–1.2.
- **CATZeroSpaces:** §§1.1–1.3, 3.1.
- **FuchsianOrbifoldsPartII:** §§0.1–0.2 (narrower form, cited).
- **GeometricTopology:** §7.1.
- **HyperbolicDynamicsAndThermodynamicFormalism:** §9.3.
- **SmoothBundlesConnections:** B1.4; B2.1, B2.5, B3–B5 (remarks only).
- **SchemeAndStackFoundations:** §§1.15–1.16, 1.18–1.21, 1.23.
- **AlgebraicCurves:** Layers 3–4.
- **ComplexKahlerGeometry:** §§4.1–4.2, 7.7 (remarks).
- **CharacteristicClasses:** §4.1 (remark).
- **EndoscopicTransferAndUnitaryTraceComparison:** §§3.6, 3.7, 3.18a (narrower forms, cited).
- **CountingBundlesAndHallAlgebrasOfCurves:** §§7.1, 7.3 (narrower forms).
- **TopologicalMirrorSymmetryForHitchinSystems:** §3.1 (narrower form).
- **Mathlib and Tau Ceti:** the declarations listed in Scope.

Not a supplier:
- **IlluminationAndCoveringByHomothets** (open external pull request #3190): comparison remark only.
- **KleinianGroups:** has no limit sets or convex cores.

## Consumers

- Later research roadmaps on the papers of the filed census:
  - BCGGO24, Cayley correspondence and higher Teichmüller spaces: §§4.1–4.3, 6.1, 7.1, 8.1, 9.1–9.2;
  - BV25, divisible convex sets: Layers 1–2, §§5.3–5.4;
  - GLW26, Θ-positivity: §§4.1–4.3;
  - LR24, strict hyperbolization: §4.1;
  - KLM24, surface subgroups of lattices: §§4.1–4.3;
  - Tso26, inapproximable embeddings: §§4.1, 4.4;
  - LWW26, joint spectrum: §§4.1–4.3 with `Θ = Π` (Borel Anosov);
  - Kha26, exponential mixing: §§5.1–5.2;
  - SS26, minimal surfaces: §§6.2, 7.2;
  - GWZ20, S16 and Yu23, Higgs moduli: §9.2.
- The "nonabelian Hodge and higher Teichmüller roadmap (real forms, G^ℝ-Higgs bundles …)" named in SurfaceGroupCharacterVarieties' Downstream consumers. That roadmap will cite Layers 6–9 here.
- No roadmap on main or in an open pull request consumes these sections yet.

## Sources

Locators are to the arXiv versions read. The published versions renumber printed pages but keep theorem numbers, except where noted.

| Key | Work | Used for (locators) |
|---|---|---|
| GGM09 | García-Prada, Gothen, Mundet i Riera, *The Hitchin–Kobayashi correspondence, Higgs pairs and surface group representations* (arXiv v3) | Definition 2.1, Lemma 2.5, §2.5, Definition 2.7, §2.6, Definitions 2.8–2.9, Remark 2.11, §2.8 Lemma 2.12, Definition 3.1, Remark 3.2, §3.2, Theorem 3.4, Remark 3.5 |
| BCGGO24 | Bradlow, Collier, García-Prada, Gothen, Oliveira, *A general Cayley correspondence and higher Teichmüller spaces* (Annals 2024; arXiv v2) | §2.3, Definitions 5.1–5.2, Example 5.3, §6.1 (6.1) and printed p. 40, Definition 6.1, Remarks 6.4 and 6.6 |
| DGK24 | Danciger, Guéritaud, Kassel, *Convex cocompact actions in real projective geometry* (arXiv v4) | §2.1, Definitions 1.1, 1.9, 1.10, 1.11, Remark 1.2, Examples 1.3 and 1.12, Lemma 3.1, Corollaries 4.10(3) and 4.17 |
| BV25 | Blayac, Viaggi, *Divisible convex sets with properly embedded cones* (Publ. IHÉS 2025; arXiv v1) | §3.1, Definitions 3.1–3.6, 3.8–3.10, 3.12 |
| GW12 | Guichard, Wienhard, *Anosov representations: domains of discontinuity and applications* (Invent. 2012; arXiv v2) | §2.1 Definitions 2.2, 2.5, 2.6, Remarks 2.3–2.4, Proposition 2.7, footnote 1; §2.3 Theorem 2.9, Definition 2.10, Remark 2.11; Lemmas 3.1, 3.3 |
| GGKW17 | Guéritaud, Guichard, Kassel, Wienhard, *Anosov representations and proper actions* (Geom. Topol. 2017; arXiv v5) | Theorem 1.3, Remarks 1.5–1.6, §2.1.3, §2.2 and Definition 2.10, Definitions 2.30, 2.31, 2.33, Remarks 2.32 |
| BPS19 | Bochi, Potrie, Sambarino, *Anosov representations and dominated splittings* (JEMS 2019; arXiv v3) | §3 (3.2), Theorem 3.2, Propositions 4.5 and 4.9 |
| KLP17 | Kapovich, Leeb, Porti, *Anosov subgroups: dynamical and geometric characterizations* (arXiv v1) | §1, Theorem 1.1 |
| Lab06 | Labourie, *Anosov flows, surface groups and curves in projective space* (arXiv v2) | §2.0.7 |
| Tso26 | Tsouvalas, *Robust quasi-isometric embeddings inapproximable by Anosov representations* (Duke 2026; arXiv v4) | §1, §2.1, Definition 2.3 |
| Kha26 | Khalil, *Exponential mixing via additive combinatorics* (JAMS 2026; arXiv v3) | §2.1 (printed p. 7) |
| SS26 | Sagman, Smillie, *Unstable minimal surfaces in symmetric spaces of non-compact type* (Annals 2026; arXiv v2) | §2, Definition 2.26 |
| LWW26 | Lutsko, Weich, Wolf, *Polyhedral bounds on the joint spectrum…* (Duke 2026; arXiv v3) | §1 (Borel Anosov) |
| KLM24 | Kahn, Labourie, Mozes, *Surface groups in uniform lattices of some semi-simple groups* (Acta 2024; arXiv v4) | §1 |
| LR24 | Lafont, Ruffoni, *Special cubulation of strict hyperbolization* (Invent. 2024; arXiv v4) | Theorems 1.1–1.2 (consumer) |
| GLW26 | Guichard, Labourie, Wienhard, *Positivity and representations of surface groups* (FMP 2026; arXiv v4) | §1 (consumer) |
| GWZ20 | Groechenig, Wyss, Ziegler, *Mirror symmetry for moduli spaces of Higgs bundles via p-adic integration* (Invent. 2020; arXiv v3) | §7.1, Definition 7.1, Theorem 7.6 |
| S16 | Schiffmann, *Indecomposable vector bundles and stable Higgs bundles over smooth projective curves* (Annals 2016; arXiv v2) | §6 (consumer) |
| Yu23 | Yu, *Comptage des systèmes locaux ℓ-adiques sur une courbe* (Annals 2023; arXiv v5) | §3 (consumer) |
| Lan14 | Langer, *Semistable modules over Lie algebroids in positive characteristic* (arXiv v2) | Theorem 1.1 |

The filed text also names Nitsure's moduli scheme. No legal copy was found, and none was requested, because Lan14 Theorem 1.1 covers the construction. See the report.

## Risks

- **Supplier not yet designed.** CoarseGeometryOfGroupsDictionary is a board target. Its §3.2 topology on the bordification and its §4.3 boundary are needed by §§3.3, 4.2 and 5.1. If its design moves or narrows them, this design must follow. It must not restate them.
- **Cited geometric facts.**
  - No roadmap proves that rank-one symmetric spaces, or even `ℍⁿ`, are CAT(0) and Gromov hyperbolic. CATZeroSpaces leaves out Hadamard manifolds, and RealSemisimpleLieGroups leaves out the visual boundary. Instances of §5.2 therefore rest on a cited fact. CoarseGeometryOfGroupsDictionary §3.1's slim-triangle Check for `ℍ²` covers hyperbolicity there only.
  - The existence of flow spaces is a research theorem (cited). §4.3 is stated relative to a given flow space.
- **Index conventions.** GGKW17 indexes `P_Θ` by the simple roots *not* in the Levi (`P_∅ = G`). RealSemisimpleLieGroups indexes `Q_{Π'}` by the roots *in* the Levi. The Higgs-bundle `P_s` is RealSemisimpleLieGroups' `dynamicalParabolic (−s)` and the algebraic `P(−λ)`. Because of this, the stability inequality of §8.1 reads `deg ≤ ⟨α, λ⟩` in the limit-at-zero convention, against GGM09's `≥ 0` form in `s`. Each of these translations has a Check, and the `GL_n` slope Check fixes the sign. Labourie's contraction and dilation are exchanged relative to GW12.
- **Kha26's convex cocompactness** holds vacuously for parabolic cyclic groups. §5.2 keeps "nonempty hull" explicit, following the filed Check.
- **Lean carriers.**
  - The gap form over ℝ and ℂ can be stated with Mathlib singular values and word length. `Group.Generators.normedGroup` is a `def`, so statements must take the word length as a function and not install an instance in a signature.
  - The Cartan projection of a general `G` uses roadmap names (`kakDecomposition`, `d_𝔞`) that are not pinned. §§3.1–3.2 and 4.1–4.4 for general `G` may be README-only.
  - Projective convexity (Layers 1–2) is statable on `ℙ ℝ V` and `Module.Ray ℝ V`. Mathlib's quotient topology exists for `ℙ`. The topology on rays must be defined.
  - Torsors on curves have no pinned Lean carrier, so Layers 7–9 are likely README targets only.
- **Positive characteristic.**
  - The definitions of Layers 6–8 are characteristic-free, but the sources state them over `ℂ`. Only EndoscopicTransferAndUnitaryTraceComparison §3.18a (semisimple, `𝔽̄_q`) and Lan14 (`GL_n`) treat positive characteristic.
  - The `G^ℝ`-specialisation is over `ℂ` only.
  - The design should keep the general field and say which Checks need characteristic 0.
- **Holomorphic versus algebraic.** Consumers that work gauge-theoretically (BCGGO24 Sobolev topology, SS26 harmonic maps) get the algebraic objects and a cited GAGA comparison. No roadmap owns holomorphic principal bundles.
- **Two strands in one dictionary.** Layers 1–5 and 6–9 are independent. The design may split them into separate files, but they stay one roadmap, as filed.
- **Published versus arXiv numbering.** All locators are to the arXiv versions read. BCGGO24's printed pages differ in the Annals version.
